// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 831cf285db7aced2
// glsl-fnv1a64: f3a42055fb35704b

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
    member: array<u32>,
}

struct type_44 {
    member: array<vec4<u32>>,
}

struct type_52 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_58 {
    member: array<vec4<f32>, 1024>,
}

struct type_61 {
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
var<private> global_3: vec4<f32>;
@group(2) @binding(26) 
var<storage> global_4: type_39;
@group(2) @binding(25) 
var<storage> global_5: type_44;
@group(2) @binding(14) 
var global_6: texture_2d<f32>;
@group(2) @binding(17) 
var global_7: sampler;
@group(2) @binding(15) 
var global_8: texture_2d<f32>;
@group(2) @binding(23) 
var global_9: sampler;
@group(2) @binding(2) 
var<uniform> global_10: type_52;
var<private> global_11: vec3<f32>;
var<private> global_12: vec4<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec3<f32>;
@group(2) @binding(11) 
var global_17: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_18: type_58;
var<private> global_19: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_20: type_58;
@group(2) @binding(5) 
var<uniform> global_21: type_58;
@group(2) @binding(6) 
var<uniform> global_22: type_61;
@group(2) @binding(7) 
var<uniform> global_23: type_61;
@group(2) @binding(12) 
var global_24: texture_2d<f32>;
var<private> global_25: vec2<f32>;
@group(2) @binding(9) 
var global_26: texture_2d<f32>;
var<private> global_27: vec4<f32>;
var<private> global_28: vec4<f32>;
var<private> global_29: bool;
var<private> global_30: vec4<f32>;
@group(2) @binding(10) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
@group(2) @binding(13) 
var global_33: texture_2d<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec2<f32>;
var<private> global_36: vec4<f32>;
var<private> global_37: vec4<f32>;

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
    var phi_24386_: vec2<f32>;
    var phi_24387_: vec2<f32>;
    var phi_24388_: vec2<f32>;
    var phi_24389_: vec2<f32>;
    var phi_24390_: vec2<f32>;
    var phi_24391_: vec2<f32>;
    var phi_24392_: vec2<f32>;
    var phi_24393_: vec2<f32>;
    var phi_24394_: vec2<f32>;
    var phi_24395_: vec4<f32>;
    var phi_24396_: vec4<f32>;
    var phi_24397_: vec4<f32>;
    var phi_24568_: vec4<f32>;
    var phi_24546_: vec2<f32>;
    var phi_24519_: vec4<f32>;
    var phi_24499_: vec2<f32>;
    var phi_24474_: vec4<f32>;
    var phi_24455_: vec2<f32>;
    var phi_24436_: vec3<f32>;
    var phi_24416_: vec3<f32>;
    var phi_24398_: vec4<f32>;
    var phi_24401_: vec3<f32>;
    var phi_24399_: f32;
    var local_28: vec3<f32>;
    var phi_25390_: vec2<f32>;
    var phi_25317_: f32;
    var phi_24737_: vec3<f32>;
    var phi_24404_: vec3<f32>;
    var phi_24431_: vec3<f32>;
    var phi_25201_: vec4<f32>;
    var phi_24413_: vec3<f32>;
    var phi_24405_: vec3<f32>;
    var phi_24486_: vec2<f32>;
    var phi_24487_: vec3<f32>;
    var phi_24537_: vec3<f32>;
    var phi_24530_: vec2<f32>;
    var phi_24531_: vec3<f32>;
    var phi_24586_: vec3<f32>;
    var phi_24579_: vec2<f32>;
    var phi_24580_: vec3<f32>;
    var phi_24587_: vec3<f32>;
    var phi_24407_: vec2<f32>;
    var phi_24408_: vec3<f32>;
    var phi_24593_: vec3<f32>;
    var phi_24592_: vec3<f32>;
    var phi_24591_: vec3<f32>;
    var phi_24588_: f32;
    var phi_4769_: bool;
    var phi_25475_: vec3<f32>;
    var phi_24594_: i32;
    var phi_7452_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24596_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7642_: bool;
    var phi_7649_: bool;
    var phi_7656_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24613_: vec2<f32>;
    var phi_24611_: f32;
    var phi_24610_: f32;
    var phi_24609_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24601_: f32;
    var phi_24598_: i32;
    var phi_24607_: f32;
    var phi_24604_: i32;
    var local_39: f32;
    var phi_24608_: f32;
    var phi_24612_: f32;
    var phi_24614_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24625_: f32;
    var phi_8128_: bool;
    var phi_8135_: bool;
    var phi_8142_: bool;
    var local_44: f32;
    var phi_24643_: vec2<f32>;
    var phi_24641_: f32;
    var phi_24640_: f32;
    var phi_24639_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24631_: f32;
    var phi_24628_: i32;
    var phi_24637_: f32;
    var phi_24634_: i32;
    var local_47: f32;
    var phi_24638_: f32;
    var phi_24642_: f32;
    var phi_24644_: f32;
    var phi_24670_: f32;
    var phi_24667_: vec3<f32>;
    var phi_24669_: f32;
    var phi_24666_: vec3<f32>;
    var phi_24672_: vec3<f32>;
    var phi_24671_: f32;
    var local_48: f32;
    var phi_24702_: f32;
    var phi_24701_: f32;
    var phi_24700_: i32;
    var phi_24712_: f32;
    var phi_24708_: f32;
    var phi_24703_: i32;
    var phi_8625_: bool;
    var phi_8633_: bool;
    var local_49: f32;
    var phi_8670_: bool;
    var phi_26695_: f32;
    var phi_26694_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var phi_24717_: f32;
    var phi_25537_: f32;
    var phi_25536_: f32;
    var phi_25456_: vec3<f32>;
    var phi_25043_: vec4<f32>;
    var phi_25145_: vec4<f32>;
    var phi_25146_: vec4<f32>;
    var phi_25147_: vec4<f32>;
    var phi_25148_: f32;
    var phi_25173_: vec4<f32>;
    var phi_25185_: vec4<f32>;
    var phi_25186_: vec4<f32>;
    var phi_25187_: vec4<f32>;
    var phi_25254_: f32;
    var phi_25639_: f32;
    var phi_26196_: vec3<f32>;
    var phi_26195_: i32;
    var local_53: vec3<f32>;
    var phi_26197_: vec3<f32>;
    var phi_26207_: vec3<f32>;
    var phi_26206_: i32;
    var local_54: vec3<f32>;
    var phi_26208_: vec3<f32>;
    var phi_26214_: vec3<f32>;
    var phi_26213_: i32;
    var phi_26683_: f32;
    var phi_26727_: vec3<f32>;
    var phi_26726_: vec3<f32>;
    var local_55: vec3<f32>;
    var phi_26224_: vec3<f32>;
    var phi_26225_: vec3<f32>;
    var phi_26221_: u32;
    var phi_12136_: bool;
    var phi_12143_: bool;
    var phi_12150_: bool;
    var phi_12157_: bool;
    var phi_26576_: vec2<f32>;
    var phi_26574_: f32;
    var phi_26573_: f32;
    var phi_26572_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_26564_: f32;
    var phi_26561_: i32;
    var phi_26570_: f32;
    var phi_26567_: i32;
    var local_58: f32;
    var phi_26571_: f32;
    var phi_26575_: f32;
    var phi_12229_: bool;
    var phi_26544_: i32;
    var phi_26543_: i32;
    var phi_26541_: f32;
    var phi_26560_: vec2<f32>;
    var phi_26558_: f32;
    var phi_26557_: f32;
    var phi_26556_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_26548_: f32;
    var phi_26545_: i32;
    var phi_26554_: f32;
    var phi_26551_: i32;
    var local_61: f32;
    var phi_26555_: f32;
    var phi_26559_: f32;
    var phi_26577_: f32;
    var phi_26640_: vec3<f32>;
    var phi_26223_: vec3<f32>;
    var phi_25284_: vec4<f32>;
    var phi_25298_: vec4<f32>;
    var phi_25299_: vec4<f32>;
    var phi_25300_: vec4<f32>;
    var phi_25465_: f32;
    var phi_25447_: f32;
    var phi_25521_: vec3<f32>;
    var phi_25520_: vec3<f32>;
    var phi_25525_: f32;
    var phi_25524_: f32;
    var phi_25653_: vec3<f32>;
    var phi_25557_: vec3<f32>;
    var phi_25556_: i32;
    var local_62: vec3<f32>;
    var phi_25560_: i32;
    var phi_25561_: i32;
    var phi_25567_: i32;
    var phi_25568_: i32;
    var phi_25611_: vec3<f32>;
    var phi_25599_: vec2<f32>;
    var phi_25575_: vec3<f32>;
    var phi_5338_: bool;
    var phi_25595_: f32;
    var phi_25594_: vec3<f32>;
    var phi_25593_: i32;
    var local_63: vec3<f32>;
    var local_64: f32;
    var phi_25596_: vec3<f32>;
    var phi_25620_: vec3<f32>;
    var phi_25660_: vec3<f32>;
    var phi_25659_: i32;
    var phi_26190_: f32;
    var phi_26697_: vec3<f32>;
    var phi_26696_: vec3<f32>;
    var phi_25661_: vec3<f32>;
    var phi_25684_: i32;
    var phi_25685_: i32;
    var phi_25691_: i32;
    var phi_25692_: i32;
    var phi_25698_: vec3<f32>;
    var phi_25780_: vec3<f32>;
    var phi_25714_: f32;
    var phi_25713_: i32;
    var phi_25715_: f32;
    var phi_25716_: vec3<f32>;
    var phi_25717_: vec3<f32>;
    var phi_25718_: i32;
    var phi_25719_: i32;
    var phi_25725_: vec2<u32>;
    var phi_25727_: vec2<u32>;
    var phi_25730_: vec2<u32>;
    var phi_25731_: vec2<u32>;
    var phi_25732_: i32;
    var phi_25733_: i32;
    var phi_25739_: vec2<u32>;
    var phi_25741_: vec2<u32>;
    var phi_25744_: vec2<u32>;
    var phi_25745_: vec2<u32>;
    var phi_26711_: vec3<f32>;
    var phi_26710_: f32;
    var local_65: f32;
    var local_66: vec3<f32>;
    var phi_5456_: bool;
    var phi_25855_: f32;
    var phi_25854_: vec3<f32>;
    var phi_25853_: i32;
    var local_67: vec3<f32>;
    var local_68: f32;
    var phi_25856_: vec3<f32>;
    var phi_25890_: vec3<f32>;
    var phi_25889_: vec3<f32>;
    var phi_26148_: vec3<f32>;
    var phi_26147_: vec3<f32>;
    var phi_25991_: u32;
    var phi_18480_: bool;
    var phi_18487_: bool;
    var phi_18494_: bool;
    var phi_18501_: bool;
    var phi_26027_: vec2<f32>;
    var phi_26025_: f32;
    var phi_26024_: f32;
    var phi_26023_: i32;
    var local_69: f32;
    var local_70: f32;
    var phi_26015_: f32;
    var phi_26012_: i32;
    var phi_26021_: f32;
    var phi_26018_: i32;
    var local_71: f32;
    var phi_26022_: f32;
    var phi_26026_: f32;
    var phi_18573_: bool;
    var phi_25995_: i32;
    var phi_25994_: i32;
    var phi_25992_: f32;
    var phi_26011_: vec2<f32>;
    var phi_26009_: f32;
    var phi_26008_: f32;
    var phi_26007_: i32;
    var local_72: f32;
    var local_73: f32;
    var phi_25999_: f32;
    var phi_25996_: i32;
    var phi_26005_: f32;
    var phi_26002_: i32;
    var local_74: f32;
    var phi_26006_: f32;
    var phi_26010_: f32;
    var phi_26028_: f32;
    var phi_26145_: vec3<f32>;
    var phi_26226_: vec3<f32>;
    var phi_26222_: vec3<f32>;
    var phi_26309_: f32;
    var phi_26312_: f32;
    var phi_26322_: vec3<f32>;
    var phi_26321_: i32;
    var local_75: vec3<f32>;
    var phi_26323_: vec3<f32>;
    var phi_26327_: vec3<f32>;
    var phi_26326_: i32;
    var phi_26536_: f32;
    var phi_26741_: vec3<f32>;
    var phi_26740_: vec3<f32>;
    var phi_26328_: vec3<f32>;
    var phi_26363_: vec3<f32>;
    var phi_26364_: vec3<f32>;
    var phi_26535_: vec2<f32>;
    var local_76: vec2<f32>;
    var local_77: f32;
    var local_78: f32;
    var local_79: f32;
    var local_80: f32;
    var local_81: vec3<f32>;
    var local_82: f32;
    var local_83: f32;
    var local_84: vec3<f32>;
    var local_85: vec3<f32>;
    var local_86: vec3<f32>;
    var local_87: f32;
    var local_88: f32;
    var local_89: vec3<f32>;
    var local_90: vec3<f32>;

    let _e294 = global_10.member_2;
    let _e296 = global_25;
    let _e300 = global_10.member_2[2u];
    let _e303 = global_10.member_3;
    let _e308 = global_10.member_3[2u];
    let _e310 = vec2<f32>((dot(_e294.xy, _e296) + _e300), (dot(_e303.xy, _e296) + _e308));
    let _e313 = global_10.member_7[0u];
    let _e314 = (_e313 > 0f);
    if _e314 {
        let _e317 = global_10.member_7[1u];
        let _e318 = global_14;
        let _e319 = global_15;
        let _e320 = global_16;
        let _e323 = global_11;
        let _e326 = normalize((transpose(mat3x3<f32>(_e318, _e319, _e320)) * normalize(_e323)));
        let _e329 = max((abs(_e326) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e330 = (_e329 * _e329);
        let _e338 = (_e330 / vec3(max(((_e330.x + _e330.y) + _e330.z), 0.00000001f)));
        let _e339 = global_13;
        let _e340 = (_e339 * _e313);
        let _e341 = dpdx(_e339);
        let _e342 = (_e341 * _e313);
        let _e343 = dpdy(_e339);
        let _e344 = (_e343 * _e313);
        let _e346 = global_10.member_7;
        let _e347 = _e346.zw;
        let _e350 = ((_e317 > 0.5f) && (_e317 < 1.5f));
        if _e350 {
            phi_24386_ = _e340.yz;
        } else {
            phi_24386_ = vec2<f32>(_e340.z, -(_e340.y));
        }
        let _e357 = phi_24386_;
        let _e358 = (_e357 + _e347);
        let _e359 = (_e317 > 1.5f);
        if _e359 {
            phi_24387_ = _e340.zx;
        } else {
            phi_24387_ = _e340.xz;
        }
        let _e363 = phi_24387_;
        let _e364 = (_e363 + _e347);
        if _e350 {
            phi_24388_ = _e340.yx;
        } else {
            phi_24388_ = vec2<f32>(_e340.x, -(_e340.y));
        }
        let _e371 = phi_24388_;
        let _e372 = (_e371 + _e347);
        if _e350 {
            phi_24389_ = _e342.yz;
        } else {
            phi_24389_ = vec2<f32>(_e342.z, -(_e342.y));
        }
        let _e379 = phi_24389_;
        if _e350 {
            phi_24390_ = _e344.yz;
        } else {
            phi_24390_ = vec2<f32>(_e344.z, -(_e344.y));
        }
        let _e386 = phi_24390_;
        let _e391 = vec4<f32>(_e379.x, _e379.y, _e386.x, _e386.y);
        if _e359 {
            phi_24391_ = _e342.zx;
        } else {
            phi_24391_ = _e342.xz;
        }
        let _e395 = phi_24391_;
        if _e359 {
            phi_24392_ = _e344.zx;
        } else {
            phi_24392_ = _e344.xz;
        }
        let _e399 = phi_24392_;
        let _e404 = vec4<f32>(_e395.x, _e395.y, _e399.x, _e399.y);
        if _e350 {
            phi_24393_ = _e342.yx;
        } else {
            phi_24393_ = vec2<f32>(_e342.x, -(_e342.y));
        }
        let _e411 = phi_24393_;
        if _e350 {
            phi_24394_ = _e344.yx;
        } else {
            phi_24394_ = vec2<f32>(_e344.x, -(_e344.y));
        }
        let _e418 = phi_24394_;
        let _e423 = vec4<f32>(_e411.x, _e411.y, _e418.x, _e418.y);
        phi_24395_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e338.x > 0f) {
            let _e428 = textureSampleGrad(global_26, global_7, _e358, _e391.xy, _e391.zw);
            phi_24395_ = (_e428 * _e338.x);
        }
        let _e431 = phi_24395_;
        phi_24396_ = _e431;
        if (_e338.y > 0f) {
            let _e436 = textureSampleGrad(global_26, global_7, _e364, _e404.xy, _e404.zw);
            phi_24396_ = (_e431 + (_e436 * _e338.y));
        }
        let _e440 = phi_24396_;
        phi_24397_ = _e440;
        if (_e338.z > 0f) {
            let _e445 = textureSampleGrad(global_26, global_7, _e372, _e423.xy, _e423.zw);
            phi_24397_ = (_e440 + (_e445 * _e338.z));
        }
        let _e449 = phi_24397_;
        phi_24568_ = _e423;
        phi_24546_ = _e372;
        phi_24519_ = _e404;
        phi_24499_ = _e364;
        phi_24474_ = _e391;
        phi_24455_ = _e358;
        phi_24436_ = _e338;
        phi_24416_ = _e326;
        phi_24398_ = _e449;
    } else {
        let _e450 = textureSample(global_26, global_7, _e310);
        phi_24568_ = vec4<f32>();
        phi_24546_ = vec2<f32>();
        phi_24519_ = vec4<f32>();
        phi_24499_ = vec2<f32>();
        phi_24474_ = vec4<f32>();
        phi_24455_ = vec2<f32>();
        phi_24436_ = vec3<f32>();
        phi_24416_ = vec3<f32>();
        phi_24398_ = _e450;
    }
    let _e452 = phi_24568_;
    let _e454 = phi_24546_;
    let _e456 = phi_24519_;
    let _e458 = phi_24499_;
    let _e460 = phi_24474_;
    let _e462 = phi_24455_;
    let _e464 = phi_24436_;
    let _e466 = phi_24416_;
    let _e468 = phi_24398_;
    let _e469 = global_27;
    let _e470 = _e469.xyz;
    let _e472 = global_10.member;
    let _e475 = _e468.xyz;
    let _e479 = global_10.member[3u];
    let _e484 = global_10.member_6[0u];
    if ((_e479 * _e468.w) < _e484) {
        discard;
    }
    let _e487 = global_27[3u];
    let _e488 = global_28;
    let _e490 = (((_e470 * _e472.xyz) * _e475) * _e488.xyz);
    let _e492 = global_28[3u];
    let _e496 = global_10.member_1[0u];
    phi_24401_ = _e490;
    if (_e496 > 0.5f) {
        let _e498 = global_19;
        let _e501 = floor((_e498.xz * vec2<f32>(0.5f, 0.5f)));
        let _e505 = abs((_e501.x + _e501.y));
        phi_24401_ = (_e490 * select(0.75f, 1f, ((_e505 - (floor((_e505 / 2f)) * 2f)) < 0.5f)));
    }
    let _e514 = phi_24401_;
    let _e517 = global_10.member_3[3u];
    phi_25390_ = vec2<f32>(0f, 0f);
    phi_25317_ = 0f;
    phi_24737_ = _e514;
    if (_e517 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e522 = global_10.member_2[3u];
                let _e524 = vec4<f32>(_e522, _e517, 0f, 0f).xyy;
                let _e526 = floor((_e524 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e528 = (_e524 - (_e526 * 65536f));
                let _e530 = floor((_e528 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e532 = (_e528 - (_e530 * 256f));
                let _e544 = (_e526.y - 128f);
                let _e551 = (floor((_e544 * 0.03125f)) * 0.33333334f);
                let _e555 = global_11;
                let _e556 = normalize(_e555);
                let _e557 = global_12;
                let _e558 = _e557.xyz;
                let _e559 = dot(_e556, _e558);
                let _e565 = ((_e559 / max(length((_e558 - (_e556 * _e559))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e532.x, _e530.x, _e526.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_76 = (vec2<f32>(_e532.y, _e530.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e565) < -2f) {
                    phi_24399_ = 0f;
                    break;
                }
                let _e568 = global_13;
                let _e569 = (_e568 * (4f * exp2(((_e544 - (floor((_e544 / 32f)) * 32f)) * 0.33333334f))));
                let _e570 = floor(_e569);
                let _e571 = (_e569 - _e570);
                let _e575 = ((_e571 * _e571) * (vec3<f32>(3f, 3f, 3f) - (_e571 * 2f)));
                let _e577 = bitcast<vec3<u32>>(vec3<i32>(_e570));
                let _e586 = ((((_e577.x * 1597334677u) ^ (_e577.y * 3812015801u)) ^ (_e577.z * 2798796415u)) * 1597334677u);
                let _e595 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(1f, 0f, 0f))));
                let _e604 = ((((_e595.x * 1597334677u) ^ (_e595.y * 3812015801u)) ^ (_e595.z * 2798796415u)) * 1597334677u);
                let _e615 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(0f, 1f, 0f))));
                let _e624 = ((((_e615.x * 1597334677u) ^ (_e615.y * 3812015801u)) ^ (_e615.z * 2798796415u)) * 1597334677u);
                let _e633 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(1f, 1f, 0f))));
                let _e642 = ((((_e633.x * 1597334677u) ^ (_e633.y * 3812015801u)) ^ (_e633.z * 2798796415u)) * 1597334677u);
                let _e654 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(0f, 0f, 1f))));
                let _e663 = ((((_e654.x * 1597334677u) ^ (_e654.y * 3812015801u)) ^ (_e654.z * 2798796415u)) * 1597334677u);
                let _e672 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(1f, 0f, 1f))));
                let _e681 = ((((_e672.x * 1597334677u) ^ (_e672.y * 3812015801u)) ^ (_e672.z * 2798796415u)) * 1597334677u);
                let _e691 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(0f, 1f, 1f))));
                let _e700 = ((((_e691.x * 1597334677u) ^ (_e691.y * 3812015801u)) ^ (_e691.z * 2798796415u)) * 1597334677u);
                let _e709 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(1f, 1f, 1f))));
                let _e718 = ((((_e709.x * 1597334677u) ^ (_e709.y * 3812015801u)) ^ (_e709.z * 2798796415u)) * 1597334677u);
                let _e731 = ((_e569 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e732 = floor(_e731);
                let _e733 = (_e731 - _e732);
                let _e737 = ((_e733 * _e733) * (vec3<f32>(3f, 3f, 3f) - (_e733 * 2f)));
                let _e739 = bitcast<vec3<u32>>(vec3<i32>(_e732));
                let _e748 = ((((_e739.x * 1597334677u) ^ (_e739.y * 3812015801u)) ^ (_e739.z * 2798796415u)) * 1597334677u);
                let _e757 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(1f, 0f, 0f))));
                let _e766 = ((((_e757.x * 1597334677u) ^ (_e757.y * 3812015801u)) ^ (_e757.z * 2798796415u)) * 1597334677u);
                let _e777 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(0f, 1f, 0f))));
                let _e786 = ((((_e777.x * 1597334677u) ^ (_e777.y * 3812015801u)) ^ (_e777.z * 2798796415u)) * 1597334677u);
                let _e795 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(1f, 1f, 0f))));
                let _e804 = ((((_e795.x * 1597334677u) ^ (_e795.y * 3812015801u)) ^ (_e795.z * 2798796415u)) * 1597334677u);
                let _e816 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(0f, 0f, 1f))));
                let _e825 = ((((_e816.x * 1597334677u) ^ (_e816.y * 3812015801u)) ^ (_e816.z * 2798796415u)) * 1597334677u);
                let _e834 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(1f, 0f, 1f))));
                let _e843 = ((((_e834.x * 1597334677u) ^ (_e834.y * 3812015801u)) ^ (_e834.z * 2798796415u)) * 1597334677u);
                let _e853 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(0f, 1f, 1f))));
                let _e862 = ((((_e853.x * 1597334677u) ^ (_e853.y * 3812015801u)) ^ (_e853.z * 2798796415u)) * 1597334677u);
                let _e871 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(1f, 1f, 1f))));
                let _e880 = ((((_e871.x * 1597334677u) ^ (_e871.y * 3812015801u)) ^ (_e871.z * 2798796415u)) * 1597334677u);
                let _e893 = mix(0.45f, 0.05f, _e551);
                phi_24399_ = smoothstep(-(_e893), _e893, ((_e565 + -24.45f) + ((((mix(mix(mix((f32(((_e586 ^ (_e586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e604 ^ (_e604 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e575.x), mix((f32(((_e624 ^ (_e624 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e642 ^ (_e642 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e575.x), _e575.y), mix(mix((f32(((_e663 ^ (_e663 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e681 ^ (_e681 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e575.x), mix((f32(((_e700 ^ (_e700 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e718 ^ (_e718 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e575.x), _e575.y), _e575.z) * 0.65f) + (mix(mix(mix((f32(((_e748 ^ (_e748 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e766 ^ (_e766 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e737.x), mix((f32(((_e786 ^ (_e786 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e804 ^ (_e804 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e737.x), _e737.y), mix(mix((f32(((_e825 ^ (_e825 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e843 ^ (_e843 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e737.x), mix((f32(((_e862 ^ (_e862 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e880 ^ (_e880 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e737.x), _e737.y), _e737.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e551))));
                break;
            }
        }
        let _e902 = phi_24399_;
        let _e904 = local_28;
        let _e8977 = local_76;
        phi_25390_ = _e8977;
        phi_25317_ = _e902;
        phi_24737_ = mix(_e514, ((_e470 * _e904) * mix(vec3<f32>(1f, 1f, 1f), (_e475 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e902));
    }
    let _e912 = phi_25390_;
    let _e914 = phi_25317_;
    let _e916 = phi_24737_;
    let _e917 = global_11;
    let _e918 = normalize(_e917);
    let _e921 = global_10.member_6[3u];
    let _e922 = (_e921 < -0.5f);
    phi_25201_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_24413_ = _e466;
    phi_24405_ = _e918;
    if _e922 {
        let _e923 = textureSample(global_24, global_7, _e296);
        let _e924 = global_12;
        let _e925 = _e924.xyz;
        let _e928 = (_e925 - (_e918 * dot(_e918, _e925)));
        phi_24404_ = _e918;
        if (dot(_e928, _e928) > 0.000000000001f) {
            let _e931 = normalize(_e928);
            let _e934 = global_12[3u];
            phi_24404_ = normalize((((_e931 * ((_e923.x * 2f) - 1f)) + ((cross(_e918, _e931) * select(1f, -1f, (_e934 < 0f))) * ((_e923.y * 2f) - 1f))) + (_e918 * ((_e923.z * 2f) - 1f))));
        }
        let _e954 = phi_24404_;
        phi_24431_ = _e466;
        if _e314 {
            let _e955 = global_14;
            let _e956 = global_15;
            let _e957 = global_16;
            phi_24431_ = normalize((transpose(mat3x3<f32>(_e955, _e956, _e957)) * _e954));
        }
        let _e963 = phi_24431_;
        phi_25201_ = _e923;
        phi_24413_ = _e963;
        phi_24405_ = _e954;
    }
    let _e965 = phi_25201_;
    let _e967 = phi_24413_;
    let _e969 = phi_24405_;
    let _e972 = global_10.member_6[1u];
    let _e973 = (_e972 > 0.5f);
    if (_e973 && _e314) {
        let _e977 = global_10.member_7[1u];
        let _e980 = ((_e977 > 0.5f) && (_e977 < 1.5f));
        let _e982 = sign((_e967 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24537_ = vec3<f32>(0f, 0f, 0f);
        if (_e464.x > 0f) {
            let _e985 = vec3(_e980);
            let _e986 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e985);
            let _e987 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e985);
            let _e989 = vec3<f32>(_e982.x, 0f, 0f);
            let _e992 = textureSampleGrad(global_17, global_7, _e462, _e460.xy, _e460.zw);
            let _e995 = global_10.member_6[2u];
            if (_e995 > 0.5f) {
                if (_e995 > 1.5f) {
                    phi_24486_ = _e992.xw;
                } else {
                    phi_24486_ = _e992.xy;
                }
                let _e1001 = phi_24486_;
                let _e1003 = ((_e1001 * 2f) - vec2<f32>(1f, 1f));
                phi_24487_ = vec3<f32>(_e1003.x, _e1003.y, sqrt(clamp((1f - dot(_e1003, _e1003)), 0f, 1f)));
            } else {
                phi_24487_ = ((_e992.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1015 = phi_24487_;
            let _e1018 = global_10.member_4[2u];
            let _e1020 = (_e1015.xy * _e1018);
            let _e1025 = vec3<f32>(_e1020.x, _e1015.y, _e1015.z);
            let _e1035 = (vec3<f32>(dot(_e967, _e986), dot(_e967, _e987), dot(_e967, _e989)) + vec3<f32>(0f, 0f, 1f));
            let _e1036 = (vec3<f32>(_e1025.x, _e1020.y, _e1025.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1042 = (((_e1035 * dot(_e1035, _e1036)) / vec3(_e1035.z)) - _e1036);
            phi_24537_ = ((((_e986 * _e1042.x) + (_e987 * _e1042.y)) + (_e989 * _e1042.z)) * _e464.x);
        }
        let _e1053 = phi_24537_;
        phi_24586_ = _e1053;
        if (_e464.y > 0f) {
            let _e1057 = vec3((_e977 > 1.5f));
            let _e1058 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1057);
            let _e1059 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1057);
            let _e1061 = vec3<f32>(0f, _e982.y, 0f);
            let _e1064 = textureSampleGrad(global_17, global_7, _e458, _e456.xy, _e456.zw);
            let _e1067 = global_10.member_6[2u];
            if (_e1067 > 0.5f) {
                if (_e1067 > 1.5f) {
                    phi_24530_ = _e1064.xw;
                } else {
                    phi_24530_ = _e1064.xy;
                }
                let _e1073 = phi_24530_;
                let _e1075 = ((_e1073 * 2f) - vec2<f32>(1f, 1f));
                phi_24531_ = vec3<f32>(_e1075.x, _e1075.y, sqrt(clamp((1f - dot(_e1075, _e1075)), 0f, 1f)));
            } else {
                phi_24531_ = ((_e1064.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1087 = phi_24531_;
            let _e1090 = global_10.member_4[2u];
            let _e1092 = (_e1087.xy * _e1090);
            let _e1097 = vec3<f32>(_e1092.x, _e1087.y, _e1087.z);
            let _e1107 = (vec3<f32>(dot(_e967, _e1058), dot(_e967, _e1059), dot(_e967, _e1061)) + vec3<f32>(0f, 0f, 1f));
            let _e1108 = (vec3<f32>(_e1097.x, _e1092.y, _e1097.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1114 = (((_e1107 * dot(_e1107, _e1108)) / vec3(_e1107.z)) - _e1108);
            phi_24586_ = (_e1053 + ((((_e1058 * _e1114.x) + (_e1059 * _e1114.y)) + (_e1061 * _e1114.z)) * _e464.y));
        }
        let _e1126 = phi_24586_;
        phi_24587_ = _e1126;
        if (_e464.z > 0f) {
            let _e1129 = vec3(_e980);
            let _e1130 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1129);
            let _e1131 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1129);
            let _e1133 = vec3<f32>(0f, 0f, _e982.z);
            let _e1136 = textureSampleGrad(global_17, global_7, _e454, _e452.xy, _e452.zw);
            let _e1139 = global_10.member_6[2u];
            if (_e1139 > 0.5f) {
                if (_e1139 > 1.5f) {
                    phi_24579_ = _e1136.xw;
                } else {
                    phi_24579_ = _e1136.xy;
                }
                let _e1145 = phi_24579_;
                let _e1147 = ((_e1145 * 2f) - vec2<f32>(1f, 1f));
                phi_24580_ = vec3<f32>(_e1147.x, _e1147.y, sqrt(clamp((1f - dot(_e1147, _e1147)), 0f, 1f)));
            } else {
                phi_24580_ = ((_e1136.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1159 = phi_24580_;
            let _e1162 = global_10.member_4[2u];
            let _e1164 = (_e1159.xy * _e1162);
            let _e1169 = vec3<f32>(_e1164.x, _e1159.y, _e1159.z);
            let _e1179 = (vec3<f32>(dot(_e967, _e1130), dot(_e967, _e1131), dot(_e967, _e1133)) + vec3<f32>(0f, 0f, 1f));
            let _e1180 = (vec3<f32>(_e1169.x, _e1164.y, _e1169.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1186 = (((_e1179 * dot(_e1179, _e1180)) / vec3(_e1179.z)) - _e1180);
            phi_24587_ = (_e1126 + ((((_e1130 * _e1186.x) + (_e1131 * _e1186.y)) + (_e1133 * _e1186.z)) * _e464.z));
        }
        let _e1198 = phi_24587_;
        let _e1199 = global_14;
        let _e1200 = global_15;
        let _e1201 = global_16;
        let _e1204 = cross(_e1199, _e1200);
        phi_24591_ = normalize(((mat3x3<f32>(cross(_e1200, _e1201), cross(_e1201, _e1199), _e1204) * _e1198) * select(1f, -1f, (dot(_e1204, _e1201) < 0f))));
    } else {
        phi_24592_ = _e969;
        if _e973 {
            let _e1212 = global_12;
            let _e1213 = _e1212.xyz;
            let _e1216 = (_e1213 - (_e969 * dot(_e969, _e1213)));
            phi_24593_ = _e969;
            if (dot(_e1216, _e1216) > 0.000000000001f) {
                let _e1219 = normalize(_e1216);
                let _e1222 = global_12[3u];
                let _e1226 = textureSample(global_17, global_7, _e310);
                let _e1229 = global_10.member_6[2u];
                if (_e1229 > 0.5f) {
                    if (_e1229 > 1.5f) {
                        phi_24407_ = _e1226.xw;
                    } else {
                        phi_24407_ = _e1226.xy;
                    }
                    let _e1235 = phi_24407_;
                    let _e1237 = ((_e1235 * 2f) - vec2<f32>(1f, 1f));
                    phi_24408_ = vec3<f32>(_e1237.x, _e1237.y, sqrt(clamp((1f - dot(_e1237, _e1237)), 0f, 1f)));
                } else {
                    phi_24408_ = ((_e1226.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1249 = phi_24408_;
                let _e1252 = global_10.member_4[2u];
                let _e1254 = (_e1249.xy * _e1252);
                phi_24593_ = normalize((((_e1219 * _e1254.x) + ((cross(_e969, _e1219) * select(1f, -1f, (_e1222 < 0f))) * _e1254.y)) + (_e969 * _e1249.z)));
            }
            let _e1265 = phi_24593_;
            phi_24592_ = _e1265;
        }
        let _e1267 = phi_24592_;
        phi_24591_ = _e1267;
    }
    let _e1269 = phi_24591_;
    let _e1272 = global_10.member_5[3u];
    let _e1273 = (_e1272 > 0.5f);
    if _e1273 {
        let _e1276 = global_10.member_1[2u];
        phi_24588_ = clamp(_e1276, 0f, 1f);
    } else {
        phi_24588_ = 0f;
    }
    let _e1279 = phi_24588_;
    phi_4769_ = _e1273;
    if _e1273 {
        let _e1280 = global_29;
        phi_4769_ = !(_e1280);
    }
    let _e1283 = phi_4769_;
    phi_25475_ = _e1269;
    if (_e1283 && (_e1279 <= 0f)) {
        phi_25475_ = -(_e1269);
    }
    let _e1288 = phi_25475_;
    let _e1290 = global.member_4;
    let _e1292 = normalize(_e1290.xyz);
    let _e1294 = global.member_6;
    let _e1295 = _e1294.xyz;
    let _e1296 = global_19;
    let _e1297 = (_e1295 - _e1296);
    let _e1298 = normalize(_e1297);
    let _e1300 = normalize((_e1292 + _e1298));
    let _e1301 = global_29;
    let _e1303 = (_e918 * select(-1f, 1f, _e1301));
    let _e1305 = global_30[0u];
    let _e1306 = (_e1305 > 0.5f);
    let _e1309 = global.member_5[3u];
    phi_25536_ = 1f;
    phi_25456_ = _e916;
    if ((_e1309 > 0.5f) && _e1306) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1315 = global.member_21[0u];
                let _e1316 = i32(_e1315);
                let _e1318 = global.member_20;
                let _e1323 = global.member_20[3u];
                let _e1324 = (dot(_e1318.xyz, _e1296) + _e1323);
                phi_24594_ = 0i;
                local_48 = _e1324;
                local_49 = _e1324;
                loop {
                    let _e1326 = phi_24594_;
                    local_29 = _e1326;
                    local_30 = _e1326;
                    local_31 = _e1326;
                    local_32 = _e1326;
                    local_33 = _e1326;
                    local_34 = _e1326;
                    local_35 = _e1326;
                    local_40 = _e1326;
                    local_41 = _e1326;
                    local_42 = _e1326;
                    let _e1328 = (_e1326 < (_e1316 - 1i));
                    phi_7452_ = _e1328;
                    if _e1328 {
                        let _e1331 = global.member_16[_e1326];
                        phi_7452_ = (_e1324 > _e1331);
                    }
                    let _e1334 = phi_7452_;
                    if _e1334 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24594_ = (_e1326 + 1i);
                    }
                }
                let _e1338 = local_29;
                let _e1340 = global.member_16[_e1338];
                if (_e1324 > _e1340) {
                    phi_24672_ = vec3<f32>(1f, 1f, 1f);
                    phi_24671_ = 1f;
                    break;
                }
                let _e1342 = dot(_e1303, _e1292);
                let _e1346 = sqrt(max((1f - (_e1342 * _e1342)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1350 = global.member_25[2u];
                        let _e1351 = (_e1350 <= 0f);
                        local_36 = _e1350;
                        local_43 = _e1351;
                        local_44 = _e1350;
                        if _e1351 {
                            let _e1354 = global.member_22[2u];
                            phi_24596_ = _e1354;
                            break;
                        }
                        let _e1357 = global.member_14[0i];
                        let _e1360 = local_30;
                        let _e1362 = global.member_14[_e1360];
                        let _e1382 = global.member_25[3u];
                        phi_24596_ = max((_e1382 * (length(vec3<f32>(_e1362[0].x, _e1362[1].x, _e1362[2].x)) / length(vec3<f32>(_e1357[0].x, _e1357[1].x, _e1357[2].x)))), min(_e1382, 1f));
                        break;
                    }
                }
                let _e1387 = phi_24596_;
                let _e1390 = local_31;
                let _e1392 = global.member_18[_e1390];
                let _e1397 = (_e1296 + (_e1303 * (_e1392 * (1f + (_e1387 * _e1346)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1401 = local_32;
                        let _e1403 = global.member_14[_e1401];
                        let _e1408 = (_e1403 * vec4<f32>(_e1397.x, _e1397.y, _e1397.z, 1f));
                        let _e1410 = (_e1408.x < 0f);
                        phi_7642_ = _e1410;
                        if !(_e1410) {
                            phi_7642_ = (_e1408.x > 1f);
                        }
                        let _e1414 = phi_7642_;
                        phi_7649_ = _e1414;
                        if !(_e1414) {
                            phi_7649_ = (_e1408.y < 0f);
                        }
                        let _e1419 = phi_7649_;
                        phi_7656_ = _e1419;
                        if !(_e1419) {
                            phi_7656_ = (_e1408.y > 1f);
                        }
                        let _e1424 = phi_7656_;
                        if _e1424 {
                            phi_24614_ = 1f;
                            break;
                        }
                        let _e1426 = local_33;
                        let _e1430 = local_34;
                        let _e1436 = global.member_23;
                        let _e1437 = _e1436.xy;
                        let _e1438 = (vec2<f32>(f32((_e1426 & 1i)), f32((_e1430 >> bitcast<u32>(1i)))) * _e1437);
                        let _e1443 = local_35;
                        let _e1445 = global.member_19[_e1443];
                        let _e1446 = (min(_e1408.z, 1f) - _e1445);
                        let _e1449 = (_e1438 + (_e1408.xy * _e1437));
                        let _e1451 = global.member_22;
                        let _e1452 = _e1451.xy;
                        let _e1453 = (_e1452 * 0.5f);
                        let _e1454 = (_e1438 + _e1453);
                        let _e1456 = ((_e1438 + _e1437) - _e1453);
                        let _e1461 = vec4<f32>(_e1454.x, _e1454.y, _e1456.x, _e1456.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1464 = local_36;
                                let _e1465 = i32(_e1464);
                                if (_e1465 > 0i) {
                                    let _e1468 = global_3;
                                    let _e1472 = global.member_10[3u];
                                    let _e1480 = (fract((52.982918f * fract(dot((_e1468.xy + vec2((5.588238f * _e1472))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24613_ = vec2<f32>(cos(_e1480), sin(_e1480));
                                    phi_24611_ = 0f;
                                    phi_24610_ = 0f;
                                    phi_24609_ = 0i;
                                    loop {
                                        let _e1487 = phi_24613_;
                                        let _e1489 = phi_24611_;
                                        let _e1491 = phi_24610_;
                                        let _e1493 = phi_24609_;
                                        local_37 = _e1491;
                                        local_38 = _e1489;
                                        if (_e1493 < _e1465) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1497 = ((f32(_e1493) + 0.5f) * (1f / f32(_e1465)));
                                            let _e1501 = (1f - (0.5f * _e1497));
                                            let _e1506 = clamp((_e1449 + ((_e1487 * sqrt(_e1497)) * (_e1452 * _e1387))), _e1461.xy, _e1461.zw);
                                            let _e1511 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1506.x, _e1506.y, _e1446).xy, _e1446);
                                            phi_24613_ = vec2<f32>(((_e1487.x * -0.7373688f) - (_e1487.y * 0.6754903f)), ((_e1487.x * 0.6754903f) + (_e1487.y * -0.7373688f)));
                                            phi_24611_ = (_e1489 + _e1501);
                                            phi_24610_ = (_e1491 + (_e1501 * _e1511));
                                            phi_24609_ = (_e1493 + 1i);
                                        }
                                    }
                                    let _e1526 = local_37;
                                    let _e1528 = local_38;
                                    phi_24612_ = (_e1526 / _e1528);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1533 = global.member_22[2u];
                                        let _e1534 = i32(_e1533);
                                        if (_e1534 <= 0i) {
                                            let _e1538 = clamp(_e1449, _e1461.xy, _e1461.zw);
                                            let _e1543 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1538.x, _e1538.y, _e1446).xy, _e1446);
                                            phi_24608_ = _e1543;
                                            break;
                                        }
                                        let _e1545 = ((_e1449 / _e1452) + vec2<f32>(0.5f, 0.5f));
                                        let _e1546 = floor(_e1545);
                                        let _e1547 = (_e1545 - _e1546);
                                        let _e1549 = (_e1534 == 1i);
                                        if _e1549 {
                                            let _e1550 = (_e1547 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1550);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1550);
                                            let _e1556 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1547) / _e1556) - vec2<f32>(1f, 1f));
                                            let _e1560 = local_24[1i];
                                            local_25[1i] = ((_e1547 / _e1560) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1564 = (_e1547 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1564);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1564);
                                            let _e1572 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1547 * 2f)) / _e1572) - vec2<f32>(2f, 2f));
                                            let _e1577 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1547) / _e1577);
                                            let _e1580 = local_24[2i];
                                            local_25[2i] = ((_e1547 / _e1580) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1585 = select(3i, 2i, _e1549);
                                        phi_24601_ = 0f;
                                        phi_24598_ = 0i;
                                        loop {
                                            let _e1587 = phi_24601_;
                                            let _e1589 = phi_24598_;
                                            local_39 = _e1587;
                                            if (_e1589 < _e1585) {
                                                phi_24607_ = _e1587;
                                                phi_24604_ = 0i;
                                                loop {
                                                    let _e1592 = phi_24607_;
                                                    let _e1594 = phi_24604_;
                                                    local_77 = _e1592;
                                                    if (_e1594 < _e1585) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1598 = local_25[_e1594][0u];
                                                        let _e1601 = local_25[_e1589][1u];
                                                        let _e1607 = clamp((_e1452 * ((_e1546 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1598, _e1601))), _e1461.xy, _e1461.zw);
                                                        let _e1610 = local_24[_e1594][0u];
                                                        let _e1613 = local_24[_e1589][1u];
                                                        let _e1619 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1607.x, _e1607.y, _e1446).xy, _e1446);
                                                        phi_24607_ = (_e1592 + ((_e1610 * _e1613) * _e1619));
                                                        phi_24604_ = (_e1594 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9024 = local_77;
                                                phi_24601_ = _e9024;
                                                phi_24598_ = (_e1589 + 1i);
                                            }
                                        }
                                        let _e1625 = local_39;
                                        phi_24608_ = (_e1625 * select(0.0069444445f, 0.0625f, _e1549));
                                        break;
                                    }
                                }
                                let _e1628 = phi_24608_;
                                phi_24612_ = _e1628;
                                break;
                            }
                        }
                        let _e1630 = phi_24612_;
                        phi_24614_ = _e1630;
                        break;
                    }
                }
                let _e1632 = phi_24614_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1634 = local_40;
                let _e1636 = local_26[_e1634];
                let _e1639 = local_41;
                let _e1641 = global.member_17[_e1639];
                phi_24669_ = _e1632;
                phi_24666_ = _e1636;
                if (_e1324 > _e1641) {
                    let _e1645 = ((_e1324 - _e1641) / (_e1340 - _e1641));
                    let _e1647 = local_42;
                    let _e1648 = (_e1647 + 1i);
                    if (_e1648 < _e1316) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1652 = local_43;
                                if _e1652 {
                                    let _e1655 = global.member_22[2u];
                                    phi_24625_ = _e1655;
                                    break;
                                }
                                let _e1658 = global.member_14[0i];
                                let _e1661 = global.member_14[_e1648];
                                let _e1681 = global.member_25[3u];
                                phi_24625_ = max((_e1681 * (length(vec3<f32>(_e1661[0].x, _e1661[1].x, _e1661[2].x)) / length(vec3<f32>(_e1658[0].x, _e1658[1].x, _e1658[2].x)))), min(_e1681, 1f));
                                break;
                            }
                        }
                        let _e1686 = phi_24625_;
                        let _e1689 = global.member_18[_e1648];
                        let _e1694 = (_e1296 + (_e1303 * (_e1689 * (1f + (_e1686 * _e1346)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1698 = global.member_14[_e1648];
                                let _e1703 = (_e1698 * vec4<f32>(_e1694.x, _e1694.y, _e1694.z, 1f));
                                let _e1705 = (_e1703.x < 0f);
                                phi_8128_ = _e1705;
                                if !(_e1705) {
                                    phi_8128_ = (_e1703.x > 1f);
                                }
                                let _e1709 = phi_8128_;
                                phi_8135_ = _e1709;
                                if !(_e1709) {
                                    phi_8135_ = (_e1703.y < 0f);
                                }
                                let _e1714 = phi_8135_;
                                phi_8142_ = _e1714;
                                if !(_e1714) {
                                    phi_8142_ = (_e1703.y > 1f);
                                }
                                let _e1719 = phi_8142_;
                                if _e1719 {
                                    phi_24644_ = 1f;
                                    break;
                                }
                                let _e1727 = global.member_23;
                                let _e1728 = _e1727.xy;
                                let _e1729 = (vec2<f32>(f32((_e1648 & 1i)), f32((_e1648 >> bitcast<u32>(1i)))) * _e1728);
                                let _e1734 = global.member_19[_e1648];
                                let _e1735 = (min(_e1703.z, 1f) - _e1734);
                                let _e1738 = (_e1729 + (_e1703.xy * _e1728));
                                let _e1740 = global.member_22;
                                let _e1741 = _e1740.xy;
                                let _e1742 = (_e1741 * 0.5f);
                                let _e1743 = (_e1729 + _e1742);
                                let _e1745 = ((_e1729 + _e1728) - _e1742);
                                let _e1750 = vec4<f32>(_e1743.x, _e1743.y, _e1745.x, _e1745.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1753 = local_44;
                                        let _e1754 = i32(_e1753);
                                        if (_e1754 > 0i) {
                                            let _e1757 = global_3;
                                            let _e1761 = global.member_10[3u];
                                            let _e1769 = (fract((52.982918f * fract(dot((_e1757.xy + vec2((5.588238f * _e1761))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24643_ = vec2<f32>(cos(_e1769), sin(_e1769));
                                            phi_24641_ = 0f;
                                            phi_24640_ = 0f;
                                            phi_24639_ = 0i;
                                            loop {
                                                let _e1776 = phi_24643_;
                                                let _e1778 = phi_24641_;
                                                let _e1780 = phi_24640_;
                                                let _e1782 = phi_24639_;
                                                local_45 = _e1780;
                                                local_46 = _e1778;
                                                if (_e1782 < _e1754) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1786 = ((f32(_e1782) + 0.5f) * (1f / f32(_e1754)));
                                                    let _e1790 = (1f - (0.5f * _e1786));
                                                    let _e1795 = clamp((_e1738 + ((_e1776 * sqrt(_e1786)) * (_e1741 * _e1686))), _e1750.xy, _e1750.zw);
                                                    let _e1800 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1795.x, _e1795.y, _e1735).xy, _e1735);
                                                    phi_24643_ = vec2<f32>(((_e1776.x * -0.7373688f) - (_e1776.y * 0.6754903f)), ((_e1776.x * 0.6754903f) + (_e1776.y * -0.7373688f)));
                                                    phi_24641_ = (_e1778 + _e1790);
                                                    phi_24640_ = (_e1780 + (_e1790 * _e1800));
                                                    phi_24639_ = (_e1782 + 1i);
                                                }
                                            }
                                            let _e1815 = local_45;
                                            let _e1817 = local_46;
                                            phi_24642_ = (_e1815 / _e1817);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1822 = global.member_22[2u];
                                                let _e1823 = i32(_e1822);
                                                if (_e1823 <= 0i) {
                                                    let _e1827 = clamp(_e1738, _e1750.xy, _e1750.zw);
                                                    let _e1832 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1827.x, _e1827.y, _e1735).xy, _e1735);
                                                    phi_24638_ = _e1832;
                                                    break;
                                                }
                                                let _e1834 = ((_e1738 / _e1741) + vec2<f32>(0.5f, 0.5f));
                                                let _e1835 = floor(_e1834);
                                                let _e1836 = (_e1834 - _e1835);
                                                let _e1838 = (_e1823 == 1i);
                                                if _e1838 {
                                                    let _e1839 = (_e1836 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1839);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1839);
                                                    let _e1845 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1836) / _e1845) - vec2<f32>(1f, 1f));
                                                    let _e1849 = local_22[1i];
                                                    local_23[1i] = ((_e1836 / _e1849) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1853 = (_e1836 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1853);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1853);
                                                    let _e1861 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1836 * 2f)) / _e1861) - vec2<f32>(2f, 2f));
                                                    let _e1866 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1836) / _e1866);
                                                    let _e1869 = local_22[2i];
                                                    local_23[2i] = ((_e1836 / _e1869) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1874 = select(3i, 2i, _e1838);
                                                phi_24631_ = 0f;
                                                phi_24628_ = 0i;
                                                loop {
                                                    let _e1876 = phi_24631_;
                                                    let _e1878 = phi_24628_;
                                                    local_47 = _e1876;
                                                    if (_e1878 < _e1874) {
                                                        phi_24637_ = _e1876;
                                                        phi_24634_ = 0i;
                                                        loop {
                                                            let _e1881 = phi_24637_;
                                                            let _e1883 = phi_24634_;
                                                            local_78 = _e1881;
                                                            if (_e1883 < _e1874) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1887 = local_23[_e1883][0u];
                                                                let _e1890 = local_23[_e1878][1u];
                                                                let _e1896 = clamp((_e1741 * ((_e1835 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1887, _e1890))), _e1750.xy, _e1750.zw);
                                                                let _e1899 = local_22[_e1883][0u];
                                                                let _e1902 = local_22[_e1878][1u];
                                                                let _e1908 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1896.x, _e1896.y, _e1735).xy, _e1735);
                                                                phi_24637_ = (_e1881 + ((_e1899 * _e1902) * _e1908));
                                                                phi_24634_ = (_e1883 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9049 = local_78;
                                                        phi_24631_ = _e9049;
                                                        phi_24628_ = (_e1878 + 1i);
                                                    }
                                                }
                                                let _e1914 = local_47;
                                                phi_24638_ = (_e1914 * select(0.0069444445f, 0.0625f, _e1838));
                                                break;
                                            }
                                        }
                                        let _e1917 = phi_24638_;
                                        phi_24642_ = _e1917;
                                        break;
                                    }
                                }
                                let _e1919 = phi_24642_;
                                phi_24644_ = _e1919;
                                break;
                            }
                        }
                        let _e1921 = phi_24644_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1924 = local_27[_e1648];
                        phi_24670_ = mix(_e1632, _e1921, _e1645);
                        phi_24667_ = mix(_e1636, _e1924, vec3(_e1645));
                    } else {
                        phi_24670_ = mix(_e1632, 1f, _e1645);
                        phi_24667_ = _e1636;
                    }
                    let _e1929 = phi_24670_;
                    let _e1931 = phi_24667_;
                    phi_24669_ = _e1929;
                    phi_24666_ = _e1931;
                }
                let _e1933 = phi_24669_;
                let _e1935 = phi_24666_;
                let _e1938 = global.member_22[3u];
                phi_24672_ = select(vec3<f32>(1f, 1f, 1f), _e1935, vec3((_e1938 > 0.5f)));
                phi_24671_ = _e1933;
                break;
            }
        }
        let _e1943 = phi_24672_;
        let _e1945 = phi_24671_;
        phi_25537_ = _e1945;
        if (_e1945 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1949 = smoothstep(0f, 0.1f, dot(_e1303, _e1292));
                    let _e1952 = global.member_21[1u];
                    if ((_e1952 < 0.5f) || (_e1949 <= 0f)) {
                        phi_24717_ = 1f;
                        break;
                    }
                    let _e1958 = global.member_24[3u];
                    let _e1959 = i32(_e1958);
                    let _e1960 = global_3;
                    let _e1962 = vec2<i32>(_e1960.xy);
                    let _e1972 = i32(_e1952);
                    let _e1974 = local_48;
                    phi_24702_ = 0f;
                    phi_24701_ = 0f;
                    phi_24700_ = -1i;
                    loop {
                        let _e1978 = phi_24702_;
                        let _e1980 = phi_24701_;
                        let _e1982 = phi_24700_;
                        local_50 = _e1980;
                        local_51 = _e1980;
                        local_52 = _e1978;
                        if (_e1982 <= 1i) {
                            phi_24712_ = _e1980;
                            phi_24708_ = _e1978;
                            phi_24703_ = -1i;
                            loop {
                                let _e1985 = phi_24712_;
                                let _e1987 = phi_24708_;
                                let _e1989 = phi_24703_;
                                local_79 = _e1987;
                                local_80 = _e1985;
                                if (_e1989 <= 1i) {
                                    let _e1992 = ((_e1962 >> bitcast<vec2<u32>>(vec2(_e1959))) + vec2<i32>(_e1989, _e1982));
                                    let _e1994 = (_e1992.x < 0i);
                                    phi_8625_ = _e1994;
                                    if !(_e1994) {
                                        phi_8625_ = (_e1992.y < 0i);
                                    }
                                    let _e1999 = phi_8625_;
                                    phi_8633_ = _e1999;
                                    if !(_e1999) {
                                        phi_8633_ = (_e1992.x >= _e1972);
                                    }
                                    let _e2003 = phi_8633_;
                                    if _e2003 {
                                        phi_26695_ = _e1985;
                                        phi_26694_ = _e1987;
                                        continue;
                                    }
                                    let _e2008 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1962) / vec2(f32((1i << bitcast<u32>(_e1959))))) - vec2<f32>(_e1992)))), vec2<f32>(0f, 0f));
                                    let _e2011 = (_e2008.x * _e2008.y);
                                    let _e2017 = global_4.member[((_e1992.y * _e1972) + _e1992.x)];
                                    let _e2018 = (_e2011 <= 0f);
                                    phi_8670_ = _e2018;
                                    if !(_e2018) {
                                        let _e2023 = local_49;
                                        phi_8670_ = (abs((bitcast<f32>((_e2017 & 4294967040u)) - _e2023)) > ((0.01f * _e1974) + 0.002f));
                                    }
                                    let _e2028 = phi_8670_;
                                    if _e2028 {
                                        phi_26695_ = _e1985;
                                        phi_26694_ = _e1987;
                                        continue;
                                    }
                                    phi_26695_ = (_e1985 + _e2011);
                                    phi_26694_ = (_e1987 + (_e2011 * f32((_e2017 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2035 = phi_26695_;
                                    let _e2037 = phi_26694_;
                                    phi_24712_ = _e2035;
                                    phi_24708_ = _e2037;
                                    phi_24703_ = (_e1989 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9066 = local_79;
                            phi_24702_ = _e9066;
                            let _e9069 = local_80;
                            phi_24701_ = _e9069;
                            phi_24700_ = (_e1982 + 1i);
                        }
                    }
                    let _e2041 = local_50;
                    if (_e2041 <= 0f) {
                        phi_24717_ = 1f;
                        break;
                    }
                    let _e2044 = local_51;
                    let _e2047 = local_52;
                    phi_24717_ = mix(1f, (_e2047 / (255f * _e2044)), _e1949);
                    break;
                }
            }
            let _e2051 = phi_24717_;
            phi_25537_ = (_e1945 * _e2051);
        }
        let _e2054 = phi_25537_;
        phi_25536_ = _e2054;
        phi_25456_ = (_e916 * _e1943);
    }
    let _e2057 = phi_25536_;
    let _e2059 = phi_25456_;
    let _e2061 = global.member_5;
    let _e2065 = global.member_4[3u];
    let _e2066 = (_e2061.xyz * _e2065);
    let _e2067 = (_e921 > 0.5f);
    if _e2067 {
        phi_25148_ = 1f;
    } else {
        let _e2070 = global_10.member_4[3u];
        if _e314 {
            phi_25043_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e2075 = textureSampleGrad(global_24, global_7, _e462, _e460.xy, _e460.zw);
                phi_25043_ = (_e2075 * _e464.x);
            }
            let _e2078 = phi_25043_;
            phi_25145_ = _e2078;
            if (_e464.y > 0f) {
                let _e2083 = textureSampleGrad(global_24, global_7, _e458, _e456.xy, _e456.zw);
                phi_25145_ = (_e2078 + (_e2083 * _e464.y));
            }
            let _e2087 = phi_25145_;
            phi_25146_ = _e2087;
            if (_e464.z > 0f) {
                let _e2092 = textureSampleGrad(global_24, global_7, _e454, _e452.xy, _e452.zw);
                phi_25146_ = (_e2087 + (_e2092 * _e464.z));
            }
            let _e2096 = phi_25146_;
            phi_25147_ = _e2096;
        } else {
            let _e2097 = textureSample(global_24, global_7, _e310);
            phi_25147_ = _e2097;
        }
        let _e2099 = phi_25147_;
        phi_25148_ = (1f + (_e2070 * (_e2099.x - 1f)));
    }
    let _e2105 = phi_25148_;
    phi_25254_ = _e2105;
    if _e922 {
        let _e2108 = global_10.member_4[3u];
        if _e314 {
            phi_25173_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e2113 = textureSampleGrad(global_31, global_7, _e462, _e460.xy, _e460.zw);
                phi_25173_ = (_e2113 * _e464.x);
            }
            let _e2116 = phi_25173_;
            phi_25185_ = _e2116;
            if (_e464.y > 0f) {
                let _e2121 = textureSampleGrad(global_31, global_7, _e458, _e456.xy, _e456.zw);
                phi_25185_ = (_e2116 + (_e2121 * _e464.y));
            }
            let _e2125 = phi_25185_;
            phi_25186_ = _e2125;
            if (_e464.z > 0f) {
                let _e2130 = textureSampleGrad(global_31, global_7, _e454, _e452.xy, _e452.zw);
                phi_25186_ = (_e2125 + (_e2130 * _e464.z));
            }
            let _e2134 = phi_25186_;
            phi_25187_ = _e2134;
        } else {
            let _e2135 = textureSample(global_31, global_7, _e310);
            phi_25187_ = _e2135;
        }
        let _e2137 = phi_25187_;
        phi_25254_ = ((1f + (_e2108 * (_e2137.x - 1f))) * _e965.w);
    }
    let _e2145 = phi_25254_;
    let _e2147 = global_12[3u];
    let _e2148 = abs(_e2147);
    phi_25639_ = _e2145;
    if (_e2148 > 0f) {
        phi_25639_ = (_e2145 * min(_e2148, 1f));
    }
    let _e2153 = phi_25639_;
    if !(_e1273) {
        let _e2155 = dot(_e1288, _e1292);
        let _e2162 = global_10.member_1[3u];
        let _e2166 = global_10.member_1[2u];
        let _e2173 = global.member_29[0u];
        let _e2174 = (_e2173 > 0.5f);
        if _e2174 {
            let _e2176 = global.member_29;
            let _e2183 = ((_e2176.z * _e1288.x) - (_e2176.w * _e1288.z));
            let _e2187 = ((_e2176.w * _e1288.x) + (_e2176.z * _e1288.z));
            let _e2191 = (1.092548f * _e2183);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1288.y), (0.488603f * _e2187), (0.488603f * _e2183), (_e2191 * _e1288.y), ((1.092548f * _e1288.y) * _e2187), (0.315392f * (((3f * _e2187) * _e2187) - 1f)), (_e2191 * _e2187), (0.546274f * ((_e2183 * _e2183) - (_e1288.y * _e1288.y))));
            phi_26196_ = vec3<f32>(0f, 0f, 0f);
            phi_26195_ = 0i;
            loop {
                let _e2206 = phi_26196_;
                let _e2208 = phi_26195_;
                local_53 = _e2206;
                if (_e2208 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2212 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2208, 0i)), 0i);
                    let _e2215 = local_21[_e2208];
                    phi_26196_ = (_e2206 + (_e2212.xyz * _e2215));
                    phi_26195_ = (_e2208 + 1i);
                }
            }
            let _e2220 = local_53;
            let _e2224 = global.member_29[1u];
            phi_26197_ = (max(_e2220, vec3<f32>(0f, 0f, 0f)) * _e2224);
        } else {
            let _e2227 = global.member_9;
            let _e2230 = global.member_8;
            let _e2239 = global.member_8[3u];
            phi_26197_ = (mix(_e2227.xyz, _e2230.xyz, vec3(((_e1288.y * 0.5f) + 0.5f))) * _e2239);
        }
        let _e2242 = phi_26197_;
        let _e2248 = ((_e2059 * ((_e2242 * _e2153) + ((_e2066 * max(_e2155, 0f)) * _e2057))) + ((_e2066 * ((pow(max(dot(_e1288, _e1300), 0f), _e2162) * _e2166) * step(0f, _e2155))) * _e2057));
        let _e2251 = global.member_34[1u];
        phi_26224_ = _e2248;
        if (_e2251 > 0.5f) {
            if _e2174 {
                let _e2254 = global.member_29;
                let _e2261 = ((_e2254.z * _e1288.x) - (_e2254.w * _e1288.z));
                let _e2265 = ((_e2254.w * _e1288.x) + (_e2254.z * _e1288.z));
                let _e2269 = (1.092548f * _e2261);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1288.y), (0.488603f * _e2265), (0.488603f * _e2261), (_e2269 * _e1288.y), ((1.092548f * _e1288.y) * _e2265), (0.315392f * (((3f * _e2265) * _e2265) - 1f)), (_e2269 * _e2265), (0.546274f * ((_e2261 * _e2261) - (_e1288.y * _e1288.y))));
                phi_26207_ = vec3<f32>(0f, 0f, 0f);
                phi_26206_ = 0i;
                loop {
                    let _e2284 = phi_26207_;
                    let _e2286 = phi_26206_;
                    local_54 = _e2284;
                    if (_e2286 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2290 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2286, 0i)), 0i);
                        let _e2293 = local_20[_e2286];
                        phi_26207_ = (_e2284 + (_e2290.xyz * _e2293));
                        phi_26206_ = (_e2286 + 1i);
                    }
                }
                let _e2298 = local_54;
                let _e2302 = global.member_29[1u];
                phi_26208_ = (max(_e2298, vec3<f32>(0f, 0f, 0f)) * _e2302);
            } else {
                let _e2305 = global.member_9;
                let _e2308 = global.member_8;
                let _e2317 = global.member_8[3u];
                phi_26208_ = (mix(_e2305.xyz, _e2308.xyz, vec3(((_e1288.y * 0.5f) + 0.5f))) * _e2317);
            }
            let _e2320 = phi_26208_;
            let _e2324 = global.member_34[0u];
            phi_26214_ = _e2320;
            phi_26213_ = 0i;
            loop {
                let _e2327 = phi_26214_;
                let _e2329 = phi_26213_;
                local_55 = _e2327;
                if (_e2329 < i32(_e2251)) {
                    let _e2332 = (8i * (i32(_e2324) + _e2329));
                    let _e2336 = global_5.member[(_e2332 + 3i)];
                    let _e2337 = bitcast<vec4<f32>>(_e2336);
                    let _e2340 = global_5.member[_e2332];
                    let _e2341 = bitcast<vec4<f32>>(_e2340);
                    let _e2345 = global_5.member[(_e2332 + 1i)];
                    let _e2346 = bitcast<vec4<f32>>(_e2345);
                    let _e2350 = global_5.member[(_e2332 + 2i)];
                    let _e2351 = bitcast<vec4<f32>>(_e2350);
                    let _e2352 = _e2341.xyz;
                    let _e2356 = _e2346.xyz;
                    let _e2360 = _e2351.xyz;
                    let _e2364 = vec3<f32>((dot(_e2352, _e1296) + _e2341.w), (dot(_e2356, _e1296) + _e2346.w), (dot(_e2360, _e1296) + _e2351.w));
                    let _e2365 = _e2337.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2369 = (_e2365 - abs(_e2364));
                            let _e2374 = min(_e2369.x, min(_e2369.y, _e2369.z));
                            if (_e2374 <= 0f) {
                                phi_26683_ = 0f;
                                break;
                            }
                            if (_e2337.w <= 0f) {
                                phi_26683_ = 1f;
                                break;
                            }
                            let _e2378 = min((_e2374 / _e2337.w), 1f);
                            phi_26683_ = ((_e2378 * _e2378) * (3f - (2f * _e2378)));
                            break;
                        }
                    }
                    let _e2384 = phi_26683_;
                    if (_e2384 <= 0f) {
                        phi_26726_ = _e2327;
                        continue;
                    }
                    let _e2389 = global_5.member[(_e2332 + 4i)];
                    let _e2391 = bitcast<vec4<f32>>(_e2389).xyz;
                    let _e2395 = global_5.member[(_e2332 + 5i)];
                    let _e2396 = bitcast<vec4<f32>>(_e2395);
                    let _e2401 = global_5.member[(_e2332 + 6i)][0u];
                    let _e2402 = bitcast<i32>(_e2401);
                    let _e2403 = dot(_e2352, _e1288);
                    let _e2404 = dot(_e2356, _e1288);
                    let _e2405 = dot(_e2360, _e1288);
                    let _e2406 = vec3<f32>(_e2403, _e2404, _e2405);
                    let _e2412 = ((_e1296 + (_e1288 * _e2396.x)) + (_e1298 * _e2396.y));
                    let _e2427 = clamp(((((vec3<f32>((dot(_e2352, _e2412) + _e2341.w), (dot(_e2356, _e2412) + _e2346.w), (dot(_e2360, _e2412) + _e2351.w)) + _e2365) / max((_e2365 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2391) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2391 - vec3<f32>(1f, 1f, 1f)));
                    let _e2428 = vec3<i32>(_e2391);
                    let _e2432 = min(vec3<i32>(_e2427), max((_e2428 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2434 = (_e2427 - vec3<f32>(_e2432));
                    let _e2435 = (0.488603f * _e2404);
                    let _e2436 = (0.488603f * _e2405);
                    let _e2437 = (0.488603f * _e2403);
                    let _e2438 = (1.092548f * _e2403);
                    let _e2439 = (_e2438 * _e2404);
                    let _e2441 = ((1.092548f * _e2404) * _e2405);
                    let _e2445 = (0.315392f * (((3f * _e2405) * _e2405) - 1f));
                    let _e2446 = (_e2438 * _e2405);
                    let _e2450 = (0.546274f * ((_e2403 * _e2403) - (_e2404 * _e2404)));
                    let _e2451 = (_e2428 - vec3<i32>(1i, 1i, 1i));
                    let _e2452 = min(_e2432, _e2451);
                    let _e2463 = (_e2402 + ((_e2452.x + (_e2428.x * (_e2452.y + (_e2428.y * _e2452.z)))) * 4i));
                    let _e2464 = (vec3<f32>(1f, 1f, 1f) - _e2434);
                    let _e2471 = ((((((vec3<f32>(_e2452) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2391) * _e2365) * 2f) - _e2365) - _e2364);
                    let _e2477 = (dot((_e2471 * inverseSqrt(max(dot(_e2471, _e2471), 0.0000000001f))), _e2406) + 1f);
                    let _e2480 = (_e2464.x * _e2464.y);
                    let _e2487 = (_e2463 + 3i);
                    let _e2491 = global_5.member[_e2487][1u];
                    let _e2496 = (((_e2480 * _e2464.z) * ((0.25f * (_e2477 * _e2477)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2491).y > 0.5f)));
                    let _e2499 = global_5.member[_e2463];
                    let _e2503 = global_5.member[(_e2463 + 1i)];
                    let _e2507 = global_5.member[(_e2463 + 2i)];
                    let _e2510 = global_5.member[_e2487];
                    let _e2512 = unpack2x16float(_e2499.x);
                    let _e2514 = unpack2x16float(_e2499.y);
                    let _e2516 = unpack2x16float(_e2499.z);
                    let _e2518 = unpack2x16float(_e2499.w);
                    let _e2520 = unpack2x16float(_e2503.x);
                    let _e2522 = unpack2x16float(_e2503.y);
                    let _e2524 = unpack2x16float(_e2503.z);
                    let _e2526 = unpack2x16float(_e2503.w);
                    let _e2528 = unpack2x16float(_e2507.x);
                    let _e2530 = unpack2x16float(_e2507.y);
                    let _e2532 = unpack2x16float(_e2507.z);
                    let _e2534 = unpack2x16float(_e2507.w);
                    let _e2536 = unpack2x16float(_e2510.x);
                    let _e2592 = ((((((((((vec3<f32>(_e2512.x, _e2512.y, _e2514.x) * 0.282095f) + (vec3<f32>(_e2514.y, _e2516.x, _e2516.y) * _e2435)) + (vec3<f32>(_e2518.x, _e2518.y, _e2520.x) * _e2436)) + (vec3<f32>(_e2520.y, _e2522.x, _e2522.y) * _e2437)) + (vec3<f32>(_e2524.x, _e2524.y, _e2526.x) * _e2439)) + (vec3<f32>(_e2526.y, _e2528.x, _e2528.y) * _e2441)) + (vec3<f32>(_e2530.x, _e2530.y, _e2532.x) * _e2445)) + (vec3<f32>(_e2532.y, _e2534.x, _e2534.y) * _e2446)) + (vec3<f32>(_e2536.x, _e2536.y, unpack2x16float(_e2510.y).x) * _e2450)) * _e2496);
                    let _e2598 = min((_e2432 + vec3<i32>(1i, 0i, 0i)), _e2451);
                    let _e2607 = (_e2402 + ((_e2598.x + (_e2428.x * (_e2598.y + (_e2428.y * _e2598.z)))) * 4i));
                    let _e2614 = ((((((vec3<f32>(_e2598) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2391) * _e2365) * 2f) - _e2365) - _e2364);
                    let _e2620 = (dot((_e2614 * inverseSqrt(max(dot(_e2614, _e2614), 0.0000000001f))), _e2406) + 1f);
                    let _e2622 = (_e2434.x * _e2464.y);
                    let _e2628 = (_e2607 + 3i);
                    let _e2632 = global_5.member[_e2628][1u];
                    let _e2637 = (((_e2622 * _e2464.z) * ((0.25f * (_e2620 * _e2620)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2632).y > 0.5f)));
                    let _e2640 = global_5.member[_e2607];
                    let _e2644 = global_5.member[(_e2607 + 1i)];
                    let _e2648 = global_5.member[(_e2607 + 2i)];
                    let _e2651 = global_5.member[_e2628];
                    let _e2653 = unpack2x16float(_e2640.x);
                    let _e2655 = unpack2x16float(_e2640.y);
                    let _e2657 = unpack2x16float(_e2640.z);
                    let _e2659 = unpack2x16float(_e2640.w);
                    let _e2661 = unpack2x16float(_e2644.x);
                    let _e2663 = unpack2x16float(_e2644.y);
                    let _e2665 = unpack2x16float(_e2644.z);
                    let _e2667 = unpack2x16float(_e2644.w);
                    let _e2669 = unpack2x16float(_e2648.x);
                    let _e2671 = unpack2x16float(_e2648.y);
                    let _e2673 = unpack2x16float(_e2648.z);
                    let _e2675 = unpack2x16float(_e2648.w);
                    let _e2677 = unpack2x16float(_e2651.x);
                    let _e2733 = ((((((((((vec3<f32>(_e2653.x, _e2653.y, _e2655.x) * 0.282095f) + (vec3<f32>(_e2655.y, _e2657.x, _e2657.y) * _e2435)) + (vec3<f32>(_e2659.x, _e2659.y, _e2661.x) * _e2436)) + (vec3<f32>(_e2661.y, _e2663.x, _e2663.y) * _e2437)) + (vec3<f32>(_e2665.x, _e2665.y, _e2667.x) * _e2439)) + (vec3<f32>(_e2667.y, _e2669.x, _e2669.y) * _e2441)) + (vec3<f32>(_e2671.x, _e2671.y, _e2673.x) * _e2445)) + (vec3<f32>(_e2673.y, _e2675.x, _e2675.y) * _e2446)) + (vec3<f32>(_e2677.x, _e2677.y, unpack2x16float(_e2651.y).x) * _e2450)) * _e2637);
                    let _e2740 = min((_e2432 + vec3<i32>(0i, 1i, 0i)), _e2451);
                    let _e2749 = (_e2402 + ((_e2740.x + (_e2428.x * (_e2740.y + (_e2428.y * _e2740.z)))) * 4i));
                    let _e2756 = ((((((vec3<f32>(_e2740) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2391) * _e2365) * 2f) - _e2365) - _e2364);
                    let _e2762 = (dot((_e2756 * inverseSqrt(max(dot(_e2756, _e2756), 0.0000000001f))), _e2406) + 1f);
                    let _e2764 = (_e2464.x * _e2434.y);
                    let _e2770 = (_e2749 + 3i);
                    let _e2774 = global_5.member[_e2770][1u];
                    let _e2779 = (((_e2764 * _e2464.z) * ((0.25f * (_e2762 * _e2762)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2774).y > 0.5f)));
                    let _e2782 = global_5.member[_e2749];
                    let _e2786 = global_5.member[(_e2749 + 1i)];
                    let _e2790 = global_5.member[(_e2749 + 2i)];
                    let _e2793 = global_5.member[_e2770];
                    let _e2795 = unpack2x16float(_e2782.x);
                    let _e2797 = unpack2x16float(_e2782.y);
                    let _e2799 = unpack2x16float(_e2782.z);
                    let _e2801 = unpack2x16float(_e2782.w);
                    let _e2803 = unpack2x16float(_e2786.x);
                    let _e2805 = unpack2x16float(_e2786.y);
                    let _e2807 = unpack2x16float(_e2786.z);
                    let _e2809 = unpack2x16float(_e2786.w);
                    let _e2811 = unpack2x16float(_e2790.x);
                    let _e2813 = unpack2x16float(_e2790.y);
                    let _e2815 = unpack2x16float(_e2790.z);
                    let _e2817 = unpack2x16float(_e2790.w);
                    let _e2819 = unpack2x16float(_e2793.x);
                    let _e2875 = ((((((((((vec3<f32>(_e2795.x, _e2795.y, _e2797.x) * 0.282095f) + (vec3<f32>(_e2797.y, _e2799.x, _e2799.y) * _e2435)) + (vec3<f32>(_e2801.x, _e2801.y, _e2803.x) * _e2436)) + (vec3<f32>(_e2803.y, _e2805.x, _e2805.y) * _e2437)) + (vec3<f32>(_e2807.x, _e2807.y, _e2809.x) * _e2439)) + (vec3<f32>(_e2809.y, _e2811.x, _e2811.y) * _e2441)) + (vec3<f32>(_e2813.x, _e2813.y, _e2815.x) * _e2445)) + (vec3<f32>(_e2815.y, _e2817.x, _e2817.y) * _e2446)) + (vec3<f32>(_e2819.x, _e2819.y, unpack2x16float(_e2793.y).x) * _e2450)) * _e2779);
                    let _e2882 = min((_e2432 + vec3<i32>(1i, 1i, 0i)), _e2451);
                    let _e2891 = (_e2402 + ((_e2882.x + (_e2428.x * (_e2882.y + (_e2428.y * _e2882.z)))) * 4i));
                    let _e2898 = ((((((vec3<f32>(_e2882) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2391) * _e2365) * 2f) - _e2365) - _e2364);
                    let _e2904 = (dot((_e2898 * inverseSqrt(max(dot(_e2898, _e2898), 0.0000000001f))), _e2406) + 1f);
                    let _e2905 = (_e2434.x * _e2434.y);
                    let _e2911 = (_e2891 + 3i);
                    let _e2915 = global_5.member[_e2911][1u];
                    let _e2920 = (((_e2905 * _e2464.z) * ((0.25f * (_e2904 * _e2904)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2915).y > 0.5f)));
                    let _e2923 = global_5.member[_e2891];
                    let _e2927 = global_5.member[(_e2891 + 1i)];
                    let _e2931 = global_5.member[(_e2891 + 2i)];
                    let _e2934 = global_5.member[_e2911];
                    let _e2936 = unpack2x16float(_e2923.x);
                    let _e2938 = unpack2x16float(_e2923.y);
                    let _e2940 = unpack2x16float(_e2923.z);
                    let _e2942 = unpack2x16float(_e2923.w);
                    let _e2944 = unpack2x16float(_e2927.x);
                    let _e2946 = unpack2x16float(_e2927.y);
                    let _e2948 = unpack2x16float(_e2927.z);
                    let _e2950 = unpack2x16float(_e2927.w);
                    let _e2952 = unpack2x16float(_e2931.x);
                    let _e2954 = unpack2x16float(_e2931.y);
                    let _e2956 = unpack2x16float(_e2931.z);
                    let _e2958 = unpack2x16float(_e2931.w);
                    let _e2960 = unpack2x16float(_e2934.x);
                    let _e3016 = ((((((((((vec3<f32>(_e2936.x, _e2936.y, _e2938.x) * 0.282095f) + (vec3<f32>(_e2938.y, _e2940.x, _e2940.y) * _e2435)) + (vec3<f32>(_e2942.x, _e2942.y, _e2944.x) * _e2436)) + (vec3<f32>(_e2944.y, _e2946.x, _e2946.y) * _e2437)) + (vec3<f32>(_e2948.x, _e2948.y, _e2950.x) * _e2439)) + (vec3<f32>(_e2950.y, _e2952.x, _e2952.y) * _e2441)) + (vec3<f32>(_e2954.x, _e2954.y, _e2956.x) * _e2445)) + (vec3<f32>(_e2956.y, _e2958.x, _e2958.y) * _e2446)) + (vec3<f32>(_e2960.x, _e2960.y, unpack2x16float(_e2934.y).x) * _e2450)) * _e2920);
                    let _e3023 = min((_e2432 + vec3<i32>(0i, 0i, 1i)), _e2451);
                    let _e3032 = (_e2402 + ((_e3023.x + (_e2428.x * (_e3023.y + (_e2428.y * _e3023.z)))) * 4i));
                    let _e3039 = ((((((vec3<f32>(_e3023) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2391) * _e2365) * 2f) - _e2365) - _e2364);
                    let _e3045 = (dot((_e3039 * inverseSqrt(max(dot(_e3039, _e3039), 0.0000000001f))), _e2406) + 1f);
                    let _e3052 = (_e3032 + 3i);
                    let _e3056 = global_5.member[_e3052][1u];
                    let _e3061 = (((_e2480 * _e2434.z) * ((0.25f * (_e3045 * _e3045)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3056).y > 0.5f)));
                    let _e3064 = global_5.member[_e3032];
                    let _e3068 = global_5.member[(_e3032 + 1i)];
                    let _e3072 = global_5.member[(_e3032 + 2i)];
                    let _e3075 = global_5.member[_e3052];
                    let _e3077 = unpack2x16float(_e3064.x);
                    let _e3079 = unpack2x16float(_e3064.y);
                    let _e3081 = unpack2x16float(_e3064.z);
                    let _e3083 = unpack2x16float(_e3064.w);
                    let _e3085 = unpack2x16float(_e3068.x);
                    let _e3087 = unpack2x16float(_e3068.y);
                    let _e3089 = unpack2x16float(_e3068.z);
                    let _e3091 = unpack2x16float(_e3068.w);
                    let _e3093 = unpack2x16float(_e3072.x);
                    let _e3095 = unpack2x16float(_e3072.y);
                    let _e3097 = unpack2x16float(_e3072.z);
                    let _e3099 = unpack2x16float(_e3072.w);
                    let _e3101 = unpack2x16float(_e3075.x);
                    let _e3157 = ((((((((((vec3<f32>(_e3077.x, _e3077.y, _e3079.x) * 0.282095f) + (vec3<f32>(_e3079.y, _e3081.x, _e3081.y) * _e2435)) + (vec3<f32>(_e3083.x, _e3083.y, _e3085.x) * _e2436)) + (vec3<f32>(_e3085.y, _e3087.x, _e3087.y) * _e2437)) + (vec3<f32>(_e3089.x, _e3089.y, _e3091.x) * _e2439)) + (vec3<f32>(_e3091.y, _e3093.x, _e3093.y) * _e2441)) + (vec3<f32>(_e3095.x, _e3095.y, _e3097.x) * _e2445)) + (vec3<f32>(_e3097.y, _e3099.x, _e3099.y) * _e2446)) + (vec3<f32>(_e3101.x, _e3101.y, unpack2x16float(_e3075.y).x) * _e2450)) * _e3061);
                    let _e3164 = min((_e2432 + vec3<i32>(1i, 0i, 1i)), _e2451);
                    let _e3173 = (_e2402 + ((_e3164.x + (_e2428.x * (_e3164.y + (_e2428.y * _e3164.z)))) * 4i));
                    let _e3180 = ((((((vec3<f32>(_e3164) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2391) * _e2365) * 2f) - _e2365) - _e2364);
                    let _e3186 = (dot((_e3180 * inverseSqrt(max(dot(_e3180, _e3180), 0.0000000001f))), _e2406) + 1f);
                    let _e3192 = (_e3173 + 3i);
                    let _e3196 = global_5.member[_e3192][1u];
                    let _e3201 = (((_e2622 * _e2434.z) * ((0.25f * (_e3186 * _e3186)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3196).y > 0.5f)));
                    let _e3204 = global_5.member[_e3173];
                    let _e3208 = global_5.member[(_e3173 + 1i)];
                    let _e3212 = global_5.member[(_e3173 + 2i)];
                    let _e3215 = global_5.member[_e3192];
                    let _e3217 = unpack2x16float(_e3204.x);
                    let _e3219 = unpack2x16float(_e3204.y);
                    let _e3221 = unpack2x16float(_e3204.z);
                    let _e3223 = unpack2x16float(_e3204.w);
                    let _e3225 = unpack2x16float(_e3208.x);
                    let _e3227 = unpack2x16float(_e3208.y);
                    let _e3229 = unpack2x16float(_e3208.z);
                    let _e3231 = unpack2x16float(_e3208.w);
                    let _e3233 = unpack2x16float(_e3212.x);
                    let _e3235 = unpack2x16float(_e3212.y);
                    let _e3237 = unpack2x16float(_e3212.z);
                    let _e3239 = unpack2x16float(_e3212.w);
                    let _e3241 = unpack2x16float(_e3215.x);
                    let _e3297 = ((((((((((vec3<f32>(_e3217.x, _e3217.y, _e3219.x) * 0.282095f) + (vec3<f32>(_e3219.y, _e3221.x, _e3221.y) * _e2435)) + (vec3<f32>(_e3223.x, _e3223.y, _e3225.x) * _e2436)) + (vec3<f32>(_e3225.y, _e3227.x, _e3227.y) * _e2437)) + (vec3<f32>(_e3229.x, _e3229.y, _e3231.x) * _e2439)) + (vec3<f32>(_e3231.y, _e3233.x, _e3233.y) * _e2441)) + (vec3<f32>(_e3235.x, _e3235.y, _e3237.x) * _e2445)) + (vec3<f32>(_e3237.y, _e3239.x, _e3239.y) * _e2446)) + (vec3<f32>(_e3241.x, _e3241.y, unpack2x16float(_e3215.y).x) * _e2450)) * _e3201);
                    let _e3304 = min((_e2432 + vec3<i32>(0i, 1i, 1i)), _e2451);
                    let _e3313 = (_e2402 + ((_e3304.x + (_e2428.x * (_e3304.y + (_e2428.y * _e3304.z)))) * 4i));
                    let _e3320 = ((((((vec3<f32>(_e3304) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2391) * _e2365) * 2f) - _e2365) - _e2364);
                    let _e3326 = (dot((_e3320 * inverseSqrt(max(dot(_e3320, _e3320), 0.0000000001f))), _e2406) + 1f);
                    let _e3332 = (_e3313 + 3i);
                    let _e3336 = global_5.member[_e3332][1u];
                    let _e3341 = (((_e2764 * _e2434.z) * ((0.25f * (_e3326 * _e3326)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3336).y > 0.5f)));
                    let _e3344 = global_5.member[_e3313];
                    let _e3348 = global_5.member[(_e3313 + 1i)];
                    let _e3352 = global_5.member[(_e3313 + 2i)];
                    let _e3355 = global_5.member[_e3332];
                    let _e3357 = unpack2x16float(_e3344.x);
                    let _e3359 = unpack2x16float(_e3344.y);
                    let _e3361 = unpack2x16float(_e3344.z);
                    let _e3363 = unpack2x16float(_e3344.w);
                    let _e3365 = unpack2x16float(_e3348.x);
                    let _e3367 = unpack2x16float(_e3348.y);
                    let _e3369 = unpack2x16float(_e3348.z);
                    let _e3371 = unpack2x16float(_e3348.w);
                    let _e3373 = unpack2x16float(_e3352.x);
                    let _e3375 = unpack2x16float(_e3352.y);
                    let _e3377 = unpack2x16float(_e3352.z);
                    let _e3379 = unpack2x16float(_e3352.w);
                    let _e3381 = unpack2x16float(_e3355.x);
                    let _e3437 = ((((((((((vec3<f32>(_e3357.x, _e3357.y, _e3359.x) * 0.282095f) + (vec3<f32>(_e3359.y, _e3361.x, _e3361.y) * _e2435)) + (vec3<f32>(_e3363.x, _e3363.y, _e3365.x) * _e2436)) + (vec3<f32>(_e3365.y, _e3367.x, _e3367.y) * _e2437)) + (vec3<f32>(_e3369.x, _e3369.y, _e3371.x) * _e2439)) + (vec3<f32>(_e3371.y, _e3373.x, _e3373.y) * _e2441)) + (vec3<f32>(_e3375.x, _e3375.y, _e3377.x) * _e2445)) + (vec3<f32>(_e3377.y, _e3379.x, _e3379.y) * _e2446)) + (vec3<f32>(_e3381.x, _e3381.y, unpack2x16float(_e3355.y).x) * _e2450)) * _e3341);
                    let _e3444 = min((_e2432 + vec3<i32>(1i, 1i, 1i)), _e2451);
                    let _e3453 = (_e2402 + ((_e3444.x + (_e2428.x * (_e3444.y + (_e2428.y * _e3444.z)))) * 4i));
                    let _e3460 = ((((((vec3<f32>(_e3444) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2391) * _e2365) * 2f) - _e2365) - _e2364);
                    let _e3466 = (dot((_e3460 * inverseSqrt(max(dot(_e3460, _e3460), 0.0000000001f))), _e2406) + 1f);
                    let _e3472 = (_e3453 + 3i);
                    let _e3476 = global_5.member[_e3472][1u];
                    let _e3481 = (((_e2905 * _e2434.z) * ((0.25f * (_e3466 * _e3466)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3476).y > 0.5f)));
                    let _e3484 = global_5.member[_e3453];
                    let _e3488 = global_5.member[(_e3453 + 1i)];
                    let _e3492 = global_5.member[(_e3453 + 2i)];
                    let _e3495 = global_5.member[_e3472];
                    let _e3497 = unpack2x16float(_e3484.x);
                    let _e3499 = unpack2x16float(_e3484.y);
                    let _e3501 = unpack2x16float(_e3484.z);
                    let _e3503 = unpack2x16float(_e3484.w);
                    let _e3505 = unpack2x16float(_e3488.x);
                    let _e3507 = unpack2x16float(_e3488.y);
                    let _e3509 = unpack2x16float(_e3488.z);
                    let _e3511 = unpack2x16float(_e3488.w);
                    let _e3513 = unpack2x16float(_e3492.x);
                    let _e3515 = unpack2x16float(_e3492.y);
                    let _e3517 = unpack2x16float(_e3492.z);
                    let _e3519 = unpack2x16float(_e3492.w);
                    let _e3521 = unpack2x16float(_e3495.x);
                    let _e3577 = ((((((((((vec3<f32>(_e3497.x, _e3497.y, _e3499.x) * 0.282095f) + (vec3<f32>(_e3499.y, _e3501.x, _e3501.y) * _e2435)) + (vec3<f32>(_e3503.x, _e3503.y, _e3505.x) * _e2436)) + (vec3<f32>(_e3505.y, _e3507.x, _e3507.y) * _e2437)) + (vec3<f32>(_e3509.x, _e3509.y, _e3511.x) * _e2439)) + (vec3<f32>(_e3511.y, _e3513.x, _e3513.y) * _e2441)) + (vec3<f32>(_e3515.x, _e3515.y, _e3517.x) * _e2445)) + (vec3<f32>(_e3517.y, _e3519.x, _e3519.y) * _e2446)) + (vec3<f32>(_e3521.x, _e3521.y, unpack2x16float(_e3495.y).x) * _e2450)) * _e3481);
                    let _e3582 = (((((((vec4<f32>(_e2592.x, _e2592.y, _e2592.z, _e2496) + vec4<f32>(_e2733.x, _e2733.y, _e2733.z, _e2637)) + vec4<f32>(_e2875.x, _e2875.y, _e2875.z, _e2779)) + vec4<f32>(_e3016.x, _e3016.y, _e3016.z, _e2920)) + vec4<f32>(_e3157.x, _e3157.y, _e3157.z, _e3061)) + vec4<f32>(_e3297.x, _e3297.y, _e3297.z, _e3201)) + vec4<f32>(_e3437.x, _e3437.y, _e3437.z, _e3341)) + vec4<f32>(_e3577.x, _e3577.y, _e3577.z, _e3481));
                    phi_26727_ = _e2327;
                    if (_e3582.w > 0.00001f) {
                        phi_26727_ = mix(_e2327, ((max(_e3582.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3582.w)) * _e2396.z), vec3(_e2384));
                    }
                    let _e3594 = phi_26727_;
                    phi_26726_ = _e3594;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3596 = phi_26726_;
                    phi_26214_ = _e3596;
                    phi_26213_ = (_e2329 + 1i);
                }
            }
            let _e3599 = local_55;
            phi_26224_ = (_e2248 + ((_e2059 * (_e3599 - _e2320)) * _e2153));
        }
        let _e3605 = phi_26224_;
        let _e3608 = global.member_13[3u];
        phi_26223_ = _e3605;
        if (_e3608 > 0.5f) {
            let _e3611 = global.member_11;
            let _e3616 = global.member_11[3u];
            let _e3618 = global_3;
            let _e3619 = _e3618.xy;
            let _e3621 = global.member_12;
            let _e3626 = global.member_13;
            let _e3629 = clamp(floor((_e3619 * _e3621.xy)), vec2<f32>(0f, 0f), (_e3626.xy - vec2<f32>(1f, 1f)));
            let _e3634 = global.member_12[2u];
            let _e3638 = global.member_12[3u];
            let _e3643 = global.member_13[2u];
            let _e3648 = global.member_13[1u];
            let _e3654 = global.member_13[0u];
            let _e3658 = u32(((((clamp(floor(((log2(max((dot(_e3611.xyz, _e1296) + _e3616), 0.000001f)) * _e3634) + _e3638)), 0f, (_e3643 - 1f)) * _e3648) + _e3629.y) * _e3654) + _e3629.x));
            let _e3665 = global_22.member[(_e3658 >> bitcast<u32>(2i))][(_e3658 & 3u)];
            let _e3666 = (_e3665 & 65535u);
            phi_26225_ = _e3605;
            phi_26221_ = _e3666;
            loop {
                let _e3670 = phi_26225_;
                let _e3672 = phi_26221_;
                local_84 = _e3670;
                if (_e3672 < (_e3666 + (_e3665 >> bitcast<u32>(16i)))) {
                    let _e3675 = (_e3672 / 3u);
                    let _e3682 = global_23.member[(_e3675 >> bitcast<u32>(2i))][(_e3675 & 3u)];
                    let _e3688 = ((_e3682 >> bitcast<u32>(((_e3672 - (_e3675 * 3u)) * 10u))) & 1023u);
                    let _e3691 = global_18.member[_e3688];
                    let _e3693 = (_e3691.xyz - _e1296);
                    let _e3694 = dot(_e3693, _e3693);
                    let _e3696 = (_e3694 * _e3691.w);
                    let _e3699 = clamp((1f - (_e3696 * _e3696)), 0f, 1f);
                    let _e3702 = (_e3693 * inverseSqrt(max(_e3694, 0.00000001f)));
                    let _e3705 = global_20.member[_e3688];
                    let _e3708 = global_21.member[_e3688];
                    let _e3716 = clamp(((dot(-(_e3702), _e3708.xyz) * _e3705.w) + _e3708.w), 0f, 1f);
                    let _e3723 = (_e3705.xyz * ((((_e3699 * _e3699) * _e3716) * _e3716) / max(_e3694, 0.0001f)));
                    phi_26640_ = _e3723;
                    if _e1306 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3727 = global.member_21[2u];
                                let _e3728 = u32(_e3727);
                                if (_e3688 < _e3728) {
                                    let _e3732 = global.member_26[_e3688];
                                    let _e3735 = global.member_15[_e3688];
                                    let _e3744 = (_e3732.z * max((_e3735 * vec4<f32>(_e1296.x, _e1296.y, _e1296.z, 1f)).w, 0f));
                                    let _e3747 = global.member_25[0u];
                                    let _e3753 = global.member_25[1u];
                                    let _e3756 = ((_e1296 + (_e1303 * (_e3744 * _e3747))) + (_e3702 * (_e3744 * _e3753)));
                                    let _e3761 = (_e3735 * vec4<f32>(_e3756.x, _e3756.y, _e3756.z, 1f));
                                    if (_e3761.w <= 0f) {
                                        phi_26577_ = 1f;
                                        break;
                                    }
                                    let _e3766 = (_e3761.xyz / vec3(_e3761.w));
                                    let _e3768 = (_e3766.x < 0f);
                                    phi_12136_ = _e3768;
                                    if !(_e3768) {
                                        phi_12136_ = (_e3766.x > 1f);
                                    }
                                    let _e3772 = phi_12136_;
                                    phi_12143_ = _e3772;
                                    if !(_e3772) {
                                        phi_12143_ = (_e3766.y < 0f);
                                    }
                                    let _e3777 = phi_12143_;
                                    phi_12150_ = _e3777;
                                    if !(_e3777) {
                                        phi_12150_ = (_e3766.y > 1f);
                                    }
                                    let _e3782 = phi_12150_;
                                    phi_12157_ = _e3782;
                                    if !(_e3782) {
                                        phi_12157_ = (_e3766.z > 1f);
                                    }
                                    let _e3787 = phi_12157_;
                                    if _e3787 {
                                        phi_26577_ = 1f;
                                        break;
                                    }
                                    let _e3790 = _e3732.xy;
                                    let _e3792 = global.member_23;
                                    let _e3793 = _e3792.zw;
                                    let _e3796 = global.member_25[3u];
                                    let _e3798 = (_e3790 + (_e3766.xy * _e3793));
                                    let _e3800 = global.member_22;
                                    let _e3801 = _e3800.xy;
                                    let _e3802 = (_e3801 * 0.5f);
                                    let _e3803 = (_e3790 + _e3802);
                                    let _e3805 = ((_e3790 + _e3793) - _e3802);
                                    let _e3810 = vec4<f32>(_e3803.x, _e3803.y, _e3805.x, _e3805.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3814 = global.member_25[2u];
                                            let _e3815 = i32(_e3814);
                                            if (_e3815 > 0i) {
                                                let _e3820 = global.member_10[3u];
                                                let _e3828 = (fract((52.982918f * fract(dot((_e3619 + vec2((5.588238f * _e3820))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26576_ = vec2<f32>(cos(_e3828), sin(_e3828));
                                                phi_26574_ = 0f;
                                                phi_26573_ = 0f;
                                                phi_26572_ = 0i;
                                                loop {
                                                    let _e3835 = phi_26576_;
                                                    let _e3837 = phi_26574_;
                                                    let _e3839 = phi_26573_;
                                                    let _e3841 = phi_26572_;
                                                    local_56 = _e3839;
                                                    local_57 = _e3837;
                                                    if (_e3841 < _e3815) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3845 = ((f32(_e3841) + 0.5f) * (1f / f32(_e3815)));
                                                        let _e3849 = (1f - (0.5f * _e3845));
                                                        let _e3854 = clamp((_e3798 + ((_e3835 * sqrt(_e3845)) * (_e3801 * _e3796))), _e3810.xy, _e3810.zw);
                                                        let _e3859 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3854.x, _e3854.y, _e3766.z).xy, _e3766.z);
                                                        phi_26576_ = vec2<f32>(((_e3835.x * -0.7373688f) - (_e3835.y * 0.6754903f)), ((_e3835.x * 0.6754903f) + (_e3835.y * -0.7373688f)));
                                                        phi_26574_ = (_e3837 + _e3849);
                                                        phi_26573_ = (_e3839 + (_e3849 * _e3859));
                                                        phi_26572_ = (_e3841 + 1i);
                                                    }
                                                }
                                                let _e3874 = local_56;
                                                let _e3876 = local_57;
                                                phi_26575_ = (_e3874 / _e3876);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3881 = global.member_22[2u];
                                                    let _e3882 = i32(_e3881);
                                                    if (_e3882 <= 0i) {
                                                        let _e3886 = clamp(_e3798, _e3810.xy, _e3810.zw);
                                                        let _e3891 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3886.x, _e3886.y, _e3766.z).xy, _e3766.z);
                                                        phi_26571_ = _e3891;
                                                        break;
                                                    }
                                                    let _e3893 = ((_e3798 / _e3801) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3894 = floor(_e3893);
                                                    let _e3895 = (_e3893 - _e3894);
                                                    let _e3897 = (_e3882 == 1i);
                                                    if _e3897 {
                                                        let _e3898 = (_e3895 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3898);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3898);
                                                        let _e3904 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3895) / _e3904) - vec2<f32>(1f, 1f));
                                                        let _e3908 = local_16[1i];
                                                        local_17[1i] = ((_e3895 / _e3908) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3912 = (_e3895 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3912);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3912);
                                                        let _e3920 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3895 * 2f)) / _e3920) - vec2<f32>(2f, 2f));
                                                        let _e3925 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3895) / _e3925);
                                                        let _e3928 = local_16[2i];
                                                        local_17[2i] = ((_e3895 / _e3928) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3933 = select(3i, 2i, _e3897);
                                                    phi_26564_ = 0f;
                                                    phi_26561_ = 0i;
                                                    loop {
                                                        let _e3935 = phi_26564_;
                                                        let _e3937 = phi_26561_;
                                                        local_58 = _e3935;
                                                        if (_e3937 < _e3933) {
                                                            phi_26570_ = _e3935;
                                                            phi_26567_ = 0i;
                                                            loop {
                                                                let _e3940 = phi_26570_;
                                                                let _e3942 = phi_26567_;
                                                                local_82 = _e3940;
                                                                if (_e3942 < _e3933) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3946 = local_17[_e3942][0u];
                                                                    let _e3949 = local_17[_e3937][1u];
                                                                    let _e3955 = clamp((_e3801 * ((_e3894 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3946, _e3949))), _e3810.xy, _e3810.zw);
                                                                    let _e3958 = local_16[_e3942][0u];
                                                                    let _e3961 = local_16[_e3937][1u];
                                                                    let _e3967 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3955.x, _e3955.y, _e3766.z).xy, _e3766.z);
                                                                    phi_26570_ = (_e3940 + ((_e3958 * _e3961) * _e3967));
                                                                    phi_26567_ = (_e3942 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9129 = local_82;
                                                            phi_26564_ = _e9129;
                                                            phi_26561_ = (_e3937 + 1i);
                                                        }
                                                    }
                                                    let _e3973 = local_58;
                                                    phi_26571_ = (_e3973 * select(0.0069444445f, 0.0625f, _e3897));
                                                    break;
                                                }
                                            }
                                            let _e3976 = phi_26571_;
                                            phi_26575_ = _e3976;
                                            break;
                                        }
                                    }
                                    let _e3978 = phi_26575_;
                                    phi_26577_ = _e3978;
                                    break;
                                }
                                let _e3979 = (_e3688 - _e3728);
                                let _e3982 = global.member_21[3u];
                                if (_e3979 >= u32(_e3982)) {
                                    phi_26577_ = 1f;
                                    break;
                                }
                                let _e3987 = global.member_27[_e3979];
                                let _e3990 = global.member_28[_e3979];
                                let _e3992 = _e3987.xyz;
                                let _e3995 = (_e3987.w * length((_e1296 - _e3992)));
                                let _e3998 = global.member_25[0u];
                                let _e4004 = global.member_25[1u];
                                let _e4008 = (((_e1296 + (_e1303 * (_e3995 * _e3998))) + (_e3702 * (_e3995 * _e4004))) - _e3992);
                                let _e4009 = abs(_e4008);
                                let _e4012 = (_e4009.x >= _e4009.y);
                                phi_12229_ = _e4012;
                                if _e4012 {
                                    phi_12229_ = (_e4009.x >= _e4009.z);
                                }
                                let _e4016 = phi_12229_;
                                if _e4016 {
                                    phi_26543_ = select(1i, 0i, (_e4008.x > 0f));
                                    phi_26541_ = _e4009.x;
                                } else {
                                    let _e4021 = (_e4009.y >= _e4009.z);
                                    if _e4021 {
                                        phi_26544_ = select(3i, 2i, (_e4008.y > 0f));
                                    } else {
                                        phi_26544_ = select(5i, 4i, (_e4008.z > 0f));
                                    }
                                    let _e4029 = phi_26544_;
                                    phi_26543_ = _e4029;
                                    phi_26541_ = select(_e4009.z, _e4009.y, _e4021);
                                }
                                let _e4032 = phi_26543_;
                                let _e4034 = phi_26541_;
                                if (_e4034 <= 0f) {
                                    phi_26577_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4037 = local_18[_e4032];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4040 = local_19[_e4032];
                                let _e4045 = global.member_24[2u];
                                let _e4048 = (vec2<f32>(dot(_e4008, _e4037), dot(_e4008, _e4040)) / vec2((_e4034 * _e4045)));
                                let _e4052 = (_e3990.z + (_e3990.w / _e4034));
                                if (_e4052 > 1f) {
                                    phi_26577_ = 1f;
                                    break;
                                }
                                let _e4067 = global.member_24;
                                let _e4068 = _e4067.xy;
                                let _e4070 = (_e3990.xy + (vec2<f32>(f32((_e4032 - (i32(floor((f32(_e4032) / f32(3i)))) * 3i))), f32((_e4032 / 3i))) * _e4068));
                                let _e4080 = global.member_25[3u];
                                let _e4082 = (_e4070 + (vec2<f32>((0.5f + (0.5f * _e4048.x)), (0.5f - (0.5f * _e4048.y))) * _e4068));
                                let _e4084 = global.member_22;
                                let _e4085 = _e4084.xy;
                                let _e4086 = (_e4085 * 0.5f);
                                let _e4087 = (_e4070 + _e4086);
                                let _e4089 = ((_e4070 + _e4068) - _e4086);
                                let _e4094 = vec4<f32>(_e4087.x, _e4087.y, _e4089.x, _e4089.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4098 = global.member_25[2u];
                                        let _e4099 = i32(_e4098);
                                        if (_e4099 > 0i) {
                                            let _e4104 = global.member_10[3u];
                                            let _e4112 = (fract((52.982918f * fract(dot((_e3619 + vec2((5.588238f * _e4104))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26560_ = vec2<f32>(cos(_e4112), sin(_e4112));
                                            phi_26558_ = 0f;
                                            phi_26557_ = 0f;
                                            phi_26556_ = 0i;
                                            loop {
                                                let _e4119 = phi_26560_;
                                                let _e4121 = phi_26558_;
                                                let _e4123 = phi_26557_;
                                                let _e4125 = phi_26556_;
                                                local_59 = _e4123;
                                                local_60 = _e4121;
                                                if (_e4125 < _e4099) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4129 = ((f32(_e4125) + 0.5f) * (1f / f32(_e4099)));
                                                    let _e4133 = (1f - (0.5f * _e4129));
                                                    let _e4138 = clamp((_e4082 + ((_e4119 * sqrt(_e4129)) * (_e4085 * _e4080))), _e4094.xy, _e4094.zw);
                                                    let _e4143 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4138.x, _e4138.y, _e4052).xy, _e4052);
                                                    phi_26560_ = vec2<f32>(((_e4119.x * -0.7373688f) - (_e4119.y * 0.6754903f)), ((_e4119.x * 0.6754903f) + (_e4119.y * -0.7373688f)));
                                                    phi_26558_ = (_e4121 + _e4133);
                                                    phi_26557_ = (_e4123 + (_e4133 * _e4143));
                                                    phi_26556_ = (_e4125 + 1i);
                                                }
                                            }
                                            let _e4158 = local_59;
                                            let _e4160 = local_60;
                                            phi_26559_ = (_e4158 / _e4160);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4165 = global.member_22[2u];
                                                let _e4166 = i32(_e4165);
                                                if (_e4166 <= 0i) {
                                                    let _e4170 = clamp(_e4082, _e4094.xy, _e4094.zw);
                                                    let _e4175 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4170.x, _e4170.y, _e4052).xy, _e4052);
                                                    phi_26555_ = _e4175;
                                                    break;
                                                }
                                                let _e4177 = ((_e4082 / _e4085) + vec2<f32>(0.5f, 0.5f));
                                                let _e4178 = floor(_e4177);
                                                let _e4179 = (_e4177 - _e4178);
                                                let _e4181 = (_e4166 == 1i);
                                                if _e4181 {
                                                    let _e4182 = (_e4179 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4182);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4182);
                                                    let _e4188 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4179) / _e4188) - vec2<f32>(1f, 1f));
                                                    let _e4192 = local_14[1i];
                                                    local_15[1i] = ((_e4179 / _e4192) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4196 = (_e4179 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4196);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4196);
                                                    let _e4204 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4179 * 2f)) / _e4204) - vec2<f32>(2f, 2f));
                                                    let _e4209 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4179) / _e4209);
                                                    let _e4212 = local_14[2i];
                                                    local_15[2i] = ((_e4179 / _e4212) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4217 = select(3i, 2i, _e4181);
                                                phi_26548_ = 0f;
                                                phi_26545_ = 0i;
                                                loop {
                                                    let _e4219 = phi_26548_;
                                                    let _e4221 = phi_26545_;
                                                    local_61 = _e4219;
                                                    if (_e4221 < _e4217) {
                                                        phi_26554_ = _e4219;
                                                        phi_26551_ = 0i;
                                                        loop {
                                                            let _e4224 = phi_26554_;
                                                            let _e4226 = phi_26551_;
                                                            local_83 = _e4224;
                                                            if (_e4226 < _e4217) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4230 = local_15[_e4226][0u];
                                                                let _e4233 = local_15[_e4221][1u];
                                                                let _e4239 = clamp((_e4085 * ((_e4178 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4230, _e4233))), _e4094.xy, _e4094.zw);
                                                                let _e4242 = local_14[_e4226][0u];
                                                                let _e4245 = local_14[_e4221][1u];
                                                                let _e4251 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4239.x, _e4239.y, _e4052).xy, _e4052);
                                                                phi_26554_ = (_e4224 + ((_e4242 * _e4245) * _e4251));
                                                                phi_26551_ = (_e4226 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9148 = local_83;
                                                        phi_26548_ = _e9148;
                                                        phi_26545_ = (_e4221 + 1i);
                                                    }
                                                }
                                                let _e4257 = local_61;
                                                phi_26555_ = (_e4257 * select(0.0069444445f, 0.0625f, _e4181));
                                                break;
                                            }
                                        }
                                        let _e4260 = phi_26555_;
                                        phi_26559_ = _e4260;
                                        break;
                                    }
                                }
                                let _e4262 = phi_26559_;
                                phi_26577_ = _e4262;
                                break;
                            }
                        }
                        let _e4264 = phi_26577_;
                        phi_26640_ = (_e3723 * _e4264);
                    }
                    let _e4267 = phi_26640_;
                    let _e4268 = dot(_e1288, _e3702);
                    local_81 = (_e3670 + (((_e2059 * max(_e4268, 0f)) * _e4267) + (_e4267 * ((pow(max(dot(_e1288, normalize((_e3702 + _e1298))), 0f), _e2162) * _e2166) * step(0f, _e4268)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9115 = local_81;
                    phi_26225_ = _e9115;
                    phi_26221_ = (_e3672 + bitcast<u32>(1i));
                }
            }
            let _e9159 = local_84;
            phi_26223_ = _e9159;
        }
        let _e4286 = phi_26223_;
        phi_26222_ = _e4286;
    } else {
        if _e314 {
            phi_25284_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e4291 = textureSampleGrad(global_31, global_7, _e462, _e460.xy, _e460.zw);
                phi_25284_ = (_e4291 * _e464.x);
            }
            let _e4294 = phi_25284_;
            phi_25298_ = _e4294;
            if (_e464.y > 0f) {
                let _e4299 = textureSampleGrad(global_31, global_7, _e458, _e456.xy, _e456.zw);
                phi_25298_ = (_e4294 + (_e4299 * _e464.y));
            }
            let _e4303 = phi_25298_;
            phi_25299_ = _e4303;
            if (_e464.z > 0f) {
                let _e4308 = textureSampleGrad(global_31, global_7, _e454, _e452.xy, _e452.zw);
                phi_25299_ = (_e4303 + (_e4308 * _e464.z));
            }
            let _e4312 = phi_25299_;
            phi_25300_ = _e4312;
        } else {
            let _e4313 = textureSample(global_31, global_7, _e310);
            phi_25300_ = _e4313;
        }
        let _e4315 = phi_25300_;
        let _e4318 = global_10.member_4[0u];
        let _e4322 = global_32[1u];
        let _e4324 = clamp(((_e4318 * _e4315.z) * _e4322), 0f, 1f);
        let _e4327 = global_10.member_4[1u];
        let _e4331 = global_32[0u];
        let _e4333 = clamp(((_e4327 * _e4315.y) * _e4331), 0.045f, 1f);
        phi_25465_ = _e4324;
        phi_25447_ = _e4333;
        if (_e914 > 0f) {
            phi_25465_ = mix(_e4324, _e912.y, _e914);
            phi_25447_ = mix(_e4333, max(_e912.x, 0.045f), _e914);
        }
        let _e4341 = phi_25465_;
        let _e4343 = phi_25447_;
        let _e4344 = (_e4343 * _e4343);
        let _e4346 = (_e2059 * (1f - _e4341));
        let _e4348 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2059, vec3(_e4341));
        let _e4349 = (_e1279 > 0f);
        phi_25520_ = _e1288;
        if _e4349 {
            let _e4350 = dpdx(_e1296);
            let _e4351 = dpdy(_e1296);
            let _e4352 = cross(_e4350, _e4351);
            phi_25521_ = _e1288;
            if (dot(_e4352, _e4352) > 0.00000000000000000001f) {
                phi_25521_ = normalize(((normalize(_e4352) * select(1f, -1f, (dot(_e4352, _e1298) < 0f))) + (_e1288 - _e918)));
            }
            let _e4364 = phi_25521_;
            phi_25520_ = _e4364;
        }
        let _e4366 = phi_25520_;
        let _e4368 = max(dot(_e4366, _e1298), 0.0001f);
        let _e4371 = dot(_e4366, _e1292);
        let _e4372 = clamp(_e4371, 0f, 1f);
        let _e4374 = clamp(dot(_e4366, _e1300), 0f, 1f);
        let _e4376 = clamp(dot(_e1298, _e1300), 0f, 1f);
        phi_25525_ = _e4368;
        phi_25524_ = _e4376;
        if _e4349 {
            phi_25525_ = max(_e4368, 0.5f);
            phi_25524_ = max(_e4376, 0.5f);
        }
        let _e4380 = phi_25525_;
        let _e4382 = phi_25524_;
        let _e4385 = (vec3<f32>(1f, 1f, 1f) - _e4348);
        let _e4387 = (_e4348 + (_e4385 * pow((1f - _e4382), 5f)));
        let _e4388 = (_e4344 * _e4344);
        let _e4390 = (_e4388 - 1f);
        let _e4392 = (((_e4374 * _e4374) * _e4390) + 1f);
        let _e4397 = (1f - _e4388);
        let _e4400 = sqrt((((_e4380 * _e4380) * _e4397) + _e4388));
        let _e4419 = ((((((vec3<f32>(1f, 1f, 1f) - _e4387) * _e4346) * clamp(dot(_e1288, _e1292), 0f, 1f)) + (((_e4387 * ((_e4388 / ((3.1415927f * _e4392) * _e4392)) * (0.5f / max(((_e4372 * _e4400) + (_e4380 * sqrt((((_e4372 * _e4372) * _e4397) + _e4388)))), 0.00001f)))) * 3.1415927f) * _e4372)) * _e2066) * _e2057);
        phi_25653_ = _e4419;
        if _e4349 {
            phi_25653_ = (_e4419 + (((((_e4346 * _e2066) * _e2057) * _e1279) * clamp(-(_e4371), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1298), _e1292), 0f, 1f), 3f)))));
        }
        let _e4435 = phi_25653_;
        let _e4438 = global.member_29[0u];
        let _e4439 = (_e4438 > 0.5f);
        if _e4439 {
            let _e4444 = textureSample(global_8, global_9, (((vec2<f32>(_e4380, _e4343) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4447 = global.member_29;
            let _e4454 = ((_e4447.z * _e1288.x) - (_e4447.w * _e1288.z));
            let _e4458 = ((_e4447.w * _e1288.x) + (_e4447.z * _e1288.z));
            let _e4462 = (1.092548f * _e4454);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1288.y), (0.488603f * _e4458), (0.488603f * _e4454), (_e4462 * _e1288.y), ((1.092548f * _e1288.y) * _e4458), (0.315392f * (((3f * _e4458) * _e4458) - 1f)), (_e4462 * _e4458), (0.546274f * ((_e4454 * _e4454) - (_e1288.y * _e1288.y))));
            phi_25557_ = vec3<f32>(0f, 0f, 0f);
            phi_25556_ = 0i;
            loop {
                let _e4477 = phi_25557_;
                let _e4479 = phi_25556_;
                local_62 = _e4477;
                if (_e4479 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4483 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e4479, 0i)), 0i);
                    let _e4486 = local_13[_e4479];
                    phi_25557_ = (_e4477 + (_e4483.xyz * _e4486));
                    phi_25556_ = (_e4479 + 1i);
                }
            }
            let _e4491 = local_62;
            let _e4495 = global.member_29[1u];
            let _e4498 = reflect(-(_e1298), _e4366);
            let _e4515 = vec2<f32>(((atan2(((_e4447.z * _e4498.x) - (_e4447.w * _e4498.z)), -(((_e4447.w * _e4498.x) + (_e4447.z * _e4498.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4498.y, -1f, 1f)) * 0.31830987f));
            let _e4516 = (_e4343 * 5f);
            let _e4518 = min(i32(_e4516), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4520 = local_11[_e4518];
            let _e4524 = ((_e4515 * vec2<f32>(_e4520.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4525 = floor(_e4524);
            let _e4526 = (_e4524 - _e4525);
            let _e4528 = i32(_e4525.x);
            let _e4530 = i32(_e4525.y);
            phi_25560_ = _e4528;
            if (_e4528 < 0i) {
                phi_25560_ = (_e4528 + _e4520.z);
            }
            let _e4535 = phi_25560_;
            phi_25561_ = _e4535;
            if (_e4535 >= _e4520.z) {
                phi_25561_ = (_e4535 - _e4520.z);
            }
            let _e4540 = phi_25561_;
            let _e4541 = (_e4540 + 1i);
            let _e4543 = select(_e4541, 0i, (_e4541 == _e4520.z));
            let _e4547 = min((_e4530 + 1i), (_e4520.w - 1i));
            let _e4548 = max(_e4530, 0i);
            let _e4549 = _e4520.xy;
            let _e4552 = textureLoad(global_6, (_e4549 + vec2<i32>(_e4540, _e4548)), 0i);
            let _e4556 = textureLoad(global_6, (_e4549 + vec2<i32>(_e4543, _e4548)), 0i);
            let _e4560 = textureLoad(global_6, (_e4549 + vec2<i32>(_e4540, _e4547)), 0i);
            let _e4564 = textureLoad(global_6, (_e4549 + vec2<i32>(_e4543, _e4547)), 0i);
            let _e4567 = vec3(_e4526.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4575 = local_12[(_e4518 + 1i)];
            let _e4579 = ((_e4515 * vec2<f32>(_e4575.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4580 = floor(_e4579);
            let _e4581 = (_e4579 - _e4580);
            let _e4583 = i32(_e4580.x);
            let _e4585 = i32(_e4580.y);
            phi_25567_ = _e4583;
            if (_e4583 < 0i) {
                phi_25567_ = (_e4583 + _e4575.z);
            }
            let _e4590 = phi_25567_;
            phi_25568_ = _e4590;
            if (_e4590 >= _e4575.z) {
                phi_25568_ = (_e4590 - _e4575.z);
            }
            let _e4595 = phi_25568_;
            let _e4596 = (_e4595 + 1i);
            let _e4598 = select(_e4596, 0i, (_e4596 == _e4575.z));
            let _e4602 = min((_e4585 + 1i), (_e4575.w - 1i));
            let _e4603 = max(_e4585, 0i);
            let _e4604 = _e4575.xy;
            let _e4607 = textureLoad(global_6, (_e4604 + vec2<i32>(_e4595, _e4603)), 0i);
            let _e4611 = textureLoad(global_6, (_e4604 + vec2<i32>(_e4598, _e4603)), 0i);
            let _e4615 = textureLoad(global_6, (_e4604 + vec2<i32>(_e4595, _e4602)), 0i);
            let _e4619 = textureLoad(global_6, (_e4604 + vec2<i32>(_e4598, _e4602)), 0i);
            let _e4622 = vec3(_e4581.x);
            phi_25611_ = (max(_e4491, vec3<f32>(0f, 0f, 0f)) * _e4495);
            phi_25599_ = _e4444.xy;
            phi_25575_ = (mix(mix(mix(_e4552.xyz, _e4556.xyz, _e4567), mix(_e4560.xyz, _e4564.xyz, _e4567), vec3(_e4526.y)), mix(mix(_e4607.xyz, _e4611.xyz, _e4622), mix(_e4615.xyz, _e4619.xyz, _e4622), vec3(_e4581.y)), vec3((_e4516 - f32(_e4518)))) * _e4495);
        } else {
            let _e4634 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4343) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4647 = global.member_9;
            let _e4648 = _e4647.xyz;
            let _e4650 = global.member_8;
            let _e4651 = _e4650.xyz;
            let _e4659 = global.member_8[3u];
            let _e4660 = (mix(_e4648, _e4651, vec3(((_e1288.y * 0.5f) + 0.5f))) * _e4659);
            phi_25611_ = _e4660;
            phi_25599_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4634.x * _e4634.x), exp2((-9.28f * _e4380))) * _e4634.x) + _e4634.y)) + _e4634.zw);
            phi_25575_ = mix((mix(_e4648, _e4651, vec3(((reflect(-(_e1298), _e4366).y * 0.5f) + 0.5f))) * _e4659), _e4660, vec3(_e4343));
        }
        let _e4672 = phi_25611_;
        let _e4674 = phi_25599_;
        let _e4676 = phi_25575_;
        phi_5338_ = _e2067;
        if _e2067 {
            let _e4679 = global.member_33[2u];
            phi_5338_ = (_e4679 > 0.5f);
        }
        let _e4682 = phi_5338_;
        phi_25620_ = _e4676;
        if _e4682 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4685 = global.member_31;
                    let _e4686 = _e4685.xyz;
                    let _e4689 = global.member_33[0u];
                    let _e4694 = global.member_31[3u];
                    let _e4703 = global.member_32[1u];
                    let _e4709 = global.member_32[0u];
                    let _e4712 = (((_e4709 * (1f - smoothstep((_e4689 * 0.5f), _e4689, abs((dot(_e4686, _e1296) - _e4694))))) * smoothstep(0.5f, 0.9f, dot(_e1303, _e4686))) * (1f - smoothstep((_e4703 * 0.5f), _e4703, _e4343)));
                    if (_e4712 <= 0f) {
                        phi_25596_ = _e4676;
                        break;
                    }
                    let _e4719 = global.member_32[3u];
                    let _e4721 = (_e1296 + ((_e1288 - (_e4686 * dot(_e1288, _e4686))) * _e4719));
                    let _e4723 = global.member_30;
                    let _e4728 = (_e4723 * vec4<f32>(_e4721.x, _e4721.y, _e4721.z, 1f));
                    let _e4740 = global.member_32[2u];
                    phi_25595_ = 0f;
                    phi_25594_ = vec3<f32>(0f, 0f, 0f);
                    phi_25593_ = 0i;
                    loop {
                        let _e4743 = phi_25595_;
                        let _e4745 = phi_25594_;
                        let _e4747 = phi_25593_;
                        local_63 = _e4745;
                        local_64 = _e4743;
                        if (_e4747 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4749 = f32(_e4747);
                            let _e4754 = (_e4749 * 2.3999631f);
                            let _e4758 = global.member_33[1u];
                            let _e4763 = ((((vec2<f32>(_e4728.x, -(_e4728.y)) / vec2(_e4728.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4754) * _e4758), sin(_e4754)) * (sqrt(((_e4749 + 0.5f) * 0.083333336f)) * (_e4740 * _e4343))));
                            let _e4765 = min(_e4763, (vec2<f32>(1f, 1f) - _e4763));
                            let _e4769 = smoothstep(0f, 0.04f, min(_e4765.x, _e4765.y));
                            let _e4771 = textureSampleLevel(global_24, global_7, clamp(_e4763, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4772 = _e4771.xyz;
                            phi_25595_ = (_e4743 + (_e4771.w * _e4769));
                            phi_25594_ = (_e4745 + ((_e4772 / (vec3<f32>(1f, 1f, 1f) - min(_e4772, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4769));
                            phi_25593_ = (_e4747 + 1i);
                        }
                    }
                    let _e4783 = local_63;
                    let _e4786 = local_64;
                    phi_25596_ = mix(_e4676, ((_e4783 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4676 * (1f - (_e4786 * 0.083333336f)))), vec3(_e4712));
                    break;
                }
            }
            let _e4794 = phi_25596_;
            phi_25620_ = _e4794;
        }
        let _e4796 = phi_25620_;
        let _e4801 = ((_e4348 * _e4674.x) + vec3(_e4674.y));
        let _e4803 = ((vec3<f32>(1f, 1f, 1f) - _e4801) * _e4346);
        let _e4808 = (_e4435 + (((_e4803 * _e4672) + (_e4801 * _e4796)) * _e2153));
        let _e4811 = global.member_34[0u];
        let _e4814 = global.member_34[1u];
        phi_26148_ = _e4808;
        if ((_e4811 + _e4814) > 0.5f) {
            if (_e4814 > 0.5f) {
                phi_25660_ = _e4672;
                phi_25659_ = 0i;
                loop {
                    let _e4821 = phi_25660_;
                    let _e4823 = phi_25659_;
                    local_85 = _e4821;
                    if (_e4823 < i32(_e4814)) {
                        let _e4826 = (8i * (i32(_e4811) + _e4823));
                        let _e4830 = global_5.member[(_e4826 + 3i)];
                        let _e4831 = bitcast<vec4<f32>>(_e4830);
                        let _e4834 = global_5.member[_e4826];
                        let _e4835 = bitcast<vec4<f32>>(_e4834);
                        let _e4839 = global_5.member[(_e4826 + 1i)];
                        let _e4840 = bitcast<vec4<f32>>(_e4839);
                        let _e4844 = global_5.member[(_e4826 + 2i)];
                        let _e4845 = bitcast<vec4<f32>>(_e4844);
                        let _e4846 = _e4835.xyz;
                        let _e4850 = _e4840.xyz;
                        let _e4854 = _e4845.xyz;
                        let _e4858 = vec3<f32>((dot(_e4846, _e1296) + _e4835.w), (dot(_e4850, _e1296) + _e4840.w), (dot(_e4854, _e1296) + _e4845.w));
                        let _e4859 = _e4831.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4863 = (_e4859 - abs(_e4858));
                                let _e4868 = min(_e4863.x, min(_e4863.y, _e4863.z));
                                if (_e4868 <= 0f) {
                                    phi_26190_ = 0f;
                                    break;
                                }
                                if (_e4831.w <= 0f) {
                                    phi_26190_ = 1f;
                                    break;
                                }
                                let _e4872 = min((_e4868 / _e4831.w), 1f);
                                phi_26190_ = ((_e4872 * _e4872) * (3f - (2f * _e4872)));
                                break;
                            }
                        }
                        let _e4878 = phi_26190_;
                        if (_e4878 <= 0f) {
                            phi_26696_ = _e4821;
                            continue;
                        }
                        let _e4883 = global_5.member[(_e4826 + 4i)];
                        let _e4885 = bitcast<vec4<f32>>(_e4883).xyz;
                        let _e4889 = global_5.member[(_e4826 + 5i)];
                        let _e4890 = bitcast<vec4<f32>>(_e4889);
                        let _e4895 = global_5.member[(_e4826 + 6i)][0u];
                        let _e4896 = bitcast<i32>(_e4895);
                        let _e4897 = dot(_e4846, _e1288);
                        let _e4898 = dot(_e4850, _e1288);
                        let _e4899 = dot(_e4854, _e1288);
                        let _e4900 = vec3<f32>(_e4897, _e4898, _e4899);
                        let _e4906 = ((_e1296 + (_e1288 * _e4890.x)) + (_e1298 * _e4890.y));
                        let _e4921 = clamp(((((vec3<f32>((dot(_e4846, _e4906) + _e4835.w), (dot(_e4850, _e4906) + _e4840.w), (dot(_e4854, _e4906) + _e4845.w)) + _e4859) / max((_e4859 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4885) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4885 - vec3<f32>(1f, 1f, 1f)));
                        let _e4922 = vec3<i32>(_e4885);
                        let _e4926 = min(vec3<i32>(_e4921), max((_e4922 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4928 = (_e4921 - vec3<f32>(_e4926));
                        let _e4929 = (0.488603f * _e4898);
                        let _e4930 = (0.488603f * _e4899);
                        let _e4931 = (0.488603f * _e4897);
                        let _e4932 = (1.092548f * _e4897);
                        let _e4933 = (_e4932 * _e4898);
                        let _e4935 = ((1.092548f * _e4898) * _e4899);
                        let _e4939 = (0.315392f * (((3f * _e4899) * _e4899) - 1f));
                        let _e4940 = (_e4932 * _e4899);
                        let _e4944 = (0.546274f * ((_e4897 * _e4897) - (_e4898 * _e4898)));
                        let _e4945 = (_e4922 - vec3<i32>(1i, 1i, 1i));
                        let _e4946 = min(_e4926, _e4945);
                        let _e4957 = (_e4896 + ((_e4946.x + (_e4922.x * (_e4946.y + (_e4922.y * _e4946.z)))) * 4i));
                        let _e4958 = (vec3<f32>(1f, 1f, 1f) - _e4928);
                        let _e4965 = ((((((vec3<f32>(_e4946) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4885) * _e4859) * 2f) - _e4859) - _e4858);
                        let _e4971 = (dot((_e4965 * inverseSqrt(max(dot(_e4965, _e4965), 0.0000000001f))), _e4900) + 1f);
                        let _e4974 = (_e4958.x * _e4958.y);
                        let _e4981 = (_e4957 + 3i);
                        let _e4985 = global_5.member[_e4981][1u];
                        let _e4990 = (((_e4974 * _e4958.z) * ((0.25f * (_e4971 * _e4971)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4985).y > 0.5f)));
                        let _e4993 = global_5.member[_e4957];
                        let _e4997 = global_5.member[(_e4957 + 1i)];
                        let _e5001 = global_5.member[(_e4957 + 2i)];
                        let _e5004 = global_5.member[_e4981];
                        let _e5006 = unpack2x16float(_e4993.x);
                        let _e5008 = unpack2x16float(_e4993.y);
                        let _e5010 = unpack2x16float(_e4993.z);
                        let _e5012 = unpack2x16float(_e4993.w);
                        let _e5014 = unpack2x16float(_e4997.x);
                        let _e5016 = unpack2x16float(_e4997.y);
                        let _e5018 = unpack2x16float(_e4997.z);
                        let _e5020 = unpack2x16float(_e4997.w);
                        let _e5022 = unpack2x16float(_e5001.x);
                        let _e5024 = unpack2x16float(_e5001.y);
                        let _e5026 = unpack2x16float(_e5001.z);
                        let _e5028 = unpack2x16float(_e5001.w);
                        let _e5030 = unpack2x16float(_e5004.x);
                        let _e5086 = ((((((((((vec3<f32>(_e5006.x, _e5006.y, _e5008.x) * 0.282095f) + (vec3<f32>(_e5008.y, _e5010.x, _e5010.y) * _e4929)) + (vec3<f32>(_e5012.x, _e5012.y, _e5014.x) * _e4930)) + (vec3<f32>(_e5014.y, _e5016.x, _e5016.y) * _e4931)) + (vec3<f32>(_e5018.x, _e5018.y, _e5020.x) * _e4933)) + (vec3<f32>(_e5020.y, _e5022.x, _e5022.y) * _e4935)) + (vec3<f32>(_e5024.x, _e5024.y, _e5026.x) * _e4939)) + (vec3<f32>(_e5026.y, _e5028.x, _e5028.y) * _e4940)) + (vec3<f32>(_e5030.x, _e5030.y, unpack2x16float(_e5004.y).x) * _e4944)) * _e4990);
                        let _e5092 = min((_e4926 + vec3<i32>(1i, 0i, 0i)), _e4945);
                        let _e5101 = (_e4896 + ((_e5092.x + (_e4922.x * (_e5092.y + (_e4922.y * _e5092.z)))) * 4i));
                        let _e5108 = ((((((vec3<f32>(_e5092) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4885) * _e4859) * 2f) - _e4859) - _e4858);
                        let _e5114 = (dot((_e5108 * inverseSqrt(max(dot(_e5108, _e5108), 0.0000000001f))), _e4900) + 1f);
                        let _e5116 = (_e4928.x * _e4958.y);
                        let _e5122 = (_e5101 + 3i);
                        let _e5126 = global_5.member[_e5122][1u];
                        let _e5131 = (((_e5116 * _e4958.z) * ((0.25f * (_e5114 * _e5114)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5126).y > 0.5f)));
                        let _e5134 = global_5.member[_e5101];
                        let _e5138 = global_5.member[(_e5101 + 1i)];
                        let _e5142 = global_5.member[(_e5101 + 2i)];
                        let _e5145 = global_5.member[_e5122];
                        let _e5147 = unpack2x16float(_e5134.x);
                        let _e5149 = unpack2x16float(_e5134.y);
                        let _e5151 = unpack2x16float(_e5134.z);
                        let _e5153 = unpack2x16float(_e5134.w);
                        let _e5155 = unpack2x16float(_e5138.x);
                        let _e5157 = unpack2x16float(_e5138.y);
                        let _e5159 = unpack2x16float(_e5138.z);
                        let _e5161 = unpack2x16float(_e5138.w);
                        let _e5163 = unpack2x16float(_e5142.x);
                        let _e5165 = unpack2x16float(_e5142.y);
                        let _e5167 = unpack2x16float(_e5142.z);
                        let _e5169 = unpack2x16float(_e5142.w);
                        let _e5171 = unpack2x16float(_e5145.x);
                        let _e5227 = ((((((((((vec3<f32>(_e5147.x, _e5147.y, _e5149.x) * 0.282095f) + (vec3<f32>(_e5149.y, _e5151.x, _e5151.y) * _e4929)) + (vec3<f32>(_e5153.x, _e5153.y, _e5155.x) * _e4930)) + (vec3<f32>(_e5155.y, _e5157.x, _e5157.y) * _e4931)) + (vec3<f32>(_e5159.x, _e5159.y, _e5161.x) * _e4933)) + (vec3<f32>(_e5161.y, _e5163.x, _e5163.y) * _e4935)) + (vec3<f32>(_e5165.x, _e5165.y, _e5167.x) * _e4939)) + (vec3<f32>(_e5167.y, _e5169.x, _e5169.y) * _e4940)) + (vec3<f32>(_e5171.x, _e5171.y, unpack2x16float(_e5145.y).x) * _e4944)) * _e5131);
                        let _e5234 = min((_e4926 + vec3<i32>(0i, 1i, 0i)), _e4945);
                        let _e5243 = (_e4896 + ((_e5234.x + (_e4922.x * (_e5234.y + (_e4922.y * _e5234.z)))) * 4i));
                        let _e5250 = ((((((vec3<f32>(_e5234) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4885) * _e4859) * 2f) - _e4859) - _e4858);
                        let _e5256 = (dot((_e5250 * inverseSqrt(max(dot(_e5250, _e5250), 0.0000000001f))), _e4900) + 1f);
                        let _e5258 = (_e4958.x * _e4928.y);
                        let _e5264 = (_e5243 + 3i);
                        let _e5268 = global_5.member[_e5264][1u];
                        let _e5273 = (((_e5258 * _e4958.z) * ((0.25f * (_e5256 * _e5256)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5268).y > 0.5f)));
                        let _e5276 = global_5.member[_e5243];
                        let _e5280 = global_5.member[(_e5243 + 1i)];
                        let _e5284 = global_5.member[(_e5243 + 2i)];
                        let _e5287 = global_5.member[_e5264];
                        let _e5289 = unpack2x16float(_e5276.x);
                        let _e5291 = unpack2x16float(_e5276.y);
                        let _e5293 = unpack2x16float(_e5276.z);
                        let _e5295 = unpack2x16float(_e5276.w);
                        let _e5297 = unpack2x16float(_e5280.x);
                        let _e5299 = unpack2x16float(_e5280.y);
                        let _e5301 = unpack2x16float(_e5280.z);
                        let _e5303 = unpack2x16float(_e5280.w);
                        let _e5305 = unpack2x16float(_e5284.x);
                        let _e5307 = unpack2x16float(_e5284.y);
                        let _e5309 = unpack2x16float(_e5284.z);
                        let _e5311 = unpack2x16float(_e5284.w);
                        let _e5313 = unpack2x16float(_e5287.x);
                        let _e5369 = ((((((((((vec3<f32>(_e5289.x, _e5289.y, _e5291.x) * 0.282095f) + (vec3<f32>(_e5291.y, _e5293.x, _e5293.y) * _e4929)) + (vec3<f32>(_e5295.x, _e5295.y, _e5297.x) * _e4930)) + (vec3<f32>(_e5297.y, _e5299.x, _e5299.y) * _e4931)) + (vec3<f32>(_e5301.x, _e5301.y, _e5303.x) * _e4933)) + (vec3<f32>(_e5303.y, _e5305.x, _e5305.y) * _e4935)) + (vec3<f32>(_e5307.x, _e5307.y, _e5309.x) * _e4939)) + (vec3<f32>(_e5309.y, _e5311.x, _e5311.y) * _e4940)) + (vec3<f32>(_e5313.x, _e5313.y, unpack2x16float(_e5287.y).x) * _e4944)) * _e5273);
                        let _e5376 = min((_e4926 + vec3<i32>(1i, 1i, 0i)), _e4945);
                        let _e5385 = (_e4896 + ((_e5376.x + (_e4922.x * (_e5376.y + (_e4922.y * _e5376.z)))) * 4i));
                        let _e5392 = ((((((vec3<f32>(_e5376) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4885) * _e4859) * 2f) - _e4859) - _e4858);
                        let _e5398 = (dot((_e5392 * inverseSqrt(max(dot(_e5392, _e5392), 0.0000000001f))), _e4900) + 1f);
                        let _e5399 = (_e4928.x * _e4928.y);
                        let _e5405 = (_e5385 + 3i);
                        let _e5409 = global_5.member[_e5405][1u];
                        let _e5414 = (((_e5399 * _e4958.z) * ((0.25f * (_e5398 * _e5398)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5409).y > 0.5f)));
                        let _e5417 = global_5.member[_e5385];
                        let _e5421 = global_5.member[(_e5385 + 1i)];
                        let _e5425 = global_5.member[(_e5385 + 2i)];
                        let _e5428 = global_5.member[_e5405];
                        let _e5430 = unpack2x16float(_e5417.x);
                        let _e5432 = unpack2x16float(_e5417.y);
                        let _e5434 = unpack2x16float(_e5417.z);
                        let _e5436 = unpack2x16float(_e5417.w);
                        let _e5438 = unpack2x16float(_e5421.x);
                        let _e5440 = unpack2x16float(_e5421.y);
                        let _e5442 = unpack2x16float(_e5421.z);
                        let _e5444 = unpack2x16float(_e5421.w);
                        let _e5446 = unpack2x16float(_e5425.x);
                        let _e5448 = unpack2x16float(_e5425.y);
                        let _e5450 = unpack2x16float(_e5425.z);
                        let _e5452 = unpack2x16float(_e5425.w);
                        let _e5454 = unpack2x16float(_e5428.x);
                        let _e5510 = ((((((((((vec3<f32>(_e5430.x, _e5430.y, _e5432.x) * 0.282095f) + (vec3<f32>(_e5432.y, _e5434.x, _e5434.y) * _e4929)) + (vec3<f32>(_e5436.x, _e5436.y, _e5438.x) * _e4930)) + (vec3<f32>(_e5438.y, _e5440.x, _e5440.y) * _e4931)) + (vec3<f32>(_e5442.x, _e5442.y, _e5444.x) * _e4933)) + (vec3<f32>(_e5444.y, _e5446.x, _e5446.y) * _e4935)) + (vec3<f32>(_e5448.x, _e5448.y, _e5450.x) * _e4939)) + (vec3<f32>(_e5450.y, _e5452.x, _e5452.y) * _e4940)) + (vec3<f32>(_e5454.x, _e5454.y, unpack2x16float(_e5428.y).x) * _e4944)) * _e5414);
                        let _e5517 = min((_e4926 + vec3<i32>(0i, 0i, 1i)), _e4945);
                        let _e5526 = (_e4896 + ((_e5517.x + (_e4922.x * (_e5517.y + (_e4922.y * _e5517.z)))) * 4i));
                        let _e5533 = ((((((vec3<f32>(_e5517) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4885) * _e4859) * 2f) - _e4859) - _e4858);
                        let _e5539 = (dot((_e5533 * inverseSqrt(max(dot(_e5533, _e5533), 0.0000000001f))), _e4900) + 1f);
                        let _e5546 = (_e5526 + 3i);
                        let _e5550 = global_5.member[_e5546][1u];
                        let _e5555 = (((_e4974 * _e4928.z) * ((0.25f * (_e5539 * _e5539)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5550).y > 0.5f)));
                        let _e5558 = global_5.member[_e5526];
                        let _e5562 = global_5.member[(_e5526 + 1i)];
                        let _e5566 = global_5.member[(_e5526 + 2i)];
                        let _e5569 = global_5.member[_e5546];
                        let _e5571 = unpack2x16float(_e5558.x);
                        let _e5573 = unpack2x16float(_e5558.y);
                        let _e5575 = unpack2x16float(_e5558.z);
                        let _e5577 = unpack2x16float(_e5558.w);
                        let _e5579 = unpack2x16float(_e5562.x);
                        let _e5581 = unpack2x16float(_e5562.y);
                        let _e5583 = unpack2x16float(_e5562.z);
                        let _e5585 = unpack2x16float(_e5562.w);
                        let _e5587 = unpack2x16float(_e5566.x);
                        let _e5589 = unpack2x16float(_e5566.y);
                        let _e5591 = unpack2x16float(_e5566.z);
                        let _e5593 = unpack2x16float(_e5566.w);
                        let _e5595 = unpack2x16float(_e5569.x);
                        let _e5651 = ((((((((((vec3<f32>(_e5571.x, _e5571.y, _e5573.x) * 0.282095f) + (vec3<f32>(_e5573.y, _e5575.x, _e5575.y) * _e4929)) + (vec3<f32>(_e5577.x, _e5577.y, _e5579.x) * _e4930)) + (vec3<f32>(_e5579.y, _e5581.x, _e5581.y) * _e4931)) + (vec3<f32>(_e5583.x, _e5583.y, _e5585.x) * _e4933)) + (vec3<f32>(_e5585.y, _e5587.x, _e5587.y) * _e4935)) + (vec3<f32>(_e5589.x, _e5589.y, _e5591.x) * _e4939)) + (vec3<f32>(_e5591.y, _e5593.x, _e5593.y) * _e4940)) + (vec3<f32>(_e5595.x, _e5595.y, unpack2x16float(_e5569.y).x) * _e4944)) * _e5555);
                        let _e5658 = min((_e4926 + vec3<i32>(1i, 0i, 1i)), _e4945);
                        let _e5667 = (_e4896 + ((_e5658.x + (_e4922.x * (_e5658.y + (_e4922.y * _e5658.z)))) * 4i));
                        let _e5674 = ((((((vec3<f32>(_e5658) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4885) * _e4859) * 2f) - _e4859) - _e4858);
                        let _e5680 = (dot((_e5674 * inverseSqrt(max(dot(_e5674, _e5674), 0.0000000001f))), _e4900) + 1f);
                        let _e5686 = (_e5667 + 3i);
                        let _e5690 = global_5.member[_e5686][1u];
                        let _e5695 = (((_e5116 * _e4928.z) * ((0.25f * (_e5680 * _e5680)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5690).y > 0.5f)));
                        let _e5698 = global_5.member[_e5667];
                        let _e5702 = global_5.member[(_e5667 + 1i)];
                        let _e5706 = global_5.member[(_e5667 + 2i)];
                        let _e5709 = global_5.member[_e5686];
                        let _e5711 = unpack2x16float(_e5698.x);
                        let _e5713 = unpack2x16float(_e5698.y);
                        let _e5715 = unpack2x16float(_e5698.z);
                        let _e5717 = unpack2x16float(_e5698.w);
                        let _e5719 = unpack2x16float(_e5702.x);
                        let _e5721 = unpack2x16float(_e5702.y);
                        let _e5723 = unpack2x16float(_e5702.z);
                        let _e5725 = unpack2x16float(_e5702.w);
                        let _e5727 = unpack2x16float(_e5706.x);
                        let _e5729 = unpack2x16float(_e5706.y);
                        let _e5731 = unpack2x16float(_e5706.z);
                        let _e5733 = unpack2x16float(_e5706.w);
                        let _e5735 = unpack2x16float(_e5709.x);
                        let _e5791 = ((((((((((vec3<f32>(_e5711.x, _e5711.y, _e5713.x) * 0.282095f) + (vec3<f32>(_e5713.y, _e5715.x, _e5715.y) * _e4929)) + (vec3<f32>(_e5717.x, _e5717.y, _e5719.x) * _e4930)) + (vec3<f32>(_e5719.y, _e5721.x, _e5721.y) * _e4931)) + (vec3<f32>(_e5723.x, _e5723.y, _e5725.x) * _e4933)) + (vec3<f32>(_e5725.y, _e5727.x, _e5727.y) * _e4935)) + (vec3<f32>(_e5729.x, _e5729.y, _e5731.x) * _e4939)) + (vec3<f32>(_e5731.y, _e5733.x, _e5733.y) * _e4940)) + (vec3<f32>(_e5735.x, _e5735.y, unpack2x16float(_e5709.y).x) * _e4944)) * _e5695);
                        let _e5798 = min((_e4926 + vec3<i32>(0i, 1i, 1i)), _e4945);
                        let _e5807 = (_e4896 + ((_e5798.x + (_e4922.x * (_e5798.y + (_e4922.y * _e5798.z)))) * 4i));
                        let _e5814 = ((((((vec3<f32>(_e5798) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4885) * _e4859) * 2f) - _e4859) - _e4858);
                        let _e5820 = (dot((_e5814 * inverseSqrt(max(dot(_e5814, _e5814), 0.0000000001f))), _e4900) + 1f);
                        let _e5826 = (_e5807 + 3i);
                        let _e5830 = global_5.member[_e5826][1u];
                        let _e5835 = (((_e5258 * _e4928.z) * ((0.25f * (_e5820 * _e5820)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5830).y > 0.5f)));
                        let _e5838 = global_5.member[_e5807];
                        let _e5842 = global_5.member[(_e5807 + 1i)];
                        let _e5846 = global_5.member[(_e5807 + 2i)];
                        let _e5849 = global_5.member[_e5826];
                        let _e5851 = unpack2x16float(_e5838.x);
                        let _e5853 = unpack2x16float(_e5838.y);
                        let _e5855 = unpack2x16float(_e5838.z);
                        let _e5857 = unpack2x16float(_e5838.w);
                        let _e5859 = unpack2x16float(_e5842.x);
                        let _e5861 = unpack2x16float(_e5842.y);
                        let _e5863 = unpack2x16float(_e5842.z);
                        let _e5865 = unpack2x16float(_e5842.w);
                        let _e5867 = unpack2x16float(_e5846.x);
                        let _e5869 = unpack2x16float(_e5846.y);
                        let _e5871 = unpack2x16float(_e5846.z);
                        let _e5873 = unpack2x16float(_e5846.w);
                        let _e5875 = unpack2x16float(_e5849.x);
                        let _e5931 = ((((((((((vec3<f32>(_e5851.x, _e5851.y, _e5853.x) * 0.282095f) + (vec3<f32>(_e5853.y, _e5855.x, _e5855.y) * _e4929)) + (vec3<f32>(_e5857.x, _e5857.y, _e5859.x) * _e4930)) + (vec3<f32>(_e5859.y, _e5861.x, _e5861.y) * _e4931)) + (vec3<f32>(_e5863.x, _e5863.y, _e5865.x) * _e4933)) + (vec3<f32>(_e5865.y, _e5867.x, _e5867.y) * _e4935)) + (vec3<f32>(_e5869.x, _e5869.y, _e5871.x) * _e4939)) + (vec3<f32>(_e5871.y, _e5873.x, _e5873.y) * _e4940)) + (vec3<f32>(_e5875.x, _e5875.y, unpack2x16float(_e5849.y).x) * _e4944)) * _e5835);
                        let _e5938 = min((_e4926 + vec3<i32>(1i, 1i, 1i)), _e4945);
                        let _e5947 = (_e4896 + ((_e5938.x + (_e4922.x * (_e5938.y + (_e4922.y * _e5938.z)))) * 4i));
                        let _e5954 = ((((((vec3<f32>(_e5938) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4885) * _e4859) * 2f) - _e4859) - _e4858);
                        let _e5960 = (dot((_e5954 * inverseSqrt(max(dot(_e5954, _e5954), 0.0000000001f))), _e4900) + 1f);
                        let _e5966 = (_e5947 + 3i);
                        let _e5970 = global_5.member[_e5966][1u];
                        let _e5975 = (((_e5399 * _e4928.z) * ((0.25f * (_e5960 * _e5960)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5970).y > 0.5f)));
                        let _e5978 = global_5.member[_e5947];
                        let _e5982 = global_5.member[(_e5947 + 1i)];
                        let _e5986 = global_5.member[(_e5947 + 2i)];
                        let _e5989 = global_5.member[_e5966];
                        let _e5991 = unpack2x16float(_e5978.x);
                        let _e5993 = unpack2x16float(_e5978.y);
                        let _e5995 = unpack2x16float(_e5978.z);
                        let _e5997 = unpack2x16float(_e5978.w);
                        let _e5999 = unpack2x16float(_e5982.x);
                        let _e6001 = unpack2x16float(_e5982.y);
                        let _e6003 = unpack2x16float(_e5982.z);
                        let _e6005 = unpack2x16float(_e5982.w);
                        let _e6007 = unpack2x16float(_e5986.x);
                        let _e6009 = unpack2x16float(_e5986.y);
                        let _e6011 = unpack2x16float(_e5986.z);
                        let _e6013 = unpack2x16float(_e5986.w);
                        let _e6015 = unpack2x16float(_e5989.x);
                        let _e6071 = ((((((((((vec3<f32>(_e5991.x, _e5991.y, _e5993.x) * 0.282095f) + (vec3<f32>(_e5993.y, _e5995.x, _e5995.y) * _e4929)) + (vec3<f32>(_e5997.x, _e5997.y, _e5999.x) * _e4930)) + (vec3<f32>(_e5999.y, _e6001.x, _e6001.y) * _e4931)) + (vec3<f32>(_e6003.x, _e6003.y, _e6005.x) * _e4933)) + (vec3<f32>(_e6005.y, _e6007.x, _e6007.y) * _e4935)) + (vec3<f32>(_e6009.x, _e6009.y, _e6011.x) * _e4939)) + (vec3<f32>(_e6011.y, _e6013.x, _e6013.y) * _e4940)) + (vec3<f32>(_e6015.x, _e6015.y, unpack2x16float(_e5989.y).x) * _e4944)) * _e5975);
                        let _e6076 = (((((((vec4<f32>(_e5086.x, _e5086.y, _e5086.z, _e4990) + vec4<f32>(_e5227.x, _e5227.y, _e5227.z, _e5131)) + vec4<f32>(_e5369.x, _e5369.y, _e5369.z, _e5273)) + vec4<f32>(_e5510.x, _e5510.y, _e5510.z, _e5414)) + vec4<f32>(_e5651.x, _e5651.y, _e5651.z, _e5555)) + vec4<f32>(_e5791.x, _e5791.y, _e5791.z, _e5695)) + vec4<f32>(_e5931.x, _e5931.y, _e5931.z, _e5835)) + vec4<f32>(_e6071.x, _e6071.y, _e6071.z, _e5975));
                        phi_26697_ = _e4821;
                        if (_e6076.w > 0.00001f) {
                            phi_26697_ = mix(_e4821, ((max(_e6076.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6076.w)) * _e4890.z), vec3(_e4878));
                        }
                        let _e6088 = phi_26697_;
                        phi_26696_ = _e6088;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6090 = phi_26696_;
                        phi_25660_ = _e6090;
                        phi_25659_ = (_e4823 + 1i);
                    }
                }
                let _e9196 = local_85;
                phi_25661_ = _e9196;
            } else {
                phi_25661_ = _e4672;
            }
            let _e6093 = phi_25661_;
            phi_25889_ = _e4796;
            if (_e4811 > 0.5f) {
                if _e4439 {
                    let _e6096 = reflect(-(_e1298), _e4366);
                    let _e6098 = global.member_29;
                    let _e6117 = vec2<f32>(((atan2(((_e6098.z * _e6096.x) - (_e6098.w * _e6096.z)), -(((_e6098.w * _e6096.x) + (_e6098.z * _e6096.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6096.y, -1f, 1f)) * 0.31830987f));
                    let _e6118 = (_e4343 * 5f);
                    let _e6120 = min(i32(_e6118), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6122 = local_9[_e6120];
                    let _e6126 = ((_e6117 * vec2<f32>(_e6122.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6127 = floor(_e6126);
                    let _e6128 = (_e6126 - _e6127);
                    let _e6130 = i32(_e6127.x);
                    let _e6132 = i32(_e6127.y);
                    phi_25684_ = _e6130;
                    if (_e6130 < 0i) {
                        phi_25684_ = (_e6130 + _e6122.z);
                    }
                    let _e6137 = phi_25684_;
                    phi_25685_ = _e6137;
                    if (_e6137 >= _e6122.z) {
                        phi_25685_ = (_e6137 - _e6122.z);
                    }
                    let _e6142 = phi_25685_;
                    let _e6143 = (_e6142 + 1i);
                    let _e6145 = select(_e6143, 0i, (_e6143 == _e6122.z));
                    let _e6149 = min((_e6132 + 1i), (_e6122.w - 1i));
                    let _e6150 = max(_e6132, 0i);
                    let _e6151 = _e6122.xy;
                    let _e6154 = textureLoad(global_6, (_e6151 + vec2<i32>(_e6142, _e6150)), 0i);
                    let _e6158 = textureLoad(global_6, (_e6151 + vec2<i32>(_e6145, _e6150)), 0i);
                    let _e6162 = textureLoad(global_6, (_e6151 + vec2<i32>(_e6142, _e6149)), 0i);
                    let _e6166 = textureLoad(global_6, (_e6151 + vec2<i32>(_e6145, _e6149)), 0i);
                    let _e6169 = vec3(_e6128.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6177 = local_10[(_e6120 + 1i)];
                    let _e6181 = ((_e6117 * vec2<f32>(_e6177.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6182 = floor(_e6181);
                    let _e6183 = (_e6181 - _e6182);
                    let _e6185 = i32(_e6182.x);
                    let _e6187 = i32(_e6182.y);
                    phi_25691_ = _e6185;
                    if (_e6185 < 0i) {
                        phi_25691_ = (_e6185 + _e6177.z);
                    }
                    let _e6192 = phi_25691_;
                    phi_25692_ = _e6192;
                    if (_e6192 >= _e6177.z) {
                        phi_25692_ = (_e6192 - _e6177.z);
                    }
                    let _e6197 = phi_25692_;
                    let _e6198 = (_e6197 + 1i);
                    let _e6200 = select(_e6198, 0i, (_e6198 == _e6177.z));
                    let _e6204 = min((_e6187 + 1i), (_e6177.w - 1i));
                    let _e6205 = max(_e6187, 0i);
                    let _e6206 = _e6177.xy;
                    let _e6209 = textureLoad(global_6, (_e6206 + vec2<i32>(_e6197, _e6205)), 0i);
                    let _e6213 = textureLoad(global_6, (_e6206 + vec2<i32>(_e6200, _e6205)), 0i);
                    let _e6217 = textureLoad(global_6, (_e6206 + vec2<i32>(_e6197, _e6204)), 0i);
                    let _e6221 = textureLoad(global_6, (_e6206 + vec2<i32>(_e6200, _e6204)), 0i);
                    let _e6224 = vec3(_e6183.x);
                    let _e6236 = global.member_29[1u];
                    phi_25698_ = (mix(mix(mix(_e6154.xyz, _e6158.xyz, _e6169), mix(_e6162.xyz, _e6166.xyz, _e6169), vec3(_e6128.y)), mix(mix(_e6209.xyz, _e6213.xyz, _e6224), mix(_e6217.xyz, _e6221.xyz, _e6224), vec3(_e6183.y)), vec3((_e6118 - f32(_e6120)))) * _e6236);
                } else {
                    let _e6241 = global.member_9;
                    let _e6244 = global.member_8;
                    let _e6253 = global.member_8[3u];
                    phi_25698_ = mix((mix(_e6241.xyz, _e6244.xyz, vec3(((reflect(-(_e1298), _e4366).y * 0.5f) + 0.5f))) * _e6253), _e4672, vec3(_e4343));
                }
                let _e6258 = phi_25698_;
                let _e6260 = reflect(-(_e1298), _e4366);
                phi_25780_ = vec3<f32>(0f, 0f, 0f);
                phi_25714_ = 0f;
                phi_25713_ = 0i;
                loop {
                    let _e6263 = phi_25780_;
                    let _e6265 = phi_25714_;
                    let _e6267 = phi_25713_;
                    local_65 = _e6265;
                    local_66 = _e6263;
                    if (_e6267 < i32(_e4811)) {
                        if (_e6265 > 0.999f) {
                            break;
                        }
                        let _e6270 = (_e6267 * 8i);
                        let _e6273 = global_5.member[_e6270];
                        let _e6274 = bitcast<vec4<f32>>(_e6273);
                        let _e6278 = global_5.member[(_e6270 + 1i)];
                        let _e6279 = bitcast<vec4<f32>>(_e6278);
                        let _e6283 = global_5.member[(_e6270 + 2i)];
                        let _e6284 = bitcast<vec4<f32>>(_e6283);
                        let _e6285 = _e6274.xyz;
                        let _e6289 = _e6279.xyz;
                        let _e6293 = _e6284.xyz;
                        let _e6297 = vec3<f32>((dot(_e6285, _e1296) + _e6274.w), (dot(_e6289, _e1296) + _e6279.w), (dot(_e6293, _e1296) + _e6284.w));
                        let _e6301 = global_5.member[(_e6270 + 3i)];
                        let _e6302 = bitcast<vec4<f32>>(_e6301);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6307 = (_e6302.xyz - abs(_e6297));
                                let _e6312 = min(_e6307.x, min(_e6307.y, _e6307.z));
                                if (_e6312 <= 0f) {
                                    phi_25715_ = 0f;
                                    break;
                                }
                                if (_e6302.w <= 0f) {
                                    phi_25715_ = 1f;
                                    break;
                                }
                                let _e6316 = min((_e6312 / _e6302.w), 1f);
                                phi_25715_ = ((_e6316 * _e6316) * (3f - (2f * _e6316)));
                                break;
                            }
                        }
                        let _e6322 = phi_25715_;
                        if (_e6322 <= 0f) {
                            phi_26711_ = _e6263;
                            phi_26710_ = _e6265;
                            continue;
                        }
                        let _e6327 = global_5.member[(_e6270 + 4i)];
                        let _e6328 = bitcast<vec4<f32>>(_e6327);
                        let _e6332 = global_5.member[(_e6270 + 5i)];
                        let _e6333 = bitcast<vec4<f32>>(_e6332);
                        let _e6337 = vec3<f32>(dot(_e6285, _e6260), dot(_e6289, _e6260), dot(_e6293, _e6260));
                        if (_e6328.w > 0.5f) {
                            let _e6340 = _e6328.xyz;
                            let _e6342 = -(_e6340);
                            let _e6343 = clamp(_e6297, _e6342, _e6340);
                            let _e6347 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6337));
                            let _e6351 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6342, _e6340, step(vec3<f32>(0f, 0f, 0f), _e6337)) - _e6343) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6337, _e6347)), _e6347);
                            let _e6360 = ((_e6343 + (_e6337 * max(min(_e6351.x, min(_e6351.y, _e6351.z)), 0f))) - _e6333.xyz);
                            if (dot(_e6360, _e6360) > 0.000000000001f) {
                                phi_25716_ = normalize(_e6360);
                            } else {
                                phi_25716_ = _e6337;
                            }
                            let _e6365 = phi_25716_;
                            phi_25717_ = _e6365;
                        } else {
                            phi_25717_ = _e6337;
                        }
                        let _e6367 = phi_25717_;
                        let _e6372 = global_5.member[(_e6270 + 6i)][0u];
                        let _e6373 = bitcast<i32>(_e6372);
                        let _e6384 = vec2<f32>(((atan2(_e6367.x, -(_e6367.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6367.y, -1f, 1f)) * 0.31830987f));
                        let _e6385 = (_e4343 * 5f);
                        let _e6387 = min(i32(_e6385), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6389 = local_8[_e6387];
                        let _e6391 = (_e6373 + _e6389.x);
                        let _e6395 = ((_e6384 * vec2<f32>(_e6389.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6396 = floor(_e6395);
                        let _e6397 = (_e6395 - _e6396);
                        let _e6399 = i32(_e6396.x);
                        let _e6401 = i32(_e6396.y);
                        phi_25718_ = _e6399;
                        if (_e6399 < 0i) {
                            phi_25718_ = (_e6399 + _e6389.y);
                        }
                        let _e6406 = phi_25718_;
                        phi_25719_ = _e6406;
                        if (_e6406 >= _e6389.y) {
                            phi_25719_ = (_e6406 - _e6389.y);
                        }
                        let _e6411 = phi_25719_;
                        let _e6412 = (_e6411 + 1i);
                        let _e6414 = select(_e6412, 0i, (_e6412 == _e6389.y));
                        let _e6421 = (_e6391 + (max(_e6401, 0i) * _e6389.y));
                        let _e6422 = (_e6421 + _e6411);
                        let _e6427 = global_5.member[(_e6422 >> bitcast<u32>(1i))];
                        if ((_e6422 & 1i) == 0i) {
                            phi_25725_ = _e6427.xy;
                        } else {
                            phi_25725_ = _e6427.zw;
                        }
                        let _e6433 = phi_25725_;
                        let _e6435 = unpack2x16float(_e6433.x);
                        let _e6442 = (_e6421 + _e6414);
                        let _e6447 = global_5.member[(_e6442 >> bitcast<u32>(1i))];
                        if ((_e6442 & 1i) == 0i) {
                            phi_25727_ = _e6447.xy;
                        } else {
                            phi_25727_ = _e6447.zw;
                        }
                        let _e6453 = phi_25727_;
                        let _e6455 = unpack2x16float(_e6453.x);
                        let _e6463 = (_e6391 + (min((_e6401 + 1i), (_e6389.z - 1i)) * _e6389.y));
                        let _e6464 = (_e6463 + _e6411);
                        let _e6469 = global_5.member[(_e6464 >> bitcast<u32>(1i))];
                        if ((_e6464 & 1i) == 0i) {
                            phi_25730_ = _e6469.xy;
                        } else {
                            phi_25730_ = _e6469.zw;
                        }
                        let _e6475 = phi_25730_;
                        let _e6477 = unpack2x16float(_e6475.x);
                        let _e6484 = (_e6463 + _e6414);
                        let _e6489 = global_5.member[(_e6484 >> bitcast<u32>(1i))];
                        if ((_e6484 & 1i) == 0i) {
                            phi_25731_ = _e6489.xy;
                        } else {
                            phi_25731_ = _e6489.zw;
                        }
                        let _e6495 = phi_25731_;
                        let _e6497 = unpack2x16float(_e6495.x);
                        let _e6505 = vec3(_e6397.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6513 = local_7[(_e6387 + 1i)];
                        let _e6515 = (_e6373 + _e6513.x);
                        let _e6519 = ((_e6384 * vec2<f32>(_e6513.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6520 = floor(_e6519);
                        let _e6521 = (_e6519 - _e6520);
                        let _e6523 = i32(_e6520.x);
                        let _e6525 = i32(_e6520.y);
                        phi_25732_ = _e6523;
                        if (_e6523 < 0i) {
                            phi_25732_ = (_e6523 + _e6513.y);
                        }
                        let _e6530 = phi_25732_;
                        phi_25733_ = _e6530;
                        if (_e6530 >= _e6513.y) {
                            phi_25733_ = (_e6530 - _e6513.y);
                        }
                        let _e6535 = phi_25733_;
                        let _e6536 = (_e6535 + 1i);
                        let _e6538 = select(_e6536, 0i, (_e6536 == _e6513.y));
                        let _e6545 = (_e6515 + (max(_e6525, 0i) * _e6513.y));
                        let _e6546 = (_e6545 + _e6535);
                        let _e6551 = global_5.member[(_e6546 >> bitcast<u32>(1i))];
                        if ((_e6546 & 1i) == 0i) {
                            phi_25739_ = _e6551.xy;
                        } else {
                            phi_25739_ = _e6551.zw;
                        }
                        let _e6557 = phi_25739_;
                        let _e6559 = unpack2x16float(_e6557.x);
                        let _e6566 = (_e6545 + _e6538);
                        let _e6571 = global_5.member[(_e6566 >> bitcast<u32>(1i))];
                        if ((_e6566 & 1i) == 0i) {
                            phi_25741_ = _e6571.xy;
                        } else {
                            phi_25741_ = _e6571.zw;
                        }
                        let _e6577 = phi_25741_;
                        let _e6579 = unpack2x16float(_e6577.x);
                        let _e6587 = (_e6515 + (min((_e6525 + 1i), (_e6513.z - 1i)) * _e6513.y));
                        let _e6588 = (_e6587 + _e6535);
                        let _e6593 = global_5.member[(_e6588 >> bitcast<u32>(1i))];
                        if ((_e6588 & 1i) == 0i) {
                            phi_25744_ = _e6593.xy;
                        } else {
                            phi_25744_ = _e6593.zw;
                        }
                        let _e6599 = phi_25744_;
                        let _e6601 = unpack2x16float(_e6599.x);
                        let _e6608 = (_e6587 + _e6538);
                        let _e6613 = global_5.member[(_e6608 >> bitcast<u32>(1i))];
                        if ((_e6608 & 1i) == 0i) {
                            phi_25745_ = _e6613.xy;
                        } else {
                            phi_25745_ = _e6613.zw;
                        }
                        let _e6619 = phi_25745_;
                        let _e6621 = unpack2x16float(_e6619.x);
                        let _e6629 = vec3(_e6521.x);
                        let _e6642 = (_e6322 * (1f - _e6265));
                        phi_26711_ = (_e6263 + ((mix(mix(mix(vec3<f32>(_e6435.x, _e6435.y, unpack2x16float(_e6433.y).x), vec3<f32>(_e6455.x, _e6455.y, unpack2x16float(_e6453.y).x), _e6505), mix(vec3<f32>(_e6477.x, _e6477.y, unpack2x16float(_e6475.y).x), vec3<f32>(_e6497.x, _e6497.y, unpack2x16float(_e6495.y).x), _e6505), vec3(_e6397.y)), mix(mix(vec3<f32>(_e6559.x, _e6559.y, unpack2x16float(_e6557.y).x), vec3<f32>(_e6579.x, _e6579.y, unpack2x16float(_e6577.y).x), _e6629), mix(vec3<f32>(_e6601.x, _e6601.y, unpack2x16float(_e6599.y).x), vec3<f32>(_e6621.x, _e6621.y, unpack2x16float(_e6619.y).x), _e6629), vec3(_e6521.y)), vec3((_e6385 - f32(_e6387)))) * _e6333.w) * _e6642));
                        phi_26710_ = (_e6265 + _e6642);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6647 = phi_26711_;
                        let _e6649 = phi_26710_;
                        phi_25780_ = _e6647;
                        phi_25714_ = _e6649;
                        phi_25713_ = (_e6267 + 1i);
                    }
                }
                let _e6652 = local_65;
                let _e6656 = local_66;
                let _e6657 = (_e6656 + (_e6258 * (1f - _e6652)));
                phi_5456_ = _e2067;
                if _e2067 {
                    let _e6660 = global.member_33[2u];
                    phi_5456_ = (_e6660 > 0.5f);
                }
                let _e6663 = phi_5456_;
                phi_25890_ = _e6657;
                if _e6663 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6666 = global.member_31;
                            let _e6667 = _e6666.xyz;
                            let _e6670 = global.member_33[0u];
                            let _e6675 = global.member_31[3u];
                            let _e6684 = global.member_32[1u];
                            let _e6690 = global.member_32[0u];
                            let _e6693 = (((_e6690 * (1f - smoothstep((_e6670 * 0.5f), _e6670, abs((dot(_e6667, _e1296) - _e6675))))) * smoothstep(0.5f, 0.9f, dot(_e1303, _e6667))) * (1f - smoothstep((_e6684 * 0.5f), _e6684, _e4343)));
                            if (_e6693 <= 0f) {
                                phi_25856_ = _e6657;
                                break;
                            }
                            let _e6700 = global.member_32[3u];
                            let _e6702 = (_e1296 + ((_e1288 - (_e6667 * dot(_e1288, _e6667))) * _e6700));
                            let _e6704 = global.member_30;
                            let _e6709 = (_e6704 * vec4<f32>(_e6702.x, _e6702.y, _e6702.z, 1f));
                            let _e6721 = global.member_32[2u];
                            phi_25855_ = 0f;
                            phi_25854_ = vec3<f32>(0f, 0f, 0f);
                            phi_25853_ = 0i;
                            loop {
                                let _e6724 = phi_25855_;
                                let _e6726 = phi_25854_;
                                let _e6728 = phi_25853_;
                                local_67 = _e6726;
                                local_68 = _e6724;
                                if (_e6728 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6730 = f32(_e6728);
                                    let _e6735 = (_e6730 * 2.3999631f);
                                    let _e6739 = global.member_33[1u];
                                    let _e6744 = ((((vec2<f32>(_e6709.x, -(_e6709.y)) / vec2(_e6709.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6735) * _e6739), sin(_e6735)) * (sqrt(((_e6730 + 0.5f) * 0.083333336f)) * (_e6721 * _e4343))));
                                    let _e6746 = min(_e6744, (vec2<f32>(1f, 1f) - _e6744));
                                    let _e6750 = smoothstep(0f, 0.04f, min(_e6746.x, _e6746.y));
                                    let _e6752 = textureSampleLevel(global_24, global_7, clamp(_e6744, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6753 = _e6752.xyz;
                                    phi_25855_ = (_e6724 + (_e6752.w * _e6750));
                                    phi_25854_ = (_e6726 + ((_e6753 / (vec3<f32>(1f, 1f, 1f) - min(_e6753, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6750));
                                    phi_25853_ = (_e6728 + 1i);
                                }
                            }
                            let _e6764 = local_67;
                            let _e6767 = local_68;
                            phi_25856_ = mix(_e6657, ((_e6764 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6657 * (1f - (_e6767 * 0.083333336f)))), vec3(_e6693));
                            break;
                        }
                    }
                    let _e6775 = phi_25856_;
                    phi_25890_ = _e6775;
                }
                let _e6777 = phi_25890_;
                phi_25889_ = _e6777;
            }
            let _e6779 = phi_25889_;
            phi_26148_ = (_e4808 + (((_e4803 * (_e6093 - _e4672)) + (_e4801 * (_e6779 - _e4796))) * _e2153));
        }
        let _e6788 = phi_26148_;
        let _e6791 = global.member_13[3u];
        phi_26226_ = _e6788;
        if (_e6791 > 0.5f) {
            let _e6794 = global.member_11;
            let _e6799 = global.member_11[3u];
            let _e6801 = global_3;
            let _e6802 = _e6801.xy;
            let _e6804 = global.member_12;
            let _e6809 = global.member_13;
            let _e6812 = clamp(floor((_e6802 * _e6804.xy)), vec2<f32>(0f, 0f), (_e6809.xy - vec2<f32>(1f, 1f)));
            let _e6817 = global.member_12[2u];
            let _e6821 = global.member_12[3u];
            let _e6826 = global.member_13[2u];
            let _e6831 = global.member_13[1u];
            let _e6837 = global.member_13[0u];
            let _e6841 = u32(((((clamp(floor(((log2(max((dot(_e6794.xyz, _e1296) + _e6799), 0.000001f)) * _e6817) + _e6821)), 0f, (_e6826 - 1f)) * _e6831) + _e6812.y) * _e6837) + _e6812.x));
            let _e6848 = global_22.member[(_e6841 >> bitcast<u32>(2i))][(_e6841 & 3u)];
            let _e6849 = (_e6848 & 65535u);
            phi_26147_ = _e6788;
            phi_25991_ = _e6849;
            loop {
                let _e6853 = phi_26147_;
                let _e6855 = phi_25991_;
                local_89 = _e6853;
                if (_e6855 < (_e6849 + (_e6848 >> bitcast<u32>(16i)))) {
                    let _e6858 = (_e6855 / 3u);
                    let _e6865 = global_23.member[(_e6858 >> bitcast<u32>(2i))][(_e6858 & 3u)];
                    let _e6871 = ((_e6865 >> bitcast<u32>(((_e6855 - (_e6858 * 3u)) * 10u))) & 1023u);
                    let _e6874 = global_18.member[_e6871];
                    let _e6876 = (_e6874.xyz - _e1296);
                    let _e6877 = dot(_e6876, _e6876);
                    let _e6879 = (_e6877 * _e6874.w);
                    let _e6882 = clamp((1f - (_e6879 * _e6879)), 0f, 1f);
                    let _e6885 = (_e6876 * inverseSqrt(max(_e6877, 0.00000001f)));
                    let _e6888 = global_20.member[_e6871];
                    let _e6891 = global_21.member[_e6871];
                    let _e6899 = clamp(((dot(-(_e6885), _e6891.xyz) * _e6888.w) + _e6891.w), 0f, 1f);
                    let _e6906 = (_e6888.xyz * ((((_e6882 * _e6882) * _e6899) * _e6899) / max(_e6877, 0.0001f)));
                    phi_26145_ = _e6906;
                    if _e1306 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6910 = global.member_21[2u];
                                let _e6911 = u32(_e6910);
                                if (_e6871 < _e6911) {
                                    let _e6915 = global.member_26[_e6871];
                                    let _e6918 = global.member_15[_e6871];
                                    let _e6927 = (_e6915.z * max((_e6918 * vec4<f32>(_e1296.x, _e1296.y, _e1296.z, 1f)).w, 0f));
                                    let _e6930 = global.member_25[0u];
                                    let _e6936 = global.member_25[1u];
                                    let _e6939 = ((_e1296 + (_e1303 * (_e6927 * _e6930))) + (_e6885 * (_e6927 * _e6936)));
                                    let _e6944 = (_e6918 * vec4<f32>(_e6939.x, _e6939.y, _e6939.z, 1f));
                                    if (_e6944.w <= 0f) {
                                        phi_26028_ = 1f;
                                        break;
                                    }
                                    let _e6949 = (_e6944.xyz / vec3(_e6944.w));
                                    let _e6951 = (_e6949.x < 0f);
                                    phi_18480_ = _e6951;
                                    if !(_e6951) {
                                        phi_18480_ = (_e6949.x > 1f);
                                    }
                                    let _e6955 = phi_18480_;
                                    phi_18487_ = _e6955;
                                    if !(_e6955) {
                                        phi_18487_ = (_e6949.y < 0f);
                                    }
                                    let _e6960 = phi_18487_;
                                    phi_18494_ = _e6960;
                                    if !(_e6960) {
                                        phi_18494_ = (_e6949.y > 1f);
                                    }
                                    let _e6965 = phi_18494_;
                                    phi_18501_ = _e6965;
                                    if !(_e6965) {
                                        phi_18501_ = (_e6949.z > 1f);
                                    }
                                    let _e6970 = phi_18501_;
                                    if _e6970 {
                                        phi_26028_ = 1f;
                                        break;
                                    }
                                    let _e6973 = _e6915.xy;
                                    let _e6975 = global.member_23;
                                    let _e6976 = _e6975.zw;
                                    let _e6979 = global.member_25[3u];
                                    let _e6981 = (_e6973 + (_e6949.xy * _e6976));
                                    let _e6983 = global.member_22;
                                    let _e6984 = _e6983.xy;
                                    let _e6985 = (_e6984 * 0.5f);
                                    let _e6986 = (_e6973 + _e6985);
                                    let _e6988 = ((_e6973 + _e6976) - _e6985);
                                    let _e6993 = vec4<f32>(_e6986.x, _e6986.y, _e6988.x, _e6988.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6997 = global.member_25[2u];
                                            let _e6998 = i32(_e6997);
                                            if (_e6998 > 0i) {
                                                let _e7003 = global.member_10[3u];
                                                let _e7011 = (fract((52.982918f * fract(dot((_e6802 + vec2((5.588238f * _e7003))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26027_ = vec2<f32>(cos(_e7011), sin(_e7011));
                                                phi_26025_ = 0f;
                                                phi_26024_ = 0f;
                                                phi_26023_ = 0i;
                                                loop {
                                                    let _e7018 = phi_26027_;
                                                    let _e7020 = phi_26025_;
                                                    let _e7022 = phi_26024_;
                                                    let _e7024 = phi_26023_;
                                                    local_69 = _e7022;
                                                    local_70 = _e7020;
                                                    if (_e7024 < _e6998) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7028 = ((f32(_e7024) + 0.5f) * (1f / f32(_e6998)));
                                                        let _e7032 = (1f - (0.5f * _e7028));
                                                        let _e7037 = clamp((_e6981 + ((_e7018 * sqrt(_e7028)) * (_e6984 * _e6979))), _e6993.xy, _e6993.zw);
                                                        let _e7042 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7037.x, _e7037.y, _e6949.z).xy, _e6949.z);
                                                        phi_26027_ = vec2<f32>(((_e7018.x * -0.7373688f) - (_e7018.y * 0.6754903f)), ((_e7018.x * 0.6754903f) + (_e7018.y * -0.7373688f)));
                                                        phi_26025_ = (_e7020 + _e7032);
                                                        phi_26024_ = (_e7022 + (_e7032 * _e7042));
                                                        phi_26023_ = (_e7024 + 1i);
                                                    }
                                                }
                                                let _e7057 = local_69;
                                                let _e7059 = local_70;
                                                phi_26026_ = (_e7057 / _e7059);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7064 = global.member_22[2u];
                                                    let _e7065 = i32(_e7064);
                                                    if (_e7065 <= 0i) {
                                                        let _e7069 = clamp(_e6981, _e6993.xy, _e6993.zw);
                                                        let _e7074 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7069.x, _e7069.y, _e6949.z).xy, _e6949.z);
                                                        phi_26022_ = _e7074;
                                                        break;
                                                    }
                                                    let _e7076 = ((_e6981 / _e6984) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7077 = floor(_e7076);
                                                    let _e7078 = (_e7076 - _e7077);
                                                    let _e7080 = (_e7065 == 1i);
                                                    if _e7080 {
                                                        let _e7081 = (_e7078 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7081);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7081);
                                                        let _e7087 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7078) / _e7087) - vec2<f32>(1f, 1f));
                                                        let _e7091 = local_3[1i];
                                                        local_4[1i] = ((_e7078 / _e7091) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7095 = (_e7078 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7095);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7095);
                                                        let _e7103 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7078 * 2f)) / _e7103) - vec2<f32>(2f, 2f));
                                                        let _e7108 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7078) / _e7108);
                                                        let _e7111 = local_3[2i];
                                                        local_4[2i] = ((_e7078 / _e7111) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7116 = select(3i, 2i, _e7080);
                                                    phi_26015_ = 0f;
                                                    phi_26012_ = 0i;
                                                    loop {
                                                        let _e7118 = phi_26015_;
                                                        let _e7120 = phi_26012_;
                                                        local_71 = _e7118;
                                                        if (_e7120 < _e7116) {
                                                            phi_26021_ = _e7118;
                                                            phi_26018_ = 0i;
                                                            loop {
                                                                let _e7123 = phi_26021_;
                                                                let _e7125 = phi_26018_;
                                                                local_87 = _e7123;
                                                                if (_e7125 < _e7116) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7129 = local_4[_e7125][0u];
                                                                    let _e7132 = local_4[_e7120][1u];
                                                                    let _e7138 = clamp((_e6984 * ((_e7077 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7129, _e7132))), _e6993.xy, _e6993.zw);
                                                                    let _e7141 = local_3[_e7125][0u];
                                                                    let _e7144 = local_3[_e7120][1u];
                                                                    let _e7150 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7138.x, _e7138.y, _e6949.z).xy, _e6949.z);
                                                                    phi_26021_ = (_e7123 + ((_e7141 * _e7144) * _e7150));
                                                                    phi_26018_ = (_e7125 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9250 = local_87;
                                                            phi_26015_ = _e9250;
                                                            phi_26012_ = (_e7120 + 1i);
                                                        }
                                                    }
                                                    let _e7156 = local_71;
                                                    phi_26022_ = (_e7156 * select(0.0069444445f, 0.0625f, _e7080));
                                                    break;
                                                }
                                            }
                                            let _e7159 = phi_26022_;
                                            phi_26026_ = _e7159;
                                            break;
                                        }
                                    }
                                    let _e7161 = phi_26026_;
                                    phi_26028_ = _e7161;
                                    break;
                                }
                                let _e7162 = (_e6871 - _e6911);
                                let _e7165 = global.member_21[3u];
                                if (_e7162 >= u32(_e7165)) {
                                    phi_26028_ = 1f;
                                    break;
                                }
                                let _e7170 = global.member_27[_e7162];
                                let _e7173 = global.member_28[_e7162];
                                let _e7175 = _e7170.xyz;
                                let _e7178 = (_e7170.w * length((_e1296 - _e7175)));
                                let _e7181 = global.member_25[0u];
                                let _e7187 = global.member_25[1u];
                                let _e7191 = (((_e1296 + (_e1303 * (_e7178 * _e7181))) + (_e6885 * (_e7178 * _e7187))) - _e7175);
                                let _e7192 = abs(_e7191);
                                let _e7195 = (_e7192.x >= _e7192.y);
                                phi_18573_ = _e7195;
                                if _e7195 {
                                    phi_18573_ = (_e7192.x >= _e7192.z);
                                }
                                let _e7199 = phi_18573_;
                                if _e7199 {
                                    phi_25994_ = select(1i, 0i, (_e7191.x > 0f));
                                    phi_25992_ = _e7192.x;
                                } else {
                                    let _e7204 = (_e7192.y >= _e7192.z);
                                    if _e7204 {
                                        phi_25995_ = select(3i, 2i, (_e7191.y > 0f));
                                    } else {
                                        phi_25995_ = select(5i, 4i, (_e7191.z > 0f));
                                    }
                                    let _e7212 = phi_25995_;
                                    phi_25994_ = _e7212;
                                    phi_25992_ = select(_e7192.z, _e7192.y, _e7204);
                                }
                                let _e7215 = phi_25994_;
                                let _e7217 = phi_25992_;
                                if (_e7217 <= 0f) {
                                    phi_26028_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7220 = local_5[_e7215];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7223 = local_6[_e7215];
                                let _e7228 = global.member_24[2u];
                                let _e7231 = (vec2<f32>(dot(_e7191, _e7220), dot(_e7191, _e7223)) / vec2((_e7217 * _e7228)));
                                let _e7235 = (_e7173.z + (_e7173.w / _e7217));
                                if (_e7235 > 1f) {
                                    phi_26028_ = 1f;
                                    break;
                                }
                                let _e7250 = global.member_24;
                                let _e7251 = _e7250.xy;
                                let _e7253 = (_e7173.xy + (vec2<f32>(f32((_e7215 - (i32(floor((f32(_e7215) / f32(3i)))) * 3i))), f32((_e7215 / 3i))) * _e7251));
                                let _e7263 = global.member_25[3u];
                                let _e7265 = (_e7253 + (vec2<f32>((0.5f + (0.5f * _e7231.x)), (0.5f - (0.5f * _e7231.y))) * _e7251));
                                let _e7267 = global.member_22;
                                let _e7268 = _e7267.xy;
                                let _e7269 = (_e7268 * 0.5f);
                                let _e7270 = (_e7253 + _e7269);
                                let _e7272 = ((_e7253 + _e7251) - _e7269);
                                let _e7277 = vec4<f32>(_e7270.x, _e7270.y, _e7272.x, _e7272.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7281 = global.member_25[2u];
                                        let _e7282 = i32(_e7281);
                                        if (_e7282 > 0i) {
                                            let _e7287 = global.member_10[3u];
                                            let _e7295 = (fract((52.982918f * fract(dot((_e6802 + vec2((5.588238f * _e7287))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26011_ = vec2<f32>(cos(_e7295), sin(_e7295));
                                            phi_26009_ = 0f;
                                            phi_26008_ = 0f;
                                            phi_26007_ = 0i;
                                            loop {
                                                let _e7302 = phi_26011_;
                                                let _e7304 = phi_26009_;
                                                let _e7306 = phi_26008_;
                                                let _e7308 = phi_26007_;
                                                local_72 = _e7306;
                                                local_73 = _e7304;
                                                if (_e7308 < _e7282) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7312 = ((f32(_e7308) + 0.5f) * (1f / f32(_e7282)));
                                                    let _e7316 = (1f - (0.5f * _e7312));
                                                    let _e7321 = clamp((_e7265 + ((_e7302 * sqrt(_e7312)) * (_e7268 * _e7263))), _e7277.xy, _e7277.zw);
                                                    let _e7326 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7321.x, _e7321.y, _e7235).xy, _e7235);
                                                    phi_26011_ = vec2<f32>(((_e7302.x * -0.7373688f) - (_e7302.y * 0.6754903f)), ((_e7302.x * 0.6754903f) + (_e7302.y * -0.7373688f)));
                                                    phi_26009_ = (_e7304 + _e7316);
                                                    phi_26008_ = (_e7306 + (_e7316 * _e7326));
                                                    phi_26007_ = (_e7308 + 1i);
                                                }
                                            }
                                            let _e7341 = local_72;
                                            let _e7343 = local_73;
                                            phi_26010_ = (_e7341 / _e7343);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7348 = global.member_22[2u];
                                                let _e7349 = i32(_e7348);
                                                if (_e7349 <= 0i) {
                                                    let _e7353 = clamp(_e7265, _e7277.xy, _e7277.zw);
                                                    let _e7358 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7353.x, _e7353.y, _e7235).xy, _e7235);
                                                    phi_26006_ = _e7358;
                                                    break;
                                                }
                                                let _e7360 = ((_e7265 / _e7268) + vec2<f32>(0.5f, 0.5f));
                                                let _e7361 = floor(_e7360);
                                                let _e7362 = (_e7360 - _e7361);
                                                let _e7364 = (_e7349 == 1i);
                                                if _e7364 {
                                                    let _e7365 = (_e7362 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7365);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7365);
                                                    let _e7371 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7362) / _e7371) - vec2<f32>(1f, 1f));
                                                    let _e7375 = local_1[1i];
                                                    local_2[1i] = ((_e7362 / _e7375) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7379 = (_e7362 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7379);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7379);
                                                    let _e7387 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7362 * 2f)) / _e7387) - vec2<f32>(2f, 2f));
                                                    let _e7392 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7362) / _e7392);
                                                    let _e7395 = local_1[2i];
                                                    local_2[2i] = ((_e7362 / _e7395) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7400 = select(3i, 2i, _e7364);
                                                phi_25999_ = 0f;
                                                phi_25996_ = 0i;
                                                loop {
                                                    let _e7402 = phi_25999_;
                                                    let _e7404 = phi_25996_;
                                                    local_74 = _e7402;
                                                    if (_e7404 < _e7400) {
                                                        phi_26005_ = _e7402;
                                                        phi_26002_ = 0i;
                                                        loop {
                                                            let _e7407 = phi_26005_;
                                                            let _e7409 = phi_26002_;
                                                            local_88 = _e7407;
                                                            if (_e7409 < _e7400) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7413 = local_2[_e7409][0u];
                                                                let _e7416 = local_2[_e7404][1u];
                                                                let _e7422 = clamp((_e7268 * ((_e7361 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7413, _e7416))), _e7277.xy, _e7277.zw);
                                                                let _e7425 = local_1[_e7409][0u];
                                                                let _e7428 = local_1[_e7404][1u];
                                                                let _e7434 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7422.x, _e7422.y, _e7235).xy, _e7235);
                                                                phi_26005_ = (_e7407 + ((_e7425 * _e7428) * _e7434));
                                                                phi_26002_ = (_e7409 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9269 = local_88;
                                                        phi_25999_ = _e9269;
                                                        phi_25996_ = (_e7404 + 1i);
                                                    }
                                                }
                                                let _e7440 = local_74;
                                                phi_26006_ = (_e7440 * select(0.0069444445f, 0.0625f, _e7364));
                                                break;
                                            }
                                        }
                                        let _e7443 = phi_26006_;
                                        phi_26010_ = _e7443;
                                        break;
                                    }
                                }
                                let _e7445 = phi_26010_;
                                phi_26028_ = _e7445;
                                break;
                            }
                        }
                        let _e7447 = phi_26028_;
                        phi_26145_ = (_e6906 * _e7447);
                    }
                    let _e7450 = phi_26145_;
                    let _e7452 = normalize((_e6885 + _e1298));
                    let _e7454 = clamp(dot(_e1288, _e6885), 0f, 1f);
                    let _e7456 = clamp(dot(_e1288, _e7452), 0f, 1f);
                    let _e7462 = (_e4348 + (_e4385 * pow((1f - clamp(dot(_e1298, _e7452), 0f, 1f)), 5f)));
                    let _e7465 = (((_e7456 * _e7456) * _e4390) + 1f);
                    local_86 = (_e6853 + (((((vec3<f32>(1f, 1f, 1f) - _e7462) * _e4346) + ((_e7462 * ((_e4388 / ((3.1415927f * _e7465) * _e7465)) * (0.5f / max(((_e7454 * _e4400) + (_e4380 * sqrt((((_e7454 * _e7454) * _e4397) + _e4388)))), 0.00001f)))) * 3.1415927f)) * _e7454) * _e7450));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9236 = local_86;
                    phi_26147_ = _e9236;
                    phi_25991_ = (_e6855 + bitcast<u32>(1i));
                }
            }
            let _e9280 = local_89;
            phi_26226_ = _e9280;
        }
        let _e7490 = phi_26226_;
        phi_26222_ = _e7490;
    }
    let _e7492 = phi_26222_;
    let _e7495 = global_10.member_1[1u];
    let _e7499 = global_10.member_5;
    let _e7501 = textureSample(global_33, global_7, _e310);
    let _e7504 = global_30;
    let _e7509 = global_32[2u];
    let _e7513 = -(length(_e1297));
    let _e7516 = global.member_7[3u];
    let _e7522 = global.member_9[3u];
    phi_26312_ = (1f - exp((_e7513 * _e7516)));
    if (_e7522 != 0f) {
        let _e7526 = (_e7522 * (_e1296 - _e1295).y);
        if (abs(_e7526) < 0.0001f) {
            phi_26309_ = (1f - (0.5f * _e7526));
        } else {
            phi_26309_ = ((1f - exp(min(-(_e7526), 60f))) / _e7526);
        }
        let _e7537 = phi_26309_;
        let _e7541 = global.member_6[1u];
        let _e7544 = global.member_6[3u];
        phi_26312_ = (1f - exp(((_e7513 * (_e7516 * exp(min((-(_e7522) * (_e7541 - _e7544)), 30f)))) * _e7537)));
    }
    let _e7555 = phi_26312_;
    let _e7557 = global.member_7;
    let _e7563 = global.member_34[2u];
    phi_26363_ = mix((mix(_e7492, _e2059, vec3(_e7495)) + (((_e7499.xyz * _e7501.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7504.yzw)) * _e7509)), _e7557.xyz, vec3(_e7555));
    if (_e7563 > 0.5f) {
        let _e7567 = global.member_29[0u];
        if (_e7567 > 0.5f) {
            let _e7570 = global.member_29;
            let _e7577 = ((_e7570.z * _e1288.x) - (_e7570.w * _e1288.z));
            let _e7581 = ((_e7570.w * _e1288.x) + (_e7570.z * _e1288.z));
            let _e7585 = (1.092548f * _e7577);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1288.y), (0.488603f * _e7581), (0.488603f * _e7577), (_e7585 * _e1288.y), ((1.092548f * _e1288.y) * _e7581), (0.315392f * (((3f * _e7581) * _e7581) - 1f)), (_e7585 * _e7581), (0.546274f * ((_e7577 * _e7577) - (_e1288.y * _e1288.y))));
            phi_26322_ = vec3<f32>(0f, 0f, 0f);
            phi_26321_ = 0i;
            loop {
                let _e7600 = phi_26322_;
                let _e7602 = phi_26321_;
                local_75 = _e7600;
                if (_e7602 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7606 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e7602, 0i)), 0i);
                    let _e7609 = local[_e7602];
                    phi_26322_ = (_e7600 + (_e7606.xyz * _e7609));
                    phi_26321_ = (_e7602 + 1i);
                }
            }
            let _e7614 = local_75;
            let _e7618 = global.member_29[1u];
            phi_26323_ = (max(_e7614, vec3<f32>(0f, 0f, 0f)) * _e7618);
        } else {
            let _e7621 = global.member_9;
            let _e7624 = global.member_8;
            let _e7633 = global.member_8[3u];
            phi_26323_ = (mix(_e7621.xyz, _e7624.xyz, vec3(((_e1288.y * 0.5f) + 0.5f))) * _e7633);
        }
        let _e7636 = phi_26323_;
        let _e7639 = global.member_34[1u];
        phi_26328_ = _e7636;
        if (_e7639 > 0.5f) {
            let _e7644 = global.member_34[0u];
            phi_26327_ = _e7636;
            phi_26326_ = 0i;
            loop {
                let _e7647 = phi_26327_;
                let _e7649 = phi_26326_;
                local_90 = _e7647;
                if (_e7649 < i32(_e7639)) {
                    let _e7652 = (8i * (i32(_e7644) + _e7649));
                    let _e7656 = global_5.member[(_e7652 + 3i)];
                    let _e7657 = bitcast<vec4<f32>>(_e7656);
                    let _e7660 = global_5.member[_e7652];
                    let _e7661 = bitcast<vec4<f32>>(_e7660);
                    let _e7665 = global_5.member[(_e7652 + 1i)];
                    let _e7666 = bitcast<vec4<f32>>(_e7665);
                    let _e7670 = global_5.member[(_e7652 + 2i)];
                    let _e7671 = bitcast<vec4<f32>>(_e7670);
                    let _e7672 = _e7661.xyz;
                    let _e7676 = _e7666.xyz;
                    let _e7680 = _e7671.xyz;
                    let _e7684 = vec3<f32>((dot(_e7672, _e1296) + _e7661.w), (dot(_e7676, _e1296) + _e7666.w), (dot(_e7680, _e1296) + _e7671.w));
                    let _e7685 = _e7657.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7689 = (_e7685 - abs(_e7684));
                            let _e7694 = min(_e7689.x, min(_e7689.y, _e7689.z));
                            if (_e7694 <= 0f) {
                                phi_26536_ = 0f;
                                break;
                            }
                            if (_e7657.w <= 0f) {
                                phi_26536_ = 1f;
                                break;
                            }
                            let _e7698 = min((_e7694 / _e7657.w), 1f);
                            phi_26536_ = ((_e7698 * _e7698) * (3f - (2f * _e7698)));
                            break;
                        }
                    }
                    let _e7704 = phi_26536_;
                    if (_e7704 <= 0f) {
                        phi_26740_ = _e7647;
                        continue;
                    }
                    let _e7709 = global_5.member[(_e7652 + 4i)];
                    let _e7711 = bitcast<vec4<f32>>(_e7709).xyz;
                    let _e7715 = global_5.member[(_e7652 + 5i)];
                    let _e7716 = bitcast<vec4<f32>>(_e7715);
                    let _e7721 = global_5.member[(_e7652 + 6i)][0u];
                    let _e7722 = bitcast<i32>(_e7721);
                    let _e7723 = dot(_e7672, _e1288);
                    let _e7724 = dot(_e7676, _e1288);
                    let _e7725 = dot(_e7680, _e1288);
                    let _e7726 = vec3<f32>(_e7723, _e7724, _e7725);
                    let _e7732 = ((_e1296 + (_e1288 * _e7716.x)) + (_e1298 * _e7716.y));
                    let _e7747 = clamp(((((vec3<f32>((dot(_e7672, _e7732) + _e7661.w), (dot(_e7676, _e7732) + _e7666.w), (dot(_e7680, _e7732) + _e7671.w)) + _e7685) / max((_e7685 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7711) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7711 - vec3<f32>(1f, 1f, 1f)));
                    let _e7748 = vec3<i32>(_e7711);
                    let _e7752 = min(vec3<i32>(_e7747), max((_e7748 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7754 = (_e7747 - vec3<f32>(_e7752));
                    let _e7755 = (0.488603f * _e7724);
                    let _e7756 = (0.488603f * _e7725);
                    let _e7757 = (0.488603f * _e7723);
                    let _e7758 = (1.092548f * _e7723);
                    let _e7759 = (_e7758 * _e7724);
                    let _e7761 = ((1.092548f * _e7724) * _e7725);
                    let _e7765 = (0.315392f * (((3f * _e7725) * _e7725) - 1f));
                    let _e7766 = (_e7758 * _e7725);
                    let _e7770 = (0.546274f * ((_e7723 * _e7723) - (_e7724 * _e7724)));
                    let _e7771 = (_e7748 - vec3<i32>(1i, 1i, 1i));
                    let _e7772 = min(_e7752, _e7771);
                    let _e7783 = (_e7722 + ((_e7772.x + (_e7748.x * (_e7772.y + (_e7748.y * _e7772.z)))) * 4i));
                    let _e7784 = (vec3<f32>(1f, 1f, 1f) - _e7754);
                    let _e7791 = ((((((vec3<f32>(_e7772) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7711) * _e7685) * 2f) - _e7685) - _e7684);
                    let _e7797 = (dot((_e7791 * inverseSqrt(max(dot(_e7791, _e7791), 0.0000000001f))), _e7726) + 1f);
                    let _e7800 = (_e7784.x * _e7784.y);
                    let _e7807 = (_e7783 + 3i);
                    let _e7811 = global_5.member[_e7807][1u];
                    let _e7816 = (((_e7800 * _e7784.z) * ((0.25f * (_e7797 * _e7797)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7811).y > 0.5f)));
                    let _e7819 = global_5.member[_e7783];
                    let _e7823 = global_5.member[(_e7783 + 1i)];
                    let _e7827 = global_5.member[(_e7783 + 2i)];
                    let _e7830 = global_5.member[_e7807];
                    let _e7832 = unpack2x16float(_e7819.x);
                    let _e7834 = unpack2x16float(_e7819.y);
                    let _e7836 = unpack2x16float(_e7819.z);
                    let _e7838 = unpack2x16float(_e7819.w);
                    let _e7840 = unpack2x16float(_e7823.x);
                    let _e7842 = unpack2x16float(_e7823.y);
                    let _e7844 = unpack2x16float(_e7823.z);
                    let _e7846 = unpack2x16float(_e7823.w);
                    let _e7848 = unpack2x16float(_e7827.x);
                    let _e7850 = unpack2x16float(_e7827.y);
                    let _e7852 = unpack2x16float(_e7827.z);
                    let _e7854 = unpack2x16float(_e7827.w);
                    let _e7856 = unpack2x16float(_e7830.x);
                    let _e7912 = ((((((((((vec3<f32>(_e7832.x, _e7832.y, _e7834.x) * 0.282095f) + (vec3<f32>(_e7834.y, _e7836.x, _e7836.y) * _e7755)) + (vec3<f32>(_e7838.x, _e7838.y, _e7840.x) * _e7756)) + (vec3<f32>(_e7840.y, _e7842.x, _e7842.y) * _e7757)) + (vec3<f32>(_e7844.x, _e7844.y, _e7846.x) * _e7759)) + (vec3<f32>(_e7846.y, _e7848.x, _e7848.y) * _e7761)) + (vec3<f32>(_e7850.x, _e7850.y, _e7852.x) * _e7765)) + (vec3<f32>(_e7852.y, _e7854.x, _e7854.y) * _e7766)) + (vec3<f32>(_e7856.x, _e7856.y, unpack2x16float(_e7830.y).x) * _e7770)) * _e7816);
                    let _e7918 = min((_e7752 + vec3<i32>(1i, 0i, 0i)), _e7771);
                    let _e7927 = (_e7722 + ((_e7918.x + (_e7748.x * (_e7918.y + (_e7748.y * _e7918.z)))) * 4i));
                    let _e7934 = ((((((vec3<f32>(_e7918) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7711) * _e7685) * 2f) - _e7685) - _e7684);
                    let _e7940 = (dot((_e7934 * inverseSqrt(max(dot(_e7934, _e7934), 0.0000000001f))), _e7726) + 1f);
                    let _e7942 = (_e7754.x * _e7784.y);
                    let _e7948 = (_e7927 + 3i);
                    let _e7952 = global_5.member[_e7948][1u];
                    let _e7957 = (((_e7942 * _e7784.z) * ((0.25f * (_e7940 * _e7940)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7952).y > 0.5f)));
                    let _e7960 = global_5.member[_e7927];
                    let _e7964 = global_5.member[(_e7927 + 1i)];
                    let _e7968 = global_5.member[(_e7927 + 2i)];
                    let _e7971 = global_5.member[_e7948];
                    let _e7973 = unpack2x16float(_e7960.x);
                    let _e7975 = unpack2x16float(_e7960.y);
                    let _e7977 = unpack2x16float(_e7960.z);
                    let _e7979 = unpack2x16float(_e7960.w);
                    let _e7981 = unpack2x16float(_e7964.x);
                    let _e7983 = unpack2x16float(_e7964.y);
                    let _e7985 = unpack2x16float(_e7964.z);
                    let _e7987 = unpack2x16float(_e7964.w);
                    let _e7989 = unpack2x16float(_e7968.x);
                    let _e7991 = unpack2x16float(_e7968.y);
                    let _e7993 = unpack2x16float(_e7968.z);
                    let _e7995 = unpack2x16float(_e7968.w);
                    let _e7997 = unpack2x16float(_e7971.x);
                    let _e8053 = ((((((((((vec3<f32>(_e7973.x, _e7973.y, _e7975.x) * 0.282095f) + (vec3<f32>(_e7975.y, _e7977.x, _e7977.y) * _e7755)) + (vec3<f32>(_e7979.x, _e7979.y, _e7981.x) * _e7756)) + (vec3<f32>(_e7981.y, _e7983.x, _e7983.y) * _e7757)) + (vec3<f32>(_e7985.x, _e7985.y, _e7987.x) * _e7759)) + (vec3<f32>(_e7987.y, _e7989.x, _e7989.y) * _e7761)) + (vec3<f32>(_e7991.x, _e7991.y, _e7993.x) * _e7765)) + (vec3<f32>(_e7993.y, _e7995.x, _e7995.y) * _e7766)) + (vec3<f32>(_e7997.x, _e7997.y, unpack2x16float(_e7971.y).x) * _e7770)) * _e7957);
                    let _e8060 = min((_e7752 + vec3<i32>(0i, 1i, 0i)), _e7771);
                    let _e8069 = (_e7722 + ((_e8060.x + (_e7748.x * (_e8060.y + (_e7748.y * _e8060.z)))) * 4i));
                    let _e8076 = ((((((vec3<f32>(_e8060) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7711) * _e7685) * 2f) - _e7685) - _e7684);
                    let _e8082 = (dot((_e8076 * inverseSqrt(max(dot(_e8076, _e8076), 0.0000000001f))), _e7726) + 1f);
                    let _e8084 = (_e7784.x * _e7754.y);
                    let _e8090 = (_e8069 + 3i);
                    let _e8094 = global_5.member[_e8090][1u];
                    let _e8099 = (((_e8084 * _e7784.z) * ((0.25f * (_e8082 * _e8082)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8094).y > 0.5f)));
                    let _e8102 = global_5.member[_e8069];
                    let _e8106 = global_5.member[(_e8069 + 1i)];
                    let _e8110 = global_5.member[(_e8069 + 2i)];
                    let _e8113 = global_5.member[_e8090];
                    let _e8115 = unpack2x16float(_e8102.x);
                    let _e8117 = unpack2x16float(_e8102.y);
                    let _e8119 = unpack2x16float(_e8102.z);
                    let _e8121 = unpack2x16float(_e8102.w);
                    let _e8123 = unpack2x16float(_e8106.x);
                    let _e8125 = unpack2x16float(_e8106.y);
                    let _e8127 = unpack2x16float(_e8106.z);
                    let _e8129 = unpack2x16float(_e8106.w);
                    let _e8131 = unpack2x16float(_e8110.x);
                    let _e8133 = unpack2x16float(_e8110.y);
                    let _e8135 = unpack2x16float(_e8110.z);
                    let _e8137 = unpack2x16float(_e8110.w);
                    let _e8139 = unpack2x16float(_e8113.x);
                    let _e8195 = ((((((((((vec3<f32>(_e8115.x, _e8115.y, _e8117.x) * 0.282095f) + (vec3<f32>(_e8117.y, _e8119.x, _e8119.y) * _e7755)) + (vec3<f32>(_e8121.x, _e8121.y, _e8123.x) * _e7756)) + (vec3<f32>(_e8123.y, _e8125.x, _e8125.y) * _e7757)) + (vec3<f32>(_e8127.x, _e8127.y, _e8129.x) * _e7759)) + (vec3<f32>(_e8129.y, _e8131.x, _e8131.y) * _e7761)) + (vec3<f32>(_e8133.x, _e8133.y, _e8135.x) * _e7765)) + (vec3<f32>(_e8135.y, _e8137.x, _e8137.y) * _e7766)) + (vec3<f32>(_e8139.x, _e8139.y, unpack2x16float(_e8113.y).x) * _e7770)) * _e8099);
                    let _e8202 = min((_e7752 + vec3<i32>(1i, 1i, 0i)), _e7771);
                    let _e8211 = (_e7722 + ((_e8202.x + (_e7748.x * (_e8202.y + (_e7748.y * _e8202.z)))) * 4i));
                    let _e8218 = ((((((vec3<f32>(_e8202) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7711) * _e7685) * 2f) - _e7685) - _e7684);
                    let _e8224 = (dot((_e8218 * inverseSqrt(max(dot(_e8218, _e8218), 0.0000000001f))), _e7726) + 1f);
                    let _e8225 = (_e7754.x * _e7754.y);
                    let _e8231 = (_e8211 + 3i);
                    let _e8235 = global_5.member[_e8231][1u];
                    let _e8240 = (((_e8225 * _e7784.z) * ((0.25f * (_e8224 * _e8224)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8235).y > 0.5f)));
                    let _e8243 = global_5.member[_e8211];
                    let _e8247 = global_5.member[(_e8211 + 1i)];
                    let _e8251 = global_5.member[(_e8211 + 2i)];
                    let _e8254 = global_5.member[_e8231];
                    let _e8256 = unpack2x16float(_e8243.x);
                    let _e8258 = unpack2x16float(_e8243.y);
                    let _e8260 = unpack2x16float(_e8243.z);
                    let _e8262 = unpack2x16float(_e8243.w);
                    let _e8264 = unpack2x16float(_e8247.x);
                    let _e8266 = unpack2x16float(_e8247.y);
                    let _e8268 = unpack2x16float(_e8247.z);
                    let _e8270 = unpack2x16float(_e8247.w);
                    let _e8272 = unpack2x16float(_e8251.x);
                    let _e8274 = unpack2x16float(_e8251.y);
                    let _e8276 = unpack2x16float(_e8251.z);
                    let _e8278 = unpack2x16float(_e8251.w);
                    let _e8280 = unpack2x16float(_e8254.x);
                    let _e8336 = ((((((((((vec3<f32>(_e8256.x, _e8256.y, _e8258.x) * 0.282095f) + (vec3<f32>(_e8258.y, _e8260.x, _e8260.y) * _e7755)) + (vec3<f32>(_e8262.x, _e8262.y, _e8264.x) * _e7756)) + (vec3<f32>(_e8264.y, _e8266.x, _e8266.y) * _e7757)) + (vec3<f32>(_e8268.x, _e8268.y, _e8270.x) * _e7759)) + (vec3<f32>(_e8270.y, _e8272.x, _e8272.y) * _e7761)) + (vec3<f32>(_e8274.x, _e8274.y, _e8276.x) * _e7765)) + (vec3<f32>(_e8276.y, _e8278.x, _e8278.y) * _e7766)) + (vec3<f32>(_e8280.x, _e8280.y, unpack2x16float(_e8254.y).x) * _e7770)) * _e8240);
                    let _e8343 = min((_e7752 + vec3<i32>(0i, 0i, 1i)), _e7771);
                    let _e8352 = (_e7722 + ((_e8343.x + (_e7748.x * (_e8343.y + (_e7748.y * _e8343.z)))) * 4i));
                    let _e8359 = ((((((vec3<f32>(_e8343) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7711) * _e7685) * 2f) - _e7685) - _e7684);
                    let _e8365 = (dot((_e8359 * inverseSqrt(max(dot(_e8359, _e8359), 0.0000000001f))), _e7726) + 1f);
                    let _e8372 = (_e8352 + 3i);
                    let _e8376 = global_5.member[_e8372][1u];
                    let _e8381 = (((_e7800 * _e7754.z) * ((0.25f * (_e8365 * _e8365)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8376).y > 0.5f)));
                    let _e8384 = global_5.member[_e8352];
                    let _e8388 = global_5.member[(_e8352 + 1i)];
                    let _e8392 = global_5.member[(_e8352 + 2i)];
                    let _e8395 = global_5.member[_e8372];
                    let _e8397 = unpack2x16float(_e8384.x);
                    let _e8399 = unpack2x16float(_e8384.y);
                    let _e8401 = unpack2x16float(_e8384.z);
                    let _e8403 = unpack2x16float(_e8384.w);
                    let _e8405 = unpack2x16float(_e8388.x);
                    let _e8407 = unpack2x16float(_e8388.y);
                    let _e8409 = unpack2x16float(_e8388.z);
                    let _e8411 = unpack2x16float(_e8388.w);
                    let _e8413 = unpack2x16float(_e8392.x);
                    let _e8415 = unpack2x16float(_e8392.y);
                    let _e8417 = unpack2x16float(_e8392.z);
                    let _e8419 = unpack2x16float(_e8392.w);
                    let _e8421 = unpack2x16float(_e8395.x);
                    let _e8477 = ((((((((((vec3<f32>(_e8397.x, _e8397.y, _e8399.x) * 0.282095f) + (vec3<f32>(_e8399.y, _e8401.x, _e8401.y) * _e7755)) + (vec3<f32>(_e8403.x, _e8403.y, _e8405.x) * _e7756)) + (vec3<f32>(_e8405.y, _e8407.x, _e8407.y) * _e7757)) + (vec3<f32>(_e8409.x, _e8409.y, _e8411.x) * _e7759)) + (vec3<f32>(_e8411.y, _e8413.x, _e8413.y) * _e7761)) + (vec3<f32>(_e8415.x, _e8415.y, _e8417.x) * _e7765)) + (vec3<f32>(_e8417.y, _e8419.x, _e8419.y) * _e7766)) + (vec3<f32>(_e8421.x, _e8421.y, unpack2x16float(_e8395.y).x) * _e7770)) * _e8381);
                    let _e8484 = min((_e7752 + vec3<i32>(1i, 0i, 1i)), _e7771);
                    let _e8493 = (_e7722 + ((_e8484.x + (_e7748.x * (_e8484.y + (_e7748.y * _e8484.z)))) * 4i));
                    let _e8500 = ((((((vec3<f32>(_e8484) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7711) * _e7685) * 2f) - _e7685) - _e7684);
                    let _e8506 = (dot((_e8500 * inverseSqrt(max(dot(_e8500, _e8500), 0.0000000001f))), _e7726) + 1f);
                    let _e8512 = (_e8493 + 3i);
                    let _e8516 = global_5.member[_e8512][1u];
                    let _e8521 = (((_e7942 * _e7754.z) * ((0.25f * (_e8506 * _e8506)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8516).y > 0.5f)));
                    let _e8524 = global_5.member[_e8493];
                    let _e8528 = global_5.member[(_e8493 + 1i)];
                    let _e8532 = global_5.member[(_e8493 + 2i)];
                    let _e8535 = global_5.member[_e8512];
                    let _e8537 = unpack2x16float(_e8524.x);
                    let _e8539 = unpack2x16float(_e8524.y);
                    let _e8541 = unpack2x16float(_e8524.z);
                    let _e8543 = unpack2x16float(_e8524.w);
                    let _e8545 = unpack2x16float(_e8528.x);
                    let _e8547 = unpack2x16float(_e8528.y);
                    let _e8549 = unpack2x16float(_e8528.z);
                    let _e8551 = unpack2x16float(_e8528.w);
                    let _e8553 = unpack2x16float(_e8532.x);
                    let _e8555 = unpack2x16float(_e8532.y);
                    let _e8557 = unpack2x16float(_e8532.z);
                    let _e8559 = unpack2x16float(_e8532.w);
                    let _e8561 = unpack2x16float(_e8535.x);
                    let _e8617 = ((((((((((vec3<f32>(_e8537.x, _e8537.y, _e8539.x) * 0.282095f) + (vec3<f32>(_e8539.y, _e8541.x, _e8541.y) * _e7755)) + (vec3<f32>(_e8543.x, _e8543.y, _e8545.x) * _e7756)) + (vec3<f32>(_e8545.y, _e8547.x, _e8547.y) * _e7757)) + (vec3<f32>(_e8549.x, _e8549.y, _e8551.x) * _e7759)) + (vec3<f32>(_e8551.y, _e8553.x, _e8553.y) * _e7761)) + (vec3<f32>(_e8555.x, _e8555.y, _e8557.x) * _e7765)) + (vec3<f32>(_e8557.y, _e8559.x, _e8559.y) * _e7766)) + (vec3<f32>(_e8561.x, _e8561.y, unpack2x16float(_e8535.y).x) * _e7770)) * _e8521);
                    let _e8624 = min((_e7752 + vec3<i32>(0i, 1i, 1i)), _e7771);
                    let _e8633 = (_e7722 + ((_e8624.x + (_e7748.x * (_e8624.y + (_e7748.y * _e8624.z)))) * 4i));
                    let _e8640 = ((((((vec3<f32>(_e8624) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7711) * _e7685) * 2f) - _e7685) - _e7684);
                    let _e8646 = (dot((_e8640 * inverseSqrt(max(dot(_e8640, _e8640), 0.0000000001f))), _e7726) + 1f);
                    let _e8652 = (_e8633 + 3i);
                    let _e8656 = global_5.member[_e8652][1u];
                    let _e8661 = (((_e8084 * _e7754.z) * ((0.25f * (_e8646 * _e8646)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8656).y > 0.5f)));
                    let _e8664 = global_5.member[_e8633];
                    let _e8668 = global_5.member[(_e8633 + 1i)];
                    let _e8672 = global_5.member[(_e8633 + 2i)];
                    let _e8675 = global_5.member[_e8652];
                    let _e8677 = unpack2x16float(_e8664.x);
                    let _e8679 = unpack2x16float(_e8664.y);
                    let _e8681 = unpack2x16float(_e8664.z);
                    let _e8683 = unpack2x16float(_e8664.w);
                    let _e8685 = unpack2x16float(_e8668.x);
                    let _e8687 = unpack2x16float(_e8668.y);
                    let _e8689 = unpack2x16float(_e8668.z);
                    let _e8691 = unpack2x16float(_e8668.w);
                    let _e8693 = unpack2x16float(_e8672.x);
                    let _e8695 = unpack2x16float(_e8672.y);
                    let _e8697 = unpack2x16float(_e8672.z);
                    let _e8699 = unpack2x16float(_e8672.w);
                    let _e8701 = unpack2x16float(_e8675.x);
                    let _e8757 = ((((((((((vec3<f32>(_e8677.x, _e8677.y, _e8679.x) * 0.282095f) + (vec3<f32>(_e8679.y, _e8681.x, _e8681.y) * _e7755)) + (vec3<f32>(_e8683.x, _e8683.y, _e8685.x) * _e7756)) + (vec3<f32>(_e8685.y, _e8687.x, _e8687.y) * _e7757)) + (vec3<f32>(_e8689.x, _e8689.y, _e8691.x) * _e7759)) + (vec3<f32>(_e8691.y, _e8693.x, _e8693.y) * _e7761)) + (vec3<f32>(_e8695.x, _e8695.y, _e8697.x) * _e7765)) + (vec3<f32>(_e8697.y, _e8699.x, _e8699.y) * _e7766)) + (vec3<f32>(_e8701.x, _e8701.y, unpack2x16float(_e8675.y).x) * _e7770)) * _e8661);
                    let _e8764 = min((_e7752 + vec3<i32>(1i, 1i, 1i)), _e7771);
                    let _e8773 = (_e7722 + ((_e8764.x + (_e7748.x * (_e8764.y + (_e7748.y * _e8764.z)))) * 4i));
                    let _e8780 = ((((((vec3<f32>(_e8764) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7711) * _e7685) * 2f) - _e7685) - _e7684);
                    let _e8786 = (dot((_e8780 * inverseSqrt(max(dot(_e8780, _e8780), 0.0000000001f))), _e7726) + 1f);
                    let _e8792 = (_e8773 + 3i);
                    let _e8796 = global_5.member[_e8792][1u];
                    let _e8801 = (((_e8225 * _e7754.z) * ((0.25f * (_e8786 * _e8786)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8796).y > 0.5f)));
                    let _e8804 = global_5.member[_e8773];
                    let _e8808 = global_5.member[(_e8773 + 1i)];
                    let _e8812 = global_5.member[(_e8773 + 2i)];
                    let _e8815 = global_5.member[_e8792];
                    let _e8817 = unpack2x16float(_e8804.x);
                    let _e8819 = unpack2x16float(_e8804.y);
                    let _e8821 = unpack2x16float(_e8804.z);
                    let _e8823 = unpack2x16float(_e8804.w);
                    let _e8825 = unpack2x16float(_e8808.x);
                    let _e8827 = unpack2x16float(_e8808.y);
                    let _e8829 = unpack2x16float(_e8808.z);
                    let _e8831 = unpack2x16float(_e8808.w);
                    let _e8833 = unpack2x16float(_e8812.x);
                    let _e8835 = unpack2x16float(_e8812.y);
                    let _e8837 = unpack2x16float(_e8812.z);
                    let _e8839 = unpack2x16float(_e8812.w);
                    let _e8841 = unpack2x16float(_e8815.x);
                    let _e8897 = ((((((((((vec3<f32>(_e8817.x, _e8817.y, _e8819.x) * 0.282095f) + (vec3<f32>(_e8819.y, _e8821.x, _e8821.y) * _e7755)) + (vec3<f32>(_e8823.x, _e8823.y, _e8825.x) * _e7756)) + (vec3<f32>(_e8825.y, _e8827.x, _e8827.y) * _e7757)) + (vec3<f32>(_e8829.x, _e8829.y, _e8831.x) * _e7759)) + (vec3<f32>(_e8831.y, _e8833.x, _e8833.y) * _e7761)) + (vec3<f32>(_e8835.x, _e8835.y, _e8837.x) * _e7765)) + (vec3<f32>(_e8837.y, _e8839.x, _e8839.y) * _e7766)) + (vec3<f32>(_e8841.x, _e8841.y, unpack2x16float(_e8815.y).x) * _e7770)) * _e8801);
                    let _e8902 = (((((((vec4<f32>(_e7912.x, _e7912.y, _e7912.z, _e7816) + vec4<f32>(_e8053.x, _e8053.y, _e8053.z, _e7957)) + vec4<f32>(_e8195.x, _e8195.y, _e8195.z, _e8099)) + vec4<f32>(_e8336.x, _e8336.y, _e8336.z, _e8240)) + vec4<f32>(_e8477.x, _e8477.y, _e8477.z, _e8381)) + vec4<f32>(_e8617.x, _e8617.y, _e8617.z, _e8521)) + vec4<f32>(_e8757.x, _e8757.y, _e8757.z, _e8661)) + vec4<f32>(_e8897.x, _e8897.y, _e8897.z, _e8801));
                    phi_26741_ = _e7647;
                    if (_e8902.w > 0.00001f) {
                        phi_26741_ = mix(_e7647, ((max(_e8902.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8902.w)) * _e7716.z), vec3(_e7704));
                    }
                    let _e8914 = phi_26741_;
                    phi_26740_ = _e8914;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8916 = phi_26740_;
                    phi_26327_ = _e8916;
                    phi_26326_ = (_e7649 + 1i);
                }
            }
            let _e9295 = local_90;
            phi_26328_ = _e9295;
        }
        let _e8919 = phi_26328_;
        phi_26363_ = (_e8919 * _e2153);
    }
    let _e8922 = phi_26363_;
    let _e8925 = global.member_33[3u];
    phi_26364_ = _e8922;
    if (_e8925 > 0.5f) {
        phi_26364_ = (_e8922 / (vec3<f32>(1f, 1f, 1f) + _e8922));
    }
    let _e8930 = phi_26364_;
    global_34 = vec4<f32>(_e8930.x, _e8930.y, _e8930.z, (_e487 * _e492));
    let _e8935 = global_36;
    let _e8936 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8936.w <= 0f) {
                phi_26535_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_26535_ = (((_e8936.xy / vec2(_e8936.w)) - (_e8935.xy / vec2(_e8935.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8950 = phi_26535_;
    global_35 = _e8950;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @location(9) param_10: vec4<f32>, @builtin(front_facing) param_11: bool, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_11 = param_1;
    global_12 = param_2;
    global_13 = param_3;
    global_14 = param_4;
    global_15 = param_5;
    global_16 = param_6;
    global_19 = param_7;
    global_25 = param_8;
    global_27 = param_9;
    global_28 = param_10;
    global_29 = param_11;
    global_30 = param_12;
    global_32 = param_13;
    global_36 = param_14;
    global_37 = param_15;
    function_();
    let _e34 = global_34;
    let _e35 = global_35;
    return FragmentOutput(_e34, _e35);
}

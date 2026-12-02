// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: d0c727bc4f18b233
// glsl-fnv1a64: cb0126831d9ecb2b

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
var<private> global_28: bool;
var<private> global_29: vec4<f32>;
@group(2) @binding(10) 
var global_30: texture_2d<f32>;
@group(2) @binding(13) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
var<private> global_33: vec2<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec4<f32>;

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
    var phi_24353_: vec2<f32>;
    var phi_24354_: vec2<f32>;
    var phi_24355_: vec2<f32>;
    var phi_24356_: vec2<f32>;
    var phi_24357_: vec2<f32>;
    var phi_24358_: vec2<f32>;
    var phi_24359_: vec2<f32>;
    var phi_24360_: vec2<f32>;
    var phi_24361_: vec2<f32>;
    var phi_24362_: vec4<f32>;
    var phi_24363_: vec4<f32>;
    var phi_24364_: vec4<f32>;
    var phi_24535_: vec4<f32>;
    var phi_24513_: vec2<f32>;
    var phi_24486_: vec4<f32>;
    var phi_24466_: vec2<f32>;
    var phi_24441_: vec4<f32>;
    var phi_24422_: vec2<f32>;
    var phi_24403_: vec3<f32>;
    var phi_24383_: vec3<f32>;
    var phi_24365_: vec4<f32>;
    var phi_24368_: vec3<f32>;
    var phi_24366_: f32;
    var local_28: vec3<f32>;
    var phi_25357_: vec2<f32>;
    var phi_25284_: f32;
    var phi_24704_: vec3<f32>;
    var phi_24371_: vec3<f32>;
    var phi_24398_: vec3<f32>;
    var phi_25168_: vec4<f32>;
    var phi_24380_: vec3<f32>;
    var phi_24372_: vec3<f32>;
    var phi_24453_: vec2<f32>;
    var phi_24454_: vec3<f32>;
    var phi_24504_: vec3<f32>;
    var phi_24497_: vec2<f32>;
    var phi_24498_: vec3<f32>;
    var phi_24553_: vec3<f32>;
    var phi_24546_: vec2<f32>;
    var phi_24547_: vec3<f32>;
    var phi_24554_: vec3<f32>;
    var phi_24374_: vec2<f32>;
    var phi_24375_: vec3<f32>;
    var phi_24560_: vec3<f32>;
    var phi_24559_: vec3<f32>;
    var phi_24558_: vec3<f32>;
    var phi_24555_: f32;
    var phi_4747_: bool;
    var phi_25442_: vec3<f32>;
    var phi_24561_: i32;
    var phi_7420_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24563_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7610_: bool;
    var phi_7617_: bool;
    var phi_7624_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24580_: vec2<f32>;
    var phi_24578_: f32;
    var phi_24577_: f32;
    var phi_24576_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24568_: f32;
    var phi_24565_: i32;
    var phi_24574_: f32;
    var phi_24571_: i32;
    var local_39: f32;
    var phi_24575_: f32;
    var phi_24579_: f32;
    var phi_24581_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24592_: f32;
    var phi_8096_: bool;
    var phi_8103_: bool;
    var phi_8110_: bool;
    var local_44: f32;
    var phi_24610_: vec2<f32>;
    var phi_24608_: f32;
    var phi_24607_: f32;
    var phi_24606_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24598_: f32;
    var phi_24595_: i32;
    var phi_24604_: f32;
    var phi_24601_: i32;
    var local_47: f32;
    var phi_24605_: f32;
    var phi_24609_: f32;
    var phi_24611_: f32;
    var phi_24637_: f32;
    var phi_24634_: vec3<f32>;
    var phi_24636_: f32;
    var phi_24633_: vec3<f32>;
    var phi_24639_: vec3<f32>;
    var phi_24638_: f32;
    var local_48: f32;
    var phi_24669_: f32;
    var phi_24668_: f32;
    var phi_24667_: i32;
    var phi_24679_: f32;
    var phi_24675_: f32;
    var phi_24670_: i32;
    var phi_8593_: bool;
    var phi_8601_: bool;
    var local_49: f32;
    var phi_8638_: bool;
    var phi_26492_: f32;
    var phi_26491_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var phi_24684_: f32;
    var phi_25504_: f32;
    var phi_25503_: f32;
    var phi_25423_: vec3<f32>;
    var phi_25010_: vec4<f32>;
    var phi_25112_: vec4<f32>;
    var phi_25113_: vec4<f32>;
    var phi_25114_: vec4<f32>;
    var phi_25115_: f32;
    var phi_25140_: vec4<f32>;
    var phi_25152_: vec4<f32>;
    var phi_25153_: vec4<f32>;
    var phi_25154_: vec4<f32>;
    var phi_25221_: f32;
    var phi_25606_: f32;
    var phi_26163_: vec3<f32>;
    var phi_26162_: i32;
    var local_53: vec3<f32>;
    var phi_26164_: vec3<f32>;
    var phi_26174_: vec3<f32>;
    var phi_26173_: i32;
    var local_54: vec3<f32>;
    var phi_26175_: vec3<f32>;
    var phi_26181_: vec3<f32>;
    var phi_26180_: i32;
    var phi_26480_: f32;
    var phi_26524_: vec3<f32>;
    var phi_26523_: vec3<f32>;
    var local_55: vec3<f32>;
    var phi_26191_: vec3<f32>;
    var phi_26192_: vec3<f32>;
    var phi_26188_: u32;
    var phi_12104_: bool;
    var phi_12111_: bool;
    var phi_12118_: bool;
    var phi_12125_: bool;
    var phi_26373_: vec2<f32>;
    var phi_26371_: f32;
    var phi_26370_: f32;
    var phi_26369_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_26361_: f32;
    var phi_26358_: i32;
    var phi_26367_: f32;
    var phi_26364_: i32;
    var local_58: f32;
    var phi_26368_: f32;
    var phi_26372_: f32;
    var phi_12197_: bool;
    var phi_26341_: i32;
    var phi_26340_: i32;
    var phi_26338_: f32;
    var phi_26357_: vec2<f32>;
    var phi_26355_: f32;
    var phi_26354_: f32;
    var phi_26353_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_26345_: f32;
    var phi_26342_: i32;
    var phi_26351_: f32;
    var phi_26348_: i32;
    var local_61: f32;
    var phi_26352_: f32;
    var phi_26356_: f32;
    var phi_26374_: f32;
    var phi_26437_: vec3<f32>;
    var phi_26190_: vec3<f32>;
    var phi_25251_: vec4<f32>;
    var phi_25265_: vec4<f32>;
    var phi_25266_: vec4<f32>;
    var phi_25267_: vec4<f32>;
    var phi_25432_: f32;
    var phi_25414_: f32;
    var phi_25488_: vec3<f32>;
    var phi_25487_: vec3<f32>;
    var phi_25492_: f32;
    var phi_25491_: f32;
    var phi_25620_: vec3<f32>;
    var phi_25524_: vec3<f32>;
    var phi_25523_: i32;
    var local_62: vec3<f32>;
    var phi_25527_: i32;
    var phi_25528_: i32;
    var phi_25534_: i32;
    var phi_25535_: i32;
    var phi_25578_: vec3<f32>;
    var phi_25566_: vec2<f32>;
    var phi_25542_: vec3<f32>;
    var phi_5309_: bool;
    var phi_25562_: f32;
    var phi_25561_: vec3<f32>;
    var phi_25560_: i32;
    var local_63: vec3<f32>;
    var local_64: f32;
    var phi_25563_: vec3<f32>;
    var phi_25587_: vec3<f32>;
    var phi_25627_: vec3<f32>;
    var phi_25626_: i32;
    var phi_26157_: f32;
    var phi_26494_: vec3<f32>;
    var phi_26493_: vec3<f32>;
    var phi_25628_: vec3<f32>;
    var phi_25651_: i32;
    var phi_25652_: i32;
    var phi_25658_: i32;
    var phi_25659_: i32;
    var phi_25665_: vec3<f32>;
    var phi_25747_: vec3<f32>;
    var phi_25681_: f32;
    var phi_25680_: i32;
    var phi_25682_: f32;
    var phi_25683_: vec3<f32>;
    var phi_25684_: vec3<f32>;
    var phi_25685_: i32;
    var phi_25686_: i32;
    var phi_25692_: vec2<u32>;
    var phi_25694_: vec2<u32>;
    var phi_25697_: vec2<u32>;
    var phi_25698_: vec2<u32>;
    var phi_25699_: i32;
    var phi_25700_: i32;
    var phi_25706_: vec2<u32>;
    var phi_25708_: vec2<u32>;
    var phi_25711_: vec2<u32>;
    var phi_25712_: vec2<u32>;
    var phi_26508_: vec3<f32>;
    var phi_26507_: f32;
    var local_65: f32;
    var local_66: vec3<f32>;
    var phi_5427_: bool;
    var phi_25822_: f32;
    var phi_25821_: vec3<f32>;
    var phi_25820_: i32;
    var local_67: vec3<f32>;
    var local_68: f32;
    var phi_25823_: vec3<f32>;
    var phi_25857_: vec3<f32>;
    var phi_25856_: vec3<f32>;
    var phi_26115_: vec3<f32>;
    var phi_26114_: vec3<f32>;
    var phi_25958_: u32;
    var phi_18448_: bool;
    var phi_18455_: bool;
    var phi_18462_: bool;
    var phi_18469_: bool;
    var phi_25994_: vec2<f32>;
    var phi_25992_: f32;
    var phi_25991_: f32;
    var phi_25990_: i32;
    var local_69: f32;
    var local_70: f32;
    var phi_25982_: f32;
    var phi_25979_: i32;
    var phi_25988_: f32;
    var phi_25985_: i32;
    var local_71: f32;
    var phi_25989_: f32;
    var phi_25993_: f32;
    var phi_18541_: bool;
    var phi_25962_: i32;
    var phi_25961_: i32;
    var phi_25959_: f32;
    var phi_25978_: vec2<f32>;
    var phi_25976_: f32;
    var phi_25975_: f32;
    var phi_25974_: i32;
    var local_72: f32;
    var local_73: f32;
    var phi_25966_: f32;
    var phi_25963_: i32;
    var phi_25972_: f32;
    var phi_25969_: i32;
    var local_74: f32;
    var phi_25973_: f32;
    var phi_25977_: f32;
    var phi_25995_: f32;
    var phi_26112_: vec3<f32>;
    var phi_26193_: vec3<f32>;
    var phi_26189_: vec3<f32>;
    var phi_26276_: f32;
    var phi_26279_: f32;
    var phi_26289_: vec3<f32>;
    var phi_26288_: i32;
    var local_75: vec3<f32>;
    var phi_26290_: vec3<f32>;
    var phi_26294_: vec3<f32>;
    var phi_26293_: i32;
    var phi_26333_: f32;
    var phi_26538_: vec3<f32>;
    var phi_26537_: vec3<f32>;
    var phi_26295_: vec3<f32>;
    var phi_26330_: vec3<f32>;
    var phi_26331_: vec3<f32>;
    var phi_26332_: vec2<f32>;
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

    let _e292 = global_10.member_2;
    let _e294 = global_25;
    let _e298 = global_10.member_2[2u];
    let _e301 = global_10.member_3;
    let _e306 = global_10.member_3[2u];
    let _e308 = vec2<f32>((dot(_e292.xy, _e294) + _e298), (dot(_e301.xy, _e294) + _e306));
    let _e311 = global_10.member_7[0u];
    let _e312 = (_e311 > 0f);
    if _e312 {
        let _e315 = global_10.member_7[1u];
        let _e316 = global_14;
        let _e317 = global_15;
        let _e318 = global_16;
        let _e321 = global_11;
        let _e324 = normalize((transpose(mat3x3<f32>(_e316, _e317, _e318)) * normalize(_e321)));
        let _e327 = max((abs(_e324) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e328 = (_e327 * _e327);
        let _e336 = (_e328 / vec3(max(((_e328.x + _e328.y) + _e328.z), 0.00000001f)));
        let _e337 = global_13;
        let _e338 = (_e337 * _e311);
        let _e339 = dpdx(_e337);
        let _e340 = (_e339 * _e311);
        let _e341 = dpdy(_e337);
        let _e342 = (_e341 * _e311);
        let _e344 = global_10.member_7;
        let _e345 = _e344.zw;
        let _e348 = ((_e315 > 0.5f) && (_e315 < 1.5f));
        if _e348 {
            phi_24353_ = _e338.yz;
        } else {
            phi_24353_ = vec2<f32>(_e338.z, -(_e338.y));
        }
        let _e355 = phi_24353_;
        let _e356 = (_e355 + _e345);
        let _e357 = (_e315 > 1.5f);
        if _e357 {
            phi_24354_ = _e338.zx;
        } else {
            phi_24354_ = _e338.xz;
        }
        let _e361 = phi_24354_;
        let _e362 = (_e361 + _e345);
        if _e348 {
            phi_24355_ = _e338.yx;
        } else {
            phi_24355_ = vec2<f32>(_e338.x, -(_e338.y));
        }
        let _e369 = phi_24355_;
        let _e370 = (_e369 + _e345);
        if _e348 {
            phi_24356_ = _e340.yz;
        } else {
            phi_24356_ = vec2<f32>(_e340.z, -(_e340.y));
        }
        let _e377 = phi_24356_;
        if _e348 {
            phi_24357_ = _e342.yz;
        } else {
            phi_24357_ = vec2<f32>(_e342.z, -(_e342.y));
        }
        let _e384 = phi_24357_;
        let _e389 = vec4<f32>(_e377.x, _e377.y, _e384.x, _e384.y);
        if _e357 {
            phi_24358_ = _e340.zx;
        } else {
            phi_24358_ = _e340.xz;
        }
        let _e393 = phi_24358_;
        if _e357 {
            phi_24359_ = _e342.zx;
        } else {
            phi_24359_ = _e342.xz;
        }
        let _e397 = phi_24359_;
        let _e402 = vec4<f32>(_e393.x, _e393.y, _e397.x, _e397.y);
        if _e348 {
            phi_24360_ = _e340.yx;
        } else {
            phi_24360_ = vec2<f32>(_e340.x, -(_e340.y));
        }
        let _e409 = phi_24360_;
        if _e348 {
            phi_24361_ = _e342.yx;
        } else {
            phi_24361_ = vec2<f32>(_e342.x, -(_e342.y));
        }
        let _e416 = phi_24361_;
        let _e421 = vec4<f32>(_e409.x, _e409.y, _e416.x, _e416.y);
        phi_24362_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e336.x > 0f) {
            let _e426 = textureSampleGrad(global_26, global_7, _e356, _e389.xy, _e389.zw);
            phi_24362_ = (_e426 * _e336.x);
        }
        let _e429 = phi_24362_;
        phi_24363_ = _e429;
        if (_e336.y > 0f) {
            let _e434 = textureSampleGrad(global_26, global_7, _e362, _e402.xy, _e402.zw);
            phi_24363_ = (_e429 + (_e434 * _e336.y));
        }
        let _e438 = phi_24363_;
        phi_24364_ = _e438;
        if (_e336.z > 0f) {
            let _e443 = textureSampleGrad(global_26, global_7, _e370, _e421.xy, _e421.zw);
            phi_24364_ = (_e438 + (_e443 * _e336.z));
        }
        let _e447 = phi_24364_;
        phi_24535_ = _e421;
        phi_24513_ = _e370;
        phi_24486_ = _e402;
        phi_24466_ = _e362;
        phi_24441_ = _e389;
        phi_24422_ = _e356;
        phi_24403_ = _e336;
        phi_24383_ = _e324;
        phi_24365_ = _e447;
    } else {
        let _e448 = textureSample(global_26, global_7, _e308);
        phi_24535_ = vec4<f32>();
        phi_24513_ = vec2<f32>();
        phi_24486_ = vec4<f32>();
        phi_24466_ = vec2<f32>();
        phi_24441_ = vec4<f32>();
        phi_24422_ = vec2<f32>();
        phi_24403_ = vec3<f32>();
        phi_24383_ = vec3<f32>();
        phi_24365_ = _e448;
    }
    let _e450 = phi_24535_;
    let _e452 = phi_24513_;
    let _e454 = phi_24486_;
    let _e456 = phi_24466_;
    let _e458 = phi_24441_;
    let _e460 = phi_24422_;
    let _e462 = phi_24403_;
    let _e464 = phi_24383_;
    let _e466 = phi_24365_;
    let _e467 = global_27;
    let _e468 = _e467.xyz;
    let _e470 = global_10.member;
    let _e473 = _e466.xyz;
    let _e474 = ((_e468 * _e470.xyz) * _e473);
    let _e476 = global_27[3u];
    let _e479 = global_10.member[3u];
    let _e485 = global_10.member_1[0u];
    phi_24368_ = _e474;
    if (_e485 > 0.5f) {
        let _e487 = global_19;
        let _e490 = floor((_e487.xz * vec2<f32>(0.5f, 0.5f)));
        let _e494 = abs((_e490.x + _e490.y));
        phi_24368_ = (_e474 * select(0.75f, 1f, ((_e494 - (floor((_e494 / 2f)) * 2f)) < 0.5f)));
    }
    let _e503 = phi_24368_;
    let _e506 = global_10.member_3[3u];
    phi_25357_ = vec2<f32>(0f, 0f);
    phi_25284_ = 0f;
    phi_24704_ = _e503;
    if (_e506 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e511 = global_10.member_2[3u];
                let _e513 = vec4<f32>(_e511, _e506, 0f, 0f).xyy;
                let _e515 = floor((_e513 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e517 = (_e513 - (_e515 * 65536f));
                let _e519 = floor((_e517 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e521 = (_e517 - (_e519 * 256f));
                let _e533 = (_e515.y - 128f);
                let _e540 = (floor((_e533 * 0.03125f)) * 0.33333334f);
                let _e544 = global_11;
                let _e545 = normalize(_e544);
                let _e546 = global_12;
                let _e547 = _e546.xyz;
                let _e548 = dot(_e545, _e547);
                let _e554 = ((_e548 / max(length((_e547 - (_e545 * _e548))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e521.x, _e519.x, _e515.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_76 = (vec2<f32>(_e521.y, _e519.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e554) < -2f) {
                    phi_24366_ = 0f;
                    break;
                }
                let _e557 = global_13;
                let _e558 = (_e557 * (4f * exp2(((_e533 - (floor((_e533 / 32f)) * 32f)) * 0.33333334f))));
                let _e559 = floor(_e558);
                let _e560 = (_e558 - _e559);
                let _e564 = ((_e560 * _e560) * (vec3<f32>(3f, 3f, 3f) - (_e560 * 2f)));
                let _e566 = bitcast<vec3<u32>>(vec3<i32>(_e559));
                let _e575 = ((((_e566.x * 1597334677u) ^ (_e566.y * 3812015801u)) ^ (_e566.z * 2798796415u)) * 1597334677u);
                let _e584 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 0f, 0f))));
                let _e593 = ((((_e584.x * 1597334677u) ^ (_e584.y * 3812015801u)) ^ (_e584.z * 2798796415u)) * 1597334677u);
                let _e604 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(0f, 1f, 0f))));
                let _e613 = ((((_e604.x * 1597334677u) ^ (_e604.y * 3812015801u)) ^ (_e604.z * 2798796415u)) * 1597334677u);
                let _e622 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 1f, 0f))));
                let _e631 = ((((_e622.x * 1597334677u) ^ (_e622.y * 3812015801u)) ^ (_e622.z * 2798796415u)) * 1597334677u);
                let _e643 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(0f, 0f, 1f))));
                let _e652 = ((((_e643.x * 1597334677u) ^ (_e643.y * 3812015801u)) ^ (_e643.z * 2798796415u)) * 1597334677u);
                let _e661 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 0f, 1f))));
                let _e670 = ((((_e661.x * 1597334677u) ^ (_e661.y * 3812015801u)) ^ (_e661.z * 2798796415u)) * 1597334677u);
                let _e680 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(0f, 1f, 1f))));
                let _e689 = ((((_e680.x * 1597334677u) ^ (_e680.y * 3812015801u)) ^ (_e680.z * 2798796415u)) * 1597334677u);
                let _e698 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 1f, 1f))));
                let _e707 = ((((_e698.x * 1597334677u) ^ (_e698.y * 3812015801u)) ^ (_e698.z * 2798796415u)) * 1597334677u);
                let _e720 = ((_e558 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e721 = floor(_e720);
                let _e722 = (_e720 - _e721);
                let _e726 = ((_e722 * _e722) * (vec3<f32>(3f, 3f, 3f) - (_e722 * 2f)));
                let _e728 = bitcast<vec3<u32>>(vec3<i32>(_e721));
                let _e737 = ((((_e728.x * 1597334677u) ^ (_e728.y * 3812015801u)) ^ (_e728.z * 2798796415u)) * 1597334677u);
                let _e746 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 0f, 0f))));
                let _e755 = ((((_e746.x * 1597334677u) ^ (_e746.y * 3812015801u)) ^ (_e746.z * 2798796415u)) * 1597334677u);
                let _e766 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(0f, 1f, 0f))));
                let _e775 = ((((_e766.x * 1597334677u) ^ (_e766.y * 3812015801u)) ^ (_e766.z * 2798796415u)) * 1597334677u);
                let _e784 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 1f, 0f))));
                let _e793 = ((((_e784.x * 1597334677u) ^ (_e784.y * 3812015801u)) ^ (_e784.z * 2798796415u)) * 1597334677u);
                let _e805 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(0f, 0f, 1f))));
                let _e814 = ((((_e805.x * 1597334677u) ^ (_e805.y * 3812015801u)) ^ (_e805.z * 2798796415u)) * 1597334677u);
                let _e823 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 0f, 1f))));
                let _e832 = ((((_e823.x * 1597334677u) ^ (_e823.y * 3812015801u)) ^ (_e823.z * 2798796415u)) * 1597334677u);
                let _e842 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(0f, 1f, 1f))));
                let _e851 = ((((_e842.x * 1597334677u) ^ (_e842.y * 3812015801u)) ^ (_e842.z * 2798796415u)) * 1597334677u);
                let _e860 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 1f, 1f))));
                let _e869 = ((((_e860.x * 1597334677u) ^ (_e860.y * 3812015801u)) ^ (_e860.z * 2798796415u)) * 1597334677u);
                let _e882 = mix(0.45f, 0.05f, _e540);
                phi_24366_ = smoothstep(-(_e882), _e882, ((_e554 + -24.45f) + ((((mix(mix(mix((f32(((_e575 ^ (_e575 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e593 ^ (_e593 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), mix((f32(((_e613 ^ (_e613 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e631 ^ (_e631 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), _e564.y), mix(mix((f32(((_e652 ^ (_e652 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e670 ^ (_e670 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), mix((f32(((_e689 ^ (_e689 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e707 ^ (_e707 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), _e564.y), _e564.z) * 0.65f) + (mix(mix(mix((f32(((_e737 ^ (_e737 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e755 ^ (_e755 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), mix((f32(((_e775 ^ (_e775 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e793 ^ (_e793 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), _e726.y), mix(mix((f32(((_e814 ^ (_e814 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e832 ^ (_e832 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), mix((f32(((_e851 ^ (_e851 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e869 ^ (_e869 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), _e726.y), _e726.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e540))));
                break;
            }
        }
        let _e891 = phi_24366_;
        let _e893 = local_28;
        let _e8957 = local_76;
        phi_25357_ = _e8957;
        phi_25284_ = _e891;
        phi_24704_ = mix(_e503, ((_e468 * _e893) * mix(vec3<f32>(1f, 1f, 1f), (_e473 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e891));
    }
    let _e901 = phi_25357_;
    let _e903 = phi_25284_;
    let _e905 = phi_24704_;
    let _e906 = global_11;
    let _e907 = normalize(_e906);
    let _e910 = global_10.member_6[3u];
    let _e911 = (_e910 < -0.5f);
    phi_25168_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_24380_ = _e464;
    phi_24372_ = _e907;
    if _e911 {
        let _e912 = textureSample(global_24, global_7, _e294);
        let _e913 = global_12;
        let _e914 = _e913.xyz;
        let _e917 = (_e914 - (_e907 * dot(_e907, _e914)));
        phi_24371_ = _e907;
        if (dot(_e917, _e917) > 0.000000000001f) {
            let _e920 = normalize(_e917);
            let _e923 = global_12[3u];
            phi_24371_ = normalize((((_e920 * ((_e912.x * 2f) - 1f)) + ((cross(_e907, _e920) * select(1f, -1f, (_e923 < 0f))) * ((_e912.y * 2f) - 1f))) + (_e907 * ((_e912.z * 2f) - 1f))));
        }
        let _e943 = phi_24371_;
        phi_24398_ = _e464;
        if _e312 {
            let _e944 = global_14;
            let _e945 = global_15;
            let _e946 = global_16;
            phi_24398_ = normalize((transpose(mat3x3<f32>(_e944, _e945, _e946)) * _e943));
        }
        let _e952 = phi_24398_;
        phi_25168_ = _e912;
        phi_24380_ = _e952;
        phi_24372_ = _e943;
    }
    let _e954 = phi_25168_;
    let _e956 = phi_24380_;
    let _e958 = phi_24372_;
    let _e961 = global_10.member_6[1u];
    let _e962 = (_e961 > 0.5f);
    if (_e962 && _e312) {
        let _e966 = global_10.member_7[1u];
        let _e969 = ((_e966 > 0.5f) && (_e966 < 1.5f));
        let _e971 = sign((_e956 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24504_ = vec3<f32>(0f, 0f, 0f);
        if (_e462.x > 0f) {
            let _e974 = vec3(_e969);
            let _e975 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e974);
            let _e976 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e974);
            let _e978 = vec3<f32>(_e971.x, 0f, 0f);
            let _e981 = textureSampleGrad(global_17, global_7, _e460, _e458.xy, _e458.zw);
            let _e984 = global_10.member_6[2u];
            if (_e984 > 0.5f) {
                if (_e984 > 1.5f) {
                    phi_24453_ = _e981.xw;
                } else {
                    phi_24453_ = _e981.xy;
                }
                let _e990 = phi_24453_;
                let _e992 = ((_e990 * 2f) - vec2<f32>(1f, 1f));
                phi_24454_ = vec3<f32>(_e992.x, _e992.y, sqrt(clamp((1f - dot(_e992, _e992)), 0f, 1f)));
            } else {
                phi_24454_ = ((_e981.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1004 = phi_24454_;
            let _e1007 = global_10.member_4[2u];
            let _e1009 = (_e1004.xy * _e1007);
            let _e1014 = vec3<f32>(_e1009.x, _e1004.y, _e1004.z);
            let _e1024 = (vec3<f32>(dot(_e956, _e975), dot(_e956, _e976), dot(_e956, _e978)) + vec3<f32>(0f, 0f, 1f));
            let _e1025 = (vec3<f32>(_e1014.x, _e1009.y, _e1014.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1031 = (((_e1024 * dot(_e1024, _e1025)) / vec3(_e1024.z)) - _e1025);
            phi_24504_ = ((((_e975 * _e1031.x) + (_e976 * _e1031.y)) + (_e978 * _e1031.z)) * _e462.x);
        }
        let _e1042 = phi_24504_;
        phi_24553_ = _e1042;
        if (_e462.y > 0f) {
            let _e1046 = vec3((_e966 > 1.5f));
            let _e1047 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1046);
            let _e1048 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1046);
            let _e1050 = vec3<f32>(0f, _e971.y, 0f);
            let _e1053 = textureSampleGrad(global_17, global_7, _e456, _e454.xy, _e454.zw);
            let _e1056 = global_10.member_6[2u];
            if (_e1056 > 0.5f) {
                if (_e1056 > 1.5f) {
                    phi_24497_ = _e1053.xw;
                } else {
                    phi_24497_ = _e1053.xy;
                }
                let _e1062 = phi_24497_;
                let _e1064 = ((_e1062 * 2f) - vec2<f32>(1f, 1f));
                phi_24498_ = vec3<f32>(_e1064.x, _e1064.y, sqrt(clamp((1f - dot(_e1064, _e1064)), 0f, 1f)));
            } else {
                phi_24498_ = ((_e1053.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1076 = phi_24498_;
            let _e1079 = global_10.member_4[2u];
            let _e1081 = (_e1076.xy * _e1079);
            let _e1086 = vec3<f32>(_e1081.x, _e1076.y, _e1076.z);
            let _e1096 = (vec3<f32>(dot(_e956, _e1047), dot(_e956, _e1048), dot(_e956, _e1050)) + vec3<f32>(0f, 0f, 1f));
            let _e1097 = (vec3<f32>(_e1086.x, _e1081.y, _e1086.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1103 = (((_e1096 * dot(_e1096, _e1097)) / vec3(_e1096.z)) - _e1097);
            phi_24553_ = (_e1042 + ((((_e1047 * _e1103.x) + (_e1048 * _e1103.y)) + (_e1050 * _e1103.z)) * _e462.y));
        }
        let _e1115 = phi_24553_;
        phi_24554_ = _e1115;
        if (_e462.z > 0f) {
            let _e1118 = vec3(_e969);
            let _e1119 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1118);
            let _e1120 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1118);
            let _e1122 = vec3<f32>(0f, 0f, _e971.z);
            let _e1125 = textureSampleGrad(global_17, global_7, _e452, _e450.xy, _e450.zw);
            let _e1128 = global_10.member_6[2u];
            if (_e1128 > 0.5f) {
                if (_e1128 > 1.5f) {
                    phi_24546_ = _e1125.xw;
                } else {
                    phi_24546_ = _e1125.xy;
                }
                let _e1134 = phi_24546_;
                let _e1136 = ((_e1134 * 2f) - vec2<f32>(1f, 1f));
                phi_24547_ = vec3<f32>(_e1136.x, _e1136.y, sqrt(clamp((1f - dot(_e1136, _e1136)), 0f, 1f)));
            } else {
                phi_24547_ = ((_e1125.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1148 = phi_24547_;
            let _e1151 = global_10.member_4[2u];
            let _e1153 = (_e1148.xy * _e1151);
            let _e1158 = vec3<f32>(_e1153.x, _e1148.y, _e1148.z);
            let _e1168 = (vec3<f32>(dot(_e956, _e1119), dot(_e956, _e1120), dot(_e956, _e1122)) + vec3<f32>(0f, 0f, 1f));
            let _e1169 = (vec3<f32>(_e1158.x, _e1153.y, _e1158.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1175 = (((_e1168 * dot(_e1168, _e1169)) / vec3(_e1168.z)) - _e1169);
            phi_24554_ = (_e1115 + ((((_e1119 * _e1175.x) + (_e1120 * _e1175.y)) + (_e1122 * _e1175.z)) * _e462.z));
        }
        let _e1187 = phi_24554_;
        let _e1188 = global_14;
        let _e1189 = global_15;
        let _e1190 = global_16;
        let _e1193 = cross(_e1188, _e1189);
        phi_24558_ = normalize(((mat3x3<f32>(cross(_e1189, _e1190), cross(_e1190, _e1188), _e1193) * _e1187) * select(1f, -1f, (dot(_e1193, _e1190) < 0f))));
    } else {
        phi_24559_ = _e958;
        if _e962 {
            let _e1201 = global_12;
            let _e1202 = _e1201.xyz;
            let _e1205 = (_e1202 - (_e958 * dot(_e958, _e1202)));
            phi_24560_ = _e958;
            if (dot(_e1205, _e1205) > 0.000000000001f) {
                let _e1208 = normalize(_e1205);
                let _e1211 = global_12[3u];
                let _e1215 = textureSample(global_17, global_7, _e308);
                let _e1218 = global_10.member_6[2u];
                if (_e1218 > 0.5f) {
                    if (_e1218 > 1.5f) {
                        phi_24374_ = _e1215.xw;
                    } else {
                        phi_24374_ = _e1215.xy;
                    }
                    let _e1224 = phi_24374_;
                    let _e1226 = ((_e1224 * 2f) - vec2<f32>(1f, 1f));
                    phi_24375_ = vec3<f32>(_e1226.x, _e1226.y, sqrt(clamp((1f - dot(_e1226, _e1226)), 0f, 1f)));
                } else {
                    phi_24375_ = ((_e1215.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1238 = phi_24375_;
                let _e1241 = global_10.member_4[2u];
                let _e1243 = (_e1238.xy * _e1241);
                phi_24560_ = normalize((((_e1208 * _e1243.x) + ((cross(_e958, _e1208) * select(1f, -1f, (_e1211 < 0f))) * _e1243.y)) + (_e958 * _e1238.z)));
            }
            let _e1254 = phi_24560_;
            phi_24559_ = _e1254;
        }
        let _e1256 = phi_24559_;
        phi_24558_ = _e1256;
    }
    let _e1258 = phi_24558_;
    let _e1261 = global_10.member_5[3u];
    let _e1262 = (_e1261 > 0.5f);
    if _e1262 {
        let _e1265 = global_10.member_1[2u];
        phi_24555_ = clamp(_e1265, 0f, 1f);
    } else {
        phi_24555_ = 0f;
    }
    let _e1268 = phi_24555_;
    phi_4747_ = _e1262;
    if _e1262 {
        let _e1269 = global_28;
        phi_4747_ = !(_e1269);
    }
    let _e1272 = phi_4747_;
    phi_25442_ = _e1258;
    if (_e1272 && (_e1268 <= 0f)) {
        phi_25442_ = -(_e1258);
    }
    let _e1277 = phi_25442_;
    let _e1279 = global.member_4;
    let _e1281 = normalize(_e1279.xyz);
    let _e1283 = global.member_6;
    let _e1284 = _e1283.xyz;
    let _e1285 = global_19;
    let _e1286 = (_e1284 - _e1285);
    let _e1287 = normalize(_e1286);
    let _e1289 = normalize((_e1281 + _e1287));
    let _e1290 = global_28;
    let _e1292 = (_e907 * select(-1f, 1f, _e1290));
    let _e1294 = global_29[0u];
    let _e1295 = (_e1294 > 0.5f);
    let _e1298 = global.member_5[3u];
    phi_25503_ = 1f;
    phi_25423_ = _e905;
    if ((_e1298 > 0.5f) && _e1295) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1304 = global.member_21[0u];
                let _e1305 = i32(_e1304);
                let _e1307 = global.member_20;
                let _e1312 = global.member_20[3u];
                let _e1313 = (dot(_e1307.xyz, _e1285) + _e1312);
                phi_24561_ = 0i;
                local_48 = _e1313;
                local_49 = _e1313;
                loop {
                    let _e1315 = phi_24561_;
                    local_29 = _e1315;
                    local_30 = _e1315;
                    local_31 = _e1315;
                    local_32 = _e1315;
                    local_33 = _e1315;
                    local_34 = _e1315;
                    local_35 = _e1315;
                    local_40 = _e1315;
                    local_41 = _e1315;
                    local_42 = _e1315;
                    let _e1317 = (_e1315 < (_e1305 - 1i));
                    phi_7420_ = _e1317;
                    if _e1317 {
                        let _e1320 = global.member_16[_e1315];
                        phi_7420_ = (_e1313 > _e1320);
                    }
                    let _e1323 = phi_7420_;
                    if _e1323 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24561_ = (_e1315 + 1i);
                    }
                }
                let _e1327 = local_29;
                let _e1329 = global.member_16[_e1327];
                if (_e1313 > _e1329) {
                    phi_24639_ = vec3<f32>(1f, 1f, 1f);
                    phi_24638_ = 1f;
                    break;
                }
                let _e1331 = dot(_e1292, _e1281);
                let _e1335 = sqrt(max((1f - (_e1331 * _e1331)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1339 = global.member_25[2u];
                        let _e1340 = (_e1339 <= 0f);
                        local_36 = _e1339;
                        local_43 = _e1340;
                        local_44 = _e1339;
                        if _e1340 {
                            let _e1343 = global.member_22[2u];
                            phi_24563_ = _e1343;
                            break;
                        }
                        let _e1346 = global.member_14[0i];
                        let _e1349 = local_30;
                        let _e1351 = global.member_14[_e1349];
                        let _e1371 = global.member_25[3u];
                        phi_24563_ = max((_e1371 * (length(vec3<f32>(_e1351[0].x, _e1351[1].x, _e1351[2].x)) / length(vec3<f32>(_e1346[0].x, _e1346[1].x, _e1346[2].x)))), min(_e1371, 1f));
                        break;
                    }
                }
                let _e1376 = phi_24563_;
                let _e1379 = local_31;
                let _e1381 = global.member_18[_e1379];
                let _e1386 = (_e1285 + (_e1292 * (_e1381 * (1f + (_e1376 * _e1335)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1390 = local_32;
                        let _e1392 = global.member_14[_e1390];
                        let _e1397 = (_e1392 * vec4<f32>(_e1386.x, _e1386.y, _e1386.z, 1f));
                        let _e1399 = (_e1397.x < 0f);
                        phi_7610_ = _e1399;
                        if !(_e1399) {
                            phi_7610_ = (_e1397.x > 1f);
                        }
                        let _e1403 = phi_7610_;
                        phi_7617_ = _e1403;
                        if !(_e1403) {
                            phi_7617_ = (_e1397.y < 0f);
                        }
                        let _e1408 = phi_7617_;
                        phi_7624_ = _e1408;
                        if !(_e1408) {
                            phi_7624_ = (_e1397.y > 1f);
                        }
                        let _e1413 = phi_7624_;
                        if _e1413 {
                            phi_24581_ = 1f;
                            break;
                        }
                        let _e1415 = local_33;
                        let _e1419 = local_34;
                        let _e1425 = global.member_23;
                        let _e1426 = _e1425.xy;
                        let _e1427 = (vec2<f32>(f32((_e1415 & 1i)), f32((_e1419 >> bitcast<u32>(1i)))) * _e1426);
                        let _e1432 = local_35;
                        let _e1434 = global.member_19[_e1432];
                        let _e1435 = (min(_e1397.z, 1f) - _e1434);
                        let _e1438 = (_e1427 + (_e1397.xy * _e1426));
                        let _e1440 = global.member_22;
                        let _e1441 = _e1440.xy;
                        let _e1442 = (_e1441 * 0.5f);
                        let _e1443 = (_e1427 + _e1442);
                        let _e1445 = ((_e1427 + _e1426) - _e1442);
                        let _e1450 = vec4<f32>(_e1443.x, _e1443.y, _e1445.x, _e1445.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1453 = local_36;
                                let _e1454 = i32(_e1453);
                                if (_e1454 > 0i) {
                                    let _e1457 = global_3;
                                    let _e1461 = global.member_10[3u];
                                    let _e1469 = (fract((52.982918f * fract(dot((_e1457.xy + vec2((5.588238f * _e1461))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24580_ = vec2<f32>(cos(_e1469), sin(_e1469));
                                    phi_24578_ = 0f;
                                    phi_24577_ = 0f;
                                    phi_24576_ = 0i;
                                    loop {
                                        let _e1476 = phi_24580_;
                                        let _e1478 = phi_24578_;
                                        let _e1480 = phi_24577_;
                                        let _e1482 = phi_24576_;
                                        local_37 = _e1480;
                                        local_38 = _e1478;
                                        if (_e1482 < _e1454) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1486 = ((f32(_e1482) + 0.5f) * (1f / f32(_e1454)));
                                            let _e1490 = (1f - (0.5f * _e1486));
                                            let _e1495 = clamp((_e1438 + ((_e1476 * sqrt(_e1486)) * (_e1441 * _e1376))), _e1450.xy, _e1450.zw);
                                            let _e1500 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1495.x, _e1495.y, _e1435).xy, _e1435);
                                            phi_24580_ = vec2<f32>(((_e1476.x * -0.7373688f) - (_e1476.y * 0.6754903f)), ((_e1476.x * 0.6754903f) + (_e1476.y * -0.7373688f)));
                                            phi_24578_ = (_e1478 + _e1490);
                                            phi_24577_ = (_e1480 + (_e1490 * _e1500));
                                            phi_24576_ = (_e1482 + 1i);
                                        }
                                    }
                                    let _e1515 = local_37;
                                    let _e1517 = local_38;
                                    phi_24579_ = (_e1515 / _e1517);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1522 = global.member_22[2u];
                                        let _e1523 = i32(_e1522);
                                        if (_e1523 <= 0i) {
                                            let _e1527 = clamp(_e1438, _e1450.xy, _e1450.zw);
                                            let _e1532 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1527.x, _e1527.y, _e1435).xy, _e1435);
                                            phi_24575_ = _e1532;
                                            break;
                                        }
                                        let _e1534 = ((_e1438 / _e1441) + vec2<f32>(0.5f, 0.5f));
                                        let _e1535 = floor(_e1534);
                                        let _e1536 = (_e1534 - _e1535);
                                        let _e1538 = (_e1523 == 1i);
                                        if _e1538 {
                                            let _e1539 = (_e1536 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1539);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1539);
                                            let _e1545 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1536) / _e1545) - vec2<f32>(1f, 1f));
                                            let _e1549 = local_24[1i];
                                            local_25[1i] = ((_e1536 / _e1549) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1553 = (_e1536 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1553);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1553);
                                            let _e1561 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1536 * 2f)) / _e1561) - vec2<f32>(2f, 2f));
                                            let _e1566 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1536) / _e1566);
                                            let _e1569 = local_24[2i];
                                            local_25[2i] = ((_e1536 / _e1569) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1574 = select(3i, 2i, _e1538);
                                        phi_24568_ = 0f;
                                        phi_24565_ = 0i;
                                        loop {
                                            let _e1576 = phi_24568_;
                                            let _e1578 = phi_24565_;
                                            local_39 = _e1576;
                                            if (_e1578 < _e1574) {
                                                phi_24574_ = _e1576;
                                                phi_24571_ = 0i;
                                                loop {
                                                    let _e1581 = phi_24574_;
                                                    let _e1583 = phi_24571_;
                                                    local_77 = _e1581;
                                                    if (_e1583 < _e1574) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1587 = local_25[_e1583][0u];
                                                        let _e1590 = local_25[_e1578][1u];
                                                        let _e1596 = clamp((_e1441 * ((_e1535 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1587, _e1590))), _e1450.xy, _e1450.zw);
                                                        let _e1599 = local_24[_e1583][0u];
                                                        let _e1602 = local_24[_e1578][1u];
                                                        let _e1608 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1596.x, _e1596.y, _e1435).xy, _e1435);
                                                        phi_24574_ = (_e1581 + ((_e1599 * _e1602) * _e1608));
                                                        phi_24571_ = (_e1583 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9004 = local_77;
                                                phi_24568_ = _e9004;
                                                phi_24565_ = (_e1578 + 1i);
                                            }
                                        }
                                        let _e1614 = local_39;
                                        phi_24575_ = (_e1614 * select(0.0069444445f, 0.0625f, _e1538));
                                        break;
                                    }
                                }
                                let _e1617 = phi_24575_;
                                phi_24579_ = _e1617;
                                break;
                            }
                        }
                        let _e1619 = phi_24579_;
                        phi_24581_ = _e1619;
                        break;
                    }
                }
                let _e1621 = phi_24581_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1623 = local_40;
                let _e1625 = local_26[_e1623];
                let _e1628 = local_41;
                let _e1630 = global.member_17[_e1628];
                phi_24636_ = _e1621;
                phi_24633_ = _e1625;
                if (_e1313 > _e1630) {
                    let _e1634 = ((_e1313 - _e1630) / (_e1329 - _e1630));
                    let _e1636 = local_42;
                    let _e1637 = (_e1636 + 1i);
                    if (_e1637 < _e1305) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1641 = local_43;
                                if _e1641 {
                                    let _e1644 = global.member_22[2u];
                                    phi_24592_ = _e1644;
                                    break;
                                }
                                let _e1647 = global.member_14[0i];
                                let _e1650 = global.member_14[_e1637];
                                let _e1670 = global.member_25[3u];
                                phi_24592_ = max((_e1670 * (length(vec3<f32>(_e1650[0].x, _e1650[1].x, _e1650[2].x)) / length(vec3<f32>(_e1647[0].x, _e1647[1].x, _e1647[2].x)))), min(_e1670, 1f));
                                break;
                            }
                        }
                        let _e1675 = phi_24592_;
                        let _e1678 = global.member_18[_e1637];
                        let _e1683 = (_e1285 + (_e1292 * (_e1678 * (1f + (_e1675 * _e1335)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1687 = global.member_14[_e1637];
                                let _e1692 = (_e1687 * vec4<f32>(_e1683.x, _e1683.y, _e1683.z, 1f));
                                let _e1694 = (_e1692.x < 0f);
                                phi_8096_ = _e1694;
                                if !(_e1694) {
                                    phi_8096_ = (_e1692.x > 1f);
                                }
                                let _e1698 = phi_8096_;
                                phi_8103_ = _e1698;
                                if !(_e1698) {
                                    phi_8103_ = (_e1692.y < 0f);
                                }
                                let _e1703 = phi_8103_;
                                phi_8110_ = _e1703;
                                if !(_e1703) {
                                    phi_8110_ = (_e1692.y > 1f);
                                }
                                let _e1708 = phi_8110_;
                                if _e1708 {
                                    phi_24611_ = 1f;
                                    break;
                                }
                                let _e1716 = global.member_23;
                                let _e1717 = _e1716.xy;
                                let _e1718 = (vec2<f32>(f32((_e1637 & 1i)), f32((_e1637 >> bitcast<u32>(1i)))) * _e1717);
                                let _e1723 = global.member_19[_e1637];
                                let _e1724 = (min(_e1692.z, 1f) - _e1723);
                                let _e1727 = (_e1718 + (_e1692.xy * _e1717));
                                let _e1729 = global.member_22;
                                let _e1730 = _e1729.xy;
                                let _e1731 = (_e1730 * 0.5f);
                                let _e1732 = (_e1718 + _e1731);
                                let _e1734 = ((_e1718 + _e1717) - _e1731);
                                let _e1739 = vec4<f32>(_e1732.x, _e1732.y, _e1734.x, _e1734.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1742 = local_44;
                                        let _e1743 = i32(_e1742);
                                        if (_e1743 > 0i) {
                                            let _e1746 = global_3;
                                            let _e1750 = global.member_10[3u];
                                            let _e1758 = (fract((52.982918f * fract(dot((_e1746.xy + vec2((5.588238f * _e1750))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24610_ = vec2<f32>(cos(_e1758), sin(_e1758));
                                            phi_24608_ = 0f;
                                            phi_24607_ = 0f;
                                            phi_24606_ = 0i;
                                            loop {
                                                let _e1765 = phi_24610_;
                                                let _e1767 = phi_24608_;
                                                let _e1769 = phi_24607_;
                                                let _e1771 = phi_24606_;
                                                local_45 = _e1769;
                                                local_46 = _e1767;
                                                if (_e1771 < _e1743) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1775 = ((f32(_e1771) + 0.5f) * (1f / f32(_e1743)));
                                                    let _e1779 = (1f - (0.5f * _e1775));
                                                    let _e1784 = clamp((_e1727 + ((_e1765 * sqrt(_e1775)) * (_e1730 * _e1675))), _e1739.xy, _e1739.zw);
                                                    let _e1789 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1784.x, _e1784.y, _e1724).xy, _e1724);
                                                    phi_24610_ = vec2<f32>(((_e1765.x * -0.7373688f) - (_e1765.y * 0.6754903f)), ((_e1765.x * 0.6754903f) + (_e1765.y * -0.7373688f)));
                                                    phi_24608_ = (_e1767 + _e1779);
                                                    phi_24607_ = (_e1769 + (_e1779 * _e1789));
                                                    phi_24606_ = (_e1771 + 1i);
                                                }
                                            }
                                            let _e1804 = local_45;
                                            let _e1806 = local_46;
                                            phi_24609_ = (_e1804 / _e1806);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1811 = global.member_22[2u];
                                                let _e1812 = i32(_e1811);
                                                if (_e1812 <= 0i) {
                                                    let _e1816 = clamp(_e1727, _e1739.xy, _e1739.zw);
                                                    let _e1821 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1816.x, _e1816.y, _e1724).xy, _e1724);
                                                    phi_24605_ = _e1821;
                                                    break;
                                                }
                                                let _e1823 = ((_e1727 / _e1730) + vec2<f32>(0.5f, 0.5f));
                                                let _e1824 = floor(_e1823);
                                                let _e1825 = (_e1823 - _e1824);
                                                let _e1827 = (_e1812 == 1i);
                                                if _e1827 {
                                                    let _e1828 = (_e1825 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1828);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1828);
                                                    let _e1834 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1825) / _e1834) - vec2<f32>(1f, 1f));
                                                    let _e1838 = local_22[1i];
                                                    local_23[1i] = ((_e1825 / _e1838) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1842 = (_e1825 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1842);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1842);
                                                    let _e1850 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1825 * 2f)) / _e1850) - vec2<f32>(2f, 2f));
                                                    let _e1855 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1825) / _e1855);
                                                    let _e1858 = local_22[2i];
                                                    local_23[2i] = ((_e1825 / _e1858) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1863 = select(3i, 2i, _e1827);
                                                phi_24598_ = 0f;
                                                phi_24595_ = 0i;
                                                loop {
                                                    let _e1865 = phi_24598_;
                                                    let _e1867 = phi_24595_;
                                                    local_47 = _e1865;
                                                    if (_e1867 < _e1863) {
                                                        phi_24604_ = _e1865;
                                                        phi_24601_ = 0i;
                                                        loop {
                                                            let _e1870 = phi_24604_;
                                                            let _e1872 = phi_24601_;
                                                            local_78 = _e1870;
                                                            if (_e1872 < _e1863) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1876 = local_23[_e1872][0u];
                                                                let _e1879 = local_23[_e1867][1u];
                                                                let _e1885 = clamp((_e1730 * ((_e1824 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1876, _e1879))), _e1739.xy, _e1739.zw);
                                                                let _e1888 = local_22[_e1872][0u];
                                                                let _e1891 = local_22[_e1867][1u];
                                                                let _e1897 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1885.x, _e1885.y, _e1724).xy, _e1724);
                                                                phi_24604_ = (_e1870 + ((_e1888 * _e1891) * _e1897));
                                                                phi_24601_ = (_e1872 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9029 = local_78;
                                                        phi_24598_ = _e9029;
                                                        phi_24595_ = (_e1867 + 1i);
                                                    }
                                                }
                                                let _e1903 = local_47;
                                                phi_24605_ = (_e1903 * select(0.0069444445f, 0.0625f, _e1827));
                                                break;
                                            }
                                        }
                                        let _e1906 = phi_24605_;
                                        phi_24609_ = _e1906;
                                        break;
                                    }
                                }
                                let _e1908 = phi_24609_;
                                phi_24611_ = _e1908;
                                break;
                            }
                        }
                        let _e1910 = phi_24611_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1913 = local_27[_e1637];
                        phi_24637_ = mix(_e1621, _e1910, _e1634);
                        phi_24634_ = mix(_e1625, _e1913, vec3(_e1634));
                    } else {
                        phi_24637_ = mix(_e1621, 1f, _e1634);
                        phi_24634_ = _e1625;
                    }
                    let _e1918 = phi_24637_;
                    let _e1920 = phi_24634_;
                    phi_24636_ = _e1918;
                    phi_24633_ = _e1920;
                }
                let _e1922 = phi_24636_;
                let _e1924 = phi_24633_;
                let _e1927 = global.member_22[3u];
                phi_24639_ = select(vec3<f32>(1f, 1f, 1f), _e1924, vec3((_e1927 > 0.5f)));
                phi_24638_ = _e1922;
                break;
            }
        }
        let _e1932 = phi_24639_;
        let _e1934 = phi_24638_;
        phi_25504_ = _e1934;
        if (_e1934 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1938 = smoothstep(0f, 0.1f, dot(_e1292, _e1281));
                    let _e1941 = global.member_21[1u];
                    if ((_e1941 < 0.5f) || (_e1938 <= 0f)) {
                        phi_24684_ = 1f;
                        break;
                    }
                    let _e1947 = global.member_24[3u];
                    let _e1948 = i32(_e1947);
                    let _e1949 = global_3;
                    let _e1951 = vec2<i32>(_e1949.xy);
                    let _e1961 = i32(_e1941);
                    let _e1963 = local_48;
                    phi_24669_ = 0f;
                    phi_24668_ = 0f;
                    phi_24667_ = -1i;
                    loop {
                        let _e1967 = phi_24669_;
                        let _e1969 = phi_24668_;
                        let _e1971 = phi_24667_;
                        local_50 = _e1969;
                        local_51 = _e1969;
                        local_52 = _e1967;
                        if (_e1971 <= 1i) {
                            phi_24679_ = _e1969;
                            phi_24675_ = _e1967;
                            phi_24670_ = -1i;
                            loop {
                                let _e1974 = phi_24679_;
                                let _e1976 = phi_24675_;
                                let _e1978 = phi_24670_;
                                local_79 = _e1976;
                                local_80 = _e1974;
                                if (_e1978 <= 1i) {
                                    let _e1981 = ((_e1951 >> bitcast<vec2<u32>>(vec2(_e1948))) + vec2<i32>(_e1978, _e1971));
                                    let _e1983 = (_e1981.x < 0i);
                                    phi_8593_ = _e1983;
                                    if !(_e1983) {
                                        phi_8593_ = (_e1981.y < 0i);
                                    }
                                    let _e1988 = phi_8593_;
                                    phi_8601_ = _e1988;
                                    if !(_e1988) {
                                        phi_8601_ = (_e1981.x >= _e1961);
                                    }
                                    let _e1992 = phi_8601_;
                                    if _e1992 {
                                        phi_26492_ = _e1974;
                                        phi_26491_ = _e1976;
                                        continue;
                                    }
                                    let _e1997 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1951) / vec2(f32((1i << bitcast<u32>(_e1948))))) - vec2<f32>(_e1981)))), vec2<f32>(0f, 0f));
                                    let _e2000 = (_e1997.x * _e1997.y);
                                    let _e2006 = global_4.member[((_e1981.y * _e1961) + _e1981.x)];
                                    let _e2007 = (_e2000 <= 0f);
                                    phi_8638_ = _e2007;
                                    if !(_e2007) {
                                        let _e2012 = local_49;
                                        phi_8638_ = (abs((bitcast<f32>((_e2006 & 4294967040u)) - _e2012)) > ((0.01f * _e1963) + 0.002f));
                                    }
                                    let _e2017 = phi_8638_;
                                    if _e2017 {
                                        phi_26492_ = _e1974;
                                        phi_26491_ = _e1976;
                                        continue;
                                    }
                                    phi_26492_ = (_e1974 + _e2000);
                                    phi_26491_ = (_e1976 + (_e2000 * f32((_e2006 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2024 = phi_26492_;
                                    let _e2026 = phi_26491_;
                                    phi_24679_ = _e2024;
                                    phi_24675_ = _e2026;
                                    phi_24670_ = (_e1978 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9046 = local_79;
                            phi_24669_ = _e9046;
                            let _e9049 = local_80;
                            phi_24668_ = _e9049;
                            phi_24667_ = (_e1971 + 1i);
                        }
                    }
                    let _e2030 = local_50;
                    if (_e2030 <= 0f) {
                        phi_24684_ = 1f;
                        break;
                    }
                    let _e2033 = local_51;
                    let _e2036 = local_52;
                    phi_24684_ = mix(1f, (_e2036 / (255f * _e2033)), _e1938);
                    break;
                }
            }
            let _e2040 = phi_24684_;
            phi_25504_ = (_e1934 * _e2040);
        }
        let _e2043 = phi_25504_;
        phi_25503_ = _e2043;
        phi_25423_ = (_e905 * _e1932);
    }
    let _e2046 = phi_25503_;
    let _e2048 = phi_25423_;
    let _e2050 = global.member_5;
    let _e2054 = global.member_4[3u];
    let _e2055 = (_e2050.xyz * _e2054);
    let _e2056 = (_e910 > 0.5f);
    if _e2056 {
        phi_25115_ = 1f;
    } else {
        let _e2059 = global_10.member_4[3u];
        if _e312 {
            phi_25010_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e2064 = textureSampleGrad(global_24, global_7, _e460, _e458.xy, _e458.zw);
                phi_25010_ = (_e2064 * _e462.x);
            }
            let _e2067 = phi_25010_;
            phi_25112_ = _e2067;
            if (_e462.y > 0f) {
                let _e2072 = textureSampleGrad(global_24, global_7, _e456, _e454.xy, _e454.zw);
                phi_25112_ = (_e2067 + (_e2072 * _e462.y));
            }
            let _e2076 = phi_25112_;
            phi_25113_ = _e2076;
            if (_e462.z > 0f) {
                let _e2081 = textureSampleGrad(global_24, global_7, _e452, _e450.xy, _e450.zw);
                phi_25113_ = (_e2076 + (_e2081 * _e462.z));
            }
            let _e2085 = phi_25113_;
            phi_25114_ = _e2085;
        } else {
            let _e2086 = textureSample(global_24, global_7, _e308);
            phi_25114_ = _e2086;
        }
        let _e2088 = phi_25114_;
        phi_25115_ = (1f + (_e2059 * (_e2088.x - 1f)));
    }
    let _e2094 = phi_25115_;
    phi_25221_ = _e2094;
    if _e911 {
        let _e2097 = global_10.member_4[3u];
        if _e312 {
            phi_25140_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e2102 = textureSampleGrad(global_30, global_7, _e460, _e458.xy, _e458.zw);
                phi_25140_ = (_e2102 * _e462.x);
            }
            let _e2105 = phi_25140_;
            phi_25152_ = _e2105;
            if (_e462.y > 0f) {
                let _e2110 = textureSampleGrad(global_30, global_7, _e456, _e454.xy, _e454.zw);
                phi_25152_ = (_e2105 + (_e2110 * _e462.y));
            }
            let _e2114 = phi_25152_;
            phi_25153_ = _e2114;
            if (_e462.z > 0f) {
                let _e2119 = textureSampleGrad(global_30, global_7, _e452, _e450.xy, _e450.zw);
                phi_25153_ = (_e2114 + (_e2119 * _e462.z));
            }
            let _e2123 = phi_25153_;
            phi_25154_ = _e2123;
        } else {
            let _e2124 = textureSample(global_30, global_7, _e308);
            phi_25154_ = _e2124;
        }
        let _e2126 = phi_25154_;
        phi_25221_ = ((1f + (_e2097 * (_e2126.x - 1f))) * _e954.w);
    }
    let _e2134 = phi_25221_;
    let _e2136 = global_12[3u];
    let _e2137 = abs(_e2136);
    phi_25606_ = _e2134;
    if (_e2137 > 0f) {
        phi_25606_ = (_e2134 * min(_e2137, 1f));
    }
    let _e2142 = phi_25606_;
    if !(_e1262) {
        let _e2144 = dot(_e1277, _e1281);
        let _e2151 = global_10.member_1[3u];
        let _e2155 = global_10.member_1[2u];
        let _e2162 = global.member_29[0u];
        let _e2163 = (_e2162 > 0.5f);
        if _e2163 {
            let _e2165 = global.member_29;
            let _e2172 = ((_e2165.z * _e1277.x) - (_e2165.w * _e1277.z));
            let _e2176 = ((_e2165.w * _e1277.x) + (_e2165.z * _e1277.z));
            let _e2180 = (1.092548f * _e2172);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e2176), (0.488603f * _e2172), (_e2180 * _e1277.y), ((1.092548f * _e1277.y) * _e2176), (0.315392f * (((3f * _e2176) * _e2176) - 1f)), (_e2180 * _e2176), (0.546274f * ((_e2172 * _e2172) - (_e1277.y * _e1277.y))));
            phi_26163_ = vec3<f32>(0f, 0f, 0f);
            phi_26162_ = 0i;
            loop {
                let _e2195 = phi_26163_;
                let _e2197 = phi_26162_;
                local_53 = _e2195;
                if (_e2197 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2201 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2197, 0i)), 0i);
                    let _e2204 = local_21[_e2197];
                    phi_26163_ = (_e2195 + (_e2201.xyz * _e2204));
                    phi_26162_ = (_e2197 + 1i);
                }
            }
            let _e2209 = local_53;
            let _e2213 = global.member_29[1u];
            phi_26164_ = (max(_e2209, vec3<f32>(0f, 0f, 0f)) * _e2213);
        } else {
            let _e2216 = global.member_9;
            let _e2219 = global.member_8;
            let _e2228 = global.member_8[3u];
            phi_26164_ = (mix(_e2216.xyz, _e2219.xyz, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e2228);
        }
        let _e2231 = phi_26164_;
        let _e2237 = ((_e2048 * ((_e2231 * _e2142) + ((_e2055 * max(_e2144, 0f)) * _e2046))) + ((_e2055 * ((pow(max(dot(_e1277, _e1289), 0f), _e2151) * _e2155) * step(0f, _e2144))) * _e2046));
        let _e2240 = global.member_34[1u];
        phi_26191_ = _e2237;
        if (_e2240 > 0.5f) {
            if _e2163 {
                let _e2243 = global.member_29;
                let _e2250 = ((_e2243.z * _e1277.x) - (_e2243.w * _e1277.z));
                let _e2254 = ((_e2243.w * _e1277.x) + (_e2243.z * _e1277.z));
                let _e2258 = (1.092548f * _e2250);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e2254), (0.488603f * _e2250), (_e2258 * _e1277.y), ((1.092548f * _e1277.y) * _e2254), (0.315392f * (((3f * _e2254) * _e2254) - 1f)), (_e2258 * _e2254), (0.546274f * ((_e2250 * _e2250) - (_e1277.y * _e1277.y))));
                phi_26174_ = vec3<f32>(0f, 0f, 0f);
                phi_26173_ = 0i;
                loop {
                    let _e2273 = phi_26174_;
                    let _e2275 = phi_26173_;
                    local_54 = _e2273;
                    if (_e2275 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2279 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2275, 0i)), 0i);
                        let _e2282 = local_20[_e2275];
                        phi_26174_ = (_e2273 + (_e2279.xyz * _e2282));
                        phi_26173_ = (_e2275 + 1i);
                    }
                }
                let _e2287 = local_54;
                let _e2291 = global.member_29[1u];
                phi_26175_ = (max(_e2287, vec3<f32>(0f, 0f, 0f)) * _e2291);
            } else {
                let _e2294 = global.member_9;
                let _e2297 = global.member_8;
                let _e2306 = global.member_8[3u];
                phi_26175_ = (mix(_e2294.xyz, _e2297.xyz, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e2306);
            }
            let _e2309 = phi_26175_;
            let _e2313 = global.member_34[0u];
            phi_26181_ = _e2309;
            phi_26180_ = 0i;
            loop {
                let _e2316 = phi_26181_;
                let _e2318 = phi_26180_;
                local_55 = _e2316;
                if (_e2318 < i32(_e2240)) {
                    let _e2321 = (8i * (i32(_e2313) + _e2318));
                    let _e2325 = global_5.member[(_e2321 + 3i)];
                    let _e2326 = bitcast<vec4<f32>>(_e2325);
                    let _e2329 = global_5.member[_e2321];
                    let _e2330 = bitcast<vec4<f32>>(_e2329);
                    let _e2334 = global_5.member[(_e2321 + 1i)];
                    let _e2335 = bitcast<vec4<f32>>(_e2334);
                    let _e2339 = global_5.member[(_e2321 + 2i)];
                    let _e2340 = bitcast<vec4<f32>>(_e2339);
                    let _e2341 = _e2330.xyz;
                    let _e2345 = _e2335.xyz;
                    let _e2349 = _e2340.xyz;
                    let _e2353 = vec3<f32>((dot(_e2341, _e1285) + _e2330.w), (dot(_e2345, _e1285) + _e2335.w), (dot(_e2349, _e1285) + _e2340.w));
                    let _e2354 = _e2326.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2358 = (_e2354 - abs(_e2353));
                            let _e2363 = min(_e2358.x, min(_e2358.y, _e2358.z));
                            if (_e2363 <= 0f) {
                                phi_26480_ = 0f;
                                break;
                            }
                            if (_e2326.w <= 0f) {
                                phi_26480_ = 1f;
                                break;
                            }
                            let _e2367 = min((_e2363 / _e2326.w), 1f);
                            phi_26480_ = ((_e2367 * _e2367) * (3f - (2f * _e2367)));
                            break;
                        }
                    }
                    let _e2373 = phi_26480_;
                    if (_e2373 <= 0f) {
                        phi_26523_ = _e2316;
                        continue;
                    }
                    let _e2378 = global_5.member[(_e2321 + 4i)];
                    let _e2380 = bitcast<vec4<f32>>(_e2378).xyz;
                    let _e2384 = global_5.member[(_e2321 + 5i)];
                    let _e2385 = bitcast<vec4<f32>>(_e2384);
                    let _e2390 = global_5.member[(_e2321 + 6i)][0u];
                    let _e2391 = bitcast<i32>(_e2390);
                    let _e2392 = dot(_e2341, _e1277);
                    let _e2393 = dot(_e2345, _e1277);
                    let _e2394 = dot(_e2349, _e1277);
                    let _e2395 = vec3<f32>(_e2392, _e2393, _e2394);
                    let _e2401 = ((_e1285 + (_e1277 * _e2385.x)) + (_e1287 * _e2385.y));
                    let _e2416 = clamp(((((vec3<f32>((dot(_e2341, _e2401) + _e2330.w), (dot(_e2345, _e2401) + _e2335.w), (dot(_e2349, _e2401) + _e2340.w)) + _e2354) / max((_e2354 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2380) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2380 - vec3<f32>(1f, 1f, 1f)));
                    let _e2417 = vec3<i32>(_e2380);
                    let _e2421 = min(vec3<i32>(_e2416), max((_e2417 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2423 = (_e2416 - vec3<f32>(_e2421));
                    let _e2424 = (0.488603f * _e2393);
                    let _e2425 = (0.488603f * _e2394);
                    let _e2426 = (0.488603f * _e2392);
                    let _e2427 = (1.092548f * _e2392);
                    let _e2428 = (_e2427 * _e2393);
                    let _e2430 = ((1.092548f * _e2393) * _e2394);
                    let _e2434 = (0.315392f * (((3f * _e2394) * _e2394) - 1f));
                    let _e2435 = (_e2427 * _e2394);
                    let _e2439 = (0.546274f * ((_e2392 * _e2392) - (_e2393 * _e2393)));
                    let _e2440 = (_e2417 - vec3<i32>(1i, 1i, 1i));
                    let _e2441 = min(_e2421, _e2440);
                    let _e2452 = (_e2391 + ((_e2441.x + (_e2417.x * (_e2441.y + (_e2417.y * _e2441.z)))) * 4i));
                    let _e2453 = (vec3<f32>(1f, 1f, 1f) - _e2423);
                    let _e2460 = ((((((vec3<f32>(_e2441) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2380) * _e2354) * 2f) - _e2354) - _e2353);
                    let _e2466 = (dot((_e2460 * inverseSqrt(max(dot(_e2460, _e2460), 0.0000000001f))), _e2395) + 1f);
                    let _e2469 = (_e2453.x * _e2453.y);
                    let _e2476 = (_e2452 + 3i);
                    let _e2480 = global_5.member[_e2476][1u];
                    let _e2485 = (((_e2469 * _e2453.z) * ((0.25f * (_e2466 * _e2466)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2480).y > 0.5f)));
                    let _e2488 = global_5.member[_e2452];
                    let _e2492 = global_5.member[(_e2452 + 1i)];
                    let _e2496 = global_5.member[(_e2452 + 2i)];
                    let _e2499 = global_5.member[_e2476];
                    let _e2501 = unpack2x16float(_e2488.x);
                    let _e2503 = unpack2x16float(_e2488.y);
                    let _e2505 = unpack2x16float(_e2488.z);
                    let _e2507 = unpack2x16float(_e2488.w);
                    let _e2509 = unpack2x16float(_e2492.x);
                    let _e2511 = unpack2x16float(_e2492.y);
                    let _e2513 = unpack2x16float(_e2492.z);
                    let _e2515 = unpack2x16float(_e2492.w);
                    let _e2517 = unpack2x16float(_e2496.x);
                    let _e2519 = unpack2x16float(_e2496.y);
                    let _e2521 = unpack2x16float(_e2496.z);
                    let _e2523 = unpack2x16float(_e2496.w);
                    let _e2525 = unpack2x16float(_e2499.x);
                    let _e2581 = ((((((((((vec3<f32>(_e2501.x, _e2501.y, _e2503.x) * 0.282095f) + (vec3<f32>(_e2503.y, _e2505.x, _e2505.y) * _e2424)) + (vec3<f32>(_e2507.x, _e2507.y, _e2509.x) * _e2425)) + (vec3<f32>(_e2509.y, _e2511.x, _e2511.y) * _e2426)) + (vec3<f32>(_e2513.x, _e2513.y, _e2515.x) * _e2428)) + (vec3<f32>(_e2515.y, _e2517.x, _e2517.y) * _e2430)) + (vec3<f32>(_e2519.x, _e2519.y, _e2521.x) * _e2434)) + (vec3<f32>(_e2521.y, _e2523.x, _e2523.y) * _e2435)) + (vec3<f32>(_e2525.x, _e2525.y, unpack2x16float(_e2499.y).x) * _e2439)) * _e2485);
                    let _e2587 = min((_e2421 + vec3<i32>(1i, 0i, 0i)), _e2440);
                    let _e2596 = (_e2391 + ((_e2587.x + (_e2417.x * (_e2587.y + (_e2417.y * _e2587.z)))) * 4i));
                    let _e2603 = ((((((vec3<f32>(_e2587) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2380) * _e2354) * 2f) - _e2354) - _e2353);
                    let _e2609 = (dot((_e2603 * inverseSqrt(max(dot(_e2603, _e2603), 0.0000000001f))), _e2395) + 1f);
                    let _e2611 = (_e2423.x * _e2453.y);
                    let _e2617 = (_e2596 + 3i);
                    let _e2621 = global_5.member[_e2617][1u];
                    let _e2626 = (((_e2611 * _e2453.z) * ((0.25f * (_e2609 * _e2609)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2621).y > 0.5f)));
                    let _e2629 = global_5.member[_e2596];
                    let _e2633 = global_5.member[(_e2596 + 1i)];
                    let _e2637 = global_5.member[(_e2596 + 2i)];
                    let _e2640 = global_5.member[_e2617];
                    let _e2642 = unpack2x16float(_e2629.x);
                    let _e2644 = unpack2x16float(_e2629.y);
                    let _e2646 = unpack2x16float(_e2629.z);
                    let _e2648 = unpack2x16float(_e2629.w);
                    let _e2650 = unpack2x16float(_e2633.x);
                    let _e2652 = unpack2x16float(_e2633.y);
                    let _e2654 = unpack2x16float(_e2633.z);
                    let _e2656 = unpack2x16float(_e2633.w);
                    let _e2658 = unpack2x16float(_e2637.x);
                    let _e2660 = unpack2x16float(_e2637.y);
                    let _e2662 = unpack2x16float(_e2637.z);
                    let _e2664 = unpack2x16float(_e2637.w);
                    let _e2666 = unpack2x16float(_e2640.x);
                    let _e2722 = ((((((((((vec3<f32>(_e2642.x, _e2642.y, _e2644.x) * 0.282095f) + (vec3<f32>(_e2644.y, _e2646.x, _e2646.y) * _e2424)) + (vec3<f32>(_e2648.x, _e2648.y, _e2650.x) * _e2425)) + (vec3<f32>(_e2650.y, _e2652.x, _e2652.y) * _e2426)) + (vec3<f32>(_e2654.x, _e2654.y, _e2656.x) * _e2428)) + (vec3<f32>(_e2656.y, _e2658.x, _e2658.y) * _e2430)) + (vec3<f32>(_e2660.x, _e2660.y, _e2662.x) * _e2434)) + (vec3<f32>(_e2662.y, _e2664.x, _e2664.y) * _e2435)) + (vec3<f32>(_e2666.x, _e2666.y, unpack2x16float(_e2640.y).x) * _e2439)) * _e2626);
                    let _e2729 = min((_e2421 + vec3<i32>(0i, 1i, 0i)), _e2440);
                    let _e2738 = (_e2391 + ((_e2729.x + (_e2417.x * (_e2729.y + (_e2417.y * _e2729.z)))) * 4i));
                    let _e2745 = ((((((vec3<f32>(_e2729) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2380) * _e2354) * 2f) - _e2354) - _e2353);
                    let _e2751 = (dot((_e2745 * inverseSqrt(max(dot(_e2745, _e2745), 0.0000000001f))), _e2395) + 1f);
                    let _e2753 = (_e2453.x * _e2423.y);
                    let _e2759 = (_e2738 + 3i);
                    let _e2763 = global_5.member[_e2759][1u];
                    let _e2768 = (((_e2753 * _e2453.z) * ((0.25f * (_e2751 * _e2751)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2763).y > 0.5f)));
                    let _e2771 = global_5.member[_e2738];
                    let _e2775 = global_5.member[(_e2738 + 1i)];
                    let _e2779 = global_5.member[(_e2738 + 2i)];
                    let _e2782 = global_5.member[_e2759];
                    let _e2784 = unpack2x16float(_e2771.x);
                    let _e2786 = unpack2x16float(_e2771.y);
                    let _e2788 = unpack2x16float(_e2771.z);
                    let _e2790 = unpack2x16float(_e2771.w);
                    let _e2792 = unpack2x16float(_e2775.x);
                    let _e2794 = unpack2x16float(_e2775.y);
                    let _e2796 = unpack2x16float(_e2775.z);
                    let _e2798 = unpack2x16float(_e2775.w);
                    let _e2800 = unpack2x16float(_e2779.x);
                    let _e2802 = unpack2x16float(_e2779.y);
                    let _e2804 = unpack2x16float(_e2779.z);
                    let _e2806 = unpack2x16float(_e2779.w);
                    let _e2808 = unpack2x16float(_e2782.x);
                    let _e2864 = ((((((((((vec3<f32>(_e2784.x, _e2784.y, _e2786.x) * 0.282095f) + (vec3<f32>(_e2786.y, _e2788.x, _e2788.y) * _e2424)) + (vec3<f32>(_e2790.x, _e2790.y, _e2792.x) * _e2425)) + (vec3<f32>(_e2792.y, _e2794.x, _e2794.y) * _e2426)) + (vec3<f32>(_e2796.x, _e2796.y, _e2798.x) * _e2428)) + (vec3<f32>(_e2798.y, _e2800.x, _e2800.y) * _e2430)) + (vec3<f32>(_e2802.x, _e2802.y, _e2804.x) * _e2434)) + (vec3<f32>(_e2804.y, _e2806.x, _e2806.y) * _e2435)) + (vec3<f32>(_e2808.x, _e2808.y, unpack2x16float(_e2782.y).x) * _e2439)) * _e2768);
                    let _e2871 = min((_e2421 + vec3<i32>(1i, 1i, 0i)), _e2440);
                    let _e2880 = (_e2391 + ((_e2871.x + (_e2417.x * (_e2871.y + (_e2417.y * _e2871.z)))) * 4i));
                    let _e2887 = ((((((vec3<f32>(_e2871) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2380) * _e2354) * 2f) - _e2354) - _e2353);
                    let _e2893 = (dot((_e2887 * inverseSqrt(max(dot(_e2887, _e2887), 0.0000000001f))), _e2395) + 1f);
                    let _e2894 = (_e2423.x * _e2423.y);
                    let _e2900 = (_e2880 + 3i);
                    let _e2904 = global_5.member[_e2900][1u];
                    let _e2909 = (((_e2894 * _e2453.z) * ((0.25f * (_e2893 * _e2893)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2904).y > 0.5f)));
                    let _e2912 = global_5.member[_e2880];
                    let _e2916 = global_5.member[(_e2880 + 1i)];
                    let _e2920 = global_5.member[(_e2880 + 2i)];
                    let _e2923 = global_5.member[_e2900];
                    let _e2925 = unpack2x16float(_e2912.x);
                    let _e2927 = unpack2x16float(_e2912.y);
                    let _e2929 = unpack2x16float(_e2912.z);
                    let _e2931 = unpack2x16float(_e2912.w);
                    let _e2933 = unpack2x16float(_e2916.x);
                    let _e2935 = unpack2x16float(_e2916.y);
                    let _e2937 = unpack2x16float(_e2916.z);
                    let _e2939 = unpack2x16float(_e2916.w);
                    let _e2941 = unpack2x16float(_e2920.x);
                    let _e2943 = unpack2x16float(_e2920.y);
                    let _e2945 = unpack2x16float(_e2920.z);
                    let _e2947 = unpack2x16float(_e2920.w);
                    let _e2949 = unpack2x16float(_e2923.x);
                    let _e3005 = ((((((((((vec3<f32>(_e2925.x, _e2925.y, _e2927.x) * 0.282095f) + (vec3<f32>(_e2927.y, _e2929.x, _e2929.y) * _e2424)) + (vec3<f32>(_e2931.x, _e2931.y, _e2933.x) * _e2425)) + (vec3<f32>(_e2933.y, _e2935.x, _e2935.y) * _e2426)) + (vec3<f32>(_e2937.x, _e2937.y, _e2939.x) * _e2428)) + (vec3<f32>(_e2939.y, _e2941.x, _e2941.y) * _e2430)) + (vec3<f32>(_e2943.x, _e2943.y, _e2945.x) * _e2434)) + (vec3<f32>(_e2945.y, _e2947.x, _e2947.y) * _e2435)) + (vec3<f32>(_e2949.x, _e2949.y, unpack2x16float(_e2923.y).x) * _e2439)) * _e2909);
                    let _e3012 = min((_e2421 + vec3<i32>(0i, 0i, 1i)), _e2440);
                    let _e3021 = (_e2391 + ((_e3012.x + (_e2417.x * (_e3012.y + (_e2417.y * _e3012.z)))) * 4i));
                    let _e3028 = ((((((vec3<f32>(_e3012) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2380) * _e2354) * 2f) - _e2354) - _e2353);
                    let _e3034 = (dot((_e3028 * inverseSqrt(max(dot(_e3028, _e3028), 0.0000000001f))), _e2395) + 1f);
                    let _e3041 = (_e3021 + 3i);
                    let _e3045 = global_5.member[_e3041][1u];
                    let _e3050 = (((_e2469 * _e2423.z) * ((0.25f * (_e3034 * _e3034)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3045).y > 0.5f)));
                    let _e3053 = global_5.member[_e3021];
                    let _e3057 = global_5.member[(_e3021 + 1i)];
                    let _e3061 = global_5.member[(_e3021 + 2i)];
                    let _e3064 = global_5.member[_e3041];
                    let _e3066 = unpack2x16float(_e3053.x);
                    let _e3068 = unpack2x16float(_e3053.y);
                    let _e3070 = unpack2x16float(_e3053.z);
                    let _e3072 = unpack2x16float(_e3053.w);
                    let _e3074 = unpack2x16float(_e3057.x);
                    let _e3076 = unpack2x16float(_e3057.y);
                    let _e3078 = unpack2x16float(_e3057.z);
                    let _e3080 = unpack2x16float(_e3057.w);
                    let _e3082 = unpack2x16float(_e3061.x);
                    let _e3084 = unpack2x16float(_e3061.y);
                    let _e3086 = unpack2x16float(_e3061.z);
                    let _e3088 = unpack2x16float(_e3061.w);
                    let _e3090 = unpack2x16float(_e3064.x);
                    let _e3146 = ((((((((((vec3<f32>(_e3066.x, _e3066.y, _e3068.x) * 0.282095f) + (vec3<f32>(_e3068.y, _e3070.x, _e3070.y) * _e2424)) + (vec3<f32>(_e3072.x, _e3072.y, _e3074.x) * _e2425)) + (vec3<f32>(_e3074.y, _e3076.x, _e3076.y) * _e2426)) + (vec3<f32>(_e3078.x, _e3078.y, _e3080.x) * _e2428)) + (vec3<f32>(_e3080.y, _e3082.x, _e3082.y) * _e2430)) + (vec3<f32>(_e3084.x, _e3084.y, _e3086.x) * _e2434)) + (vec3<f32>(_e3086.y, _e3088.x, _e3088.y) * _e2435)) + (vec3<f32>(_e3090.x, _e3090.y, unpack2x16float(_e3064.y).x) * _e2439)) * _e3050);
                    let _e3153 = min((_e2421 + vec3<i32>(1i, 0i, 1i)), _e2440);
                    let _e3162 = (_e2391 + ((_e3153.x + (_e2417.x * (_e3153.y + (_e2417.y * _e3153.z)))) * 4i));
                    let _e3169 = ((((((vec3<f32>(_e3153) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2380) * _e2354) * 2f) - _e2354) - _e2353);
                    let _e3175 = (dot((_e3169 * inverseSqrt(max(dot(_e3169, _e3169), 0.0000000001f))), _e2395) + 1f);
                    let _e3181 = (_e3162 + 3i);
                    let _e3185 = global_5.member[_e3181][1u];
                    let _e3190 = (((_e2611 * _e2423.z) * ((0.25f * (_e3175 * _e3175)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3185).y > 0.5f)));
                    let _e3193 = global_5.member[_e3162];
                    let _e3197 = global_5.member[(_e3162 + 1i)];
                    let _e3201 = global_5.member[(_e3162 + 2i)];
                    let _e3204 = global_5.member[_e3181];
                    let _e3206 = unpack2x16float(_e3193.x);
                    let _e3208 = unpack2x16float(_e3193.y);
                    let _e3210 = unpack2x16float(_e3193.z);
                    let _e3212 = unpack2x16float(_e3193.w);
                    let _e3214 = unpack2x16float(_e3197.x);
                    let _e3216 = unpack2x16float(_e3197.y);
                    let _e3218 = unpack2x16float(_e3197.z);
                    let _e3220 = unpack2x16float(_e3197.w);
                    let _e3222 = unpack2x16float(_e3201.x);
                    let _e3224 = unpack2x16float(_e3201.y);
                    let _e3226 = unpack2x16float(_e3201.z);
                    let _e3228 = unpack2x16float(_e3201.w);
                    let _e3230 = unpack2x16float(_e3204.x);
                    let _e3286 = ((((((((((vec3<f32>(_e3206.x, _e3206.y, _e3208.x) * 0.282095f) + (vec3<f32>(_e3208.y, _e3210.x, _e3210.y) * _e2424)) + (vec3<f32>(_e3212.x, _e3212.y, _e3214.x) * _e2425)) + (vec3<f32>(_e3214.y, _e3216.x, _e3216.y) * _e2426)) + (vec3<f32>(_e3218.x, _e3218.y, _e3220.x) * _e2428)) + (vec3<f32>(_e3220.y, _e3222.x, _e3222.y) * _e2430)) + (vec3<f32>(_e3224.x, _e3224.y, _e3226.x) * _e2434)) + (vec3<f32>(_e3226.y, _e3228.x, _e3228.y) * _e2435)) + (vec3<f32>(_e3230.x, _e3230.y, unpack2x16float(_e3204.y).x) * _e2439)) * _e3190);
                    let _e3293 = min((_e2421 + vec3<i32>(0i, 1i, 1i)), _e2440);
                    let _e3302 = (_e2391 + ((_e3293.x + (_e2417.x * (_e3293.y + (_e2417.y * _e3293.z)))) * 4i));
                    let _e3309 = ((((((vec3<f32>(_e3293) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2380) * _e2354) * 2f) - _e2354) - _e2353);
                    let _e3315 = (dot((_e3309 * inverseSqrt(max(dot(_e3309, _e3309), 0.0000000001f))), _e2395) + 1f);
                    let _e3321 = (_e3302 + 3i);
                    let _e3325 = global_5.member[_e3321][1u];
                    let _e3330 = (((_e2753 * _e2423.z) * ((0.25f * (_e3315 * _e3315)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3325).y > 0.5f)));
                    let _e3333 = global_5.member[_e3302];
                    let _e3337 = global_5.member[(_e3302 + 1i)];
                    let _e3341 = global_5.member[(_e3302 + 2i)];
                    let _e3344 = global_5.member[_e3321];
                    let _e3346 = unpack2x16float(_e3333.x);
                    let _e3348 = unpack2x16float(_e3333.y);
                    let _e3350 = unpack2x16float(_e3333.z);
                    let _e3352 = unpack2x16float(_e3333.w);
                    let _e3354 = unpack2x16float(_e3337.x);
                    let _e3356 = unpack2x16float(_e3337.y);
                    let _e3358 = unpack2x16float(_e3337.z);
                    let _e3360 = unpack2x16float(_e3337.w);
                    let _e3362 = unpack2x16float(_e3341.x);
                    let _e3364 = unpack2x16float(_e3341.y);
                    let _e3366 = unpack2x16float(_e3341.z);
                    let _e3368 = unpack2x16float(_e3341.w);
                    let _e3370 = unpack2x16float(_e3344.x);
                    let _e3426 = ((((((((((vec3<f32>(_e3346.x, _e3346.y, _e3348.x) * 0.282095f) + (vec3<f32>(_e3348.y, _e3350.x, _e3350.y) * _e2424)) + (vec3<f32>(_e3352.x, _e3352.y, _e3354.x) * _e2425)) + (vec3<f32>(_e3354.y, _e3356.x, _e3356.y) * _e2426)) + (vec3<f32>(_e3358.x, _e3358.y, _e3360.x) * _e2428)) + (vec3<f32>(_e3360.y, _e3362.x, _e3362.y) * _e2430)) + (vec3<f32>(_e3364.x, _e3364.y, _e3366.x) * _e2434)) + (vec3<f32>(_e3366.y, _e3368.x, _e3368.y) * _e2435)) + (vec3<f32>(_e3370.x, _e3370.y, unpack2x16float(_e3344.y).x) * _e2439)) * _e3330);
                    let _e3433 = min((_e2421 + vec3<i32>(1i, 1i, 1i)), _e2440);
                    let _e3442 = (_e2391 + ((_e3433.x + (_e2417.x * (_e3433.y + (_e2417.y * _e3433.z)))) * 4i));
                    let _e3449 = ((((((vec3<f32>(_e3433) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2380) * _e2354) * 2f) - _e2354) - _e2353);
                    let _e3455 = (dot((_e3449 * inverseSqrt(max(dot(_e3449, _e3449), 0.0000000001f))), _e2395) + 1f);
                    let _e3461 = (_e3442 + 3i);
                    let _e3465 = global_5.member[_e3461][1u];
                    let _e3470 = (((_e2894 * _e2423.z) * ((0.25f * (_e3455 * _e3455)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3465).y > 0.5f)));
                    let _e3473 = global_5.member[_e3442];
                    let _e3477 = global_5.member[(_e3442 + 1i)];
                    let _e3481 = global_5.member[(_e3442 + 2i)];
                    let _e3484 = global_5.member[_e3461];
                    let _e3486 = unpack2x16float(_e3473.x);
                    let _e3488 = unpack2x16float(_e3473.y);
                    let _e3490 = unpack2x16float(_e3473.z);
                    let _e3492 = unpack2x16float(_e3473.w);
                    let _e3494 = unpack2x16float(_e3477.x);
                    let _e3496 = unpack2x16float(_e3477.y);
                    let _e3498 = unpack2x16float(_e3477.z);
                    let _e3500 = unpack2x16float(_e3477.w);
                    let _e3502 = unpack2x16float(_e3481.x);
                    let _e3504 = unpack2x16float(_e3481.y);
                    let _e3506 = unpack2x16float(_e3481.z);
                    let _e3508 = unpack2x16float(_e3481.w);
                    let _e3510 = unpack2x16float(_e3484.x);
                    let _e3566 = ((((((((((vec3<f32>(_e3486.x, _e3486.y, _e3488.x) * 0.282095f) + (vec3<f32>(_e3488.y, _e3490.x, _e3490.y) * _e2424)) + (vec3<f32>(_e3492.x, _e3492.y, _e3494.x) * _e2425)) + (vec3<f32>(_e3494.y, _e3496.x, _e3496.y) * _e2426)) + (vec3<f32>(_e3498.x, _e3498.y, _e3500.x) * _e2428)) + (vec3<f32>(_e3500.y, _e3502.x, _e3502.y) * _e2430)) + (vec3<f32>(_e3504.x, _e3504.y, _e3506.x) * _e2434)) + (vec3<f32>(_e3506.y, _e3508.x, _e3508.y) * _e2435)) + (vec3<f32>(_e3510.x, _e3510.y, unpack2x16float(_e3484.y).x) * _e2439)) * _e3470);
                    let _e3571 = (((((((vec4<f32>(_e2581.x, _e2581.y, _e2581.z, _e2485) + vec4<f32>(_e2722.x, _e2722.y, _e2722.z, _e2626)) + vec4<f32>(_e2864.x, _e2864.y, _e2864.z, _e2768)) + vec4<f32>(_e3005.x, _e3005.y, _e3005.z, _e2909)) + vec4<f32>(_e3146.x, _e3146.y, _e3146.z, _e3050)) + vec4<f32>(_e3286.x, _e3286.y, _e3286.z, _e3190)) + vec4<f32>(_e3426.x, _e3426.y, _e3426.z, _e3330)) + vec4<f32>(_e3566.x, _e3566.y, _e3566.z, _e3470));
                    phi_26524_ = _e2316;
                    if (_e3571.w > 0.00001f) {
                        phi_26524_ = mix(_e2316, ((max(_e3571.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3571.w)) * _e2385.z), vec3(_e2373));
                    }
                    let _e3583 = phi_26524_;
                    phi_26523_ = _e3583;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3585 = phi_26523_;
                    phi_26181_ = _e3585;
                    phi_26180_ = (_e2318 + 1i);
                }
            }
            let _e3588 = local_55;
            phi_26191_ = (_e2237 + ((_e2048 * (_e3588 - _e2309)) * _e2142));
        }
        let _e3594 = phi_26191_;
        let _e3597 = global.member_13[3u];
        phi_26190_ = _e3594;
        if (_e3597 > 0.5f) {
            let _e3600 = global.member_11;
            let _e3605 = global.member_11[3u];
            let _e3607 = global_3;
            let _e3608 = _e3607.xy;
            let _e3610 = global.member_12;
            let _e3615 = global.member_13;
            let _e3618 = clamp(floor((_e3608 * _e3610.xy)), vec2<f32>(0f, 0f), (_e3615.xy - vec2<f32>(1f, 1f)));
            let _e3623 = global.member_12[2u];
            let _e3627 = global.member_12[3u];
            let _e3632 = global.member_13[2u];
            let _e3637 = global.member_13[1u];
            let _e3643 = global.member_13[0u];
            let _e3647 = u32(((((clamp(floor(((log2(max((dot(_e3600.xyz, _e1285) + _e3605), 0.000001f)) * _e3623) + _e3627)), 0f, (_e3632 - 1f)) * _e3637) + _e3618.y) * _e3643) + _e3618.x));
            let _e3654 = global_22.member[(_e3647 >> bitcast<u32>(2i))][(_e3647 & 3u)];
            let _e3655 = (_e3654 & 65535u);
            phi_26192_ = _e3594;
            phi_26188_ = _e3655;
            loop {
                let _e3659 = phi_26192_;
                let _e3661 = phi_26188_;
                local_84 = _e3659;
                if (_e3661 < (_e3655 + (_e3654 >> bitcast<u32>(16i)))) {
                    let _e3664 = (_e3661 / 3u);
                    let _e3671 = global_23.member[(_e3664 >> bitcast<u32>(2i))][(_e3664 & 3u)];
                    let _e3677 = ((_e3671 >> bitcast<u32>(((_e3661 - (_e3664 * 3u)) * 10u))) & 1023u);
                    let _e3680 = global_18.member[_e3677];
                    let _e3682 = (_e3680.xyz - _e1285);
                    let _e3683 = dot(_e3682, _e3682);
                    let _e3685 = (_e3683 * _e3680.w);
                    let _e3688 = clamp((1f - (_e3685 * _e3685)), 0f, 1f);
                    let _e3691 = (_e3682 * inverseSqrt(max(_e3683, 0.00000001f)));
                    let _e3694 = global_20.member[_e3677];
                    let _e3697 = global_21.member[_e3677];
                    let _e3705 = clamp(((dot(-(_e3691), _e3697.xyz) * _e3694.w) + _e3697.w), 0f, 1f);
                    let _e3712 = (_e3694.xyz * ((((_e3688 * _e3688) * _e3705) * _e3705) / max(_e3683, 0.0001f)));
                    phi_26437_ = _e3712;
                    if _e1295 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3716 = global.member_21[2u];
                                let _e3717 = u32(_e3716);
                                if (_e3677 < _e3717) {
                                    let _e3721 = global.member_26[_e3677];
                                    let _e3724 = global.member_15[_e3677];
                                    let _e3733 = (_e3721.z * max((_e3724 * vec4<f32>(_e1285.x, _e1285.y, _e1285.z, 1f)).w, 0f));
                                    let _e3736 = global.member_25[0u];
                                    let _e3742 = global.member_25[1u];
                                    let _e3745 = ((_e1285 + (_e1292 * (_e3733 * _e3736))) + (_e3691 * (_e3733 * _e3742)));
                                    let _e3750 = (_e3724 * vec4<f32>(_e3745.x, _e3745.y, _e3745.z, 1f));
                                    if (_e3750.w <= 0f) {
                                        phi_26374_ = 1f;
                                        break;
                                    }
                                    let _e3755 = (_e3750.xyz / vec3(_e3750.w));
                                    let _e3757 = (_e3755.x < 0f);
                                    phi_12104_ = _e3757;
                                    if !(_e3757) {
                                        phi_12104_ = (_e3755.x > 1f);
                                    }
                                    let _e3761 = phi_12104_;
                                    phi_12111_ = _e3761;
                                    if !(_e3761) {
                                        phi_12111_ = (_e3755.y < 0f);
                                    }
                                    let _e3766 = phi_12111_;
                                    phi_12118_ = _e3766;
                                    if !(_e3766) {
                                        phi_12118_ = (_e3755.y > 1f);
                                    }
                                    let _e3771 = phi_12118_;
                                    phi_12125_ = _e3771;
                                    if !(_e3771) {
                                        phi_12125_ = (_e3755.z > 1f);
                                    }
                                    let _e3776 = phi_12125_;
                                    if _e3776 {
                                        phi_26374_ = 1f;
                                        break;
                                    }
                                    let _e3779 = _e3721.xy;
                                    let _e3781 = global.member_23;
                                    let _e3782 = _e3781.zw;
                                    let _e3785 = global.member_25[3u];
                                    let _e3787 = (_e3779 + (_e3755.xy * _e3782));
                                    let _e3789 = global.member_22;
                                    let _e3790 = _e3789.xy;
                                    let _e3791 = (_e3790 * 0.5f);
                                    let _e3792 = (_e3779 + _e3791);
                                    let _e3794 = ((_e3779 + _e3782) - _e3791);
                                    let _e3799 = vec4<f32>(_e3792.x, _e3792.y, _e3794.x, _e3794.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3803 = global.member_25[2u];
                                            let _e3804 = i32(_e3803);
                                            if (_e3804 > 0i) {
                                                let _e3809 = global.member_10[3u];
                                                let _e3817 = (fract((52.982918f * fract(dot((_e3608 + vec2((5.588238f * _e3809))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26373_ = vec2<f32>(cos(_e3817), sin(_e3817));
                                                phi_26371_ = 0f;
                                                phi_26370_ = 0f;
                                                phi_26369_ = 0i;
                                                loop {
                                                    let _e3824 = phi_26373_;
                                                    let _e3826 = phi_26371_;
                                                    let _e3828 = phi_26370_;
                                                    let _e3830 = phi_26369_;
                                                    local_56 = _e3828;
                                                    local_57 = _e3826;
                                                    if (_e3830 < _e3804) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3834 = ((f32(_e3830) + 0.5f) * (1f / f32(_e3804)));
                                                        let _e3838 = (1f - (0.5f * _e3834));
                                                        let _e3843 = clamp((_e3787 + ((_e3824 * sqrt(_e3834)) * (_e3790 * _e3785))), _e3799.xy, _e3799.zw);
                                                        let _e3848 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3843.x, _e3843.y, _e3755.z).xy, _e3755.z);
                                                        phi_26373_ = vec2<f32>(((_e3824.x * -0.7373688f) - (_e3824.y * 0.6754903f)), ((_e3824.x * 0.6754903f) + (_e3824.y * -0.7373688f)));
                                                        phi_26371_ = (_e3826 + _e3838);
                                                        phi_26370_ = (_e3828 + (_e3838 * _e3848));
                                                        phi_26369_ = (_e3830 + 1i);
                                                    }
                                                }
                                                let _e3863 = local_56;
                                                let _e3865 = local_57;
                                                phi_26372_ = (_e3863 / _e3865);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3870 = global.member_22[2u];
                                                    let _e3871 = i32(_e3870);
                                                    if (_e3871 <= 0i) {
                                                        let _e3875 = clamp(_e3787, _e3799.xy, _e3799.zw);
                                                        let _e3880 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3875.x, _e3875.y, _e3755.z).xy, _e3755.z);
                                                        phi_26368_ = _e3880;
                                                        break;
                                                    }
                                                    let _e3882 = ((_e3787 / _e3790) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3883 = floor(_e3882);
                                                    let _e3884 = (_e3882 - _e3883);
                                                    let _e3886 = (_e3871 == 1i);
                                                    if _e3886 {
                                                        let _e3887 = (_e3884 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3887);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3887);
                                                        let _e3893 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3884) / _e3893) - vec2<f32>(1f, 1f));
                                                        let _e3897 = local_16[1i];
                                                        local_17[1i] = ((_e3884 / _e3897) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3901 = (_e3884 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3901);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3901);
                                                        let _e3909 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3884 * 2f)) / _e3909) - vec2<f32>(2f, 2f));
                                                        let _e3914 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3884) / _e3914);
                                                        let _e3917 = local_16[2i];
                                                        local_17[2i] = ((_e3884 / _e3917) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3922 = select(3i, 2i, _e3886);
                                                    phi_26361_ = 0f;
                                                    phi_26358_ = 0i;
                                                    loop {
                                                        let _e3924 = phi_26361_;
                                                        let _e3926 = phi_26358_;
                                                        local_58 = _e3924;
                                                        if (_e3926 < _e3922) {
                                                            phi_26367_ = _e3924;
                                                            phi_26364_ = 0i;
                                                            loop {
                                                                let _e3929 = phi_26367_;
                                                                let _e3931 = phi_26364_;
                                                                local_82 = _e3929;
                                                                if (_e3931 < _e3922) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3935 = local_17[_e3931][0u];
                                                                    let _e3938 = local_17[_e3926][1u];
                                                                    let _e3944 = clamp((_e3790 * ((_e3883 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3935, _e3938))), _e3799.xy, _e3799.zw);
                                                                    let _e3947 = local_16[_e3931][0u];
                                                                    let _e3950 = local_16[_e3926][1u];
                                                                    let _e3956 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3944.x, _e3944.y, _e3755.z).xy, _e3755.z);
                                                                    phi_26367_ = (_e3929 + ((_e3947 * _e3950) * _e3956));
                                                                    phi_26364_ = (_e3931 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9109 = local_82;
                                                            phi_26361_ = _e9109;
                                                            phi_26358_ = (_e3926 + 1i);
                                                        }
                                                    }
                                                    let _e3962 = local_58;
                                                    phi_26368_ = (_e3962 * select(0.0069444445f, 0.0625f, _e3886));
                                                    break;
                                                }
                                            }
                                            let _e3965 = phi_26368_;
                                            phi_26372_ = _e3965;
                                            break;
                                        }
                                    }
                                    let _e3967 = phi_26372_;
                                    phi_26374_ = _e3967;
                                    break;
                                }
                                let _e3968 = (_e3677 - _e3717);
                                let _e3971 = global.member_21[3u];
                                if (_e3968 >= u32(_e3971)) {
                                    phi_26374_ = 1f;
                                    break;
                                }
                                let _e3976 = global.member_27[_e3968];
                                let _e3979 = global.member_28[_e3968];
                                let _e3981 = _e3976.xyz;
                                let _e3984 = (_e3976.w * length((_e1285 - _e3981)));
                                let _e3987 = global.member_25[0u];
                                let _e3993 = global.member_25[1u];
                                let _e3997 = (((_e1285 + (_e1292 * (_e3984 * _e3987))) + (_e3691 * (_e3984 * _e3993))) - _e3981);
                                let _e3998 = abs(_e3997);
                                let _e4001 = (_e3998.x >= _e3998.y);
                                phi_12197_ = _e4001;
                                if _e4001 {
                                    phi_12197_ = (_e3998.x >= _e3998.z);
                                }
                                let _e4005 = phi_12197_;
                                if _e4005 {
                                    phi_26340_ = select(1i, 0i, (_e3997.x > 0f));
                                    phi_26338_ = _e3998.x;
                                } else {
                                    let _e4010 = (_e3998.y >= _e3998.z);
                                    if _e4010 {
                                        phi_26341_ = select(3i, 2i, (_e3997.y > 0f));
                                    } else {
                                        phi_26341_ = select(5i, 4i, (_e3997.z > 0f));
                                    }
                                    let _e4018 = phi_26341_;
                                    phi_26340_ = _e4018;
                                    phi_26338_ = select(_e3998.z, _e3998.y, _e4010);
                                }
                                let _e4021 = phi_26340_;
                                let _e4023 = phi_26338_;
                                if (_e4023 <= 0f) {
                                    phi_26374_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4026 = local_18[_e4021];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4029 = local_19[_e4021];
                                let _e4034 = global.member_24[2u];
                                let _e4037 = (vec2<f32>(dot(_e3997, _e4026), dot(_e3997, _e4029)) / vec2((_e4023 * _e4034)));
                                let _e4041 = (_e3979.z + (_e3979.w / _e4023));
                                if (_e4041 > 1f) {
                                    phi_26374_ = 1f;
                                    break;
                                }
                                let _e4056 = global.member_24;
                                let _e4057 = _e4056.xy;
                                let _e4059 = (_e3979.xy + (vec2<f32>(f32((_e4021 - (i32(floor((f32(_e4021) / f32(3i)))) * 3i))), f32((_e4021 / 3i))) * _e4057));
                                let _e4069 = global.member_25[3u];
                                let _e4071 = (_e4059 + (vec2<f32>((0.5f + (0.5f * _e4037.x)), (0.5f - (0.5f * _e4037.y))) * _e4057));
                                let _e4073 = global.member_22;
                                let _e4074 = _e4073.xy;
                                let _e4075 = (_e4074 * 0.5f);
                                let _e4076 = (_e4059 + _e4075);
                                let _e4078 = ((_e4059 + _e4057) - _e4075);
                                let _e4083 = vec4<f32>(_e4076.x, _e4076.y, _e4078.x, _e4078.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4087 = global.member_25[2u];
                                        let _e4088 = i32(_e4087);
                                        if (_e4088 > 0i) {
                                            let _e4093 = global.member_10[3u];
                                            let _e4101 = (fract((52.982918f * fract(dot((_e3608 + vec2((5.588238f * _e4093))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26357_ = vec2<f32>(cos(_e4101), sin(_e4101));
                                            phi_26355_ = 0f;
                                            phi_26354_ = 0f;
                                            phi_26353_ = 0i;
                                            loop {
                                                let _e4108 = phi_26357_;
                                                let _e4110 = phi_26355_;
                                                let _e4112 = phi_26354_;
                                                let _e4114 = phi_26353_;
                                                local_59 = _e4112;
                                                local_60 = _e4110;
                                                if (_e4114 < _e4088) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4118 = ((f32(_e4114) + 0.5f) * (1f / f32(_e4088)));
                                                    let _e4122 = (1f - (0.5f * _e4118));
                                                    let _e4127 = clamp((_e4071 + ((_e4108 * sqrt(_e4118)) * (_e4074 * _e4069))), _e4083.xy, _e4083.zw);
                                                    let _e4132 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4127.x, _e4127.y, _e4041).xy, _e4041);
                                                    phi_26357_ = vec2<f32>(((_e4108.x * -0.7373688f) - (_e4108.y * 0.6754903f)), ((_e4108.x * 0.6754903f) + (_e4108.y * -0.7373688f)));
                                                    phi_26355_ = (_e4110 + _e4122);
                                                    phi_26354_ = (_e4112 + (_e4122 * _e4132));
                                                    phi_26353_ = (_e4114 + 1i);
                                                }
                                            }
                                            let _e4147 = local_59;
                                            let _e4149 = local_60;
                                            phi_26356_ = (_e4147 / _e4149);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4154 = global.member_22[2u];
                                                let _e4155 = i32(_e4154);
                                                if (_e4155 <= 0i) {
                                                    let _e4159 = clamp(_e4071, _e4083.xy, _e4083.zw);
                                                    let _e4164 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4159.x, _e4159.y, _e4041).xy, _e4041);
                                                    phi_26352_ = _e4164;
                                                    break;
                                                }
                                                let _e4166 = ((_e4071 / _e4074) + vec2<f32>(0.5f, 0.5f));
                                                let _e4167 = floor(_e4166);
                                                let _e4168 = (_e4166 - _e4167);
                                                let _e4170 = (_e4155 == 1i);
                                                if _e4170 {
                                                    let _e4171 = (_e4168 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4171);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4171);
                                                    let _e4177 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4168) / _e4177) - vec2<f32>(1f, 1f));
                                                    let _e4181 = local_14[1i];
                                                    local_15[1i] = ((_e4168 / _e4181) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4185 = (_e4168 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4185);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4185);
                                                    let _e4193 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4168 * 2f)) / _e4193) - vec2<f32>(2f, 2f));
                                                    let _e4198 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4168) / _e4198);
                                                    let _e4201 = local_14[2i];
                                                    local_15[2i] = ((_e4168 / _e4201) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4206 = select(3i, 2i, _e4170);
                                                phi_26345_ = 0f;
                                                phi_26342_ = 0i;
                                                loop {
                                                    let _e4208 = phi_26345_;
                                                    let _e4210 = phi_26342_;
                                                    local_61 = _e4208;
                                                    if (_e4210 < _e4206) {
                                                        phi_26351_ = _e4208;
                                                        phi_26348_ = 0i;
                                                        loop {
                                                            let _e4213 = phi_26351_;
                                                            let _e4215 = phi_26348_;
                                                            local_83 = _e4213;
                                                            if (_e4215 < _e4206) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4219 = local_15[_e4215][0u];
                                                                let _e4222 = local_15[_e4210][1u];
                                                                let _e4228 = clamp((_e4074 * ((_e4167 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4219, _e4222))), _e4083.xy, _e4083.zw);
                                                                let _e4231 = local_14[_e4215][0u];
                                                                let _e4234 = local_14[_e4210][1u];
                                                                let _e4240 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4228.x, _e4228.y, _e4041).xy, _e4041);
                                                                phi_26351_ = (_e4213 + ((_e4231 * _e4234) * _e4240));
                                                                phi_26348_ = (_e4215 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9128 = local_83;
                                                        phi_26345_ = _e9128;
                                                        phi_26342_ = (_e4210 + 1i);
                                                    }
                                                }
                                                let _e4246 = local_61;
                                                phi_26352_ = (_e4246 * select(0.0069444445f, 0.0625f, _e4170));
                                                break;
                                            }
                                        }
                                        let _e4249 = phi_26352_;
                                        phi_26356_ = _e4249;
                                        break;
                                    }
                                }
                                let _e4251 = phi_26356_;
                                phi_26374_ = _e4251;
                                break;
                            }
                        }
                        let _e4253 = phi_26374_;
                        phi_26437_ = (_e3712 * _e4253);
                    }
                    let _e4256 = phi_26437_;
                    let _e4257 = dot(_e1277, _e3691);
                    local_81 = (_e3659 + (((_e2048 * max(_e4257, 0f)) * _e4256) + (_e4256 * ((pow(max(dot(_e1277, normalize((_e3691 + _e1287))), 0f), _e2151) * _e2155) * step(0f, _e4257)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9095 = local_81;
                    phi_26192_ = _e9095;
                    phi_26188_ = (_e3661 + bitcast<u32>(1i));
                }
            }
            let _e9139 = local_84;
            phi_26190_ = _e9139;
        }
        let _e4275 = phi_26190_;
        phi_26189_ = _e4275;
    } else {
        if _e312 {
            phi_25251_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e4280 = textureSampleGrad(global_30, global_7, _e460, _e458.xy, _e458.zw);
                phi_25251_ = (_e4280 * _e462.x);
            }
            let _e4283 = phi_25251_;
            phi_25265_ = _e4283;
            if (_e462.y > 0f) {
                let _e4288 = textureSampleGrad(global_30, global_7, _e456, _e454.xy, _e454.zw);
                phi_25265_ = (_e4283 + (_e4288 * _e462.y));
            }
            let _e4292 = phi_25265_;
            phi_25266_ = _e4292;
            if (_e462.z > 0f) {
                let _e4297 = textureSampleGrad(global_30, global_7, _e452, _e450.xy, _e450.zw);
                phi_25266_ = (_e4292 + (_e4297 * _e462.z));
            }
            let _e4301 = phi_25266_;
            phi_25267_ = _e4301;
        } else {
            let _e4302 = textureSample(global_30, global_7, _e308);
            phi_25267_ = _e4302;
        }
        let _e4304 = phi_25267_;
        let _e4307 = global_10.member_4[0u];
        let _e4310 = clamp((_e4307 * _e4304.z), 0f, 1f);
        let _e4313 = global_10.member_4[1u];
        let _e4316 = clamp((_e4313 * _e4304.y), 0.045f, 1f);
        phi_25432_ = _e4310;
        phi_25414_ = _e4316;
        if (_e903 > 0f) {
            phi_25432_ = mix(_e4310, _e901.y, _e903);
            phi_25414_ = mix(_e4316, max(_e901.x, 0.045f), _e903);
        }
        let _e4324 = phi_25432_;
        let _e4326 = phi_25414_;
        let _e4327 = (_e4326 * _e4326);
        let _e4329 = (_e2048 * (1f - _e4324));
        let _e4331 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2048, vec3(_e4324));
        let _e4332 = (_e1268 > 0f);
        phi_25487_ = _e1277;
        if _e4332 {
            let _e4333 = dpdx(_e1285);
            let _e4334 = dpdy(_e1285);
            let _e4335 = cross(_e4333, _e4334);
            phi_25488_ = _e1277;
            if (dot(_e4335, _e4335) > 0.00000000000000000001f) {
                phi_25488_ = normalize(((normalize(_e4335) * select(1f, -1f, (dot(_e4335, _e1287) < 0f))) + (_e1277 - _e907)));
            }
            let _e4347 = phi_25488_;
            phi_25487_ = _e4347;
        }
        let _e4349 = phi_25487_;
        let _e4351 = max(dot(_e4349, _e1287), 0.0001f);
        let _e4354 = dot(_e4349, _e1281);
        let _e4355 = clamp(_e4354, 0f, 1f);
        let _e4357 = clamp(dot(_e4349, _e1289), 0f, 1f);
        let _e4359 = clamp(dot(_e1287, _e1289), 0f, 1f);
        phi_25492_ = _e4351;
        phi_25491_ = _e4359;
        if _e4332 {
            phi_25492_ = max(_e4351, 0.5f);
            phi_25491_ = max(_e4359, 0.5f);
        }
        let _e4363 = phi_25492_;
        let _e4365 = phi_25491_;
        let _e4368 = (vec3<f32>(1f, 1f, 1f) - _e4331);
        let _e4370 = (_e4331 + (_e4368 * pow((1f - _e4365), 5f)));
        let _e4371 = (_e4327 * _e4327);
        let _e4373 = (_e4371 - 1f);
        let _e4375 = (((_e4357 * _e4357) * _e4373) + 1f);
        let _e4380 = (1f - _e4371);
        let _e4383 = sqrt((((_e4363 * _e4363) * _e4380) + _e4371));
        let _e4402 = ((((((vec3<f32>(1f, 1f, 1f) - _e4370) * _e4329) * clamp(dot(_e1277, _e1281), 0f, 1f)) + (((_e4370 * ((_e4371 / ((3.1415927f * _e4375) * _e4375)) * (0.5f / max(((_e4355 * _e4383) + (_e4363 * sqrt((((_e4355 * _e4355) * _e4380) + _e4371)))), 0.00001f)))) * 3.1415927f) * _e4355)) * _e2055) * _e2046);
        phi_25620_ = _e4402;
        if _e4332 {
            phi_25620_ = (_e4402 + (((((_e4329 * _e2055) * _e2046) * _e1268) * clamp(-(_e4354), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1287), _e1281), 0f, 1f), 3f)))));
        }
        let _e4418 = phi_25620_;
        let _e4421 = global.member_29[0u];
        let _e4422 = (_e4421 > 0.5f);
        if _e4422 {
            let _e4427 = textureSample(global_8, global_9, (((vec2<f32>(_e4363, _e4326) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4430 = global.member_29;
            let _e4437 = ((_e4430.z * _e1277.x) - (_e4430.w * _e1277.z));
            let _e4441 = ((_e4430.w * _e1277.x) + (_e4430.z * _e1277.z));
            let _e4445 = (1.092548f * _e4437);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e4441), (0.488603f * _e4437), (_e4445 * _e1277.y), ((1.092548f * _e1277.y) * _e4441), (0.315392f * (((3f * _e4441) * _e4441) - 1f)), (_e4445 * _e4441), (0.546274f * ((_e4437 * _e4437) - (_e1277.y * _e1277.y))));
            phi_25524_ = vec3<f32>(0f, 0f, 0f);
            phi_25523_ = 0i;
            loop {
                let _e4460 = phi_25524_;
                let _e4462 = phi_25523_;
                local_62 = _e4460;
                if (_e4462 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4466 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e4462, 0i)), 0i);
                    let _e4469 = local_13[_e4462];
                    phi_25524_ = (_e4460 + (_e4466.xyz * _e4469));
                    phi_25523_ = (_e4462 + 1i);
                }
            }
            let _e4474 = local_62;
            let _e4478 = global.member_29[1u];
            let _e4481 = reflect(-(_e1287), _e4349);
            let _e4498 = vec2<f32>(((atan2(((_e4430.z * _e4481.x) - (_e4430.w * _e4481.z)), -(((_e4430.w * _e4481.x) + (_e4430.z * _e4481.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4481.y, -1f, 1f)) * 0.31830987f));
            let _e4499 = (_e4326 * 5f);
            let _e4501 = min(i32(_e4499), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4503 = local_11[_e4501];
            let _e4507 = ((_e4498 * vec2<f32>(_e4503.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4508 = floor(_e4507);
            let _e4509 = (_e4507 - _e4508);
            let _e4511 = i32(_e4508.x);
            let _e4513 = i32(_e4508.y);
            phi_25527_ = _e4511;
            if (_e4511 < 0i) {
                phi_25527_ = (_e4511 + _e4503.z);
            }
            let _e4518 = phi_25527_;
            phi_25528_ = _e4518;
            if (_e4518 >= _e4503.z) {
                phi_25528_ = (_e4518 - _e4503.z);
            }
            let _e4523 = phi_25528_;
            let _e4524 = (_e4523 + 1i);
            let _e4526 = select(_e4524, 0i, (_e4524 == _e4503.z));
            let _e4530 = min((_e4513 + 1i), (_e4503.w - 1i));
            let _e4531 = max(_e4513, 0i);
            let _e4532 = _e4503.xy;
            let _e4535 = textureLoad(global_6, (_e4532 + vec2<i32>(_e4523, _e4531)), 0i);
            let _e4539 = textureLoad(global_6, (_e4532 + vec2<i32>(_e4526, _e4531)), 0i);
            let _e4543 = textureLoad(global_6, (_e4532 + vec2<i32>(_e4523, _e4530)), 0i);
            let _e4547 = textureLoad(global_6, (_e4532 + vec2<i32>(_e4526, _e4530)), 0i);
            let _e4550 = vec3(_e4509.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4558 = local_12[(_e4501 + 1i)];
            let _e4562 = ((_e4498 * vec2<f32>(_e4558.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4563 = floor(_e4562);
            let _e4564 = (_e4562 - _e4563);
            let _e4566 = i32(_e4563.x);
            let _e4568 = i32(_e4563.y);
            phi_25534_ = _e4566;
            if (_e4566 < 0i) {
                phi_25534_ = (_e4566 + _e4558.z);
            }
            let _e4573 = phi_25534_;
            phi_25535_ = _e4573;
            if (_e4573 >= _e4558.z) {
                phi_25535_ = (_e4573 - _e4558.z);
            }
            let _e4578 = phi_25535_;
            let _e4579 = (_e4578 + 1i);
            let _e4581 = select(_e4579, 0i, (_e4579 == _e4558.z));
            let _e4585 = min((_e4568 + 1i), (_e4558.w - 1i));
            let _e4586 = max(_e4568, 0i);
            let _e4587 = _e4558.xy;
            let _e4590 = textureLoad(global_6, (_e4587 + vec2<i32>(_e4578, _e4586)), 0i);
            let _e4594 = textureLoad(global_6, (_e4587 + vec2<i32>(_e4581, _e4586)), 0i);
            let _e4598 = textureLoad(global_6, (_e4587 + vec2<i32>(_e4578, _e4585)), 0i);
            let _e4602 = textureLoad(global_6, (_e4587 + vec2<i32>(_e4581, _e4585)), 0i);
            let _e4605 = vec3(_e4564.x);
            phi_25578_ = (max(_e4474, vec3<f32>(0f, 0f, 0f)) * _e4478);
            phi_25566_ = _e4427.xy;
            phi_25542_ = (mix(mix(mix(_e4535.xyz, _e4539.xyz, _e4550), mix(_e4543.xyz, _e4547.xyz, _e4550), vec3(_e4509.y)), mix(mix(_e4590.xyz, _e4594.xyz, _e4605), mix(_e4598.xyz, _e4602.xyz, _e4605), vec3(_e4564.y)), vec3((_e4499 - f32(_e4501)))) * _e4478);
        } else {
            let _e4617 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4326) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4630 = global.member_9;
            let _e4631 = _e4630.xyz;
            let _e4633 = global.member_8;
            let _e4634 = _e4633.xyz;
            let _e4642 = global.member_8[3u];
            let _e4643 = (mix(_e4631, _e4634, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e4642);
            phi_25578_ = _e4643;
            phi_25566_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4617.x * _e4617.x), exp2((-9.28f * _e4363))) * _e4617.x) + _e4617.y)) + _e4617.zw);
            phi_25542_ = mix((mix(_e4631, _e4634, vec3(((reflect(-(_e1287), _e4349).y * 0.5f) + 0.5f))) * _e4642), _e4643, vec3(_e4326));
        }
        let _e4655 = phi_25578_;
        let _e4657 = phi_25566_;
        let _e4659 = phi_25542_;
        phi_5309_ = _e2056;
        if _e2056 {
            let _e4662 = global.member_33[2u];
            phi_5309_ = (_e4662 > 0.5f);
        }
        let _e4665 = phi_5309_;
        phi_25587_ = _e4659;
        if _e4665 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4668 = global.member_31;
                    let _e4669 = _e4668.xyz;
                    let _e4672 = global.member_33[0u];
                    let _e4677 = global.member_31[3u];
                    let _e4686 = global.member_32[1u];
                    let _e4692 = global.member_32[0u];
                    let _e4695 = (((_e4692 * (1f - smoothstep((_e4672 * 0.5f), _e4672, abs((dot(_e4669, _e1285) - _e4677))))) * smoothstep(0.5f, 0.9f, dot(_e1292, _e4669))) * (1f - smoothstep((_e4686 * 0.5f), _e4686, _e4326)));
                    if (_e4695 <= 0f) {
                        phi_25563_ = _e4659;
                        break;
                    }
                    let _e4702 = global.member_32[3u];
                    let _e4704 = (_e1285 + ((_e1277 - (_e4669 * dot(_e1277, _e4669))) * _e4702));
                    let _e4706 = global.member_30;
                    let _e4711 = (_e4706 * vec4<f32>(_e4704.x, _e4704.y, _e4704.z, 1f));
                    let _e4723 = global.member_32[2u];
                    phi_25562_ = 0f;
                    phi_25561_ = vec3<f32>(0f, 0f, 0f);
                    phi_25560_ = 0i;
                    loop {
                        let _e4726 = phi_25562_;
                        let _e4728 = phi_25561_;
                        let _e4730 = phi_25560_;
                        local_63 = _e4728;
                        local_64 = _e4726;
                        if (_e4730 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4732 = f32(_e4730);
                            let _e4737 = (_e4732 * 2.3999631f);
                            let _e4741 = global.member_33[1u];
                            let _e4746 = ((((vec2<f32>(_e4711.x, -(_e4711.y)) / vec2(_e4711.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4737) * _e4741), sin(_e4737)) * (sqrt(((_e4732 + 0.5f) * 0.083333336f)) * (_e4723 * _e4326))));
                            let _e4748 = min(_e4746, (vec2<f32>(1f, 1f) - _e4746));
                            let _e4752 = smoothstep(0f, 0.04f, min(_e4748.x, _e4748.y));
                            let _e4754 = textureSampleLevel(global_24, global_7, clamp(_e4746, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4755 = _e4754.xyz;
                            phi_25562_ = (_e4726 + (_e4754.w * _e4752));
                            phi_25561_ = (_e4728 + ((_e4755 / (vec3<f32>(1f, 1f, 1f) - min(_e4755, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4752));
                            phi_25560_ = (_e4730 + 1i);
                        }
                    }
                    let _e4766 = local_63;
                    let _e4769 = local_64;
                    phi_25563_ = mix(_e4659, ((_e4766 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4659 * (1f - (_e4769 * 0.083333336f)))), vec3(_e4695));
                    break;
                }
            }
            let _e4777 = phi_25563_;
            phi_25587_ = _e4777;
        }
        let _e4779 = phi_25587_;
        let _e4784 = ((_e4331 * _e4657.x) + vec3(_e4657.y));
        let _e4786 = ((vec3<f32>(1f, 1f, 1f) - _e4784) * _e4329);
        let _e4791 = (_e4418 + (((_e4786 * _e4655) + (_e4784 * _e4779)) * _e2142));
        let _e4794 = global.member_34[0u];
        let _e4797 = global.member_34[1u];
        phi_26115_ = _e4791;
        if ((_e4794 + _e4797) > 0.5f) {
            if (_e4797 > 0.5f) {
                phi_25627_ = _e4655;
                phi_25626_ = 0i;
                loop {
                    let _e4804 = phi_25627_;
                    let _e4806 = phi_25626_;
                    local_85 = _e4804;
                    if (_e4806 < i32(_e4797)) {
                        let _e4809 = (8i * (i32(_e4794) + _e4806));
                        let _e4813 = global_5.member[(_e4809 + 3i)];
                        let _e4814 = bitcast<vec4<f32>>(_e4813);
                        let _e4817 = global_5.member[_e4809];
                        let _e4818 = bitcast<vec4<f32>>(_e4817);
                        let _e4822 = global_5.member[(_e4809 + 1i)];
                        let _e4823 = bitcast<vec4<f32>>(_e4822);
                        let _e4827 = global_5.member[(_e4809 + 2i)];
                        let _e4828 = bitcast<vec4<f32>>(_e4827);
                        let _e4829 = _e4818.xyz;
                        let _e4833 = _e4823.xyz;
                        let _e4837 = _e4828.xyz;
                        let _e4841 = vec3<f32>((dot(_e4829, _e1285) + _e4818.w), (dot(_e4833, _e1285) + _e4823.w), (dot(_e4837, _e1285) + _e4828.w));
                        let _e4842 = _e4814.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4846 = (_e4842 - abs(_e4841));
                                let _e4851 = min(_e4846.x, min(_e4846.y, _e4846.z));
                                if (_e4851 <= 0f) {
                                    phi_26157_ = 0f;
                                    break;
                                }
                                if (_e4814.w <= 0f) {
                                    phi_26157_ = 1f;
                                    break;
                                }
                                let _e4855 = min((_e4851 / _e4814.w), 1f);
                                phi_26157_ = ((_e4855 * _e4855) * (3f - (2f * _e4855)));
                                break;
                            }
                        }
                        let _e4861 = phi_26157_;
                        if (_e4861 <= 0f) {
                            phi_26493_ = _e4804;
                            continue;
                        }
                        let _e4866 = global_5.member[(_e4809 + 4i)];
                        let _e4868 = bitcast<vec4<f32>>(_e4866).xyz;
                        let _e4872 = global_5.member[(_e4809 + 5i)];
                        let _e4873 = bitcast<vec4<f32>>(_e4872);
                        let _e4878 = global_5.member[(_e4809 + 6i)][0u];
                        let _e4879 = bitcast<i32>(_e4878);
                        let _e4880 = dot(_e4829, _e1277);
                        let _e4881 = dot(_e4833, _e1277);
                        let _e4882 = dot(_e4837, _e1277);
                        let _e4883 = vec3<f32>(_e4880, _e4881, _e4882);
                        let _e4889 = ((_e1285 + (_e1277 * _e4873.x)) + (_e1287 * _e4873.y));
                        let _e4904 = clamp(((((vec3<f32>((dot(_e4829, _e4889) + _e4818.w), (dot(_e4833, _e4889) + _e4823.w), (dot(_e4837, _e4889) + _e4828.w)) + _e4842) / max((_e4842 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4868) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4868 - vec3<f32>(1f, 1f, 1f)));
                        let _e4905 = vec3<i32>(_e4868);
                        let _e4909 = min(vec3<i32>(_e4904), max((_e4905 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4911 = (_e4904 - vec3<f32>(_e4909));
                        let _e4912 = (0.488603f * _e4881);
                        let _e4913 = (0.488603f * _e4882);
                        let _e4914 = (0.488603f * _e4880);
                        let _e4915 = (1.092548f * _e4880);
                        let _e4916 = (_e4915 * _e4881);
                        let _e4918 = ((1.092548f * _e4881) * _e4882);
                        let _e4922 = (0.315392f * (((3f * _e4882) * _e4882) - 1f));
                        let _e4923 = (_e4915 * _e4882);
                        let _e4927 = (0.546274f * ((_e4880 * _e4880) - (_e4881 * _e4881)));
                        let _e4928 = (_e4905 - vec3<i32>(1i, 1i, 1i));
                        let _e4929 = min(_e4909, _e4928);
                        let _e4940 = (_e4879 + ((_e4929.x + (_e4905.x * (_e4929.y + (_e4905.y * _e4929.z)))) * 4i));
                        let _e4941 = (vec3<f32>(1f, 1f, 1f) - _e4911);
                        let _e4948 = ((((((vec3<f32>(_e4929) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4868) * _e4842) * 2f) - _e4842) - _e4841);
                        let _e4954 = (dot((_e4948 * inverseSqrt(max(dot(_e4948, _e4948), 0.0000000001f))), _e4883) + 1f);
                        let _e4957 = (_e4941.x * _e4941.y);
                        let _e4964 = (_e4940 + 3i);
                        let _e4968 = global_5.member[_e4964][1u];
                        let _e4973 = (((_e4957 * _e4941.z) * ((0.25f * (_e4954 * _e4954)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4968).y > 0.5f)));
                        let _e4976 = global_5.member[_e4940];
                        let _e4980 = global_5.member[(_e4940 + 1i)];
                        let _e4984 = global_5.member[(_e4940 + 2i)];
                        let _e4987 = global_5.member[_e4964];
                        let _e4989 = unpack2x16float(_e4976.x);
                        let _e4991 = unpack2x16float(_e4976.y);
                        let _e4993 = unpack2x16float(_e4976.z);
                        let _e4995 = unpack2x16float(_e4976.w);
                        let _e4997 = unpack2x16float(_e4980.x);
                        let _e4999 = unpack2x16float(_e4980.y);
                        let _e5001 = unpack2x16float(_e4980.z);
                        let _e5003 = unpack2x16float(_e4980.w);
                        let _e5005 = unpack2x16float(_e4984.x);
                        let _e5007 = unpack2x16float(_e4984.y);
                        let _e5009 = unpack2x16float(_e4984.z);
                        let _e5011 = unpack2x16float(_e4984.w);
                        let _e5013 = unpack2x16float(_e4987.x);
                        let _e5069 = ((((((((((vec3<f32>(_e4989.x, _e4989.y, _e4991.x) * 0.282095f) + (vec3<f32>(_e4991.y, _e4993.x, _e4993.y) * _e4912)) + (vec3<f32>(_e4995.x, _e4995.y, _e4997.x) * _e4913)) + (vec3<f32>(_e4997.y, _e4999.x, _e4999.y) * _e4914)) + (vec3<f32>(_e5001.x, _e5001.y, _e5003.x) * _e4916)) + (vec3<f32>(_e5003.y, _e5005.x, _e5005.y) * _e4918)) + (vec3<f32>(_e5007.x, _e5007.y, _e5009.x) * _e4922)) + (vec3<f32>(_e5009.y, _e5011.x, _e5011.y) * _e4923)) + (vec3<f32>(_e5013.x, _e5013.y, unpack2x16float(_e4987.y).x) * _e4927)) * _e4973);
                        let _e5075 = min((_e4909 + vec3<i32>(1i, 0i, 0i)), _e4928);
                        let _e5084 = (_e4879 + ((_e5075.x + (_e4905.x * (_e5075.y + (_e4905.y * _e5075.z)))) * 4i));
                        let _e5091 = ((((((vec3<f32>(_e5075) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4868) * _e4842) * 2f) - _e4842) - _e4841);
                        let _e5097 = (dot((_e5091 * inverseSqrt(max(dot(_e5091, _e5091), 0.0000000001f))), _e4883) + 1f);
                        let _e5099 = (_e4911.x * _e4941.y);
                        let _e5105 = (_e5084 + 3i);
                        let _e5109 = global_5.member[_e5105][1u];
                        let _e5114 = (((_e5099 * _e4941.z) * ((0.25f * (_e5097 * _e5097)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5109).y > 0.5f)));
                        let _e5117 = global_5.member[_e5084];
                        let _e5121 = global_5.member[(_e5084 + 1i)];
                        let _e5125 = global_5.member[(_e5084 + 2i)];
                        let _e5128 = global_5.member[_e5105];
                        let _e5130 = unpack2x16float(_e5117.x);
                        let _e5132 = unpack2x16float(_e5117.y);
                        let _e5134 = unpack2x16float(_e5117.z);
                        let _e5136 = unpack2x16float(_e5117.w);
                        let _e5138 = unpack2x16float(_e5121.x);
                        let _e5140 = unpack2x16float(_e5121.y);
                        let _e5142 = unpack2x16float(_e5121.z);
                        let _e5144 = unpack2x16float(_e5121.w);
                        let _e5146 = unpack2x16float(_e5125.x);
                        let _e5148 = unpack2x16float(_e5125.y);
                        let _e5150 = unpack2x16float(_e5125.z);
                        let _e5152 = unpack2x16float(_e5125.w);
                        let _e5154 = unpack2x16float(_e5128.x);
                        let _e5210 = ((((((((((vec3<f32>(_e5130.x, _e5130.y, _e5132.x) * 0.282095f) + (vec3<f32>(_e5132.y, _e5134.x, _e5134.y) * _e4912)) + (vec3<f32>(_e5136.x, _e5136.y, _e5138.x) * _e4913)) + (vec3<f32>(_e5138.y, _e5140.x, _e5140.y) * _e4914)) + (vec3<f32>(_e5142.x, _e5142.y, _e5144.x) * _e4916)) + (vec3<f32>(_e5144.y, _e5146.x, _e5146.y) * _e4918)) + (vec3<f32>(_e5148.x, _e5148.y, _e5150.x) * _e4922)) + (vec3<f32>(_e5150.y, _e5152.x, _e5152.y) * _e4923)) + (vec3<f32>(_e5154.x, _e5154.y, unpack2x16float(_e5128.y).x) * _e4927)) * _e5114);
                        let _e5217 = min((_e4909 + vec3<i32>(0i, 1i, 0i)), _e4928);
                        let _e5226 = (_e4879 + ((_e5217.x + (_e4905.x * (_e5217.y + (_e4905.y * _e5217.z)))) * 4i));
                        let _e5233 = ((((((vec3<f32>(_e5217) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4868) * _e4842) * 2f) - _e4842) - _e4841);
                        let _e5239 = (dot((_e5233 * inverseSqrt(max(dot(_e5233, _e5233), 0.0000000001f))), _e4883) + 1f);
                        let _e5241 = (_e4941.x * _e4911.y);
                        let _e5247 = (_e5226 + 3i);
                        let _e5251 = global_5.member[_e5247][1u];
                        let _e5256 = (((_e5241 * _e4941.z) * ((0.25f * (_e5239 * _e5239)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5251).y > 0.5f)));
                        let _e5259 = global_5.member[_e5226];
                        let _e5263 = global_5.member[(_e5226 + 1i)];
                        let _e5267 = global_5.member[(_e5226 + 2i)];
                        let _e5270 = global_5.member[_e5247];
                        let _e5272 = unpack2x16float(_e5259.x);
                        let _e5274 = unpack2x16float(_e5259.y);
                        let _e5276 = unpack2x16float(_e5259.z);
                        let _e5278 = unpack2x16float(_e5259.w);
                        let _e5280 = unpack2x16float(_e5263.x);
                        let _e5282 = unpack2x16float(_e5263.y);
                        let _e5284 = unpack2x16float(_e5263.z);
                        let _e5286 = unpack2x16float(_e5263.w);
                        let _e5288 = unpack2x16float(_e5267.x);
                        let _e5290 = unpack2x16float(_e5267.y);
                        let _e5292 = unpack2x16float(_e5267.z);
                        let _e5294 = unpack2x16float(_e5267.w);
                        let _e5296 = unpack2x16float(_e5270.x);
                        let _e5352 = ((((((((((vec3<f32>(_e5272.x, _e5272.y, _e5274.x) * 0.282095f) + (vec3<f32>(_e5274.y, _e5276.x, _e5276.y) * _e4912)) + (vec3<f32>(_e5278.x, _e5278.y, _e5280.x) * _e4913)) + (vec3<f32>(_e5280.y, _e5282.x, _e5282.y) * _e4914)) + (vec3<f32>(_e5284.x, _e5284.y, _e5286.x) * _e4916)) + (vec3<f32>(_e5286.y, _e5288.x, _e5288.y) * _e4918)) + (vec3<f32>(_e5290.x, _e5290.y, _e5292.x) * _e4922)) + (vec3<f32>(_e5292.y, _e5294.x, _e5294.y) * _e4923)) + (vec3<f32>(_e5296.x, _e5296.y, unpack2x16float(_e5270.y).x) * _e4927)) * _e5256);
                        let _e5359 = min((_e4909 + vec3<i32>(1i, 1i, 0i)), _e4928);
                        let _e5368 = (_e4879 + ((_e5359.x + (_e4905.x * (_e5359.y + (_e4905.y * _e5359.z)))) * 4i));
                        let _e5375 = ((((((vec3<f32>(_e5359) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4868) * _e4842) * 2f) - _e4842) - _e4841);
                        let _e5381 = (dot((_e5375 * inverseSqrt(max(dot(_e5375, _e5375), 0.0000000001f))), _e4883) + 1f);
                        let _e5382 = (_e4911.x * _e4911.y);
                        let _e5388 = (_e5368 + 3i);
                        let _e5392 = global_5.member[_e5388][1u];
                        let _e5397 = (((_e5382 * _e4941.z) * ((0.25f * (_e5381 * _e5381)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5392).y > 0.5f)));
                        let _e5400 = global_5.member[_e5368];
                        let _e5404 = global_5.member[(_e5368 + 1i)];
                        let _e5408 = global_5.member[(_e5368 + 2i)];
                        let _e5411 = global_5.member[_e5388];
                        let _e5413 = unpack2x16float(_e5400.x);
                        let _e5415 = unpack2x16float(_e5400.y);
                        let _e5417 = unpack2x16float(_e5400.z);
                        let _e5419 = unpack2x16float(_e5400.w);
                        let _e5421 = unpack2x16float(_e5404.x);
                        let _e5423 = unpack2x16float(_e5404.y);
                        let _e5425 = unpack2x16float(_e5404.z);
                        let _e5427 = unpack2x16float(_e5404.w);
                        let _e5429 = unpack2x16float(_e5408.x);
                        let _e5431 = unpack2x16float(_e5408.y);
                        let _e5433 = unpack2x16float(_e5408.z);
                        let _e5435 = unpack2x16float(_e5408.w);
                        let _e5437 = unpack2x16float(_e5411.x);
                        let _e5493 = ((((((((((vec3<f32>(_e5413.x, _e5413.y, _e5415.x) * 0.282095f) + (vec3<f32>(_e5415.y, _e5417.x, _e5417.y) * _e4912)) + (vec3<f32>(_e5419.x, _e5419.y, _e5421.x) * _e4913)) + (vec3<f32>(_e5421.y, _e5423.x, _e5423.y) * _e4914)) + (vec3<f32>(_e5425.x, _e5425.y, _e5427.x) * _e4916)) + (vec3<f32>(_e5427.y, _e5429.x, _e5429.y) * _e4918)) + (vec3<f32>(_e5431.x, _e5431.y, _e5433.x) * _e4922)) + (vec3<f32>(_e5433.y, _e5435.x, _e5435.y) * _e4923)) + (vec3<f32>(_e5437.x, _e5437.y, unpack2x16float(_e5411.y).x) * _e4927)) * _e5397);
                        let _e5500 = min((_e4909 + vec3<i32>(0i, 0i, 1i)), _e4928);
                        let _e5509 = (_e4879 + ((_e5500.x + (_e4905.x * (_e5500.y + (_e4905.y * _e5500.z)))) * 4i));
                        let _e5516 = ((((((vec3<f32>(_e5500) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4868) * _e4842) * 2f) - _e4842) - _e4841);
                        let _e5522 = (dot((_e5516 * inverseSqrt(max(dot(_e5516, _e5516), 0.0000000001f))), _e4883) + 1f);
                        let _e5529 = (_e5509 + 3i);
                        let _e5533 = global_5.member[_e5529][1u];
                        let _e5538 = (((_e4957 * _e4911.z) * ((0.25f * (_e5522 * _e5522)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5533).y > 0.5f)));
                        let _e5541 = global_5.member[_e5509];
                        let _e5545 = global_5.member[(_e5509 + 1i)];
                        let _e5549 = global_5.member[(_e5509 + 2i)];
                        let _e5552 = global_5.member[_e5529];
                        let _e5554 = unpack2x16float(_e5541.x);
                        let _e5556 = unpack2x16float(_e5541.y);
                        let _e5558 = unpack2x16float(_e5541.z);
                        let _e5560 = unpack2x16float(_e5541.w);
                        let _e5562 = unpack2x16float(_e5545.x);
                        let _e5564 = unpack2x16float(_e5545.y);
                        let _e5566 = unpack2x16float(_e5545.z);
                        let _e5568 = unpack2x16float(_e5545.w);
                        let _e5570 = unpack2x16float(_e5549.x);
                        let _e5572 = unpack2x16float(_e5549.y);
                        let _e5574 = unpack2x16float(_e5549.z);
                        let _e5576 = unpack2x16float(_e5549.w);
                        let _e5578 = unpack2x16float(_e5552.x);
                        let _e5634 = ((((((((((vec3<f32>(_e5554.x, _e5554.y, _e5556.x) * 0.282095f) + (vec3<f32>(_e5556.y, _e5558.x, _e5558.y) * _e4912)) + (vec3<f32>(_e5560.x, _e5560.y, _e5562.x) * _e4913)) + (vec3<f32>(_e5562.y, _e5564.x, _e5564.y) * _e4914)) + (vec3<f32>(_e5566.x, _e5566.y, _e5568.x) * _e4916)) + (vec3<f32>(_e5568.y, _e5570.x, _e5570.y) * _e4918)) + (vec3<f32>(_e5572.x, _e5572.y, _e5574.x) * _e4922)) + (vec3<f32>(_e5574.y, _e5576.x, _e5576.y) * _e4923)) + (vec3<f32>(_e5578.x, _e5578.y, unpack2x16float(_e5552.y).x) * _e4927)) * _e5538);
                        let _e5641 = min((_e4909 + vec3<i32>(1i, 0i, 1i)), _e4928);
                        let _e5650 = (_e4879 + ((_e5641.x + (_e4905.x * (_e5641.y + (_e4905.y * _e5641.z)))) * 4i));
                        let _e5657 = ((((((vec3<f32>(_e5641) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4868) * _e4842) * 2f) - _e4842) - _e4841);
                        let _e5663 = (dot((_e5657 * inverseSqrt(max(dot(_e5657, _e5657), 0.0000000001f))), _e4883) + 1f);
                        let _e5669 = (_e5650 + 3i);
                        let _e5673 = global_5.member[_e5669][1u];
                        let _e5678 = (((_e5099 * _e4911.z) * ((0.25f * (_e5663 * _e5663)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5673).y > 0.5f)));
                        let _e5681 = global_5.member[_e5650];
                        let _e5685 = global_5.member[(_e5650 + 1i)];
                        let _e5689 = global_5.member[(_e5650 + 2i)];
                        let _e5692 = global_5.member[_e5669];
                        let _e5694 = unpack2x16float(_e5681.x);
                        let _e5696 = unpack2x16float(_e5681.y);
                        let _e5698 = unpack2x16float(_e5681.z);
                        let _e5700 = unpack2x16float(_e5681.w);
                        let _e5702 = unpack2x16float(_e5685.x);
                        let _e5704 = unpack2x16float(_e5685.y);
                        let _e5706 = unpack2x16float(_e5685.z);
                        let _e5708 = unpack2x16float(_e5685.w);
                        let _e5710 = unpack2x16float(_e5689.x);
                        let _e5712 = unpack2x16float(_e5689.y);
                        let _e5714 = unpack2x16float(_e5689.z);
                        let _e5716 = unpack2x16float(_e5689.w);
                        let _e5718 = unpack2x16float(_e5692.x);
                        let _e5774 = ((((((((((vec3<f32>(_e5694.x, _e5694.y, _e5696.x) * 0.282095f) + (vec3<f32>(_e5696.y, _e5698.x, _e5698.y) * _e4912)) + (vec3<f32>(_e5700.x, _e5700.y, _e5702.x) * _e4913)) + (vec3<f32>(_e5702.y, _e5704.x, _e5704.y) * _e4914)) + (vec3<f32>(_e5706.x, _e5706.y, _e5708.x) * _e4916)) + (vec3<f32>(_e5708.y, _e5710.x, _e5710.y) * _e4918)) + (vec3<f32>(_e5712.x, _e5712.y, _e5714.x) * _e4922)) + (vec3<f32>(_e5714.y, _e5716.x, _e5716.y) * _e4923)) + (vec3<f32>(_e5718.x, _e5718.y, unpack2x16float(_e5692.y).x) * _e4927)) * _e5678);
                        let _e5781 = min((_e4909 + vec3<i32>(0i, 1i, 1i)), _e4928);
                        let _e5790 = (_e4879 + ((_e5781.x + (_e4905.x * (_e5781.y + (_e4905.y * _e5781.z)))) * 4i));
                        let _e5797 = ((((((vec3<f32>(_e5781) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4868) * _e4842) * 2f) - _e4842) - _e4841);
                        let _e5803 = (dot((_e5797 * inverseSqrt(max(dot(_e5797, _e5797), 0.0000000001f))), _e4883) + 1f);
                        let _e5809 = (_e5790 + 3i);
                        let _e5813 = global_5.member[_e5809][1u];
                        let _e5818 = (((_e5241 * _e4911.z) * ((0.25f * (_e5803 * _e5803)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5813).y > 0.5f)));
                        let _e5821 = global_5.member[_e5790];
                        let _e5825 = global_5.member[(_e5790 + 1i)];
                        let _e5829 = global_5.member[(_e5790 + 2i)];
                        let _e5832 = global_5.member[_e5809];
                        let _e5834 = unpack2x16float(_e5821.x);
                        let _e5836 = unpack2x16float(_e5821.y);
                        let _e5838 = unpack2x16float(_e5821.z);
                        let _e5840 = unpack2x16float(_e5821.w);
                        let _e5842 = unpack2x16float(_e5825.x);
                        let _e5844 = unpack2x16float(_e5825.y);
                        let _e5846 = unpack2x16float(_e5825.z);
                        let _e5848 = unpack2x16float(_e5825.w);
                        let _e5850 = unpack2x16float(_e5829.x);
                        let _e5852 = unpack2x16float(_e5829.y);
                        let _e5854 = unpack2x16float(_e5829.z);
                        let _e5856 = unpack2x16float(_e5829.w);
                        let _e5858 = unpack2x16float(_e5832.x);
                        let _e5914 = ((((((((((vec3<f32>(_e5834.x, _e5834.y, _e5836.x) * 0.282095f) + (vec3<f32>(_e5836.y, _e5838.x, _e5838.y) * _e4912)) + (vec3<f32>(_e5840.x, _e5840.y, _e5842.x) * _e4913)) + (vec3<f32>(_e5842.y, _e5844.x, _e5844.y) * _e4914)) + (vec3<f32>(_e5846.x, _e5846.y, _e5848.x) * _e4916)) + (vec3<f32>(_e5848.y, _e5850.x, _e5850.y) * _e4918)) + (vec3<f32>(_e5852.x, _e5852.y, _e5854.x) * _e4922)) + (vec3<f32>(_e5854.y, _e5856.x, _e5856.y) * _e4923)) + (vec3<f32>(_e5858.x, _e5858.y, unpack2x16float(_e5832.y).x) * _e4927)) * _e5818);
                        let _e5921 = min((_e4909 + vec3<i32>(1i, 1i, 1i)), _e4928);
                        let _e5930 = (_e4879 + ((_e5921.x + (_e4905.x * (_e5921.y + (_e4905.y * _e5921.z)))) * 4i));
                        let _e5937 = ((((((vec3<f32>(_e5921) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4868) * _e4842) * 2f) - _e4842) - _e4841);
                        let _e5943 = (dot((_e5937 * inverseSqrt(max(dot(_e5937, _e5937), 0.0000000001f))), _e4883) + 1f);
                        let _e5949 = (_e5930 + 3i);
                        let _e5953 = global_5.member[_e5949][1u];
                        let _e5958 = (((_e5382 * _e4911.z) * ((0.25f * (_e5943 * _e5943)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5953).y > 0.5f)));
                        let _e5961 = global_5.member[_e5930];
                        let _e5965 = global_5.member[(_e5930 + 1i)];
                        let _e5969 = global_5.member[(_e5930 + 2i)];
                        let _e5972 = global_5.member[_e5949];
                        let _e5974 = unpack2x16float(_e5961.x);
                        let _e5976 = unpack2x16float(_e5961.y);
                        let _e5978 = unpack2x16float(_e5961.z);
                        let _e5980 = unpack2x16float(_e5961.w);
                        let _e5982 = unpack2x16float(_e5965.x);
                        let _e5984 = unpack2x16float(_e5965.y);
                        let _e5986 = unpack2x16float(_e5965.z);
                        let _e5988 = unpack2x16float(_e5965.w);
                        let _e5990 = unpack2x16float(_e5969.x);
                        let _e5992 = unpack2x16float(_e5969.y);
                        let _e5994 = unpack2x16float(_e5969.z);
                        let _e5996 = unpack2x16float(_e5969.w);
                        let _e5998 = unpack2x16float(_e5972.x);
                        let _e6054 = ((((((((((vec3<f32>(_e5974.x, _e5974.y, _e5976.x) * 0.282095f) + (vec3<f32>(_e5976.y, _e5978.x, _e5978.y) * _e4912)) + (vec3<f32>(_e5980.x, _e5980.y, _e5982.x) * _e4913)) + (vec3<f32>(_e5982.y, _e5984.x, _e5984.y) * _e4914)) + (vec3<f32>(_e5986.x, _e5986.y, _e5988.x) * _e4916)) + (vec3<f32>(_e5988.y, _e5990.x, _e5990.y) * _e4918)) + (vec3<f32>(_e5992.x, _e5992.y, _e5994.x) * _e4922)) + (vec3<f32>(_e5994.y, _e5996.x, _e5996.y) * _e4923)) + (vec3<f32>(_e5998.x, _e5998.y, unpack2x16float(_e5972.y).x) * _e4927)) * _e5958);
                        let _e6059 = (((((((vec4<f32>(_e5069.x, _e5069.y, _e5069.z, _e4973) + vec4<f32>(_e5210.x, _e5210.y, _e5210.z, _e5114)) + vec4<f32>(_e5352.x, _e5352.y, _e5352.z, _e5256)) + vec4<f32>(_e5493.x, _e5493.y, _e5493.z, _e5397)) + vec4<f32>(_e5634.x, _e5634.y, _e5634.z, _e5538)) + vec4<f32>(_e5774.x, _e5774.y, _e5774.z, _e5678)) + vec4<f32>(_e5914.x, _e5914.y, _e5914.z, _e5818)) + vec4<f32>(_e6054.x, _e6054.y, _e6054.z, _e5958));
                        phi_26494_ = _e4804;
                        if (_e6059.w > 0.00001f) {
                            phi_26494_ = mix(_e4804, ((max(_e6059.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6059.w)) * _e4873.z), vec3(_e4861));
                        }
                        let _e6071 = phi_26494_;
                        phi_26493_ = _e6071;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6073 = phi_26493_;
                        phi_25627_ = _e6073;
                        phi_25626_ = (_e4806 + 1i);
                    }
                }
                let _e9176 = local_85;
                phi_25628_ = _e9176;
            } else {
                phi_25628_ = _e4655;
            }
            let _e6076 = phi_25628_;
            phi_25856_ = _e4779;
            if (_e4794 > 0.5f) {
                if _e4422 {
                    let _e6079 = reflect(-(_e1287), _e4349);
                    let _e6081 = global.member_29;
                    let _e6100 = vec2<f32>(((atan2(((_e6081.z * _e6079.x) - (_e6081.w * _e6079.z)), -(((_e6081.w * _e6079.x) + (_e6081.z * _e6079.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6079.y, -1f, 1f)) * 0.31830987f));
                    let _e6101 = (_e4326 * 5f);
                    let _e6103 = min(i32(_e6101), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6105 = local_9[_e6103];
                    let _e6109 = ((_e6100 * vec2<f32>(_e6105.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6110 = floor(_e6109);
                    let _e6111 = (_e6109 - _e6110);
                    let _e6113 = i32(_e6110.x);
                    let _e6115 = i32(_e6110.y);
                    phi_25651_ = _e6113;
                    if (_e6113 < 0i) {
                        phi_25651_ = (_e6113 + _e6105.z);
                    }
                    let _e6120 = phi_25651_;
                    phi_25652_ = _e6120;
                    if (_e6120 >= _e6105.z) {
                        phi_25652_ = (_e6120 - _e6105.z);
                    }
                    let _e6125 = phi_25652_;
                    let _e6126 = (_e6125 + 1i);
                    let _e6128 = select(_e6126, 0i, (_e6126 == _e6105.z));
                    let _e6132 = min((_e6115 + 1i), (_e6105.w - 1i));
                    let _e6133 = max(_e6115, 0i);
                    let _e6134 = _e6105.xy;
                    let _e6137 = textureLoad(global_6, (_e6134 + vec2<i32>(_e6125, _e6133)), 0i);
                    let _e6141 = textureLoad(global_6, (_e6134 + vec2<i32>(_e6128, _e6133)), 0i);
                    let _e6145 = textureLoad(global_6, (_e6134 + vec2<i32>(_e6125, _e6132)), 0i);
                    let _e6149 = textureLoad(global_6, (_e6134 + vec2<i32>(_e6128, _e6132)), 0i);
                    let _e6152 = vec3(_e6111.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6160 = local_10[(_e6103 + 1i)];
                    let _e6164 = ((_e6100 * vec2<f32>(_e6160.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6165 = floor(_e6164);
                    let _e6166 = (_e6164 - _e6165);
                    let _e6168 = i32(_e6165.x);
                    let _e6170 = i32(_e6165.y);
                    phi_25658_ = _e6168;
                    if (_e6168 < 0i) {
                        phi_25658_ = (_e6168 + _e6160.z);
                    }
                    let _e6175 = phi_25658_;
                    phi_25659_ = _e6175;
                    if (_e6175 >= _e6160.z) {
                        phi_25659_ = (_e6175 - _e6160.z);
                    }
                    let _e6180 = phi_25659_;
                    let _e6181 = (_e6180 + 1i);
                    let _e6183 = select(_e6181, 0i, (_e6181 == _e6160.z));
                    let _e6187 = min((_e6170 + 1i), (_e6160.w - 1i));
                    let _e6188 = max(_e6170, 0i);
                    let _e6189 = _e6160.xy;
                    let _e6192 = textureLoad(global_6, (_e6189 + vec2<i32>(_e6180, _e6188)), 0i);
                    let _e6196 = textureLoad(global_6, (_e6189 + vec2<i32>(_e6183, _e6188)), 0i);
                    let _e6200 = textureLoad(global_6, (_e6189 + vec2<i32>(_e6180, _e6187)), 0i);
                    let _e6204 = textureLoad(global_6, (_e6189 + vec2<i32>(_e6183, _e6187)), 0i);
                    let _e6207 = vec3(_e6166.x);
                    let _e6219 = global.member_29[1u];
                    phi_25665_ = (mix(mix(mix(_e6137.xyz, _e6141.xyz, _e6152), mix(_e6145.xyz, _e6149.xyz, _e6152), vec3(_e6111.y)), mix(mix(_e6192.xyz, _e6196.xyz, _e6207), mix(_e6200.xyz, _e6204.xyz, _e6207), vec3(_e6166.y)), vec3((_e6101 - f32(_e6103)))) * _e6219);
                } else {
                    let _e6224 = global.member_9;
                    let _e6227 = global.member_8;
                    let _e6236 = global.member_8[3u];
                    phi_25665_ = mix((mix(_e6224.xyz, _e6227.xyz, vec3(((reflect(-(_e1287), _e4349).y * 0.5f) + 0.5f))) * _e6236), _e4655, vec3(_e4326));
                }
                let _e6241 = phi_25665_;
                let _e6243 = reflect(-(_e1287), _e4349);
                phi_25747_ = vec3<f32>(0f, 0f, 0f);
                phi_25681_ = 0f;
                phi_25680_ = 0i;
                loop {
                    let _e6246 = phi_25747_;
                    let _e6248 = phi_25681_;
                    let _e6250 = phi_25680_;
                    local_65 = _e6248;
                    local_66 = _e6246;
                    if (_e6250 < i32(_e4794)) {
                        if (_e6248 > 0.999f) {
                            break;
                        }
                        let _e6253 = (_e6250 * 8i);
                        let _e6256 = global_5.member[_e6253];
                        let _e6257 = bitcast<vec4<f32>>(_e6256);
                        let _e6261 = global_5.member[(_e6253 + 1i)];
                        let _e6262 = bitcast<vec4<f32>>(_e6261);
                        let _e6266 = global_5.member[(_e6253 + 2i)];
                        let _e6267 = bitcast<vec4<f32>>(_e6266);
                        let _e6268 = _e6257.xyz;
                        let _e6272 = _e6262.xyz;
                        let _e6276 = _e6267.xyz;
                        let _e6280 = vec3<f32>((dot(_e6268, _e1285) + _e6257.w), (dot(_e6272, _e1285) + _e6262.w), (dot(_e6276, _e1285) + _e6267.w));
                        let _e6284 = global_5.member[(_e6253 + 3i)];
                        let _e6285 = bitcast<vec4<f32>>(_e6284);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6290 = (_e6285.xyz - abs(_e6280));
                                let _e6295 = min(_e6290.x, min(_e6290.y, _e6290.z));
                                if (_e6295 <= 0f) {
                                    phi_25682_ = 0f;
                                    break;
                                }
                                if (_e6285.w <= 0f) {
                                    phi_25682_ = 1f;
                                    break;
                                }
                                let _e6299 = min((_e6295 / _e6285.w), 1f);
                                phi_25682_ = ((_e6299 * _e6299) * (3f - (2f * _e6299)));
                                break;
                            }
                        }
                        let _e6305 = phi_25682_;
                        if (_e6305 <= 0f) {
                            phi_26508_ = _e6246;
                            phi_26507_ = _e6248;
                            continue;
                        }
                        let _e6310 = global_5.member[(_e6253 + 4i)];
                        let _e6311 = bitcast<vec4<f32>>(_e6310);
                        let _e6315 = global_5.member[(_e6253 + 5i)];
                        let _e6316 = bitcast<vec4<f32>>(_e6315);
                        let _e6320 = vec3<f32>(dot(_e6268, _e6243), dot(_e6272, _e6243), dot(_e6276, _e6243));
                        if (_e6311.w > 0.5f) {
                            let _e6323 = _e6311.xyz;
                            let _e6325 = -(_e6323);
                            let _e6326 = clamp(_e6280, _e6325, _e6323);
                            let _e6330 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6320));
                            let _e6334 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6325, _e6323, step(vec3<f32>(0f, 0f, 0f), _e6320)) - _e6326) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6320, _e6330)), _e6330);
                            let _e6343 = ((_e6326 + (_e6320 * max(min(_e6334.x, min(_e6334.y, _e6334.z)), 0f))) - _e6316.xyz);
                            if (dot(_e6343, _e6343) > 0.000000000001f) {
                                phi_25683_ = normalize(_e6343);
                            } else {
                                phi_25683_ = _e6320;
                            }
                            let _e6348 = phi_25683_;
                            phi_25684_ = _e6348;
                        } else {
                            phi_25684_ = _e6320;
                        }
                        let _e6350 = phi_25684_;
                        let _e6355 = global_5.member[(_e6253 + 6i)][0u];
                        let _e6356 = bitcast<i32>(_e6355);
                        let _e6367 = vec2<f32>(((atan2(_e6350.x, -(_e6350.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6350.y, -1f, 1f)) * 0.31830987f));
                        let _e6368 = (_e4326 * 5f);
                        let _e6370 = min(i32(_e6368), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6372 = local_8[_e6370];
                        let _e6374 = (_e6356 + _e6372.x);
                        let _e6378 = ((_e6367 * vec2<f32>(_e6372.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6379 = floor(_e6378);
                        let _e6380 = (_e6378 - _e6379);
                        let _e6382 = i32(_e6379.x);
                        let _e6384 = i32(_e6379.y);
                        phi_25685_ = _e6382;
                        if (_e6382 < 0i) {
                            phi_25685_ = (_e6382 + _e6372.y);
                        }
                        let _e6389 = phi_25685_;
                        phi_25686_ = _e6389;
                        if (_e6389 >= _e6372.y) {
                            phi_25686_ = (_e6389 - _e6372.y);
                        }
                        let _e6394 = phi_25686_;
                        let _e6395 = (_e6394 + 1i);
                        let _e6397 = select(_e6395, 0i, (_e6395 == _e6372.y));
                        let _e6404 = (_e6374 + (max(_e6384, 0i) * _e6372.y));
                        let _e6405 = (_e6404 + _e6394);
                        let _e6410 = global_5.member[(_e6405 >> bitcast<u32>(1i))];
                        if ((_e6405 & 1i) == 0i) {
                            phi_25692_ = _e6410.xy;
                        } else {
                            phi_25692_ = _e6410.zw;
                        }
                        let _e6416 = phi_25692_;
                        let _e6418 = unpack2x16float(_e6416.x);
                        let _e6425 = (_e6404 + _e6397);
                        let _e6430 = global_5.member[(_e6425 >> bitcast<u32>(1i))];
                        if ((_e6425 & 1i) == 0i) {
                            phi_25694_ = _e6430.xy;
                        } else {
                            phi_25694_ = _e6430.zw;
                        }
                        let _e6436 = phi_25694_;
                        let _e6438 = unpack2x16float(_e6436.x);
                        let _e6446 = (_e6374 + (min((_e6384 + 1i), (_e6372.z - 1i)) * _e6372.y));
                        let _e6447 = (_e6446 + _e6394);
                        let _e6452 = global_5.member[(_e6447 >> bitcast<u32>(1i))];
                        if ((_e6447 & 1i) == 0i) {
                            phi_25697_ = _e6452.xy;
                        } else {
                            phi_25697_ = _e6452.zw;
                        }
                        let _e6458 = phi_25697_;
                        let _e6460 = unpack2x16float(_e6458.x);
                        let _e6467 = (_e6446 + _e6397);
                        let _e6472 = global_5.member[(_e6467 >> bitcast<u32>(1i))];
                        if ((_e6467 & 1i) == 0i) {
                            phi_25698_ = _e6472.xy;
                        } else {
                            phi_25698_ = _e6472.zw;
                        }
                        let _e6478 = phi_25698_;
                        let _e6480 = unpack2x16float(_e6478.x);
                        let _e6488 = vec3(_e6380.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6496 = local_7[(_e6370 + 1i)];
                        let _e6498 = (_e6356 + _e6496.x);
                        let _e6502 = ((_e6367 * vec2<f32>(_e6496.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6503 = floor(_e6502);
                        let _e6504 = (_e6502 - _e6503);
                        let _e6506 = i32(_e6503.x);
                        let _e6508 = i32(_e6503.y);
                        phi_25699_ = _e6506;
                        if (_e6506 < 0i) {
                            phi_25699_ = (_e6506 + _e6496.y);
                        }
                        let _e6513 = phi_25699_;
                        phi_25700_ = _e6513;
                        if (_e6513 >= _e6496.y) {
                            phi_25700_ = (_e6513 - _e6496.y);
                        }
                        let _e6518 = phi_25700_;
                        let _e6519 = (_e6518 + 1i);
                        let _e6521 = select(_e6519, 0i, (_e6519 == _e6496.y));
                        let _e6528 = (_e6498 + (max(_e6508, 0i) * _e6496.y));
                        let _e6529 = (_e6528 + _e6518);
                        let _e6534 = global_5.member[(_e6529 >> bitcast<u32>(1i))];
                        if ((_e6529 & 1i) == 0i) {
                            phi_25706_ = _e6534.xy;
                        } else {
                            phi_25706_ = _e6534.zw;
                        }
                        let _e6540 = phi_25706_;
                        let _e6542 = unpack2x16float(_e6540.x);
                        let _e6549 = (_e6528 + _e6521);
                        let _e6554 = global_5.member[(_e6549 >> bitcast<u32>(1i))];
                        if ((_e6549 & 1i) == 0i) {
                            phi_25708_ = _e6554.xy;
                        } else {
                            phi_25708_ = _e6554.zw;
                        }
                        let _e6560 = phi_25708_;
                        let _e6562 = unpack2x16float(_e6560.x);
                        let _e6570 = (_e6498 + (min((_e6508 + 1i), (_e6496.z - 1i)) * _e6496.y));
                        let _e6571 = (_e6570 + _e6518);
                        let _e6576 = global_5.member[(_e6571 >> bitcast<u32>(1i))];
                        if ((_e6571 & 1i) == 0i) {
                            phi_25711_ = _e6576.xy;
                        } else {
                            phi_25711_ = _e6576.zw;
                        }
                        let _e6582 = phi_25711_;
                        let _e6584 = unpack2x16float(_e6582.x);
                        let _e6591 = (_e6570 + _e6521);
                        let _e6596 = global_5.member[(_e6591 >> bitcast<u32>(1i))];
                        if ((_e6591 & 1i) == 0i) {
                            phi_25712_ = _e6596.xy;
                        } else {
                            phi_25712_ = _e6596.zw;
                        }
                        let _e6602 = phi_25712_;
                        let _e6604 = unpack2x16float(_e6602.x);
                        let _e6612 = vec3(_e6504.x);
                        let _e6625 = (_e6305 * (1f - _e6248));
                        phi_26508_ = (_e6246 + ((mix(mix(mix(vec3<f32>(_e6418.x, _e6418.y, unpack2x16float(_e6416.y).x), vec3<f32>(_e6438.x, _e6438.y, unpack2x16float(_e6436.y).x), _e6488), mix(vec3<f32>(_e6460.x, _e6460.y, unpack2x16float(_e6458.y).x), vec3<f32>(_e6480.x, _e6480.y, unpack2x16float(_e6478.y).x), _e6488), vec3(_e6380.y)), mix(mix(vec3<f32>(_e6542.x, _e6542.y, unpack2x16float(_e6540.y).x), vec3<f32>(_e6562.x, _e6562.y, unpack2x16float(_e6560.y).x), _e6612), mix(vec3<f32>(_e6584.x, _e6584.y, unpack2x16float(_e6582.y).x), vec3<f32>(_e6604.x, _e6604.y, unpack2x16float(_e6602.y).x), _e6612), vec3(_e6504.y)), vec3((_e6368 - f32(_e6370)))) * _e6316.w) * _e6625));
                        phi_26507_ = (_e6248 + _e6625);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6630 = phi_26508_;
                        let _e6632 = phi_26507_;
                        phi_25747_ = _e6630;
                        phi_25681_ = _e6632;
                        phi_25680_ = (_e6250 + 1i);
                    }
                }
                let _e6635 = local_65;
                let _e6639 = local_66;
                let _e6640 = (_e6639 + (_e6241 * (1f - _e6635)));
                phi_5427_ = _e2056;
                if _e2056 {
                    let _e6643 = global.member_33[2u];
                    phi_5427_ = (_e6643 > 0.5f);
                }
                let _e6646 = phi_5427_;
                phi_25857_ = _e6640;
                if _e6646 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6649 = global.member_31;
                            let _e6650 = _e6649.xyz;
                            let _e6653 = global.member_33[0u];
                            let _e6658 = global.member_31[3u];
                            let _e6667 = global.member_32[1u];
                            let _e6673 = global.member_32[0u];
                            let _e6676 = (((_e6673 * (1f - smoothstep((_e6653 * 0.5f), _e6653, abs((dot(_e6650, _e1285) - _e6658))))) * smoothstep(0.5f, 0.9f, dot(_e1292, _e6650))) * (1f - smoothstep((_e6667 * 0.5f), _e6667, _e4326)));
                            if (_e6676 <= 0f) {
                                phi_25823_ = _e6640;
                                break;
                            }
                            let _e6683 = global.member_32[3u];
                            let _e6685 = (_e1285 + ((_e1277 - (_e6650 * dot(_e1277, _e6650))) * _e6683));
                            let _e6687 = global.member_30;
                            let _e6692 = (_e6687 * vec4<f32>(_e6685.x, _e6685.y, _e6685.z, 1f));
                            let _e6704 = global.member_32[2u];
                            phi_25822_ = 0f;
                            phi_25821_ = vec3<f32>(0f, 0f, 0f);
                            phi_25820_ = 0i;
                            loop {
                                let _e6707 = phi_25822_;
                                let _e6709 = phi_25821_;
                                let _e6711 = phi_25820_;
                                local_67 = _e6709;
                                local_68 = _e6707;
                                if (_e6711 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6713 = f32(_e6711);
                                    let _e6718 = (_e6713 * 2.3999631f);
                                    let _e6722 = global.member_33[1u];
                                    let _e6727 = ((((vec2<f32>(_e6692.x, -(_e6692.y)) / vec2(_e6692.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6718) * _e6722), sin(_e6718)) * (sqrt(((_e6713 + 0.5f) * 0.083333336f)) * (_e6704 * _e4326))));
                                    let _e6729 = min(_e6727, (vec2<f32>(1f, 1f) - _e6727));
                                    let _e6733 = smoothstep(0f, 0.04f, min(_e6729.x, _e6729.y));
                                    let _e6735 = textureSampleLevel(global_24, global_7, clamp(_e6727, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6736 = _e6735.xyz;
                                    phi_25822_ = (_e6707 + (_e6735.w * _e6733));
                                    phi_25821_ = (_e6709 + ((_e6736 / (vec3<f32>(1f, 1f, 1f) - min(_e6736, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6733));
                                    phi_25820_ = (_e6711 + 1i);
                                }
                            }
                            let _e6747 = local_67;
                            let _e6750 = local_68;
                            phi_25823_ = mix(_e6640, ((_e6747 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6640 * (1f - (_e6750 * 0.083333336f)))), vec3(_e6676));
                            break;
                        }
                    }
                    let _e6758 = phi_25823_;
                    phi_25857_ = _e6758;
                }
                let _e6760 = phi_25857_;
                phi_25856_ = _e6760;
            }
            let _e6762 = phi_25856_;
            phi_26115_ = (_e4791 + (((_e4786 * (_e6076 - _e4655)) + (_e4784 * (_e6762 - _e4779))) * _e2142));
        }
        let _e6771 = phi_26115_;
        let _e6774 = global.member_13[3u];
        phi_26193_ = _e6771;
        if (_e6774 > 0.5f) {
            let _e6777 = global.member_11;
            let _e6782 = global.member_11[3u];
            let _e6784 = global_3;
            let _e6785 = _e6784.xy;
            let _e6787 = global.member_12;
            let _e6792 = global.member_13;
            let _e6795 = clamp(floor((_e6785 * _e6787.xy)), vec2<f32>(0f, 0f), (_e6792.xy - vec2<f32>(1f, 1f)));
            let _e6800 = global.member_12[2u];
            let _e6804 = global.member_12[3u];
            let _e6809 = global.member_13[2u];
            let _e6814 = global.member_13[1u];
            let _e6820 = global.member_13[0u];
            let _e6824 = u32(((((clamp(floor(((log2(max((dot(_e6777.xyz, _e1285) + _e6782), 0.000001f)) * _e6800) + _e6804)), 0f, (_e6809 - 1f)) * _e6814) + _e6795.y) * _e6820) + _e6795.x));
            let _e6831 = global_22.member[(_e6824 >> bitcast<u32>(2i))][(_e6824 & 3u)];
            let _e6832 = (_e6831 & 65535u);
            phi_26114_ = _e6771;
            phi_25958_ = _e6832;
            loop {
                let _e6836 = phi_26114_;
                let _e6838 = phi_25958_;
                local_89 = _e6836;
                if (_e6838 < (_e6832 + (_e6831 >> bitcast<u32>(16i)))) {
                    let _e6841 = (_e6838 / 3u);
                    let _e6848 = global_23.member[(_e6841 >> bitcast<u32>(2i))][(_e6841 & 3u)];
                    let _e6854 = ((_e6848 >> bitcast<u32>(((_e6838 - (_e6841 * 3u)) * 10u))) & 1023u);
                    let _e6857 = global_18.member[_e6854];
                    let _e6859 = (_e6857.xyz - _e1285);
                    let _e6860 = dot(_e6859, _e6859);
                    let _e6862 = (_e6860 * _e6857.w);
                    let _e6865 = clamp((1f - (_e6862 * _e6862)), 0f, 1f);
                    let _e6868 = (_e6859 * inverseSqrt(max(_e6860, 0.00000001f)));
                    let _e6871 = global_20.member[_e6854];
                    let _e6874 = global_21.member[_e6854];
                    let _e6882 = clamp(((dot(-(_e6868), _e6874.xyz) * _e6871.w) + _e6874.w), 0f, 1f);
                    let _e6889 = (_e6871.xyz * ((((_e6865 * _e6865) * _e6882) * _e6882) / max(_e6860, 0.0001f)));
                    phi_26112_ = _e6889;
                    if _e1295 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6893 = global.member_21[2u];
                                let _e6894 = u32(_e6893);
                                if (_e6854 < _e6894) {
                                    let _e6898 = global.member_26[_e6854];
                                    let _e6901 = global.member_15[_e6854];
                                    let _e6910 = (_e6898.z * max((_e6901 * vec4<f32>(_e1285.x, _e1285.y, _e1285.z, 1f)).w, 0f));
                                    let _e6913 = global.member_25[0u];
                                    let _e6919 = global.member_25[1u];
                                    let _e6922 = ((_e1285 + (_e1292 * (_e6910 * _e6913))) + (_e6868 * (_e6910 * _e6919)));
                                    let _e6927 = (_e6901 * vec4<f32>(_e6922.x, _e6922.y, _e6922.z, 1f));
                                    if (_e6927.w <= 0f) {
                                        phi_25995_ = 1f;
                                        break;
                                    }
                                    let _e6932 = (_e6927.xyz / vec3(_e6927.w));
                                    let _e6934 = (_e6932.x < 0f);
                                    phi_18448_ = _e6934;
                                    if !(_e6934) {
                                        phi_18448_ = (_e6932.x > 1f);
                                    }
                                    let _e6938 = phi_18448_;
                                    phi_18455_ = _e6938;
                                    if !(_e6938) {
                                        phi_18455_ = (_e6932.y < 0f);
                                    }
                                    let _e6943 = phi_18455_;
                                    phi_18462_ = _e6943;
                                    if !(_e6943) {
                                        phi_18462_ = (_e6932.y > 1f);
                                    }
                                    let _e6948 = phi_18462_;
                                    phi_18469_ = _e6948;
                                    if !(_e6948) {
                                        phi_18469_ = (_e6932.z > 1f);
                                    }
                                    let _e6953 = phi_18469_;
                                    if _e6953 {
                                        phi_25995_ = 1f;
                                        break;
                                    }
                                    let _e6956 = _e6898.xy;
                                    let _e6958 = global.member_23;
                                    let _e6959 = _e6958.zw;
                                    let _e6962 = global.member_25[3u];
                                    let _e6964 = (_e6956 + (_e6932.xy * _e6959));
                                    let _e6966 = global.member_22;
                                    let _e6967 = _e6966.xy;
                                    let _e6968 = (_e6967 * 0.5f);
                                    let _e6969 = (_e6956 + _e6968);
                                    let _e6971 = ((_e6956 + _e6959) - _e6968);
                                    let _e6976 = vec4<f32>(_e6969.x, _e6969.y, _e6971.x, _e6971.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6980 = global.member_25[2u];
                                            let _e6981 = i32(_e6980);
                                            if (_e6981 > 0i) {
                                                let _e6986 = global.member_10[3u];
                                                let _e6994 = (fract((52.982918f * fract(dot((_e6785 + vec2((5.588238f * _e6986))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25994_ = vec2<f32>(cos(_e6994), sin(_e6994));
                                                phi_25992_ = 0f;
                                                phi_25991_ = 0f;
                                                phi_25990_ = 0i;
                                                loop {
                                                    let _e7001 = phi_25994_;
                                                    let _e7003 = phi_25992_;
                                                    let _e7005 = phi_25991_;
                                                    let _e7007 = phi_25990_;
                                                    local_69 = _e7005;
                                                    local_70 = _e7003;
                                                    if (_e7007 < _e6981) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7011 = ((f32(_e7007) + 0.5f) * (1f / f32(_e6981)));
                                                        let _e7015 = (1f - (0.5f * _e7011));
                                                        let _e7020 = clamp((_e6964 + ((_e7001 * sqrt(_e7011)) * (_e6967 * _e6962))), _e6976.xy, _e6976.zw);
                                                        let _e7025 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7020.x, _e7020.y, _e6932.z).xy, _e6932.z);
                                                        phi_25994_ = vec2<f32>(((_e7001.x * -0.7373688f) - (_e7001.y * 0.6754903f)), ((_e7001.x * 0.6754903f) + (_e7001.y * -0.7373688f)));
                                                        phi_25992_ = (_e7003 + _e7015);
                                                        phi_25991_ = (_e7005 + (_e7015 * _e7025));
                                                        phi_25990_ = (_e7007 + 1i);
                                                    }
                                                }
                                                let _e7040 = local_69;
                                                let _e7042 = local_70;
                                                phi_25993_ = (_e7040 / _e7042);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7047 = global.member_22[2u];
                                                    let _e7048 = i32(_e7047);
                                                    if (_e7048 <= 0i) {
                                                        let _e7052 = clamp(_e6964, _e6976.xy, _e6976.zw);
                                                        let _e7057 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7052.x, _e7052.y, _e6932.z).xy, _e6932.z);
                                                        phi_25989_ = _e7057;
                                                        break;
                                                    }
                                                    let _e7059 = ((_e6964 / _e6967) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7060 = floor(_e7059);
                                                    let _e7061 = (_e7059 - _e7060);
                                                    let _e7063 = (_e7048 == 1i);
                                                    if _e7063 {
                                                        let _e7064 = (_e7061 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7064);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7064);
                                                        let _e7070 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7061) / _e7070) - vec2<f32>(1f, 1f));
                                                        let _e7074 = local_3[1i];
                                                        local_4[1i] = ((_e7061 / _e7074) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7078 = (_e7061 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7078);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7078);
                                                        let _e7086 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7061 * 2f)) / _e7086) - vec2<f32>(2f, 2f));
                                                        let _e7091 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7061) / _e7091);
                                                        let _e7094 = local_3[2i];
                                                        local_4[2i] = ((_e7061 / _e7094) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7099 = select(3i, 2i, _e7063);
                                                    phi_25982_ = 0f;
                                                    phi_25979_ = 0i;
                                                    loop {
                                                        let _e7101 = phi_25982_;
                                                        let _e7103 = phi_25979_;
                                                        local_71 = _e7101;
                                                        if (_e7103 < _e7099) {
                                                            phi_25988_ = _e7101;
                                                            phi_25985_ = 0i;
                                                            loop {
                                                                let _e7106 = phi_25988_;
                                                                let _e7108 = phi_25985_;
                                                                local_87 = _e7106;
                                                                if (_e7108 < _e7099) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7112 = local_4[_e7108][0u];
                                                                    let _e7115 = local_4[_e7103][1u];
                                                                    let _e7121 = clamp((_e6967 * ((_e7060 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7112, _e7115))), _e6976.xy, _e6976.zw);
                                                                    let _e7124 = local_3[_e7108][0u];
                                                                    let _e7127 = local_3[_e7103][1u];
                                                                    let _e7133 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7121.x, _e7121.y, _e6932.z).xy, _e6932.z);
                                                                    phi_25988_ = (_e7106 + ((_e7124 * _e7127) * _e7133));
                                                                    phi_25985_ = (_e7108 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9230 = local_87;
                                                            phi_25982_ = _e9230;
                                                            phi_25979_ = (_e7103 + 1i);
                                                        }
                                                    }
                                                    let _e7139 = local_71;
                                                    phi_25989_ = (_e7139 * select(0.0069444445f, 0.0625f, _e7063));
                                                    break;
                                                }
                                            }
                                            let _e7142 = phi_25989_;
                                            phi_25993_ = _e7142;
                                            break;
                                        }
                                    }
                                    let _e7144 = phi_25993_;
                                    phi_25995_ = _e7144;
                                    break;
                                }
                                let _e7145 = (_e6854 - _e6894);
                                let _e7148 = global.member_21[3u];
                                if (_e7145 >= u32(_e7148)) {
                                    phi_25995_ = 1f;
                                    break;
                                }
                                let _e7153 = global.member_27[_e7145];
                                let _e7156 = global.member_28[_e7145];
                                let _e7158 = _e7153.xyz;
                                let _e7161 = (_e7153.w * length((_e1285 - _e7158)));
                                let _e7164 = global.member_25[0u];
                                let _e7170 = global.member_25[1u];
                                let _e7174 = (((_e1285 + (_e1292 * (_e7161 * _e7164))) + (_e6868 * (_e7161 * _e7170))) - _e7158);
                                let _e7175 = abs(_e7174);
                                let _e7178 = (_e7175.x >= _e7175.y);
                                phi_18541_ = _e7178;
                                if _e7178 {
                                    phi_18541_ = (_e7175.x >= _e7175.z);
                                }
                                let _e7182 = phi_18541_;
                                if _e7182 {
                                    phi_25961_ = select(1i, 0i, (_e7174.x > 0f));
                                    phi_25959_ = _e7175.x;
                                } else {
                                    let _e7187 = (_e7175.y >= _e7175.z);
                                    if _e7187 {
                                        phi_25962_ = select(3i, 2i, (_e7174.y > 0f));
                                    } else {
                                        phi_25962_ = select(5i, 4i, (_e7174.z > 0f));
                                    }
                                    let _e7195 = phi_25962_;
                                    phi_25961_ = _e7195;
                                    phi_25959_ = select(_e7175.z, _e7175.y, _e7187);
                                }
                                let _e7198 = phi_25961_;
                                let _e7200 = phi_25959_;
                                if (_e7200 <= 0f) {
                                    phi_25995_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7203 = local_5[_e7198];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7206 = local_6[_e7198];
                                let _e7211 = global.member_24[2u];
                                let _e7214 = (vec2<f32>(dot(_e7174, _e7203), dot(_e7174, _e7206)) / vec2((_e7200 * _e7211)));
                                let _e7218 = (_e7156.z + (_e7156.w / _e7200));
                                if (_e7218 > 1f) {
                                    phi_25995_ = 1f;
                                    break;
                                }
                                let _e7233 = global.member_24;
                                let _e7234 = _e7233.xy;
                                let _e7236 = (_e7156.xy + (vec2<f32>(f32((_e7198 - (i32(floor((f32(_e7198) / f32(3i)))) * 3i))), f32((_e7198 / 3i))) * _e7234));
                                let _e7246 = global.member_25[3u];
                                let _e7248 = (_e7236 + (vec2<f32>((0.5f + (0.5f * _e7214.x)), (0.5f - (0.5f * _e7214.y))) * _e7234));
                                let _e7250 = global.member_22;
                                let _e7251 = _e7250.xy;
                                let _e7252 = (_e7251 * 0.5f);
                                let _e7253 = (_e7236 + _e7252);
                                let _e7255 = ((_e7236 + _e7234) - _e7252);
                                let _e7260 = vec4<f32>(_e7253.x, _e7253.y, _e7255.x, _e7255.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7264 = global.member_25[2u];
                                        let _e7265 = i32(_e7264);
                                        if (_e7265 > 0i) {
                                            let _e7270 = global.member_10[3u];
                                            let _e7278 = (fract((52.982918f * fract(dot((_e6785 + vec2((5.588238f * _e7270))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25978_ = vec2<f32>(cos(_e7278), sin(_e7278));
                                            phi_25976_ = 0f;
                                            phi_25975_ = 0f;
                                            phi_25974_ = 0i;
                                            loop {
                                                let _e7285 = phi_25978_;
                                                let _e7287 = phi_25976_;
                                                let _e7289 = phi_25975_;
                                                let _e7291 = phi_25974_;
                                                local_72 = _e7289;
                                                local_73 = _e7287;
                                                if (_e7291 < _e7265) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7295 = ((f32(_e7291) + 0.5f) * (1f / f32(_e7265)));
                                                    let _e7299 = (1f - (0.5f * _e7295));
                                                    let _e7304 = clamp((_e7248 + ((_e7285 * sqrt(_e7295)) * (_e7251 * _e7246))), _e7260.xy, _e7260.zw);
                                                    let _e7309 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7304.x, _e7304.y, _e7218).xy, _e7218);
                                                    phi_25978_ = vec2<f32>(((_e7285.x * -0.7373688f) - (_e7285.y * 0.6754903f)), ((_e7285.x * 0.6754903f) + (_e7285.y * -0.7373688f)));
                                                    phi_25976_ = (_e7287 + _e7299);
                                                    phi_25975_ = (_e7289 + (_e7299 * _e7309));
                                                    phi_25974_ = (_e7291 + 1i);
                                                }
                                            }
                                            let _e7324 = local_72;
                                            let _e7326 = local_73;
                                            phi_25977_ = (_e7324 / _e7326);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7331 = global.member_22[2u];
                                                let _e7332 = i32(_e7331);
                                                if (_e7332 <= 0i) {
                                                    let _e7336 = clamp(_e7248, _e7260.xy, _e7260.zw);
                                                    let _e7341 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7336.x, _e7336.y, _e7218).xy, _e7218);
                                                    phi_25973_ = _e7341;
                                                    break;
                                                }
                                                let _e7343 = ((_e7248 / _e7251) + vec2<f32>(0.5f, 0.5f));
                                                let _e7344 = floor(_e7343);
                                                let _e7345 = (_e7343 - _e7344);
                                                let _e7347 = (_e7332 == 1i);
                                                if _e7347 {
                                                    let _e7348 = (_e7345 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7348);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7348);
                                                    let _e7354 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7345) / _e7354) - vec2<f32>(1f, 1f));
                                                    let _e7358 = local_1[1i];
                                                    local_2[1i] = ((_e7345 / _e7358) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7362 = (_e7345 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7362);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7362);
                                                    let _e7370 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7345 * 2f)) / _e7370) - vec2<f32>(2f, 2f));
                                                    let _e7375 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7345) / _e7375);
                                                    let _e7378 = local_1[2i];
                                                    local_2[2i] = ((_e7345 / _e7378) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7383 = select(3i, 2i, _e7347);
                                                phi_25966_ = 0f;
                                                phi_25963_ = 0i;
                                                loop {
                                                    let _e7385 = phi_25966_;
                                                    let _e7387 = phi_25963_;
                                                    local_74 = _e7385;
                                                    if (_e7387 < _e7383) {
                                                        phi_25972_ = _e7385;
                                                        phi_25969_ = 0i;
                                                        loop {
                                                            let _e7390 = phi_25972_;
                                                            let _e7392 = phi_25969_;
                                                            local_88 = _e7390;
                                                            if (_e7392 < _e7383) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7396 = local_2[_e7392][0u];
                                                                let _e7399 = local_2[_e7387][1u];
                                                                let _e7405 = clamp((_e7251 * ((_e7344 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7396, _e7399))), _e7260.xy, _e7260.zw);
                                                                let _e7408 = local_1[_e7392][0u];
                                                                let _e7411 = local_1[_e7387][1u];
                                                                let _e7417 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7405.x, _e7405.y, _e7218).xy, _e7218);
                                                                phi_25972_ = (_e7390 + ((_e7408 * _e7411) * _e7417));
                                                                phi_25969_ = (_e7392 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9249 = local_88;
                                                        phi_25966_ = _e9249;
                                                        phi_25963_ = (_e7387 + 1i);
                                                    }
                                                }
                                                let _e7423 = local_74;
                                                phi_25973_ = (_e7423 * select(0.0069444445f, 0.0625f, _e7347));
                                                break;
                                            }
                                        }
                                        let _e7426 = phi_25973_;
                                        phi_25977_ = _e7426;
                                        break;
                                    }
                                }
                                let _e7428 = phi_25977_;
                                phi_25995_ = _e7428;
                                break;
                            }
                        }
                        let _e7430 = phi_25995_;
                        phi_26112_ = (_e6889 * _e7430);
                    }
                    let _e7433 = phi_26112_;
                    let _e7435 = normalize((_e6868 + _e1287));
                    let _e7437 = clamp(dot(_e1277, _e6868), 0f, 1f);
                    let _e7439 = clamp(dot(_e1277, _e7435), 0f, 1f);
                    let _e7445 = (_e4331 + (_e4368 * pow((1f - clamp(dot(_e1287, _e7435), 0f, 1f)), 5f)));
                    let _e7448 = (((_e7439 * _e7439) * _e4373) + 1f);
                    local_86 = (_e6836 + (((((vec3<f32>(1f, 1f, 1f) - _e7445) * _e4329) + ((_e7445 * ((_e4371 / ((3.1415927f * _e7448) * _e7448)) * (0.5f / max(((_e7437 * _e4383) + (_e4363 * sqrt((((_e7437 * _e7437) * _e4380) + _e4371)))), 0.00001f)))) * 3.1415927f)) * _e7437) * _e7433));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9216 = local_86;
                    phi_26114_ = _e9216;
                    phi_25958_ = (_e6838 + bitcast<u32>(1i));
                }
            }
            let _e9260 = local_89;
            phi_26193_ = _e9260;
        }
        let _e7473 = phi_26193_;
        phi_26189_ = _e7473;
    }
    let _e7475 = phi_26189_;
    let _e7478 = global_10.member_1[1u];
    let _e7482 = global_10.member_5;
    let _e7484 = textureSample(global_31, global_7, _e308);
    let _e7487 = global_29;
    let _e7493 = -(length(_e1286));
    let _e7496 = global.member_7[3u];
    let _e7502 = global.member_9[3u];
    phi_26279_ = (1f - exp((_e7493 * _e7496)));
    if (_e7502 != 0f) {
        let _e7506 = (_e7502 * (_e1285 - _e1284).y);
        if (abs(_e7506) < 0.0001f) {
            phi_26276_ = (1f - (0.5f * _e7506));
        } else {
            phi_26276_ = ((1f - exp(min(-(_e7506), 60f))) / _e7506);
        }
        let _e7517 = phi_26276_;
        let _e7521 = global.member_6[1u];
        let _e7524 = global.member_6[3u];
        phi_26279_ = (1f - exp(((_e7493 * (_e7496 * exp(min((-(_e7502) * (_e7521 - _e7524)), 30f)))) * _e7517)));
    }
    let _e7535 = phi_26279_;
    let _e7537 = global.member_7;
    let _e7543 = global.member_34[2u];
    phi_26330_ = mix((mix(_e7475, _e2048, vec3(_e7478)) + ((_e7482.xyz * _e7484.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7487.yzw))), _e7537.xyz, vec3(_e7535));
    if (_e7543 > 0.5f) {
        let _e7547 = global.member_29[0u];
        if (_e7547 > 0.5f) {
            let _e7550 = global.member_29;
            let _e7557 = ((_e7550.z * _e1277.x) - (_e7550.w * _e1277.z));
            let _e7561 = ((_e7550.w * _e1277.x) + (_e7550.z * _e1277.z));
            let _e7565 = (1.092548f * _e7557);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e7561), (0.488603f * _e7557), (_e7565 * _e1277.y), ((1.092548f * _e1277.y) * _e7561), (0.315392f * (((3f * _e7561) * _e7561) - 1f)), (_e7565 * _e7561), (0.546274f * ((_e7557 * _e7557) - (_e1277.y * _e1277.y))));
            phi_26289_ = vec3<f32>(0f, 0f, 0f);
            phi_26288_ = 0i;
            loop {
                let _e7580 = phi_26289_;
                let _e7582 = phi_26288_;
                local_75 = _e7580;
                if (_e7582 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7586 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e7582, 0i)), 0i);
                    let _e7589 = local[_e7582];
                    phi_26289_ = (_e7580 + (_e7586.xyz * _e7589));
                    phi_26288_ = (_e7582 + 1i);
                }
            }
            let _e7594 = local_75;
            let _e7598 = global.member_29[1u];
            phi_26290_ = (max(_e7594, vec3<f32>(0f, 0f, 0f)) * _e7598);
        } else {
            let _e7601 = global.member_9;
            let _e7604 = global.member_8;
            let _e7613 = global.member_8[3u];
            phi_26290_ = (mix(_e7601.xyz, _e7604.xyz, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e7613);
        }
        let _e7616 = phi_26290_;
        let _e7619 = global.member_34[1u];
        phi_26295_ = _e7616;
        if (_e7619 > 0.5f) {
            let _e7624 = global.member_34[0u];
            phi_26294_ = _e7616;
            phi_26293_ = 0i;
            loop {
                let _e7627 = phi_26294_;
                let _e7629 = phi_26293_;
                local_90 = _e7627;
                if (_e7629 < i32(_e7619)) {
                    let _e7632 = (8i * (i32(_e7624) + _e7629));
                    let _e7636 = global_5.member[(_e7632 + 3i)];
                    let _e7637 = bitcast<vec4<f32>>(_e7636);
                    let _e7640 = global_5.member[_e7632];
                    let _e7641 = bitcast<vec4<f32>>(_e7640);
                    let _e7645 = global_5.member[(_e7632 + 1i)];
                    let _e7646 = bitcast<vec4<f32>>(_e7645);
                    let _e7650 = global_5.member[(_e7632 + 2i)];
                    let _e7651 = bitcast<vec4<f32>>(_e7650);
                    let _e7652 = _e7641.xyz;
                    let _e7656 = _e7646.xyz;
                    let _e7660 = _e7651.xyz;
                    let _e7664 = vec3<f32>((dot(_e7652, _e1285) + _e7641.w), (dot(_e7656, _e1285) + _e7646.w), (dot(_e7660, _e1285) + _e7651.w));
                    let _e7665 = _e7637.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7669 = (_e7665 - abs(_e7664));
                            let _e7674 = min(_e7669.x, min(_e7669.y, _e7669.z));
                            if (_e7674 <= 0f) {
                                phi_26333_ = 0f;
                                break;
                            }
                            if (_e7637.w <= 0f) {
                                phi_26333_ = 1f;
                                break;
                            }
                            let _e7678 = min((_e7674 / _e7637.w), 1f);
                            phi_26333_ = ((_e7678 * _e7678) * (3f - (2f * _e7678)));
                            break;
                        }
                    }
                    let _e7684 = phi_26333_;
                    if (_e7684 <= 0f) {
                        phi_26537_ = _e7627;
                        continue;
                    }
                    let _e7689 = global_5.member[(_e7632 + 4i)];
                    let _e7691 = bitcast<vec4<f32>>(_e7689).xyz;
                    let _e7695 = global_5.member[(_e7632 + 5i)];
                    let _e7696 = bitcast<vec4<f32>>(_e7695);
                    let _e7701 = global_5.member[(_e7632 + 6i)][0u];
                    let _e7702 = bitcast<i32>(_e7701);
                    let _e7703 = dot(_e7652, _e1277);
                    let _e7704 = dot(_e7656, _e1277);
                    let _e7705 = dot(_e7660, _e1277);
                    let _e7706 = vec3<f32>(_e7703, _e7704, _e7705);
                    let _e7712 = ((_e1285 + (_e1277 * _e7696.x)) + (_e1287 * _e7696.y));
                    let _e7727 = clamp(((((vec3<f32>((dot(_e7652, _e7712) + _e7641.w), (dot(_e7656, _e7712) + _e7646.w), (dot(_e7660, _e7712) + _e7651.w)) + _e7665) / max((_e7665 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7691) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7691 - vec3<f32>(1f, 1f, 1f)));
                    let _e7728 = vec3<i32>(_e7691);
                    let _e7732 = min(vec3<i32>(_e7727), max((_e7728 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7734 = (_e7727 - vec3<f32>(_e7732));
                    let _e7735 = (0.488603f * _e7704);
                    let _e7736 = (0.488603f * _e7705);
                    let _e7737 = (0.488603f * _e7703);
                    let _e7738 = (1.092548f * _e7703);
                    let _e7739 = (_e7738 * _e7704);
                    let _e7741 = ((1.092548f * _e7704) * _e7705);
                    let _e7745 = (0.315392f * (((3f * _e7705) * _e7705) - 1f));
                    let _e7746 = (_e7738 * _e7705);
                    let _e7750 = (0.546274f * ((_e7703 * _e7703) - (_e7704 * _e7704)));
                    let _e7751 = (_e7728 - vec3<i32>(1i, 1i, 1i));
                    let _e7752 = min(_e7732, _e7751);
                    let _e7763 = (_e7702 + ((_e7752.x + (_e7728.x * (_e7752.y + (_e7728.y * _e7752.z)))) * 4i));
                    let _e7764 = (vec3<f32>(1f, 1f, 1f) - _e7734);
                    let _e7771 = ((((((vec3<f32>(_e7752) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7691) * _e7665) * 2f) - _e7665) - _e7664);
                    let _e7777 = (dot((_e7771 * inverseSqrt(max(dot(_e7771, _e7771), 0.0000000001f))), _e7706) + 1f);
                    let _e7780 = (_e7764.x * _e7764.y);
                    let _e7787 = (_e7763 + 3i);
                    let _e7791 = global_5.member[_e7787][1u];
                    let _e7796 = (((_e7780 * _e7764.z) * ((0.25f * (_e7777 * _e7777)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7791).y > 0.5f)));
                    let _e7799 = global_5.member[_e7763];
                    let _e7803 = global_5.member[(_e7763 + 1i)];
                    let _e7807 = global_5.member[(_e7763 + 2i)];
                    let _e7810 = global_5.member[_e7787];
                    let _e7812 = unpack2x16float(_e7799.x);
                    let _e7814 = unpack2x16float(_e7799.y);
                    let _e7816 = unpack2x16float(_e7799.z);
                    let _e7818 = unpack2x16float(_e7799.w);
                    let _e7820 = unpack2x16float(_e7803.x);
                    let _e7822 = unpack2x16float(_e7803.y);
                    let _e7824 = unpack2x16float(_e7803.z);
                    let _e7826 = unpack2x16float(_e7803.w);
                    let _e7828 = unpack2x16float(_e7807.x);
                    let _e7830 = unpack2x16float(_e7807.y);
                    let _e7832 = unpack2x16float(_e7807.z);
                    let _e7834 = unpack2x16float(_e7807.w);
                    let _e7836 = unpack2x16float(_e7810.x);
                    let _e7892 = ((((((((((vec3<f32>(_e7812.x, _e7812.y, _e7814.x) * 0.282095f) + (vec3<f32>(_e7814.y, _e7816.x, _e7816.y) * _e7735)) + (vec3<f32>(_e7818.x, _e7818.y, _e7820.x) * _e7736)) + (vec3<f32>(_e7820.y, _e7822.x, _e7822.y) * _e7737)) + (vec3<f32>(_e7824.x, _e7824.y, _e7826.x) * _e7739)) + (vec3<f32>(_e7826.y, _e7828.x, _e7828.y) * _e7741)) + (vec3<f32>(_e7830.x, _e7830.y, _e7832.x) * _e7745)) + (vec3<f32>(_e7832.y, _e7834.x, _e7834.y) * _e7746)) + (vec3<f32>(_e7836.x, _e7836.y, unpack2x16float(_e7810.y).x) * _e7750)) * _e7796);
                    let _e7898 = min((_e7732 + vec3<i32>(1i, 0i, 0i)), _e7751);
                    let _e7907 = (_e7702 + ((_e7898.x + (_e7728.x * (_e7898.y + (_e7728.y * _e7898.z)))) * 4i));
                    let _e7914 = ((((((vec3<f32>(_e7898) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7691) * _e7665) * 2f) - _e7665) - _e7664);
                    let _e7920 = (dot((_e7914 * inverseSqrt(max(dot(_e7914, _e7914), 0.0000000001f))), _e7706) + 1f);
                    let _e7922 = (_e7734.x * _e7764.y);
                    let _e7928 = (_e7907 + 3i);
                    let _e7932 = global_5.member[_e7928][1u];
                    let _e7937 = (((_e7922 * _e7764.z) * ((0.25f * (_e7920 * _e7920)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7932).y > 0.5f)));
                    let _e7940 = global_5.member[_e7907];
                    let _e7944 = global_5.member[(_e7907 + 1i)];
                    let _e7948 = global_5.member[(_e7907 + 2i)];
                    let _e7951 = global_5.member[_e7928];
                    let _e7953 = unpack2x16float(_e7940.x);
                    let _e7955 = unpack2x16float(_e7940.y);
                    let _e7957 = unpack2x16float(_e7940.z);
                    let _e7959 = unpack2x16float(_e7940.w);
                    let _e7961 = unpack2x16float(_e7944.x);
                    let _e7963 = unpack2x16float(_e7944.y);
                    let _e7965 = unpack2x16float(_e7944.z);
                    let _e7967 = unpack2x16float(_e7944.w);
                    let _e7969 = unpack2x16float(_e7948.x);
                    let _e7971 = unpack2x16float(_e7948.y);
                    let _e7973 = unpack2x16float(_e7948.z);
                    let _e7975 = unpack2x16float(_e7948.w);
                    let _e7977 = unpack2x16float(_e7951.x);
                    let _e8033 = ((((((((((vec3<f32>(_e7953.x, _e7953.y, _e7955.x) * 0.282095f) + (vec3<f32>(_e7955.y, _e7957.x, _e7957.y) * _e7735)) + (vec3<f32>(_e7959.x, _e7959.y, _e7961.x) * _e7736)) + (vec3<f32>(_e7961.y, _e7963.x, _e7963.y) * _e7737)) + (vec3<f32>(_e7965.x, _e7965.y, _e7967.x) * _e7739)) + (vec3<f32>(_e7967.y, _e7969.x, _e7969.y) * _e7741)) + (vec3<f32>(_e7971.x, _e7971.y, _e7973.x) * _e7745)) + (vec3<f32>(_e7973.y, _e7975.x, _e7975.y) * _e7746)) + (vec3<f32>(_e7977.x, _e7977.y, unpack2x16float(_e7951.y).x) * _e7750)) * _e7937);
                    let _e8040 = min((_e7732 + vec3<i32>(0i, 1i, 0i)), _e7751);
                    let _e8049 = (_e7702 + ((_e8040.x + (_e7728.x * (_e8040.y + (_e7728.y * _e8040.z)))) * 4i));
                    let _e8056 = ((((((vec3<f32>(_e8040) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7691) * _e7665) * 2f) - _e7665) - _e7664);
                    let _e8062 = (dot((_e8056 * inverseSqrt(max(dot(_e8056, _e8056), 0.0000000001f))), _e7706) + 1f);
                    let _e8064 = (_e7764.x * _e7734.y);
                    let _e8070 = (_e8049 + 3i);
                    let _e8074 = global_5.member[_e8070][1u];
                    let _e8079 = (((_e8064 * _e7764.z) * ((0.25f * (_e8062 * _e8062)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8074).y > 0.5f)));
                    let _e8082 = global_5.member[_e8049];
                    let _e8086 = global_5.member[(_e8049 + 1i)];
                    let _e8090 = global_5.member[(_e8049 + 2i)];
                    let _e8093 = global_5.member[_e8070];
                    let _e8095 = unpack2x16float(_e8082.x);
                    let _e8097 = unpack2x16float(_e8082.y);
                    let _e8099 = unpack2x16float(_e8082.z);
                    let _e8101 = unpack2x16float(_e8082.w);
                    let _e8103 = unpack2x16float(_e8086.x);
                    let _e8105 = unpack2x16float(_e8086.y);
                    let _e8107 = unpack2x16float(_e8086.z);
                    let _e8109 = unpack2x16float(_e8086.w);
                    let _e8111 = unpack2x16float(_e8090.x);
                    let _e8113 = unpack2x16float(_e8090.y);
                    let _e8115 = unpack2x16float(_e8090.z);
                    let _e8117 = unpack2x16float(_e8090.w);
                    let _e8119 = unpack2x16float(_e8093.x);
                    let _e8175 = ((((((((((vec3<f32>(_e8095.x, _e8095.y, _e8097.x) * 0.282095f) + (vec3<f32>(_e8097.y, _e8099.x, _e8099.y) * _e7735)) + (vec3<f32>(_e8101.x, _e8101.y, _e8103.x) * _e7736)) + (vec3<f32>(_e8103.y, _e8105.x, _e8105.y) * _e7737)) + (vec3<f32>(_e8107.x, _e8107.y, _e8109.x) * _e7739)) + (vec3<f32>(_e8109.y, _e8111.x, _e8111.y) * _e7741)) + (vec3<f32>(_e8113.x, _e8113.y, _e8115.x) * _e7745)) + (vec3<f32>(_e8115.y, _e8117.x, _e8117.y) * _e7746)) + (vec3<f32>(_e8119.x, _e8119.y, unpack2x16float(_e8093.y).x) * _e7750)) * _e8079);
                    let _e8182 = min((_e7732 + vec3<i32>(1i, 1i, 0i)), _e7751);
                    let _e8191 = (_e7702 + ((_e8182.x + (_e7728.x * (_e8182.y + (_e7728.y * _e8182.z)))) * 4i));
                    let _e8198 = ((((((vec3<f32>(_e8182) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7691) * _e7665) * 2f) - _e7665) - _e7664);
                    let _e8204 = (dot((_e8198 * inverseSqrt(max(dot(_e8198, _e8198), 0.0000000001f))), _e7706) + 1f);
                    let _e8205 = (_e7734.x * _e7734.y);
                    let _e8211 = (_e8191 + 3i);
                    let _e8215 = global_5.member[_e8211][1u];
                    let _e8220 = (((_e8205 * _e7764.z) * ((0.25f * (_e8204 * _e8204)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8215).y > 0.5f)));
                    let _e8223 = global_5.member[_e8191];
                    let _e8227 = global_5.member[(_e8191 + 1i)];
                    let _e8231 = global_5.member[(_e8191 + 2i)];
                    let _e8234 = global_5.member[_e8211];
                    let _e8236 = unpack2x16float(_e8223.x);
                    let _e8238 = unpack2x16float(_e8223.y);
                    let _e8240 = unpack2x16float(_e8223.z);
                    let _e8242 = unpack2x16float(_e8223.w);
                    let _e8244 = unpack2x16float(_e8227.x);
                    let _e8246 = unpack2x16float(_e8227.y);
                    let _e8248 = unpack2x16float(_e8227.z);
                    let _e8250 = unpack2x16float(_e8227.w);
                    let _e8252 = unpack2x16float(_e8231.x);
                    let _e8254 = unpack2x16float(_e8231.y);
                    let _e8256 = unpack2x16float(_e8231.z);
                    let _e8258 = unpack2x16float(_e8231.w);
                    let _e8260 = unpack2x16float(_e8234.x);
                    let _e8316 = ((((((((((vec3<f32>(_e8236.x, _e8236.y, _e8238.x) * 0.282095f) + (vec3<f32>(_e8238.y, _e8240.x, _e8240.y) * _e7735)) + (vec3<f32>(_e8242.x, _e8242.y, _e8244.x) * _e7736)) + (vec3<f32>(_e8244.y, _e8246.x, _e8246.y) * _e7737)) + (vec3<f32>(_e8248.x, _e8248.y, _e8250.x) * _e7739)) + (vec3<f32>(_e8250.y, _e8252.x, _e8252.y) * _e7741)) + (vec3<f32>(_e8254.x, _e8254.y, _e8256.x) * _e7745)) + (vec3<f32>(_e8256.y, _e8258.x, _e8258.y) * _e7746)) + (vec3<f32>(_e8260.x, _e8260.y, unpack2x16float(_e8234.y).x) * _e7750)) * _e8220);
                    let _e8323 = min((_e7732 + vec3<i32>(0i, 0i, 1i)), _e7751);
                    let _e8332 = (_e7702 + ((_e8323.x + (_e7728.x * (_e8323.y + (_e7728.y * _e8323.z)))) * 4i));
                    let _e8339 = ((((((vec3<f32>(_e8323) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7691) * _e7665) * 2f) - _e7665) - _e7664);
                    let _e8345 = (dot((_e8339 * inverseSqrt(max(dot(_e8339, _e8339), 0.0000000001f))), _e7706) + 1f);
                    let _e8352 = (_e8332 + 3i);
                    let _e8356 = global_5.member[_e8352][1u];
                    let _e8361 = (((_e7780 * _e7734.z) * ((0.25f * (_e8345 * _e8345)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8356).y > 0.5f)));
                    let _e8364 = global_5.member[_e8332];
                    let _e8368 = global_5.member[(_e8332 + 1i)];
                    let _e8372 = global_5.member[(_e8332 + 2i)];
                    let _e8375 = global_5.member[_e8352];
                    let _e8377 = unpack2x16float(_e8364.x);
                    let _e8379 = unpack2x16float(_e8364.y);
                    let _e8381 = unpack2x16float(_e8364.z);
                    let _e8383 = unpack2x16float(_e8364.w);
                    let _e8385 = unpack2x16float(_e8368.x);
                    let _e8387 = unpack2x16float(_e8368.y);
                    let _e8389 = unpack2x16float(_e8368.z);
                    let _e8391 = unpack2x16float(_e8368.w);
                    let _e8393 = unpack2x16float(_e8372.x);
                    let _e8395 = unpack2x16float(_e8372.y);
                    let _e8397 = unpack2x16float(_e8372.z);
                    let _e8399 = unpack2x16float(_e8372.w);
                    let _e8401 = unpack2x16float(_e8375.x);
                    let _e8457 = ((((((((((vec3<f32>(_e8377.x, _e8377.y, _e8379.x) * 0.282095f) + (vec3<f32>(_e8379.y, _e8381.x, _e8381.y) * _e7735)) + (vec3<f32>(_e8383.x, _e8383.y, _e8385.x) * _e7736)) + (vec3<f32>(_e8385.y, _e8387.x, _e8387.y) * _e7737)) + (vec3<f32>(_e8389.x, _e8389.y, _e8391.x) * _e7739)) + (vec3<f32>(_e8391.y, _e8393.x, _e8393.y) * _e7741)) + (vec3<f32>(_e8395.x, _e8395.y, _e8397.x) * _e7745)) + (vec3<f32>(_e8397.y, _e8399.x, _e8399.y) * _e7746)) + (vec3<f32>(_e8401.x, _e8401.y, unpack2x16float(_e8375.y).x) * _e7750)) * _e8361);
                    let _e8464 = min((_e7732 + vec3<i32>(1i, 0i, 1i)), _e7751);
                    let _e8473 = (_e7702 + ((_e8464.x + (_e7728.x * (_e8464.y + (_e7728.y * _e8464.z)))) * 4i));
                    let _e8480 = ((((((vec3<f32>(_e8464) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7691) * _e7665) * 2f) - _e7665) - _e7664);
                    let _e8486 = (dot((_e8480 * inverseSqrt(max(dot(_e8480, _e8480), 0.0000000001f))), _e7706) + 1f);
                    let _e8492 = (_e8473 + 3i);
                    let _e8496 = global_5.member[_e8492][1u];
                    let _e8501 = (((_e7922 * _e7734.z) * ((0.25f * (_e8486 * _e8486)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8496).y > 0.5f)));
                    let _e8504 = global_5.member[_e8473];
                    let _e8508 = global_5.member[(_e8473 + 1i)];
                    let _e8512 = global_5.member[(_e8473 + 2i)];
                    let _e8515 = global_5.member[_e8492];
                    let _e8517 = unpack2x16float(_e8504.x);
                    let _e8519 = unpack2x16float(_e8504.y);
                    let _e8521 = unpack2x16float(_e8504.z);
                    let _e8523 = unpack2x16float(_e8504.w);
                    let _e8525 = unpack2x16float(_e8508.x);
                    let _e8527 = unpack2x16float(_e8508.y);
                    let _e8529 = unpack2x16float(_e8508.z);
                    let _e8531 = unpack2x16float(_e8508.w);
                    let _e8533 = unpack2x16float(_e8512.x);
                    let _e8535 = unpack2x16float(_e8512.y);
                    let _e8537 = unpack2x16float(_e8512.z);
                    let _e8539 = unpack2x16float(_e8512.w);
                    let _e8541 = unpack2x16float(_e8515.x);
                    let _e8597 = ((((((((((vec3<f32>(_e8517.x, _e8517.y, _e8519.x) * 0.282095f) + (vec3<f32>(_e8519.y, _e8521.x, _e8521.y) * _e7735)) + (vec3<f32>(_e8523.x, _e8523.y, _e8525.x) * _e7736)) + (vec3<f32>(_e8525.y, _e8527.x, _e8527.y) * _e7737)) + (vec3<f32>(_e8529.x, _e8529.y, _e8531.x) * _e7739)) + (vec3<f32>(_e8531.y, _e8533.x, _e8533.y) * _e7741)) + (vec3<f32>(_e8535.x, _e8535.y, _e8537.x) * _e7745)) + (vec3<f32>(_e8537.y, _e8539.x, _e8539.y) * _e7746)) + (vec3<f32>(_e8541.x, _e8541.y, unpack2x16float(_e8515.y).x) * _e7750)) * _e8501);
                    let _e8604 = min((_e7732 + vec3<i32>(0i, 1i, 1i)), _e7751);
                    let _e8613 = (_e7702 + ((_e8604.x + (_e7728.x * (_e8604.y + (_e7728.y * _e8604.z)))) * 4i));
                    let _e8620 = ((((((vec3<f32>(_e8604) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7691) * _e7665) * 2f) - _e7665) - _e7664);
                    let _e8626 = (dot((_e8620 * inverseSqrt(max(dot(_e8620, _e8620), 0.0000000001f))), _e7706) + 1f);
                    let _e8632 = (_e8613 + 3i);
                    let _e8636 = global_5.member[_e8632][1u];
                    let _e8641 = (((_e8064 * _e7734.z) * ((0.25f * (_e8626 * _e8626)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8636).y > 0.5f)));
                    let _e8644 = global_5.member[_e8613];
                    let _e8648 = global_5.member[(_e8613 + 1i)];
                    let _e8652 = global_5.member[(_e8613 + 2i)];
                    let _e8655 = global_5.member[_e8632];
                    let _e8657 = unpack2x16float(_e8644.x);
                    let _e8659 = unpack2x16float(_e8644.y);
                    let _e8661 = unpack2x16float(_e8644.z);
                    let _e8663 = unpack2x16float(_e8644.w);
                    let _e8665 = unpack2x16float(_e8648.x);
                    let _e8667 = unpack2x16float(_e8648.y);
                    let _e8669 = unpack2x16float(_e8648.z);
                    let _e8671 = unpack2x16float(_e8648.w);
                    let _e8673 = unpack2x16float(_e8652.x);
                    let _e8675 = unpack2x16float(_e8652.y);
                    let _e8677 = unpack2x16float(_e8652.z);
                    let _e8679 = unpack2x16float(_e8652.w);
                    let _e8681 = unpack2x16float(_e8655.x);
                    let _e8737 = ((((((((((vec3<f32>(_e8657.x, _e8657.y, _e8659.x) * 0.282095f) + (vec3<f32>(_e8659.y, _e8661.x, _e8661.y) * _e7735)) + (vec3<f32>(_e8663.x, _e8663.y, _e8665.x) * _e7736)) + (vec3<f32>(_e8665.y, _e8667.x, _e8667.y) * _e7737)) + (vec3<f32>(_e8669.x, _e8669.y, _e8671.x) * _e7739)) + (vec3<f32>(_e8671.y, _e8673.x, _e8673.y) * _e7741)) + (vec3<f32>(_e8675.x, _e8675.y, _e8677.x) * _e7745)) + (vec3<f32>(_e8677.y, _e8679.x, _e8679.y) * _e7746)) + (vec3<f32>(_e8681.x, _e8681.y, unpack2x16float(_e8655.y).x) * _e7750)) * _e8641);
                    let _e8744 = min((_e7732 + vec3<i32>(1i, 1i, 1i)), _e7751);
                    let _e8753 = (_e7702 + ((_e8744.x + (_e7728.x * (_e8744.y + (_e7728.y * _e8744.z)))) * 4i));
                    let _e8760 = ((((((vec3<f32>(_e8744) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7691) * _e7665) * 2f) - _e7665) - _e7664);
                    let _e8766 = (dot((_e8760 * inverseSqrt(max(dot(_e8760, _e8760), 0.0000000001f))), _e7706) + 1f);
                    let _e8772 = (_e8753 + 3i);
                    let _e8776 = global_5.member[_e8772][1u];
                    let _e8781 = (((_e8205 * _e7734.z) * ((0.25f * (_e8766 * _e8766)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8776).y > 0.5f)));
                    let _e8784 = global_5.member[_e8753];
                    let _e8788 = global_5.member[(_e8753 + 1i)];
                    let _e8792 = global_5.member[(_e8753 + 2i)];
                    let _e8795 = global_5.member[_e8772];
                    let _e8797 = unpack2x16float(_e8784.x);
                    let _e8799 = unpack2x16float(_e8784.y);
                    let _e8801 = unpack2x16float(_e8784.z);
                    let _e8803 = unpack2x16float(_e8784.w);
                    let _e8805 = unpack2x16float(_e8788.x);
                    let _e8807 = unpack2x16float(_e8788.y);
                    let _e8809 = unpack2x16float(_e8788.z);
                    let _e8811 = unpack2x16float(_e8788.w);
                    let _e8813 = unpack2x16float(_e8792.x);
                    let _e8815 = unpack2x16float(_e8792.y);
                    let _e8817 = unpack2x16float(_e8792.z);
                    let _e8819 = unpack2x16float(_e8792.w);
                    let _e8821 = unpack2x16float(_e8795.x);
                    let _e8877 = ((((((((((vec3<f32>(_e8797.x, _e8797.y, _e8799.x) * 0.282095f) + (vec3<f32>(_e8799.y, _e8801.x, _e8801.y) * _e7735)) + (vec3<f32>(_e8803.x, _e8803.y, _e8805.x) * _e7736)) + (vec3<f32>(_e8805.y, _e8807.x, _e8807.y) * _e7737)) + (vec3<f32>(_e8809.x, _e8809.y, _e8811.x) * _e7739)) + (vec3<f32>(_e8811.y, _e8813.x, _e8813.y) * _e7741)) + (vec3<f32>(_e8815.x, _e8815.y, _e8817.x) * _e7745)) + (vec3<f32>(_e8817.y, _e8819.x, _e8819.y) * _e7746)) + (vec3<f32>(_e8821.x, _e8821.y, unpack2x16float(_e8795.y).x) * _e7750)) * _e8781);
                    let _e8882 = (((((((vec4<f32>(_e7892.x, _e7892.y, _e7892.z, _e7796) + vec4<f32>(_e8033.x, _e8033.y, _e8033.z, _e7937)) + vec4<f32>(_e8175.x, _e8175.y, _e8175.z, _e8079)) + vec4<f32>(_e8316.x, _e8316.y, _e8316.z, _e8220)) + vec4<f32>(_e8457.x, _e8457.y, _e8457.z, _e8361)) + vec4<f32>(_e8597.x, _e8597.y, _e8597.z, _e8501)) + vec4<f32>(_e8737.x, _e8737.y, _e8737.z, _e8641)) + vec4<f32>(_e8877.x, _e8877.y, _e8877.z, _e8781));
                    phi_26538_ = _e7627;
                    if (_e8882.w > 0.00001f) {
                        phi_26538_ = mix(_e7627, ((max(_e8882.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8882.w)) * _e7696.z), vec3(_e7684));
                    }
                    let _e8894 = phi_26538_;
                    phi_26537_ = _e8894;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8896 = phi_26537_;
                    phi_26294_ = _e8896;
                    phi_26293_ = (_e7629 + 1i);
                }
            }
            let _e9275 = local_90;
            phi_26295_ = _e9275;
        }
        let _e8899 = phi_26295_;
        phi_26330_ = (_e8899 * _e2142);
    }
    let _e8902 = phi_26330_;
    let _e8905 = global.member_33[3u];
    phi_26331_ = _e8902;
    if (_e8905 > 0.5f) {
        phi_26331_ = (_e8902 / (vec3<f32>(1f, 1f, 1f) + _e8902));
    }
    let _e8910 = phi_26331_;
    global_32 = vec4<f32>(_e8910.x, _e8910.y, _e8910.z, ((_e476 * _e479) * _e466.w));
    let _e8915 = global_34;
    let _e8916 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8916.w <= 0f) {
                phi_26332_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_26332_ = (((_e8916.xy / vec2(_e8916.w)) - (_e8915.xy / vec2(_e8915.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8930 = phi_26332_;
    global_33 = _e8930;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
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
    global_34 = param_12;
    global_35 = param_13;
    function_();
    let _e30 = global_32;
    let _e31 = global_33;
    return FragmentOutput(_e30, _e31);
}

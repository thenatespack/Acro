// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 29f67e83deb4de6a
// glsl-fnv1a64: 3f9e411b55f032e3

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
    var phi_24367_: vec2<f32>;
    var phi_24368_: vec2<f32>;
    var phi_24369_: vec2<f32>;
    var phi_24370_: vec2<f32>;
    var phi_24371_: vec2<f32>;
    var phi_24372_: vec2<f32>;
    var phi_24373_: vec2<f32>;
    var phi_24374_: vec2<f32>;
    var phi_24375_: vec2<f32>;
    var phi_24376_: vec4<f32>;
    var phi_24377_: vec4<f32>;
    var phi_24378_: vec4<f32>;
    var phi_24549_: vec4<f32>;
    var phi_24527_: vec2<f32>;
    var phi_24500_: vec4<f32>;
    var phi_24480_: vec2<f32>;
    var phi_24455_: vec4<f32>;
    var phi_24436_: vec2<f32>;
    var phi_24417_: vec3<f32>;
    var phi_24397_: vec3<f32>;
    var phi_24379_: vec4<f32>;
    var phi_24382_: vec3<f32>;
    var phi_24380_: f32;
    var local_28: vec3<f32>;
    var phi_25371_: vec2<f32>;
    var phi_25298_: f32;
    var phi_24718_: vec3<f32>;
    var phi_24385_: vec3<f32>;
    var phi_24412_: vec3<f32>;
    var phi_25182_: vec4<f32>;
    var phi_24394_: vec3<f32>;
    var phi_24386_: vec3<f32>;
    var phi_24467_: vec2<f32>;
    var phi_24468_: vec3<f32>;
    var phi_24518_: vec3<f32>;
    var phi_24511_: vec2<f32>;
    var phi_24512_: vec3<f32>;
    var phi_24567_: vec3<f32>;
    var phi_24560_: vec2<f32>;
    var phi_24561_: vec3<f32>;
    var phi_24568_: vec3<f32>;
    var phi_24388_: vec2<f32>;
    var phi_24389_: vec3<f32>;
    var phi_24574_: vec3<f32>;
    var phi_24573_: vec3<f32>;
    var phi_24572_: vec3<f32>;
    var phi_24569_: f32;
    var phi_4760_: bool;
    var phi_25456_: vec3<f32>;
    var phi_24575_: i32;
    var phi_7433_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24577_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7623_: bool;
    var phi_7630_: bool;
    var phi_7637_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24594_: vec2<f32>;
    var phi_24592_: f32;
    var phi_24591_: f32;
    var phi_24590_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24582_: f32;
    var phi_24579_: i32;
    var phi_24588_: f32;
    var phi_24585_: i32;
    var local_39: f32;
    var phi_24589_: f32;
    var phi_24593_: f32;
    var phi_24595_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24606_: f32;
    var phi_8109_: bool;
    var phi_8116_: bool;
    var phi_8123_: bool;
    var local_44: f32;
    var phi_24624_: vec2<f32>;
    var phi_24622_: f32;
    var phi_24621_: f32;
    var phi_24620_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24612_: f32;
    var phi_24609_: i32;
    var phi_24618_: f32;
    var phi_24615_: i32;
    var local_47: f32;
    var phi_24619_: f32;
    var phi_24623_: f32;
    var phi_24625_: f32;
    var phi_24651_: f32;
    var phi_24648_: vec3<f32>;
    var phi_24650_: f32;
    var phi_24647_: vec3<f32>;
    var phi_24653_: vec3<f32>;
    var phi_24652_: f32;
    var local_48: f32;
    var phi_24683_: f32;
    var phi_24682_: f32;
    var phi_24681_: i32;
    var phi_24693_: f32;
    var phi_24689_: f32;
    var phi_24684_: i32;
    var phi_8606_: bool;
    var phi_8614_: bool;
    var local_49: f32;
    var phi_8651_: bool;
    var phi_26676_: f32;
    var phi_26675_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var phi_24698_: f32;
    var phi_25518_: f32;
    var phi_25517_: f32;
    var phi_25437_: vec3<f32>;
    var phi_25024_: vec4<f32>;
    var phi_25126_: vec4<f32>;
    var phi_25127_: vec4<f32>;
    var phi_25128_: vec4<f32>;
    var phi_25129_: f32;
    var phi_25154_: vec4<f32>;
    var phi_25166_: vec4<f32>;
    var phi_25167_: vec4<f32>;
    var phi_25168_: vec4<f32>;
    var phi_25235_: f32;
    var phi_25620_: f32;
    var phi_26177_: vec3<f32>;
    var phi_26176_: i32;
    var local_53: vec3<f32>;
    var phi_26178_: vec3<f32>;
    var phi_26188_: vec3<f32>;
    var phi_26187_: i32;
    var local_54: vec3<f32>;
    var phi_26189_: vec3<f32>;
    var phi_26195_: vec3<f32>;
    var phi_26194_: i32;
    var phi_26664_: f32;
    var phi_26708_: vec3<f32>;
    var phi_26707_: vec3<f32>;
    var local_55: vec3<f32>;
    var phi_26205_: vec3<f32>;
    var phi_26206_: vec3<f32>;
    var phi_26202_: u32;
    var phi_12117_: bool;
    var phi_12124_: bool;
    var phi_12131_: bool;
    var phi_12138_: bool;
    var phi_26557_: vec2<f32>;
    var phi_26555_: f32;
    var phi_26554_: f32;
    var phi_26553_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_26545_: f32;
    var phi_26542_: i32;
    var phi_26551_: f32;
    var phi_26548_: i32;
    var local_58: f32;
    var phi_26552_: f32;
    var phi_26556_: f32;
    var phi_12210_: bool;
    var phi_26525_: i32;
    var phi_26524_: i32;
    var phi_26522_: f32;
    var phi_26541_: vec2<f32>;
    var phi_26539_: f32;
    var phi_26538_: f32;
    var phi_26537_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_26529_: f32;
    var phi_26526_: i32;
    var phi_26535_: f32;
    var phi_26532_: i32;
    var local_61: f32;
    var phi_26536_: f32;
    var phi_26540_: f32;
    var phi_26558_: f32;
    var phi_26621_: vec3<f32>;
    var phi_26204_: vec3<f32>;
    var phi_25265_: vec4<f32>;
    var phi_25279_: vec4<f32>;
    var phi_25280_: vec4<f32>;
    var phi_25281_: vec4<f32>;
    var phi_25446_: f32;
    var phi_25428_: f32;
    var phi_25502_: vec3<f32>;
    var phi_25501_: vec3<f32>;
    var phi_25506_: f32;
    var phi_25505_: f32;
    var phi_25634_: vec3<f32>;
    var phi_25538_: vec3<f32>;
    var phi_25537_: i32;
    var local_62: vec3<f32>;
    var phi_25541_: i32;
    var phi_25542_: i32;
    var phi_25548_: i32;
    var phi_25549_: i32;
    var phi_25592_: vec3<f32>;
    var phi_25580_: vec2<f32>;
    var phi_25556_: vec3<f32>;
    var phi_5322_: bool;
    var phi_25576_: f32;
    var phi_25575_: vec3<f32>;
    var phi_25574_: i32;
    var local_63: vec3<f32>;
    var local_64: f32;
    var phi_25577_: vec3<f32>;
    var phi_25601_: vec3<f32>;
    var phi_25641_: vec3<f32>;
    var phi_25640_: i32;
    var phi_26171_: f32;
    var phi_26678_: vec3<f32>;
    var phi_26677_: vec3<f32>;
    var phi_25642_: vec3<f32>;
    var phi_25665_: i32;
    var phi_25666_: i32;
    var phi_25672_: i32;
    var phi_25673_: i32;
    var phi_25679_: vec3<f32>;
    var phi_25761_: vec3<f32>;
    var phi_25695_: f32;
    var phi_25694_: i32;
    var phi_25696_: f32;
    var phi_25697_: vec3<f32>;
    var phi_25698_: vec3<f32>;
    var phi_25699_: i32;
    var phi_25700_: i32;
    var phi_25706_: vec2<u32>;
    var phi_25708_: vec2<u32>;
    var phi_25711_: vec2<u32>;
    var phi_25712_: vec2<u32>;
    var phi_25713_: i32;
    var phi_25714_: i32;
    var phi_25720_: vec2<u32>;
    var phi_25722_: vec2<u32>;
    var phi_25725_: vec2<u32>;
    var phi_25726_: vec2<u32>;
    var phi_26692_: vec3<f32>;
    var phi_26691_: f32;
    var local_65: f32;
    var local_66: vec3<f32>;
    var phi_5440_: bool;
    var phi_25836_: f32;
    var phi_25835_: vec3<f32>;
    var phi_25834_: i32;
    var local_67: vec3<f32>;
    var local_68: f32;
    var phi_25837_: vec3<f32>;
    var phi_25871_: vec3<f32>;
    var phi_25870_: vec3<f32>;
    var phi_26129_: vec3<f32>;
    var phi_26128_: vec3<f32>;
    var phi_25972_: u32;
    var phi_18461_: bool;
    var phi_18468_: bool;
    var phi_18475_: bool;
    var phi_18482_: bool;
    var phi_26008_: vec2<f32>;
    var phi_26006_: f32;
    var phi_26005_: f32;
    var phi_26004_: i32;
    var local_69: f32;
    var local_70: f32;
    var phi_25996_: f32;
    var phi_25993_: i32;
    var phi_26002_: f32;
    var phi_25999_: i32;
    var local_71: f32;
    var phi_26003_: f32;
    var phi_26007_: f32;
    var phi_18554_: bool;
    var phi_25976_: i32;
    var phi_25975_: i32;
    var phi_25973_: f32;
    var phi_25992_: vec2<f32>;
    var phi_25990_: f32;
    var phi_25989_: f32;
    var phi_25988_: i32;
    var local_72: f32;
    var local_73: f32;
    var phi_25980_: f32;
    var phi_25977_: i32;
    var phi_25986_: f32;
    var phi_25983_: i32;
    var local_74: f32;
    var phi_25987_: f32;
    var phi_25991_: f32;
    var phi_26009_: f32;
    var phi_26126_: vec3<f32>;
    var phi_26207_: vec3<f32>;
    var phi_26203_: vec3<f32>;
    var phi_26290_: f32;
    var phi_26293_: f32;
    var phi_26303_: vec3<f32>;
    var phi_26302_: i32;
    var local_75: vec3<f32>;
    var phi_26304_: vec3<f32>;
    var phi_26308_: vec3<f32>;
    var phi_26307_: i32;
    var phi_26517_: f32;
    var phi_26722_: vec3<f32>;
    var phi_26721_: vec3<f32>;
    var phi_26309_: vec3<f32>;
    var phi_26344_: vec3<f32>;
    var phi_26345_: vec3<f32>;
    var phi_26516_: vec2<f32>;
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
            phi_24367_ = _e338.yz;
        } else {
            phi_24367_ = vec2<f32>(_e338.z, -(_e338.y));
        }
        let _e355 = phi_24367_;
        let _e356 = (_e355 + _e345);
        let _e357 = (_e315 > 1.5f);
        if _e357 {
            phi_24368_ = _e338.zx;
        } else {
            phi_24368_ = _e338.xz;
        }
        let _e361 = phi_24368_;
        let _e362 = (_e361 + _e345);
        if _e348 {
            phi_24369_ = _e338.yx;
        } else {
            phi_24369_ = vec2<f32>(_e338.x, -(_e338.y));
        }
        let _e369 = phi_24369_;
        let _e370 = (_e369 + _e345);
        if _e348 {
            phi_24370_ = _e340.yz;
        } else {
            phi_24370_ = vec2<f32>(_e340.z, -(_e340.y));
        }
        let _e377 = phi_24370_;
        if _e348 {
            phi_24371_ = _e342.yz;
        } else {
            phi_24371_ = vec2<f32>(_e342.z, -(_e342.y));
        }
        let _e384 = phi_24371_;
        let _e389 = vec4<f32>(_e377.x, _e377.y, _e384.x, _e384.y);
        if _e357 {
            phi_24372_ = _e340.zx;
        } else {
            phi_24372_ = _e340.xz;
        }
        let _e393 = phi_24372_;
        if _e357 {
            phi_24373_ = _e342.zx;
        } else {
            phi_24373_ = _e342.xz;
        }
        let _e397 = phi_24373_;
        let _e402 = vec4<f32>(_e393.x, _e393.y, _e397.x, _e397.y);
        if _e348 {
            phi_24374_ = _e340.yx;
        } else {
            phi_24374_ = vec2<f32>(_e340.x, -(_e340.y));
        }
        let _e409 = phi_24374_;
        if _e348 {
            phi_24375_ = _e342.yx;
        } else {
            phi_24375_ = vec2<f32>(_e342.x, -(_e342.y));
        }
        let _e416 = phi_24375_;
        let _e421 = vec4<f32>(_e409.x, _e409.y, _e416.x, _e416.y);
        phi_24376_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e336.x > 0f) {
            let _e426 = textureSampleGrad(global_26, global_7, _e356, _e389.xy, _e389.zw);
            phi_24376_ = (_e426 * _e336.x);
        }
        let _e429 = phi_24376_;
        phi_24377_ = _e429;
        if (_e336.y > 0f) {
            let _e434 = textureSampleGrad(global_26, global_7, _e362, _e402.xy, _e402.zw);
            phi_24377_ = (_e429 + (_e434 * _e336.y));
        }
        let _e438 = phi_24377_;
        phi_24378_ = _e438;
        if (_e336.z > 0f) {
            let _e443 = textureSampleGrad(global_26, global_7, _e370, _e421.xy, _e421.zw);
            phi_24378_ = (_e438 + (_e443 * _e336.z));
        }
        let _e447 = phi_24378_;
        phi_24549_ = _e421;
        phi_24527_ = _e370;
        phi_24500_ = _e402;
        phi_24480_ = _e362;
        phi_24455_ = _e389;
        phi_24436_ = _e356;
        phi_24417_ = _e336;
        phi_24397_ = _e324;
        phi_24379_ = _e447;
    } else {
        let _e448 = textureSample(global_26, global_7, _e308);
        phi_24549_ = vec4<f32>();
        phi_24527_ = vec2<f32>();
        phi_24500_ = vec4<f32>();
        phi_24480_ = vec2<f32>();
        phi_24455_ = vec4<f32>();
        phi_24436_ = vec2<f32>();
        phi_24417_ = vec3<f32>();
        phi_24397_ = vec3<f32>();
        phi_24379_ = _e448;
    }
    let _e450 = phi_24549_;
    let _e452 = phi_24527_;
    let _e454 = phi_24500_;
    let _e456 = phi_24480_;
    let _e458 = phi_24455_;
    let _e460 = phi_24436_;
    let _e462 = phi_24417_;
    let _e464 = phi_24397_;
    let _e466 = phi_24379_;
    let _e467 = global_27;
    let _e468 = _e467.xyz;
    let _e470 = global_10.member;
    let _e473 = _e466.xyz;
    let _e474 = ((_e468 * _e470.xyz) * _e473);
    let _e477 = global_10.member[3u];
    let _e482 = global_10.member_6[0u];
    if ((_e477 * _e466.w) < _e482) {
        discard;
    }
    let _e485 = global_27[3u];
    let _e488 = global_10.member_1[0u];
    phi_24382_ = _e474;
    if (_e488 > 0.5f) {
        let _e490 = global_19;
        let _e493 = floor((_e490.xz * vec2<f32>(0.5f, 0.5f)));
        let _e497 = abs((_e493.x + _e493.y));
        phi_24382_ = (_e474 * select(0.75f, 1f, ((_e497 - (floor((_e497 / 2f)) * 2f)) < 0.5f)));
    }
    let _e506 = phi_24382_;
    let _e509 = global_10.member_3[3u];
    phi_25371_ = vec2<f32>(0f, 0f);
    phi_25298_ = 0f;
    phi_24718_ = _e506;
    if (_e509 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e514 = global_10.member_2[3u];
                let _e516 = vec4<f32>(_e514, _e509, 0f, 0f).xyy;
                let _e518 = floor((_e516 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e520 = (_e516 - (_e518 * 65536f));
                let _e522 = floor((_e520 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e524 = (_e520 - (_e522 * 256f));
                let _e536 = (_e518.y - 128f);
                let _e543 = (floor((_e536 * 0.03125f)) * 0.33333334f);
                let _e547 = global_11;
                let _e548 = normalize(_e547);
                let _e549 = global_12;
                let _e550 = _e549.xyz;
                let _e551 = dot(_e548, _e550);
                let _e557 = ((_e551 / max(length((_e550 - (_e548 * _e551))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e524.x, _e522.x, _e518.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_76 = (vec2<f32>(_e524.y, _e522.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e557) < -2f) {
                    phi_24380_ = 0f;
                    break;
                }
                let _e560 = global_13;
                let _e561 = (_e560 * (4f * exp2(((_e536 - (floor((_e536 / 32f)) * 32f)) * 0.33333334f))));
                let _e562 = floor(_e561);
                let _e563 = (_e561 - _e562);
                let _e567 = ((_e563 * _e563) * (vec3<f32>(3f, 3f, 3f) - (_e563 * 2f)));
                let _e569 = bitcast<vec3<u32>>(vec3<i32>(_e562));
                let _e578 = ((((_e569.x * 1597334677u) ^ (_e569.y * 3812015801u)) ^ (_e569.z * 2798796415u)) * 1597334677u);
                let _e587 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(1f, 0f, 0f))));
                let _e596 = ((((_e587.x * 1597334677u) ^ (_e587.y * 3812015801u)) ^ (_e587.z * 2798796415u)) * 1597334677u);
                let _e607 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(0f, 1f, 0f))));
                let _e616 = ((((_e607.x * 1597334677u) ^ (_e607.y * 3812015801u)) ^ (_e607.z * 2798796415u)) * 1597334677u);
                let _e625 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(1f, 1f, 0f))));
                let _e634 = ((((_e625.x * 1597334677u) ^ (_e625.y * 3812015801u)) ^ (_e625.z * 2798796415u)) * 1597334677u);
                let _e646 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(0f, 0f, 1f))));
                let _e655 = ((((_e646.x * 1597334677u) ^ (_e646.y * 3812015801u)) ^ (_e646.z * 2798796415u)) * 1597334677u);
                let _e664 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(1f, 0f, 1f))));
                let _e673 = ((((_e664.x * 1597334677u) ^ (_e664.y * 3812015801u)) ^ (_e664.z * 2798796415u)) * 1597334677u);
                let _e683 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(0f, 1f, 1f))));
                let _e692 = ((((_e683.x * 1597334677u) ^ (_e683.y * 3812015801u)) ^ (_e683.z * 2798796415u)) * 1597334677u);
                let _e701 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(1f, 1f, 1f))));
                let _e710 = ((((_e701.x * 1597334677u) ^ (_e701.y * 3812015801u)) ^ (_e701.z * 2798796415u)) * 1597334677u);
                let _e723 = ((_e561 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e724 = floor(_e723);
                let _e725 = (_e723 - _e724);
                let _e729 = ((_e725 * _e725) * (vec3<f32>(3f, 3f, 3f) - (_e725 * 2f)));
                let _e731 = bitcast<vec3<u32>>(vec3<i32>(_e724));
                let _e740 = ((((_e731.x * 1597334677u) ^ (_e731.y * 3812015801u)) ^ (_e731.z * 2798796415u)) * 1597334677u);
                let _e749 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(1f, 0f, 0f))));
                let _e758 = ((((_e749.x * 1597334677u) ^ (_e749.y * 3812015801u)) ^ (_e749.z * 2798796415u)) * 1597334677u);
                let _e769 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(0f, 1f, 0f))));
                let _e778 = ((((_e769.x * 1597334677u) ^ (_e769.y * 3812015801u)) ^ (_e769.z * 2798796415u)) * 1597334677u);
                let _e787 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(1f, 1f, 0f))));
                let _e796 = ((((_e787.x * 1597334677u) ^ (_e787.y * 3812015801u)) ^ (_e787.z * 2798796415u)) * 1597334677u);
                let _e808 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(0f, 0f, 1f))));
                let _e817 = ((((_e808.x * 1597334677u) ^ (_e808.y * 3812015801u)) ^ (_e808.z * 2798796415u)) * 1597334677u);
                let _e826 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(1f, 0f, 1f))));
                let _e835 = ((((_e826.x * 1597334677u) ^ (_e826.y * 3812015801u)) ^ (_e826.z * 2798796415u)) * 1597334677u);
                let _e845 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(0f, 1f, 1f))));
                let _e854 = ((((_e845.x * 1597334677u) ^ (_e845.y * 3812015801u)) ^ (_e845.z * 2798796415u)) * 1597334677u);
                let _e863 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(1f, 1f, 1f))));
                let _e872 = ((((_e863.x * 1597334677u) ^ (_e863.y * 3812015801u)) ^ (_e863.z * 2798796415u)) * 1597334677u);
                let _e885 = mix(0.45f, 0.05f, _e543);
                phi_24380_ = smoothstep(-(_e885), _e885, ((_e557 + -24.45f) + ((((mix(mix(mix((f32(((_e578 ^ (_e578 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e596 ^ (_e596 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e567.x), mix((f32(((_e616 ^ (_e616 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e634 ^ (_e634 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e567.x), _e567.y), mix(mix((f32(((_e655 ^ (_e655 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e673 ^ (_e673 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e567.x), mix((f32(((_e692 ^ (_e692 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e710 ^ (_e710 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e567.x), _e567.y), _e567.z) * 0.65f) + (mix(mix(mix((f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e758 ^ (_e758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e729.x), mix((f32(((_e778 ^ (_e778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e796 ^ (_e796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e729.x), _e729.y), mix(mix((f32(((_e817 ^ (_e817 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e835 ^ (_e835 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e729.x), mix((f32(((_e854 ^ (_e854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e872 ^ (_e872 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e729.x), _e729.y), _e729.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e543))));
                break;
            }
        }
        let _e894 = phi_24380_;
        let _e896 = local_28;
        let _e8960 = local_76;
        phi_25371_ = _e8960;
        phi_25298_ = _e894;
        phi_24718_ = mix(_e506, ((_e468 * _e896) * mix(vec3<f32>(1f, 1f, 1f), (_e473 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e894));
    }
    let _e904 = phi_25371_;
    let _e906 = phi_25298_;
    let _e908 = phi_24718_;
    let _e909 = global_11;
    let _e910 = normalize(_e909);
    let _e913 = global_10.member_6[3u];
    let _e914 = (_e913 < -0.5f);
    phi_25182_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_24394_ = _e464;
    phi_24386_ = _e910;
    if _e914 {
        let _e915 = textureSample(global_24, global_7, _e294);
        let _e916 = global_12;
        let _e917 = _e916.xyz;
        let _e920 = (_e917 - (_e910 * dot(_e910, _e917)));
        phi_24385_ = _e910;
        if (dot(_e920, _e920) > 0.000000000001f) {
            let _e923 = normalize(_e920);
            let _e926 = global_12[3u];
            phi_24385_ = normalize((((_e923 * ((_e915.x * 2f) - 1f)) + ((cross(_e910, _e923) * select(1f, -1f, (_e926 < 0f))) * ((_e915.y * 2f) - 1f))) + (_e910 * ((_e915.z * 2f) - 1f))));
        }
        let _e946 = phi_24385_;
        phi_24412_ = _e464;
        if _e312 {
            let _e947 = global_14;
            let _e948 = global_15;
            let _e949 = global_16;
            phi_24412_ = normalize((transpose(mat3x3<f32>(_e947, _e948, _e949)) * _e946));
        }
        let _e955 = phi_24412_;
        phi_25182_ = _e915;
        phi_24394_ = _e955;
        phi_24386_ = _e946;
    }
    let _e957 = phi_25182_;
    let _e959 = phi_24394_;
    let _e961 = phi_24386_;
    let _e964 = global_10.member_6[1u];
    let _e965 = (_e964 > 0.5f);
    if (_e965 && _e312) {
        let _e969 = global_10.member_7[1u];
        let _e972 = ((_e969 > 0.5f) && (_e969 < 1.5f));
        let _e974 = sign((_e959 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24518_ = vec3<f32>(0f, 0f, 0f);
        if (_e462.x > 0f) {
            let _e977 = vec3(_e972);
            let _e978 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e977);
            let _e979 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e977);
            let _e981 = vec3<f32>(_e974.x, 0f, 0f);
            let _e984 = textureSampleGrad(global_17, global_7, _e460, _e458.xy, _e458.zw);
            let _e987 = global_10.member_6[2u];
            if (_e987 > 0.5f) {
                if (_e987 > 1.5f) {
                    phi_24467_ = _e984.xw;
                } else {
                    phi_24467_ = _e984.xy;
                }
                let _e993 = phi_24467_;
                let _e995 = ((_e993 * 2f) - vec2<f32>(1f, 1f));
                phi_24468_ = vec3<f32>(_e995.x, _e995.y, sqrt(clamp((1f - dot(_e995, _e995)), 0f, 1f)));
            } else {
                phi_24468_ = ((_e984.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1007 = phi_24468_;
            let _e1010 = global_10.member_4[2u];
            let _e1012 = (_e1007.xy * _e1010);
            let _e1017 = vec3<f32>(_e1012.x, _e1007.y, _e1007.z);
            let _e1027 = (vec3<f32>(dot(_e959, _e978), dot(_e959, _e979), dot(_e959, _e981)) + vec3<f32>(0f, 0f, 1f));
            let _e1028 = (vec3<f32>(_e1017.x, _e1012.y, _e1017.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1034 = (((_e1027 * dot(_e1027, _e1028)) / vec3(_e1027.z)) - _e1028);
            phi_24518_ = ((((_e978 * _e1034.x) + (_e979 * _e1034.y)) + (_e981 * _e1034.z)) * _e462.x);
        }
        let _e1045 = phi_24518_;
        phi_24567_ = _e1045;
        if (_e462.y > 0f) {
            let _e1049 = vec3((_e969 > 1.5f));
            let _e1050 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1049);
            let _e1051 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1049);
            let _e1053 = vec3<f32>(0f, _e974.y, 0f);
            let _e1056 = textureSampleGrad(global_17, global_7, _e456, _e454.xy, _e454.zw);
            let _e1059 = global_10.member_6[2u];
            if (_e1059 > 0.5f) {
                if (_e1059 > 1.5f) {
                    phi_24511_ = _e1056.xw;
                } else {
                    phi_24511_ = _e1056.xy;
                }
                let _e1065 = phi_24511_;
                let _e1067 = ((_e1065 * 2f) - vec2<f32>(1f, 1f));
                phi_24512_ = vec3<f32>(_e1067.x, _e1067.y, sqrt(clamp((1f - dot(_e1067, _e1067)), 0f, 1f)));
            } else {
                phi_24512_ = ((_e1056.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1079 = phi_24512_;
            let _e1082 = global_10.member_4[2u];
            let _e1084 = (_e1079.xy * _e1082);
            let _e1089 = vec3<f32>(_e1084.x, _e1079.y, _e1079.z);
            let _e1099 = (vec3<f32>(dot(_e959, _e1050), dot(_e959, _e1051), dot(_e959, _e1053)) + vec3<f32>(0f, 0f, 1f));
            let _e1100 = (vec3<f32>(_e1089.x, _e1084.y, _e1089.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1106 = (((_e1099 * dot(_e1099, _e1100)) / vec3(_e1099.z)) - _e1100);
            phi_24567_ = (_e1045 + ((((_e1050 * _e1106.x) + (_e1051 * _e1106.y)) + (_e1053 * _e1106.z)) * _e462.y));
        }
        let _e1118 = phi_24567_;
        phi_24568_ = _e1118;
        if (_e462.z > 0f) {
            let _e1121 = vec3(_e972);
            let _e1122 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1121);
            let _e1123 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1121);
            let _e1125 = vec3<f32>(0f, 0f, _e974.z);
            let _e1128 = textureSampleGrad(global_17, global_7, _e452, _e450.xy, _e450.zw);
            let _e1131 = global_10.member_6[2u];
            if (_e1131 > 0.5f) {
                if (_e1131 > 1.5f) {
                    phi_24560_ = _e1128.xw;
                } else {
                    phi_24560_ = _e1128.xy;
                }
                let _e1137 = phi_24560_;
                let _e1139 = ((_e1137 * 2f) - vec2<f32>(1f, 1f));
                phi_24561_ = vec3<f32>(_e1139.x, _e1139.y, sqrt(clamp((1f - dot(_e1139, _e1139)), 0f, 1f)));
            } else {
                phi_24561_ = ((_e1128.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1151 = phi_24561_;
            let _e1154 = global_10.member_4[2u];
            let _e1156 = (_e1151.xy * _e1154);
            let _e1161 = vec3<f32>(_e1156.x, _e1151.y, _e1151.z);
            let _e1171 = (vec3<f32>(dot(_e959, _e1122), dot(_e959, _e1123), dot(_e959, _e1125)) + vec3<f32>(0f, 0f, 1f));
            let _e1172 = (vec3<f32>(_e1161.x, _e1156.y, _e1161.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1178 = (((_e1171 * dot(_e1171, _e1172)) / vec3(_e1171.z)) - _e1172);
            phi_24568_ = (_e1118 + ((((_e1122 * _e1178.x) + (_e1123 * _e1178.y)) + (_e1125 * _e1178.z)) * _e462.z));
        }
        let _e1190 = phi_24568_;
        let _e1191 = global_14;
        let _e1192 = global_15;
        let _e1193 = global_16;
        let _e1196 = cross(_e1191, _e1192);
        phi_24572_ = normalize(((mat3x3<f32>(cross(_e1192, _e1193), cross(_e1193, _e1191), _e1196) * _e1190) * select(1f, -1f, (dot(_e1196, _e1193) < 0f))));
    } else {
        phi_24573_ = _e961;
        if _e965 {
            let _e1204 = global_12;
            let _e1205 = _e1204.xyz;
            let _e1208 = (_e1205 - (_e961 * dot(_e961, _e1205)));
            phi_24574_ = _e961;
            if (dot(_e1208, _e1208) > 0.000000000001f) {
                let _e1211 = normalize(_e1208);
                let _e1214 = global_12[3u];
                let _e1218 = textureSample(global_17, global_7, _e308);
                let _e1221 = global_10.member_6[2u];
                if (_e1221 > 0.5f) {
                    if (_e1221 > 1.5f) {
                        phi_24388_ = _e1218.xw;
                    } else {
                        phi_24388_ = _e1218.xy;
                    }
                    let _e1227 = phi_24388_;
                    let _e1229 = ((_e1227 * 2f) - vec2<f32>(1f, 1f));
                    phi_24389_ = vec3<f32>(_e1229.x, _e1229.y, sqrt(clamp((1f - dot(_e1229, _e1229)), 0f, 1f)));
                } else {
                    phi_24389_ = ((_e1218.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1241 = phi_24389_;
                let _e1244 = global_10.member_4[2u];
                let _e1246 = (_e1241.xy * _e1244);
                phi_24574_ = normalize((((_e1211 * _e1246.x) + ((cross(_e961, _e1211) * select(1f, -1f, (_e1214 < 0f))) * _e1246.y)) + (_e961 * _e1241.z)));
            }
            let _e1257 = phi_24574_;
            phi_24573_ = _e1257;
        }
        let _e1259 = phi_24573_;
        phi_24572_ = _e1259;
    }
    let _e1261 = phi_24572_;
    let _e1264 = global_10.member_5[3u];
    let _e1265 = (_e1264 > 0.5f);
    if _e1265 {
        let _e1268 = global_10.member_1[2u];
        phi_24569_ = clamp(_e1268, 0f, 1f);
    } else {
        phi_24569_ = 0f;
    }
    let _e1271 = phi_24569_;
    phi_4760_ = _e1265;
    if _e1265 {
        let _e1272 = global_28;
        phi_4760_ = !(_e1272);
    }
    let _e1275 = phi_4760_;
    phi_25456_ = _e1261;
    if (_e1275 && (_e1271 <= 0f)) {
        phi_25456_ = -(_e1261);
    }
    let _e1280 = phi_25456_;
    let _e1282 = global.member_4;
    let _e1284 = normalize(_e1282.xyz);
    let _e1286 = global.member_6;
    let _e1287 = _e1286.xyz;
    let _e1288 = global_19;
    let _e1289 = (_e1287 - _e1288);
    let _e1290 = normalize(_e1289);
    let _e1292 = normalize((_e1284 + _e1290));
    let _e1293 = global_28;
    let _e1295 = (_e910 * select(-1f, 1f, _e1293));
    let _e1297 = global_29[0u];
    let _e1298 = (_e1297 > 0.5f);
    let _e1301 = global.member_5[3u];
    phi_25517_ = 1f;
    phi_25437_ = _e908;
    if ((_e1301 > 0.5f) && _e1298) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1307 = global.member_21[0u];
                let _e1308 = i32(_e1307);
                let _e1310 = global.member_20;
                let _e1315 = global.member_20[3u];
                let _e1316 = (dot(_e1310.xyz, _e1288) + _e1315);
                phi_24575_ = 0i;
                local_48 = _e1316;
                local_49 = _e1316;
                loop {
                    let _e1318 = phi_24575_;
                    local_29 = _e1318;
                    local_30 = _e1318;
                    local_31 = _e1318;
                    local_32 = _e1318;
                    local_33 = _e1318;
                    local_34 = _e1318;
                    local_35 = _e1318;
                    local_40 = _e1318;
                    local_41 = _e1318;
                    local_42 = _e1318;
                    let _e1320 = (_e1318 < (_e1308 - 1i));
                    phi_7433_ = _e1320;
                    if _e1320 {
                        let _e1323 = global.member_16[_e1318];
                        phi_7433_ = (_e1316 > _e1323);
                    }
                    let _e1326 = phi_7433_;
                    if _e1326 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24575_ = (_e1318 + 1i);
                    }
                }
                let _e1330 = local_29;
                let _e1332 = global.member_16[_e1330];
                if (_e1316 > _e1332) {
                    phi_24653_ = vec3<f32>(1f, 1f, 1f);
                    phi_24652_ = 1f;
                    break;
                }
                let _e1334 = dot(_e1295, _e1284);
                let _e1338 = sqrt(max((1f - (_e1334 * _e1334)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1342 = global.member_25[2u];
                        let _e1343 = (_e1342 <= 0f);
                        local_36 = _e1342;
                        local_43 = _e1343;
                        local_44 = _e1342;
                        if _e1343 {
                            let _e1346 = global.member_22[2u];
                            phi_24577_ = _e1346;
                            break;
                        }
                        let _e1349 = global.member_14[0i];
                        let _e1352 = local_30;
                        let _e1354 = global.member_14[_e1352];
                        let _e1374 = global.member_25[3u];
                        phi_24577_ = max((_e1374 * (length(vec3<f32>(_e1354[0].x, _e1354[1].x, _e1354[2].x)) / length(vec3<f32>(_e1349[0].x, _e1349[1].x, _e1349[2].x)))), min(_e1374, 1f));
                        break;
                    }
                }
                let _e1379 = phi_24577_;
                let _e1382 = local_31;
                let _e1384 = global.member_18[_e1382];
                let _e1389 = (_e1288 + (_e1295 * (_e1384 * (1f + (_e1379 * _e1338)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1393 = local_32;
                        let _e1395 = global.member_14[_e1393];
                        let _e1400 = (_e1395 * vec4<f32>(_e1389.x, _e1389.y, _e1389.z, 1f));
                        let _e1402 = (_e1400.x < 0f);
                        phi_7623_ = _e1402;
                        if !(_e1402) {
                            phi_7623_ = (_e1400.x > 1f);
                        }
                        let _e1406 = phi_7623_;
                        phi_7630_ = _e1406;
                        if !(_e1406) {
                            phi_7630_ = (_e1400.y < 0f);
                        }
                        let _e1411 = phi_7630_;
                        phi_7637_ = _e1411;
                        if !(_e1411) {
                            phi_7637_ = (_e1400.y > 1f);
                        }
                        let _e1416 = phi_7637_;
                        if _e1416 {
                            phi_24595_ = 1f;
                            break;
                        }
                        let _e1418 = local_33;
                        let _e1422 = local_34;
                        let _e1428 = global.member_23;
                        let _e1429 = _e1428.xy;
                        let _e1430 = (vec2<f32>(f32((_e1418 & 1i)), f32((_e1422 >> bitcast<u32>(1i)))) * _e1429);
                        let _e1435 = local_35;
                        let _e1437 = global.member_19[_e1435];
                        let _e1438 = (min(_e1400.z, 1f) - _e1437);
                        let _e1441 = (_e1430 + (_e1400.xy * _e1429));
                        let _e1443 = global.member_22;
                        let _e1444 = _e1443.xy;
                        let _e1445 = (_e1444 * 0.5f);
                        let _e1446 = (_e1430 + _e1445);
                        let _e1448 = ((_e1430 + _e1429) - _e1445);
                        let _e1453 = vec4<f32>(_e1446.x, _e1446.y, _e1448.x, _e1448.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1456 = local_36;
                                let _e1457 = i32(_e1456);
                                if (_e1457 > 0i) {
                                    let _e1460 = global_3;
                                    let _e1464 = global.member_10[3u];
                                    let _e1472 = (fract((52.982918f * fract(dot((_e1460.xy + vec2((5.588238f * _e1464))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24594_ = vec2<f32>(cos(_e1472), sin(_e1472));
                                    phi_24592_ = 0f;
                                    phi_24591_ = 0f;
                                    phi_24590_ = 0i;
                                    loop {
                                        let _e1479 = phi_24594_;
                                        let _e1481 = phi_24592_;
                                        let _e1483 = phi_24591_;
                                        let _e1485 = phi_24590_;
                                        local_37 = _e1483;
                                        local_38 = _e1481;
                                        if (_e1485 < _e1457) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1489 = ((f32(_e1485) + 0.5f) * (1f / f32(_e1457)));
                                            let _e1493 = (1f - (0.5f * _e1489));
                                            let _e1498 = clamp((_e1441 + ((_e1479 * sqrt(_e1489)) * (_e1444 * _e1379))), _e1453.xy, _e1453.zw);
                                            let _e1503 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1498.x, _e1498.y, _e1438).xy, _e1438);
                                            phi_24594_ = vec2<f32>(((_e1479.x * -0.7373688f) - (_e1479.y * 0.6754903f)), ((_e1479.x * 0.6754903f) + (_e1479.y * -0.7373688f)));
                                            phi_24592_ = (_e1481 + _e1493);
                                            phi_24591_ = (_e1483 + (_e1493 * _e1503));
                                            phi_24590_ = (_e1485 + 1i);
                                        }
                                    }
                                    let _e1518 = local_37;
                                    let _e1520 = local_38;
                                    phi_24593_ = (_e1518 / _e1520);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1525 = global.member_22[2u];
                                        let _e1526 = i32(_e1525);
                                        if (_e1526 <= 0i) {
                                            let _e1530 = clamp(_e1441, _e1453.xy, _e1453.zw);
                                            let _e1535 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1530.x, _e1530.y, _e1438).xy, _e1438);
                                            phi_24589_ = _e1535;
                                            break;
                                        }
                                        let _e1537 = ((_e1441 / _e1444) + vec2<f32>(0.5f, 0.5f));
                                        let _e1538 = floor(_e1537);
                                        let _e1539 = (_e1537 - _e1538);
                                        let _e1541 = (_e1526 == 1i);
                                        if _e1541 {
                                            let _e1542 = (_e1539 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1542);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1542);
                                            let _e1548 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1539) / _e1548) - vec2<f32>(1f, 1f));
                                            let _e1552 = local_24[1i];
                                            local_25[1i] = ((_e1539 / _e1552) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1556 = (_e1539 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1556);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1556);
                                            let _e1564 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1539 * 2f)) / _e1564) - vec2<f32>(2f, 2f));
                                            let _e1569 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1539) / _e1569);
                                            let _e1572 = local_24[2i];
                                            local_25[2i] = ((_e1539 / _e1572) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1577 = select(3i, 2i, _e1541);
                                        phi_24582_ = 0f;
                                        phi_24579_ = 0i;
                                        loop {
                                            let _e1579 = phi_24582_;
                                            let _e1581 = phi_24579_;
                                            local_39 = _e1579;
                                            if (_e1581 < _e1577) {
                                                phi_24588_ = _e1579;
                                                phi_24585_ = 0i;
                                                loop {
                                                    let _e1584 = phi_24588_;
                                                    let _e1586 = phi_24585_;
                                                    local_77 = _e1584;
                                                    if (_e1586 < _e1577) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1590 = local_25[_e1586][0u];
                                                        let _e1593 = local_25[_e1581][1u];
                                                        let _e1599 = clamp((_e1444 * ((_e1538 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1590, _e1593))), _e1453.xy, _e1453.zw);
                                                        let _e1602 = local_24[_e1586][0u];
                                                        let _e1605 = local_24[_e1581][1u];
                                                        let _e1611 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1599.x, _e1599.y, _e1438).xy, _e1438);
                                                        phi_24588_ = (_e1584 + ((_e1602 * _e1605) * _e1611));
                                                        phi_24585_ = (_e1586 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9007 = local_77;
                                                phi_24582_ = _e9007;
                                                phi_24579_ = (_e1581 + 1i);
                                            }
                                        }
                                        let _e1617 = local_39;
                                        phi_24589_ = (_e1617 * select(0.0069444445f, 0.0625f, _e1541));
                                        break;
                                    }
                                }
                                let _e1620 = phi_24589_;
                                phi_24593_ = _e1620;
                                break;
                            }
                        }
                        let _e1622 = phi_24593_;
                        phi_24595_ = _e1622;
                        break;
                    }
                }
                let _e1624 = phi_24595_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1626 = local_40;
                let _e1628 = local_26[_e1626];
                let _e1631 = local_41;
                let _e1633 = global.member_17[_e1631];
                phi_24650_ = _e1624;
                phi_24647_ = _e1628;
                if (_e1316 > _e1633) {
                    let _e1637 = ((_e1316 - _e1633) / (_e1332 - _e1633));
                    let _e1639 = local_42;
                    let _e1640 = (_e1639 + 1i);
                    if (_e1640 < _e1308) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1644 = local_43;
                                if _e1644 {
                                    let _e1647 = global.member_22[2u];
                                    phi_24606_ = _e1647;
                                    break;
                                }
                                let _e1650 = global.member_14[0i];
                                let _e1653 = global.member_14[_e1640];
                                let _e1673 = global.member_25[3u];
                                phi_24606_ = max((_e1673 * (length(vec3<f32>(_e1653[0].x, _e1653[1].x, _e1653[2].x)) / length(vec3<f32>(_e1650[0].x, _e1650[1].x, _e1650[2].x)))), min(_e1673, 1f));
                                break;
                            }
                        }
                        let _e1678 = phi_24606_;
                        let _e1681 = global.member_18[_e1640];
                        let _e1686 = (_e1288 + (_e1295 * (_e1681 * (1f + (_e1678 * _e1338)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1690 = global.member_14[_e1640];
                                let _e1695 = (_e1690 * vec4<f32>(_e1686.x, _e1686.y, _e1686.z, 1f));
                                let _e1697 = (_e1695.x < 0f);
                                phi_8109_ = _e1697;
                                if !(_e1697) {
                                    phi_8109_ = (_e1695.x > 1f);
                                }
                                let _e1701 = phi_8109_;
                                phi_8116_ = _e1701;
                                if !(_e1701) {
                                    phi_8116_ = (_e1695.y < 0f);
                                }
                                let _e1706 = phi_8116_;
                                phi_8123_ = _e1706;
                                if !(_e1706) {
                                    phi_8123_ = (_e1695.y > 1f);
                                }
                                let _e1711 = phi_8123_;
                                if _e1711 {
                                    phi_24625_ = 1f;
                                    break;
                                }
                                let _e1719 = global.member_23;
                                let _e1720 = _e1719.xy;
                                let _e1721 = (vec2<f32>(f32((_e1640 & 1i)), f32((_e1640 >> bitcast<u32>(1i)))) * _e1720);
                                let _e1726 = global.member_19[_e1640];
                                let _e1727 = (min(_e1695.z, 1f) - _e1726);
                                let _e1730 = (_e1721 + (_e1695.xy * _e1720));
                                let _e1732 = global.member_22;
                                let _e1733 = _e1732.xy;
                                let _e1734 = (_e1733 * 0.5f);
                                let _e1735 = (_e1721 + _e1734);
                                let _e1737 = ((_e1721 + _e1720) - _e1734);
                                let _e1742 = vec4<f32>(_e1735.x, _e1735.y, _e1737.x, _e1737.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1745 = local_44;
                                        let _e1746 = i32(_e1745);
                                        if (_e1746 > 0i) {
                                            let _e1749 = global_3;
                                            let _e1753 = global.member_10[3u];
                                            let _e1761 = (fract((52.982918f * fract(dot((_e1749.xy + vec2((5.588238f * _e1753))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24624_ = vec2<f32>(cos(_e1761), sin(_e1761));
                                            phi_24622_ = 0f;
                                            phi_24621_ = 0f;
                                            phi_24620_ = 0i;
                                            loop {
                                                let _e1768 = phi_24624_;
                                                let _e1770 = phi_24622_;
                                                let _e1772 = phi_24621_;
                                                let _e1774 = phi_24620_;
                                                local_45 = _e1772;
                                                local_46 = _e1770;
                                                if (_e1774 < _e1746) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1778 = ((f32(_e1774) + 0.5f) * (1f / f32(_e1746)));
                                                    let _e1782 = (1f - (0.5f * _e1778));
                                                    let _e1787 = clamp((_e1730 + ((_e1768 * sqrt(_e1778)) * (_e1733 * _e1678))), _e1742.xy, _e1742.zw);
                                                    let _e1792 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1787.x, _e1787.y, _e1727).xy, _e1727);
                                                    phi_24624_ = vec2<f32>(((_e1768.x * -0.7373688f) - (_e1768.y * 0.6754903f)), ((_e1768.x * 0.6754903f) + (_e1768.y * -0.7373688f)));
                                                    phi_24622_ = (_e1770 + _e1782);
                                                    phi_24621_ = (_e1772 + (_e1782 * _e1792));
                                                    phi_24620_ = (_e1774 + 1i);
                                                }
                                            }
                                            let _e1807 = local_45;
                                            let _e1809 = local_46;
                                            phi_24623_ = (_e1807 / _e1809);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1814 = global.member_22[2u];
                                                let _e1815 = i32(_e1814);
                                                if (_e1815 <= 0i) {
                                                    let _e1819 = clamp(_e1730, _e1742.xy, _e1742.zw);
                                                    let _e1824 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1819.x, _e1819.y, _e1727).xy, _e1727);
                                                    phi_24619_ = _e1824;
                                                    break;
                                                }
                                                let _e1826 = ((_e1730 / _e1733) + vec2<f32>(0.5f, 0.5f));
                                                let _e1827 = floor(_e1826);
                                                let _e1828 = (_e1826 - _e1827);
                                                let _e1830 = (_e1815 == 1i);
                                                if _e1830 {
                                                    let _e1831 = (_e1828 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1831);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1831);
                                                    let _e1837 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1828) / _e1837) - vec2<f32>(1f, 1f));
                                                    let _e1841 = local_22[1i];
                                                    local_23[1i] = ((_e1828 / _e1841) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1845 = (_e1828 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1845);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1845);
                                                    let _e1853 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1828 * 2f)) / _e1853) - vec2<f32>(2f, 2f));
                                                    let _e1858 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1828) / _e1858);
                                                    let _e1861 = local_22[2i];
                                                    local_23[2i] = ((_e1828 / _e1861) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1866 = select(3i, 2i, _e1830);
                                                phi_24612_ = 0f;
                                                phi_24609_ = 0i;
                                                loop {
                                                    let _e1868 = phi_24612_;
                                                    let _e1870 = phi_24609_;
                                                    local_47 = _e1868;
                                                    if (_e1870 < _e1866) {
                                                        phi_24618_ = _e1868;
                                                        phi_24615_ = 0i;
                                                        loop {
                                                            let _e1873 = phi_24618_;
                                                            let _e1875 = phi_24615_;
                                                            local_78 = _e1873;
                                                            if (_e1875 < _e1866) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1879 = local_23[_e1875][0u];
                                                                let _e1882 = local_23[_e1870][1u];
                                                                let _e1888 = clamp((_e1733 * ((_e1827 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1879, _e1882))), _e1742.xy, _e1742.zw);
                                                                let _e1891 = local_22[_e1875][0u];
                                                                let _e1894 = local_22[_e1870][1u];
                                                                let _e1900 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1888.x, _e1888.y, _e1727).xy, _e1727);
                                                                phi_24618_ = (_e1873 + ((_e1891 * _e1894) * _e1900));
                                                                phi_24615_ = (_e1875 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9032 = local_78;
                                                        phi_24612_ = _e9032;
                                                        phi_24609_ = (_e1870 + 1i);
                                                    }
                                                }
                                                let _e1906 = local_47;
                                                phi_24619_ = (_e1906 * select(0.0069444445f, 0.0625f, _e1830));
                                                break;
                                            }
                                        }
                                        let _e1909 = phi_24619_;
                                        phi_24623_ = _e1909;
                                        break;
                                    }
                                }
                                let _e1911 = phi_24623_;
                                phi_24625_ = _e1911;
                                break;
                            }
                        }
                        let _e1913 = phi_24625_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1916 = local_27[_e1640];
                        phi_24651_ = mix(_e1624, _e1913, _e1637);
                        phi_24648_ = mix(_e1628, _e1916, vec3(_e1637));
                    } else {
                        phi_24651_ = mix(_e1624, 1f, _e1637);
                        phi_24648_ = _e1628;
                    }
                    let _e1921 = phi_24651_;
                    let _e1923 = phi_24648_;
                    phi_24650_ = _e1921;
                    phi_24647_ = _e1923;
                }
                let _e1925 = phi_24650_;
                let _e1927 = phi_24647_;
                let _e1930 = global.member_22[3u];
                phi_24653_ = select(vec3<f32>(1f, 1f, 1f), _e1927, vec3((_e1930 > 0.5f)));
                phi_24652_ = _e1925;
                break;
            }
        }
        let _e1935 = phi_24653_;
        let _e1937 = phi_24652_;
        phi_25518_ = _e1937;
        if (_e1937 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1941 = smoothstep(0f, 0.1f, dot(_e1295, _e1284));
                    let _e1944 = global.member_21[1u];
                    if ((_e1944 < 0.5f) || (_e1941 <= 0f)) {
                        phi_24698_ = 1f;
                        break;
                    }
                    let _e1950 = global.member_24[3u];
                    let _e1951 = i32(_e1950);
                    let _e1952 = global_3;
                    let _e1954 = vec2<i32>(_e1952.xy);
                    let _e1964 = i32(_e1944);
                    let _e1966 = local_48;
                    phi_24683_ = 0f;
                    phi_24682_ = 0f;
                    phi_24681_ = -1i;
                    loop {
                        let _e1970 = phi_24683_;
                        let _e1972 = phi_24682_;
                        let _e1974 = phi_24681_;
                        local_50 = _e1972;
                        local_51 = _e1972;
                        local_52 = _e1970;
                        if (_e1974 <= 1i) {
                            phi_24693_ = _e1972;
                            phi_24689_ = _e1970;
                            phi_24684_ = -1i;
                            loop {
                                let _e1977 = phi_24693_;
                                let _e1979 = phi_24689_;
                                let _e1981 = phi_24684_;
                                local_79 = _e1979;
                                local_80 = _e1977;
                                if (_e1981 <= 1i) {
                                    let _e1984 = ((_e1954 >> bitcast<vec2<u32>>(vec2(_e1951))) + vec2<i32>(_e1981, _e1974));
                                    let _e1986 = (_e1984.x < 0i);
                                    phi_8606_ = _e1986;
                                    if !(_e1986) {
                                        phi_8606_ = (_e1984.y < 0i);
                                    }
                                    let _e1991 = phi_8606_;
                                    phi_8614_ = _e1991;
                                    if !(_e1991) {
                                        phi_8614_ = (_e1984.x >= _e1964);
                                    }
                                    let _e1995 = phi_8614_;
                                    if _e1995 {
                                        phi_26676_ = _e1977;
                                        phi_26675_ = _e1979;
                                        continue;
                                    }
                                    let _e2000 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1954) / vec2(f32((1i << bitcast<u32>(_e1951))))) - vec2<f32>(_e1984)))), vec2<f32>(0f, 0f));
                                    let _e2003 = (_e2000.x * _e2000.y);
                                    let _e2009 = global_4.member[((_e1984.y * _e1964) + _e1984.x)];
                                    let _e2010 = (_e2003 <= 0f);
                                    phi_8651_ = _e2010;
                                    if !(_e2010) {
                                        let _e2015 = local_49;
                                        phi_8651_ = (abs((bitcast<f32>((_e2009 & 4294967040u)) - _e2015)) > ((0.01f * _e1966) + 0.002f));
                                    }
                                    let _e2020 = phi_8651_;
                                    if _e2020 {
                                        phi_26676_ = _e1977;
                                        phi_26675_ = _e1979;
                                        continue;
                                    }
                                    phi_26676_ = (_e1977 + _e2003);
                                    phi_26675_ = (_e1979 + (_e2003 * f32((_e2009 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2027 = phi_26676_;
                                    let _e2029 = phi_26675_;
                                    phi_24693_ = _e2027;
                                    phi_24689_ = _e2029;
                                    phi_24684_ = (_e1981 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9049 = local_79;
                            phi_24683_ = _e9049;
                            let _e9052 = local_80;
                            phi_24682_ = _e9052;
                            phi_24681_ = (_e1974 + 1i);
                        }
                    }
                    let _e2033 = local_50;
                    if (_e2033 <= 0f) {
                        phi_24698_ = 1f;
                        break;
                    }
                    let _e2036 = local_51;
                    let _e2039 = local_52;
                    phi_24698_ = mix(1f, (_e2039 / (255f * _e2036)), _e1941);
                    break;
                }
            }
            let _e2043 = phi_24698_;
            phi_25518_ = (_e1937 * _e2043);
        }
        let _e2046 = phi_25518_;
        phi_25517_ = _e2046;
        phi_25437_ = (_e908 * _e1935);
    }
    let _e2049 = phi_25517_;
    let _e2051 = phi_25437_;
    let _e2053 = global.member_5;
    let _e2057 = global.member_4[3u];
    let _e2058 = (_e2053.xyz * _e2057);
    let _e2059 = (_e913 > 0.5f);
    if _e2059 {
        phi_25129_ = 1f;
    } else {
        let _e2062 = global_10.member_4[3u];
        if _e312 {
            phi_25024_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e2067 = textureSampleGrad(global_24, global_7, _e460, _e458.xy, _e458.zw);
                phi_25024_ = (_e2067 * _e462.x);
            }
            let _e2070 = phi_25024_;
            phi_25126_ = _e2070;
            if (_e462.y > 0f) {
                let _e2075 = textureSampleGrad(global_24, global_7, _e456, _e454.xy, _e454.zw);
                phi_25126_ = (_e2070 + (_e2075 * _e462.y));
            }
            let _e2079 = phi_25126_;
            phi_25127_ = _e2079;
            if (_e462.z > 0f) {
                let _e2084 = textureSampleGrad(global_24, global_7, _e452, _e450.xy, _e450.zw);
                phi_25127_ = (_e2079 + (_e2084 * _e462.z));
            }
            let _e2088 = phi_25127_;
            phi_25128_ = _e2088;
        } else {
            let _e2089 = textureSample(global_24, global_7, _e308);
            phi_25128_ = _e2089;
        }
        let _e2091 = phi_25128_;
        phi_25129_ = (1f + (_e2062 * (_e2091.x - 1f)));
    }
    let _e2097 = phi_25129_;
    phi_25235_ = _e2097;
    if _e914 {
        let _e2100 = global_10.member_4[3u];
        if _e312 {
            phi_25154_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e2105 = textureSampleGrad(global_30, global_7, _e460, _e458.xy, _e458.zw);
                phi_25154_ = (_e2105 * _e462.x);
            }
            let _e2108 = phi_25154_;
            phi_25166_ = _e2108;
            if (_e462.y > 0f) {
                let _e2113 = textureSampleGrad(global_30, global_7, _e456, _e454.xy, _e454.zw);
                phi_25166_ = (_e2108 + (_e2113 * _e462.y));
            }
            let _e2117 = phi_25166_;
            phi_25167_ = _e2117;
            if (_e462.z > 0f) {
                let _e2122 = textureSampleGrad(global_30, global_7, _e452, _e450.xy, _e450.zw);
                phi_25167_ = (_e2117 + (_e2122 * _e462.z));
            }
            let _e2126 = phi_25167_;
            phi_25168_ = _e2126;
        } else {
            let _e2127 = textureSample(global_30, global_7, _e308);
            phi_25168_ = _e2127;
        }
        let _e2129 = phi_25168_;
        phi_25235_ = ((1f + (_e2100 * (_e2129.x - 1f))) * _e957.w);
    }
    let _e2137 = phi_25235_;
    let _e2139 = global_12[3u];
    let _e2140 = abs(_e2139);
    phi_25620_ = _e2137;
    if (_e2140 > 0f) {
        phi_25620_ = (_e2137 * min(_e2140, 1f));
    }
    let _e2145 = phi_25620_;
    if !(_e1265) {
        let _e2147 = dot(_e1280, _e1284);
        let _e2154 = global_10.member_1[3u];
        let _e2158 = global_10.member_1[2u];
        let _e2165 = global.member_29[0u];
        let _e2166 = (_e2165 > 0.5f);
        if _e2166 {
            let _e2168 = global.member_29;
            let _e2175 = ((_e2168.z * _e1280.x) - (_e2168.w * _e1280.z));
            let _e2179 = ((_e2168.w * _e1280.x) + (_e2168.z * _e1280.z));
            let _e2183 = (1.092548f * _e2175);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1280.y), (0.488603f * _e2179), (0.488603f * _e2175), (_e2183 * _e1280.y), ((1.092548f * _e1280.y) * _e2179), (0.315392f * (((3f * _e2179) * _e2179) - 1f)), (_e2183 * _e2179), (0.546274f * ((_e2175 * _e2175) - (_e1280.y * _e1280.y))));
            phi_26177_ = vec3<f32>(0f, 0f, 0f);
            phi_26176_ = 0i;
            loop {
                let _e2198 = phi_26177_;
                let _e2200 = phi_26176_;
                local_53 = _e2198;
                if (_e2200 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2204 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2200, 0i)), 0i);
                    let _e2207 = local_21[_e2200];
                    phi_26177_ = (_e2198 + (_e2204.xyz * _e2207));
                    phi_26176_ = (_e2200 + 1i);
                }
            }
            let _e2212 = local_53;
            let _e2216 = global.member_29[1u];
            phi_26178_ = (max(_e2212, vec3<f32>(0f, 0f, 0f)) * _e2216);
        } else {
            let _e2219 = global.member_9;
            let _e2222 = global.member_8;
            let _e2231 = global.member_8[3u];
            phi_26178_ = (mix(_e2219.xyz, _e2222.xyz, vec3(((_e1280.y * 0.5f) + 0.5f))) * _e2231);
        }
        let _e2234 = phi_26178_;
        let _e2240 = ((_e2051 * ((_e2234 * _e2145) + ((_e2058 * max(_e2147, 0f)) * _e2049))) + ((_e2058 * ((pow(max(dot(_e1280, _e1292), 0f), _e2154) * _e2158) * step(0f, _e2147))) * _e2049));
        let _e2243 = global.member_34[1u];
        phi_26205_ = _e2240;
        if (_e2243 > 0.5f) {
            if _e2166 {
                let _e2246 = global.member_29;
                let _e2253 = ((_e2246.z * _e1280.x) - (_e2246.w * _e1280.z));
                let _e2257 = ((_e2246.w * _e1280.x) + (_e2246.z * _e1280.z));
                let _e2261 = (1.092548f * _e2253);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1280.y), (0.488603f * _e2257), (0.488603f * _e2253), (_e2261 * _e1280.y), ((1.092548f * _e1280.y) * _e2257), (0.315392f * (((3f * _e2257) * _e2257) - 1f)), (_e2261 * _e2257), (0.546274f * ((_e2253 * _e2253) - (_e1280.y * _e1280.y))));
                phi_26188_ = vec3<f32>(0f, 0f, 0f);
                phi_26187_ = 0i;
                loop {
                    let _e2276 = phi_26188_;
                    let _e2278 = phi_26187_;
                    local_54 = _e2276;
                    if (_e2278 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2282 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2278, 0i)), 0i);
                        let _e2285 = local_20[_e2278];
                        phi_26188_ = (_e2276 + (_e2282.xyz * _e2285));
                        phi_26187_ = (_e2278 + 1i);
                    }
                }
                let _e2290 = local_54;
                let _e2294 = global.member_29[1u];
                phi_26189_ = (max(_e2290, vec3<f32>(0f, 0f, 0f)) * _e2294);
            } else {
                let _e2297 = global.member_9;
                let _e2300 = global.member_8;
                let _e2309 = global.member_8[3u];
                phi_26189_ = (mix(_e2297.xyz, _e2300.xyz, vec3(((_e1280.y * 0.5f) + 0.5f))) * _e2309);
            }
            let _e2312 = phi_26189_;
            let _e2316 = global.member_34[0u];
            phi_26195_ = _e2312;
            phi_26194_ = 0i;
            loop {
                let _e2319 = phi_26195_;
                let _e2321 = phi_26194_;
                local_55 = _e2319;
                if (_e2321 < i32(_e2243)) {
                    let _e2324 = (8i * (i32(_e2316) + _e2321));
                    let _e2328 = global_5.member[(_e2324 + 3i)];
                    let _e2329 = bitcast<vec4<f32>>(_e2328);
                    let _e2332 = global_5.member[_e2324];
                    let _e2333 = bitcast<vec4<f32>>(_e2332);
                    let _e2337 = global_5.member[(_e2324 + 1i)];
                    let _e2338 = bitcast<vec4<f32>>(_e2337);
                    let _e2342 = global_5.member[(_e2324 + 2i)];
                    let _e2343 = bitcast<vec4<f32>>(_e2342);
                    let _e2344 = _e2333.xyz;
                    let _e2348 = _e2338.xyz;
                    let _e2352 = _e2343.xyz;
                    let _e2356 = vec3<f32>((dot(_e2344, _e1288) + _e2333.w), (dot(_e2348, _e1288) + _e2338.w), (dot(_e2352, _e1288) + _e2343.w));
                    let _e2357 = _e2329.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2361 = (_e2357 - abs(_e2356));
                            let _e2366 = min(_e2361.x, min(_e2361.y, _e2361.z));
                            if (_e2366 <= 0f) {
                                phi_26664_ = 0f;
                                break;
                            }
                            if (_e2329.w <= 0f) {
                                phi_26664_ = 1f;
                                break;
                            }
                            let _e2370 = min((_e2366 / _e2329.w), 1f);
                            phi_26664_ = ((_e2370 * _e2370) * (3f - (2f * _e2370)));
                            break;
                        }
                    }
                    let _e2376 = phi_26664_;
                    if (_e2376 <= 0f) {
                        phi_26707_ = _e2319;
                        continue;
                    }
                    let _e2381 = global_5.member[(_e2324 + 4i)];
                    let _e2383 = bitcast<vec4<f32>>(_e2381).xyz;
                    let _e2387 = global_5.member[(_e2324 + 5i)];
                    let _e2388 = bitcast<vec4<f32>>(_e2387);
                    let _e2393 = global_5.member[(_e2324 + 6i)][0u];
                    let _e2394 = bitcast<i32>(_e2393);
                    let _e2395 = dot(_e2344, _e1280);
                    let _e2396 = dot(_e2348, _e1280);
                    let _e2397 = dot(_e2352, _e1280);
                    let _e2398 = vec3<f32>(_e2395, _e2396, _e2397);
                    let _e2404 = ((_e1288 + (_e1280 * _e2388.x)) + (_e1290 * _e2388.y));
                    let _e2419 = clamp(((((vec3<f32>((dot(_e2344, _e2404) + _e2333.w), (dot(_e2348, _e2404) + _e2338.w), (dot(_e2352, _e2404) + _e2343.w)) + _e2357) / max((_e2357 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2383) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2383 - vec3<f32>(1f, 1f, 1f)));
                    let _e2420 = vec3<i32>(_e2383);
                    let _e2424 = min(vec3<i32>(_e2419), max((_e2420 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2426 = (_e2419 - vec3<f32>(_e2424));
                    let _e2427 = (0.488603f * _e2396);
                    let _e2428 = (0.488603f * _e2397);
                    let _e2429 = (0.488603f * _e2395);
                    let _e2430 = (1.092548f * _e2395);
                    let _e2431 = (_e2430 * _e2396);
                    let _e2433 = ((1.092548f * _e2396) * _e2397);
                    let _e2437 = (0.315392f * (((3f * _e2397) * _e2397) - 1f));
                    let _e2438 = (_e2430 * _e2397);
                    let _e2442 = (0.546274f * ((_e2395 * _e2395) - (_e2396 * _e2396)));
                    let _e2443 = (_e2420 - vec3<i32>(1i, 1i, 1i));
                    let _e2444 = min(_e2424, _e2443);
                    let _e2455 = (_e2394 + ((_e2444.x + (_e2420.x * (_e2444.y + (_e2420.y * _e2444.z)))) * 4i));
                    let _e2456 = (vec3<f32>(1f, 1f, 1f) - _e2426);
                    let _e2463 = ((((((vec3<f32>(_e2444) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2383) * _e2357) * 2f) - _e2357) - _e2356);
                    let _e2469 = (dot((_e2463 * inverseSqrt(max(dot(_e2463, _e2463), 0.0000000001f))), _e2398) + 1f);
                    let _e2472 = (_e2456.x * _e2456.y);
                    let _e2479 = (_e2455 + 3i);
                    let _e2483 = global_5.member[_e2479][1u];
                    let _e2488 = (((_e2472 * _e2456.z) * ((0.25f * (_e2469 * _e2469)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2483).y > 0.5f)));
                    let _e2491 = global_5.member[_e2455];
                    let _e2495 = global_5.member[(_e2455 + 1i)];
                    let _e2499 = global_5.member[(_e2455 + 2i)];
                    let _e2502 = global_5.member[_e2479];
                    let _e2504 = unpack2x16float(_e2491.x);
                    let _e2506 = unpack2x16float(_e2491.y);
                    let _e2508 = unpack2x16float(_e2491.z);
                    let _e2510 = unpack2x16float(_e2491.w);
                    let _e2512 = unpack2x16float(_e2495.x);
                    let _e2514 = unpack2x16float(_e2495.y);
                    let _e2516 = unpack2x16float(_e2495.z);
                    let _e2518 = unpack2x16float(_e2495.w);
                    let _e2520 = unpack2x16float(_e2499.x);
                    let _e2522 = unpack2x16float(_e2499.y);
                    let _e2524 = unpack2x16float(_e2499.z);
                    let _e2526 = unpack2x16float(_e2499.w);
                    let _e2528 = unpack2x16float(_e2502.x);
                    let _e2584 = ((((((((((vec3<f32>(_e2504.x, _e2504.y, _e2506.x) * 0.282095f) + (vec3<f32>(_e2506.y, _e2508.x, _e2508.y) * _e2427)) + (vec3<f32>(_e2510.x, _e2510.y, _e2512.x) * _e2428)) + (vec3<f32>(_e2512.y, _e2514.x, _e2514.y) * _e2429)) + (vec3<f32>(_e2516.x, _e2516.y, _e2518.x) * _e2431)) + (vec3<f32>(_e2518.y, _e2520.x, _e2520.y) * _e2433)) + (vec3<f32>(_e2522.x, _e2522.y, _e2524.x) * _e2437)) + (vec3<f32>(_e2524.y, _e2526.x, _e2526.y) * _e2438)) + (vec3<f32>(_e2528.x, _e2528.y, unpack2x16float(_e2502.y).x) * _e2442)) * _e2488);
                    let _e2590 = min((_e2424 + vec3<i32>(1i, 0i, 0i)), _e2443);
                    let _e2599 = (_e2394 + ((_e2590.x + (_e2420.x * (_e2590.y + (_e2420.y * _e2590.z)))) * 4i));
                    let _e2606 = ((((((vec3<f32>(_e2590) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2383) * _e2357) * 2f) - _e2357) - _e2356);
                    let _e2612 = (dot((_e2606 * inverseSqrt(max(dot(_e2606, _e2606), 0.0000000001f))), _e2398) + 1f);
                    let _e2614 = (_e2426.x * _e2456.y);
                    let _e2620 = (_e2599 + 3i);
                    let _e2624 = global_5.member[_e2620][1u];
                    let _e2629 = (((_e2614 * _e2456.z) * ((0.25f * (_e2612 * _e2612)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2624).y > 0.5f)));
                    let _e2632 = global_5.member[_e2599];
                    let _e2636 = global_5.member[(_e2599 + 1i)];
                    let _e2640 = global_5.member[(_e2599 + 2i)];
                    let _e2643 = global_5.member[_e2620];
                    let _e2645 = unpack2x16float(_e2632.x);
                    let _e2647 = unpack2x16float(_e2632.y);
                    let _e2649 = unpack2x16float(_e2632.z);
                    let _e2651 = unpack2x16float(_e2632.w);
                    let _e2653 = unpack2x16float(_e2636.x);
                    let _e2655 = unpack2x16float(_e2636.y);
                    let _e2657 = unpack2x16float(_e2636.z);
                    let _e2659 = unpack2x16float(_e2636.w);
                    let _e2661 = unpack2x16float(_e2640.x);
                    let _e2663 = unpack2x16float(_e2640.y);
                    let _e2665 = unpack2x16float(_e2640.z);
                    let _e2667 = unpack2x16float(_e2640.w);
                    let _e2669 = unpack2x16float(_e2643.x);
                    let _e2725 = ((((((((((vec3<f32>(_e2645.x, _e2645.y, _e2647.x) * 0.282095f) + (vec3<f32>(_e2647.y, _e2649.x, _e2649.y) * _e2427)) + (vec3<f32>(_e2651.x, _e2651.y, _e2653.x) * _e2428)) + (vec3<f32>(_e2653.y, _e2655.x, _e2655.y) * _e2429)) + (vec3<f32>(_e2657.x, _e2657.y, _e2659.x) * _e2431)) + (vec3<f32>(_e2659.y, _e2661.x, _e2661.y) * _e2433)) + (vec3<f32>(_e2663.x, _e2663.y, _e2665.x) * _e2437)) + (vec3<f32>(_e2665.y, _e2667.x, _e2667.y) * _e2438)) + (vec3<f32>(_e2669.x, _e2669.y, unpack2x16float(_e2643.y).x) * _e2442)) * _e2629);
                    let _e2732 = min((_e2424 + vec3<i32>(0i, 1i, 0i)), _e2443);
                    let _e2741 = (_e2394 + ((_e2732.x + (_e2420.x * (_e2732.y + (_e2420.y * _e2732.z)))) * 4i));
                    let _e2748 = ((((((vec3<f32>(_e2732) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2383) * _e2357) * 2f) - _e2357) - _e2356);
                    let _e2754 = (dot((_e2748 * inverseSqrt(max(dot(_e2748, _e2748), 0.0000000001f))), _e2398) + 1f);
                    let _e2756 = (_e2456.x * _e2426.y);
                    let _e2762 = (_e2741 + 3i);
                    let _e2766 = global_5.member[_e2762][1u];
                    let _e2771 = (((_e2756 * _e2456.z) * ((0.25f * (_e2754 * _e2754)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2766).y > 0.5f)));
                    let _e2774 = global_5.member[_e2741];
                    let _e2778 = global_5.member[(_e2741 + 1i)];
                    let _e2782 = global_5.member[(_e2741 + 2i)];
                    let _e2785 = global_5.member[_e2762];
                    let _e2787 = unpack2x16float(_e2774.x);
                    let _e2789 = unpack2x16float(_e2774.y);
                    let _e2791 = unpack2x16float(_e2774.z);
                    let _e2793 = unpack2x16float(_e2774.w);
                    let _e2795 = unpack2x16float(_e2778.x);
                    let _e2797 = unpack2x16float(_e2778.y);
                    let _e2799 = unpack2x16float(_e2778.z);
                    let _e2801 = unpack2x16float(_e2778.w);
                    let _e2803 = unpack2x16float(_e2782.x);
                    let _e2805 = unpack2x16float(_e2782.y);
                    let _e2807 = unpack2x16float(_e2782.z);
                    let _e2809 = unpack2x16float(_e2782.w);
                    let _e2811 = unpack2x16float(_e2785.x);
                    let _e2867 = ((((((((((vec3<f32>(_e2787.x, _e2787.y, _e2789.x) * 0.282095f) + (vec3<f32>(_e2789.y, _e2791.x, _e2791.y) * _e2427)) + (vec3<f32>(_e2793.x, _e2793.y, _e2795.x) * _e2428)) + (vec3<f32>(_e2795.y, _e2797.x, _e2797.y) * _e2429)) + (vec3<f32>(_e2799.x, _e2799.y, _e2801.x) * _e2431)) + (vec3<f32>(_e2801.y, _e2803.x, _e2803.y) * _e2433)) + (vec3<f32>(_e2805.x, _e2805.y, _e2807.x) * _e2437)) + (vec3<f32>(_e2807.y, _e2809.x, _e2809.y) * _e2438)) + (vec3<f32>(_e2811.x, _e2811.y, unpack2x16float(_e2785.y).x) * _e2442)) * _e2771);
                    let _e2874 = min((_e2424 + vec3<i32>(1i, 1i, 0i)), _e2443);
                    let _e2883 = (_e2394 + ((_e2874.x + (_e2420.x * (_e2874.y + (_e2420.y * _e2874.z)))) * 4i));
                    let _e2890 = ((((((vec3<f32>(_e2874) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2383) * _e2357) * 2f) - _e2357) - _e2356);
                    let _e2896 = (dot((_e2890 * inverseSqrt(max(dot(_e2890, _e2890), 0.0000000001f))), _e2398) + 1f);
                    let _e2897 = (_e2426.x * _e2426.y);
                    let _e2903 = (_e2883 + 3i);
                    let _e2907 = global_5.member[_e2903][1u];
                    let _e2912 = (((_e2897 * _e2456.z) * ((0.25f * (_e2896 * _e2896)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2907).y > 0.5f)));
                    let _e2915 = global_5.member[_e2883];
                    let _e2919 = global_5.member[(_e2883 + 1i)];
                    let _e2923 = global_5.member[(_e2883 + 2i)];
                    let _e2926 = global_5.member[_e2903];
                    let _e2928 = unpack2x16float(_e2915.x);
                    let _e2930 = unpack2x16float(_e2915.y);
                    let _e2932 = unpack2x16float(_e2915.z);
                    let _e2934 = unpack2x16float(_e2915.w);
                    let _e2936 = unpack2x16float(_e2919.x);
                    let _e2938 = unpack2x16float(_e2919.y);
                    let _e2940 = unpack2x16float(_e2919.z);
                    let _e2942 = unpack2x16float(_e2919.w);
                    let _e2944 = unpack2x16float(_e2923.x);
                    let _e2946 = unpack2x16float(_e2923.y);
                    let _e2948 = unpack2x16float(_e2923.z);
                    let _e2950 = unpack2x16float(_e2923.w);
                    let _e2952 = unpack2x16float(_e2926.x);
                    let _e3008 = ((((((((((vec3<f32>(_e2928.x, _e2928.y, _e2930.x) * 0.282095f) + (vec3<f32>(_e2930.y, _e2932.x, _e2932.y) * _e2427)) + (vec3<f32>(_e2934.x, _e2934.y, _e2936.x) * _e2428)) + (vec3<f32>(_e2936.y, _e2938.x, _e2938.y) * _e2429)) + (vec3<f32>(_e2940.x, _e2940.y, _e2942.x) * _e2431)) + (vec3<f32>(_e2942.y, _e2944.x, _e2944.y) * _e2433)) + (vec3<f32>(_e2946.x, _e2946.y, _e2948.x) * _e2437)) + (vec3<f32>(_e2948.y, _e2950.x, _e2950.y) * _e2438)) + (vec3<f32>(_e2952.x, _e2952.y, unpack2x16float(_e2926.y).x) * _e2442)) * _e2912);
                    let _e3015 = min((_e2424 + vec3<i32>(0i, 0i, 1i)), _e2443);
                    let _e3024 = (_e2394 + ((_e3015.x + (_e2420.x * (_e3015.y + (_e2420.y * _e3015.z)))) * 4i));
                    let _e3031 = ((((((vec3<f32>(_e3015) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2383) * _e2357) * 2f) - _e2357) - _e2356);
                    let _e3037 = (dot((_e3031 * inverseSqrt(max(dot(_e3031, _e3031), 0.0000000001f))), _e2398) + 1f);
                    let _e3044 = (_e3024 + 3i);
                    let _e3048 = global_5.member[_e3044][1u];
                    let _e3053 = (((_e2472 * _e2426.z) * ((0.25f * (_e3037 * _e3037)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3048).y > 0.5f)));
                    let _e3056 = global_5.member[_e3024];
                    let _e3060 = global_5.member[(_e3024 + 1i)];
                    let _e3064 = global_5.member[(_e3024 + 2i)];
                    let _e3067 = global_5.member[_e3044];
                    let _e3069 = unpack2x16float(_e3056.x);
                    let _e3071 = unpack2x16float(_e3056.y);
                    let _e3073 = unpack2x16float(_e3056.z);
                    let _e3075 = unpack2x16float(_e3056.w);
                    let _e3077 = unpack2x16float(_e3060.x);
                    let _e3079 = unpack2x16float(_e3060.y);
                    let _e3081 = unpack2x16float(_e3060.z);
                    let _e3083 = unpack2x16float(_e3060.w);
                    let _e3085 = unpack2x16float(_e3064.x);
                    let _e3087 = unpack2x16float(_e3064.y);
                    let _e3089 = unpack2x16float(_e3064.z);
                    let _e3091 = unpack2x16float(_e3064.w);
                    let _e3093 = unpack2x16float(_e3067.x);
                    let _e3149 = ((((((((((vec3<f32>(_e3069.x, _e3069.y, _e3071.x) * 0.282095f) + (vec3<f32>(_e3071.y, _e3073.x, _e3073.y) * _e2427)) + (vec3<f32>(_e3075.x, _e3075.y, _e3077.x) * _e2428)) + (vec3<f32>(_e3077.y, _e3079.x, _e3079.y) * _e2429)) + (vec3<f32>(_e3081.x, _e3081.y, _e3083.x) * _e2431)) + (vec3<f32>(_e3083.y, _e3085.x, _e3085.y) * _e2433)) + (vec3<f32>(_e3087.x, _e3087.y, _e3089.x) * _e2437)) + (vec3<f32>(_e3089.y, _e3091.x, _e3091.y) * _e2438)) + (vec3<f32>(_e3093.x, _e3093.y, unpack2x16float(_e3067.y).x) * _e2442)) * _e3053);
                    let _e3156 = min((_e2424 + vec3<i32>(1i, 0i, 1i)), _e2443);
                    let _e3165 = (_e2394 + ((_e3156.x + (_e2420.x * (_e3156.y + (_e2420.y * _e3156.z)))) * 4i));
                    let _e3172 = ((((((vec3<f32>(_e3156) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2383) * _e2357) * 2f) - _e2357) - _e2356);
                    let _e3178 = (dot((_e3172 * inverseSqrt(max(dot(_e3172, _e3172), 0.0000000001f))), _e2398) + 1f);
                    let _e3184 = (_e3165 + 3i);
                    let _e3188 = global_5.member[_e3184][1u];
                    let _e3193 = (((_e2614 * _e2426.z) * ((0.25f * (_e3178 * _e3178)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3188).y > 0.5f)));
                    let _e3196 = global_5.member[_e3165];
                    let _e3200 = global_5.member[(_e3165 + 1i)];
                    let _e3204 = global_5.member[(_e3165 + 2i)];
                    let _e3207 = global_5.member[_e3184];
                    let _e3209 = unpack2x16float(_e3196.x);
                    let _e3211 = unpack2x16float(_e3196.y);
                    let _e3213 = unpack2x16float(_e3196.z);
                    let _e3215 = unpack2x16float(_e3196.w);
                    let _e3217 = unpack2x16float(_e3200.x);
                    let _e3219 = unpack2x16float(_e3200.y);
                    let _e3221 = unpack2x16float(_e3200.z);
                    let _e3223 = unpack2x16float(_e3200.w);
                    let _e3225 = unpack2x16float(_e3204.x);
                    let _e3227 = unpack2x16float(_e3204.y);
                    let _e3229 = unpack2x16float(_e3204.z);
                    let _e3231 = unpack2x16float(_e3204.w);
                    let _e3233 = unpack2x16float(_e3207.x);
                    let _e3289 = ((((((((((vec3<f32>(_e3209.x, _e3209.y, _e3211.x) * 0.282095f) + (vec3<f32>(_e3211.y, _e3213.x, _e3213.y) * _e2427)) + (vec3<f32>(_e3215.x, _e3215.y, _e3217.x) * _e2428)) + (vec3<f32>(_e3217.y, _e3219.x, _e3219.y) * _e2429)) + (vec3<f32>(_e3221.x, _e3221.y, _e3223.x) * _e2431)) + (vec3<f32>(_e3223.y, _e3225.x, _e3225.y) * _e2433)) + (vec3<f32>(_e3227.x, _e3227.y, _e3229.x) * _e2437)) + (vec3<f32>(_e3229.y, _e3231.x, _e3231.y) * _e2438)) + (vec3<f32>(_e3233.x, _e3233.y, unpack2x16float(_e3207.y).x) * _e2442)) * _e3193);
                    let _e3296 = min((_e2424 + vec3<i32>(0i, 1i, 1i)), _e2443);
                    let _e3305 = (_e2394 + ((_e3296.x + (_e2420.x * (_e3296.y + (_e2420.y * _e3296.z)))) * 4i));
                    let _e3312 = ((((((vec3<f32>(_e3296) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2383) * _e2357) * 2f) - _e2357) - _e2356);
                    let _e3318 = (dot((_e3312 * inverseSqrt(max(dot(_e3312, _e3312), 0.0000000001f))), _e2398) + 1f);
                    let _e3324 = (_e3305 + 3i);
                    let _e3328 = global_5.member[_e3324][1u];
                    let _e3333 = (((_e2756 * _e2426.z) * ((0.25f * (_e3318 * _e3318)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3328).y > 0.5f)));
                    let _e3336 = global_5.member[_e3305];
                    let _e3340 = global_5.member[(_e3305 + 1i)];
                    let _e3344 = global_5.member[(_e3305 + 2i)];
                    let _e3347 = global_5.member[_e3324];
                    let _e3349 = unpack2x16float(_e3336.x);
                    let _e3351 = unpack2x16float(_e3336.y);
                    let _e3353 = unpack2x16float(_e3336.z);
                    let _e3355 = unpack2x16float(_e3336.w);
                    let _e3357 = unpack2x16float(_e3340.x);
                    let _e3359 = unpack2x16float(_e3340.y);
                    let _e3361 = unpack2x16float(_e3340.z);
                    let _e3363 = unpack2x16float(_e3340.w);
                    let _e3365 = unpack2x16float(_e3344.x);
                    let _e3367 = unpack2x16float(_e3344.y);
                    let _e3369 = unpack2x16float(_e3344.z);
                    let _e3371 = unpack2x16float(_e3344.w);
                    let _e3373 = unpack2x16float(_e3347.x);
                    let _e3429 = ((((((((((vec3<f32>(_e3349.x, _e3349.y, _e3351.x) * 0.282095f) + (vec3<f32>(_e3351.y, _e3353.x, _e3353.y) * _e2427)) + (vec3<f32>(_e3355.x, _e3355.y, _e3357.x) * _e2428)) + (vec3<f32>(_e3357.y, _e3359.x, _e3359.y) * _e2429)) + (vec3<f32>(_e3361.x, _e3361.y, _e3363.x) * _e2431)) + (vec3<f32>(_e3363.y, _e3365.x, _e3365.y) * _e2433)) + (vec3<f32>(_e3367.x, _e3367.y, _e3369.x) * _e2437)) + (vec3<f32>(_e3369.y, _e3371.x, _e3371.y) * _e2438)) + (vec3<f32>(_e3373.x, _e3373.y, unpack2x16float(_e3347.y).x) * _e2442)) * _e3333);
                    let _e3436 = min((_e2424 + vec3<i32>(1i, 1i, 1i)), _e2443);
                    let _e3445 = (_e2394 + ((_e3436.x + (_e2420.x * (_e3436.y + (_e2420.y * _e3436.z)))) * 4i));
                    let _e3452 = ((((((vec3<f32>(_e3436) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2383) * _e2357) * 2f) - _e2357) - _e2356);
                    let _e3458 = (dot((_e3452 * inverseSqrt(max(dot(_e3452, _e3452), 0.0000000001f))), _e2398) + 1f);
                    let _e3464 = (_e3445 + 3i);
                    let _e3468 = global_5.member[_e3464][1u];
                    let _e3473 = (((_e2897 * _e2426.z) * ((0.25f * (_e3458 * _e3458)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3468).y > 0.5f)));
                    let _e3476 = global_5.member[_e3445];
                    let _e3480 = global_5.member[(_e3445 + 1i)];
                    let _e3484 = global_5.member[(_e3445 + 2i)];
                    let _e3487 = global_5.member[_e3464];
                    let _e3489 = unpack2x16float(_e3476.x);
                    let _e3491 = unpack2x16float(_e3476.y);
                    let _e3493 = unpack2x16float(_e3476.z);
                    let _e3495 = unpack2x16float(_e3476.w);
                    let _e3497 = unpack2x16float(_e3480.x);
                    let _e3499 = unpack2x16float(_e3480.y);
                    let _e3501 = unpack2x16float(_e3480.z);
                    let _e3503 = unpack2x16float(_e3480.w);
                    let _e3505 = unpack2x16float(_e3484.x);
                    let _e3507 = unpack2x16float(_e3484.y);
                    let _e3509 = unpack2x16float(_e3484.z);
                    let _e3511 = unpack2x16float(_e3484.w);
                    let _e3513 = unpack2x16float(_e3487.x);
                    let _e3569 = ((((((((((vec3<f32>(_e3489.x, _e3489.y, _e3491.x) * 0.282095f) + (vec3<f32>(_e3491.y, _e3493.x, _e3493.y) * _e2427)) + (vec3<f32>(_e3495.x, _e3495.y, _e3497.x) * _e2428)) + (vec3<f32>(_e3497.y, _e3499.x, _e3499.y) * _e2429)) + (vec3<f32>(_e3501.x, _e3501.y, _e3503.x) * _e2431)) + (vec3<f32>(_e3503.y, _e3505.x, _e3505.y) * _e2433)) + (vec3<f32>(_e3507.x, _e3507.y, _e3509.x) * _e2437)) + (vec3<f32>(_e3509.y, _e3511.x, _e3511.y) * _e2438)) + (vec3<f32>(_e3513.x, _e3513.y, unpack2x16float(_e3487.y).x) * _e2442)) * _e3473);
                    let _e3574 = (((((((vec4<f32>(_e2584.x, _e2584.y, _e2584.z, _e2488) + vec4<f32>(_e2725.x, _e2725.y, _e2725.z, _e2629)) + vec4<f32>(_e2867.x, _e2867.y, _e2867.z, _e2771)) + vec4<f32>(_e3008.x, _e3008.y, _e3008.z, _e2912)) + vec4<f32>(_e3149.x, _e3149.y, _e3149.z, _e3053)) + vec4<f32>(_e3289.x, _e3289.y, _e3289.z, _e3193)) + vec4<f32>(_e3429.x, _e3429.y, _e3429.z, _e3333)) + vec4<f32>(_e3569.x, _e3569.y, _e3569.z, _e3473));
                    phi_26708_ = _e2319;
                    if (_e3574.w > 0.00001f) {
                        phi_26708_ = mix(_e2319, ((max(_e3574.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3574.w)) * _e2388.z), vec3(_e2376));
                    }
                    let _e3586 = phi_26708_;
                    phi_26707_ = _e3586;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3588 = phi_26707_;
                    phi_26195_ = _e3588;
                    phi_26194_ = (_e2321 + 1i);
                }
            }
            let _e3591 = local_55;
            phi_26205_ = (_e2240 + ((_e2051 * (_e3591 - _e2312)) * _e2145));
        }
        let _e3597 = phi_26205_;
        let _e3600 = global.member_13[3u];
        phi_26204_ = _e3597;
        if (_e3600 > 0.5f) {
            let _e3603 = global.member_11;
            let _e3608 = global.member_11[3u];
            let _e3610 = global_3;
            let _e3611 = _e3610.xy;
            let _e3613 = global.member_12;
            let _e3618 = global.member_13;
            let _e3621 = clamp(floor((_e3611 * _e3613.xy)), vec2<f32>(0f, 0f), (_e3618.xy - vec2<f32>(1f, 1f)));
            let _e3626 = global.member_12[2u];
            let _e3630 = global.member_12[3u];
            let _e3635 = global.member_13[2u];
            let _e3640 = global.member_13[1u];
            let _e3646 = global.member_13[0u];
            let _e3650 = u32(((((clamp(floor(((log2(max((dot(_e3603.xyz, _e1288) + _e3608), 0.000001f)) * _e3626) + _e3630)), 0f, (_e3635 - 1f)) * _e3640) + _e3621.y) * _e3646) + _e3621.x));
            let _e3657 = global_22.member[(_e3650 >> bitcast<u32>(2i))][(_e3650 & 3u)];
            let _e3658 = (_e3657 & 65535u);
            phi_26206_ = _e3597;
            phi_26202_ = _e3658;
            loop {
                let _e3662 = phi_26206_;
                let _e3664 = phi_26202_;
                local_84 = _e3662;
                if (_e3664 < (_e3658 + (_e3657 >> bitcast<u32>(16i)))) {
                    let _e3667 = (_e3664 / 3u);
                    let _e3674 = global_23.member[(_e3667 >> bitcast<u32>(2i))][(_e3667 & 3u)];
                    let _e3680 = ((_e3674 >> bitcast<u32>(((_e3664 - (_e3667 * 3u)) * 10u))) & 1023u);
                    let _e3683 = global_18.member[_e3680];
                    let _e3685 = (_e3683.xyz - _e1288);
                    let _e3686 = dot(_e3685, _e3685);
                    let _e3688 = (_e3686 * _e3683.w);
                    let _e3691 = clamp((1f - (_e3688 * _e3688)), 0f, 1f);
                    let _e3694 = (_e3685 * inverseSqrt(max(_e3686, 0.00000001f)));
                    let _e3697 = global_20.member[_e3680];
                    let _e3700 = global_21.member[_e3680];
                    let _e3708 = clamp(((dot(-(_e3694), _e3700.xyz) * _e3697.w) + _e3700.w), 0f, 1f);
                    let _e3715 = (_e3697.xyz * ((((_e3691 * _e3691) * _e3708) * _e3708) / max(_e3686, 0.0001f)));
                    phi_26621_ = _e3715;
                    if _e1298 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3719 = global.member_21[2u];
                                let _e3720 = u32(_e3719);
                                if (_e3680 < _e3720) {
                                    let _e3724 = global.member_26[_e3680];
                                    let _e3727 = global.member_15[_e3680];
                                    let _e3736 = (_e3724.z * max((_e3727 * vec4<f32>(_e1288.x, _e1288.y, _e1288.z, 1f)).w, 0f));
                                    let _e3739 = global.member_25[0u];
                                    let _e3745 = global.member_25[1u];
                                    let _e3748 = ((_e1288 + (_e1295 * (_e3736 * _e3739))) + (_e3694 * (_e3736 * _e3745)));
                                    let _e3753 = (_e3727 * vec4<f32>(_e3748.x, _e3748.y, _e3748.z, 1f));
                                    if (_e3753.w <= 0f) {
                                        phi_26558_ = 1f;
                                        break;
                                    }
                                    let _e3758 = (_e3753.xyz / vec3(_e3753.w));
                                    let _e3760 = (_e3758.x < 0f);
                                    phi_12117_ = _e3760;
                                    if !(_e3760) {
                                        phi_12117_ = (_e3758.x > 1f);
                                    }
                                    let _e3764 = phi_12117_;
                                    phi_12124_ = _e3764;
                                    if !(_e3764) {
                                        phi_12124_ = (_e3758.y < 0f);
                                    }
                                    let _e3769 = phi_12124_;
                                    phi_12131_ = _e3769;
                                    if !(_e3769) {
                                        phi_12131_ = (_e3758.y > 1f);
                                    }
                                    let _e3774 = phi_12131_;
                                    phi_12138_ = _e3774;
                                    if !(_e3774) {
                                        phi_12138_ = (_e3758.z > 1f);
                                    }
                                    let _e3779 = phi_12138_;
                                    if _e3779 {
                                        phi_26558_ = 1f;
                                        break;
                                    }
                                    let _e3782 = _e3724.xy;
                                    let _e3784 = global.member_23;
                                    let _e3785 = _e3784.zw;
                                    let _e3788 = global.member_25[3u];
                                    let _e3790 = (_e3782 + (_e3758.xy * _e3785));
                                    let _e3792 = global.member_22;
                                    let _e3793 = _e3792.xy;
                                    let _e3794 = (_e3793 * 0.5f);
                                    let _e3795 = (_e3782 + _e3794);
                                    let _e3797 = ((_e3782 + _e3785) - _e3794);
                                    let _e3802 = vec4<f32>(_e3795.x, _e3795.y, _e3797.x, _e3797.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3806 = global.member_25[2u];
                                            let _e3807 = i32(_e3806);
                                            if (_e3807 > 0i) {
                                                let _e3812 = global.member_10[3u];
                                                let _e3820 = (fract((52.982918f * fract(dot((_e3611 + vec2((5.588238f * _e3812))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26557_ = vec2<f32>(cos(_e3820), sin(_e3820));
                                                phi_26555_ = 0f;
                                                phi_26554_ = 0f;
                                                phi_26553_ = 0i;
                                                loop {
                                                    let _e3827 = phi_26557_;
                                                    let _e3829 = phi_26555_;
                                                    let _e3831 = phi_26554_;
                                                    let _e3833 = phi_26553_;
                                                    local_56 = _e3831;
                                                    local_57 = _e3829;
                                                    if (_e3833 < _e3807) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3837 = ((f32(_e3833) + 0.5f) * (1f / f32(_e3807)));
                                                        let _e3841 = (1f - (0.5f * _e3837));
                                                        let _e3846 = clamp((_e3790 + ((_e3827 * sqrt(_e3837)) * (_e3793 * _e3788))), _e3802.xy, _e3802.zw);
                                                        let _e3851 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3846.x, _e3846.y, _e3758.z).xy, _e3758.z);
                                                        phi_26557_ = vec2<f32>(((_e3827.x * -0.7373688f) - (_e3827.y * 0.6754903f)), ((_e3827.x * 0.6754903f) + (_e3827.y * -0.7373688f)));
                                                        phi_26555_ = (_e3829 + _e3841);
                                                        phi_26554_ = (_e3831 + (_e3841 * _e3851));
                                                        phi_26553_ = (_e3833 + 1i);
                                                    }
                                                }
                                                let _e3866 = local_56;
                                                let _e3868 = local_57;
                                                phi_26556_ = (_e3866 / _e3868);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3873 = global.member_22[2u];
                                                    let _e3874 = i32(_e3873);
                                                    if (_e3874 <= 0i) {
                                                        let _e3878 = clamp(_e3790, _e3802.xy, _e3802.zw);
                                                        let _e3883 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3878.x, _e3878.y, _e3758.z).xy, _e3758.z);
                                                        phi_26552_ = _e3883;
                                                        break;
                                                    }
                                                    let _e3885 = ((_e3790 / _e3793) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3886 = floor(_e3885);
                                                    let _e3887 = (_e3885 - _e3886);
                                                    let _e3889 = (_e3874 == 1i);
                                                    if _e3889 {
                                                        let _e3890 = (_e3887 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3890);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3890);
                                                        let _e3896 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3887) / _e3896) - vec2<f32>(1f, 1f));
                                                        let _e3900 = local_16[1i];
                                                        local_17[1i] = ((_e3887 / _e3900) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3904 = (_e3887 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3904);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3904);
                                                        let _e3912 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3887 * 2f)) / _e3912) - vec2<f32>(2f, 2f));
                                                        let _e3917 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3887) / _e3917);
                                                        let _e3920 = local_16[2i];
                                                        local_17[2i] = ((_e3887 / _e3920) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3925 = select(3i, 2i, _e3889);
                                                    phi_26545_ = 0f;
                                                    phi_26542_ = 0i;
                                                    loop {
                                                        let _e3927 = phi_26545_;
                                                        let _e3929 = phi_26542_;
                                                        local_58 = _e3927;
                                                        if (_e3929 < _e3925) {
                                                            phi_26551_ = _e3927;
                                                            phi_26548_ = 0i;
                                                            loop {
                                                                let _e3932 = phi_26551_;
                                                                let _e3934 = phi_26548_;
                                                                local_82 = _e3932;
                                                                if (_e3934 < _e3925) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3938 = local_17[_e3934][0u];
                                                                    let _e3941 = local_17[_e3929][1u];
                                                                    let _e3947 = clamp((_e3793 * ((_e3886 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3938, _e3941))), _e3802.xy, _e3802.zw);
                                                                    let _e3950 = local_16[_e3934][0u];
                                                                    let _e3953 = local_16[_e3929][1u];
                                                                    let _e3959 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3947.x, _e3947.y, _e3758.z).xy, _e3758.z);
                                                                    phi_26551_ = (_e3932 + ((_e3950 * _e3953) * _e3959));
                                                                    phi_26548_ = (_e3934 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9112 = local_82;
                                                            phi_26545_ = _e9112;
                                                            phi_26542_ = (_e3929 + 1i);
                                                        }
                                                    }
                                                    let _e3965 = local_58;
                                                    phi_26552_ = (_e3965 * select(0.0069444445f, 0.0625f, _e3889));
                                                    break;
                                                }
                                            }
                                            let _e3968 = phi_26552_;
                                            phi_26556_ = _e3968;
                                            break;
                                        }
                                    }
                                    let _e3970 = phi_26556_;
                                    phi_26558_ = _e3970;
                                    break;
                                }
                                let _e3971 = (_e3680 - _e3720);
                                let _e3974 = global.member_21[3u];
                                if (_e3971 >= u32(_e3974)) {
                                    phi_26558_ = 1f;
                                    break;
                                }
                                let _e3979 = global.member_27[_e3971];
                                let _e3982 = global.member_28[_e3971];
                                let _e3984 = _e3979.xyz;
                                let _e3987 = (_e3979.w * length((_e1288 - _e3984)));
                                let _e3990 = global.member_25[0u];
                                let _e3996 = global.member_25[1u];
                                let _e4000 = (((_e1288 + (_e1295 * (_e3987 * _e3990))) + (_e3694 * (_e3987 * _e3996))) - _e3984);
                                let _e4001 = abs(_e4000);
                                let _e4004 = (_e4001.x >= _e4001.y);
                                phi_12210_ = _e4004;
                                if _e4004 {
                                    phi_12210_ = (_e4001.x >= _e4001.z);
                                }
                                let _e4008 = phi_12210_;
                                if _e4008 {
                                    phi_26524_ = select(1i, 0i, (_e4000.x > 0f));
                                    phi_26522_ = _e4001.x;
                                } else {
                                    let _e4013 = (_e4001.y >= _e4001.z);
                                    if _e4013 {
                                        phi_26525_ = select(3i, 2i, (_e4000.y > 0f));
                                    } else {
                                        phi_26525_ = select(5i, 4i, (_e4000.z > 0f));
                                    }
                                    let _e4021 = phi_26525_;
                                    phi_26524_ = _e4021;
                                    phi_26522_ = select(_e4001.z, _e4001.y, _e4013);
                                }
                                let _e4024 = phi_26524_;
                                let _e4026 = phi_26522_;
                                if (_e4026 <= 0f) {
                                    phi_26558_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4029 = local_18[_e4024];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4032 = local_19[_e4024];
                                let _e4037 = global.member_24[2u];
                                let _e4040 = (vec2<f32>(dot(_e4000, _e4029), dot(_e4000, _e4032)) / vec2((_e4026 * _e4037)));
                                let _e4044 = (_e3982.z + (_e3982.w / _e4026));
                                if (_e4044 > 1f) {
                                    phi_26558_ = 1f;
                                    break;
                                }
                                let _e4059 = global.member_24;
                                let _e4060 = _e4059.xy;
                                let _e4062 = (_e3982.xy + (vec2<f32>(f32((_e4024 - (i32(floor((f32(_e4024) / f32(3i)))) * 3i))), f32((_e4024 / 3i))) * _e4060));
                                let _e4072 = global.member_25[3u];
                                let _e4074 = (_e4062 + (vec2<f32>((0.5f + (0.5f * _e4040.x)), (0.5f - (0.5f * _e4040.y))) * _e4060));
                                let _e4076 = global.member_22;
                                let _e4077 = _e4076.xy;
                                let _e4078 = (_e4077 * 0.5f);
                                let _e4079 = (_e4062 + _e4078);
                                let _e4081 = ((_e4062 + _e4060) - _e4078);
                                let _e4086 = vec4<f32>(_e4079.x, _e4079.y, _e4081.x, _e4081.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4090 = global.member_25[2u];
                                        let _e4091 = i32(_e4090);
                                        if (_e4091 > 0i) {
                                            let _e4096 = global.member_10[3u];
                                            let _e4104 = (fract((52.982918f * fract(dot((_e3611 + vec2((5.588238f * _e4096))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26541_ = vec2<f32>(cos(_e4104), sin(_e4104));
                                            phi_26539_ = 0f;
                                            phi_26538_ = 0f;
                                            phi_26537_ = 0i;
                                            loop {
                                                let _e4111 = phi_26541_;
                                                let _e4113 = phi_26539_;
                                                let _e4115 = phi_26538_;
                                                let _e4117 = phi_26537_;
                                                local_59 = _e4115;
                                                local_60 = _e4113;
                                                if (_e4117 < _e4091) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4121 = ((f32(_e4117) + 0.5f) * (1f / f32(_e4091)));
                                                    let _e4125 = (1f - (0.5f * _e4121));
                                                    let _e4130 = clamp((_e4074 + ((_e4111 * sqrt(_e4121)) * (_e4077 * _e4072))), _e4086.xy, _e4086.zw);
                                                    let _e4135 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4130.x, _e4130.y, _e4044).xy, _e4044);
                                                    phi_26541_ = vec2<f32>(((_e4111.x * -0.7373688f) - (_e4111.y * 0.6754903f)), ((_e4111.x * 0.6754903f) + (_e4111.y * -0.7373688f)));
                                                    phi_26539_ = (_e4113 + _e4125);
                                                    phi_26538_ = (_e4115 + (_e4125 * _e4135));
                                                    phi_26537_ = (_e4117 + 1i);
                                                }
                                            }
                                            let _e4150 = local_59;
                                            let _e4152 = local_60;
                                            phi_26540_ = (_e4150 / _e4152);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4157 = global.member_22[2u];
                                                let _e4158 = i32(_e4157);
                                                if (_e4158 <= 0i) {
                                                    let _e4162 = clamp(_e4074, _e4086.xy, _e4086.zw);
                                                    let _e4167 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4162.x, _e4162.y, _e4044).xy, _e4044);
                                                    phi_26536_ = _e4167;
                                                    break;
                                                }
                                                let _e4169 = ((_e4074 / _e4077) + vec2<f32>(0.5f, 0.5f));
                                                let _e4170 = floor(_e4169);
                                                let _e4171 = (_e4169 - _e4170);
                                                let _e4173 = (_e4158 == 1i);
                                                if _e4173 {
                                                    let _e4174 = (_e4171 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4174);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4174);
                                                    let _e4180 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4171) / _e4180) - vec2<f32>(1f, 1f));
                                                    let _e4184 = local_14[1i];
                                                    local_15[1i] = ((_e4171 / _e4184) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4188 = (_e4171 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4188);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4188);
                                                    let _e4196 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4171 * 2f)) / _e4196) - vec2<f32>(2f, 2f));
                                                    let _e4201 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4171) / _e4201);
                                                    let _e4204 = local_14[2i];
                                                    local_15[2i] = ((_e4171 / _e4204) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4209 = select(3i, 2i, _e4173);
                                                phi_26529_ = 0f;
                                                phi_26526_ = 0i;
                                                loop {
                                                    let _e4211 = phi_26529_;
                                                    let _e4213 = phi_26526_;
                                                    local_61 = _e4211;
                                                    if (_e4213 < _e4209) {
                                                        phi_26535_ = _e4211;
                                                        phi_26532_ = 0i;
                                                        loop {
                                                            let _e4216 = phi_26535_;
                                                            let _e4218 = phi_26532_;
                                                            local_83 = _e4216;
                                                            if (_e4218 < _e4209) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4222 = local_15[_e4218][0u];
                                                                let _e4225 = local_15[_e4213][1u];
                                                                let _e4231 = clamp((_e4077 * ((_e4170 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4222, _e4225))), _e4086.xy, _e4086.zw);
                                                                let _e4234 = local_14[_e4218][0u];
                                                                let _e4237 = local_14[_e4213][1u];
                                                                let _e4243 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4231.x, _e4231.y, _e4044).xy, _e4044);
                                                                phi_26535_ = (_e4216 + ((_e4234 * _e4237) * _e4243));
                                                                phi_26532_ = (_e4218 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9131 = local_83;
                                                        phi_26529_ = _e9131;
                                                        phi_26526_ = (_e4213 + 1i);
                                                    }
                                                }
                                                let _e4249 = local_61;
                                                phi_26536_ = (_e4249 * select(0.0069444445f, 0.0625f, _e4173));
                                                break;
                                            }
                                        }
                                        let _e4252 = phi_26536_;
                                        phi_26540_ = _e4252;
                                        break;
                                    }
                                }
                                let _e4254 = phi_26540_;
                                phi_26558_ = _e4254;
                                break;
                            }
                        }
                        let _e4256 = phi_26558_;
                        phi_26621_ = (_e3715 * _e4256);
                    }
                    let _e4259 = phi_26621_;
                    let _e4260 = dot(_e1280, _e3694);
                    local_81 = (_e3662 + (((_e2051 * max(_e4260, 0f)) * _e4259) + (_e4259 * ((pow(max(dot(_e1280, normalize((_e3694 + _e1290))), 0f), _e2154) * _e2158) * step(0f, _e4260)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9098 = local_81;
                    phi_26206_ = _e9098;
                    phi_26202_ = (_e3664 + bitcast<u32>(1i));
                }
            }
            let _e9142 = local_84;
            phi_26204_ = _e9142;
        }
        let _e4278 = phi_26204_;
        phi_26203_ = _e4278;
    } else {
        if _e312 {
            phi_25265_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e4283 = textureSampleGrad(global_30, global_7, _e460, _e458.xy, _e458.zw);
                phi_25265_ = (_e4283 * _e462.x);
            }
            let _e4286 = phi_25265_;
            phi_25279_ = _e4286;
            if (_e462.y > 0f) {
                let _e4291 = textureSampleGrad(global_30, global_7, _e456, _e454.xy, _e454.zw);
                phi_25279_ = (_e4286 + (_e4291 * _e462.y));
            }
            let _e4295 = phi_25279_;
            phi_25280_ = _e4295;
            if (_e462.z > 0f) {
                let _e4300 = textureSampleGrad(global_30, global_7, _e452, _e450.xy, _e450.zw);
                phi_25280_ = (_e4295 + (_e4300 * _e462.z));
            }
            let _e4304 = phi_25280_;
            phi_25281_ = _e4304;
        } else {
            let _e4305 = textureSample(global_30, global_7, _e308);
            phi_25281_ = _e4305;
        }
        let _e4307 = phi_25281_;
        let _e4310 = global_10.member_4[0u];
        let _e4313 = clamp((_e4310 * _e4307.z), 0f, 1f);
        let _e4316 = global_10.member_4[1u];
        let _e4319 = clamp((_e4316 * _e4307.y), 0.045f, 1f);
        phi_25446_ = _e4313;
        phi_25428_ = _e4319;
        if (_e906 > 0f) {
            phi_25446_ = mix(_e4313, _e904.y, _e906);
            phi_25428_ = mix(_e4319, max(_e904.x, 0.045f), _e906);
        }
        let _e4327 = phi_25446_;
        let _e4329 = phi_25428_;
        let _e4330 = (_e4329 * _e4329);
        let _e4332 = (_e2051 * (1f - _e4327));
        let _e4334 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2051, vec3(_e4327));
        let _e4335 = (_e1271 > 0f);
        phi_25501_ = _e1280;
        if _e4335 {
            let _e4336 = dpdx(_e1288);
            let _e4337 = dpdy(_e1288);
            let _e4338 = cross(_e4336, _e4337);
            phi_25502_ = _e1280;
            if (dot(_e4338, _e4338) > 0.00000000000000000001f) {
                phi_25502_ = normalize(((normalize(_e4338) * select(1f, -1f, (dot(_e4338, _e1290) < 0f))) + (_e1280 - _e910)));
            }
            let _e4350 = phi_25502_;
            phi_25501_ = _e4350;
        }
        let _e4352 = phi_25501_;
        let _e4354 = max(dot(_e4352, _e1290), 0.0001f);
        let _e4357 = dot(_e4352, _e1284);
        let _e4358 = clamp(_e4357, 0f, 1f);
        let _e4360 = clamp(dot(_e4352, _e1292), 0f, 1f);
        let _e4362 = clamp(dot(_e1290, _e1292), 0f, 1f);
        phi_25506_ = _e4354;
        phi_25505_ = _e4362;
        if _e4335 {
            phi_25506_ = max(_e4354, 0.5f);
            phi_25505_ = max(_e4362, 0.5f);
        }
        let _e4366 = phi_25506_;
        let _e4368 = phi_25505_;
        let _e4371 = (vec3<f32>(1f, 1f, 1f) - _e4334);
        let _e4373 = (_e4334 + (_e4371 * pow((1f - _e4368), 5f)));
        let _e4374 = (_e4330 * _e4330);
        let _e4376 = (_e4374 - 1f);
        let _e4378 = (((_e4360 * _e4360) * _e4376) + 1f);
        let _e4383 = (1f - _e4374);
        let _e4386 = sqrt((((_e4366 * _e4366) * _e4383) + _e4374));
        let _e4405 = ((((((vec3<f32>(1f, 1f, 1f) - _e4373) * _e4332) * clamp(dot(_e1280, _e1284), 0f, 1f)) + (((_e4373 * ((_e4374 / ((3.1415927f * _e4378) * _e4378)) * (0.5f / max(((_e4358 * _e4386) + (_e4366 * sqrt((((_e4358 * _e4358) * _e4383) + _e4374)))), 0.00001f)))) * 3.1415927f) * _e4358)) * _e2058) * _e2049);
        phi_25634_ = _e4405;
        if _e4335 {
            phi_25634_ = (_e4405 + (((((_e4332 * _e2058) * _e2049) * _e1271) * clamp(-(_e4357), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1290), _e1284), 0f, 1f), 3f)))));
        }
        let _e4421 = phi_25634_;
        let _e4424 = global.member_29[0u];
        let _e4425 = (_e4424 > 0.5f);
        if _e4425 {
            let _e4430 = textureSample(global_8, global_9, (((vec2<f32>(_e4366, _e4329) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4433 = global.member_29;
            let _e4440 = ((_e4433.z * _e1280.x) - (_e4433.w * _e1280.z));
            let _e4444 = ((_e4433.w * _e1280.x) + (_e4433.z * _e1280.z));
            let _e4448 = (1.092548f * _e4440);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1280.y), (0.488603f * _e4444), (0.488603f * _e4440), (_e4448 * _e1280.y), ((1.092548f * _e1280.y) * _e4444), (0.315392f * (((3f * _e4444) * _e4444) - 1f)), (_e4448 * _e4444), (0.546274f * ((_e4440 * _e4440) - (_e1280.y * _e1280.y))));
            phi_25538_ = vec3<f32>(0f, 0f, 0f);
            phi_25537_ = 0i;
            loop {
                let _e4463 = phi_25538_;
                let _e4465 = phi_25537_;
                local_62 = _e4463;
                if (_e4465 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4469 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e4465, 0i)), 0i);
                    let _e4472 = local_13[_e4465];
                    phi_25538_ = (_e4463 + (_e4469.xyz * _e4472));
                    phi_25537_ = (_e4465 + 1i);
                }
            }
            let _e4477 = local_62;
            let _e4481 = global.member_29[1u];
            let _e4484 = reflect(-(_e1290), _e4352);
            let _e4501 = vec2<f32>(((atan2(((_e4433.z * _e4484.x) - (_e4433.w * _e4484.z)), -(((_e4433.w * _e4484.x) + (_e4433.z * _e4484.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4484.y, -1f, 1f)) * 0.31830987f));
            let _e4502 = (_e4329 * 5f);
            let _e4504 = min(i32(_e4502), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4506 = local_11[_e4504];
            let _e4510 = ((_e4501 * vec2<f32>(_e4506.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4511 = floor(_e4510);
            let _e4512 = (_e4510 - _e4511);
            let _e4514 = i32(_e4511.x);
            let _e4516 = i32(_e4511.y);
            phi_25541_ = _e4514;
            if (_e4514 < 0i) {
                phi_25541_ = (_e4514 + _e4506.z);
            }
            let _e4521 = phi_25541_;
            phi_25542_ = _e4521;
            if (_e4521 >= _e4506.z) {
                phi_25542_ = (_e4521 - _e4506.z);
            }
            let _e4526 = phi_25542_;
            let _e4527 = (_e4526 + 1i);
            let _e4529 = select(_e4527, 0i, (_e4527 == _e4506.z));
            let _e4533 = min((_e4516 + 1i), (_e4506.w - 1i));
            let _e4534 = max(_e4516, 0i);
            let _e4535 = _e4506.xy;
            let _e4538 = textureLoad(global_6, (_e4535 + vec2<i32>(_e4526, _e4534)), 0i);
            let _e4542 = textureLoad(global_6, (_e4535 + vec2<i32>(_e4529, _e4534)), 0i);
            let _e4546 = textureLoad(global_6, (_e4535 + vec2<i32>(_e4526, _e4533)), 0i);
            let _e4550 = textureLoad(global_6, (_e4535 + vec2<i32>(_e4529, _e4533)), 0i);
            let _e4553 = vec3(_e4512.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4561 = local_12[(_e4504 + 1i)];
            let _e4565 = ((_e4501 * vec2<f32>(_e4561.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4566 = floor(_e4565);
            let _e4567 = (_e4565 - _e4566);
            let _e4569 = i32(_e4566.x);
            let _e4571 = i32(_e4566.y);
            phi_25548_ = _e4569;
            if (_e4569 < 0i) {
                phi_25548_ = (_e4569 + _e4561.z);
            }
            let _e4576 = phi_25548_;
            phi_25549_ = _e4576;
            if (_e4576 >= _e4561.z) {
                phi_25549_ = (_e4576 - _e4561.z);
            }
            let _e4581 = phi_25549_;
            let _e4582 = (_e4581 + 1i);
            let _e4584 = select(_e4582, 0i, (_e4582 == _e4561.z));
            let _e4588 = min((_e4571 + 1i), (_e4561.w - 1i));
            let _e4589 = max(_e4571, 0i);
            let _e4590 = _e4561.xy;
            let _e4593 = textureLoad(global_6, (_e4590 + vec2<i32>(_e4581, _e4589)), 0i);
            let _e4597 = textureLoad(global_6, (_e4590 + vec2<i32>(_e4584, _e4589)), 0i);
            let _e4601 = textureLoad(global_6, (_e4590 + vec2<i32>(_e4581, _e4588)), 0i);
            let _e4605 = textureLoad(global_6, (_e4590 + vec2<i32>(_e4584, _e4588)), 0i);
            let _e4608 = vec3(_e4567.x);
            phi_25592_ = (max(_e4477, vec3<f32>(0f, 0f, 0f)) * _e4481);
            phi_25580_ = _e4430.xy;
            phi_25556_ = (mix(mix(mix(_e4538.xyz, _e4542.xyz, _e4553), mix(_e4546.xyz, _e4550.xyz, _e4553), vec3(_e4512.y)), mix(mix(_e4593.xyz, _e4597.xyz, _e4608), mix(_e4601.xyz, _e4605.xyz, _e4608), vec3(_e4567.y)), vec3((_e4502 - f32(_e4504)))) * _e4481);
        } else {
            let _e4620 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4329) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4633 = global.member_9;
            let _e4634 = _e4633.xyz;
            let _e4636 = global.member_8;
            let _e4637 = _e4636.xyz;
            let _e4645 = global.member_8[3u];
            let _e4646 = (mix(_e4634, _e4637, vec3(((_e1280.y * 0.5f) + 0.5f))) * _e4645);
            phi_25592_ = _e4646;
            phi_25580_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4620.x * _e4620.x), exp2((-9.28f * _e4366))) * _e4620.x) + _e4620.y)) + _e4620.zw);
            phi_25556_ = mix((mix(_e4634, _e4637, vec3(((reflect(-(_e1290), _e4352).y * 0.5f) + 0.5f))) * _e4645), _e4646, vec3(_e4329));
        }
        let _e4658 = phi_25592_;
        let _e4660 = phi_25580_;
        let _e4662 = phi_25556_;
        phi_5322_ = _e2059;
        if _e2059 {
            let _e4665 = global.member_33[2u];
            phi_5322_ = (_e4665 > 0.5f);
        }
        let _e4668 = phi_5322_;
        phi_25601_ = _e4662;
        if _e4668 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4671 = global.member_31;
                    let _e4672 = _e4671.xyz;
                    let _e4675 = global.member_33[0u];
                    let _e4680 = global.member_31[3u];
                    let _e4689 = global.member_32[1u];
                    let _e4695 = global.member_32[0u];
                    let _e4698 = (((_e4695 * (1f - smoothstep((_e4675 * 0.5f), _e4675, abs((dot(_e4672, _e1288) - _e4680))))) * smoothstep(0.5f, 0.9f, dot(_e1295, _e4672))) * (1f - smoothstep((_e4689 * 0.5f), _e4689, _e4329)));
                    if (_e4698 <= 0f) {
                        phi_25577_ = _e4662;
                        break;
                    }
                    let _e4705 = global.member_32[3u];
                    let _e4707 = (_e1288 + ((_e1280 - (_e4672 * dot(_e1280, _e4672))) * _e4705));
                    let _e4709 = global.member_30;
                    let _e4714 = (_e4709 * vec4<f32>(_e4707.x, _e4707.y, _e4707.z, 1f));
                    let _e4726 = global.member_32[2u];
                    phi_25576_ = 0f;
                    phi_25575_ = vec3<f32>(0f, 0f, 0f);
                    phi_25574_ = 0i;
                    loop {
                        let _e4729 = phi_25576_;
                        let _e4731 = phi_25575_;
                        let _e4733 = phi_25574_;
                        local_63 = _e4731;
                        local_64 = _e4729;
                        if (_e4733 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4735 = f32(_e4733);
                            let _e4740 = (_e4735 * 2.3999631f);
                            let _e4744 = global.member_33[1u];
                            let _e4749 = ((((vec2<f32>(_e4714.x, -(_e4714.y)) / vec2(_e4714.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4740) * _e4744), sin(_e4740)) * (sqrt(((_e4735 + 0.5f) * 0.083333336f)) * (_e4726 * _e4329))));
                            let _e4751 = min(_e4749, (vec2<f32>(1f, 1f) - _e4749));
                            let _e4755 = smoothstep(0f, 0.04f, min(_e4751.x, _e4751.y));
                            let _e4757 = textureSampleLevel(global_24, global_7, clamp(_e4749, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4758 = _e4757.xyz;
                            phi_25576_ = (_e4729 + (_e4757.w * _e4755));
                            phi_25575_ = (_e4731 + ((_e4758 / (vec3<f32>(1f, 1f, 1f) - min(_e4758, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4755));
                            phi_25574_ = (_e4733 + 1i);
                        }
                    }
                    let _e4769 = local_63;
                    let _e4772 = local_64;
                    phi_25577_ = mix(_e4662, ((_e4769 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4662 * (1f - (_e4772 * 0.083333336f)))), vec3(_e4698));
                    break;
                }
            }
            let _e4780 = phi_25577_;
            phi_25601_ = _e4780;
        }
        let _e4782 = phi_25601_;
        let _e4787 = ((_e4334 * _e4660.x) + vec3(_e4660.y));
        let _e4789 = ((vec3<f32>(1f, 1f, 1f) - _e4787) * _e4332);
        let _e4794 = (_e4421 + (((_e4789 * _e4658) + (_e4787 * _e4782)) * _e2145));
        let _e4797 = global.member_34[0u];
        let _e4800 = global.member_34[1u];
        phi_26129_ = _e4794;
        if ((_e4797 + _e4800) > 0.5f) {
            if (_e4800 > 0.5f) {
                phi_25641_ = _e4658;
                phi_25640_ = 0i;
                loop {
                    let _e4807 = phi_25641_;
                    let _e4809 = phi_25640_;
                    local_85 = _e4807;
                    if (_e4809 < i32(_e4800)) {
                        let _e4812 = (8i * (i32(_e4797) + _e4809));
                        let _e4816 = global_5.member[(_e4812 + 3i)];
                        let _e4817 = bitcast<vec4<f32>>(_e4816);
                        let _e4820 = global_5.member[_e4812];
                        let _e4821 = bitcast<vec4<f32>>(_e4820);
                        let _e4825 = global_5.member[(_e4812 + 1i)];
                        let _e4826 = bitcast<vec4<f32>>(_e4825);
                        let _e4830 = global_5.member[(_e4812 + 2i)];
                        let _e4831 = bitcast<vec4<f32>>(_e4830);
                        let _e4832 = _e4821.xyz;
                        let _e4836 = _e4826.xyz;
                        let _e4840 = _e4831.xyz;
                        let _e4844 = vec3<f32>((dot(_e4832, _e1288) + _e4821.w), (dot(_e4836, _e1288) + _e4826.w), (dot(_e4840, _e1288) + _e4831.w));
                        let _e4845 = _e4817.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4849 = (_e4845 - abs(_e4844));
                                let _e4854 = min(_e4849.x, min(_e4849.y, _e4849.z));
                                if (_e4854 <= 0f) {
                                    phi_26171_ = 0f;
                                    break;
                                }
                                if (_e4817.w <= 0f) {
                                    phi_26171_ = 1f;
                                    break;
                                }
                                let _e4858 = min((_e4854 / _e4817.w), 1f);
                                phi_26171_ = ((_e4858 * _e4858) * (3f - (2f * _e4858)));
                                break;
                            }
                        }
                        let _e4864 = phi_26171_;
                        if (_e4864 <= 0f) {
                            phi_26677_ = _e4807;
                            continue;
                        }
                        let _e4869 = global_5.member[(_e4812 + 4i)];
                        let _e4871 = bitcast<vec4<f32>>(_e4869).xyz;
                        let _e4875 = global_5.member[(_e4812 + 5i)];
                        let _e4876 = bitcast<vec4<f32>>(_e4875);
                        let _e4881 = global_5.member[(_e4812 + 6i)][0u];
                        let _e4882 = bitcast<i32>(_e4881);
                        let _e4883 = dot(_e4832, _e1280);
                        let _e4884 = dot(_e4836, _e1280);
                        let _e4885 = dot(_e4840, _e1280);
                        let _e4886 = vec3<f32>(_e4883, _e4884, _e4885);
                        let _e4892 = ((_e1288 + (_e1280 * _e4876.x)) + (_e1290 * _e4876.y));
                        let _e4907 = clamp(((((vec3<f32>((dot(_e4832, _e4892) + _e4821.w), (dot(_e4836, _e4892) + _e4826.w), (dot(_e4840, _e4892) + _e4831.w)) + _e4845) / max((_e4845 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4871) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4871 - vec3<f32>(1f, 1f, 1f)));
                        let _e4908 = vec3<i32>(_e4871);
                        let _e4912 = min(vec3<i32>(_e4907), max((_e4908 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4914 = (_e4907 - vec3<f32>(_e4912));
                        let _e4915 = (0.488603f * _e4884);
                        let _e4916 = (0.488603f * _e4885);
                        let _e4917 = (0.488603f * _e4883);
                        let _e4918 = (1.092548f * _e4883);
                        let _e4919 = (_e4918 * _e4884);
                        let _e4921 = ((1.092548f * _e4884) * _e4885);
                        let _e4925 = (0.315392f * (((3f * _e4885) * _e4885) - 1f));
                        let _e4926 = (_e4918 * _e4885);
                        let _e4930 = (0.546274f * ((_e4883 * _e4883) - (_e4884 * _e4884)));
                        let _e4931 = (_e4908 - vec3<i32>(1i, 1i, 1i));
                        let _e4932 = min(_e4912, _e4931);
                        let _e4943 = (_e4882 + ((_e4932.x + (_e4908.x * (_e4932.y + (_e4908.y * _e4932.z)))) * 4i));
                        let _e4944 = (vec3<f32>(1f, 1f, 1f) - _e4914);
                        let _e4951 = ((((((vec3<f32>(_e4932) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4871) * _e4845) * 2f) - _e4845) - _e4844);
                        let _e4957 = (dot((_e4951 * inverseSqrt(max(dot(_e4951, _e4951), 0.0000000001f))), _e4886) + 1f);
                        let _e4960 = (_e4944.x * _e4944.y);
                        let _e4967 = (_e4943 + 3i);
                        let _e4971 = global_5.member[_e4967][1u];
                        let _e4976 = (((_e4960 * _e4944.z) * ((0.25f * (_e4957 * _e4957)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4971).y > 0.5f)));
                        let _e4979 = global_5.member[_e4943];
                        let _e4983 = global_5.member[(_e4943 + 1i)];
                        let _e4987 = global_5.member[(_e4943 + 2i)];
                        let _e4990 = global_5.member[_e4967];
                        let _e4992 = unpack2x16float(_e4979.x);
                        let _e4994 = unpack2x16float(_e4979.y);
                        let _e4996 = unpack2x16float(_e4979.z);
                        let _e4998 = unpack2x16float(_e4979.w);
                        let _e5000 = unpack2x16float(_e4983.x);
                        let _e5002 = unpack2x16float(_e4983.y);
                        let _e5004 = unpack2x16float(_e4983.z);
                        let _e5006 = unpack2x16float(_e4983.w);
                        let _e5008 = unpack2x16float(_e4987.x);
                        let _e5010 = unpack2x16float(_e4987.y);
                        let _e5012 = unpack2x16float(_e4987.z);
                        let _e5014 = unpack2x16float(_e4987.w);
                        let _e5016 = unpack2x16float(_e4990.x);
                        let _e5072 = ((((((((((vec3<f32>(_e4992.x, _e4992.y, _e4994.x) * 0.282095f) + (vec3<f32>(_e4994.y, _e4996.x, _e4996.y) * _e4915)) + (vec3<f32>(_e4998.x, _e4998.y, _e5000.x) * _e4916)) + (vec3<f32>(_e5000.y, _e5002.x, _e5002.y) * _e4917)) + (vec3<f32>(_e5004.x, _e5004.y, _e5006.x) * _e4919)) + (vec3<f32>(_e5006.y, _e5008.x, _e5008.y) * _e4921)) + (vec3<f32>(_e5010.x, _e5010.y, _e5012.x) * _e4925)) + (vec3<f32>(_e5012.y, _e5014.x, _e5014.y) * _e4926)) + (vec3<f32>(_e5016.x, _e5016.y, unpack2x16float(_e4990.y).x) * _e4930)) * _e4976);
                        let _e5078 = min((_e4912 + vec3<i32>(1i, 0i, 0i)), _e4931);
                        let _e5087 = (_e4882 + ((_e5078.x + (_e4908.x * (_e5078.y + (_e4908.y * _e5078.z)))) * 4i));
                        let _e5094 = ((((((vec3<f32>(_e5078) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4871) * _e4845) * 2f) - _e4845) - _e4844);
                        let _e5100 = (dot((_e5094 * inverseSqrt(max(dot(_e5094, _e5094), 0.0000000001f))), _e4886) + 1f);
                        let _e5102 = (_e4914.x * _e4944.y);
                        let _e5108 = (_e5087 + 3i);
                        let _e5112 = global_5.member[_e5108][1u];
                        let _e5117 = (((_e5102 * _e4944.z) * ((0.25f * (_e5100 * _e5100)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5112).y > 0.5f)));
                        let _e5120 = global_5.member[_e5087];
                        let _e5124 = global_5.member[(_e5087 + 1i)];
                        let _e5128 = global_5.member[(_e5087 + 2i)];
                        let _e5131 = global_5.member[_e5108];
                        let _e5133 = unpack2x16float(_e5120.x);
                        let _e5135 = unpack2x16float(_e5120.y);
                        let _e5137 = unpack2x16float(_e5120.z);
                        let _e5139 = unpack2x16float(_e5120.w);
                        let _e5141 = unpack2x16float(_e5124.x);
                        let _e5143 = unpack2x16float(_e5124.y);
                        let _e5145 = unpack2x16float(_e5124.z);
                        let _e5147 = unpack2x16float(_e5124.w);
                        let _e5149 = unpack2x16float(_e5128.x);
                        let _e5151 = unpack2x16float(_e5128.y);
                        let _e5153 = unpack2x16float(_e5128.z);
                        let _e5155 = unpack2x16float(_e5128.w);
                        let _e5157 = unpack2x16float(_e5131.x);
                        let _e5213 = ((((((((((vec3<f32>(_e5133.x, _e5133.y, _e5135.x) * 0.282095f) + (vec3<f32>(_e5135.y, _e5137.x, _e5137.y) * _e4915)) + (vec3<f32>(_e5139.x, _e5139.y, _e5141.x) * _e4916)) + (vec3<f32>(_e5141.y, _e5143.x, _e5143.y) * _e4917)) + (vec3<f32>(_e5145.x, _e5145.y, _e5147.x) * _e4919)) + (vec3<f32>(_e5147.y, _e5149.x, _e5149.y) * _e4921)) + (vec3<f32>(_e5151.x, _e5151.y, _e5153.x) * _e4925)) + (vec3<f32>(_e5153.y, _e5155.x, _e5155.y) * _e4926)) + (vec3<f32>(_e5157.x, _e5157.y, unpack2x16float(_e5131.y).x) * _e4930)) * _e5117);
                        let _e5220 = min((_e4912 + vec3<i32>(0i, 1i, 0i)), _e4931);
                        let _e5229 = (_e4882 + ((_e5220.x + (_e4908.x * (_e5220.y + (_e4908.y * _e5220.z)))) * 4i));
                        let _e5236 = ((((((vec3<f32>(_e5220) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4871) * _e4845) * 2f) - _e4845) - _e4844);
                        let _e5242 = (dot((_e5236 * inverseSqrt(max(dot(_e5236, _e5236), 0.0000000001f))), _e4886) + 1f);
                        let _e5244 = (_e4944.x * _e4914.y);
                        let _e5250 = (_e5229 + 3i);
                        let _e5254 = global_5.member[_e5250][1u];
                        let _e5259 = (((_e5244 * _e4944.z) * ((0.25f * (_e5242 * _e5242)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5254).y > 0.5f)));
                        let _e5262 = global_5.member[_e5229];
                        let _e5266 = global_5.member[(_e5229 + 1i)];
                        let _e5270 = global_5.member[(_e5229 + 2i)];
                        let _e5273 = global_5.member[_e5250];
                        let _e5275 = unpack2x16float(_e5262.x);
                        let _e5277 = unpack2x16float(_e5262.y);
                        let _e5279 = unpack2x16float(_e5262.z);
                        let _e5281 = unpack2x16float(_e5262.w);
                        let _e5283 = unpack2x16float(_e5266.x);
                        let _e5285 = unpack2x16float(_e5266.y);
                        let _e5287 = unpack2x16float(_e5266.z);
                        let _e5289 = unpack2x16float(_e5266.w);
                        let _e5291 = unpack2x16float(_e5270.x);
                        let _e5293 = unpack2x16float(_e5270.y);
                        let _e5295 = unpack2x16float(_e5270.z);
                        let _e5297 = unpack2x16float(_e5270.w);
                        let _e5299 = unpack2x16float(_e5273.x);
                        let _e5355 = ((((((((((vec3<f32>(_e5275.x, _e5275.y, _e5277.x) * 0.282095f) + (vec3<f32>(_e5277.y, _e5279.x, _e5279.y) * _e4915)) + (vec3<f32>(_e5281.x, _e5281.y, _e5283.x) * _e4916)) + (vec3<f32>(_e5283.y, _e5285.x, _e5285.y) * _e4917)) + (vec3<f32>(_e5287.x, _e5287.y, _e5289.x) * _e4919)) + (vec3<f32>(_e5289.y, _e5291.x, _e5291.y) * _e4921)) + (vec3<f32>(_e5293.x, _e5293.y, _e5295.x) * _e4925)) + (vec3<f32>(_e5295.y, _e5297.x, _e5297.y) * _e4926)) + (vec3<f32>(_e5299.x, _e5299.y, unpack2x16float(_e5273.y).x) * _e4930)) * _e5259);
                        let _e5362 = min((_e4912 + vec3<i32>(1i, 1i, 0i)), _e4931);
                        let _e5371 = (_e4882 + ((_e5362.x + (_e4908.x * (_e5362.y + (_e4908.y * _e5362.z)))) * 4i));
                        let _e5378 = ((((((vec3<f32>(_e5362) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4871) * _e4845) * 2f) - _e4845) - _e4844);
                        let _e5384 = (dot((_e5378 * inverseSqrt(max(dot(_e5378, _e5378), 0.0000000001f))), _e4886) + 1f);
                        let _e5385 = (_e4914.x * _e4914.y);
                        let _e5391 = (_e5371 + 3i);
                        let _e5395 = global_5.member[_e5391][1u];
                        let _e5400 = (((_e5385 * _e4944.z) * ((0.25f * (_e5384 * _e5384)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5395).y > 0.5f)));
                        let _e5403 = global_5.member[_e5371];
                        let _e5407 = global_5.member[(_e5371 + 1i)];
                        let _e5411 = global_5.member[(_e5371 + 2i)];
                        let _e5414 = global_5.member[_e5391];
                        let _e5416 = unpack2x16float(_e5403.x);
                        let _e5418 = unpack2x16float(_e5403.y);
                        let _e5420 = unpack2x16float(_e5403.z);
                        let _e5422 = unpack2x16float(_e5403.w);
                        let _e5424 = unpack2x16float(_e5407.x);
                        let _e5426 = unpack2x16float(_e5407.y);
                        let _e5428 = unpack2x16float(_e5407.z);
                        let _e5430 = unpack2x16float(_e5407.w);
                        let _e5432 = unpack2x16float(_e5411.x);
                        let _e5434 = unpack2x16float(_e5411.y);
                        let _e5436 = unpack2x16float(_e5411.z);
                        let _e5438 = unpack2x16float(_e5411.w);
                        let _e5440 = unpack2x16float(_e5414.x);
                        let _e5496 = ((((((((((vec3<f32>(_e5416.x, _e5416.y, _e5418.x) * 0.282095f) + (vec3<f32>(_e5418.y, _e5420.x, _e5420.y) * _e4915)) + (vec3<f32>(_e5422.x, _e5422.y, _e5424.x) * _e4916)) + (vec3<f32>(_e5424.y, _e5426.x, _e5426.y) * _e4917)) + (vec3<f32>(_e5428.x, _e5428.y, _e5430.x) * _e4919)) + (vec3<f32>(_e5430.y, _e5432.x, _e5432.y) * _e4921)) + (vec3<f32>(_e5434.x, _e5434.y, _e5436.x) * _e4925)) + (vec3<f32>(_e5436.y, _e5438.x, _e5438.y) * _e4926)) + (vec3<f32>(_e5440.x, _e5440.y, unpack2x16float(_e5414.y).x) * _e4930)) * _e5400);
                        let _e5503 = min((_e4912 + vec3<i32>(0i, 0i, 1i)), _e4931);
                        let _e5512 = (_e4882 + ((_e5503.x + (_e4908.x * (_e5503.y + (_e4908.y * _e5503.z)))) * 4i));
                        let _e5519 = ((((((vec3<f32>(_e5503) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4871) * _e4845) * 2f) - _e4845) - _e4844);
                        let _e5525 = (dot((_e5519 * inverseSqrt(max(dot(_e5519, _e5519), 0.0000000001f))), _e4886) + 1f);
                        let _e5532 = (_e5512 + 3i);
                        let _e5536 = global_5.member[_e5532][1u];
                        let _e5541 = (((_e4960 * _e4914.z) * ((0.25f * (_e5525 * _e5525)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5536).y > 0.5f)));
                        let _e5544 = global_5.member[_e5512];
                        let _e5548 = global_5.member[(_e5512 + 1i)];
                        let _e5552 = global_5.member[(_e5512 + 2i)];
                        let _e5555 = global_5.member[_e5532];
                        let _e5557 = unpack2x16float(_e5544.x);
                        let _e5559 = unpack2x16float(_e5544.y);
                        let _e5561 = unpack2x16float(_e5544.z);
                        let _e5563 = unpack2x16float(_e5544.w);
                        let _e5565 = unpack2x16float(_e5548.x);
                        let _e5567 = unpack2x16float(_e5548.y);
                        let _e5569 = unpack2x16float(_e5548.z);
                        let _e5571 = unpack2x16float(_e5548.w);
                        let _e5573 = unpack2x16float(_e5552.x);
                        let _e5575 = unpack2x16float(_e5552.y);
                        let _e5577 = unpack2x16float(_e5552.z);
                        let _e5579 = unpack2x16float(_e5552.w);
                        let _e5581 = unpack2x16float(_e5555.x);
                        let _e5637 = ((((((((((vec3<f32>(_e5557.x, _e5557.y, _e5559.x) * 0.282095f) + (vec3<f32>(_e5559.y, _e5561.x, _e5561.y) * _e4915)) + (vec3<f32>(_e5563.x, _e5563.y, _e5565.x) * _e4916)) + (vec3<f32>(_e5565.y, _e5567.x, _e5567.y) * _e4917)) + (vec3<f32>(_e5569.x, _e5569.y, _e5571.x) * _e4919)) + (vec3<f32>(_e5571.y, _e5573.x, _e5573.y) * _e4921)) + (vec3<f32>(_e5575.x, _e5575.y, _e5577.x) * _e4925)) + (vec3<f32>(_e5577.y, _e5579.x, _e5579.y) * _e4926)) + (vec3<f32>(_e5581.x, _e5581.y, unpack2x16float(_e5555.y).x) * _e4930)) * _e5541);
                        let _e5644 = min((_e4912 + vec3<i32>(1i, 0i, 1i)), _e4931);
                        let _e5653 = (_e4882 + ((_e5644.x + (_e4908.x * (_e5644.y + (_e4908.y * _e5644.z)))) * 4i));
                        let _e5660 = ((((((vec3<f32>(_e5644) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4871) * _e4845) * 2f) - _e4845) - _e4844);
                        let _e5666 = (dot((_e5660 * inverseSqrt(max(dot(_e5660, _e5660), 0.0000000001f))), _e4886) + 1f);
                        let _e5672 = (_e5653 + 3i);
                        let _e5676 = global_5.member[_e5672][1u];
                        let _e5681 = (((_e5102 * _e4914.z) * ((0.25f * (_e5666 * _e5666)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5676).y > 0.5f)));
                        let _e5684 = global_5.member[_e5653];
                        let _e5688 = global_5.member[(_e5653 + 1i)];
                        let _e5692 = global_5.member[(_e5653 + 2i)];
                        let _e5695 = global_5.member[_e5672];
                        let _e5697 = unpack2x16float(_e5684.x);
                        let _e5699 = unpack2x16float(_e5684.y);
                        let _e5701 = unpack2x16float(_e5684.z);
                        let _e5703 = unpack2x16float(_e5684.w);
                        let _e5705 = unpack2x16float(_e5688.x);
                        let _e5707 = unpack2x16float(_e5688.y);
                        let _e5709 = unpack2x16float(_e5688.z);
                        let _e5711 = unpack2x16float(_e5688.w);
                        let _e5713 = unpack2x16float(_e5692.x);
                        let _e5715 = unpack2x16float(_e5692.y);
                        let _e5717 = unpack2x16float(_e5692.z);
                        let _e5719 = unpack2x16float(_e5692.w);
                        let _e5721 = unpack2x16float(_e5695.x);
                        let _e5777 = ((((((((((vec3<f32>(_e5697.x, _e5697.y, _e5699.x) * 0.282095f) + (vec3<f32>(_e5699.y, _e5701.x, _e5701.y) * _e4915)) + (vec3<f32>(_e5703.x, _e5703.y, _e5705.x) * _e4916)) + (vec3<f32>(_e5705.y, _e5707.x, _e5707.y) * _e4917)) + (vec3<f32>(_e5709.x, _e5709.y, _e5711.x) * _e4919)) + (vec3<f32>(_e5711.y, _e5713.x, _e5713.y) * _e4921)) + (vec3<f32>(_e5715.x, _e5715.y, _e5717.x) * _e4925)) + (vec3<f32>(_e5717.y, _e5719.x, _e5719.y) * _e4926)) + (vec3<f32>(_e5721.x, _e5721.y, unpack2x16float(_e5695.y).x) * _e4930)) * _e5681);
                        let _e5784 = min((_e4912 + vec3<i32>(0i, 1i, 1i)), _e4931);
                        let _e5793 = (_e4882 + ((_e5784.x + (_e4908.x * (_e5784.y + (_e4908.y * _e5784.z)))) * 4i));
                        let _e5800 = ((((((vec3<f32>(_e5784) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4871) * _e4845) * 2f) - _e4845) - _e4844);
                        let _e5806 = (dot((_e5800 * inverseSqrt(max(dot(_e5800, _e5800), 0.0000000001f))), _e4886) + 1f);
                        let _e5812 = (_e5793 + 3i);
                        let _e5816 = global_5.member[_e5812][1u];
                        let _e5821 = (((_e5244 * _e4914.z) * ((0.25f * (_e5806 * _e5806)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5816).y > 0.5f)));
                        let _e5824 = global_5.member[_e5793];
                        let _e5828 = global_5.member[(_e5793 + 1i)];
                        let _e5832 = global_5.member[(_e5793 + 2i)];
                        let _e5835 = global_5.member[_e5812];
                        let _e5837 = unpack2x16float(_e5824.x);
                        let _e5839 = unpack2x16float(_e5824.y);
                        let _e5841 = unpack2x16float(_e5824.z);
                        let _e5843 = unpack2x16float(_e5824.w);
                        let _e5845 = unpack2x16float(_e5828.x);
                        let _e5847 = unpack2x16float(_e5828.y);
                        let _e5849 = unpack2x16float(_e5828.z);
                        let _e5851 = unpack2x16float(_e5828.w);
                        let _e5853 = unpack2x16float(_e5832.x);
                        let _e5855 = unpack2x16float(_e5832.y);
                        let _e5857 = unpack2x16float(_e5832.z);
                        let _e5859 = unpack2x16float(_e5832.w);
                        let _e5861 = unpack2x16float(_e5835.x);
                        let _e5917 = ((((((((((vec3<f32>(_e5837.x, _e5837.y, _e5839.x) * 0.282095f) + (vec3<f32>(_e5839.y, _e5841.x, _e5841.y) * _e4915)) + (vec3<f32>(_e5843.x, _e5843.y, _e5845.x) * _e4916)) + (vec3<f32>(_e5845.y, _e5847.x, _e5847.y) * _e4917)) + (vec3<f32>(_e5849.x, _e5849.y, _e5851.x) * _e4919)) + (vec3<f32>(_e5851.y, _e5853.x, _e5853.y) * _e4921)) + (vec3<f32>(_e5855.x, _e5855.y, _e5857.x) * _e4925)) + (vec3<f32>(_e5857.y, _e5859.x, _e5859.y) * _e4926)) + (vec3<f32>(_e5861.x, _e5861.y, unpack2x16float(_e5835.y).x) * _e4930)) * _e5821);
                        let _e5924 = min((_e4912 + vec3<i32>(1i, 1i, 1i)), _e4931);
                        let _e5933 = (_e4882 + ((_e5924.x + (_e4908.x * (_e5924.y + (_e4908.y * _e5924.z)))) * 4i));
                        let _e5940 = ((((((vec3<f32>(_e5924) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4871) * _e4845) * 2f) - _e4845) - _e4844);
                        let _e5946 = (dot((_e5940 * inverseSqrt(max(dot(_e5940, _e5940), 0.0000000001f))), _e4886) + 1f);
                        let _e5952 = (_e5933 + 3i);
                        let _e5956 = global_5.member[_e5952][1u];
                        let _e5961 = (((_e5385 * _e4914.z) * ((0.25f * (_e5946 * _e5946)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5956).y > 0.5f)));
                        let _e5964 = global_5.member[_e5933];
                        let _e5968 = global_5.member[(_e5933 + 1i)];
                        let _e5972 = global_5.member[(_e5933 + 2i)];
                        let _e5975 = global_5.member[_e5952];
                        let _e5977 = unpack2x16float(_e5964.x);
                        let _e5979 = unpack2x16float(_e5964.y);
                        let _e5981 = unpack2x16float(_e5964.z);
                        let _e5983 = unpack2x16float(_e5964.w);
                        let _e5985 = unpack2x16float(_e5968.x);
                        let _e5987 = unpack2x16float(_e5968.y);
                        let _e5989 = unpack2x16float(_e5968.z);
                        let _e5991 = unpack2x16float(_e5968.w);
                        let _e5993 = unpack2x16float(_e5972.x);
                        let _e5995 = unpack2x16float(_e5972.y);
                        let _e5997 = unpack2x16float(_e5972.z);
                        let _e5999 = unpack2x16float(_e5972.w);
                        let _e6001 = unpack2x16float(_e5975.x);
                        let _e6057 = ((((((((((vec3<f32>(_e5977.x, _e5977.y, _e5979.x) * 0.282095f) + (vec3<f32>(_e5979.y, _e5981.x, _e5981.y) * _e4915)) + (vec3<f32>(_e5983.x, _e5983.y, _e5985.x) * _e4916)) + (vec3<f32>(_e5985.y, _e5987.x, _e5987.y) * _e4917)) + (vec3<f32>(_e5989.x, _e5989.y, _e5991.x) * _e4919)) + (vec3<f32>(_e5991.y, _e5993.x, _e5993.y) * _e4921)) + (vec3<f32>(_e5995.x, _e5995.y, _e5997.x) * _e4925)) + (vec3<f32>(_e5997.y, _e5999.x, _e5999.y) * _e4926)) + (vec3<f32>(_e6001.x, _e6001.y, unpack2x16float(_e5975.y).x) * _e4930)) * _e5961);
                        let _e6062 = (((((((vec4<f32>(_e5072.x, _e5072.y, _e5072.z, _e4976) + vec4<f32>(_e5213.x, _e5213.y, _e5213.z, _e5117)) + vec4<f32>(_e5355.x, _e5355.y, _e5355.z, _e5259)) + vec4<f32>(_e5496.x, _e5496.y, _e5496.z, _e5400)) + vec4<f32>(_e5637.x, _e5637.y, _e5637.z, _e5541)) + vec4<f32>(_e5777.x, _e5777.y, _e5777.z, _e5681)) + vec4<f32>(_e5917.x, _e5917.y, _e5917.z, _e5821)) + vec4<f32>(_e6057.x, _e6057.y, _e6057.z, _e5961));
                        phi_26678_ = _e4807;
                        if (_e6062.w > 0.00001f) {
                            phi_26678_ = mix(_e4807, ((max(_e6062.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6062.w)) * _e4876.z), vec3(_e4864));
                        }
                        let _e6074 = phi_26678_;
                        phi_26677_ = _e6074;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6076 = phi_26677_;
                        phi_25641_ = _e6076;
                        phi_25640_ = (_e4809 + 1i);
                    }
                }
                let _e9179 = local_85;
                phi_25642_ = _e9179;
            } else {
                phi_25642_ = _e4658;
            }
            let _e6079 = phi_25642_;
            phi_25870_ = _e4782;
            if (_e4797 > 0.5f) {
                if _e4425 {
                    let _e6082 = reflect(-(_e1290), _e4352);
                    let _e6084 = global.member_29;
                    let _e6103 = vec2<f32>(((atan2(((_e6084.z * _e6082.x) - (_e6084.w * _e6082.z)), -(((_e6084.w * _e6082.x) + (_e6084.z * _e6082.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6082.y, -1f, 1f)) * 0.31830987f));
                    let _e6104 = (_e4329 * 5f);
                    let _e6106 = min(i32(_e6104), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6108 = local_9[_e6106];
                    let _e6112 = ((_e6103 * vec2<f32>(_e6108.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6113 = floor(_e6112);
                    let _e6114 = (_e6112 - _e6113);
                    let _e6116 = i32(_e6113.x);
                    let _e6118 = i32(_e6113.y);
                    phi_25665_ = _e6116;
                    if (_e6116 < 0i) {
                        phi_25665_ = (_e6116 + _e6108.z);
                    }
                    let _e6123 = phi_25665_;
                    phi_25666_ = _e6123;
                    if (_e6123 >= _e6108.z) {
                        phi_25666_ = (_e6123 - _e6108.z);
                    }
                    let _e6128 = phi_25666_;
                    let _e6129 = (_e6128 + 1i);
                    let _e6131 = select(_e6129, 0i, (_e6129 == _e6108.z));
                    let _e6135 = min((_e6118 + 1i), (_e6108.w - 1i));
                    let _e6136 = max(_e6118, 0i);
                    let _e6137 = _e6108.xy;
                    let _e6140 = textureLoad(global_6, (_e6137 + vec2<i32>(_e6128, _e6136)), 0i);
                    let _e6144 = textureLoad(global_6, (_e6137 + vec2<i32>(_e6131, _e6136)), 0i);
                    let _e6148 = textureLoad(global_6, (_e6137 + vec2<i32>(_e6128, _e6135)), 0i);
                    let _e6152 = textureLoad(global_6, (_e6137 + vec2<i32>(_e6131, _e6135)), 0i);
                    let _e6155 = vec3(_e6114.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6163 = local_10[(_e6106 + 1i)];
                    let _e6167 = ((_e6103 * vec2<f32>(_e6163.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6168 = floor(_e6167);
                    let _e6169 = (_e6167 - _e6168);
                    let _e6171 = i32(_e6168.x);
                    let _e6173 = i32(_e6168.y);
                    phi_25672_ = _e6171;
                    if (_e6171 < 0i) {
                        phi_25672_ = (_e6171 + _e6163.z);
                    }
                    let _e6178 = phi_25672_;
                    phi_25673_ = _e6178;
                    if (_e6178 >= _e6163.z) {
                        phi_25673_ = (_e6178 - _e6163.z);
                    }
                    let _e6183 = phi_25673_;
                    let _e6184 = (_e6183 + 1i);
                    let _e6186 = select(_e6184, 0i, (_e6184 == _e6163.z));
                    let _e6190 = min((_e6173 + 1i), (_e6163.w - 1i));
                    let _e6191 = max(_e6173, 0i);
                    let _e6192 = _e6163.xy;
                    let _e6195 = textureLoad(global_6, (_e6192 + vec2<i32>(_e6183, _e6191)), 0i);
                    let _e6199 = textureLoad(global_6, (_e6192 + vec2<i32>(_e6186, _e6191)), 0i);
                    let _e6203 = textureLoad(global_6, (_e6192 + vec2<i32>(_e6183, _e6190)), 0i);
                    let _e6207 = textureLoad(global_6, (_e6192 + vec2<i32>(_e6186, _e6190)), 0i);
                    let _e6210 = vec3(_e6169.x);
                    let _e6222 = global.member_29[1u];
                    phi_25679_ = (mix(mix(mix(_e6140.xyz, _e6144.xyz, _e6155), mix(_e6148.xyz, _e6152.xyz, _e6155), vec3(_e6114.y)), mix(mix(_e6195.xyz, _e6199.xyz, _e6210), mix(_e6203.xyz, _e6207.xyz, _e6210), vec3(_e6169.y)), vec3((_e6104 - f32(_e6106)))) * _e6222);
                } else {
                    let _e6227 = global.member_9;
                    let _e6230 = global.member_8;
                    let _e6239 = global.member_8[3u];
                    phi_25679_ = mix((mix(_e6227.xyz, _e6230.xyz, vec3(((reflect(-(_e1290), _e4352).y * 0.5f) + 0.5f))) * _e6239), _e4658, vec3(_e4329));
                }
                let _e6244 = phi_25679_;
                let _e6246 = reflect(-(_e1290), _e4352);
                phi_25761_ = vec3<f32>(0f, 0f, 0f);
                phi_25695_ = 0f;
                phi_25694_ = 0i;
                loop {
                    let _e6249 = phi_25761_;
                    let _e6251 = phi_25695_;
                    let _e6253 = phi_25694_;
                    local_65 = _e6251;
                    local_66 = _e6249;
                    if (_e6253 < i32(_e4797)) {
                        if (_e6251 > 0.999f) {
                            break;
                        }
                        let _e6256 = (_e6253 * 8i);
                        let _e6259 = global_5.member[_e6256];
                        let _e6260 = bitcast<vec4<f32>>(_e6259);
                        let _e6264 = global_5.member[(_e6256 + 1i)];
                        let _e6265 = bitcast<vec4<f32>>(_e6264);
                        let _e6269 = global_5.member[(_e6256 + 2i)];
                        let _e6270 = bitcast<vec4<f32>>(_e6269);
                        let _e6271 = _e6260.xyz;
                        let _e6275 = _e6265.xyz;
                        let _e6279 = _e6270.xyz;
                        let _e6283 = vec3<f32>((dot(_e6271, _e1288) + _e6260.w), (dot(_e6275, _e1288) + _e6265.w), (dot(_e6279, _e1288) + _e6270.w));
                        let _e6287 = global_5.member[(_e6256 + 3i)];
                        let _e6288 = bitcast<vec4<f32>>(_e6287);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6293 = (_e6288.xyz - abs(_e6283));
                                let _e6298 = min(_e6293.x, min(_e6293.y, _e6293.z));
                                if (_e6298 <= 0f) {
                                    phi_25696_ = 0f;
                                    break;
                                }
                                if (_e6288.w <= 0f) {
                                    phi_25696_ = 1f;
                                    break;
                                }
                                let _e6302 = min((_e6298 / _e6288.w), 1f);
                                phi_25696_ = ((_e6302 * _e6302) * (3f - (2f * _e6302)));
                                break;
                            }
                        }
                        let _e6308 = phi_25696_;
                        if (_e6308 <= 0f) {
                            phi_26692_ = _e6249;
                            phi_26691_ = _e6251;
                            continue;
                        }
                        let _e6313 = global_5.member[(_e6256 + 4i)];
                        let _e6314 = bitcast<vec4<f32>>(_e6313);
                        let _e6318 = global_5.member[(_e6256 + 5i)];
                        let _e6319 = bitcast<vec4<f32>>(_e6318);
                        let _e6323 = vec3<f32>(dot(_e6271, _e6246), dot(_e6275, _e6246), dot(_e6279, _e6246));
                        if (_e6314.w > 0.5f) {
                            let _e6326 = _e6314.xyz;
                            let _e6328 = -(_e6326);
                            let _e6329 = clamp(_e6283, _e6328, _e6326);
                            let _e6333 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6323));
                            let _e6337 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6328, _e6326, step(vec3<f32>(0f, 0f, 0f), _e6323)) - _e6329) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6323, _e6333)), _e6333);
                            let _e6346 = ((_e6329 + (_e6323 * max(min(_e6337.x, min(_e6337.y, _e6337.z)), 0f))) - _e6319.xyz);
                            if (dot(_e6346, _e6346) > 0.000000000001f) {
                                phi_25697_ = normalize(_e6346);
                            } else {
                                phi_25697_ = _e6323;
                            }
                            let _e6351 = phi_25697_;
                            phi_25698_ = _e6351;
                        } else {
                            phi_25698_ = _e6323;
                        }
                        let _e6353 = phi_25698_;
                        let _e6358 = global_5.member[(_e6256 + 6i)][0u];
                        let _e6359 = bitcast<i32>(_e6358);
                        let _e6370 = vec2<f32>(((atan2(_e6353.x, -(_e6353.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6353.y, -1f, 1f)) * 0.31830987f));
                        let _e6371 = (_e4329 * 5f);
                        let _e6373 = min(i32(_e6371), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6375 = local_8[_e6373];
                        let _e6377 = (_e6359 + _e6375.x);
                        let _e6381 = ((_e6370 * vec2<f32>(_e6375.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6382 = floor(_e6381);
                        let _e6383 = (_e6381 - _e6382);
                        let _e6385 = i32(_e6382.x);
                        let _e6387 = i32(_e6382.y);
                        phi_25699_ = _e6385;
                        if (_e6385 < 0i) {
                            phi_25699_ = (_e6385 + _e6375.y);
                        }
                        let _e6392 = phi_25699_;
                        phi_25700_ = _e6392;
                        if (_e6392 >= _e6375.y) {
                            phi_25700_ = (_e6392 - _e6375.y);
                        }
                        let _e6397 = phi_25700_;
                        let _e6398 = (_e6397 + 1i);
                        let _e6400 = select(_e6398, 0i, (_e6398 == _e6375.y));
                        let _e6407 = (_e6377 + (max(_e6387, 0i) * _e6375.y));
                        let _e6408 = (_e6407 + _e6397);
                        let _e6413 = global_5.member[(_e6408 >> bitcast<u32>(1i))];
                        if ((_e6408 & 1i) == 0i) {
                            phi_25706_ = _e6413.xy;
                        } else {
                            phi_25706_ = _e6413.zw;
                        }
                        let _e6419 = phi_25706_;
                        let _e6421 = unpack2x16float(_e6419.x);
                        let _e6428 = (_e6407 + _e6400);
                        let _e6433 = global_5.member[(_e6428 >> bitcast<u32>(1i))];
                        if ((_e6428 & 1i) == 0i) {
                            phi_25708_ = _e6433.xy;
                        } else {
                            phi_25708_ = _e6433.zw;
                        }
                        let _e6439 = phi_25708_;
                        let _e6441 = unpack2x16float(_e6439.x);
                        let _e6449 = (_e6377 + (min((_e6387 + 1i), (_e6375.z - 1i)) * _e6375.y));
                        let _e6450 = (_e6449 + _e6397);
                        let _e6455 = global_5.member[(_e6450 >> bitcast<u32>(1i))];
                        if ((_e6450 & 1i) == 0i) {
                            phi_25711_ = _e6455.xy;
                        } else {
                            phi_25711_ = _e6455.zw;
                        }
                        let _e6461 = phi_25711_;
                        let _e6463 = unpack2x16float(_e6461.x);
                        let _e6470 = (_e6449 + _e6400);
                        let _e6475 = global_5.member[(_e6470 >> bitcast<u32>(1i))];
                        if ((_e6470 & 1i) == 0i) {
                            phi_25712_ = _e6475.xy;
                        } else {
                            phi_25712_ = _e6475.zw;
                        }
                        let _e6481 = phi_25712_;
                        let _e6483 = unpack2x16float(_e6481.x);
                        let _e6491 = vec3(_e6383.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6499 = local_7[(_e6373 + 1i)];
                        let _e6501 = (_e6359 + _e6499.x);
                        let _e6505 = ((_e6370 * vec2<f32>(_e6499.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6506 = floor(_e6505);
                        let _e6507 = (_e6505 - _e6506);
                        let _e6509 = i32(_e6506.x);
                        let _e6511 = i32(_e6506.y);
                        phi_25713_ = _e6509;
                        if (_e6509 < 0i) {
                            phi_25713_ = (_e6509 + _e6499.y);
                        }
                        let _e6516 = phi_25713_;
                        phi_25714_ = _e6516;
                        if (_e6516 >= _e6499.y) {
                            phi_25714_ = (_e6516 - _e6499.y);
                        }
                        let _e6521 = phi_25714_;
                        let _e6522 = (_e6521 + 1i);
                        let _e6524 = select(_e6522, 0i, (_e6522 == _e6499.y));
                        let _e6531 = (_e6501 + (max(_e6511, 0i) * _e6499.y));
                        let _e6532 = (_e6531 + _e6521);
                        let _e6537 = global_5.member[(_e6532 >> bitcast<u32>(1i))];
                        if ((_e6532 & 1i) == 0i) {
                            phi_25720_ = _e6537.xy;
                        } else {
                            phi_25720_ = _e6537.zw;
                        }
                        let _e6543 = phi_25720_;
                        let _e6545 = unpack2x16float(_e6543.x);
                        let _e6552 = (_e6531 + _e6524);
                        let _e6557 = global_5.member[(_e6552 >> bitcast<u32>(1i))];
                        if ((_e6552 & 1i) == 0i) {
                            phi_25722_ = _e6557.xy;
                        } else {
                            phi_25722_ = _e6557.zw;
                        }
                        let _e6563 = phi_25722_;
                        let _e6565 = unpack2x16float(_e6563.x);
                        let _e6573 = (_e6501 + (min((_e6511 + 1i), (_e6499.z - 1i)) * _e6499.y));
                        let _e6574 = (_e6573 + _e6521);
                        let _e6579 = global_5.member[(_e6574 >> bitcast<u32>(1i))];
                        if ((_e6574 & 1i) == 0i) {
                            phi_25725_ = _e6579.xy;
                        } else {
                            phi_25725_ = _e6579.zw;
                        }
                        let _e6585 = phi_25725_;
                        let _e6587 = unpack2x16float(_e6585.x);
                        let _e6594 = (_e6573 + _e6524);
                        let _e6599 = global_5.member[(_e6594 >> bitcast<u32>(1i))];
                        if ((_e6594 & 1i) == 0i) {
                            phi_25726_ = _e6599.xy;
                        } else {
                            phi_25726_ = _e6599.zw;
                        }
                        let _e6605 = phi_25726_;
                        let _e6607 = unpack2x16float(_e6605.x);
                        let _e6615 = vec3(_e6507.x);
                        let _e6628 = (_e6308 * (1f - _e6251));
                        phi_26692_ = (_e6249 + ((mix(mix(mix(vec3<f32>(_e6421.x, _e6421.y, unpack2x16float(_e6419.y).x), vec3<f32>(_e6441.x, _e6441.y, unpack2x16float(_e6439.y).x), _e6491), mix(vec3<f32>(_e6463.x, _e6463.y, unpack2x16float(_e6461.y).x), vec3<f32>(_e6483.x, _e6483.y, unpack2x16float(_e6481.y).x), _e6491), vec3(_e6383.y)), mix(mix(vec3<f32>(_e6545.x, _e6545.y, unpack2x16float(_e6543.y).x), vec3<f32>(_e6565.x, _e6565.y, unpack2x16float(_e6563.y).x), _e6615), mix(vec3<f32>(_e6587.x, _e6587.y, unpack2x16float(_e6585.y).x), vec3<f32>(_e6607.x, _e6607.y, unpack2x16float(_e6605.y).x), _e6615), vec3(_e6507.y)), vec3((_e6371 - f32(_e6373)))) * _e6319.w) * _e6628));
                        phi_26691_ = (_e6251 + _e6628);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6633 = phi_26692_;
                        let _e6635 = phi_26691_;
                        phi_25761_ = _e6633;
                        phi_25695_ = _e6635;
                        phi_25694_ = (_e6253 + 1i);
                    }
                }
                let _e6638 = local_65;
                let _e6642 = local_66;
                let _e6643 = (_e6642 + (_e6244 * (1f - _e6638)));
                phi_5440_ = _e2059;
                if _e2059 {
                    let _e6646 = global.member_33[2u];
                    phi_5440_ = (_e6646 > 0.5f);
                }
                let _e6649 = phi_5440_;
                phi_25871_ = _e6643;
                if _e6649 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6652 = global.member_31;
                            let _e6653 = _e6652.xyz;
                            let _e6656 = global.member_33[0u];
                            let _e6661 = global.member_31[3u];
                            let _e6670 = global.member_32[1u];
                            let _e6676 = global.member_32[0u];
                            let _e6679 = (((_e6676 * (1f - smoothstep((_e6656 * 0.5f), _e6656, abs((dot(_e6653, _e1288) - _e6661))))) * smoothstep(0.5f, 0.9f, dot(_e1295, _e6653))) * (1f - smoothstep((_e6670 * 0.5f), _e6670, _e4329)));
                            if (_e6679 <= 0f) {
                                phi_25837_ = _e6643;
                                break;
                            }
                            let _e6686 = global.member_32[3u];
                            let _e6688 = (_e1288 + ((_e1280 - (_e6653 * dot(_e1280, _e6653))) * _e6686));
                            let _e6690 = global.member_30;
                            let _e6695 = (_e6690 * vec4<f32>(_e6688.x, _e6688.y, _e6688.z, 1f));
                            let _e6707 = global.member_32[2u];
                            phi_25836_ = 0f;
                            phi_25835_ = vec3<f32>(0f, 0f, 0f);
                            phi_25834_ = 0i;
                            loop {
                                let _e6710 = phi_25836_;
                                let _e6712 = phi_25835_;
                                let _e6714 = phi_25834_;
                                local_67 = _e6712;
                                local_68 = _e6710;
                                if (_e6714 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6716 = f32(_e6714);
                                    let _e6721 = (_e6716 * 2.3999631f);
                                    let _e6725 = global.member_33[1u];
                                    let _e6730 = ((((vec2<f32>(_e6695.x, -(_e6695.y)) / vec2(_e6695.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6721) * _e6725), sin(_e6721)) * (sqrt(((_e6716 + 0.5f) * 0.083333336f)) * (_e6707 * _e4329))));
                                    let _e6732 = min(_e6730, (vec2<f32>(1f, 1f) - _e6730));
                                    let _e6736 = smoothstep(0f, 0.04f, min(_e6732.x, _e6732.y));
                                    let _e6738 = textureSampleLevel(global_24, global_7, clamp(_e6730, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6739 = _e6738.xyz;
                                    phi_25836_ = (_e6710 + (_e6738.w * _e6736));
                                    phi_25835_ = (_e6712 + ((_e6739 / (vec3<f32>(1f, 1f, 1f) - min(_e6739, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6736));
                                    phi_25834_ = (_e6714 + 1i);
                                }
                            }
                            let _e6750 = local_67;
                            let _e6753 = local_68;
                            phi_25837_ = mix(_e6643, ((_e6750 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6643 * (1f - (_e6753 * 0.083333336f)))), vec3(_e6679));
                            break;
                        }
                    }
                    let _e6761 = phi_25837_;
                    phi_25871_ = _e6761;
                }
                let _e6763 = phi_25871_;
                phi_25870_ = _e6763;
            }
            let _e6765 = phi_25870_;
            phi_26129_ = (_e4794 + (((_e4789 * (_e6079 - _e4658)) + (_e4787 * (_e6765 - _e4782))) * _e2145));
        }
        let _e6774 = phi_26129_;
        let _e6777 = global.member_13[3u];
        phi_26207_ = _e6774;
        if (_e6777 > 0.5f) {
            let _e6780 = global.member_11;
            let _e6785 = global.member_11[3u];
            let _e6787 = global_3;
            let _e6788 = _e6787.xy;
            let _e6790 = global.member_12;
            let _e6795 = global.member_13;
            let _e6798 = clamp(floor((_e6788 * _e6790.xy)), vec2<f32>(0f, 0f), (_e6795.xy - vec2<f32>(1f, 1f)));
            let _e6803 = global.member_12[2u];
            let _e6807 = global.member_12[3u];
            let _e6812 = global.member_13[2u];
            let _e6817 = global.member_13[1u];
            let _e6823 = global.member_13[0u];
            let _e6827 = u32(((((clamp(floor(((log2(max((dot(_e6780.xyz, _e1288) + _e6785), 0.000001f)) * _e6803) + _e6807)), 0f, (_e6812 - 1f)) * _e6817) + _e6798.y) * _e6823) + _e6798.x));
            let _e6834 = global_22.member[(_e6827 >> bitcast<u32>(2i))][(_e6827 & 3u)];
            let _e6835 = (_e6834 & 65535u);
            phi_26128_ = _e6774;
            phi_25972_ = _e6835;
            loop {
                let _e6839 = phi_26128_;
                let _e6841 = phi_25972_;
                local_89 = _e6839;
                if (_e6841 < (_e6835 + (_e6834 >> bitcast<u32>(16i)))) {
                    let _e6844 = (_e6841 / 3u);
                    let _e6851 = global_23.member[(_e6844 >> bitcast<u32>(2i))][(_e6844 & 3u)];
                    let _e6857 = ((_e6851 >> bitcast<u32>(((_e6841 - (_e6844 * 3u)) * 10u))) & 1023u);
                    let _e6860 = global_18.member[_e6857];
                    let _e6862 = (_e6860.xyz - _e1288);
                    let _e6863 = dot(_e6862, _e6862);
                    let _e6865 = (_e6863 * _e6860.w);
                    let _e6868 = clamp((1f - (_e6865 * _e6865)), 0f, 1f);
                    let _e6871 = (_e6862 * inverseSqrt(max(_e6863, 0.00000001f)));
                    let _e6874 = global_20.member[_e6857];
                    let _e6877 = global_21.member[_e6857];
                    let _e6885 = clamp(((dot(-(_e6871), _e6877.xyz) * _e6874.w) + _e6877.w), 0f, 1f);
                    let _e6892 = (_e6874.xyz * ((((_e6868 * _e6868) * _e6885) * _e6885) / max(_e6863, 0.0001f)));
                    phi_26126_ = _e6892;
                    if _e1298 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6896 = global.member_21[2u];
                                let _e6897 = u32(_e6896);
                                if (_e6857 < _e6897) {
                                    let _e6901 = global.member_26[_e6857];
                                    let _e6904 = global.member_15[_e6857];
                                    let _e6913 = (_e6901.z * max((_e6904 * vec4<f32>(_e1288.x, _e1288.y, _e1288.z, 1f)).w, 0f));
                                    let _e6916 = global.member_25[0u];
                                    let _e6922 = global.member_25[1u];
                                    let _e6925 = ((_e1288 + (_e1295 * (_e6913 * _e6916))) + (_e6871 * (_e6913 * _e6922)));
                                    let _e6930 = (_e6904 * vec4<f32>(_e6925.x, _e6925.y, _e6925.z, 1f));
                                    if (_e6930.w <= 0f) {
                                        phi_26009_ = 1f;
                                        break;
                                    }
                                    let _e6935 = (_e6930.xyz / vec3(_e6930.w));
                                    let _e6937 = (_e6935.x < 0f);
                                    phi_18461_ = _e6937;
                                    if !(_e6937) {
                                        phi_18461_ = (_e6935.x > 1f);
                                    }
                                    let _e6941 = phi_18461_;
                                    phi_18468_ = _e6941;
                                    if !(_e6941) {
                                        phi_18468_ = (_e6935.y < 0f);
                                    }
                                    let _e6946 = phi_18468_;
                                    phi_18475_ = _e6946;
                                    if !(_e6946) {
                                        phi_18475_ = (_e6935.y > 1f);
                                    }
                                    let _e6951 = phi_18475_;
                                    phi_18482_ = _e6951;
                                    if !(_e6951) {
                                        phi_18482_ = (_e6935.z > 1f);
                                    }
                                    let _e6956 = phi_18482_;
                                    if _e6956 {
                                        phi_26009_ = 1f;
                                        break;
                                    }
                                    let _e6959 = _e6901.xy;
                                    let _e6961 = global.member_23;
                                    let _e6962 = _e6961.zw;
                                    let _e6965 = global.member_25[3u];
                                    let _e6967 = (_e6959 + (_e6935.xy * _e6962));
                                    let _e6969 = global.member_22;
                                    let _e6970 = _e6969.xy;
                                    let _e6971 = (_e6970 * 0.5f);
                                    let _e6972 = (_e6959 + _e6971);
                                    let _e6974 = ((_e6959 + _e6962) - _e6971);
                                    let _e6979 = vec4<f32>(_e6972.x, _e6972.y, _e6974.x, _e6974.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6983 = global.member_25[2u];
                                            let _e6984 = i32(_e6983);
                                            if (_e6984 > 0i) {
                                                let _e6989 = global.member_10[3u];
                                                let _e6997 = (fract((52.982918f * fract(dot((_e6788 + vec2((5.588238f * _e6989))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26008_ = vec2<f32>(cos(_e6997), sin(_e6997));
                                                phi_26006_ = 0f;
                                                phi_26005_ = 0f;
                                                phi_26004_ = 0i;
                                                loop {
                                                    let _e7004 = phi_26008_;
                                                    let _e7006 = phi_26006_;
                                                    let _e7008 = phi_26005_;
                                                    let _e7010 = phi_26004_;
                                                    local_69 = _e7008;
                                                    local_70 = _e7006;
                                                    if (_e7010 < _e6984) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7014 = ((f32(_e7010) + 0.5f) * (1f / f32(_e6984)));
                                                        let _e7018 = (1f - (0.5f * _e7014));
                                                        let _e7023 = clamp((_e6967 + ((_e7004 * sqrt(_e7014)) * (_e6970 * _e6965))), _e6979.xy, _e6979.zw);
                                                        let _e7028 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7023.x, _e7023.y, _e6935.z).xy, _e6935.z);
                                                        phi_26008_ = vec2<f32>(((_e7004.x * -0.7373688f) - (_e7004.y * 0.6754903f)), ((_e7004.x * 0.6754903f) + (_e7004.y * -0.7373688f)));
                                                        phi_26006_ = (_e7006 + _e7018);
                                                        phi_26005_ = (_e7008 + (_e7018 * _e7028));
                                                        phi_26004_ = (_e7010 + 1i);
                                                    }
                                                }
                                                let _e7043 = local_69;
                                                let _e7045 = local_70;
                                                phi_26007_ = (_e7043 / _e7045);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7050 = global.member_22[2u];
                                                    let _e7051 = i32(_e7050);
                                                    if (_e7051 <= 0i) {
                                                        let _e7055 = clamp(_e6967, _e6979.xy, _e6979.zw);
                                                        let _e7060 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7055.x, _e7055.y, _e6935.z).xy, _e6935.z);
                                                        phi_26003_ = _e7060;
                                                        break;
                                                    }
                                                    let _e7062 = ((_e6967 / _e6970) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7063 = floor(_e7062);
                                                    let _e7064 = (_e7062 - _e7063);
                                                    let _e7066 = (_e7051 == 1i);
                                                    if _e7066 {
                                                        let _e7067 = (_e7064 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7067);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7067);
                                                        let _e7073 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7064) / _e7073) - vec2<f32>(1f, 1f));
                                                        let _e7077 = local_3[1i];
                                                        local_4[1i] = ((_e7064 / _e7077) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7081 = (_e7064 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7081);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7081);
                                                        let _e7089 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7064 * 2f)) / _e7089) - vec2<f32>(2f, 2f));
                                                        let _e7094 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7064) / _e7094);
                                                        let _e7097 = local_3[2i];
                                                        local_4[2i] = ((_e7064 / _e7097) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7102 = select(3i, 2i, _e7066);
                                                    phi_25996_ = 0f;
                                                    phi_25993_ = 0i;
                                                    loop {
                                                        let _e7104 = phi_25996_;
                                                        let _e7106 = phi_25993_;
                                                        local_71 = _e7104;
                                                        if (_e7106 < _e7102) {
                                                            phi_26002_ = _e7104;
                                                            phi_25999_ = 0i;
                                                            loop {
                                                                let _e7109 = phi_26002_;
                                                                let _e7111 = phi_25999_;
                                                                local_87 = _e7109;
                                                                if (_e7111 < _e7102) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7115 = local_4[_e7111][0u];
                                                                    let _e7118 = local_4[_e7106][1u];
                                                                    let _e7124 = clamp((_e6970 * ((_e7063 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7115, _e7118))), _e6979.xy, _e6979.zw);
                                                                    let _e7127 = local_3[_e7111][0u];
                                                                    let _e7130 = local_3[_e7106][1u];
                                                                    let _e7136 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7124.x, _e7124.y, _e6935.z).xy, _e6935.z);
                                                                    phi_26002_ = (_e7109 + ((_e7127 * _e7130) * _e7136));
                                                                    phi_25999_ = (_e7111 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9233 = local_87;
                                                            phi_25996_ = _e9233;
                                                            phi_25993_ = (_e7106 + 1i);
                                                        }
                                                    }
                                                    let _e7142 = local_71;
                                                    phi_26003_ = (_e7142 * select(0.0069444445f, 0.0625f, _e7066));
                                                    break;
                                                }
                                            }
                                            let _e7145 = phi_26003_;
                                            phi_26007_ = _e7145;
                                            break;
                                        }
                                    }
                                    let _e7147 = phi_26007_;
                                    phi_26009_ = _e7147;
                                    break;
                                }
                                let _e7148 = (_e6857 - _e6897);
                                let _e7151 = global.member_21[3u];
                                if (_e7148 >= u32(_e7151)) {
                                    phi_26009_ = 1f;
                                    break;
                                }
                                let _e7156 = global.member_27[_e7148];
                                let _e7159 = global.member_28[_e7148];
                                let _e7161 = _e7156.xyz;
                                let _e7164 = (_e7156.w * length((_e1288 - _e7161)));
                                let _e7167 = global.member_25[0u];
                                let _e7173 = global.member_25[1u];
                                let _e7177 = (((_e1288 + (_e1295 * (_e7164 * _e7167))) + (_e6871 * (_e7164 * _e7173))) - _e7161);
                                let _e7178 = abs(_e7177);
                                let _e7181 = (_e7178.x >= _e7178.y);
                                phi_18554_ = _e7181;
                                if _e7181 {
                                    phi_18554_ = (_e7178.x >= _e7178.z);
                                }
                                let _e7185 = phi_18554_;
                                if _e7185 {
                                    phi_25975_ = select(1i, 0i, (_e7177.x > 0f));
                                    phi_25973_ = _e7178.x;
                                } else {
                                    let _e7190 = (_e7178.y >= _e7178.z);
                                    if _e7190 {
                                        phi_25976_ = select(3i, 2i, (_e7177.y > 0f));
                                    } else {
                                        phi_25976_ = select(5i, 4i, (_e7177.z > 0f));
                                    }
                                    let _e7198 = phi_25976_;
                                    phi_25975_ = _e7198;
                                    phi_25973_ = select(_e7178.z, _e7178.y, _e7190);
                                }
                                let _e7201 = phi_25975_;
                                let _e7203 = phi_25973_;
                                if (_e7203 <= 0f) {
                                    phi_26009_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7206 = local_5[_e7201];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7209 = local_6[_e7201];
                                let _e7214 = global.member_24[2u];
                                let _e7217 = (vec2<f32>(dot(_e7177, _e7206), dot(_e7177, _e7209)) / vec2((_e7203 * _e7214)));
                                let _e7221 = (_e7159.z + (_e7159.w / _e7203));
                                if (_e7221 > 1f) {
                                    phi_26009_ = 1f;
                                    break;
                                }
                                let _e7236 = global.member_24;
                                let _e7237 = _e7236.xy;
                                let _e7239 = (_e7159.xy + (vec2<f32>(f32((_e7201 - (i32(floor((f32(_e7201) / f32(3i)))) * 3i))), f32((_e7201 / 3i))) * _e7237));
                                let _e7249 = global.member_25[3u];
                                let _e7251 = (_e7239 + (vec2<f32>((0.5f + (0.5f * _e7217.x)), (0.5f - (0.5f * _e7217.y))) * _e7237));
                                let _e7253 = global.member_22;
                                let _e7254 = _e7253.xy;
                                let _e7255 = (_e7254 * 0.5f);
                                let _e7256 = (_e7239 + _e7255);
                                let _e7258 = ((_e7239 + _e7237) - _e7255);
                                let _e7263 = vec4<f32>(_e7256.x, _e7256.y, _e7258.x, _e7258.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7267 = global.member_25[2u];
                                        let _e7268 = i32(_e7267);
                                        if (_e7268 > 0i) {
                                            let _e7273 = global.member_10[3u];
                                            let _e7281 = (fract((52.982918f * fract(dot((_e6788 + vec2((5.588238f * _e7273))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25992_ = vec2<f32>(cos(_e7281), sin(_e7281));
                                            phi_25990_ = 0f;
                                            phi_25989_ = 0f;
                                            phi_25988_ = 0i;
                                            loop {
                                                let _e7288 = phi_25992_;
                                                let _e7290 = phi_25990_;
                                                let _e7292 = phi_25989_;
                                                let _e7294 = phi_25988_;
                                                local_72 = _e7292;
                                                local_73 = _e7290;
                                                if (_e7294 < _e7268) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7298 = ((f32(_e7294) + 0.5f) * (1f / f32(_e7268)));
                                                    let _e7302 = (1f - (0.5f * _e7298));
                                                    let _e7307 = clamp((_e7251 + ((_e7288 * sqrt(_e7298)) * (_e7254 * _e7249))), _e7263.xy, _e7263.zw);
                                                    let _e7312 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7307.x, _e7307.y, _e7221).xy, _e7221);
                                                    phi_25992_ = vec2<f32>(((_e7288.x * -0.7373688f) - (_e7288.y * 0.6754903f)), ((_e7288.x * 0.6754903f) + (_e7288.y * -0.7373688f)));
                                                    phi_25990_ = (_e7290 + _e7302);
                                                    phi_25989_ = (_e7292 + (_e7302 * _e7312));
                                                    phi_25988_ = (_e7294 + 1i);
                                                }
                                            }
                                            let _e7327 = local_72;
                                            let _e7329 = local_73;
                                            phi_25991_ = (_e7327 / _e7329);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7334 = global.member_22[2u];
                                                let _e7335 = i32(_e7334);
                                                if (_e7335 <= 0i) {
                                                    let _e7339 = clamp(_e7251, _e7263.xy, _e7263.zw);
                                                    let _e7344 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7339.x, _e7339.y, _e7221).xy, _e7221);
                                                    phi_25987_ = _e7344;
                                                    break;
                                                }
                                                let _e7346 = ((_e7251 / _e7254) + vec2<f32>(0.5f, 0.5f));
                                                let _e7347 = floor(_e7346);
                                                let _e7348 = (_e7346 - _e7347);
                                                let _e7350 = (_e7335 == 1i);
                                                if _e7350 {
                                                    let _e7351 = (_e7348 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7351);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7351);
                                                    let _e7357 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7348) / _e7357) - vec2<f32>(1f, 1f));
                                                    let _e7361 = local_1[1i];
                                                    local_2[1i] = ((_e7348 / _e7361) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7365 = (_e7348 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7365);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7365);
                                                    let _e7373 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7348 * 2f)) / _e7373) - vec2<f32>(2f, 2f));
                                                    let _e7378 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7348) / _e7378);
                                                    let _e7381 = local_1[2i];
                                                    local_2[2i] = ((_e7348 / _e7381) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7386 = select(3i, 2i, _e7350);
                                                phi_25980_ = 0f;
                                                phi_25977_ = 0i;
                                                loop {
                                                    let _e7388 = phi_25980_;
                                                    let _e7390 = phi_25977_;
                                                    local_74 = _e7388;
                                                    if (_e7390 < _e7386) {
                                                        phi_25986_ = _e7388;
                                                        phi_25983_ = 0i;
                                                        loop {
                                                            let _e7393 = phi_25986_;
                                                            let _e7395 = phi_25983_;
                                                            local_88 = _e7393;
                                                            if (_e7395 < _e7386) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7399 = local_2[_e7395][0u];
                                                                let _e7402 = local_2[_e7390][1u];
                                                                let _e7408 = clamp((_e7254 * ((_e7347 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7399, _e7402))), _e7263.xy, _e7263.zw);
                                                                let _e7411 = local_1[_e7395][0u];
                                                                let _e7414 = local_1[_e7390][1u];
                                                                let _e7420 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7408.x, _e7408.y, _e7221).xy, _e7221);
                                                                phi_25986_ = (_e7393 + ((_e7411 * _e7414) * _e7420));
                                                                phi_25983_ = (_e7395 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9252 = local_88;
                                                        phi_25980_ = _e9252;
                                                        phi_25977_ = (_e7390 + 1i);
                                                    }
                                                }
                                                let _e7426 = local_74;
                                                phi_25987_ = (_e7426 * select(0.0069444445f, 0.0625f, _e7350));
                                                break;
                                            }
                                        }
                                        let _e7429 = phi_25987_;
                                        phi_25991_ = _e7429;
                                        break;
                                    }
                                }
                                let _e7431 = phi_25991_;
                                phi_26009_ = _e7431;
                                break;
                            }
                        }
                        let _e7433 = phi_26009_;
                        phi_26126_ = (_e6892 * _e7433);
                    }
                    let _e7436 = phi_26126_;
                    let _e7438 = normalize((_e6871 + _e1290));
                    let _e7440 = clamp(dot(_e1280, _e6871), 0f, 1f);
                    let _e7442 = clamp(dot(_e1280, _e7438), 0f, 1f);
                    let _e7448 = (_e4334 + (_e4371 * pow((1f - clamp(dot(_e1290, _e7438), 0f, 1f)), 5f)));
                    let _e7451 = (((_e7442 * _e7442) * _e4376) + 1f);
                    local_86 = (_e6839 + (((((vec3<f32>(1f, 1f, 1f) - _e7448) * _e4332) + ((_e7448 * ((_e4374 / ((3.1415927f * _e7451) * _e7451)) * (0.5f / max(((_e7440 * _e4386) + (_e4366 * sqrt((((_e7440 * _e7440) * _e4383) + _e4374)))), 0.00001f)))) * 3.1415927f)) * _e7440) * _e7436));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9219 = local_86;
                    phi_26128_ = _e9219;
                    phi_25972_ = (_e6841 + bitcast<u32>(1i));
                }
            }
            let _e9263 = local_89;
            phi_26207_ = _e9263;
        }
        let _e7476 = phi_26207_;
        phi_26203_ = _e7476;
    }
    let _e7478 = phi_26203_;
    let _e7481 = global_10.member_1[1u];
    let _e7485 = global_10.member_5;
    let _e7487 = textureSample(global_31, global_7, _e308);
    let _e7490 = global_29;
    let _e7496 = -(length(_e1289));
    let _e7499 = global.member_7[3u];
    let _e7505 = global.member_9[3u];
    phi_26293_ = (1f - exp((_e7496 * _e7499)));
    if (_e7505 != 0f) {
        let _e7509 = (_e7505 * (_e1288 - _e1287).y);
        if (abs(_e7509) < 0.0001f) {
            phi_26290_ = (1f - (0.5f * _e7509));
        } else {
            phi_26290_ = ((1f - exp(min(-(_e7509), 60f))) / _e7509);
        }
        let _e7520 = phi_26290_;
        let _e7524 = global.member_6[1u];
        let _e7527 = global.member_6[3u];
        phi_26293_ = (1f - exp(((_e7496 * (_e7499 * exp(min((-(_e7505) * (_e7524 - _e7527)), 30f)))) * _e7520)));
    }
    let _e7538 = phi_26293_;
    let _e7540 = global.member_7;
    let _e7546 = global.member_34[2u];
    phi_26344_ = mix((mix(_e7478, _e2051, vec3(_e7481)) + ((_e7485.xyz * _e7487.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7490.yzw))), _e7540.xyz, vec3(_e7538));
    if (_e7546 > 0.5f) {
        let _e7550 = global.member_29[0u];
        if (_e7550 > 0.5f) {
            let _e7553 = global.member_29;
            let _e7560 = ((_e7553.z * _e1280.x) - (_e7553.w * _e1280.z));
            let _e7564 = ((_e7553.w * _e1280.x) + (_e7553.z * _e1280.z));
            let _e7568 = (1.092548f * _e7560);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1280.y), (0.488603f * _e7564), (0.488603f * _e7560), (_e7568 * _e1280.y), ((1.092548f * _e1280.y) * _e7564), (0.315392f * (((3f * _e7564) * _e7564) - 1f)), (_e7568 * _e7564), (0.546274f * ((_e7560 * _e7560) - (_e1280.y * _e1280.y))));
            phi_26303_ = vec3<f32>(0f, 0f, 0f);
            phi_26302_ = 0i;
            loop {
                let _e7583 = phi_26303_;
                let _e7585 = phi_26302_;
                local_75 = _e7583;
                if (_e7585 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7589 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e7585, 0i)), 0i);
                    let _e7592 = local[_e7585];
                    phi_26303_ = (_e7583 + (_e7589.xyz * _e7592));
                    phi_26302_ = (_e7585 + 1i);
                }
            }
            let _e7597 = local_75;
            let _e7601 = global.member_29[1u];
            phi_26304_ = (max(_e7597, vec3<f32>(0f, 0f, 0f)) * _e7601);
        } else {
            let _e7604 = global.member_9;
            let _e7607 = global.member_8;
            let _e7616 = global.member_8[3u];
            phi_26304_ = (mix(_e7604.xyz, _e7607.xyz, vec3(((_e1280.y * 0.5f) + 0.5f))) * _e7616);
        }
        let _e7619 = phi_26304_;
        let _e7622 = global.member_34[1u];
        phi_26309_ = _e7619;
        if (_e7622 > 0.5f) {
            let _e7627 = global.member_34[0u];
            phi_26308_ = _e7619;
            phi_26307_ = 0i;
            loop {
                let _e7630 = phi_26308_;
                let _e7632 = phi_26307_;
                local_90 = _e7630;
                if (_e7632 < i32(_e7622)) {
                    let _e7635 = (8i * (i32(_e7627) + _e7632));
                    let _e7639 = global_5.member[(_e7635 + 3i)];
                    let _e7640 = bitcast<vec4<f32>>(_e7639);
                    let _e7643 = global_5.member[_e7635];
                    let _e7644 = bitcast<vec4<f32>>(_e7643);
                    let _e7648 = global_5.member[(_e7635 + 1i)];
                    let _e7649 = bitcast<vec4<f32>>(_e7648);
                    let _e7653 = global_5.member[(_e7635 + 2i)];
                    let _e7654 = bitcast<vec4<f32>>(_e7653);
                    let _e7655 = _e7644.xyz;
                    let _e7659 = _e7649.xyz;
                    let _e7663 = _e7654.xyz;
                    let _e7667 = vec3<f32>((dot(_e7655, _e1288) + _e7644.w), (dot(_e7659, _e1288) + _e7649.w), (dot(_e7663, _e1288) + _e7654.w));
                    let _e7668 = _e7640.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7672 = (_e7668 - abs(_e7667));
                            let _e7677 = min(_e7672.x, min(_e7672.y, _e7672.z));
                            if (_e7677 <= 0f) {
                                phi_26517_ = 0f;
                                break;
                            }
                            if (_e7640.w <= 0f) {
                                phi_26517_ = 1f;
                                break;
                            }
                            let _e7681 = min((_e7677 / _e7640.w), 1f);
                            phi_26517_ = ((_e7681 * _e7681) * (3f - (2f * _e7681)));
                            break;
                        }
                    }
                    let _e7687 = phi_26517_;
                    if (_e7687 <= 0f) {
                        phi_26721_ = _e7630;
                        continue;
                    }
                    let _e7692 = global_5.member[(_e7635 + 4i)];
                    let _e7694 = bitcast<vec4<f32>>(_e7692).xyz;
                    let _e7698 = global_5.member[(_e7635 + 5i)];
                    let _e7699 = bitcast<vec4<f32>>(_e7698);
                    let _e7704 = global_5.member[(_e7635 + 6i)][0u];
                    let _e7705 = bitcast<i32>(_e7704);
                    let _e7706 = dot(_e7655, _e1280);
                    let _e7707 = dot(_e7659, _e1280);
                    let _e7708 = dot(_e7663, _e1280);
                    let _e7709 = vec3<f32>(_e7706, _e7707, _e7708);
                    let _e7715 = ((_e1288 + (_e1280 * _e7699.x)) + (_e1290 * _e7699.y));
                    let _e7730 = clamp(((((vec3<f32>((dot(_e7655, _e7715) + _e7644.w), (dot(_e7659, _e7715) + _e7649.w), (dot(_e7663, _e7715) + _e7654.w)) + _e7668) / max((_e7668 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7694) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7694 - vec3<f32>(1f, 1f, 1f)));
                    let _e7731 = vec3<i32>(_e7694);
                    let _e7735 = min(vec3<i32>(_e7730), max((_e7731 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7737 = (_e7730 - vec3<f32>(_e7735));
                    let _e7738 = (0.488603f * _e7707);
                    let _e7739 = (0.488603f * _e7708);
                    let _e7740 = (0.488603f * _e7706);
                    let _e7741 = (1.092548f * _e7706);
                    let _e7742 = (_e7741 * _e7707);
                    let _e7744 = ((1.092548f * _e7707) * _e7708);
                    let _e7748 = (0.315392f * (((3f * _e7708) * _e7708) - 1f));
                    let _e7749 = (_e7741 * _e7708);
                    let _e7753 = (0.546274f * ((_e7706 * _e7706) - (_e7707 * _e7707)));
                    let _e7754 = (_e7731 - vec3<i32>(1i, 1i, 1i));
                    let _e7755 = min(_e7735, _e7754);
                    let _e7766 = (_e7705 + ((_e7755.x + (_e7731.x * (_e7755.y + (_e7731.y * _e7755.z)))) * 4i));
                    let _e7767 = (vec3<f32>(1f, 1f, 1f) - _e7737);
                    let _e7774 = ((((((vec3<f32>(_e7755) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7694) * _e7668) * 2f) - _e7668) - _e7667);
                    let _e7780 = (dot((_e7774 * inverseSqrt(max(dot(_e7774, _e7774), 0.0000000001f))), _e7709) + 1f);
                    let _e7783 = (_e7767.x * _e7767.y);
                    let _e7790 = (_e7766 + 3i);
                    let _e7794 = global_5.member[_e7790][1u];
                    let _e7799 = (((_e7783 * _e7767.z) * ((0.25f * (_e7780 * _e7780)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7794).y > 0.5f)));
                    let _e7802 = global_5.member[_e7766];
                    let _e7806 = global_5.member[(_e7766 + 1i)];
                    let _e7810 = global_5.member[(_e7766 + 2i)];
                    let _e7813 = global_5.member[_e7790];
                    let _e7815 = unpack2x16float(_e7802.x);
                    let _e7817 = unpack2x16float(_e7802.y);
                    let _e7819 = unpack2x16float(_e7802.z);
                    let _e7821 = unpack2x16float(_e7802.w);
                    let _e7823 = unpack2x16float(_e7806.x);
                    let _e7825 = unpack2x16float(_e7806.y);
                    let _e7827 = unpack2x16float(_e7806.z);
                    let _e7829 = unpack2x16float(_e7806.w);
                    let _e7831 = unpack2x16float(_e7810.x);
                    let _e7833 = unpack2x16float(_e7810.y);
                    let _e7835 = unpack2x16float(_e7810.z);
                    let _e7837 = unpack2x16float(_e7810.w);
                    let _e7839 = unpack2x16float(_e7813.x);
                    let _e7895 = ((((((((((vec3<f32>(_e7815.x, _e7815.y, _e7817.x) * 0.282095f) + (vec3<f32>(_e7817.y, _e7819.x, _e7819.y) * _e7738)) + (vec3<f32>(_e7821.x, _e7821.y, _e7823.x) * _e7739)) + (vec3<f32>(_e7823.y, _e7825.x, _e7825.y) * _e7740)) + (vec3<f32>(_e7827.x, _e7827.y, _e7829.x) * _e7742)) + (vec3<f32>(_e7829.y, _e7831.x, _e7831.y) * _e7744)) + (vec3<f32>(_e7833.x, _e7833.y, _e7835.x) * _e7748)) + (vec3<f32>(_e7835.y, _e7837.x, _e7837.y) * _e7749)) + (vec3<f32>(_e7839.x, _e7839.y, unpack2x16float(_e7813.y).x) * _e7753)) * _e7799);
                    let _e7901 = min((_e7735 + vec3<i32>(1i, 0i, 0i)), _e7754);
                    let _e7910 = (_e7705 + ((_e7901.x + (_e7731.x * (_e7901.y + (_e7731.y * _e7901.z)))) * 4i));
                    let _e7917 = ((((((vec3<f32>(_e7901) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7694) * _e7668) * 2f) - _e7668) - _e7667);
                    let _e7923 = (dot((_e7917 * inverseSqrt(max(dot(_e7917, _e7917), 0.0000000001f))), _e7709) + 1f);
                    let _e7925 = (_e7737.x * _e7767.y);
                    let _e7931 = (_e7910 + 3i);
                    let _e7935 = global_5.member[_e7931][1u];
                    let _e7940 = (((_e7925 * _e7767.z) * ((0.25f * (_e7923 * _e7923)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7935).y > 0.5f)));
                    let _e7943 = global_5.member[_e7910];
                    let _e7947 = global_5.member[(_e7910 + 1i)];
                    let _e7951 = global_5.member[(_e7910 + 2i)];
                    let _e7954 = global_5.member[_e7931];
                    let _e7956 = unpack2x16float(_e7943.x);
                    let _e7958 = unpack2x16float(_e7943.y);
                    let _e7960 = unpack2x16float(_e7943.z);
                    let _e7962 = unpack2x16float(_e7943.w);
                    let _e7964 = unpack2x16float(_e7947.x);
                    let _e7966 = unpack2x16float(_e7947.y);
                    let _e7968 = unpack2x16float(_e7947.z);
                    let _e7970 = unpack2x16float(_e7947.w);
                    let _e7972 = unpack2x16float(_e7951.x);
                    let _e7974 = unpack2x16float(_e7951.y);
                    let _e7976 = unpack2x16float(_e7951.z);
                    let _e7978 = unpack2x16float(_e7951.w);
                    let _e7980 = unpack2x16float(_e7954.x);
                    let _e8036 = ((((((((((vec3<f32>(_e7956.x, _e7956.y, _e7958.x) * 0.282095f) + (vec3<f32>(_e7958.y, _e7960.x, _e7960.y) * _e7738)) + (vec3<f32>(_e7962.x, _e7962.y, _e7964.x) * _e7739)) + (vec3<f32>(_e7964.y, _e7966.x, _e7966.y) * _e7740)) + (vec3<f32>(_e7968.x, _e7968.y, _e7970.x) * _e7742)) + (vec3<f32>(_e7970.y, _e7972.x, _e7972.y) * _e7744)) + (vec3<f32>(_e7974.x, _e7974.y, _e7976.x) * _e7748)) + (vec3<f32>(_e7976.y, _e7978.x, _e7978.y) * _e7749)) + (vec3<f32>(_e7980.x, _e7980.y, unpack2x16float(_e7954.y).x) * _e7753)) * _e7940);
                    let _e8043 = min((_e7735 + vec3<i32>(0i, 1i, 0i)), _e7754);
                    let _e8052 = (_e7705 + ((_e8043.x + (_e7731.x * (_e8043.y + (_e7731.y * _e8043.z)))) * 4i));
                    let _e8059 = ((((((vec3<f32>(_e8043) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7694) * _e7668) * 2f) - _e7668) - _e7667);
                    let _e8065 = (dot((_e8059 * inverseSqrt(max(dot(_e8059, _e8059), 0.0000000001f))), _e7709) + 1f);
                    let _e8067 = (_e7767.x * _e7737.y);
                    let _e8073 = (_e8052 + 3i);
                    let _e8077 = global_5.member[_e8073][1u];
                    let _e8082 = (((_e8067 * _e7767.z) * ((0.25f * (_e8065 * _e8065)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8077).y > 0.5f)));
                    let _e8085 = global_5.member[_e8052];
                    let _e8089 = global_5.member[(_e8052 + 1i)];
                    let _e8093 = global_5.member[(_e8052 + 2i)];
                    let _e8096 = global_5.member[_e8073];
                    let _e8098 = unpack2x16float(_e8085.x);
                    let _e8100 = unpack2x16float(_e8085.y);
                    let _e8102 = unpack2x16float(_e8085.z);
                    let _e8104 = unpack2x16float(_e8085.w);
                    let _e8106 = unpack2x16float(_e8089.x);
                    let _e8108 = unpack2x16float(_e8089.y);
                    let _e8110 = unpack2x16float(_e8089.z);
                    let _e8112 = unpack2x16float(_e8089.w);
                    let _e8114 = unpack2x16float(_e8093.x);
                    let _e8116 = unpack2x16float(_e8093.y);
                    let _e8118 = unpack2x16float(_e8093.z);
                    let _e8120 = unpack2x16float(_e8093.w);
                    let _e8122 = unpack2x16float(_e8096.x);
                    let _e8178 = ((((((((((vec3<f32>(_e8098.x, _e8098.y, _e8100.x) * 0.282095f) + (vec3<f32>(_e8100.y, _e8102.x, _e8102.y) * _e7738)) + (vec3<f32>(_e8104.x, _e8104.y, _e8106.x) * _e7739)) + (vec3<f32>(_e8106.y, _e8108.x, _e8108.y) * _e7740)) + (vec3<f32>(_e8110.x, _e8110.y, _e8112.x) * _e7742)) + (vec3<f32>(_e8112.y, _e8114.x, _e8114.y) * _e7744)) + (vec3<f32>(_e8116.x, _e8116.y, _e8118.x) * _e7748)) + (vec3<f32>(_e8118.y, _e8120.x, _e8120.y) * _e7749)) + (vec3<f32>(_e8122.x, _e8122.y, unpack2x16float(_e8096.y).x) * _e7753)) * _e8082);
                    let _e8185 = min((_e7735 + vec3<i32>(1i, 1i, 0i)), _e7754);
                    let _e8194 = (_e7705 + ((_e8185.x + (_e7731.x * (_e8185.y + (_e7731.y * _e8185.z)))) * 4i));
                    let _e8201 = ((((((vec3<f32>(_e8185) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7694) * _e7668) * 2f) - _e7668) - _e7667);
                    let _e8207 = (dot((_e8201 * inverseSqrt(max(dot(_e8201, _e8201), 0.0000000001f))), _e7709) + 1f);
                    let _e8208 = (_e7737.x * _e7737.y);
                    let _e8214 = (_e8194 + 3i);
                    let _e8218 = global_5.member[_e8214][1u];
                    let _e8223 = (((_e8208 * _e7767.z) * ((0.25f * (_e8207 * _e8207)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8218).y > 0.5f)));
                    let _e8226 = global_5.member[_e8194];
                    let _e8230 = global_5.member[(_e8194 + 1i)];
                    let _e8234 = global_5.member[(_e8194 + 2i)];
                    let _e8237 = global_5.member[_e8214];
                    let _e8239 = unpack2x16float(_e8226.x);
                    let _e8241 = unpack2x16float(_e8226.y);
                    let _e8243 = unpack2x16float(_e8226.z);
                    let _e8245 = unpack2x16float(_e8226.w);
                    let _e8247 = unpack2x16float(_e8230.x);
                    let _e8249 = unpack2x16float(_e8230.y);
                    let _e8251 = unpack2x16float(_e8230.z);
                    let _e8253 = unpack2x16float(_e8230.w);
                    let _e8255 = unpack2x16float(_e8234.x);
                    let _e8257 = unpack2x16float(_e8234.y);
                    let _e8259 = unpack2x16float(_e8234.z);
                    let _e8261 = unpack2x16float(_e8234.w);
                    let _e8263 = unpack2x16float(_e8237.x);
                    let _e8319 = ((((((((((vec3<f32>(_e8239.x, _e8239.y, _e8241.x) * 0.282095f) + (vec3<f32>(_e8241.y, _e8243.x, _e8243.y) * _e7738)) + (vec3<f32>(_e8245.x, _e8245.y, _e8247.x) * _e7739)) + (vec3<f32>(_e8247.y, _e8249.x, _e8249.y) * _e7740)) + (vec3<f32>(_e8251.x, _e8251.y, _e8253.x) * _e7742)) + (vec3<f32>(_e8253.y, _e8255.x, _e8255.y) * _e7744)) + (vec3<f32>(_e8257.x, _e8257.y, _e8259.x) * _e7748)) + (vec3<f32>(_e8259.y, _e8261.x, _e8261.y) * _e7749)) + (vec3<f32>(_e8263.x, _e8263.y, unpack2x16float(_e8237.y).x) * _e7753)) * _e8223);
                    let _e8326 = min((_e7735 + vec3<i32>(0i, 0i, 1i)), _e7754);
                    let _e8335 = (_e7705 + ((_e8326.x + (_e7731.x * (_e8326.y + (_e7731.y * _e8326.z)))) * 4i));
                    let _e8342 = ((((((vec3<f32>(_e8326) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7694) * _e7668) * 2f) - _e7668) - _e7667);
                    let _e8348 = (dot((_e8342 * inverseSqrt(max(dot(_e8342, _e8342), 0.0000000001f))), _e7709) + 1f);
                    let _e8355 = (_e8335 + 3i);
                    let _e8359 = global_5.member[_e8355][1u];
                    let _e8364 = (((_e7783 * _e7737.z) * ((0.25f * (_e8348 * _e8348)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8359).y > 0.5f)));
                    let _e8367 = global_5.member[_e8335];
                    let _e8371 = global_5.member[(_e8335 + 1i)];
                    let _e8375 = global_5.member[(_e8335 + 2i)];
                    let _e8378 = global_5.member[_e8355];
                    let _e8380 = unpack2x16float(_e8367.x);
                    let _e8382 = unpack2x16float(_e8367.y);
                    let _e8384 = unpack2x16float(_e8367.z);
                    let _e8386 = unpack2x16float(_e8367.w);
                    let _e8388 = unpack2x16float(_e8371.x);
                    let _e8390 = unpack2x16float(_e8371.y);
                    let _e8392 = unpack2x16float(_e8371.z);
                    let _e8394 = unpack2x16float(_e8371.w);
                    let _e8396 = unpack2x16float(_e8375.x);
                    let _e8398 = unpack2x16float(_e8375.y);
                    let _e8400 = unpack2x16float(_e8375.z);
                    let _e8402 = unpack2x16float(_e8375.w);
                    let _e8404 = unpack2x16float(_e8378.x);
                    let _e8460 = ((((((((((vec3<f32>(_e8380.x, _e8380.y, _e8382.x) * 0.282095f) + (vec3<f32>(_e8382.y, _e8384.x, _e8384.y) * _e7738)) + (vec3<f32>(_e8386.x, _e8386.y, _e8388.x) * _e7739)) + (vec3<f32>(_e8388.y, _e8390.x, _e8390.y) * _e7740)) + (vec3<f32>(_e8392.x, _e8392.y, _e8394.x) * _e7742)) + (vec3<f32>(_e8394.y, _e8396.x, _e8396.y) * _e7744)) + (vec3<f32>(_e8398.x, _e8398.y, _e8400.x) * _e7748)) + (vec3<f32>(_e8400.y, _e8402.x, _e8402.y) * _e7749)) + (vec3<f32>(_e8404.x, _e8404.y, unpack2x16float(_e8378.y).x) * _e7753)) * _e8364);
                    let _e8467 = min((_e7735 + vec3<i32>(1i, 0i, 1i)), _e7754);
                    let _e8476 = (_e7705 + ((_e8467.x + (_e7731.x * (_e8467.y + (_e7731.y * _e8467.z)))) * 4i));
                    let _e8483 = ((((((vec3<f32>(_e8467) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7694) * _e7668) * 2f) - _e7668) - _e7667);
                    let _e8489 = (dot((_e8483 * inverseSqrt(max(dot(_e8483, _e8483), 0.0000000001f))), _e7709) + 1f);
                    let _e8495 = (_e8476 + 3i);
                    let _e8499 = global_5.member[_e8495][1u];
                    let _e8504 = (((_e7925 * _e7737.z) * ((0.25f * (_e8489 * _e8489)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8499).y > 0.5f)));
                    let _e8507 = global_5.member[_e8476];
                    let _e8511 = global_5.member[(_e8476 + 1i)];
                    let _e8515 = global_5.member[(_e8476 + 2i)];
                    let _e8518 = global_5.member[_e8495];
                    let _e8520 = unpack2x16float(_e8507.x);
                    let _e8522 = unpack2x16float(_e8507.y);
                    let _e8524 = unpack2x16float(_e8507.z);
                    let _e8526 = unpack2x16float(_e8507.w);
                    let _e8528 = unpack2x16float(_e8511.x);
                    let _e8530 = unpack2x16float(_e8511.y);
                    let _e8532 = unpack2x16float(_e8511.z);
                    let _e8534 = unpack2x16float(_e8511.w);
                    let _e8536 = unpack2x16float(_e8515.x);
                    let _e8538 = unpack2x16float(_e8515.y);
                    let _e8540 = unpack2x16float(_e8515.z);
                    let _e8542 = unpack2x16float(_e8515.w);
                    let _e8544 = unpack2x16float(_e8518.x);
                    let _e8600 = ((((((((((vec3<f32>(_e8520.x, _e8520.y, _e8522.x) * 0.282095f) + (vec3<f32>(_e8522.y, _e8524.x, _e8524.y) * _e7738)) + (vec3<f32>(_e8526.x, _e8526.y, _e8528.x) * _e7739)) + (vec3<f32>(_e8528.y, _e8530.x, _e8530.y) * _e7740)) + (vec3<f32>(_e8532.x, _e8532.y, _e8534.x) * _e7742)) + (vec3<f32>(_e8534.y, _e8536.x, _e8536.y) * _e7744)) + (vec3<f32>(_e8538.x, _e8538.y, _e8540.x) * _e7748)) + (vec3<f32>(_e8540.y, _e8542.x, _e8542.y) * _e7749)) + (vec3<f32>(_e8544.x, _e8544.y, unpack2x16float(_e8518.y).x) * _e7753)) * _e8504);
                    let _e8607 = min((_e7735 + vec3<i32>(0i, 1i, 1i)), _e7754);
                    let _e8616 = (_e7705 + ((_e8607.x + (_e7731.x * (_e8607.y + (_e7731.y * _e8607.z)))) * 4i));
                    let _e8623 = ((((((vec3<f32>(_e8607) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7694) * _e7668) * 2f) - _e7668) - _e7667);
                    let _e8629 = (dot((_e8623 * inverseSqrt(max(dot(_e8623, _e8623), 0.0000000001f))), _e7709) + 1f);
                    let _e8635 = (_e8616 + 3i);
                    let _e8639 = global_5.member[_e8635][1u];
                    let _e8644 = (((_e8067 * _e7737.z) * ((0.25f * (_e8629 * _e8629)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8639).y > 0.5f)));
                    let _e8647 = global_5.member[_e8616];
                    let _e8651 = global_5.member[(_e8616 + 1i)];
                    let _e8655 = global_5.member[(_e8616 + 2i)];
                    let _e8658 = global_5.member[_e8635];
                    let _e8660 = unpack2x16float(_e8647.x);
                    let _e8662 = unpack2x16float(_e8647.y);
                    let _e8664 = unpack2x16float(_e8647.z);
                    let _e8666 = unpack2x16float(_e8647.w);
                    let _e8668 = unpack2x16float(_e8651.x);
                    let _e8670 = unpack2x16float(_e8651.y);
                    let _e8672 = unpack2x16float(_e8651.z);
                    let _e8674 = unpack2x16float(_e8651.w);
                    let _e8676 = unpack2x16float(_e8655.x);
                    let _e8678 = unpack2x16float(_e8655.y);
                    let _e8680 = unpack2x16float(_e8655.z);
                    let _e8682 = unpack2x16float(_e8655.w);
                    let _e8684 = unpack2x16float(_e8658.x);
                    let _e8740 = ((((((((((vec3<f32>(_e8660.x, _e8660.y, _e8662.x) * 0.282095f) + (vec3<f32>(_e8662.y, _e8664.x, _e8664.y) * _e7738)) + (vec3<f32>(_e8666.x, _e8666.y, _e8668.x) * _e7739)) + (vec3<f32>(_e8668.y, _e8670.x, _e8670.y) * _e7740)) + (vec3<f32>(_e8672.x, _e8672.y, _e8674.x) * _e7742)) + (vec3<f32>(_e8674.y, _e8676.x, _e8676.y) * _e7744)) + (vec3<f32>(_e8678.x, _e8678.y, _e8680.x) * _e7748)) + (vec3<f32>(_e8680.y, _e8682.x, _e8682.y) * _e7749)) + (vec3<f32>(_e8684.x, _e8684.y, unpack2x16float(_e8658.y).x) * _e7753)) * _e8644);
                    let _e8747 = min((_e7735 + vec3<i32>(1i, 1i, 1i)), _e7754);
                    let _e8756 = (_e7705 + ((_e8747.x + (_e7731.x * (_e8747.y + (_e7731.y * _e8747.z)))) * 4i));
                    let _e8763 = ((((((vec3<f32>(_e8747) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7694) * _e7668) * 2f) - _e7668) - _e7667);
                    let _e8769 = (dot((_e8763 * inverseSqrt(max(dot(_e8763, _e8763), 0.0000000001f))), _e7709) + 1f);
                    let _e8775 = (_e8756 + 3i);
                    let _e8779 = global_5.member[_e8775][1u];
                    let _e8784 = (((_e8208 * _e7737.z) * ((0.25f * (_e8769 * _e8769)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8779).y > 0.5f)));
                    let _e8787 = global_5.member[_e8756];
                    let _e8791 = global_5.member[(_e8756 + 1i)];
                    let _e8795 = global_5.member[(_e8756 + 2i)];
                    let _e8798 = global_5.member[_e8775];
                    let _e8800 = unpack2x16float(_e8787.x);
                    let _e8802 = unpack2x16float(_e8787.y);
                    let _e8804 = unpack2x16float(_e8787.z);
                    let _e8806 = unpack2x16float(_e8787.w);
                    let _e8808 = unpack2x16float(_e8791.x);
                    let _e8810 = unpack2x16float(_e8791.y);
                    let _e8812 = unpack2x16float(_e8791.z);
                    let _e8814 = unpack2x16float(_e8791.w);
                    let _e8816 = unpack2x16float(_e8795.x);
                    let _e8818 = unpack2x16float(_e8795.y);
                    let _e8820 = unpack2x16float(_e8795.z);
                    let _e8822 = unpack2x16float(_e8795.w);
                    let _e8824 = unpack2x16float(_e8798.x);
                    let _e8880 = ((((((((((vec3<f32>(_e8800.x, _e8800.y, _e8802.x) * 0.282095f) + (vec3<f32>(_e8802.y, _e8804.x, _e8804.y) * _e7738)) + (vec3<f32>(_e8806.x, _e8806.y, _e8808.x) * _e7739)) + (vec3<f32>(_e8808.y, _e8810.x, _e8810.y) * _e7740)) + (vec3<f32>(_e8812.x, _e8812.y, _e8814.x) * _e7742)) + (vec3<f32>(_e8814.y, _e8816.x, _e8816.y) * _e7744)) + (vec3<f32>(_e8818.x, _e8818.y, _e8820.x) * _e7748)) + (vec3<f32>(_e8820.y, _e8822.x, _e8822.y) * _e7749)) + (vec3<f32>(_e8824.x, _e8824.y, unpack2x16float(_e8798.y).x) * _e7753)) * _e8784);
                    let _e8885 = (((((((vec4<f32>(_e7895.x, _e7895.y, _e7895.z, _e7799) + vec4<f32>(_e8036.x, _e8036.y, _e8036.z, _e7940)) + vec4<f32>(_e8178.x, _e8178.y, _e8178.z, _e8082)) + vec4<f32>(_e8319.x, _e8319.y, _e8319.z, _e8223)) + vec4<f32>(_e8460.x, _e8460.y, _e8460.z, _e8364)) + vec4<f32>(_e8600.x, _e8600.y, _e8600.z, _e8504)) + vec4<f32>(_e8740.x, _e8740.y, _e8740.z, _e8644)) + vec4<f32>(_e8880.x, _e8880.y, _e8880.z, _e8784));
                    phi_26722_ = _e7630;
                    if (_e8885.w > 0.00001f) {
                        phi_26722_ = mix(_e7630, ((max(_e8885.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8885.w)) * _e7699.z), vec3(_e7687));
                    }
                    let _e8897 = phi_26722_;
                    phi_26721_ = _e8897;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8899 = phi_26721_;
                    phi_26308_ = _e8899;
                    phi_26307_ = (_e7632 + 1i);
                }
            }
            let _e9278 = local_90;
            phi_26309_ = _e9278;
        }
        let _e8902 = phi_26309_;
        phi_26344_ = (_e8902 * _e2145);
    }
    let _e8905 = phi_26344_;
    let _e8908 = global.member_33[3u];
    phi_26345_ = _e8905;
    if (_e8908 > 0.5f) {
        phi_26345_ = (_e8905 / (vec3<f32>(1f, 1f, 1f) + _e8905));
    }
    let _e8913 = phi_26345_;
    global_32 = vec4<f32>(_e8913.x, _e8913.y, _e8913.z, _e485);
    let _e8918 = global_34;
    let _e8919 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8919.w <= 0f) {
                phi_26516_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_26516_ = (((_e8919.xy / vec2(_e8919.w)) - (_e8918.xy / vec2(_e8918.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8933 = phi_26516_;
    global_33 = _e8933;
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

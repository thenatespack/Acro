// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 7262456f9c9e1a7c
// glsl-fnv1a64: 5f2e617ff78cfba5

diagnostic(off, derivative_uniformity);

struct type_21 {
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

struct type_38 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_45 {
    member: array<vec4<f32>, 1024>,
}

struct type_49 {
    member: array<vec4<u32>, 1024>,
}

struct type_52 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_21;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
@group(2) @binding(14) 
var global_3: texture_2d<f32>;
@group(2) @binding(17) 
var global_4: sampler;
@group(2) @binding(15) 
var global_5: texture_2d<f32>;
@group(2) @binding(23) 
var global_6: sampler;
@group(2) @binding(2) 
var<uniform> global_7: type_38;
var<private> global_8: vec3<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: vec3<f32>;
var<private> global_11: vec3<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
@group(2) @binding(11) 
var global_14: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_15: type_45;
var<private> global_16: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_17: type_45;
@group(2) @binding(5) 
var<uniform> global_18: type_45;
var<private> global_19: vec4<f32>;
@group(2) @binding(6) 
var<uniform> global_20: type_49;
@group(2) @binding(7) 
var<uniform> global_21: type_49;
@group(3) @binding(0) 
var<uniform> global_22: type_52;
var<private> global_23: bool;
var<private> global_24: vec2<f32>;
@group(2) @binding(9) 
var global_25: texture_2d<f32>;
var<private> global_26: vec4<f32>;
var<private> global_27: vec4<f32>;
@group(2) @binding(12) 
var global_28: texture_2d<f32>;
@group(2) @binding(10) 
var global_29: texture_2d<f32>;
@group(2) @binding(13) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
var<private> global_32: vec2<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec4<f32>;

fn function_() {
    var local: array<vec3<f32>, 2>;
    var local_1: array<vec3<f32>, 2>;
    var local_2: array<vec3<f32>, 2>;
    var local_3: array<vec3<f32>, 2>;
    var local_4: array<vec4<i32>, 6>;
    var local_5: array<vec4<i32>, 6>;
    var local_6: array<f32, 9>;
    var local_7: array<vec2<f32>, 3>;
    var local_8: array<vec2<f32>, 3>;
    var local_9: array<vec2<f32>, 3>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec3<f32>, 6>;
    var local_12: array<vec3<f32>, 6>;
    var local_13: array<vec2<f32>, 3>;
    var local_14: array<vec2<f32>, 3>;
    var local_15: array<vec2<f32>, 3>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec3<f32>, 6>;
    var local_18: array<vec3<f32>, 6>;
    var local_19: array<f32, 4>;
    var local_20: array<f32, 4>;
    var local_21: array<vec2<f32>, 3>;
    var local_22: array<vec2<f32>, 3>;
    var local_23: array<vec2<f32>, 3>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec3<f32>, 6>;
    var local_26: array<vec3<f32>, 6>;
    var local_27: array<vec2<f32>, 3>;
    var local_28: array<vec2<f32>, 3>;
    var local_29: array<vec2<f32>, 3>;
    var local_30: array<vec2<f32>, 3>;
    var local_31: array<f32, 4>;
    var local_32: array<f32, 4>;
    var local_33: array<f32, 9>;
    var local_34: array<vec2<f32>, 3>;
    var local_35: array<vec2<f32>, 3>;
    var local_36: array<vec2<f32>, 3>;
    var local_37: array<vec2<f32>, 3>;
    var local_38: array<vec3<f32>, 6>;
    var local_39: array<vec3<f32>, 6>;
    var local_40: array<f32, 9>;
    var local_41: array<vec2<f32>, 3>;
    var local_42: array<vec2<f32>, 3>;
    var local_43: array<vec2<f32>, 3>;
    var local_44: array<vec2<f32>, 3>;
    var local_45: array<vec3<f32>, 4>;
    var local_46: array<vec3<f32>, 4>;
    var phi_20188_: vec2<f32>;
    var phi_20189_: vec2<f32>;
    var phi_20190_: vec2<f32>;
    var phi_20191_: vec2<f32>;
    var phi_20192_: vec2<f32>;
    var phi_20193_: vec2<f32>;
    var phi_20194_: vec2<f32>;
    var phi_20195_: vec2<f32>;
    var phi_20196_: vec2<f32>;
    var phi_20197_: vec4<f32>;
    var phi_20198_: vec4<f32>;
    var phi_20199_: vec4<f32>;
    var phi_20345_: vec4<f32>;
    var phi_20326_: vec2<f32>;
    var phi_20302_: vec4<f32>;
    var phi_20285_: vec2<f32>;
    var phi_20263_: vec4<f32>;
    var phi_20247_: vec2<f32>;
    var phi_20231_: vec3<f32>;
    var phi_20214_: vec3<f32>;
    var phi_20200_: vec4<f32>;
    var phi_20203_: vec3<f32>;
    var phi_20201_: f32;
    var local_47: vec3<f32>;
    var phi_20867_: vec2<f32>;
    var phi_20816_: f32;
    var phi_20457_: vec3<f32>;
    var phi_20273_: vec2<f32>;
    var phi_20274_: vec3<f32>;
    var phi_20318_: vec3<f32>;
    var phi_20311_: vec2<f32>;
    var phi_20312_: vec3<f32>;
    var phi_20361_: vec3<f32>;
    var phi_20354_: vec2<f32>;
    var phi_20355_: vec3<f32>;
    var phi_20362_: vec3<f32>;
    var phi_20206_: vec2<f32>;
    var phi_20207_: vec3<f32>;
    var phi_20368_: vec3<f32>;
    var phi_20367_: vec3<f32>;
    var phi_20366_: vec3<f32>;
    var phi_20363_: f32;
    var phi_5140_: bool;
    var phi_20924_: vec3<f32>;
    var phi_20369_: i32;
    var phi_7330_: bool;
    var local_48: i32;
    var local_49: i32;
    var local_50: i32;
    var phi_7443_: bool;
    var phi_7450_: bool;
    var phi_7457_: bool;
    var local_51: i32;
    var local_52: i32;
    var local_53: i32;
    var phi_20374_: f32;
    var phi_20371_: i32;
    var phi_20380_: f32;
    var phi_20377_: i32;
    var local_54: f32;
    var phi_20381_: f32;
    var phi_20382_: f32;
    var local_55: i32;
    var local_56: i32;
    var local_57: i32;
    var phi_7730_: bool;
    var phi_7737_: bool;
    var phi_7744_: bool;
    var phi_20394_: f32;
    var phi_20391_: i32;
    var phi_20400_: f32;
    var phi_20397_: i32;
    var local_58: f32;
    var phi_20401_: f32;
    var phi_20402_: f32;
    var phi_20423_: f32;
    var phi_20420_: vec3<f32>;
    var phi_20422_: f32;
    var phi_20419_: vec3<f32>;
    var phi_20425_: vec3<f32>;
    var phi_20424_: f32;
    var phi_20958_: f32;
    var phi_20911_: vec3<f32>;
    var phi_20678_: vec4<f32>;
    var phi_20752_: vec4<f32>;
    var phi_20753_: vec4<f32>;
    var phi_20754_: vec4<f32>;
    var phi_20755_: f32;
    var phi_20968_: f32;
    var phi_21559_: vec3<f32>;
    var phi_21558_: i32;
    var local_59: vec3<f32>;
    var phi_21560_: vec3<f32>;
    var phi_21570_: vec3<f32>;
    var phi_21567_: u32;
    var phi_8446_: bool;
    var phi_8453_: bool;
    var phi_8460_: bool;
    var phi_8467_: bool;
    var phi_21929_: f32;
    var phi_21926_: i32;
    var phi_21935_: f32;
    var phi_21932_: i32;
    var local_60: f32;
    var phi_21936_: f32;
    var phi_8537_: bool;
    var phi_21914_: i32;
    var phi_21913_: i32;
    var phi_21911_: f32;
    var phi_21918_: f32;
    var phi_21915_: i32;
    var phi_21924_: f32;
    var phi_21921_: i32;
    var local_61: f32;
    var phi_21925_: f32;
    var phi_21937_: f32;
    var phi_21991_: vec3<f32>;
    var phi_21569_: vec3<f32>;
    var phi_20785_: vec4<f32>;
    var phi_20799_: vec4<f32>;
    var phi_20800_: vec4<f32>;
    var phi_20801_: vec4<f32>;
    var phi_20970_: f32;
    var phi_20969_: f32;
    var phi_21460_: vec2<f32>;
    var phi_21461_: vec3<f32>;
    var phi_21462_: vec3<f32>;
    var phi_21463_: vec3<f32>;
    var phi_21467_: vec3<f32>;
    var phi_21466_: vec3<f32>;
    var phi_21465_: vec3<f32>;
    var local_62: vec3<f32>;
    var phi_9347_: bool;
    var local_63: vec3<f32>;
    var local_64: vec3<f32>;
    var local_65: vec3<f32>;
    var phi_21471_: vec2<f32>;
    var phi_21478_: f32;
    var phi_21476_: f32;
    var phi_21472_: vec3<f32>;
    var phi_21481_: vec3<f32>;
    var phi_21480_: i32;
    var local_66: vec3<f32>;
    var phi_21482_: i32;
    var phi_21483_: i32;
    var phi_21489_: i32;
    var phi_21490_: i32;
    var phi_21503_: vec3<f32>;
    var phi_21496_: vec3<f32>;
    var phi_21530_: vec3<f32>;
    var phi_21516_: vec3<f32>;
    var phi_21512_: u32;
    var phi_21529_: vec3<f32>;
    var phi_21515_: vec3<f32>;
    var phi_21513_: vec2<f32>;
    var phi_20971_: vec3<f32>;
    var phi_13232_: bool;
    var phi_20972_: f32;
    var phi_20973_: f32;
    var phi_20974_: i32;
    var phi_20980_: vec3<f32>;
    var phi_20982_: vec3<f32>;
    var phi_20984_: vec3<f32>;
    var phi_20986_: vec3<f32>;
    var phi_20985_: i32;
    var local_67: vec3<f32>;
    var phi_20987_: vec3<f32>;
    var phi_20993_: f32;
    var phi_20994_: vec3<f32>;
    var phi_13361_: bool;
    var phi_13367_: bool;
    var phi_20999_: i32;
    var phi_15054_: bool;
    var local_68: i32;
    var local_69: i32;
    var local_70: i32;
    var phi_15241_: bool;
    var phi_15248_: bool;
    var phi_15255_: bool;
    var local_71: i32;
    var local_72: i32;
    var local_73: i32;
    var phi_21004_: f32;
    var phi_21001_: i32;
    var phi_21010_: f32;
    var phi_21007_: i32;
    var local_74: f32;
    var phi_21011_: f32;
    var phi_21012_: f32;
    var phi_21015_: vec3<f32>;
    var phi_21014_: vec3<f32>;
    var phi_21013_: i32;
    var local_75: mat4x4<f32>;
    var phi_15573_: bool;
    var phi_15580_: bool;
    var phi_15587_: bool;
    var local_76: i32;
    var local_77: i32;
    var local_78: i32;
    var phi_21028_: f32;
    var phi_21025_: i32;
    var phi_21034_: f32;
    var phi_21031_: i32;
    var local_79: f32;
    var phi_21035_: f32;
    var phi_21036_: f32;
    var phi_21053_: vec3<f32>;
    var phi_21054_: vec3<f32>;
    var phi_21144_: vec3<f32>;
    var phi_21180_: vec3<f32>;
    var phi_21145_: vec3<f32>;
    var phi_21080_: u32;
    var phi_16127_: bool;
    var phi_16134_: bool;
    var phi_16141_: bool;
    var phi_16148_: bool;
    var phi_21199_: f32;
    var phi_21196_: i32;
    var phi_21205_: f32;
    var phi_21202_: i32;
    var local_80: f32;
    var phi_21206_: f32;
    var phi_16218_: bool;
    var phi_21184_: i32;
    var phi_21183_: i32;
    var phi_21181_: f32;
    var phi_21188_: f32;
    var phi_21185_: i32;
    var phi_21194_: f32;
    var phi_21191_: i32;
    var local_81: f32;
    var phi_21195_: f32;
    var phi_21207_: f32;
    var phi_21208_: f32;
    var phi_21210_: vec3<f32>;
    var phi_21209_: i32;
    var local_82: vec3<f32>;
    var phi_21211_: vec3<f32>;
    var phi_21250_: f32;
    var phi_21251_: vec3<f32>;
    var phi_13480_: bool;
    var phi_17288_: bool;
    var phi_17295_: bool;
    var phi_17302_: bool;
    var phi_17309_: bool;
    var phi_21291_: f32;
    var phi_21288_: i32;
    var phi_21297_: f32;
    var phi_21294_: i32;
    var local_83: f32;
    var phi_21298_: f32;
    var phi_17379_: bool;
    var phi_21276_: i32;
    var phi_21275_: i32;
    var phi_21273_: f32;
    var phi_21280_: f32;
    var phi_21277_: i32;
    var phi_21286_: f32;
    var phi_21283_: i32;
    var local_84: f32;
    var phi_21287_: f32;
    var phi_21299_: f32;
    var phi_21302_: vec3<f32>;
    var phi_21301_: vec3<f32>;
    var phi_21300_: i32;
    var local_85: bool;
    var phi_18045_: bool;
    var phi_18052_: bool;
    var phi_18059_: bool;
    var phi_18066_: bool;
    var phi_21321_: f32;
    var phi_21318_: i32;
    var phi_21327_: f32;
    var phi_21324_: i32;
    var local_86: f32;
    var phi_21328_: f32;
    var local_87: u32;
    var phi_18136_: bool;
    var phi_21306_: i32;
    var phi_21305_: i32;
    var phi_21303_: f32;
    var phi_21310_: f32;
    var phi_21307_: i32;
    var phi_21316_: f32;
    var phi_21313_: i32;
    var local_88: f32;
    var phi_21317_: f32;
    var phi_21329_: f32;
    var phi_21362_: vec3<f32>;
    var phi_21363_: vec3<f32>;
    var phi_22077_: vec3<f32>;
    var phi_21155_: vec3<f32>;
    var phi_21143_: vec3<f32>;
    var phi_21110_: vec3<f32>;
    var phi_21109_: i32;
    var local_89: vec3<f32>;
    var phi_21111_: i32;
    var phi_21112_: i32;
    var phi_21118_: i32;
    var phi_21119_: i32;
    var phi_21132_: vec3<f32>;
    var phi_21125_: vec3<f32>;
    var phi_21133_: vec2<f32>;
    var phi_21713_: vec3<f32>;
    var phi_21571_: vec3<f32>;
    var phi_21708_: vec3<f32>;
    var phi_21568_: vec3<f32>;
    var phi_21701_: f32;
    var phi_21704_: f32;
    var phi_21719_: vec3<f32>;
    var phi_5599_: bool;
    var phi_21720_: f32;
    var phi_21910_: vec2<f32>;
    var local_90: vec2<f32>;
    var local_91: f32;
    var local_92: f32;
    var local_93: vec3<f32>;
    var local_94: f32;
    var local_95: f32;
    var local_96: vec3<f32>;
    var local_97: vec3<f32>;
    var local_98: vec3<f32>;
    var local_99: f32;
    var local_100: vec3<f32>;
    var local_101: vec3<f32>;
    var local_102: f32;
    var local_103: vec3<f32>;
    var local_104: vec3<f32>;
    var local_105: vec3<f32>;
    var local_106: f32;
    var local_107: f32;
    var local_108: f32;
    var local_109: f32;
    var local_110: vec3<f32>;
    var local_111: vec3<f32>;
    var local_112: f32;
    var local_113: f32;
    var local_114: vec3<f32>;
    var local_115: vec3<f32>;
    var local_116: vec3<f32>;

    let _e385 = global_7.member_2;
    let _e387 = global_24;
    let _e391 = global_7.member_2[2u];
    let _e394 = global_7.member_3;
    let _e399 = global_7.member_3[2u];
    let _e401 = vec2<f32>((dot(_e385.xy, _e387) + _e391), (dot(_e394.xy, _e387) + _e399));
    let _e404 = global_7.member_7[0u];
    let _e405 = (_e404 > 0f);
    if _e405 {
        let _e408 = global_7.member_7[1u];
        let _e409 = global_11;
        let _e410 = global_12;
        let _e411 = global_13;
        let _e414 = global_8;
        let _e417 = normalize((transpose(mat3x3<f32>(_e409, _e410, _e411)) * normalize(_e414)));
        let _e420 = max((abs(_e417) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e421 = (_e420 * _e420);
        let _e429 = (_e421 / vec3(max(((_e421.x + _e421.y) + _e421.z), 0.00000001f)));
        let _e430 = global_10;
        let _e431 = (_e430 * _e404);
        let _e432 = dpdx(_e430);
        let _e433 = (_e432 * _e404);
        let _e434 = dpdy(_e430);
        let _e435 = (_e434 * _e404);
        let _e437 = global_7.member_7;
        let _e438 = _e437.zw;
        let _e441 = ((_e408 > 0.5f) && (_e408 < 1.5f));
        if _e441 {
            phi_20188_ = _e431.yz;
        } else {
            phi_20188_ = vec2<f32>(_e431.z, -(_e431.y));
        }
        let _e448 = phi_20188_;
        let _e449 = (_e448 + _e438);
        let _e450 = (_e408 > 1.5f);
        if _e450 {
            phi_20189_ = _e431.zx;
        } else {
            phi_20189_ = _e431.xz;
        }
        let _e454 = phi_20189_;
        let _e455 = (_e454 + _e438);
        if _e441 {
            phi_20190_ = _e431.yx;
        } else {
            phi_20190_ = vec2<f32>(_e431.x, -(_e431.y));
        }
        let _e462 = phi_20190_;
        let _e463 = (_e462 + _e438);
        if _e441 {
            phi_20191_ = _e433.yz;
        } else {
            phi_20191_ = vec2<f32>(_e433.z, -(_e433.y));
        }
        let _e470 = phi_20191_;
        if _e441 {
            phi_20192_ = _e435.yz;
        } else {
            phi_20192_ = vec2<f32>(_e435.z, -(_e435.y));
        }
        let _e477 = phi_20192_;
        let _e482 = vec4<f32>(_e470.x, _e470.y, _e477.x, _e477.y);
        if _e450 {
            phi_20193_ = _e433.zx;
        } else {
            phi_20193_ = _e433.xz;
        }
        let _e486 = phi_20193_;
        if _e450 {
            phi_20194_ = _e435.zx;
        } else {
            phi_20194_ = _e435.xz;
        }
        let _e490 = phi_20194_;
        let _e495 = vec4<f32>(_e486.x, _e486.y, _e490.x, _e490.y);
        if _e441 {
            phi_20195_ = _e433.yx;
        } else {
            phi_20195_ = vec2<f32>(_e433.x, -(_e433.y));
        }
        let _e502 = phi_20195_;
        if _e441 {
            phi_20196_ = _e435.yx;
        } else {
            phi_20196_ = vec2<f32>(_e435.x, -(_e435.y));
        }
        let _e509 = phi_20196_;
        let _e514 = vec4<f32>(_e502.x, _e502.y, _e509.x, _e509.y);
        phi_20197_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e429.x > 0f) {
            let _e519 = textureSampleGrad(global_25, global_4, _e449, _e482.xy, _e482.zw);
            phi_20197_ = (_e519 * _e429.x);
        }
        let _e522 = phi_20197_;
        phi_20198_ = _e522;
        if (_e429.y > 0f) {
            let _e527 = textureSampleGrad(global_25, global_4, _e455, _e495.xy, _e495.zw);
            phi_20198_ = (_e522 + (_e527 * _e429.y));
        }
        let _e531 = phi_20198_;
        phi_20199_ = _e531;
        if (_e429.z > 0f) {
            let _e536 = textureSampleGrad(global_25, global_4, _e463, _e514.xy, _e514.zw);
            phi_20199_ = (_e531 + (_e536 * _e429.z));
        }
        let _e540 = phi_20199_;
        phi_20345_ = _e514;
        phi_20326_ = _e463;
        phi_20302_ = _e495;
        phi_20285_ = _e455;
        phi_20263_ = _e482;
        phi_20247_ = _e449;
        phi_20231_ = _e429;
        phi_20214_ = _e417;
        phi_20200_ = _e540;
    } else {
        let _e541 = textureSample(global_25, global_4, _e401);
        phi_20345_ = vec4<f32>();
        phi_20326_ = vec2<f32>();
        phi_20302_ = vec4<f32>();
        phi_20285_ = vec2<f32>();
        phi_20263_ = vec4<f32>();
        phi_20247_ = vec2<f32>();
        phi_20231_ = vec3<f32>();
        phi_20214_ = vec3<f32>();
        phi_20200_ = _e541;
    }
    let _e543 = phi_20345_;
    let _e545 = phi_20326_;
    let _e547 = phi_20302_;
    let _e549 = phi_20285_;
    let _e551 = phi_20263_;
    let _e553 = phi_20247_;
    let _e555 = phi_20231_;
    let _e557 = phi_20214_;
    let _e559 = phi_20200_;
    let _e560 = global_26;
    let _e561 = _e560.xyz;
    let _e563 = global_7.member;
    let _e566 = _e559.xyz;
    let _e567 = ((_e561 * _e563.xyz) * _e566);
    let _e569 = global_26[3u];
    let _e572 = global_7.member[3u];
    let _e578 = global_7.member_1[0u];
    phi_20203_ = _e567;
    if (_e578 > 0.5f) {
        let _e580 = global_16;
        let _e583 = floor((_e580.xz * vec2<f32>(0.5f, 0.5f)));
        let _e587 = abs((_e583.x + _e583.y));
        phi_20203_ = (_e567 * select(0.75f, 1f, ((_e587 - (floor((_e587 / 2f)) * 2f)) < 0.5f)));
    }
    let _e596 = phi_20203_;
    let _e599 = global_7.member_3[3u];
    phi_20867_ = vec2<f32>(0f, 0f);
    phi_20816_ = 0f;
    phi_20457_ = _e596;
    if (_e599 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e604 = global_7.member_2[3u];
                let _e606 = vec4<f32>(_e604, _e599, 0f, 0f).xyy;
                let _e608 = floor((_e606 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e610 = (_e606 - (_e608 * 65536f));
                let _e612 = floor((_e610 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e614 = (_e610 - (_e612 * 256f));
                let _e626 = (_e608.y - 128f);
                let _e633 = (floor((_e626 * 0.03125f)) * 0.33333334f);
                let _e637 = global_8;
                let _e638 = normalize(_e637);
                let _e639 = global_9;
                let _e640 = _e639.xyz;
                let _e641 = dot(_e638, _e640);
                let _e647 = ((_e641 / max(length((_e640 - (_e638 * _e641))), 0.000001f)) * 25.5f);
                local_47 = ((vec3<f32>(_e614.x, _e612.x, _e608.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_90 = (vec2<f32>(_e614.y, _e612.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e647) < -2f) {
                    phi_20201_ = 0f;
                    break;
                }
                let _e650 = global_10;
                let _e651 = (_e650 * (4f * exp2(((_e626 - (floor((_e626 / 32f)) * 32f)) * 0.33333334f))));
                let _e652 = floor(_e651);
                let _e653 = (_e651 - _e652);
                let _e657 = ((_e653 * _e653) * (vec3<f32>(3f, 3f, 3f) - (_e653 * 2f)));
                let _e659 = bitcast<vec3<u32>>(vec3<i32>(_e652));
                let _e668 = ((((_e659.x * 1597334677u) ^ (_e659.y * 3812015801u)) ^ (_e659.z * 2798796415u)) * 1597334677u);
                let _e677 = bitcast<vec3<u32>>(vec3<i32>((_e652 + vec3<f32>(1f, 0f, 0f))));
                let _e686 = ((((_e677.x * 1597334677u) ^ (_e677.y * 3812015801u)) ^ (_e677.z * 2798796415u)) * 1597334677u);
                let _e697 = bitcast<vec3<u32>>(vec3<i32>((_e652 + vec3<f32>(0f, 1f, 0f))));
                let _e706 = ((((_e697.x * 1597334677u) ^ (_e697.y * 3812015801u)) ^ (_e697.z * 2798796415u)) * 1597334677u);
                let _e715 = bitcast<vec3<u32>>(vec3<i32>((_e652 + vec3<f32>(1f, 1f, 0f))));
                let _e724 = ((((_e715.x * 1597334677u) ^ (_e715.y * 3812015801u)) ^ (_e715.z * 2798796415u)) * 1597334677u);
                let _e736 = bitcast<vec3<u32>>(vec3<i32>((_e652 + vec3<f32>(0f, 0f, 1f))));
                let _e745 = ((((_e736.x * 1597334677u) ^ (_e736.y * 3812015801u)) ^ (_e736.z * 2798796415u)) * 1597334677u);
                let _e754 = bitcast<vec3<u32>>(vec3<i32>((_e652 + vec3<f32>(1f, 0f, 1f))));
                let _e763 = ((((_e754.x * 1597334677u) ^ (_e754.y * 3812015801u)) ^ (_e754.z * 2798796415u)) * 1597334677u);
                let _e773 = bitcast<vec3<u32>>(vec3<i32>((_e652 + vec3<f32>(0f, 1f, 1f))));
                let _e782 = ((((_e773.x * 1597334677u) ^ (_e773.y * 3812015801u)) ^ (_e773.z * 2798796415u)) * 1597334677u);
                let _e791 = bitcast<vec3<u32>>(vec3<i32>((_e652 + vec3<f32>(1f, 1f, 1f))));
                let _e800 = ((((_e791.x * 1597334677u) ^ (_e791.y * 3812015801u)) ^ (_e791.z * 2798796415u)) * 1597334677u);
                let _e813 = ((_e651 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e814 = floor(_e813);
                let _e815 = (_e813 - _e814);
                let _e819 = ((_e815 * _e815) * (vec3<f32>(3f, 3f, 3f) - (_e815 * 2f)));
                let _e821 = bitcast<vec3<u32>>(vec3<i32>(_e814));
                let _e830 = ((((_e821.x * 1597334677u) ^ (_e821.y * 3812015801u)) ^ (_e821.z * 2798796415u)) * 1597334677u);
                let _e839 = bitcast<vec3<u32>>(vec3<i32>((_e814 + vec3<f32>(1f, 0f, 0f))));
                let _e848 = ((((_e839.x * 1597334677u) ^ (_e839.y * 3812015801u)) ^ (_e839.z * 2798796415u)) * 1597334677u);
                let _e859 = bitcast<vec3<u32>>(vec3<i32>((_e814 + vec3<f32>(0f, 1f, 0f))));
                let _e868 = ((((_e859.x * 1597334677u) ^ (_e859.y * 3812015801u)) ^ (_e859.z * 2798796415u)) * 1597334677u);
                let _e877 = bitcast<vec3<u32>>(vec3<i32>((_e814 + vec3<f32>(1f, 1f, 0f))));
                let _e886 = ((((_e877.x * 1597334677u) ^ (_e877.y * 3812015801u)) ^ (_e877.z * 2798796415u)) * 1597334677u);
                let _e898 = bitcast<vec3<u32>>(vec3<i32>((_e814 + vec3<f32>(0f, 0f, 1f))));
                let _e907 = ((((_e898.x * 1597334677u) ^ (_e898.y * 3812015801u)) ^ (_e898.z * 2798796415u)) * 1597334677u);
                let _e916 = bitcast<vec3<u32>>(vec3<i32>((_e814 + vec3<f32>(1f, 0f, 1f))));
                let _e925 = ((((_e916.x * 1597334677u) ^ (_e916.y * 3812015801u)) ^ (_e916.z * 2798796415u)) * 1597334677u);
                let _e935 = bitcast<vec3<u32>>(vec3<i32>((_e814 + vec3<f32>(0f, 1f, 1f))));
                let _e944 = ((((_e935.x * 1597334677u) ^ (_e935.y * 3812015801u)) ^ (_e935.z * 2798796415u)) * 1597334677u);
                let _e953 = bitcast<vec3<u32>>(vec3<i32>((_e814 + vec3<f32>(1f, 1f, 1f))));
                let _e962 = ((((_e953.x * 1597334677u) ^ (_e953.y * 3812015801u)) ^ (_e953.z * 2798796415u)) * 1597334677u);
                let _e975 = mix(0.45f, 0.05f, _e633);
                phi_20201_ = smoothstep(-(_e975), _e975, ((_e647 + -24.45f) + ((((mix(mix(mix((f32(((_e668 ^ (_e668 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e686 ^ (_e686 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e657.x), mix((f32(((_e706 ^ (_e706 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e724 ^ (_e724 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e657.x), _e657.y), mix(mix((f32(((_e745 ^ (_e745 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e763 ^ (_e763 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e657.x), mix((f32(((_e782 ^ (_e782 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e800 ^ (_e800 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e657.x), _e657.y), _e657.z) * 0.65f) + (mix(mix(mix((f32(((_e830 ^ (_e830 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e848 ^ (_e848 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e819.x), mix((f32(((_e868 ^ (_e868 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e886 ^ (_e886 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e819.x), _e819.y), mix(mix((f32(((_e907 ^ (_e907 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e925 ^ (_e925 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e819.x), mix((f32(((_e944 ^ (_e944 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e962 ^ (_e962 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e819.x), _e819.y), _e819.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e633))));
                break;
            }
        }
        let _e984 = phi_20201_;
        let _e986 = local_47;
        let _e7653 = local_90;
        phi_20867_ = _e7653;
        phi_20816_ = _e984;
        phi_20457_ = mix(_e596, ((_e561 * _e986) * mix(vec3<f32>(1f, 1f, 1f), (_e566 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e984));
    }
    let _e994 = phi_20867_;
    let _e996 = phi_20816_;
    let _e998 = phi_20457_;
    let _e999 = global_8;
    let _e1000 = normalize(_e999);
    let _e1003 = global_7.member_6[1u];
    let _e1004 = (_e1003 > 0.5f);
    if (_e1004 && _e405) {
        let _e1008 = global_7.member_7[1u];
        let _e1011 = ((_e1008 > 0.5f) && (_e1008 < 1.5f));
        let _e1013 = sign((_e557 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_20318_ = vec3<f32>(0f, 0f, 0f);
        if (_e555.x > 0f) {
            let _e1016 = vec3(_e1011);
            let _e1017 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1016);
            let _e1018 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1016);
            let _e1020 = vec3<f32>(_e1013.x, 0f, 0f);
            let _e1023 = textureSampleGrad(global_14, global_4, _e553, _e551.xy, _e551.zw);
            let _e1026 = global_7.member_6[2u];
            if (_e1026 > 0.5f) {
                if (_e1026 > 1.5f) {
                    phi_20273_ = _e1023.xw;
                } else {
                    phi_20273_ = _e1023.xy;
                }
                let _e1032 = phi_20273_;
                let _e1034 = ((_e1032 * 2f) - vec2<f32>(1f, 1f));
                phi_20274_ = vec3<f32>(_e1034.x, _e1034.y, sqrt(clamp((1f - dot(_e1034, _e1034)), 0f, 1f)));
            } else {
                phi_20274_ = ((_e1023.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1046 = phi_20274_;
            let _e1049 = global_7.member_4[2u];
            let _e1051 = (_e1046.xy * _e1049);
            let _e1056 = vec3<f32>(_e1051.x, _e1046.y, _e1046.z);
            let _e1066 = (vec3<f32>(dot(_e557, _e1017), dot(_e557, _e1018), dot(_e557, _e1020)) + vec3<f32>(0f, 0f, 1f));
            let _e1067 = (vec3<f32>(_e1056.x, _e1051.y, _e1056.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1073 = (((_e1066 * dot(_e1066, _e1067)) / vec3(_e1066.z)) - _e1067);
            phi_20318_ = ((((_e1017 * _e1073.x) + (_e1018 * _e1073.y)) + (_e1020 * _e1073.z)) * _e555.x);
        }
        let _e1084 = phi_20318_;
        phi_20361_ = _e1084;
        if (_e555.y > 0f) {
            let _e1088 = vec3((_e1008 > 1.5f));
            let _e1089 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1088);
            let _e1090 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1088);
            let _e1092 = vec3<f32>(0f, _e1013.y, 0f);
            let _e1095 = textureSampleGrad(global_14, global_4, _e549, _e547.xy, _e547.zw);
            let _e1098 = global_7.member_6[2u];
            if (_e1098 > 0.5f) {
                if (_e1098 > 1.5f) {
                    phi_20311_ = _e1095.xw;
                } else {
                    phi_20311_ = _e1095.xy;
                }
                let _e1104 = phi_20311_;
                let _e1106 = ((_e1104 * 2f) - vec2<f32>(1f, 1f));
                phi_20312_ = vec3<f32>(_e1106.x, _e1106.y, sqrt(clamp((1f - dot(_e1106, _e1106)), 0f, 1f)));
            } else {
                phi_20312_ = ((_e1095.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1118 = phi_20312_;
            let _e1121 = global_7.member_4[2u];
            let _e1123 = (_e1118.xy * _e1121);
            let _e1128 = vec3<f32>(_e1123.x, _e1118.y, _e1118.z);
            let _e1138 = (vec3<f32>(dot(_e557, _e1089), dot(_e557, _e1090), dot(_e557, _e1092)) + vec3<f32>(0f, 0f, 1f));
            let _e1139 = (vec3<f32>(_e1128.x, _e1123.y, _e1128.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1145 = (((_e1138 * dot(_e1138, _e1139)) / vec3(_e1138.z)) - _e1139);
            phi_20361_ = (_e1084 + ((((_e1089 * _e1145.x) + (_e1090 * _e1145.y)) + (_e1092 * _e1145.z)) * _e555.y));
        }
        let _e1157 = phi_20361_;
        phi_20362_ = _e1157;
        if (_e555.z > 0f) {
            let _e1160 = vec3(_e1011);
            let _e1161 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1160);
            let _e1162 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1160);
            let _e1164 = vec3<f32>(0f, 0f, _e1013.z);
            let _e1167 = textureSampleGrad(global_14, global_4, _e545, _e543.xy, _e543.zw);
            let _e1170 = global_7.member_6[2u];
            if (_e1170 > 0.5f) {
                if (_e1170 > 1.5f) {
                    phi_20354_ = _e1167.xw;
                } else {
                    phi_20354_ = _e1167.xy;
                }
                let _e1176 = phi_20354_;
                let _e1178 = ((_e1176 * 2f) - vec2<f32>(1f, 1f));
                phi_20355_ = vec3<f32>(_e1178.x, _e1178.y, sqrt(clamp((1f - dot(_e1178, _e1178)), 0f, 1f)));
            } else {
                phi_20355_ = ((_e1167.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1190 = phi_20355_;
            let _e1193 = global_7.member_4[2u];
            let _e1195 = (_e1190.xy * _e1193);
            let _e1200 = vec3<f32>(_e1195.x, _e1190.y, _e1190.z);
            let _e1210 = (vec3<f32>(dot(_e557, _e1161), dot(_e557, _e1162), dot(_e557, _e1164)) + vec3<f32>(0f, 0f, 1f));
            let _e1211 = (vec3<f32>(_e1200.x, _e1195.y, _e1200.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1217 = (((_e1210 * dot(_e1210, _e1211)) / vec3(_e1210.z)) - _e1211);
            phi_20362_ = (_e1157 + ((((_e1161 * _e1217.x) + (_e1162 * _e1217.y)) + (_e1164 * _e1217.z)) * _e555.z));
        }
        let _e1229 = phi_20362_;
        let _e1230 = global_11;
        let _e1231 = global_12;
        let _e1232 = global_13;
        let _e1235 = cross(_e1230, _e1231);
        phi_20366_ = normalize(((mat3x3<f32>(cross(_e1231, _e1232), cross(_e1232, _e1230), _e1235) * _e1229) * select(1f, -1f, (dot(_e1235, _e1232) < 0f))));
    } else {
        phi_20367_ = _e1000;
        if _e1004 {
            let _e1243 = global_9;
            let _e1244 = _e1243.xyz;
            let _e1247 = (_e1244 - (_e1000 * dot(_e1000, _e1244)));
            phi_20368_ = _e1000;
            if (dot(_e1247, _e1247) > 0.000000000001f) {
                let _e1250 = normalize(_e1247);
                let _e1253 = global_9[3u];
                let _e1257 = textureSample(global_14, global_4, _e401);
                let _e1260 = global_7.member_6[2u];
                if (_e1260 > 0.5f) {
                    if (_e1260 > 1.5f) {
                        phi_20206_ = _e1257.xw;
                    } else {
                        phi_20206_ = _e1257.xy;
                    }
                    let _e1266 = phi_20206_;
                    let _e1268 = ((_e1266 * 2f) - vec2<f32>(1f, 1f));
                    phi_20207_ = vec3<f32>(_e1268.x, _e1268.y, sqrt(clamp((1f - dot(_e1268, _e1268)), 0f, 1f)));
                } else {
                    phi_20207_ = ((_e1257.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1280 = phi_20207_;
                let _e1283 = global_7.member_4[2u];
                let _e1285 = (_e1280.xy * _e1283);
                phi_20368_ = normalize((((_e1250 * _e1285.x) + ((cross(_e1000, _e1250) * select(1f, -1f, (_e1253 < 0f))) * _e1285.y)) + (_e1000 * _e1280.z)));
            }
            let _e1296 = phi_20368_;
            phi_20367_ = _e1296;
        }
        let _e1298 = phi_20367_;
        phi_20366_ = _e1298;
    }
    let _e1300 = phi_20366_;
    let _e1303 = global_7.member_5[3u];
    let _e1304 = (_e1303 > 0.5f);
    if _e1304 {
        let _e1307 = global_7.member_1[2u];
        phi_20363_ = clamp(_e1307, 0f, 1f);
    } else {
        phi_20363_ = 0f;
    }
    let _e1310 = phi_20363_;
    phi_5140_ = _e1304;
    if _e1304 {
        let _e1311 = global_23;
        phi_5140_ = !(_e1311);
    }
    let _e1314 = phi_5140_;
    phi_20924_ = _e1300;
    if (_e1314 && (_e1310 <= 0f)) {
        phi_20924_ = -(_e1300);
    }
    let _e1319 = phi_20924_;
    let _e1321 = global.member_4;
    let _e1323 = normalize(_e1321.xyz);
    let _e1325 = global.member_6;
    let _e1326 = _e1325.xyz;
    let _e1327 = global_16;
    let _e1328 = (_e1326 - _e1327);
    let _e1329 = normalize(_e1328);
    let _e1331 = normalize((_e1323 + _e1329));
    let _e1332 = global_23;
    let _e1334 = (_e1000 * select(-1f, 1f, _e1332));
    let _e1336 = global_27[0u];
    let _e1337 = (_e1336 > 0.5f);
    let _e1340 = global.member_5[3u];
    phi_20958_ = 1f;
    phi_20911_ = _e998;
    if ((_e1340 > 0.5f) && _e1337) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1346 = global.member_21[0u];
                let _e1347 = i32(_e1346);
                let _e1349 = global.member_20;
                let _e1354 = global.member_20[3u];
                let _e1355 = (dot(_e1349.xyz, _e1327) + _e1354);
                phi_20369_ = 0i;
                loop {
                    let _e1357 = phi_20369_;
                    local_48 = _e1357;
                    local_49 = _e1357;
                    local_50 = _e1357;
                    local_51 = _e1357;
                    local_52 = _e1357;
                    local_53 = _e1357;
                    local_55 = _e1357;
                    local_56 = _e1357;
                    local_57 = _e1357;
                    let _e1359 = (_e1357 < (_e1347 - 1i));
                    phi_7330_ = _e1359;
                    if _e1359 {
                        let _e1362 = global.member_16[_e1357];
                        phi_7330_ = (_e1355 > _e1362);
                    }
                    let _e1365 = phi_7330_;
                    if _e1365 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_20369_ = (_e1357 + 1i);
                    }
                }
                let _e1369 = local_48;
                let _e1371 = global.member_16[_e1369];
                if (_e1355 > _e1371) {
                    phi_20425_ = vec3<f32>(1f, 1f, 1f);
                    phi_20424_ = 1f;
                    break;
                }
                let _e1375 = local_49;
                let _e1377 = global.member_18[_e1375];
                let _e1379 = (_e1327 + (_e1334 * _e1377));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1383 = local_50;
                        let _e1385 = global.member_14[_e1383];
                        let _e1390 = (_e1385 * vec4<f32>(_e1379.x, _e1379.y, _e1379.z, 1f));
                        let _e1392 = (_e1390.x < 0f);
                        phi_7443_ = _e1392;
                        if !(_e1392) {
                            phi_7443_ = (_e1390.x > 1f);
                        }
                        let _e1396 = phi_7443_;
                        phi_7450_ = _e1396;
                        if !(_e1396) {
                            phi_7450_ = (_e1390.y < 0f);
                        }
                        let _e1401 = phi_7450_;
                        phi_7457_ = _e1401;
                        if !(_e1401) {
                            phi_7457_ = (_e1390.y > 1f);
                        }
                        let _e1406 = phi_7457_;
                        if _e1406 {
                            phi_20382_ = 1f;
                            break;
                        }
                        let _e1408 = local_51;
                        let _e1412 = local_52;
                        let _e1418 = global.member_23;
                        let _e1419 = _e1418.xy;
                        let _e1420 = (vec2<f32>(f32((_e1408 & 1i)), f32((_e1412 >> bitcast<u32>(1i)))) * _e1419);
                        let _e1425 = local_53;
                        let _e1427 = global.member_19[_e1425];
                        let _e1428 = (min(_e1390.z, 1f) - _e1427);
                        let _e1431 = global.member_22;
                        let _e1432 = _e1431.xy;
                        let _e1433 = (_e1432 * 0.5f);
                        let _e1435 = (_e1420 + (_e1390.xy * _e1419));
                        let _e1436 = (_e1420 + _e1433);
                        let _e1438 = ((_e1420 + _e1419) - _e1433);
                        let _e1443 = vec4<f32>(_e1436.x, _e1436.y, _e1438.x, _e1438.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1447 = global.member_22[2u];
                                let _e1448 = i32(_e1447);
                                if (_e1448 <= 0i) {
                                    let _e1452 = clamp(_e1435, _e1443.xy, _e1443.zw);
                                    let _e1457 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1452.x, _e1452.y, _e1428).xy, _e1428);
                                    phi_20381_ = _e1457;
                                    break;
                                }
                                let _e1459 = ((_e1435 / _e1432) + vec2<f32>(0.5f, 0.5f));
                                let _e1460 = floor(_e1459);
                                let _e1461 = (_e1459 - _e1460);
                                let _e1463 = (_e1448 == 1i);
                                if _e1463 {
                                    let _e1464 = (_e1461 * 2f);
                                    local_43[0i] = (vec2<f32>(3f, 3f) - _e1464);
                                    local_43[1i] = (vec2<f32>(1f, 1f) + _e1464);
                                    let _e1470 = local_43[0i];
                                    local_44[0i] = (((vec2<f32>(2f, 2f) - _e1461) / _e1470) - vec2<f32>(1f, 1f));
                                    let _e1474 = local_43[1i];
                                    local_44[1i] = ((_e1461 / _e1474) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1478 = (_e1461 * 3f);
                                    local_43[0i] = (vec2<f32>(4f, 4f) - _e1478);
                                    local_43[1i] = vec2<f32>(7f, 7f);
                                    local_43[2i] = (vec2<f32>(1f, 1f) + _e1478);
                                    let _e1486 = local_43[0i];
                                    local_44[0i] = (((vec2<f32>(3f, 3f) - (_e1461 * 2f)) / _e1486) - vec2<f32>(2f, 2f));
                                    let _e1491 = local_43[1i];
                                    local_44[1i] = ((vec2<f32>(3f, 3f) + _e1461) / _e1491);
                                    let _e1494 = local_43[2i];
                                    local_44[2i] = ((_e1461 / _e1494) + vec2<f32>(2f, 2f));
                                }
                                let _e1499 = select(3i, 2i, _e1463);
                                phi_20374_ = 0f;
                                phi_20371_ = 0i;
                                loop {
                                    let _e1501 = phi_20374_;
                                    let _e1503 = phi_20371_;
                                    local_54 = _e1501;
                                    if (_e1503 < _e1499) {
                                        phi_20380_ = _e1501;
                                        phi_20377_ = 0i;
                                        loop {
                                            let _e1506 = phi_20380_;
                                            let _e1508 = phi_20377_;
                                            local_91 = _e1506;
                                            if (_e1508 < _e1499) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1512 = local_44[_e1508][0u];
                                                let _e1515 = local_44[_e1503][1u];
                                                let _e1521 = clamp((_e1432 * ((_e1460 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1512, _e1515))), _e1443.xy, _e1443.zw);
                                                let _e1524 = local_43[_e1508][0u];
                                                let _e1527 = local_43[_e1503][1u];
                                                let _e1533 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1521.x, _e1521.y, _e1428).xy, _e1428);
                                                phi_20380_ = (_e1506 + ((_e1524 * _e1527) * _e1533));
                                                phi_20377_ = (_e1508 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e7686 = local_91;
                                        phi_20374_ = _e7686;
                                        phi_20371_ = (_e1503 + 1i);
                                    }
                                }
                                let _e1539 = local_54;
                                phi_20381_ = (_e1539 * select(0.0069444445f, 0.0625f, _e1463));
                                break;
                            }
                        }
                        let _e1542 = phi_20381_;
                        phi_20382_ = _e1542;
                        break;
                    }
                }
                let _e1544 = phi_20382_;
                local_45 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1546 = local_55;
                let _e1548 = local_45[_e1546];
                let _e1551 = local_56;
                let _e1553 = global.member_17[_e1551];
                phi_20422_ = _e1544;
                phi_20419_ = _e1548;
                if (_e1355 > _e1553) {
                    let _e1557 = ((_e1355 - _e1553) / (_e1371 - _e1553));
                    let _e1559 = local_57;
                    let _e1560 = (_e1559 + 1i);
                    if (_e1560 < _e1347) {
                        let _e1564 = global.member_18[_e1560];
                        let _e1566 = (_e1327 + (_e1334 * _e1564));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1570 = global.member_14[_e1560];
                                let _e1575 = (_e1570 * vec4<f32>(_e1566.x, _e1566.y, _e1566.z, 1f));
                                let _e1577 = (_e1575.x < 0f);
                                phi_7730_ = _e1577;
                                if !(_e1577) {
                                    phi_7730_ = (_e1575.x > 1f);
                                }
                                let _e1581 = phi_7730_;
                                phi_7737_ = _e1581;
                                if !(_e1581) {
                                    phi_7737_ = (_e1575.y < 0f);
                                }
                                let _e1586 = phi_7737_;
                                phi_7744_ = _e1586;
                                if !(_e1586) {
                                    phi_7744_ = (_e1575.y > 1f);
                                }
                                let _e1591 = phi_7744_;
                                if _e1591 {
                                    phi_20402_ = 1f;
                                    break;
                                }
                                let _e1599 = global.member_23;
                                let _e1600 = _e1599.xy;
                                let _e1601 = (vec2<f32>(f32((_e1560 & 1i)), f32((_e1560 >> bitcast<u32>(1i)))) * _e1600);
                                let _e1606 = global.member_19[_e1560];
                                let _e1607 = (min(_e1575.z, 1f) - _e1606);
                                let _e1610 = global.member_22;
                                let _e1611 = _e1610.xy;
                                let _e1612 = (_e1611 * 0.5f);
                                let _e1614 = (_e1601 + (_e1575.xy * _e1600));
                                let _e1615 = (_e1601 + _e1612);
                                let _e1617 = ((_e1601 + _e1600) - _e1612);
                                let _e1622 = vec4<f32>(_e1615.x, _e1615.y, _e1617.x, _e1617.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1626 = global.member_22[2u];
                                        let _e1627 = i32(_e1626);
                                        if (_e1627 <= 0i) {
                                            let _e1631 = clamp(_e1614, _e1622.xy, _e1622.zw);
                                            let _e1636 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1631.x, _e1631.y, _e1607).xy, _e1607);
                                            phi_20401_ = _e1636;
                                            break;
                                        }
                                        let _e1638 = ((_e1614 / _e1611) + vec2<f32>(0.5f, 0.5f));
                                        let _e1639 = floor(_e1638);
                                        let _e1640 = (_e1638 - _e1639);
                                        let _e1642 = (_e1627 == 1i);
                                        if _e1642 {
                                            let _e1643 = (_e1640 * 2f);
                                            local_41[0i] = (vec2<f32>(3f, 3f) - _e1643);
                                            local_41[1i] = (vec2<f32>(1f, 1f) + _e1643);
                                            let _e1649 = local_41[0i];
                                            local_42[0i] = (((vec2<f32>(2f, 2f) - _e1640) / _e1649) - vec2<f32>(1f, 1f));
                                            let _e1653 = local_41[1i];
                                            local_42[1i] = ((_e1640 / _e1653) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1657 = (_e1640 * 3f);
                                            local_41[0i] = (vec2<f32>(4f, 4f) - _e1657);
                                            local_41[1i] = vec2<f32>(7f, 7f);
                                            local_41[2i] = (vec2<f32>(1f, 1f) + _e1657);
                                            let _e1665 = local_41[0i];
                                            local_42[0i] = (((vec2<f32>(3f, 3f) - (_e1640 * 2f)) / _e1665) - vec2<f32>(2f, 2f));
                                            let _e1670 = local_41[1i];
                                            local_42[1i] = ((vec2<f32>(3f, 3f) + _e1640) / _e1670);
                                            let _e1673 = local_41[2i];
                                            local_42[2i] = ((_e1640 / _e1673) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1678 = select(3i, 2i, _e1642);
                                        phi_20394_ = 0f;
                                        phi_20391_ = 0i;
                                        loop {
                                            let _e1680 = phi_20394_;
                                            let _e1682 = phi_20391_;
                                            local_58 = _e1680;
                                            if (_e1682 < _e1678) {
                                                phi_20400_ = _e1680;
                                                phi_20397_ = 0i;
                                                loop {
                                                    let _e1685 = phi_20400_;
                                                    let _e1687 = phi_20397_;
                                                    local_92 = _e1685;
                                                    if (_e1687 < _e1678) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1691 = local_42[_e1687][0u];
                                                        let _e1694 = local_42[_e1682][1u];
                                                        let _e1700 = clamp((_e1611 * ((_e1639 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1691, _e1694))), _e1622.xy, _e1622.zw);
                                                        let _e1703 = local_41[_e1687][0u];
                                                        let _e1706 = local_41[_e1682][1u];
                                                        let _e1712 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1700.x, _e1700.y, _e1607).xy, _e1607);
                                                        phi_20400_ = (_e1685 + ((_e1703 * _e1706) * _e1712));
                                                        phi_20397_ = (_e1687 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e7701 = local_92;
                                                phi_20394_ = _e7701;
                                                phi_20391_ = (_e1682 + 1i);
                                            }
                                        }
                                        let _e1718 = local_58;
                                        phi_20401_ = (_e1718 * select(0.0069444445f, 0.0625f, _e1642));
                                        break;
                                    }
                                }
                                let _e1721 = phi_20401_;
                                phi_20402_ = _e1721;
                                break;
                            }
                        }
                        let _e1723 = phi_20402_;
                        local_46 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1726 = local_46[_e1560];
                        phi_20423_ = mix(_e1544, _e1723, _e1557);
                        phi_20420_ = mix(_e1548, _e1726, vec3(_e1557));
                    } else {
                        phi_20423_ = mix(_e1544, 1f, _e1557);
                        phi_20420_ = _e1548;
                    }
                    let _e1731 = phi_20423_;
                    let _e1733 = phi_20420_;
                    phi_20422_ = _e1731;
                    phi_20419_ = _e1733;
                }
                let _e1735 = phi_20422_;
                let _e1737 = phi_20419_;
                let _e1740 = global.member_22[3u];
                phi_20425_ = select(vec3<f32>(1f, 1f, 1f), _e1737, vec3((_e1740 > 0.5f)));
                phi_20424_ = _e1735;
                break;
            }
        }
        let _e1745 = phi_20425_;
        let _e1747 = phi_20424_;
        phi_20958_ = _e1747;
        phi_20911_ = (_e998 * _e1745);
    }
    let _e1750 = phi_20958_;
    let _e1752 = phi_20911_;
    let _e1754 = global.member_5;
    let _e1758 = global.member_4[3u];
    let _e1759 = (_e1754.xyz * _e1758);
    let _e1762 = global_7.member_6[3u];
    if (_e1762 > 0.5f) {
        phi_20755_ = 1f;
    } else {
        let _e1766 = global_7.member_4[3u];
        if _e405 {
            phi_20678_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e555.x > 0f) {
                let _e1771 = textureSampleGrad(global_28, global_4, _e553, _e551.xy, _e551.zw);
                phi_20678_ = (_e1771 * _e555.x);
            }
            let _e1774 = phi_20678_;
            phi_20752_ = _e1774;
            if (_e555.y > 0f) {
                let _e1779 = textureSampleGrad(global_28, global_4, _e549, _e547.xy, _e547.zw);
                phi_20752_ = (_e1774 + (_e1779 * _e555.y));
            }
            let _e1783 = phi_20752_;
            phi_20753_ = _e1783;
            if (_e555.z > 0f) {
                let _e1788 = textureSampleGrad(global_28, global_4, _e545, _e543.xy, _e543.zw);
                phi_20753_ = (_e1783 + (_e1788 * _e555.z));
            }
            let _e1792 = phi_20753_;
            phi_20754_ = _e1792;
        } else {
            let _e1793 = textureSample(global_28, global_4, _e401);
            phi_20754_ = _e1793;
        }
        let _e1795 = phi_20754_;
        phi_20755_ = (1f + (_e1766 * (_e1795.x - 1f)));
    }
    let _e1801 = phi_20755_;
    let _e1803 = global_9[3u];
    let _e1804 = abs(_e1803);
    phi_20968_ = _e1801;
    if (_e1804 > 0f) {
        phi_20968_ = (_e1801 * min(_e1804, 1f));
    }
    let _e1809 = phi_20968_;
    if !(_e1304) {
        let _e1811 = dot(_e1319, _e1323);
        let _e1818 = global_7.member_1[3u];
        let _e1822 = global_7.member_1[2u];
        let _e1829 = global.member_29[0u];
        if (_e1829 > 0.5f) {
            let _e1832 = global.member_29;
            let _e1839 = ((_e1832.z * _e1319.x) - (_e1832.w * _e1319.z));
            let _e1843 = ((_e1832.w * _e1319.x) + (_e1832.z * _e1319.z));
            let _e1847 = (1.092548f * _e1839);
            local_40 = array<f32, 9>(0.282095f, (0.488603f * _e1319.y), (0.488603f * _e1843), (0.488603f * _e1839), (_e1847 * _e1319.y), ((1.092548f * _e1319.y) * _e1843), (0.315392f * (((3f * _e1843) * _e1843) - 1f)), (_e1847 * _e1843), (0.546274f * ((_e1839 * _e1839) - (_e1319.y * _e1319.y))));
            phi_21559_ = vec3<f32>(0f, 0f, 0f);
            phi_21558_ = 0i;
            loop {
                let _e1862 = phi_21559_;
                let _e1864 = phi_21558_;
                local_59 = _e1862;
                if (_e1864 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1868 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1864, 0i)), 0i);
                    let _e1871 = local_40[_e1864];
                    phi_21559_ = (_e1862 + (_e1868.xyz * _e1871));
                    phi_21558_ = (_e1864 + 1i);
                }
            }
            let _e1876 = local_59;
            let _e1880 = global.member_29[1u];
            phi_21560_ = (max(_e1876, vec3<f32>(0f, 0f, 0f)) * _e1880);
        } else {
            let _e1883 = global.member_9;
            let _e1886 = global.member_8;
            let _e1895 = global.member_8[3u];
            phi_21560_ = (mix(_e1883.xyz, _e1886.xyz, vec3(((_e1319.y * 0.5f) + 0.5f))) * _e1895);
        }
        let _e1898 = phi_21560_;
        let _e1904 = ((_e1752 * ((_e1898 * _e1809) + ((_e1759 * max(_e1811, 0f)) * _e1750))) + ((_e1759 * ((pow(max(dot(_e1319, _e1331), 0f), _e1818) * _e1822) * step(0f, _e1811))) * _e1750));
        let _e1907 = global.member_13[3u];
        phi_21569_ = _e1904;
        if (_e1907 > 0.5f) {
            let _e1910 = global.member_11;
            let _e1915 = global.member_11[3u];
            let _e1917 = global_19;
            let _e1920 = global.member_12;
            let _e1925 = global.member_13;
            let _e1928 = clamp(floor((_e1917.xy * _e1920.xy)), vec2<f32>(0f, 0f), (_e1925.xy - vec2<f32>(1f, 1f)));
            let _e1933 = global.member_12[2u];
            let _e1937 = global.member_12[3u];
            let _e1942 = global.member_13[2u];
            let _e1947 = global.member_13[1u];
            let _e1953 = global.member_13[0u];
            let _e1957 = u32(((((clamp(floor(((log2(max((dot(_e1910.xyz, _e1327) + _e1915), 0.000001f)) * _e1933) + _e1937)), 0f, (_e1942 - 1f)) * _e1947) + _e1928.y) * _e1953) + _e1928.x));
            let _e1964 = global_20.member[(_e1957 >> bitcast<u32>(2i))][(_e1957 & 3u)];
            let _e1965 = (_e1964 & 65535u);
            phi_21570_ = _e1904;
            phi_21567_ = _e1965;
            loop {
                let _e1969 = phi_21570_;
                let _e1971 = phi_21567_;
                local_96 = _e1969;
                if (_e1971 < (_e1965 + (_e1964 >> bitcast<u32>(16i)))) {
                    let _e1974 = (_e1971 / 3u);
                    let _e1981 = global_21.member[(_e1974 >> bitcast<u32>(2i))][(_e1974 & 3u)];
                    let _e1987 = ((_e1981 >> bitcast<u32>(((_e1971 - (_e1974 * 3u)) * 10u))) & 1023u);
                    let _e1990 = global_15.member[_e1987];
                    let _e1992 = (_e1990.xyz - _e1327);
                    let _e1993 = dot(_e1992, _e1992);
                    let _e1995 = (_e1993 * _e1990.w);
                    let _e1998 = clamp((1f - (_e1995 * _e1995)), 0f, 1f);
                    let _e2001 = (_e1992 * inverseSqrt(max(_e1993, 0.00000001f)));
                    let _e2004 = global_17.member[_e1987];
                    let _e2007 = global_18.member[_e1987];
                    let _e2015 = clamp(((dot(-(_e2001), _e2007.xyz) * _e2004.w) + _e2007.w), 0f, 1f);
                    let _e2022 = (_e2004.xyz * ((((_e1998 * _e1998) * _e2015) * _e2015) / max(_e1993, 0.0001f)));
                    phi_21991_ = _e2022;
                    if _e1337 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2026 = global.member_21[2u];
                                let _e2027 = u32(_e2026);
                                if (_e1987 < _e2027) {
                                    let _e2031 = global.member_26[_e1987];
                                    let _e2034 = global.member_15[_e1987];
                                    let _e2043 = (_e2031.z * max((_e2034 * vec4<f32>(_e1327.x, _e1327.y, _e1327.z, 1f)).w, 0f));
                                    let _e2046 = global.member_25[0u];
                                    let _e2052 = global.member_25[1u];
                                    let _e2055 = ((_e1327 + (_e1334 * (_e2043 * _e2046))) + (_e2001 * (_e2043 * _e2052)));
                                    let _e2060 = (_e2034 * vec4<f32>(_e2055.x, _e2055.y, _e2055.z, 1f));
                                    if (_e2060.w <= 0f) {
                                        phi_21937_ = 1f;
                                        break;
                                    }
                                    let _e2065 = (_e2060.xyz / vec3(_e2060.w));
                                    let _e2067 = (_e2065.x < 0f);
                                    phi_8446_ = _e2067;
                                    if !(_e2067) {
                                        phi_8446_ = (_e2065.x > 1f);
                                    }
                                    let _e2071 = phi_8446_;
                                    phi_8453_ = _e2071;
                                    if !(_e2071) {
                                        phi_8453_ = (_e2065.y < 0f);
                                    }
                                    let _e2076 = phi_8453_;
                                    phi_8460_ = _e2076;
                                    if !(_e2076) {
                                        phi_8460_ = (_e2065.y > 1f);
                                    }
                                    let _e2081 = phi_8460_;
                                    phi_8467_ = _e2081;
                                    if !(_e2081) {
                                        phi_8467_ = (_e2065.z > 1f);
                                    }
                                    let _e2086 = phi_8467_;
                                    if _e2086 {
                                        phi_21937_ = 1f;
                                        break;
                                    }
                                    let _e2089 = _e2031.xy;
                                    let _e2091 = global.member_23;
                                    let _e2092 = _e2091.zw;
                                    let _e2094 = global.member_22;
                                    let _e2095 = _e2094.xy;
                                    let _e2096 = (_e2095 * 0.5f);
                                    let _e2098 = (_e2089 + (_e2065.xy * _e2092));
                                    let _e2099 = (_e2089 + _e2096);
                                    let _e2101 = ((_e2089 + _e2092) - _e2096);
                                    let _e2106 = vec4<f32>(_e2099.x, _e2099.y, _e2101.x, _e2101.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2110 = global.member_22[2u];
                                            let _e2111 = i32(_e2110);
                                            if (_e2111 <= 0i) {
                                                let _e2115 = clamp(_e2098, _e2106.xy, _e2106.zw);
                                                let _e2120 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2115.x, _e2115.y, _e2065.z).xy, _e2065.z);
                                                phi_21936_ = _e2120;
                                                break;
                                            }
                                            let _e2122 = ((_e2098 / _e2095) + vec2<f32>(0.5f, 0.5f));
                                            let _e2123 = floor(_e2122);
                                            let _e2124 = (_e2122 - _e2123);
                                            let _e2126 = (_e2111 == 1i);
                                            if _e2126 {
                                                let _e2127 = (_e2124 * 2f);
                                                local_36[0i] = (vec2<f32>(3f, 3f) - _e2127);
                                                local_36[1i] = (vec2<f32>(1f, 1f) + _e2127);
                                                let _e2133 = local_36[0i];
                                                local_37[0i] = (((vec2<f32>(2f, 2f) - _e2124) / _e2133) - vec2<f32>(1f, 1f));
                                                let _e2137 = local_36[1i];
                                                local_37[1i] = ((_e2124 / _e2137) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2141 = (_e2124 * 3f);
                                                local_36[0i] = (vec2<f32>(4f, 4f) - _e2141);
                                                local_36[1i] = vec2<f32>(7f, 7f);
                                                local_36[2i] = (vec2<f32>(1f, 1f) + _e2141);
                                                let _e2149 = local_36[0i];
                                                local_37[0i] = (((vec2<f32>(3f, 3f) - (_e2124 * 2f)) / _e2149) - vec2<f32>(2f, 2f));
                                                let _e2154 = local_36[1i];
                                                local_37[1i] = ((vec2<f32>(3f, 3f) + _e2124) / _e2154);
                                                let _e2157 = local_36[2i];
                                                local_37[2i] = ((_e2124 / _e2157) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2162 = select(3i, 2i, _e2126);
                                            phi_21929_ = 0f;
                                            phi_21926_ = 0i;
                                            loop {
                                                let _e2164 = phi_21929_;
                                                let _e2166 = phi_21926_;
                                                local_60 = _e2164;
                                                if (_e2166 < _e2162) {
                                                    phi_21935_ = _e2164;
                                                    phi_21932_ = 0i;
                                                    loop {
                                                        let _e2169 = phi_21935_;
                                                        let _e2171 = phi_21932_;
                                                        local_94 = _e2169;
                                                        if (_e2171 < _e2162) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2175 = local_37[_e2171][0u];
                                                            let _e2178 = local_37[_e2166][1u];
                                                            let _e2184 = clamp((_e2095 * ((_e2123 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2175, _e2178))), _e2106.xy, _e2106.zw);
                                                            let _e2187 = local_36[_e2171][0u];
                                                            let _e2190 = local_36[_e2166][1u];
                                                            let _e2196 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2184.x, _e2184.y, _e2065.z).xy, _e2065.z);
                                                            phi_21935_ = (_e2169 + ((_e2187 * _e2190) * _e2196));
                                                            phi_21932_ = (_e2171 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7736 = local_94;
                                                    phi_21929_ = _e7736;
                                                    phi_21926_ = (_e2166 + 1i);
                                                }
                                            }
                                            let _e2202 = local_60;
                                            phi_21936_ = (_e2202 * select(0.0069444445f, 0.0625f, _e2126));
                                            break;
                                        }
                                    }
                                    let _e2205 = phi_21936_;
                                    phi_21937_ = _e2205;
                                    break;
                                }
                                let _e2206 = (_e1987 - _e2027);
                                let _e2209 = global.member_21[3u];
                                if (_e2206 >= u32(_e2209)) {
                                    phi_21937_ = 1f;
                                    break;
                                }
                                let _e2214 = global.member_27[_e2206];
                                let _e2217 = global.member_28[_e2206];
                                let _e2219 = _e2214.xyz;
                                let _e2222 = (_e2214.w * length((_e1327 - _e2219)));
                                let _e2225 = global.member_25[0u];
                                let _e2231 = global.member_25[1u];
                                let _e2235 = (((_e1327 + (_e1334 * (_e2222 * _e2225))) + (_e2001 * (_e2222 * _e2231))) - _e2219);
                                let _e2236 = abs(_e2235);
                                let _e2239 = (_e2236.x >= _e2236.y);
                                phi_8537_ = _e2239;
                                if _e2239 {
                                    phi_8537_ = (_e2236.x >= _e2236.z);
                                }
                                let _e2243 = phi_8537_;
                                if _e2243 {
                                    phi_21913_ = select(1i, 0i, (_e2235.x > 0f));
                                    phi_21911_ = _e2236.x;
                                } else {
                                    let _e2248 = (_e2236.y >= _e2236.z);
                                    if _e2248 {
                                        phi_21914_ = select(3i, 2i, (_e2235.y > 0f));
                                    } else {
                                        phi_21914_ = select(5i, 4i, (_e2235.z > 0f));
                                    }
                                    let _e2256 = phi_21914_;
                                    phi_21913_ = _e2256;
                                    phi_21911_ = select(_e2236.z, _e2236.y, _e2248);
                                }
                                let _e2259 = phi_21913_;
                                let _e2261 = phi_21911_;
                                if (_e2261 <= 0f) {
                                    phi_21937_ = 1f;
                                    break;
                                }
                                local_38 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2264 = local_38[_e2259];
                                local_39 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2267 = local_39[_e2259];
                                let _e2272 = global.member_24[2u];
                                let _e2275 = (vec2<f32>(dot(_e2235, _e2264), dot(_e2235, _e2267)) / vec2((_e2261 * _e2272)));
                                let _e2279 = (_e2217.z + (_e2217.w / _e2261));
                                if (_e2279 > 1f) {
                                    phi_21937_ = 1f;
                                    break;
                                }
                                let _e2294 = global.member_24;
                                let _e2295 = _e2294.xy;
                                let _e2297 = (_e2217.xy + (vec2<f32>(f32((_e2259 - (i32(floor((f32(_e2259) / f32(3i)))) * 3i))), f32((_e2259 / 3i))) * _e2295));
                                let _e2306 = global.member_22;
                                let _e2307 = _e2306.xy;
                                let _e2308 = (_e2307 * 0.5f);
                                let _e2310 = (_e2297 + (vec2<f32>((0.5f + (0.5f * _e2275.x)), (0.5f - (0.5f * _e2275.y))) * _e2295));
                                let _e2311 = (_e2297 + _e2308);
                                let _e2313 = ((_e2297 + _e2295) - _e2308);
                                let _e2318 = vec4<f32>(_e2311.x, _e2311.y, _e2313.x, _e2313.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2322 = global.member_22[2u];
                                        let _e2323 = i32(_e2322);
                                        if (_e2323 <= 0i) {
                                            let _e2327 = clamp(_e2310, _e2318.xy, _e2318.zw);
                                            let _e2332 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2327.x, _e2327.y, _e2279).xy, _e2279);
                                            phi_21925_ = _e2332;
                                            break;
                                        }
                                        let _e2334 = ((_e2310 / _e2307) + vec2<f32>(0.5f, 0.5f));
                                        let _e2335 = floor(_e2334);
                                        let _e2336 = (_e2334 - _e2335);
                                        let _e2338 = (_e2323 == 1i);
                                        if _e2338 {
                                            let _e2339 = (_e2336 * 2f);
                                            local_34[0i] = (vec2<f32>(3f, 3f) - _e2339);
                                            local_34[1i] = (vec2<f32>(1f, 1f) + _e2339);
                                            let _e2345 = local_34[0i];
                                            local_35[0i] = (((vec2<f32>(2f, 2f) - _e2336) / _e2345) - vec2<f32>(1f, 1f));
                                            let _e2349 = local_34[1i];
                                            local_35[1i] = ((_e2336 / _e2349) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2353 = (_e2336 * 3f);
                                            local_34[0i] = (vec2<f32>(4f, 4f) - _e2353);
                                            local_34[1i] = vec2<f32>(7f, 7f);
                                            local_34[2i] = (vec2<f32>(1f, 1f) + _e2353);
                                            let _e2361 = local_34[0i];
                                            local_35[0i] = (((vec2<f32>(3f, 3f) - (_e2336 * 2f)) / _e2361) - vec2<f32>(2f, 2f));
                                            let _e2366 = local_34[1i];
                                            local_35[1i] = ((vec2<f32>(3f, 3f) + _e2336) / _e2366);
                                            let _e2369 = local_34[2i];
                                            local_35[2i] = ((_e2336 / _e2369) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2374 = select(3i, 2i, _e2338);
                                        phi_21918_ = 0f;
                                        phi_21915_ = 0i;
                                        loop {
                                            let _e2376 = phi_21918_;
                                            let _e2378 = phi_21915_;
                                            local_61 = _e2376;
                                            if (_e2378 < _e2374) {
                                                phi_21924_ = _e2376;
                                                phi_21921_ = 0i;
                                                loop {
                                                    let _e2381 = phi_21924_;
                                                    let _e2383 = phi_21921_;
                                                    local_95 = _e2381;
                                                    if (_e2383 < _e2374) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2387 = local_35[_e2383][0u];
                                                        let _e2390 = local_35[_e2378][1u];
                                                        let _e2396 = clamp((_e2307 * ((_e2335 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2387, _e2390))), _e2318.xy, _e2318.zw);
                                                        let _e2399 = local_34[_e2383][0u];
                                                        let _e2402 = local_34[_e2378][1u];
                                                        let _e2408 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2396.x, _e2396.y, _e2279).xy, _e2279);
                                                        phi_21924_ = (_e2381 + ((_e2399 * _e2402) * _e2408));
                                                        phi_21921_ = (_e2383 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e7748 = local_95;
                                                phi_21918_ = _e7748;
                                                phi_21915_ = (_e2378 + 1i);
                                            }
                                        }
                                        let _e2414 = local_61;
                                        phi_21925_ = (_e2414 * select(0.0069444445f, 0.0625f, _e2338));
                                        break;
                                    }
                                }
                                let _e2417 = phi_21925_;
                                phi_21937_ = _e2417;
                                break;
                            }
                        }
                        let _e2419 = phi_21937_;
                        phi_21991_ = (_e2022 * _e2419);
                    }
                    let _e2422 = phi_21991_;
                    let _e2423 = dot(_e1319, _e2001);
                    local_93 = (_e1969 + (((_e1752 * max(_e2423, 0f)) * _e2422) + (_e2422 * ((pow(max(dot(_e1319, normalize((_e2001 + _e1329))), 0f), _e1818) * _e1822) * step(0f, _e2423)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7728 = local_93;
                    phi_21570_ = _e7728;
                    phi_21567_ = (_e1971 + bitcast<u32>(1i));
                }
            }
            let _e7758 = local_96;
            phi_21569_ = _e7758;
        }
        let _e2441 = phi_21569_;
        phi_21708_ = vec3<f32>(0f, 0f, 0f);
        phi_21568_ = _e2441;
    } else {
        if _e405 {
            phi_20785_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e555.x > 0f) {
                let _e2446 = textureSampleGrad(global_29, global_4, _e553, _e551.xy, _e551.zw);
                phi_20785_ = (_e2446 * _e555.x);
            }
            let _e2449 = phi_20785_;
            phi_20799_ = _e2449;
            if (_e555.y > 0f) {
                let _e2454 = textureSampleGrad(global_29, global_4, _e549, _e547.xy, _e547.zw);
                phi_20799_ = (_e2449 + (_e2454 * _e555.y));
            }
            let _e2458 = phi_20799_;
            phi_20800_ = _e2458;
            if (_e555.z > 0f) {
                let _e2463 = textureSampleGrad(global_29, global_4, _e545, _e543.xy, _e543.zw);
                phi_20800_ = (_e2458 + (_e2463 * _e555.z));
            }
            let _e2467 = phi_20800_;
            phi_20801_ = _e2467;
        } else {
            let _e2468 = textureSample(global_29, global_4, _e401);
            phi_20801_ = _e2468;
        }
        let _e2470 = phi_20801_;
        let _e2473 = global_7.member_4[0u];
        let _e2476 = clamp((_e2473 * _e2470.z), 0f, 1f);
        let _e2479 = global_7.member_4[1u];
        let _e2482 = clamp((_e2479 * _e2470.y), 0.045f, 1f);
        phi_20970_ = _e2476;
        phi_20969_ = _e2482;
        if (_e996 > 0f) {
            phi_20970_ = mix(_e2476, _e994.y, _e996);
            phi_20969_ = mix(_e2482, max(_e994.x, 0.045f), _e996);
        }
        let _e2490 = phi_20970_;
        let _e2492 = phi_20969_;
        let _e2495 = global_22.member_1[2u];
        if (_e2495 > 0.5f) {
            let _e2498 = ((_e387 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e2499 = length(_e2498);
            let _e2502 = global_22.member_4[3u];
            let _e2505 = global_22.member_5[3u];
            let _e2506 = (_e2499 > 1f);
            if _e2506 {
                phi_21460_ = (_e2498 / vec2(_e2499));
            } else {
                phi_21460_ = _e2498;
            }
            let _e2510 = phi_21460_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e2514 = asin(min(length(_e2510), 1f));
                    let _e2516 = asin(clamp(_e2502, 0.05f, 0.95f));
                    let _e2518 = min((_e2514 / _e2516), 1f);
                    let _e2520 = (1f - (_e2518 * _e2518));
                    let _e2526 = atan2(_e2510.y, (_e2510.x + 0.000000001f));
                    let _e2527 = sin(_e2514);
                    let _e2528 = cos(_e2526);
                    let _e2530 = sin(_e2526);
                    let _e2532 = cos(_e2514);
                    let _e2533 = vec3<f32>((_e2527 * _e2528), (_e2527 * _e2530), _e2532);
                    let _e2534 = (1f + ((0.08f * _e2520) * _e2520));
                    let _e2535 = (_e2533 * _e2534);
                    local_62 = _e2535;
                    local_63 = _e2535;
                    local_64 = _e2535;
                    local_65 = _e2535;
                    if (_e2514 >= _e2516) {
                        phi_21461_ = _e2533;
                        break;
                    }
                    phi_21461_ = normalize((_e2533 + ((vec3<f32>((_e2532 * _e2528), (_e2532 * _e2530), -(_e2527)) * (((0.32f * _e2518) * _e2520) / _e2516)) / vec3(_e2534))));
                    break;
                }
            }
            let _e2550 = phi_21461_;
            phi_21462_ = _e2550;
            if _e2506 {
                phi_21462_ = vec3<f32>(_e2550.x, _e2550.y, -(_e2550.z));
            }
            let _e2557 = phi_21462_;
            let _e2558 = global_9;
            let _e2559 = _e2558.xyz;
            if (dot(_e2559, _e2559) < 0.000000000001f) {
                let _e2564 = normalize((cross(_e1334, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_21467_ = _e1334;
                phi_21466_ = _e2564;
                phi_21465_ = cross(_e2564, _e1334);
            } else {
                let _e2566 = normalize(_e2559);
                let _e2569 = (_e1334 - (_e2566 * _e2557.x));
                let _e2570 = length(_e2569);
                let _e2571 = _e2557.yz;
                let _e2575 = (_e2571 / vec2(max(length(_e2571), 0.000001f)));
                if (_e2570 > 0.000001f) {
                    phi_21463_ = (_e2569 / vec3(_e2570));
                } else {
                    phi_21463_ = _e1334;
                }
                let _e2580 = phi_21463_;
                let _e2581 = cross(_e2566, _e2580);
                phi_21467_ = ((_e2580 * _e2575.y) + (_e2581 * _e2575.x));
                phi_21466_ = ((_e2580 * _e2575.x) - (_e2581 * _e2575.y));
                phi_21465_ = _e2566;
            }
            let _e2591 = phi_21467_;
            let _e2593 = phi_21466_;
            let _e2595 = phi_21465_;
            let _e2602 = global_22.member_6[2u];
            let _e2603 = (1.08f - _e2602);
            let _e2604 = (_e2499 < 1f);
            phi_9347_ = _e2604;
            if _e2604 {
                let _e2606 = local_62;
                phi_9347_ = (_e2606.z > _e2603);
            }
            let _e2610 = phi_9347_;
            if _e2610 {
                let _e2612 = refract(-(vec3<f32>(dot(_e1329, _e2595), dot(_e1329, _e2593), dot(_e1329, _e2591))), _e2557, 0.74850297f);
                phi_21471_ = _e2498;
                if (_e2612.z < -0.001f) {
                    let _e2616 = local_63;
                    let _e2622 = local_65;
                    phi_21471_ = (_e2616.xy + (_e2612.xy * ((_e2603 - _e2622.z) / _e2612.z)));
                }
                let _e2629 = phi_21471_;
                let _e2632 = length(_e2629);
                let _e2633 = smoothstep((_e2502 - 0.035f), (_e2502 + 0.015f), _e2632);
                let _e2635 = global_22.member_4;
                let _e2636 = _e2635.xyz;
                let _e2637 = (_e2632 / _e2502);
                let _e2641 = atan2(_e2629.y, (_e2629.x + 0.000000001f));
                let _e2644 = vec2<f32>(cos(_e2641), sin(_e2641));
                let _e2645 = (_e2644 * 26f);
                let _e2649 = vec3<f32>(_e2645.x, _e2645.y, (_e2637 * 2.2f));
                let _e2650 = floor(_e2649);
                let _e2651 = (_e2649 - _e2650);
                let _e2655 = ((_e2651 * _e2651) * (vec3<f32>(3f, 3f, 3f) - (_e2651 * 2f)));
                let _e2657 = bitcast<vec3<u32>>(vec3<i32>(_e2650));
                let _e2666 = ((((_e2657.x * 1597334677u) ^ (_e2657.y * 3812015801u)) ^ (_e2657.z * 2798796415u)) * 1597334677u);
                let _e2675 = bitcast<vec3<u32>>(vec3<i32>((_e2650 + vec3<f32>(1f, 0f, 0f))));
                let _e2684 = ((((_e2675.x * 1597334677u) ^ (_e2675.y * 3812015801u)) ^ (_e2675.z * 2798796415u)) * 1597334677u);
                let _e2695 = bitcast<vec3<u32>>(vec3<i32>((_e2650 + vec3<f32>(0f, 1f, 0f))));
                let _e2704 = ((((_e2695.x * 1597334677u) ^ (_e2695.y * 3812015801u)) ^ (_e2695.z * 2798796415u)) * 1597334677u);
                let _e2713 = bitcast<vec3<u32>>(vec3<i32>((_e2650 + vec3<f32>(1f, 1f, 0f))));
                let _e2722 = ((((_e2713.x * 1597334677u) ^ (_e2713.y * 3812015801u)) ^ (_e2713.z * 2798796415u)) * 1597334677u);
                let _e2734 = bitcast<vec3<u32>>(vec3<i32>((_e2650 + vec3<f32>(0f, 0f, 1f))));
                let _e2743 = ((((_e2734.x * 1597334677u) ^ (_e2734.y * 3812015801u)) ^ (_e2734.z * 2798796415u)) * 1597334677u);
                let _e2752 = bitcast<vec3<u32>>(vec3<i32>((_e2650 + vec3<f32>(1f, 0f, 1f))));
                let _e2761 = ((((_e2752.x * 1597334677u) ^ (_e2752.y * 3812015801u)) ^ (_e2752.z * 2798796415u)) * 1597334677u);
                let _e2771 = bitcast<vec3<u32>>(vec3<i32>((_e2650 + vec3<f32>(0f, 1f, 1f))));
                let _e2780 = ((((_e2771.x * 1597334677u) ^ (_e2771.y * 3812015801u)) ^ (_e2771.z * 2798796415u)) * 1597334677u);
                let _e2789 = bitcast<vec3<u32>>(vec3<i32>((_e2650 + vec3<f32>(1f, 1f, 1f))));
                let _e2798 = ((((_e2789.x * 1597334677u) ^ (_e2789.y * 3812015801u)) ^ (_e2789.z * 2798796415u)) * 1597334677u);
                let _e2810 = (_e2644 * 61f);
                let _e2815 = vec3<f32>(_e2810.x, _e2810.y, ((_e2637 * 4f) + 7f));
                let _e2816 = floor(_e2815);
                let _e2817 = (_e2815 - _e2816);
                let _e2821 = ((_e2817 * _e2817) * (vec3<f32>(3f, 3f, 3f) - (_e2817 * 2f)));
                let _e2823 = bitcast<vec3<u32>>(vec3<i32>(_e2816));
                let _e2832 = ((((_e2823.x * 1597334677u) ^ (_e2823.y * 3812015801u)) ^ (_e2823.z * 2798796415u)) * 1597334677u);
                let _e2841 = bitcast<vec3<u32>>(vec3<i32>((_e2816 + vec3<f32>(1f, 0f, 0f))));
                let _e2850 = ((((_e2841.x * 1597334677u) ^ (_e2841.y * 3812015801u)) ^ (_e2841.z * 2798796415u)) * 1597334677u);
                let _e2861 = bitcast<vec3<u32>>(vec3<i32>((_e2816 + vec3<f32>(0f, 1f, 0f))));
                let _e2870 = ((((_e2861.x * 1597334677u) ^ (_e2861.y * 3812015801u)) ^ (_e2861.z * 2798796415u)) * 1597334677u);
                let _e2879 = bitcast<vec3<u32>>(vec3<i32>((_e2816 + vec3<f32>(1f, 1f, 0f))));
                let _e2888 = ((((_e2879.x * 1597334677u) ^ (_e2879.y * 3812015801u)) ^ (_e2879.z * 2798796415u)) * 1597334677u);
                let _e2900 = bitcast<vec3<u32>>(vec3<i32>((_e2816 + vec3<f32>(0f, 0f, 1f))));
                let _e2909 = ((((_e2900.x * 1597334677u) ^ (_e2900.y * 3812015801u)) ^ (_e2900.z * 2798796415u)) * 1597334677u);
                let _e2918 = bitcast<vec3<u32>>(vec3<i32>((_e2816 + vec3<f32>(1f, 0f, 1f))));
                let _e2927 = ((((_e2918.x * 1597334677u) ^ (_e2918.y * 3812015801u)) ^ (_e2918.z * 2798796415u)) * 1597334677u);
                let _e2937 = bitcast<vec3<u32>>(vec3<i32>((_e2816 + vec3<f32>(0f, 1f, 1f))));
                let _e2946 = ((((_e2937.x * 1597334677u) ^ (_e2937.y * 3812015801u)) ^ (_e2937.z * 2798796415u)) * 1597334677u);
                let _e2955 = bitcast<vec3<u32>>(vec3<i32>((_e2816 + vec3<f32>(1f, 1f, 1f))));
                let _e2964 = ((((_e2955.x * 1597334677u) ^ (_e2955.y * 3812015801u)) ^ (_e2955.z * 2798796415u)) * 1597334677u);
                let _e2977 = (_e2644 * 9f);
                let _e2982 = vec3<f32>(_e2977.x, _e2977.y, ((_e2637 * 7f) + 3f));
                let _e2983 = floor(_e2982);
                let _e2984 = (_e2982 - _e2983);
                let _e2988 = ((_e2984 * _e2984) * (vec3<f32>(3f, 3f, 3f) - (_e2984 * 2f)));
                let _e2990 = bitcast<vec3<u32>>(vec3<i32>(_e2983));
                let _e2999 = ((((_e2990.x * 1597334677u) ^ (_e2990.y * 3812015801u)) ^ (_e2990.z * 2798796415u)) * 1597334677u);
                let _e3008 = bitcast<vec3<u32>>(vec3<i32>((_e2983 + vec3<f32>(1f, 0f, 0f))));
                let _e3017 = ((((_e3008.x * 1597334677u) ^ (_e3008.y * 3812015801u)) ^ (_e3008.z * 2798796415u)) * 1597334677u);
                let _e3028 = bitcast<vec3<u32>>(vec3<i32>((_e2983 + vec3<f32>(0f, 1f, 0f))));
                let _e3037 = ((((_e3028.x * 1597334677u) ^ (_e3028.y * 3812015801u)) ^ (_e3028.z * 2798796415u)) * 1597334677u);
                let _e3046 = bitcast<vec3<u32>>(vec3<i32>((_e2983 + vec3<f32>(1f, 1f, 0f))));
                let _e3055 = ((((_e3046.x * 1597334677u) ^ (_e3046.y * 3812015801u)) ^ (_e3046.z * 2798796415u)) * 1597334677u);
                let _e3067 = bitcast<vec3<u32>>(vec3<i32>((_e2983 + vec3<f32>(0f, 0f, 1f))));
                let _e3076 = ((((_e3067.x * 1597334677u) ^ (_e3067.y * 3812015801u)) ^ (_e3067.z * 2798796415u)) * 1597334677u);
                let _e3085 = bitcast<vec3<u32>>(vec3<i32>((_e2983 + vec3<f32>(1f, 0f, 1f))));
                let _e3094 = ((((_e3085.x * 1597334677u) ^ (_e3085.y * 3812015801u)) ^ (_e3085.z * 2798796415u)) * 1597334677u);
                let _e3104 = bitcast<vec3<u32>>(vec3<i32>((_e2983 + vec3<f32>(0f, 1f, 1f))));
                let _e3113 = ((((_e3104.x * 1597334677u) ^ (_e3104.y * 3812015801u)) ^ (_e3104.z * 2798796415u)) * 1597334677u);
                let _e3122 = bitcast<vec3<u32>>(vec3<i32>((_e2983 + vec3<f32>(1f, 1f, 1f))));
                let _e3131 = ((((_e3122.x * 1597334677u) ^ (_e3122.y * 3812015801u)) ^ (_e3122.z * 2798796415u)) * 1597334677u);
                let _e3161 = global_22.member_6[0u];
                let _e3173 = global_22.member_5;
                let _e3181 = (_e2498 / vec2(max(_e2499, 0.0001f)));
                let _e3182 = (_e3181 * 6f);
                let _e3187 = vec3<f32>(_e3182.x, _e3182.y, ((_e2499 * 2.2f) + 1.7f));
                let _e3188 = floor(_e3187);
                let _e3189 = (_e3187 - _e3188);
                let _e3193 = ((_e3189 * _e3189) * (vec3<f32>(3f, 3f, 3f) - (_e3189 * 2f)));
                let _e3195 = bitcast<vec3<u32>>(vec3<i32>(_e3188));
                let _e3204 = ((((_e3195.x * 1597334677u) ^ (_e3195.y * 3812015801u)) ^ (_e3195.z * 2798796415u)) * 1597334677u);
                let _e3213 = bitcast<vec3<u32>>(vec3<i32>((_e3188 + vec3<f32>(1f, 0f, 0f))));
                let _e3222 = ((((_e3213.x * 1597334677u) ^ (_e3213.y * 3812015801u)) ^ (_e3213.z * 2798796415u)) * 1597334677u);
                let _e3233 = bitcast<vec3<u32>>(vec3<i32>((_e3188 + vec3<f32>(0f, 1f, 0f))));
                let _e3242 = ((((_e3233.x * 1597334677u) ^ (_e3233.y * 3812015801u)) ^ (_e3233.z * 2798796415u)) * 1597334677u);
                let _e3251 = bitcast<vec3<u32>>(vec3<i32>((_e3188 + vec3<f32>(1f, 1f, 0f))));
                let _e3260 = ((((_e3251.x * 1597334677u) ^ (_e3251.y * 3812015801u)) ^ (_e3251.z * 2798796415u)) * 1597334677u);
                let _e3272 = bitcast<vec3<u32>>(vec3<i32>((_e3188 + vec3<f32>(0f, 0f, 1f))));
                let _e3281 = ((((_e3272.x * 1597334677u) ^ (_e3272.y * 3812015801u)) ^ (_e3272.z * 2798796415u)) * 1597334677u);
                let _e3290 = bitcast<vec3<u32>>(vec3<i32>((_e3188 + vec3<f32>(1f, 0f, 1f))));
                let _e3299 = ((((_e3290.x * 1597334677u) ^ (_e3290.y * 3812015801u)) ^ (_e3290.z * 2798796415u)) * 1597334677u);
                let _e3309 = bitcast<vec3<u32>>(vec3<i32>((_e3188 + vec3<f32>(0f, 1f, 1f))));
                let _e3318 = ((((_e3309.x * 1597334677u) ^ (_e3309.y * 3812015801u)) ^ (_e3309.z * 2798796415u)) * 1597334677u);
                let _e3327 = bitcast<vec3<u32>>(vec3<i32>((_e3188 + vec3<f32>(1f, 1f, 1f))));
                let _e3336 = ((((_e3327.x * 1597334677u) ^ (_e3327.y * 3812015801u)) ^ (_e3327.z * 2798796415u)) * 1597334677u);
                let _e3347 = (_e3181 * 15f);
                let _e3352 = vec3<f32>(_e3347.x, _e3347.y, ((_e2499 * 5f) + 9.3f));
                let _e3353 = floor(_e3352);
                let _e3354 = (_e3352 - _e3353);
                let _e3358 = ((_e3354 * _e3354) * (vec3<f32>(3f, 3f, 3f) - (_e3354 * 2f)));
                let _e3360 = bitcast<vec3<u32>>(vec3<i32>(_e3353));
                let _e3369 = ((((_e3360.x * 1597334677u) ^ (_e3360.y * 3812015801u)) ^ (_e3360.z * 2798796415u)) * 1597334677u);
                let _e3378 = bitcast<vec3<u32>>(vec3<i32>((_e3353 + vec3<f32>(1f, 0f, 0f))));
                let _e3387 = ((((_e3378.x * 1597334677u) ^ (_e3378.y * 3812015801u)) ^ (_e3378.z * 2798796415u)) * 1597334677u);
                let _e3398 = bitcast<vec3<u32>>(vec3<i32>((_e3353 + vec3<f32>(0f, 1f, 0f))));
                let _e3407 = ((((_e3398.x * 1597334677u) ^ (_e3398.y * 3812015801u)) ^ (_e3398.z * 2798796415u)) * 1597334677u);
                let _e3416 = bitcast<vec3<u32>>(vec3<i32>((_e3353 + vec3<f32>(1f, 1f, 0f))));
                let _e3425 = ((((_e3416.x * 1597334677u) ^ (_e3416.y * 3812015801u)) ^ (_e3416.z * 2798796415u)) * 1597334677u);
                let _e3437 = bitcast<vec3<u32>>(vec3<i32>((_e3353 + vec3<f32>(0f, 0f, 1f))));
                let _e3446 = ((((_e3437.x * 1597334677u) ^ (_e3437.y * 3812015801u)) ^ (_e3437.z * 2798796415u)) * 1597334677u);
                let _e3455 = bitcast<vec3<u32>>(vec3<i32>((_e3353 + vec3<f32>(1f, 0f, 1f))));
                let _e3464 = ((((_e3455.x * 1597334677u) ^ (_e3455.y * 3812015801u)) ^ (_e3455.z * 2798796415u)) * 1597334677u);
                let _e3474 = bitcast<vec3<u32>>(vec3<i32>((_e3353 + vec3<f32>(0f, 1f, 1f))));
                let _e3483 = ((((_e3474.x * 1597334677u) ^ (_e3474.y * 3812015801u)) ^ (_e3474.z * 2798796415u)) * 1597334677u);
                let _e3492 = bitcast<vec3<u32>>(vec3<i32>((_e3353 + vec3<f32>(1f, 1f, 1f))));
                let _e3501 = ((((_e3492.x * 1597334677u) ^ (_e3492.y * 3812015801u)) ^ (_e3492.z * 2798796415u)) * 1597334677u);
                let _e3531 = global_22.member_6[1u];
                phi_21478_ = _e2633;
                phi_21476_ = (1f - _e2633);
                phi_21472_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e2636 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e2666 ^ (_e2666 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2684 ^ (_e2684 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2655.x), mix((f32(((_e2704 ^ (_e2704 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2722 ^ (_e2722 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2655.x), _e2655.y), mix(mix((f32(((_e2743 ^ (_e2743 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2761 ^ (_e2761 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2655.x), mix((f32(((_e2780 ^ (_e2780 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2798 ^ (_e2798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2655.x), _e2655.y), _e2655.z) * 0.65f) + (mix(mix(mix((f32(((_e2832 ^ (_e2832 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2850 ^ (_e2850 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2821.x), mix((f32(((_e2870 ^ (_e2870 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2888 ^ (_e2888 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2821.x), _e2821.y), mix(mix((f32(((_e2909 ^ (_e2909 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2927 ^ (_e2927 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2821.x), mix((f32(((_e2946 ^ (_e2946 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2964 ^ (_e2964 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2821.x), _e2821.y), _e2821.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e2999 ^ (_e2999 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3017 ^ (_e3017 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2988.x), mix((f32(((_e3037 ^ (_e3037 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3055 ^ (_e3055 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2988.x), _e2988.y), mix(mix((f32(((_e3076 ^ (_e3076 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3094 ^ (_e3094 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2988.x), mix((f32(((_e3113 ^ (_e3113 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3131 ^ (_e3131 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2988.x), _e2988.y), _e2988.z)))), ((_e2636 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e2637 - (_e2505 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e3161 * 0.85f) * smoothstep(0.72f, 1f, _e2637)))), vec3(smoothstep((_e2505 - 0.025f), (_e2505 + 0.025f), _e2637))), (mix((_e3173.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e2499)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e3204 ^ (_e3204 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3222 ^ (_e3222 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3193.x), mix((f32(((_e3242 ^ (_e3242 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3260 ^ (_e3260 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3193.x), _e3193.y), mix(mix((f32(((_e3281 ^ (_e3281 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3299 ^ (_e3299 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3193.x), mix((f32(((_e3318 ^ (_e3318 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3336 ^ (_e3336 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3193.x), _e3193.y), _e3193.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e3369 ^ (_e3369 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3387 ^ (_e3387 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3358.x), mix((f32(((_e3407 ^ (_e3407 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3425 ^ (_e3425 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3358.x), _e3358.y), mix(mix((f32(((_e3446 ^ (_e3446 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3464 ^ (_e3464 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3358.x), mix((f32(((_e3483 ^ (_e3483 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3501 ^ (_e3501 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3358.x), _e3358.y), _e3358.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e2499))) * smoothstep((_e2502 + 0.08f), 0.95f, _e2499)) * _e3531) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e3161))), vec3(_e2633));
            } else {
                let _e3544 = global_22.member_5;
                let _e3552 = (_e2498 / vec2(max(_e2499, 0.0001f)));
                let _e3553 = (_e3552 * 6f);
                let _e3558 = vec3<f32>(_e3553.x, _e3553.y, ((_e2499 * 2.2f) + 1.7f));
                let _e3559 = floor(_e3558);
                let _e3560 = (_e3558 - _e3559);
                let _e3564 = ((_e3560 * _e3560) * (vec3<f32>(3f, 3f, 3f) - (_e3560 * 2f)));
                let _e3566 = bitcast<vec3<u32>>(vec3<i32>(_e3559));
                let _e3575 = ((((_e3566.x * 1597334677u) ^ (_e3566.y * 3812015801u)) ^ (_e3566.z * 2798796415u)) * 1597334677u);
                let _e3584 = bitcast<vec3<u32>>(vec3<i32>((_e3559 + vec3<f32>(1f, 0f, 0f))));
                let _e3593 = ((((_e3584.x * 1597334677u) ^ (_e3584.y * 3812015801u)) ^ (_e3584.z * 2798796415u)) * 1597334677u);
                let _e3604 = bitcast<vec3<u32>>(vec3<i32>((_e3559 + vec3<f32>(0f, 1f, 0f))));
                let _e3613 = ((((_e3604.x * 1597334677u) ^ (_e3604.y * 3812015801u)) ^ (_e3604.z * 2798796415u)) * 1597334677u);
                let _e3622 = bitcast<vec3<u32>>(vec3<i32>((_e3559 + vec3<f32>(1f, 1f, 0f))));
                let _e3631 = ((((_e3622.x * 1597334677u) ^ (_e3622.y * 3812015801u)) ^ (_e3622.z * 2798796415u)) * 1597334677u);
                let _e3643 = bitcast<vec3<u32>>(vec3<i32>((_e3559 + vec3<f32>(0f, 0f, 1f))));
                let _e3652 = ((((_e3643.x * 1597334677u) ^ (_e3643.y * 3812015801u)) ^ (_e3643.z * 2798796415u)) * 1597334677u);
                let _e3661 = bitcast<vec3<u32>>(vec3<i32>((_e3559 + vec3<f32>(1f, 0f, 1f))));
                let _e3670 = ((((_e3661.x * 1597334677u) ^ (_e3661.y * 3812015801u)) ^ (_e3661.z * 2798796415u)) * 1597334677u);
                let _e3680 = bitcast<vec3<u32>>(vec3<i32>((_e3559 + vec3<f32>(0f, 1f, 1f))));
                let _e3689 = ((((_e3680.x * 1597334677u) ^ (_e3680.y * 3812015801u)) ^ (_e3680.z * 2798796415u)) * 1597334677u);
                let _e3698 = bitcast<vec3<u32>>(vec3<i32>((_e3559 + vec3<f32>(1f, 1f, 1f))));
                let _e3707 = ((((_e3698.x * 1597334677u) ^ (_e3698.y * 3812015801u)) ^ (_e3698.z * 2798796415u)) * 1597334677u);
                let _e3718 = (_e3552 * 15f);
                let _e3723 = vec3<f32>(_e3718.x, _e3718.y, ((_e2499 * 5f) + 9.3f));
                let _e3724 = floor(_e3723);
                let _e3725 = (_e3723 - _e3724);
                let _e3729 = ((_e3725 * _e3725) * (vec3<f32>(3f, 3f, 3f) - (_e3725 * 2f)));
                let _e3731 = bitcast<vec3<u32>>(vec3<i32>(_e3724));
                let _e3740 = ((((_e3731.x * 1597334677u) ^ (_e3731.y * 3812015801u)) ^ (_e3731.z * 2798796415u)) * 1597334677u);
                let _e3749 = bitcast<vec3<u32>>(vec3<i32>((_e3724 + vec3<f32>(1f, 0f, 0f))));
                let _e3758 = ((((_e3749.x * 1597334677u) ^ (_e3749.y * 3812015801u)) ^ (_e3749.z * 2798796415u)) * 1597334677u);
                let _e3769 = bitcast<vec3<u32>>(vec3<i32>((_e3724 + vec3<f32>(0f, 1f, 0f))));
                let _e3778 = ((((_e3769.x * 1597334677u) ^ (_e3769.y * 3812015801u)) ^ (_e3769.z * 2798796415u)) * 1597334677u);
                let _e3787 = bitcast<vec3<u32>>(vec3<i32>((_e3724 + vec3<f32>(1f, 1f, 0f))));
                let _e3796 = ((((_e3787.x * 1597334677u) ^ (_e3787.y * 3812015801u)) ^ (_e3787.z * 2798796415u)) * 1597334677u);
                let _e3808 = bitcast<vec3<u32>>(vec3<i32>((_e3724 + vec3<f32>(0f, 0f, 1f))));
                let _e3817 = ((((_e3808.x * 1597334677u) ^ (_e3808.y * 3812015801u)) ^ (_e3808.z * 2798796415u)) * 1597334677u);
                let _e3826 = bitcast<vec3<u32>>(vec3<i32>((_e3724 + vec3<f32>(1f, 0f, 1f))));
                let _e3835 = ((((_e3826.x * 1597334677u) ^ (_e3826.y * 3812015801u)) ^ (_e3826.z * 2798796415u)) * 1597334677u);
                let _e3845 = bitcast<vec3<u32>>(vec3<i32>((_e3724 + vec3<f32>(0f, 1f, 1f))));
                let _e3854 = ((((_e3845.x * 1597334677u) ^ (_e3845.y * 3812015801u)) ^ (_e3845.z * 2798796415u)) * 1597334677u);
                let _e3863 = bitcast<vec3<u32>>(vec3<i32>((_e3724 + vec3<f32>(1f, 1f, 1f))));
                let _e3872 = ((((_e3863.x * 1597334677u) ^ (_e3863.y * 3812015801u)) ^ (_e3863.z * 2798796415u)) * 1597334677u);
                let _e3902 = global_22.member_6[1u];
                let _e3910 = global_22.member_6[0u];
                phi_21478_ = 1f;
                phi_21476_ = 0f;
                phi_21472_ = (mix((_e3544.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e2499)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e3575 ^ (_e3575 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3593 ^ (_e3593 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3564.x), mix((f32(((_e3613 ^ (_e3613 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3631 ^ (_e3631 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3564.x), _e3564.y), mix(mix((f32(((_e3652 ^ (_e3652 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3670 ^ (_e3670 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3564.x), mix((f32(((_e3689 ^ (_e3689 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3707 ^ (_e3707 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3564.x), _e3564.y), _e3564.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e3740 ^ (_e3740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3758 ^ (_e3758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3729.x), mix((f32(((_e3778 ^ (_e3778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3796 ^ (_e3796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3729.x), _e3729.y), mix(mix((f32(((_e3817 ^ (_e3817 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3835 ^ (_e3835 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3729.x), mix((f32(((_e3854 ^ (_e3854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3872 ^ (_e3872 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3729.x), _e3729.y), _e3729.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e2499))) * smoothstep((_e2502 + 0.08f), 0.95f, _e2499)) * _e3902) * 1.4f), 0f, 0.8f))) * (1f - ((_e3910 * 0.35f) * (1f - smoothstep(_e2502, (_e2502 + 0.07f), _e2499)))));
            }
            let _e3919 = phi_21478_;
            let _e3921 = phi_21476_;
            let _e3923 = phi_21472_;
            let _e3940 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e2498.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e2498.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e2498.y))))), 0.2f, _e2506);
            let _e3941 = mix(1f, _e3940, 0.6f);
            let _e3942 = dot(_e1334, _e1323);
            let _e3959 = mix(_e1334, _e2591, vec3(_e3921));
            let _e3961 = reflect(-(_e1329), _e1334);
            let _e3964 = global.member_29[0u];
            let _e3965 = (_e3964 > 0.5f);
            if _e3965 {
                let _e3967 = global.member_29;
                let _e3974 = ((_e3967.z * _e3959.x) - (_e3967.w * _e3959.z));
                let _e3978 = ((_e3967.w * _e3959.x) + (_e3967.z * _e3959.z));
                let _e3982 = (1.092548f * _e3974);
                local_33 = array<f32, 9>(0.282095f, (0.488603f * _e3959.y), (0.488603f * _e3978), (0.488603f * _e3974), (_e3982 * _e3959.y), ((1.092548f * _e3959.y) * _e3978), (0.315392f * (((3f * _e3978) * _e3978) - 1f)), (_e3982 * _e3978), (0.546274f * ((_e3974 * _e3974) - (_e3959.y * _e3959.y))));
                phi_21481_ = vec3<f32>(0f, 0f, 0f);
                phi_21480_ = 0i;
                loop {
                    let _e3997 = phi_21481_;
                    let _e3999 = phi_21480_;
                    local_66 = _e3997;
                    if (_e3999 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4003 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e3999, 0i)), 0i);
                        let _e4006 = local_33[_e3999];
                        phi_21481_ = (_e3997 + (_e4003.xyz * _e4006));
                        phi_21480_ = (_e3999 + 1i);
                    }
                }
                let _e4011 = local_66;
                let _e4015 = global.member_29[1u];
                let _e4033 = vec2<f32>(((atan2(((_e3967.z * _e3961.x) - (_e3967.w * _e3961.z)), -(((_e3967.w * _e3961.x) + (_e3967.z * _e3961.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3961.y, -1f, 1f)) * 0.31830987f));
                let _e4035 = ((_e4033 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e4036 = floor(_e4035);
                let _e4037 = (_e4035 - _e4036);
                let _e4039 = i32(_e4036.x);
                let _e4041 = i32(_e4036.y);
                phi_21482_ = _e4039;
                if (_e4039 < 0i) {
                    phi_21482_ = (_e4039 + 512i);
                }
                let _e4045 = phi_21482_;
                phi_21483_ = _e4045;
                if (_e4045 >= 512i) {
                    phi_21483_ = (_e4045 - 512i);
                }
                let _e4049 = phi_21483_;
                let _e4050 = (_e4049 + 1i);
                let _e4052 = select(_e4050, 0i, (_e4050 == 512i));
                let _e4054 = min((_e4041 + 1i), 255i);
                let _e4055 = max(_e4041, 0i);
                let _e4057 = textureLoad(global_3, vec2<i32>(_e4049, _e4055), 0i);
                let _e4060 = textureLoad(global_3, vec2<i32>(_e4052, _e4055), 0i);
                let _e4063 = textureLoad(global_3, vec2<i32>(_e4049, _e4054), 0i);
                let _e4066 = textureLoad(global_3, vec2<i32>(_e4052, _e4054), 0i);
                let _e4069 = vec3(_e4037.x);
                let _e4076 = ((_e4033 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e4077 = floor(_e4076);
                let _e4078 = (_e4076 - _e4077);
                let _e4080 = i32(_e4077.x);
                let _e4082 = i32(_e4077.y);
                phi_21489_ = _e4080;
                if (_e4080 < 0i) {
                    phi_21489_ = (_e4080 + 256i);
                }
                let _e4086 = phi_21489_;
                phi_21490_ = _e4086;
                if (_e4086 >= 256i) {
                    phi_21490_ = (_e4086 - 256i);
                }
                let _e4090 = phi_21490_;
                let _e4091 = (_e4090 + 1i);
                let _e4093 = select(_e4091, 0i, (_e4091 == 256i));
                let _e4095 = min((_e4082 + 1i), 127i);
                let _e4096 = max(_e4082, 0i);
                let _e4099 = textureLoad(global_3, (vec2<i32>(0i, 256i) + vec2<i32>(_e4090, _e4096)), 0i);
                let _e4103 = textureLoad(global_3, (vec2<i32>(0i, 256i) + vec2<i32>(_e4093, _e4096)), 0i);
                let _e4107 = textureLoad(global_3, (vec2<i32>(0i, 256i) + vec2<i32>(_e4090, _e4095)), 0i);
                let _e4111 = textureLoad(global_3, (vec2<i32>(0i, 256i) + vec2<i32>(_e4093, _e4095)), 0i);
                let _e4114 = vec3(_e4078.x);
                phi_21503_ = (mix(mix(mix(_e4057.xyz, _e4060.xyz, _e4069), mix(_e4063.xyz, _e4066.xyz, _e4069), vec3(_e4037.y)), mix(mix(_e4099.xyz, _e4103.xyz, _e4114), mix(_e4107.xyz, _e4111.xyz, _e4114), vec3(_e4078.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e4015);
                phi_21496_ = (max(_e4011, vec3<f32>(0f, 0f, 0f)) * _e4015);
            } else {
                let _e4123 = global.member_9;
                let _e4124 = _e4123.xyz;
                let _e4126 = global.member_8;
                let _e4127 = _e4126.xyz;
                let _e4135 = global.member_8[3u];
                let _e4136 = (mix(_e4124, _e4127, vec3(((_e3959.y * 0.5f) + 0.5f))) * _e4135);
                phi_21503_ = mix((mix(_e4124, _e4127, vec3(((_e3961.y * 0.5f) + 0.5f))) * _e4135), _e4136, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_21496_ = _e4136;
            }
            let _e4145 = phi_21503_;
            let _e4147 = phi_21496_;
            let _e4150 = ((((vec3(((max(((dot(_e2591, _e1323) * 0.65f) + (_e3942 * 0.35f)), 0f) * _e3921) + (max(((_e3942 + 0.3f) * 0.7692308f), 0f) * _e3919))) * _e1759) * _e1750) * _e3941) + ((_e4147 * _e1809) * _e3940));
            let _e4152 = max(dot(_e1334, _e1329), 0.0001f);
            let _e4153 = clamp(_e3942, 0f, 1f);
            let _e4161 = clamp(dot(_e1334, _e1331), 0f, 1f);
            let _e4164 = (((_e4161 * _e4161) * -0.999976f) + 1f);
            let _e4170 = sqrt((((_e4152 * _e4152) * 0.999976f) + 0.00002401f));
            let _e4186 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1329, _e1331), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4164) * _e4164) * max(((_e4153 * _e4170) + (_e4152 * sqrt((((_e4153 * _e4153) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4153) * _e1759) * _e1750) * _e3941);
            let _e4189 = global.member_13[3u];
            phi_21529_ = _e4150;
            phi_21515_ = _e4186;
            if (_e4189 > 0.5f) {
                let _e4192 = global.member_11;
                let _e4197 = global.member_11[3u];
                let _e4199 = global_19;
                let _e4202 = global.member_12;
                let _e4207 = global.member_13;
                let _e4210 = clamp(floor((_e4199.xy * _e4202.xy)), vec2<f32>(0f, 0f), (_e4207.xy - vec2<f32>(1f, 1f)));
                let _e4215 = global.member_12[2u];
                let _e4219 = global.member_12[3u];
                let _e4224 = global.member_13[2u];
                let _e4229 = global.member_13[1u];
                let _e4235 = global.member_13[0u];
                let _e4239 = u32(((((clamp(floor(((log2(max((dot(_e4192.xyz, _e1327) + _e4197), 0.000001f)) * _e4215) + _e4219)), 0f, (_e4224 - 1f)) * _e4229) + _e4210.y) * _e4235) + _e4210.x));
                let _e4246 = global_20.member[(_e4239 >> bitcast<u32>(2i))][(_e4239 & 3u)];
                let _e4247 = (_e4246 & 65535u);
                phi_21530_ = _e4150;
                phi_21516_ = _e4186;
                phi_21512_ = _e4247;
                loop {
                    let _e4251 = phi_21530_;
                    let _e4253 = phi_21516_;
                    let _e4255 = phi_21512_;
                    local_97 = _e4251;
                    local_98 = _e4253;
                    if (_e4255 < (_e4247 + (_e4246 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4258 = (_e4255 / 3u);
                        let _e4265 = global_21.member[(_e4258 >> bitcast<u32>(2i))][(_e4258 & 3u)];
                        let _e4271 = ((_e4265 >> bitcast<u32>(((_e4255 - (_e4258 * 3u)) * 10u))) & 1023u);
                        let _e4274 = global_15.member[_e4271];
                        let _e4276 = (_e4274.xyz - _e1327);
                        let _e4277 = dot(_e4276, _e4276);
                        let _e4279 = (_e4277 * _e4274.w);
                        let _e4282 = clamp((1f - (_e4279 * _e4279)), 0f, 1f);
                        let _e4285 = (_e4276 * inverseSqrt(max(_e4277, 0.00000001f)));
                        let _e4288 = global_17.member[_e4271];
                        let _e4291 = global_18.member[_e4271];
                        let _e4299 = clamp(((dot(-(_e4285), _e4291.xyz) * _e4288.w) + _e4291.w), 0f, 1f);
                        let _e4307 = ((_e4288.xyz * ((((_e4282 * _e4282) * _e4299) * _e4299) / max(_e4277, 0.0001f))) * _e3941);
                        let _e4308 = dot(_e1334, _e4285);
                        let _e4324 = normalize((_e4285 + _e1329));
                        let _e4325 = clamp(_e4308, 0f, 1f);
                        let _e4333 = clamp(dot(_e1334, _e4324), 0f, 1f);
                        let _e4336 = (((_e4333 * _e4333) * -0.999976f) + 1f);
                        phi_21530_ = (_e4251 + (vec3(((max(((dot(_e2591, _e4285) * 0.65f) + (_e4308 * 0.35f)), 0f) * _e3921) + (max(((_e4308 + 0.3f) * 0.7692308f), 0f) * _e3919))) * _e4307));
                        phi_21516_ = (_e4253 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1329, _e4324), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4336) * _e4336) * max(((_e4325 * _e4170) + (_e4152 * sqrt((((_e4325 * _e4325) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4325) * _e4307));
                        phi_21512_ = (_e4255 + bitcast<u32>(1i));
                    }
                }
                let _e7795 = local_97;
                phi_21529_ = _e7795;
                let _e7798 = local_98;
                phi_21515_ = _e7798;
            }
            let _e4357 = phi_21529_;
            let _e4359 = phi_21515_;
            if _e3965 {
                let _e4364 = textureSample(global_5, global_6, (((vec2<f32>(_e4152, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_21513_ = _e4364.xy;
            } else {
                phi_21513_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e4152))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e4374 = phi_21513_;
            let _e4379 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e4374.x) + vec3(_e4374.y));
            let _e4383 = (_e4359 + ((_e4379 * _e4145) * mix(1f, _e3940, 0.7f)));
            phi_21713_ = _e4383;
            phi_21571_ = ((((_e3923 * _e1752) * _e4357) * (vec3<f32>(1f, 1f, 1f) - _e4379)) + _e4383);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4391 = global_22.member_3[1u];
                    let _e4394 = global_22.member_3[0u];
                    if ((_e4394 <= 0f) || (_e4391 <= 0f)) {
                        phi_20971_ = _e1319;
                        break;
                    }
                    let _e4398 = global_10;
                    let _e4399 = dpdx(_e4398);
                    let _e4400 = dpdy(_e4398);
                    let _e4404 = (max(length(_e4399), length(_e4400)) * _e4391);
                    let _e4406 = (1f - smoothstep(0.25f, 0.7f, _e4404));
                    if (_e4406 <= 0f) {
                        phi_20971_ = _e1319;
                        break;
                    }
                    let _e4408 = (_e4398 * _e4391);
                    let _e4409 = floor(_e4408);
                    let _e4410 = (_e4408 - _e4409);
                    let _e4414 = ((_e4410 * _e4410) * (vec3<f32>(3f, 3f, 3f) - (_e4410 * 2f)));
                    let _e4419 = bitcast<vec3<u32>>(vec3<i32>(_e4409));
                    let _e4428 = ((((_e4419.x * 1597334677u) ^ (_e4419.y * 3812015801u)) ^ (_e4419.z * 2798796415u)) * 1597334677u);
                    let _e4433 = f32(((_e4428 ^ (_e4428 >> bitcast<u32>(16i))) & 65535u));
                    let _e4434 = (_e4433 * 0.000015259022f);
                    let _e4437 = bitcast<vec3<u32>>(vec3<i32>((_e4409 + vec3<f32>(1f, 0f, 0f))));
                    let _e4446 = ((((_e4437.x * 1597334677u) ^ (_e4437.y * 3812015801u)) ^ (_e4437.z * 2798796415u)) * 1597334677u);
                    let _e4452 = (f32(((_e4446 ^ (_e4446 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4455 = bitcast<vec3<u32>>(vec3<i32>((_e4409 + vec3<f32>(0f, 1f, 0f))));
                    let _e4464 = ((((_e4455.x * 1597334677u) ^ (_e4455.y * 3812015801u)) ^ (_e4455.z * 2798796415u)) * 1597334677u);
                    let _e4470 = (f32(((_e4464 ^ (_e4464 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4473 = bitcast<vec3<u32>>(vec3<i32>((_e4409 + vec3<f32>(1f, 1f, 0f))));
                    let _e4482 = ((((_e4473.x * 1597334677u) ^ (_e4473.y * 3812015801u)) ^ (_e4473.z * 2798796415u)) * 1597334677u);
                    let _e4488 = (f32(((_e4482 ^ (_e4482 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4491 = bitcast<vec3<u32>>(vec3<i32>((_e4409 + vec3<f32>(0f, 0f, 1f))));
                    let _e4500 = ((((_e4491.x * 1597334677u) ^ (_e4491.y * 3812015801u)) ^ (_e4491.z * 2798796415u)) * 1597334677u);
                    let _e4506 = (f32(((_e4500 ^ (_e4500 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4509 = bitcast<vec3<u32>>(vec3<i32>((_e4409 + vec3<f32>(1f, 0f, 1f))));
                    let _e4518 = ((((_e4509.x * 1597334677u) ^ (_e4509.y * 3812015801u)) ^ (_e4509.z * 2798796415u)) * 1597334677u);
                    let _e4524 = (f32(((_e4518 ^ (_e4518 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4527 = bitcast<vec3<u32>>(vec3<i32>((_e4409 + vec3<f32>(0f, 1f, 1f))));
                    let _e4536 = ((((_e4527.x * 1597334677u) ^ (_e4527.y * 3812015801u)) ^ (_e4527.z * 2798796415u)) * 1597334677u);
                    let _e4542 = (f32(((_e4536 ^ (_e4536 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4545 = bitcast<vec3<u32>>(vec3<i32>((_e4409 + vec3<f32>(1f, 1f, 1f))));
                    let _e4554 = ((((_e4545.x * 1597334677u) ^ (_e4545.y * 3812015801u)) ^ (_e4545.z * 2798796415u)) * 1597334677u);
                    let _e4561 = (_e4452 - _e4434);
                    let _e4562 = (_e4470 - _e4434);
                    let _e4563 = (_e4506 - _e4434);
                    let _e4564 = (_e4434 - _e4452);
                    let _e4566 = ((_e4564 - _e4470) + _e4488);
                    let _e4569 = (((_e4434 - _e4470) - _e4506) + _e4542);
                    let _e4571 = ((_e4564 - _e4506) + _e4524);
                    let _e4579 = ((((((((_e4433 * -0.000015259022f) + _e4452) + _e4470) - _e4488) + _e4506) - _e4524) - _e4542) + (f32(((_e4554 ^ (_e4554 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e4589 = (_e4566 * _e4414.x);
                    let _e4592 = (_e4569 * _e4414.y);
                    let _e4595 = (_e4571 * _e4414.z);
                    let _e4599 = ((_e4579 * _e4414.x) * _e4414.y);
                    let _e4601 = (((((((_e4434 + (_e4561 * _e4414.x)) + (_e4562 * _e4414.y)) + (_e4563 * _e4414.z)) + (_e4589 * _e4414.y)) + (_e4592 * _e4414.z)) + (_e4595 * _e4414.x)) + (_e4599 * _e4414.z));
                    let _e4619 = (((_e4410 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e4410)) * vec3<f32>((((_e4561 + (_e4566 * _e4414.y)) + _e4595) + ((_e4579 * _e4414.y) * _e4414.z)), (((_e4562 + (_e4569 * _e4414.z)) + _e4589) + ((_e4579 * _e4414.z) * _e4414.x)), (((_e4563 + (_e4571 * _e4414.x)) + _e4592) + _e4599)));
                    let _e4624 = (1f - _e4601);
                    let _e4631 = ((_e4408 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e4632 = floor(_e4631);
                    let _e4633 = (_e4631 - _e4632);
                    let _e4637 = ((_e4633 * _e4633) * (vec3<f32>(3f, 3f, 3f) - (_e4633 * 2f)));
                    let _e4642 = bitcast<vec3<u32>>(vec3<i32>(_e4632));
                    let _e4651 = ((((_e4642.x * 1597334677u) ^ (_e4642.y * 3812015801u)) ^ (_e4642.z * 2798796415u)) * 1597334677u);
                    let _e4656 = f32(((_e4651 ^ (_e4651 >> bitcast<u32>(16i))) & 65535u));
                    let _e4657 = (_e4656 * 0.000015259022f);
                    let _e4660 = bitcast<vec3<u32>>(vec3<i32>((_e4632 + vec3<f32>(1f, 0f, 0f))));
                    let _e4669 = ((((_e4660.x * 1597334677u) ^ (_e4660.y * 3812015801u)) ^ (_e4660.z * 2798796415u)) * 1597334677u);
                    let _e4675 = (f32(((_e4669 ^ (_e4669 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4678 = bitcast<vec3<u32>>(vec3<i32>((_e4632 + vec3<f32>(0f, 1f, 0f))));
                    let _e4687 = ((((_e4678.x * 1597334677u) ^ (_e4678.y * 3812015801u)) ^ (_e4678.z * 2798796415u)) * 1597334677u);
                    let _e4693 = (f32(((_e4687 ^ (_e4687 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4696 = bitcast<vec3<u32>>(vec3<i32>((_e4632 + vec3<f32>(1f, 1f, 0f))));
                    let _e4705 = ((((_e4696.x * 1597334677u) ^ (_e4696.y * 3812015801u)) ^ (_e4696.z * 2798796415u)) * 1597334677u);
                    let _e4711 = (f32(((_e4705 ^ (_e4705 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4714 = bitcast<vec3<u32>>(vec3<i32>((_e4632 + vec3<f32>(0f, 0f, 1f))));
                    let _e4723 = ((((_e4714.x * 1597334677u) ^ (_e4714.y * 3812015801u)) ^ (_e4714.z * 2798796415u)) * 1597334677u);
                    let _e4729 = (f32(((_e4723 ^ (_e4723 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4732 = bitcast<vec3<u32>>(vec3<i32>((_e4632 + vec3<f32>(1f, 0f, 1f))));
                    let _e4741 = ((((_e4732.x * 1597334677u) ^ (_e4732.y * 3812015801u)) ^ (_e4732.z * 2798796415u)) * 1597334677u);
                    let _e4747 = (f32(((_e4741 ^ (_e4741 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4750 = bitcast<vec3<u32>>(vec3<i32>((_e4632 + vec3<f32>(0f, 1f, 1f))));
                    let _e4759 = ((((_e4750.x * 1597334677u) ^ (_e4750.y * 3812015801u)) ^ (_e4750.z * 2798796415u)) * 1597334677u);
                    let _e4765 = (f32(((_e4759 ^ (_e4759 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4768 = bitcast<vec3<u32>>(vec3<i32>((_e4632 + vec3<f32>(1f, 1f, 1f))));
                    let _e4777 = ((((_e4768.x * 1597334677u) ^ (_e4768.y * 3812015801u)) ^ (_e4768.z * 2798796415u)) * 1597334677u);
                    let _e4787 = (_e4657 - _e4675);
                    let _e4789 = ((_e4787 - _e4693) + _e4711);
                    let _e4792 = (((_e4657 - _e4693) - _e4729) + _e4765);
                    let _e4794 = ((_e4787 - _e4729) + _e4747);
                    let _e4802 = ((((((((_e4656 * -0.000015259022f) + _e4675) + _e4693) - _e4711) + _e4729) - _e4747) - _e4765) + (f32(((_e4777 ^ (_e4777 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e4828 = (((_e4633 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e4633)) * vec3<f32>(((((_e4675 - _e4657) + (_e4789 * _e4637.y)) + (_e4794 * _e4637.z)) + ((_e4802 * _e4637.y) * _e4637.z)), ((((_e4693 - _e4657) + (_e4792 * _e4637.z)) + (_e4789 * _e4637.x)) + ((_e4802 * _e4637.z) * _e4637.x)), ((((_e4729 - _e4657) + (_e4794 * _e4637.x)) + (_e4792 * _e4637.y)) + ((_e4802 * _e4637.x) * _e4637.y))));
                    let _e4842 = (((vec4<f32>(_e4601, _e4619.x, _e4619.y, _e4619.z).yzw * (((4f * _e4624) * _e4624) * _e4624)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e4828.x, _e4828.y, _e4828.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e4404 * 2.9f))))) * ((0.25f * _e4394) * _e4406));
                    let _e4845 = dpdx(_e1327);
                    let _e4846 = dpdy(_e1327);
                    let _e4847 = cross(_e4846, _e1319);
                    let _e4849 = dot(_e4845, _e4847);
                    let _e4850 = abs(_e4849);
                    if (_e4850 < 0.00000000000000000001f) {
                        phi_20971_ = _e1319;
                        break;
                    }
                    phi_20971_ = normalize(((_e1319 * _e4850) - (((_e4847 * dot(_e4842, _e4399)) + (cross(_e1319, _e4845) * dot(_e4842, _e4400))) * sign(_e4849))));
                    break;
                }
            }
            let _e4861 = phi_20971_;
            let _e4863 = max(dot(_e4861, _e1329), 0.0001f);
            let _e4867 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e1752, vec3(_e2490));
            let _e4870 = global_22.member[3u];
            let _e4872 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e4870), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e4873 = (_e4870 > 0f);
            phi_13232_ = _e4873;
            if _e4873 {
                let _e4876 = global_22.member_1[0u];
                phi_13232_ = (_e4876 > 0f);
            }
            let _e4879 = phi_13232_;
            let _e4882 = global_22.member_1[3u];
            let _e4884 = (_e4879 && (_e4882 <= 0.5f));
            if _e4879 {
                let _e4887 = global_22.member_1[1u];
                phi_20972_ = _e4887;
            } else {
                phi_20972_ = 0f;
            }
            let _e4889 = phi_20972_;
            let _e4890 = (_e4889 > 0f);
            phi_20973_ = 0f;
            if (_e4884 || _e4890) {
                let _e4892 = fwidth(_e1334);
                let _e4894 = fwidth(_e1327);
                phi_20973_ = clamp((length(_e4892) / max(length(_e4894), 0.0000001f)), 0f, 400f);
            }
            let _e4900 = phi_20973_;
            let _e4901 = max(_e4900, 2f);
            if _e4884 {
                let _e4903 = global_22.member;
                let _e4907 = global_22.member_1[0u];
                phi_20974_ = 0i;
                loop {
                    let _e4912 = phi_20974_;
                    if (_e4912 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4916 = (((_e4903.xyz * (_e4907 * 0.5f)) * _e4900) * select(1.72f, 0.52f, (_e4912 == 0i)));
                        let _e4917 = (_e4916 * 1.3556262f);
                        local_3[_e4912] = cos(_e4917);
                        local_2[_e4912] = sin(_e4917);
                        let _e4922 = (_e4916 * 2.85697f);
                        local_1[_e4912] = cos(_e4922);
                        local[_e4912] = sin(_e4922);
                        phi_20974_ = (_e4912 + 1i);
                    }
                }
            }
            if _e4884 {
                phi_20980_ = normalize(mix(_e4861, _e1334, vec3(_e4872.x)));
            } else {
                phi_20980_ = _e4861;
            }
            let _e4933 = phi_20980_;
            if _e4884 {
                phi_20982_ = normalize(mix(_e4861, _e1334, vec3((_e4872.y * 0.6f))));
            } else {
                phi_20982_ = _e4861;
            }
            let _e4940 = phi_20982_;
            if _e4884 {
                phi_20984_ = normalize(mix(_e4861, _e1334, vec3((_e4872.z * 0.4f))));
            } else {
                phi_20984_ = _e4861;
            }
            let _e4947 = phi_20984_;
            let _e4949 = dot(_e4940, _e1323);
            let _e4951 = vec3<f32>(dot(_e4933, _e1323), _e4949, dot(_e4947, _e1323));
            if _e4884 {
                let _e4952 = clamp(_e4951, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e4956 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e4952 * _e4952)), vec3<f32>(0f, 0f, 0f)));
                phi_20986_ = vec3<f32>(0f, 0f, 0f);
                phi_20985_ = 0i;
                loop {
                    let _e4958 = phi_20986_;
                    let _e4960 = phi_20985_;
                    local_67 = _e4958;
                    if (_e4960 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4965 = local_3[_e4960];
                        let _e4968 = local_2[_e4960];
                        let _e4972 = local_3[_e4960];
                        let _e4974 = local_2[_e4960];
                        let _e4982 = local_1[_e4960];
                        let _e4985 = local[_e4960];
                        let _e4989 = local_1[_e4960];
                        let _e4991 = local[_e4960];
                        phi_20986_ = (_e4958 + ((((max(_e4952, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e4952 * _e4965) - (_e4956 * _e4968)), vec3<f32>(0f, 0f, 0f)) + max(((_e4952 * _e4972) + (_e4956 * _e4974)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e4952 * _e4982) - (_e4956 * _e4985)), vec3<f32>(0f, 0f, 0f)) + max(((_e4952 * _e4989) + (_e4956 * _e4991)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e4960 == 0i))));
                        phi_20985_ = (_e4960 + 1i);
                    }
                }
                let _e5005 = local_67;
                phi_20987_ = mix(max(_e4951, vec3<f32>(0f, 0f, 0f)), _e5005, _e4872);
            } else {
                phi_20987_ = vec3(max(_e4949, 0f));
            }
            let _e5010 = phi_20987_;
            let _e5012 = ((_e5010 * _e1759) * _e1750);
            switch bitcast<i32>(0u) {
                default: {
                    let _e5015 = clamp(dot(_e4861, _e1323), 0f, 1f);
                    if (_e5015 <= 0f) {
                        phi_20994_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e5018 = clamp(dot(_e4861, _e1331), 0f, 1f);
                    let _e5028 = global_22.member_2[0u];
                    let _e5030 = clamp((_e2492 * _e5028), 0.045f, 1f);
                    let _e5031 = (_e5030 * _e5030);
                    let _e5032 = (_e5031 * _e5031);
                    let _e5033 = (_e5018 * _e5018);
                    let _e5036 = ((_e5033 * (_e5032 - 1f)) + 1f);
                    let _e5040 = (_e4863 * _e4863);
                    let _e5041 = (1f - _e5032);
                    let _e5046 = (_e5015 * _e5015);
                    let _e5054 = ((_e5032 / ((3.1415927f * _e5036) * _e5036)) * (0.5f / max(((_e5015 * sqrt(((_e5040 * _e5041) + _e5032))) + (_e4863 * sqrt(((_e5046 * _e5041) + _e5032)))), 0.00001f)));
                    let _e5057 = global_22.member_2[3u];
                    phi_20993_ = _e5054;
                    if (_e5057 > 0.5f) {
                        let _e5061 = global_22.member_2[1u];
                        let _e5063 = clamp((_e2492 * _e5061), 0.045f, 1f);
                        let _e5064 = (_e5063 * _e5063);
                        let _e5065 = (_e5064 * _e5064);
                        let _e5068 = ((_e5033 * (_e5065 - 1f)) + 1f);
                        let _e5072 = (1f - _e5065);
                        let _e5087 = global_22.member_2[2u];
                        phi_20993_ = mix(_e5054, ((_e5065 / ((3.1415927f * _e5068) * _e5068)) * (0.5f / max(((_e5015 * sqrt(((_e5040 * _e5072) + _e5065))) + (_e4863 * sqrt(((_e5046 * _e5072) + _e5065)))), 0.00001f))), _e5087);
                    }
                    let _e5090 = phi_20993_;
                    phi_20994_ = ((_e4867 + ((vec3<f32>(1f, 1f, 1f) - _e4867) * pow((1f - clamp(dot(_e1329, _e1331), 0f, 1f)), 5f))) * ((_e5090 * 3.1415927f) * _e5015));
                    break;
                }
            }
            let _e5095 = phi_20994_;
            let _e5097 = ((_e5095 * _e1759) * _e1750);
            phi_13361_ = _e4890;
            if _e4890 {
                phi_13361_ = (dot(_e1334, _e1323) < 0.35f);
            }
            let _e5101 = phi_13361_;
            phi_13367_ = _e5101;
            if _e5101 {
                phi_13367_ = (_e1758 > 0f);
            }
            let _e5104 = phi_13367_;
            phi_21144_ = _e5012;
            if _e5104 {
                if _e1337 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e5108 = global.member_21[0u];
                            let _e5109 = i32(_e5108);
                            if ((_e1340 < 0.5f) || (_e5109 == 0i)) {
                                let _e5116 = global_22.member_1[1u];
                                let _e5119 = ((1200f / _e4901) / (0.6f + (6f * _e5116)));
                                let _e5121 = (-(_e5119) * _e5119);
                                phi_21053_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5121 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5121 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5121 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5121 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5121 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5121 * 0.13495277f))));
                                break;
                            }
                            let _e5146 = global.member_20;
                            let _e5151 = global.member_20[3u];
                            let _e5152 = (dot(_e5146.xyz, _e1327) + _e5151);
                            phi_20999_ = 0i;
                            loop {
                                let _e5154 = phi_20999_;
                                local_68 = _e5154;
                                local_69 = _e5154;
                                local_70 = _e5154;
                                local_71 = _e5154;
                                local_72 = _e5154;
                                local_73 = _e5154;
                                local_76 = _e5154;
                                local_77 = _e5154;
                                local_78 = _e5154;
                                let _e5156 = (_e5154 < (_e5109 - 1i));
                                phi_15054_ = _e5156;
                                if _e5156 {
                                    let _e5159 = global.member_16[_e5154];
                                    phi_15054_ = (_e5152 > _e5159);
                                }
                                let _e5162 = phi_15054_;
                                if _e5162 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_20999_ = (_e5154 + 1i);
                                }
                            }
                            let _e5166 = local_68;
                            let _e5168 = global.member_16[_e5166];
                            if (_e5152 > _e5168) {
                                let _e5173 = global_22.member_1[1u];
                                let _e5176 = ((1200f / _e4901) / (0.6f + (6f * _e5173)));
                                let _e5178 = (-(_e5176) * _e5176);
                                phi_21053_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5178 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5178 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5178 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5178 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5178 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5178 * 0.13495277f))));
                                break;
                            }
                            let _e5204 = local_69;
                            let _e5206 = global.member_18[_e5204];
                            let _e5210 = (_e1327 - (_e1334 * max((_e5206 * 2f), 0.004f)));
                            let _e5212 = (_e5210 + (_e1323 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e5216 = local_70;
                                    let _e5218 = global.member_14[_e5216];
                                    let _e5223 = (_e5218 * vec4<f32>(_e5212.x, _e5212.y, _e5212.z, 1f));
                                    let _e5225 = (_e5223.x < 0f);
                                    phi_15241_ = _e5225;
                                    local_75 = _e5218;
                                    if !(_e5225) {
                                        phi_15241_ = (_e5223.x > 1f);
                                    }
                                    let _e5229 = phi_15241_;
                                    phi_15248_ = _e5229;
                                    if !(_e5229) {
                                        phi_15248_ = (_e5223.y < 0f);
                                    }
                                    let _e5234 = phi_15248_;
                                    phi_15255_ = _e5234;
                                    if !(_e5234) {
                                        phi_15255_ = (_e5223.y > 1f);
                                    }
                                    let _e5239 = phi_15255_;
                                    if _e5239 {
                                        phi_21012_ = 1f;
                                        break;
                                    }
                                    let _e5241 = local_71;
                                    let _e5245 = local_72;
                                    let _e5251 = global.member_23;
                                    let _e5252 = _e5251.xy;
                                    let _e5253 = (vec2<f32>(f32((_e5241 & 1i)), f32((_e5245 >> bitcast<u32>(1i)))) * _e5252);
                                    let _e5258 = local_73;
                                    let _e5260 = global.member_19[_e5258];
                                    let _e5261 = (min(_e5223.z, 1f) - _e5260);
                                    let _e5264 = global.member_22;
                                    let _e5265 = _e5264.xy;
                                    let _e5266 = (_e5265 * 0.5f);
                                    let _e5268 = (_e5253 + (_e5223.xy * _e5252));
                                    let _e5269 = (_e5253 + _e5266);
                                    let _e5271 = ((_e5253 + _e5252) - _e5266);
                                    let _e5276 = vec4<f32>(_e5269.x, _e5269.y, _e5271.x, _e5271.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5280 = global.member_22[2u];
                                            let _e5281 = i32(_e5280);
                                            if (_e5281 <= 0i) {
                                                let _e5285 = clamp(_e5268, _e5276.xy, _e5276.zw);
                                                let _e5290 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5285.x, _e5285.y, _e5261).xy, _e5261);
                                                phi_21011_ = _e5290;
                                                break;
                                            }
                                            let _e5292 = ((_e5268 / _e5265) + vec2<f32>(0.5f, 0.5f));
                                            let _e5293 = floor(_e5292);
                                            let _e5294 = (_e5292 - _e5293);
                                            let _e5296 = (_e5281 == 1i);
                                            if _e5296 {
                                                let _e5297 = (_e5294 * 2f);
                                                local_29[0i] = (vec2<f32>(3f, 3f) - _e5297);
                                                local_29[1i] = (vec2<f32>(1f, 1f) + _e5297);
                                                let _e5303 = local_29[0i];
                                                local_30[0i] = (((vec2<f32>(2f, 2f) - _e5294) / _e5303) - vec2<f32>(1f, 1f));
                                                let _e5307 = local_29[1i];
                                                local_30[1i] = ((_e5294 / _e5307) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e5311 = (_e5294 * 3f);
                                                local_29[0i] = (vec2<f32>(4f, 4f) - _e5311);
                                                local_29[1i] = vec2<f32>(7f, 7f);
                                                local_29[2i] = (vec2<f32>(1f, 1f) + _e5311);
                                                let _e5319 = local_29[0i];
                                                local_30[0i] = (((vec2<f32>(3f, 3f) - (_e5294 * 2f)) / _e5319) - vec2<f32>(2f, 2f));
                                                let _e5324 = local_29[1i];
                                                local_30[1i] = ((vec2<f32>(3f, 3f) + _e5294) / _e5324);
                                                let _e5327 = local_29[2i];
                                                local_30[2i] = ((_e5294 / _e5327) + vec2<f32>(2f, 2f));
                                            }
                                            let _e5332 = select(3i, 2i, _e5296);
                                            phi_21004_ = 0f;
                                            phi_21001_ = 0i;
                                            loop {
                                                let _e5334 = phi_21004_;
                                                let _e5336 = phi_21001_;
                                                local_74 = _e5334;
                                                if (_e5336 < _e5332) {
                                                    phi_21010_ = _e5334;
                                                    phi_21007_ = 0i;
                                                    loop {
                                                        let _e5339 = phi_21010_;
                                                        let _e5341 = phi_21007_;
                                                        local_99 = _e5339;
                                                        if (_e5341 < _e5332) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5345 = local_30[_e5341][0u];
                                                            let _e5348 = local_30[_e5336][1u];
                                                            let _e5354 = clamp((_e5265 * ((_e5293 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5345, _e5348))), _e5276.xy, _e5276.zw);
                                                            let _e5357 = local_29[_e5341][0u];
                                                            let _e5360 = local_29[_e5336][1u];
                                                            let _e5366 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5354.x, _e5354.y, _e5261).xy, _e5261);
                                                            phi_21010_ = (_e5339 + ((_e5357 * _e5360) * _e5366));
                                                            phi_21007_ = (_e5341 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7829 = local_99;
                                                    phi_21004_ = _e7829;
                                                    phi_21001_ = (_e5336 + 1i);
                                                }
                                            }
                                            let _e5372 = local_74;
                                            phi_21011_ = (_e5372 * select(0.0069444445f, 0.0625f, _e5296));
                                            break;
                                        }
                                    }
                                    let _e5375 = phi_21011_;
                                    phi_21012_ = _e5375;
                                    break;
                                }
                            }
                            let _e5377 = phi_21012_;
                            if (_e5377 <= 0f) {
                                phi_21053_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_21015_ = vec3<f32>(1f, 1f, 1f);
                            phi_21014_ = vec3<f32>(0f, 0f, 0f);
                            phi_21013_ = 0i;
                            loop {
                                let _e5380 = phi_21015_;
                                let _e5382 = phi_21014_;
                                let _e5384 = phi_21013_;
                                local_103 = _e5382;
                                if (_e5384 < 4i) {
                                    local_31 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e5387 = local_31[_e5384];
                                    let _e5391 = global_22.member_1[1u];
                                    let _e5394 = ((_e5387 * 1000f) / (0.6f + (6f * _e5391)));
                                    let _e5396 = (-(_e5394) * _e5394);
                                    let _e5419 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5396 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5396 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5396 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5396 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5396 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5396 * 0.13495277f))));
                                    local_32 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e5422 = local_32[_e5384];
                                    let _e5424 = (_e5210 + (_e1323 * _e5422));
                                    local_100 = _e5419;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5431 = local_75;
                                            let _e5432 = (_e5431 * vec4<f32>(_e5424.x, _e5424.y, _e5424.z, 1f));
                                            let _e5434 = (_e5432.x < 0f);
                                            phi_15573_ = _e5434;
                                            if !(_e5434) {
                                                phi_15573_ = (_e5432.x > 1f);
                                            }
                                            let _e5438 = phi_15573_;
                                            phi_15580_ = _e5438;
                                            if !(_e5438) {
                                                phi_15580_ = (_e5432.y < 0f);
                                            }
                                            let _e5443 = phi_15580_;
                                            phi_15587_ = _e5443;
                                            if !(_e5443) {
                                                phi_15587_ = (_e5432.y > 1f);
                                            }
                                            let _e5448 = phi_15587_;
                                            if _e5448 {
                                                phi_21036_ = 1f;
                                                break;
                                            }
                                            let _e5450 = local_76;
                                            let _e5454 = local_77;
                                            let _e5460 = global.member_23;
                                            let _e5461 = _e5460.xy;
                                            let _e5462 = (vec2<f32>(f32((_e5450 & 1i)), f32((_e5454 >> bitcast<u32>(1i)))) * _e5461);
                                            let _e5467 = local_78;
                                            let _e5469 = global.member_19[_e5467];
                                            let _e5470 = (min(_e5432.z, 1f) - _e5469);
                                            let _e5473 = global.member_22;
                                            let _e5474 = _e5473.xy;
                                            let _e5475 = (_e5474 * 0.5f);
                                            let _e5477 = (_e5462 + (_e5432.xy * _e5461));
                                            let _e5478 = (_e5462 + _e5475);
                                            let _e5480 = ((_e5462 + _e5461) - _e5475);
                                            let _e5485 = vec4<f32>(_e5478.x, _e5478.y, _e5480.x, _e5480.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e5489 = global.member_22[2u];
                                                    let _e5490 = i32(_e5489);
                                                    if (_e5490 <= 0i) {
                                                        let _e5494 = clamp(_e5477, _e5485.xy, _e5485.zw);
                                                        let _e5499 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5494.x, _e5494.y, _e5470).xy, _e5470);
                                                        phi_21035_ = _e5499;
                                                        break;
                                                    }
                                                    let _e5501 = ((_e5477 / _e5474) + vec2<f32>(0.5f, 0.5f));
                                                    let _e5502 = floor(_e5501);
                                                    let _e5503 = (_e5501 - _e5502);
                                                    let _e5505 = (_e5490 == 1i);
                                                    if _e5505 {
                                                        let _e5506 = (_e5503 * 2f);
                                                        local_27[0i] = (vec2<f32>(3f, 3f) - _e5506);
                                                        local_27[1i] = (vec2<f32>(1f, 1f) + _e5506);
                                                        let _e5512 = local_27[0i];
                                                        local_28[0i] = (((vec2<f32>(2f, 2f) - _e5503) / _e5512) - vec2<f32>(1f, 1f));
                                                        let _e5516 = local_27[1i];
                                                        local_28[1i] = ((_e5503 / _e5516) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e5520 = (_e5503 * 3f);
                                                        local_27[0i] = (vec2<f32>(4f, 4f) - _e5520);
                                                        local_27[1i] = vec2<f32>(7f, 7f);
                                                        local_27[2i] = (vec2<f32>(1f, 1f) + _e5520);
                                                        let _e5528 = local_27[0i];
                                                        local_28[0i] = (((vec2<f32>(3f, 3f) - (_e5503 * 2f)) / _e5528) - vec2<f32>(2f, 2f));
                                                        let _e5533 = local_27[1i];
                                                        local_28[1i] = ((vec2<f32>(3f, 3f) + _e5503) / _e5533);
                                                        let _e5536 = local_27[2i];
                                                        local_28[2i] = ((_e5503 / _e5536) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e5541 = select(3i, 2i, _e5505);
                                                    phi_21028_ = 0f;
                                                    phi_21025_ = 0i;
                                                    loop {
                                                        let _e5543 = phi_21028_;
                                                        let _e5545 = phi_21025_;
                                                        local_79 = _e5543;
                                                        if (_e5545 < _e5541) {
                                                            phi_21034_ = _e5543;
                                                            phi_21031_ = 0i;
                                                            loop {
                                                                let _e5548 = phi_21034_;
                                                                let _e5550 = phi_21031_;
                                                                local_102 = _e5548;
                                                                if (_e5550 < _e5541) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e5554 = local_28[_e5550][0u];
                                                                    let _e5557 = local_28[_e5545][1u];
                                                                    let _e5563 = clamp((_e5474 * ((_e5502 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5554, _e5557))), _e5485.xy, _e5485.zw);
                                                                    let _e5566 = local_27[_e5550][0u];
                                                                    let _e5569 = local_27[_e5545][1u];
                                                                    let _e5575 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5563.x, _e5563.y, _e5470).xy, _e5470);
                                                                    phi_21034_ = (_e5548 + ((_e5566 * _e5569) * _e5575));
                                                                    phi_21031_ = (_e5550 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e7852 = local_102;
                                                            phi_21028_ = _e7852;
                                                            phi_21025_ = (_e5545 + 1i);
                                                        }
                                                    }
                                                    let _e5581 = local_79;
                                                    phi_21035_ = (_e5581 * select(0.0069444445f, 0.0625f, _e5505));
                                                    break;
                                                }
                                            }
                                            let _e5584 = phi_21035_;
                                            phi_21036_ = _e5584;
                                            break;
                                        }
                                    }
                                    let _e5586 = phi_21036_;
                                    local_101 = (_e5382 + ((_e5380 - _e5419) * _e5586));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7838 = local_100;
                                    phi_21015_ = _e7838;
                                    let _e7841 = local_101;
                                    phi_21014_ = _e7841;
                                    phi_21013_ = (_e5384 + 1i);
                                }
                            }
                            let _e7861 = local_103;
                            phi_21053_ = _e7861;
                            break;
                        }
                    }
                    let _e5591 = phi_21053_;
                    phi_21054_ = _e5591;
                } else {
                    let _e5595 = global_22.member_1[1u];
                    let _e5598 = ((1200f / _e4901) / (0.6f + (6f * _e5595)));
                    let _e5600 = (-(_e5598) * _e5598);
                    phi_21054_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5600 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5600 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5600 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5600 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5600 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5600 * 0.13495277f))));
                }
                let _e5625 = phi_21054_;
                phi_21144_ = (_e5012 + ((_e5625 * _e1759) * ((clamp((0.3f - dot(_e1334, _e1323)), 0f, 1f) * _e4889) * 2f)));
            }
            let _e5635 = phi_21144_;
            let _e5638 = global.member_13[3u];
            phi_21155_ = _e5097;
            phi_21143_ = _e5635;
            if (_e5638 > 0.5f) {
                let _e5641 = global.member_11;
                let _e5646 = global.member_11[3u];
                let _e5648 = global_19;
                let _e5651 = global.member_12;
                let _e5656 = global.member_13;
                let _e5659 = clamp(floor((_e5648.xy * _e5651.xy)), vec2<f32>(0f, 0f), (_e5656.xy - vec2<f32>(1f, 1f)));
                let _e5664 = global.member_12[2u];
                let _e5668 = global.member_12[3u];
                let _e5673 = global.member_13[2u];
                let _e5678 = global.member_13[1u];
                let _e5684 = global.member_13[0u];
                let _e5688 = u32(((((clamp(floor(((log2(max((dot(_e5641.xyz, _e1327) + _e5646), 0.000001f)) * _e5664) + _e5668)), 0f, (_e5673 - 1f)) * _e5678) + _e5659.y) * _e5684) + _e5659.x));
                let _e5695 = global_20.member[(_e5688 >> bitcast<u32>(2i))][(_e5688 & 3u)];
                let _e5696 = (_e5695 & 65535u);
                phi_21180_ = _e5097;
                phi_21145_ = _e5635;
                phi_21080_ = _e5696;
                loop {
                    let _e5700 = phi_21180_;
                    let _e5702 = phi_21145_;
                    let _e5704 = phi_21080_;
                    local_115 = _e5700;
                    local_116 = _e5702;
                    if (_e5704 < (_e5696 + (_e5695 >> bitcast<u32>(16i)))) {
                        let _e5707 = (_e5704 / 3u);
                        let _e5714 = global_21.member[(_e5707 >> bitcast<u32>(2i))][(_e5707 & 3u)];
                        let _e5720 = ((_e5714 >> bitcast<u32>(((_e5704 - (_e5707 * 3u)) * 10u))) & 1023u);
                        let _e5723 = global_15.member[_e5720];
                        let _e5725 = (_e5723.xyz - _e1327);
                        let _e5726 = dot(_e5725, _e5725);
                        let _e5728 = (_e5726 * _e5723.w);
                        let _e5731 = clamp((1f - (_e5728 * _e5728)), 0f, 1f);
                        let _e5734 = (_e5725 * inverseSqrt(max(_e5726, 0.00000001f)));
                        let _e5737 = global_17.member[_e5720];
                        let _e5740 = global_18.member[_e5720];
                        let _e5748 = clamp(((dot(-(_e5734), _e5740.xyz) * _e5737.w) + _e5740.w), 0f, 1f);
                        let _e5755 = (_e5737.xyz * ((((_e5731 * _e5731) * _e5748) * _e5748) / max(_e5726, 0.0001f)));
                        if _e1337 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e5759 = global.member_21[2u];
                                    let _e5760 = u32(_e5759);
                                    if (_e5720 < _e5760) {
                                        let _e5764 = global.member_26[_e5720];
                                        let _e5767 = global.member_15[_e5720];
                                        let _e5776 = (_e5764.z * max((_e5767 * vec4<f32>(_e1327.x, _e1327.y, _e1327.z, 1f)).w, 0f));
                                        let _e5779 = global.member_25[0u];
                                        let _e5785 = global.member_25[1u];
                                        let _e5788 = ((_e1327 + (_e1334 * (_e5776 * _e5779))) + (_e5734 * (_e5776 * _e5785)));
                                        let _e5793 = (_e5767 * vec4<f32>(_e5788.x, _e5788.y, _e5788.z, 1f));
                                        if (_e5793.w <= 0f) {
                                            phi_21207_ = 1f;
                                            break;
                                        }
                                        let _e5798 = (_e5793.xyz / vec3(_e5793.w));
                                        let _e5800 = (_e5798.x < 0f);
                                        phi_16127_ = _e5800;
                                        if !(_e5800) {
                                            phi_16127_ = (_e5798.x > 1f);
                                        }
                                        let _e5804 = phi_16127_;
                                        phi_16134_ = _e5804;
                                        if !(_e5804) {
                                            phi_16134_ = (_e5798.y < 0f);
                                        }
                                        let _e5809 = phi_16134_;
                                        phi_16141_ = _e5809;
                                        if !(_e5809) {
                                            phi_16141_ = (_e5798.y > 1f);
                                        }
                                        let _e5814 = phi_16141_;
                                        phi_16148_ = _e5814;
                                        if !(_e5814) {
                                            phi_16148_ = (_e5798.z > 1f);
                                        }
                                        let _e5819 = phi_16148_;
                                        if _e5819 {
                                            phi_21207_ = 1f;
                                            break;
                                        }
                                        let _e5822 = _e5764.xy;
                                        let _e5824 = global.member_23;
                                        let _e5825 = _e5824.zw;
                                        let _e5827 = global.member_22;
                                        let _e5828 = _e5827.xy;
                                        let _e5829 = (_e5828 * 0.5f);
                                        let _e5831 = (_e5822 + (_e5798.xy * _e5825));
                                        let _e5832 = (_e5822 + _e5829);
                                        let _e5834 = ((_e5822 + _e5825) - _e5829);
                                        let _e5839 = vec4<f32>(_e5832.x, _e5832.y, _e5834.x, _e5834.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5843 = global.member_22[2u];
                                                let _e5844 = i32(_e5843);
                                                if (_e5844 <= 0i) {
                                                    let _e5848 = clamp(_e5831, _e5839.xy, _e5839.zw);
                                                    let _e5853 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5848.x, _e5848.y, _e5798.z).xy, _e5798.z);
                                                    phi_21206_ = _e5853;
                                                    break;
                                                }
                                                let _e5855 = ((_e5831 / _e5828) + vec2<f32>(0.5f, 0.5f));
                                                let _e5856 = floor(_e5855);
                                                let _e5857 = (_e5855 - _e5856);
                                                let _e5859 = (_e5844 == 1i);
                                                if _e5859 {
                                                    let _e5860 = (_e5857 * 2f);
                                                    local_23[0i] = (vec2<f32>(3f, 3f) - _e5860);
                                                    local_23[1i] = (vec2<f32>(1f, 1f) + _e5860);
                                                    let _e5866 = local_23[0i];
                                                    local_24[0i] = (((vec2<f32>(2f, 2f) - _e5857) / _e5866) - vec2<f32>(1f, 1f));
                                                    let _e5870 = local_23[1i];
                                                    local_24[1i] = ((_e5857 / _e5870) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e5874 = (_e5857 * 3f);
                                                    local_23[0i] = (vec2<f32>(4f, 4f) - _e5874);
                                                    local_23[1i] = vec2<f32>(7f, 7f);
                                                    local_23[2i] = (vec2<f32>(1f, 1f) + _e5874);
                                                    let _e5882 = local_23[0i];
                                                    local_24[0i] = (((vec2<f32>(3f, 3f) - (_e5857 * 2f)) / _e5882) - vec2<f32>(2f, 2f));
                                                    let _e5887 = local_23[1i];
                                                    local_24[1i] = ((vec2<f32>(3f, 3f) + _e5857) / _e5887);
                                                    let _e5890 = local_23[2i];
                                                    local_24[2i] = ((_e5857 / _e5890) + vec2<f32>(2f, 2f));
                                                }
                                                let _e5895 = select(3i, 2i, _e5859);
                                                phi_21199_ = 0f;
                                                phi_21196_ = 0i;
                                                loop {
                                                    let _e5897 = phi_21199_;
                                                    let _e5899 = phi_21196_;
                                                    local_80 = _e5897;
                                                    if (_e5899 < _e5895) {
                                                        phi_21205_ = _e5897;
                                                        phi_21202_ = 0i;
                                                        loop {
                                                            let _e5902 = phi_21205_;
                                                            let _e5904 = phi_21202_;
                                                            local_106 = _e5902;
                                                            if (_e5904 < _e5895) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e5908 = local_24[_e5904][0u];
                                                                let _e5911 = local_24[_e5899][1u];
                                                                let _e5917 = clamp((_e5828 * ((_e5856 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5908, _e5911))), _e5839.xy, _e5839.zw);
                                                                let _e5920 = local_23[_e5904][0u];
                                                                let _e5923 = local_23[_e5899][1u];
                                                                let _e5929 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5917.x, _e5917.y, _e5798.z).xy, _e5798.z);
                                                                phi_21205_ = (_e5902 + ((_e5920 * _e5923) * _e5929));
                                                                phi_21202_ = (_e5904 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7877 = local_106;
                                                        phi_21199_ = _e7877;
                                                        phi_21196_ = (_e5899 + 1i);
                                                    }
                                                }
                                                let _e5935 = local_80;
                                                phi_21206_ = (_e5935 * select(0.0069444445f, 0.0625f, _e5859));
                                                break;
                                            }
                                        }
                                        let _e5938 = phi_21206_;
                                        phi_21207_ = _e5938;
                                        break;
                                    }
                                    let _e5939 = (_e5720 - _e5760);
                                    let _e5942 = global.member_21[3u];
                                    if (_e5939 >= u32(_e5942)) {
                                        phi_21207_ = 1f;
                                        break;
                                    }
                                    let _e5947 = global.member_27[_e5939];
                                    let _e5950 = global.member_28[_e5939];
                                    let _e5952 = _e5947.xyz;
                                    let _e5955 = (_e5947.w * length((_e1327 - _e5952)));
                                    let _e5958 = global.member_25[0u];
                                    let _e5964 = global.member_25[1u];
                                    let _e5968 = (((_e1327 + (_e1334 * (_e5955 * _e5958))) + (_e5734 * (_e5955 * _e5964))) - _e5952);
                                    let _e5969 = abs(_e5968);
                                    let _e5972 = (_e5969.x >= _e5969.y);
                                    phi_16218_ = _e5972;
                                    if _e5972 {
                                        phi_16218_ = (_e5969.x >= _e5969.z);
                                    }
                                    let _e5976 = phi_16218_;
                                    if _e5976 {
                                        phi_21183_ = select(1i, 0i, (_e5968.x > 0f));
                                        phi_21181_ = _e5969.x;
                                    } else {
                                        let _e5981 = (_e5969.y >= _e5969.z);
                                        if _e5981 {
                                            phi_21184_ = select(3i, 2i, (_e5968.y > 0f));
                                        } else {
                                            phi_21184_ = select(5i, 4i, (_e5968.z > 0f));
                                        }
                                        let _e5989 = phi_21184_;
                                        phi_21183_ = _e5989;
                                        phi_21181_ = select(_e5969.z, _e5969.y, _e5981);
                                    }
                                    let _e5992 = phi_21183_;
                                    let _e5994 = phi_21181_;
                                    if (_e5994 <= 0f) {
                                        phi_21207_ = 1f;
                                        break;
                                    }
                                    local_25 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e5997 = local_25[_e5992];
                                    local_26 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e6000 = local_26[_e5992];
                                    let _e6005 = global.member_24[2u];
                                    let _e6008 = (vec2<f32>(dot(_e5968, _e5997), dot(_e5968, _e6000)) / vec2((_e5994 * _e6005)));
                                    let _e6012 = (_e5950.z + (_e5950.w / _e5994));
                                    if (_e6012 > 1f) {
                                        phi_21207_ = 1f;
                                        break;
                                    }
                                    let _e6027 = global.member_24;
                                    let _e6028 = _e6027.xy;
                                    let _e6030 = (_e5950.xy + (vec2<f32>(f32((_e5992 - (i32(floor((f32(_e5992) / f32(3i)))) * 3i))), f32((_e5992 / 3i))) * _e6028));
                                    let _e6039 = global.member_22;
                                    let _e6040 = _e6039.xy;
                                    let _e6041 = (_e6040 * 0.5f);
                                    let _e6043 = (_e6030 + (vec2<f32>((0.5f + (0.5f * _e6008.x)), (0.5f - (0.5f * _e6008.y))) * _e6028));
                                    let _e6044 = (_e6030 + _e6041);
                                    let _e6046 = ((_e6030 + _e6028) - _e6041);
                                    let _e6051 = vec4<f32>(_e6044.x, _e6044.y, _e6046.x, _e6046.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6055 = global.member_22[2u];
                                            let _e6056 = i32(_e6055);
                                            if (_e6056 <= 0i) {
                                                let _e6060 = clamp(_e6043, _e6051.xy, _e6051.zw);
                                                let _e6065 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6060.x, _e6060.y, _e6012).xy, _e6012);
                                                phi_21195_ = _e6065;
                                                break;
                                            }
                                            let _e6067 = ((_e6043 / _e6040) + vec2<f32>(0.5f, 0.5f));
                                            let _e6068 = floor(_e6067);
                                            let _e6069 = (_e6067 - _e6068);
                                            let _e6071 = (_e6056 == 1i);
                                            if _e6071 {
                                                let _e6072 = (_e6069 * 2f);
                                                local_21[0i] = (vec2<f32>(3f, 3f) - _e6072);
                                                local_21[1i] = (vec2<f32>(1f, 1f) + _e6072);
                                                let _e6078 = local_21[0i];
                                                local_22[0i] = (((vec2<f32>(2f, 2f) - _e6069) / _e6078) - vec2<f32>(1f, 1f));
                                                let _e6082 = local_21[1i];
                                                local_22[1i] = ((_e6069 / _e6082) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e6086 = (_e6069 * 3f);
                                                local_21[0i] = (vec2<f32>(4f, 4f) - _e6086);
                                                local_21[1i] = vec2<f32>(7f, 7f);
                                                local_21[2i] = (vec2<f32>(1f, 1f) + _e6086);
                                                let _e6094 = local_21[0i];
                                                local_22[0i] = (((vec2<f32>(3f, 3f) - (_e6069 * 2f)) / _e6094) - vec2<f32>(2f, 2f));
                                                let _e6099 = local_21[1i];
                                                local_22[1i] = ((vec2<f32>(3f, 3f) + _e6069) / _e6099);
                                                let _e6102 = local_21[2i];
                                                local_22[2i] = ((_e6069 / _e6102) + vec2<f32>(2f, 2f));
                                            }
                                            let _e6107 = select(3i, 2i, _e6071);
                                            phi_21188_ = 0f;
                                            phi_21185_ = 0i;
                                            loop {
                                                let _e6109 = phi_21188_;
                                                let _e6111 = phi_21185_;
                                                local_81 = _e6109;
                                                if (_e6111 < _e6107) {
                                                    phi_21194_ = _e6109;
                                                    phi_21191_ = 0i;
                                                    loop {
                                                        let _e6114 = phi_21194_;
                                                        let _e6116 = phi_21191_;
                                                        local_107 = _e6114;
                                                        if (_e6116 < _e6107) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6120 = local_22[_e6116][0u];
                                                            let _e6123 = local_22[_e6111][1u];
                                                            let _e6129 = clamp((_e6040 * ((_e6068 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6120, _e6123))), _e6051.xy, _e6051.zw);
                                                            let _e6132 = local_21[_e6116][0u];
                                                            let _e6135 = local_21[_e6111][1u];
                                                            let _e6141 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6129.x, _e6129.y, _e6012).xy, _e6012);
                                                            phi_21194_ = (_e6114 + ((_e6132 * _e6135) * _e6141));
                                                            phi_21191_ = (_e6116 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7889 = local_107;
                                                    phi_21188_ = _e7889;
                                                    phi_21185_ = (_e6111 + 1i);
                                                }
                                            }
                                            let _e6147 = local_81;
                                            phi_21195_ = (_e6147 * select(0.0069444445f, 0.0625f, _e6071));
                                            break;
                                        }
                                    }
                                    let _e6150 = phi_21195_;
                                    phi_21207_ = _e6150;
                                    break;
                                }
                            }
                            let _e6152 = phi_21207_;
                            phi_21208_ = _e6152;
                        } else {
                            phi_21208_ = 1f;
                        }
                        let _e6154 = phi_21208_;
                        let _e6156 = dot(_e4940, _e5734);
                        let _e6158 = vec3<f32>(dot(_e4933, _e5734), _e6156, dot(_e4947, _e5734));
                        if _e4884 {
                            let _e6159 = clamp(_e6158, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e6163 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e6159 * _e6159)), vec3<f32>(0f, 0f, 0f)));
                            phi_21210_ = vec3<f32>(0f, 0f, 0f);
                            phi_21209_ = 0i;
                            loop {
                                let _e6165 = phi_21210_;
                                let _e6167 = phi_21209_;
                                local_82 = _e6165;
                                if (_e6167 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6172 = local_3[_e6167];
                                    let _e6175 = local_2[_e6167];
                                    let _e6179 = local_3[_e6167];
                                    let _e6181 = local_2[_e6167];
                                    let _e6189 = local_1[_e6167];
                                    let _e6192 = local[_e6167];
                                    let _e6196 = local_1[_e6167];
                                    let _e6198 = local[_e6167];
                                    phi_21210_ = (_e6165 + ((((max(_e6159, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e6159 * _e6172) - (_e6163 * _e6175)), vec3<f32>(0f, 0f, 0f)) + max(((_e6159 * _e6179) + (_e6163 * _e6181)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e6159 * _e6189) - (_e6163 * _e6192)), vec3<f32>(0f, 0f, 0f)) + max(((_e6159 * _e6196) + (_e6163 * _e6198)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e6167 == 0i))));
                                    phi_21209_ = (_e6167 + 1i);
                                }
                            }
                            let _e6212 = local_82;
                            phi_21211_ = mix(max(_e6158, vec3<f32>(0f, 0f, 0f)), _e6212, _e4872);
                        } else {
                            phi_21211_ = vec3(max(_e6156, 0f));
                        }
                        let _e6217 = phi_21211_;
                        let _e6220 = (_e5702 + ((_e6217 * _e5755) * _e6154));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6223 = normalize((_e5734 + _e1329));
                                let _e6225 = clamp(dot(_e4861, _e5734), 0f, 1f);
                                if (_e6225 <= 0f) {
                                    phi_21251_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e6228 = clamp(dot(_e4861, _e6223), 0f, 1f);
                                let _e6238 = global_22.member_2[0u];
                                let _e6240 = clamp((_e2492 * _e6238), 0.045f, 1f);
                                let _e6241 = (_e6240 * _e6240);
                                let _e6242 = (_e6241 * _e6241);
                                let _e6243 = (_e6228 * _e6228);
                                let _e6246 = ((_e6243 * (_e6242 - 1f)) + 1f);
                                let _e6250 = (_e4863 * _e4863);
                                let _e6251 = (1f - _e6242);
                                let _e6256 = (_e6225 * _e6225);
                                let _e6264 = ((_e6242 / ((3.1415927f * _e6246) * _e6246)) * (0.5f / max(((_e6225 * sqrt(((_e6250 * _e6251) + _e6242))) + (_e4863 * sqrt(((_e6256 * _e6251) + _e6242)))), 0.00001f)));
                                let _e6267 = global_22.member_2[3u];
                                phi_21250_ = _e6264;
                                if (_e6267 > 0.5f) {
                                    let _e6271 = global_22.member_2[1u];
                                    let _e6273 = clamp((_e2492 * _e6271), 0.045f, 1f);
                                    let _e6274 = (_e6273 * _e6273);
                                    let _e6275 = (_e6274 * _e6274);
                                    let _e6278 = ((_e6243 * (_e6275 - 1f)) + 1f);
                                    let _e6282 = (1f - _e6275);
                                    let _e6297 = global_22.member_2[2u];
                                    phi_21250_ = mix(_e6264, ((_e6275 / ((3.1415927f * _e6278) * _e6278)) * (0.5f / max(((_e6225 * sqrt(((_e6250 * _e6282) + _e6275))) + (_e4863 * sqrt(((_e6256 * _e6282) + _e6275)))), 0.00001f))), _e6297);
                                }
                                let _e6300 = phi_21250_;
                                phi_21251_ = ((_e4867 + ((vec3<f32>(1f, 1f, 1f) - _e4867) * pow((1f - clamp(dot(_e1329, _e6223), 0f, 1f)), 5f))) * ((_e6300 * 3.1415927f) * _e6225));
                                break;
                            }
                        }
                        let _e6305 = phi_21251_;
                        local_104 = (_e5700 + ((_e6305 * _e5755) * _e6154));
                        phi_13480_ = _e4890;
                        if _e4890 {
                            phi_13480_ = (dot(_e1334, _e5734) < 0.35f);
                        }
                        let _e6312 = phi_13480_;
                        phi_22077_ = _e6220;
                        if _e6312 {
                            if _e1337 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e6316 = global.member_21[2u];
                                        let _e6319 = global.member_21[3u];
                                        if (_e5720 >= u32((_e6316 + _e6319))) {
                                            let _e6326 = global_22.member_1[1u];
                                            let _e6329 = ((1200f / _e4901) / (0.6f + (6f * _e6326)));
                                            let _e6331 = (-(_e6329) * _e6329);
                                            phi_21362_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6331 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6331 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6331 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6331 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6331 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6331 * 0.13495277f))));
                                            break;
                                        }
                                        let _e6356 = (_e1327 - (_e1334 * 0.004f));
                                        let _e6358 = (_e6356 + (_e5734 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e6360 = u32(_e6316);
                                                let _e6361 = (_e5720 < _e6360);
                                                local_85 = _e6361;
                                                local_87 = _e6360;
                                                if _e6361 {
                                                    let _e6364 = global.member_26[_e5720];
                                                    let _e6367 = global.member_15[_e5720];
                                                    let _e6376 = (_e6364.z * max((_e6367 * vec4<f32>(_e6358.x, _e6358.y, _e6358.z, 1f)).w, 0f));
                                                    let _e6379 = global.member_25[0u];
                                                    let _e6385 = global.member_25[1u];
                                                    let _e6388 = ((_e6358 + (_e1334 * (_e6376 * _e6379))) + (_e5734 * (_e6376 * _e6385)));
                                                    let _e6393 = (_e6367 * vec4<f32>(_e6388.x, _e6388.y, _e6388.z, 1f));
                                                    if (_e6393.w <= 0f) {
                                                        phi_21299_ = 1f;
                                                        break;
                                                    }
                                                    let _e6398 = (_e6393.xyz / vec3(_e6393.w));
                                                    let _e6400 = (_e6398.x < 0f);
                                                    phi_17288_ = _e6400;
                                                    if !(_e6400) {
                                                        phi_17288_ = (_e6398.x > 1f);
                                                    }
                                                    let _e6404 = phi_17288_;
                                                    phi_17295_ = _e6404;
                                                    if !(_e6404) {
                                                        phi_17295_ = (_e6398.y < 0f);
                                                    }
                                                    let _e6409 = phi_17295_;
                                                    phi_17302_ = _e6409;
                                                    if !(_e6409) {
                                                        phi_17302_ = (_e6398.y > 1f);
                                                    }
                                                    let _e6414 = phi_17302_;
                                                    phi_17309_ = _e6414;
                                                    if !(_e6414) {
                                                        phi_17309_ = (_e6398.z > 1f);
                                                    }
                                                    let _e6419 = phi_17309_;
                                                    if _e6419 {
                                                        phi_21299_ = 1f;
                                                        break;
                                                    }
                                                    let _e6422 = _e6364.xy;
                                                    let _e6424 = global.member_23;
                                                    let _e6425 = _e6424.zw;
                                                    let _e6427 = global.member_22;
                                                    let _e6428 = _e6427.xy;
                                                    let _e6429 = (_e6428 * 0.5f);
                                                    let _e6431 = (_e6422 + (_e6398.xy * _e6425));
                                                    let _e6432 = (_e6422 + _e6429);
                                                    let _e6434 = ((_e6422 + _e6425) - _e6429);
                                                    let _e6439 = vec4<f32>(_e6432.x, _e6432.y, _e6434.x, _e6434.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e6443 = global.member_22[2u];
                                                            let _e6444 = i32(_e6443);
                                                            if (_e6444 <= 0i) {
                                                                let _e6448 = clamp(_e6431, _e6439.xy, _e6439.zw);
                                                                let _e6453 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6448.x, _e6448.y, _e6398.z).xy, _e6398.z);
                                                                phi_21298_ = _e6453;
                                                                break;
                                                            }
                                                            let _e6455 = ((_e6431 / _e6428) + vec2<f32>(0.5f, 0.5f));
                                                            let _e6456 = floor(_e6455);
                                                            let _e6457 = (_e6455 - _e6456);
                                                            let _e6459 = (_e6444 == 1i);
                                                            if _e6459 {
                                                                let _e6460 = (_e6457 * 2f);
                                                                local_15[0i] = (vec2<f32>(3f, 3f) - _e6460);
                                                                local_15[1i] = (vec2<f32>(1f, 1f) + _e6460);
                                                                let _e6466 = local_15[0i];
                                                                local_16[0i] = (((vec2<f32>(2f, 2f) - _e6457) / _e6466) - vec2<f32>(1f, 1f));
                                                                let _e6470 = local_15[1i];
                                                                local_16[1i] = ((_e6457 / _e6470) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e6474 = (_e6457 * 3f);
                                                                local_15[0i] = (vec2<f32>(4f, 4f) - _e6474);
                                                                local_15[1i] = vec2<f32>(7f, 7f);
                                                                local_15[2i] = (vec2<f32>(1f, 1f) + _e6474);
                                                                let _e6482 = local_15[0i];
                                                                local_16[0i] = (((vec2<f32>(3f, 3f) - (_e6457 * 2f)) / _e6482) - vec2<f32>(2f, 2f));
                                                                let _e6487 = local_15[1i];
                                                                local_16[1i] = ((vec2<f32>(3f, 3f) + _e6457) / _e6487);
                                                                let _e6490 = local_15[2i];
                                                                local_16[2i] = ((_e6457 / _e6490) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e6495 = select(3i, 2i, _e6459);
                                                            phi_21291_ = 0f;
                                                            phi_21288_ = 0i;
                                                            loop {
                                                                let _e6497 = phi_21291_;
                                                                let _e6499 = phi_21288_;
                                                                local_83 = _e6497;
                                                                if (_e6499 < _e6495) {
                                                                    phi_21297_ = _e6497;
                                                                    phi_21294_ = 0i;
                                                                    loop {
                                                                        let _e6502 = phi_21297_;
                                                                        let _e6504 = phi_21294_;
                                                                        local_108 = _e6502;
                                                                        if (_e6504 < _e6495) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6508 = local_16[_e6504][0u];
                                                                            let _e6511 = local_16[_e6499][1u];
                                                                            let _e6517 = clamp((_e6428 * ((_e6456 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6508, _e6511))), _e6439.xy, _e6439.zw);
                                                                            let _e6520 = local_15[_e6504][0u];
                                                                            let _e6523 = local_15[_e6499][1u];
                                                                            let _e6529 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6517.x, _e6517.y, _e6398.z).xy, _e6398.z);
                                                                            phi_21297_ = (_e6502 + ((_e6520 * _e6523) * _e6529));
                                                                            phi_21294_ = (_e6504 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7910 = local_108;
                                                                    phi_21291_ = _e7910;
                                                                    phi_21288_ = (_e6499 + 1i);
                                                                }
                                                            }
                                                            let _e6535 = local_83;
                                                            phi_21298_ = (_e6535 * select(0.0069444445f, 0.0625f, _e6459));
                                                            break;
                                                        }
                                                    }
                                                    let _e6538 = phi_21298_;
                                                    phi_21299_ = _e6538;
                                                    break;
                                                }
                                                let _e6539 = (_e5720 - _e6360);
                                                if (_e6539 >= u32(_e6319)) {
                                                    phi_21299_ = 1f;
                                                    break;
                                                }
                                                let _e6544 = global.member_27[_e6539];
                                                let _e6547 = global.member_28[_e6539];
                                                let _e6549 = _e6544.xyz;
                                                let _e6552 = (_e6544.w * length((_e6358 - _e6549)));
                                                let _e6555 = global.member_25[0u];
                                                let _e6561 = global.member_25[1u];
                                                let _e6565 = (((_e6358 + (_e1334 * (_e6552 * _e6555))) + (_e5734 * (_e6552 * _e6561))) - _e6549);
                                                let _e6566 = abs(_e6565);
                                                let _e6569 = (_e6566.x >= _e6566.y);
                                                phi_17379_ = _e6569;
                                                if _e6569 {
                                                    phi_17379_ = (_e6566.x >= _e6566.z);
                                                }
                                                let _e6573 = phi_17379_;
                                                if _e6573 {
                                                    phi_21275_ = select(1i, 0i, (_e6565.x > 0f));
                                                    phi_21273_ = _e6566.x;
                                                } else {
                                                    let _e6578 = (_e6566.y >= _e6566.z);
                                                    if _e6578 {
                                                        phi_21276_ = select(3i, 2i, (_e6565.y > 0f));
                                                    } else {
                                                        phi_21276_ = select(5i, 4i, (_e6565.z > 0f));
                                                    }
                                                    let _e6586 = phi_21276_;
                                                    phi_21275_ = _e6586;
                                                    phi_21273_ = select(_e6566.z, _e6566.y, _e6578);
                                                }
                                                let _e6589 = phi_21275_;
                                                let _e6591 = phi_21273_;
                                                if (_e6591 <= 0f) {
                                                    phi_21299_ = 1f;
                                                    break;
                                                }
                                                local_17 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e6594 = local_17[_e6589];
                                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e6597 = local_18[_e6589];
                                                let _e6602 = global.member_24[2u];
                                                let _e6605 = (vec2<f32>(dot(_e6565, _e6594), dot(_e6565, _e6597)) / vec2((_e6591 * _e6602)));
                                                let _e6609 = (_e6547.z + (_e6547.w / _e6591));
                                                if (_e6609 > 1f) {
                                                    phi_21299_ = 1f;
                                                    break;
                                                }
                                                let _e6624 = global.member_24;
                                                let _e6625 = _e6624.xy;
                                                let _e6627 = (_e6547.xy + (vec2<f32>(f32((_e6589 - (i32(floor((f32(_e6589) / f32(3i)))) * 3i))), f32((_e6589 / 3i))) * _e6625));
                                                let _e6636 = global.member_22;
                                                let _e6637 = _e6636.xy;
                                                let _e6638 = (_e6637 * 0.5f);
                                                let _e6640 = (_e6627 + (vec2<f32>((0.5f + (0.5f * _e6605.x)), (0.5f - (0.5f * _e6605.y))) * _e6625));
                                                let _e6641 = (_e6627 + _e6638);
                                                let _e6643 = ((_e6627 + _e6625) - _e6638);
                                                let _e6648 = vec4<f32>(_e6641.x, _e6641.y, _e6643.x, _e6643.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6652 = global.member_22[2u];
                                                        let _e6653 = i32(_e6652);
                                                        if (_e6653 <= 0i) {
                                                            let _e6657 = clamp(_e6640, _e6648.xy, _e6648.zw);
                                                            let _e6662 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6657.x, _e6657.y, _e6609).xy, _e6609);
                                                            phi_21287_ = _e6662;
                                                            break;
                                                        }
                                                        let _e6664 = ((_e6640 / _e6637) + vec2<f32>(0.5f, 0.5f));
                                                        let _e6665 = floor(_e6664);
                                                        let _e6666 = (_e6664 - _e6665);
                                                        let _e6668 = (_e6653 == 1i);
                                                        if _e6668 {
                                                            let _e6669 = (_e6666 * 2f);
                                                            local_13[0i] = (vec2<f32>(3f, 3f) - _e6669);
                                                            local_13[1i] = (vec2<f32>(1f, 1f) + _e6669);
                                                            let _e6675 = local_13[0i];
                                                            local_14[0i] = (((vec2<f32>(2f, 2f) - _e6666) / _e6675) - vec2<f32>(1f, 1f));
                                                            let _e6679 = local_13[1i];
                                                            local_14[1i] = ((_e6666 / _e6679) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e6683 = (_e6666 * 3f);
                                                            local_13[0i] = (vec2<f32>(4f, 4f) - _e6683);
                                                            local_13[1i] = vec2<f32>(7f, 7f);
                                                            local_13[2i] = (vec2<f32>(1f, 1f) + _e6683);
                                                            let _e6691 = local_13[0i];
                                                            local_14[0i] = (((vec2<f32>(3f, 3f) - (_e6666 * 2f)) / _e6691) - vec2<f32>(2f, 2f));
                                                            let _e6696 = local_13[1i];
                                                            local_14[1i] = ((vec2<f32>(3f, 3f) + _e6666) / _e6696);
                                                            let _e6699 = local_13[2i];
                                                            local_14[2i] = ((_e6666 / _e6699) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e6704 = select(3i, 2i, _e6668);
                                                        phi_21280_ = 0f;
                                                        phi_21277_ = 0i;
                                                        loop {
                                                            let _e6706 = phi_21280_;
                                                            let _e6708 = phi_21277_;
                                                            local_84 = _e6706;
                                                            if (_e6708 < _e6704) {
                                                                phi_21286_ = _e6706;
                                                                phi_21283_ = 0i;
                                                                loop {
                                                                    let _e6711 = phi_21286_;
                                                                    let _e6713 = phi_21283_;
                                                                    local_109 = _e6711;
                                                                    if (_e6713 < _e6704) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e6717 = local_14[_e6713][0u];
                                                                        let _e6720 = local_14[_e6708][1u];
                                                                        let _e6726 = clamp((_e6637 * ((_e6665 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6717, _e6720))), _e6648.xy, _e6648.zw);
                                                                        let _e6729 = local_13[_e6713][0u];
                                                                        let _e6732 = local_13[_e6708][1u];
                                                                        let _e6738 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6726.x, _e6726.y, _e6609).xy, _e6609);
                                                                        phi_21286_ = (_e6711 + ((_e6729 * _e6732) * _e6738));
                                                                        phi_21283_ = (_e6713 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7922 = local_109;
                                                                phi_21280_ = _e7922;
                                                                phi_21277_ = (_e6708 + 1i);
                                                            }
                                                        }
                                                        let _e6744 = local_84;
                                                        phi_21287_ = (_e6744 * select(0.0069444445f, 0.0625f, _e6668));
                                                        break;
                                                    }
                                                }
                                                let _e6747 = phi_21287_;
                                                phi_21299_ = _e6747;
                                                break;
                                            }
                                        }
                                        let _e6749 = phi_21299_;
                                        if (_e6749 <= 0f) {
                                            phi_21362_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_21302_ = vec3<f32>(1f, 1f, 1f);
                                        phi_21301_ = vec3<f32>(0f, 0f, 0f);
                                        phi_21300_ = 0i;
                                        loop {
                                            let _e6752 = phi_21302_;
                                            let _e6754 = phi_21301_;
                                            let _e6756 = phi_21300_;
                                            local_114 = _e6754;
                                            if (_e6756 < 4i) {
                                                local_19 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e6759 = local_19[_e6756];
                                                let _e6763 = global_22.member_1[1u];
                                                let _e6766 = ((_e6759 * 1000f) / (0.6f + (6f * _e6763)));
                                                let _e6768 = (-(_e6766) * _e6766);
                                                let _e6791 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6768 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6768 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6768 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6768 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6768 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6768 * 0.13495277f))));
                                                local_20 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e6794 = local_20[_e6756];
                                                let _e6796 = (_e6356 + (_e5734 * _e6794));
                                                local_110 = _e6791;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6799 = local_85;
                                                        if _e6799 {
                                                            let _e6802 = global.member_26[_e5720];
                                                            let _e6805 = global.member_15[_e5720];
                                                            let _e6814 = (_e6802.z * max((_e6805 * vec4<f32>(_e6796.x, _e6796.y, _e6796.z, 1f)).w, 0f));
                                                            let _e6817 = global.member_25[0u];
                                                            let _e6823 = global.member_25[1u];
                                                            let _e6826 = ((_e6796 + (_e1334 * (_e6814 * _e6817))) + (_e5734 * (_e6814 * _e6823)));
                                                            let _e6831 = (_e6805 * vec4<f32>(_e6826.x, _e6826.y, _e6826.z, 1f));
                                                            if (_e6831.w <= 0f) {
                                                                phi_21329_ = 1f;
                                                                break;
                                                            }
                                                            let _e6836 = (_e6831.xyz / vec3(_e6831.w));
                                                            let _e6838 = (_e6836.x < 0f);
                                                            phi_18045_ = _e6838;
                                                            if !(_e6838) {
                                                                phi_18045_ = (_e6836.x > 1f);
                                                            }
                                                            let _e6842 = phi_18045_;
                                                            phi_18052_ = _e6842;
                                                            if !(_e6842) {
                                                                phi_18052_ = (_e6836.y < 0f);
                                                            }
                                                            let _e6847 = phi_18052_;
                                                            phi_18059_ = _e6847;
                                                            if !(_e6847) {
                                                                phi_18059_ = (_e6836.y > 1f);
                                                            }
                                                            let _e6852 = phi_18059_;
                                                            phi_18066_ = _e6852;
                                                            if !(_e6852) {
                                                                phi_18066_ = (_e6836.z > 1f);
                                                            }
                                                            let _e6857 = phi_18066_;
                                                            if _e6857 {
                                                                phi_21329_ = 1f;
                                                                break;
                                                            }
                                                            let _e6860 = _e6802.xy;
                                                            let _e6862 = global.member_23;
                                                            let _e6863 = _e6862.zw;
                                                            let _e6865 = global.member_22;
                                                            let _e6866 = _e6865.xy;
                                                            let _e6867 = (_e6866 * 0.5f);
                                                            let _e6869 = (_e6860 + (_e6836.xy * _e6863));
                                                            let _e6870 = (_e6860 + _e6867);
                                                            let _e6872 = ((_e6860 + _e6863) - _e6867);
                                                            let _e6877 = vec4<f32>(_e6870.x, _e6870.y, _e6872.x, _e6872.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e6881 = global.member_22[2u];
                                                                    let _e6882 = i32(_e6881);
                                                                    if (_e6882 <= 0i) {
                                                                        let _e6886 = clamp(_e6869, _e6877.xy, _e6877.zw);
                                                                        let _e6891 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6886.x, _e6886.y, _e6836.z).xy, _e6836.z);
                                                                        phi_21328_ = _e6891;
                                                                        break;
                                                                    }
                                                                    let _e6893 = ((_e6869 / _e6866) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e6894 = floor(_e6893);
                                                                    let _e6895 = (_e6893 - _e6894);
                                                                    let _e6897 = (_e6882 == 1i);
                                                                    if _e6897 {
                                                                        let _e6898 = (_e6895 * 2f);
                                                                        local_9[0i] = (vec2<f32>(3f, 3f) - _e6898);
                                                                        local_9[1i] = (vec2<f32>(1f, 1f) + _e6898);
                                                                        let _e6904 = local_9[0i];
                                                                        local_10[0i] = (((vec2<f32>(2f, 2f) - _e6895) / _e6904) - vec2<f32>(1f, 1f));
                                                                        let _e6908 = local_9[1i];
                                                                        local_10[1i] = ((_e6895 / _e6908) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e6912 = (_e6895 * 3f);
                                                                        local_9[0i] = (vec2<f32>(4f, 4f) - _e6912);
                                                                        local_9[1i] = vec2<f32>(7f, 7f);
                                                                        local_9[2i] = (vec2<f32>(1f, 1f) + _e6912);
                                                                        let _e6920 = local_9[0i];
                                                                        local_10[0i] = (((vec2<f32>(3f, 3f) - (_e6895 * 2f)) / _e6920) - vec2<f32>(2f, 2f));
                                                                        let _e6925 = local_9[1i];
                                                                        local_10[1i] = ((vec2<f32>(3f, 3f) + _e6895) / _e6925);
                                                                        let _e6928 = local_9[2i];
                                                                        local_10[2i] = ((_e6895 / _e6928) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e6933 = select(3i, 2i, _e6897);
                                                                    phi_21321_ = 0f;
                                                                    phi_21318_ = 0i;
                                                                    loop {
                                                                        let _e6935 = phi_21321_;
                                                                        let _e6937 = phi_21318_;
                                                                        local_86 = _e6935;
                                                                        if (_e6937 < _e6933) {
                                                                            phi_21327_ = _e6935;
                                                                            phi_21324_ = 0i;
                                                                            loop {
                                                                                let _e6940 = phi_21327_;
                                                                                let _e6942 = phi_21324_;
                                                                                local_112 = _e6940;
                                                                                if (_e6942 < _e6933) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e6946 = local_10[_e6942][0u];
                                                                                    let _e6949 = local_10[_e6937][1u];
                                                                                    let _e6955 = clamp((_e6866 * ((_e6894 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6946, _e6949))), _e6877.xy, _e6877.zw);
                                                                                    let _e6958 = local_9[_e6942][0u];
                                                                                    let _e6961 = local_9[_e6937][1u];
                                                                                    let _e6967 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6955.x, _e6955.y, _e6836.z).xy, _e6836.z);
                                                                                    phi_21327_ = (_e6940 + ((_e6958 * _e6961) * _e6967));
                                                                                    phi_21324_ = (_e6942 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e7943 = local_112;
                                                                            phi_21321_ = _e7943;
                                                                            phi_21318_ = (_e6937 + 1i);
                                                                        }
                                                                    }
                                                                    let _e6973 = local_86;
                                                                    phi_21328_ = (_e6973 * select(0.0069444445f, 0.0625f, _e6897));
                                                                    break;
                                                                }
                                                            }
                                                            let _e6976 = phi_21328_;
                                                            phi_21329_ = _e6976;
                                                            break;
                                                        }
                                                        let _e6978 = local_87;
                                                        let _e6979 = (_e5720 - _e6978);
                                                        if (_e6979 >= u32(_e6319)) {
                                                            phi_21329_ = 1f;
                                                            break;
                                                        }
                                                        let _e6984 = global.member_27[_e6979];
                                                        let _e6987 = global.member_28[_e6979];
                                                        let _e6989 = _e6984.xyz;
                                                        let _e6992 = (_e6984.w * length((_e6796 - _e6989)));
                                                        let _e6995 = global.member_25[0u];
                                                        let _e7001 = global.member_25[1u];
                                                        let _e7005 = (((_e6796 + (_e1334 * (_e6992 * _e6995))) + (_e5734 * (_e6992 * _e7001))) - _e6989);
                                                        let _e7006 = abs(_e7005);
                                                        let _e7009 = (_e7006.x >= _e7006.y);
                                                        phi_18136_ = _e7009;
                                                        if _e7009 {
                                                            phi_18136_ = (_e7006.x >= _e7006.z);
                                                        }
                                                        let _e7013 = phi_18136_;
                                                        if _e7013 {
                                                            phi_21305_ = select(1i, 0i, (_e7005.x > 0f));
                                                            phi_21303_ = _e7006.x;
                                                        } else {
                                                            let _e7018 = (_e7006.y >= _e7006.z);
                                                            if _e7018 {
                                                                phi_21306_ = select(3i, 2i, (_e7005.y > 0f));
                                                            } else {
                                                                phi_21306_ = select(5i, 4i, (_e7005.z > 0f));
                                                            }
                                                            let _e7026 = phi_21306_;
                                                            phi_21305_ = _e7026;
                                                            phi_21303_ = select(_e7006.z, _e7006.y, _e7018);
                                                        }
                                                        let _e7029 = phi_21305_;
                                                        let _e7031 = phi_21303_;
                                                        if (_e7031 <= 0f) {
                                                            phi_21329_ = 1f;
                                                            break;
                                                        }
                                                        local_11 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e7034 = local_11[_e7029];
                                                        local_12 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e7037 = local_12[_e7029];
                                                        let _e7042 = global.member_24[2u];
                                                        let _e7045 = (vec2<f32>(dot(_e7005, _e7034), dot(_e7005, _e7037)) / vec2((_e7031 * _e7042)));
                                                        let _e7049 = (_e6987.z + (_e6987.w / _e7031));
                                                        if (_e7049 > 1f) {
                                                            phi_21329_ = 1f;
                                                            break;
                                                        }
                                                        let _e7064 = global.member_24;
                                                        let _e7065 = _e7064.xy;
                                                        let _e7067 = (_e6987.xy + (vec2<f32>(f32((_e7029 - (i32(floor((f32(_e7029) / f32(3i)))) * 3i))), f32((_e7029 / 3i))) * _e7065));
                                                        let _e7076 = global.member_22;
                                                        let _e7077 = _e7076.xy;
                                                        let _e7078 = (_e7077 * 0.5f);
                                                        let _e7080 = (_e7067 + (vec2<f32>((0.5f + (0.5f * _e7045.x)), (0.5f - (0.5f * _e7045.y))) * _e7065));
                                                        let _e7081 = (_e7067 + _e7078);
                                                        let _e7083 = ((_e7067 + _e7065) - _e7078);
                                                        let _e7088 = vec4<f32>(_e7081.x, _e7081.y, _e7083.x, _e7083.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e7092 = global.member_22[2u];
                                                                let _e7093 = i32(_e7092);
                                                                if (_e7093 <= 0i) {
                                                                    let _e7097 = clamp(_e7080, _e7088.xy, _e7088.zw);
                                                                    let _e7102 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7097.x, _e7097.y, _e7049).xy, _e7049);
                                                                    phi_21317_ = _e7102;
                                                                    break;
                                                                }
                                                                let _e7104 = ((_e7080 / _e7077) + vec2<f32>(0.5f, 0.5f));
                                                                let _e7105 = floor(_e7104);
                                                                let _e7106 = (_e7104 - _e7105);
                                                                let _e7108 = (_e7093 == 1i);
                                                                if _e7108 {
                                                                    let _e7109 = (_e7106 * 2f);
                                                                    local_7[0i] = (vec2<f32>(3f, 3f) - _e7109);
                                                                    local_7[1i] = (vec2<f32>(1f, 1f) + _e7109);
                                                                    let _e7115 = local_7[0i];
                                                                    local_8[0i] = (((vec2<f32>(2f, 2f) - _e7106) / _e7115) - vec2<f32>(1f, 1f));
                                                                    let _e7119 = local_7[1i];
                                                                    local_8[1i] = ((_e7106 / _e7119) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e7123 = (_e7106 * 3f);
                                                                    local_7[0i] = (vec2<f32>(4f, 4f) - _e7123);
                                                                    local_7[1i] = vec2<f32>(7f, 7f);
                                                                    local_7[2i] = (vec2<f32>(1f, 1f) + _e7123);
                                                                    let _e7131 = local_7[0i];
                                                                    local_8[0i] = (((vec2<f32>(3f, 3f) - (_e7106 * 2f)) / _e7131) - vec2<f32>(2f, 2f));
                                                                    let _e7136 = local_7[1i];
                                                                    local_8[1i] = ((vec2<f32>(3f, 3f) + _e7106) / _e7136);
                                                                    let _e7139 = local_7[2i];
                                                                    local_8[2i] = ((_e7106 / _e7139) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e7144 = select(3i, 2i, _e7108);
                                                                phi_21310_ = 0f;
                                                                phi_21307_ = 0i;
                                                                loop {
                                                                    let _e7146 = phi_21310_;
                                                                    let _e7148 = phi_21307_;
                                                                    local_88 = _e7146;
                                                                    if (_e7148 < _e7144) {
                                                                        phi_21316_ = _e7146;
                                                                        phi_21313_ = 0i;
                                                                        loop {
                                                                            let _e7151 = phi_21316_;
                                                                            let _e7153 = phi_21313_;
                                                                            local_113 = _e7151;
                                                                            if (_e7153 < _e7144) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7157 = local_8[_e7153][0u];
                                                                                let _e7160 = local_8[_e7148][1u];
                                                                                let _e7166 = clamp((_e7077 * ((_e7105 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7157, _e7160))), _e7088.xy, _e7088.zw);
                                                                                let _e7169 = local_7[_e7153][0u];
                                                                                let _e7172 = local_7[_e7148][1u];
                                                                                let _e7178 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7166.x, _e7166.y, _e7049).xy, _e7049);
                                                                                phi_21316_ = (_e7151 + ((_e7169 * _e7172) * _e7178));
                                                                                phi_21313_ = (_e7153 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7956 = local_113;
                                                                        phi_21310_ = _e7956;
                                                                        phi_21307_ = (_e7148 + 1i);
                                                                    }
                                                                }
                                                                let _e7184 = local_88;
                                                                phi_21317_ = (_e7184 * select(0.0069444445f, 0.0625f, _e7108));
                                                                break;
                                                            }
                                                        }
                                                        let _e7187 = phi_21317_;
                                                        phi_21329_ = _e7187;
                                                        break;
                                                    }
                                                }
                                                let _e7189 = phi_21329_;
                                                local_111 = (_e6754 + ((_e6752 - _e6791) * _e7189));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e7931 = local_110;
                                                phi_21302_ = _e7931;
                                                let _e7934 = local_111;
                                                phi_21301_ = _e7934;
                                                phi_21300_ = (_e6756 + 1i);
                                            }
                                        }
                                        let _e7965 = local_114;
                                        phi_21362_ = _e7965;
                                        break;
                                    }
                                }
                                let _e7194 = phi_21362_;
                                phi_21363_ = _e7194;
                            } else {
                                let _e7198 = global_22.member_1[1u];
                                let _e7201 = ((1200f / _e4901) / (0.6f + (6f * _e7198)));
                                let _e7203 = (-(_e7201) * _e7201);
                                phi_21363_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7203 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7203 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7203 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7203 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7203 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7203 * 0.13495277f))));
                            }
                            let _e7228 = phi_21363_;
                            phi_22077_ = (_e6220 + ((_e7228 * _e5755) * ((clamp((0.3f - dot(_e1334, _e5734)), 0f, 1f) * _e4889) * 2f)));
                        }
                        let _e7238 = phi_22077_;
                        local_105 = _e7238;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7866 = local_104;
                        phi_21180_ = _e7866;
                        let _e7869 = local_105;
                        phi_21145_ = _e7869;
                        phi_21080_ = (_e5704 + bitcast<u32>(1i));
                    }
                }
                let _e7970 = local_115;
                phi_21155_ = _e7970;
                let _e7973 = local_116;
                phi_21143_ = _e7973;
            }
            let _e7242 = phi_21155_;
            let _e7244 = phi_21143_;
            let _e7247 = global_22.member_2[0u];
            let _e7250 = global_22.member_2[1u];
            let _e7253 = global_22.member_2[2u];
            let _e7256 = clamp((_e2492 * mix(_e7247, _e7250, _e7253)), 0.045f, 1f);
            let _e7258 = reflect(-(_e1329), _e4861);
            let _e7261 = global.member_29[0u];
            let _e7262 = (_e7261 > 0.5f);
            if _e7262 {
                let _e7264 = global.member_29;
                let _e7271 = ((_e7264.z * _e4861.x) - (_e7264.w * _e4861.z));
                let _e7275 = ((_e7264.w * _e4861.x) + (_e7264.z * _e4861.z));
                let _e7279 = (1.092548f * _e7271);
                local_6 = array<f32, 9>(0.282095f, (0.488603f * _e4861.y), (0.488603f * _e7275), (0.488603f * _e7271), (_e7279 * _e4861.y), ((1.092548f * _e4861.y) * _e7275), (0.315392f * (((3f * _e7275) * _e7275) - 1f)), (_e7279 * _e7275), (0.546274f * ((_e7271 * _e7271) - (_e4861.y * _e4861.y))));
                phi_21110_ = vec3<f32>(0f, 0f, 0f);
                phi_21109_ = 0i;
                loop {
                    let _e7294 = phi_21110_;
                    let _e7296 = phi_21109_;
                    local_89 = _e7294;
                    if (_e7296 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7300 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e7296, 0i)), 0i);
                        let _e7303 = local_6[_e7296];
                        phi_21110_ = (_e7294 + (_e7300.xyz * _e7303));
                        phi_21109_ = (_e7296 + 1i);
                    }
                }
                let _e7308 = local_89;
                let _e7312 = global.member_29[1u];
                let _e7330 = vec2<f32>(((atan2(((_e7264.z * _e7258.x) - (_e7264.w * _e7258.z)), -(((_e7264.w * _e7258.x) + (_e7264.z * _e7258.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e7258.y, -1f, 1f)) * 0.31830987f));
                let _e7331 = (_e7256 * 5f);
                let _e7333 = min(i32(_e7331), 4i);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e7335 = local_4[_e7333];
                let _e7339 = ((_e7330 * vec2<f32>(_e7335.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e7340 = floor(_e7339);
                let _e7341 = (_e7339 - _e7340);
                let _e7343 = i32(_e7340.x);
                let _e7345 = i32(_e7340.y);
                phi_21111_ = _e7343;
                if (_e7343 < 0i) {
                    phi_21111_ = (_e7343 + _e7335.z);
                }
                let _e7350 = phi_21111_;
                phi_21112_ = _e7350;
                if (_e7350 >= _e7335.z) {
                    phi_21112_ = (_e7350 - _e7335.z);
                }
                let _e7355 = phi_21112_;
                let _e7356 = (_e7355 + 1i);
                let _e7358 = select(_e7356, 0i, (_e7356 == _e7335.z));
                let _e7362 = min((_e7345 + 1i), (_e7335.w - 1i));
                let _e7363 = max(_e7345, 0i);
                let _e7364 = _e7335.xy;
                let _e7367 = textureLoad(global_3, (_e7364 + vec2<i32>(_e7355, _e7363)), 0i);
                let _e7371 = textureLoad(global_3, (_e7364 + vec2<i32>(_e7358, _e7363)), 0i);
                let _e7375 = textureLoad(global_3, (_e7364 + vec2<i32>(_e7355, _e7362)), 0i);
                let _e7379 = textureLoad(global_3, (_e7364 + vec2<i32>(_e7358, _e7362)), 0i);
                let _e7382 = vec3(_e7341.x);
                local_5 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e7390 = local_5[(_e7333 + 1i)];
                let _e7394 = ((_e7330 * vec2<f32>(_e7390.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e7395 = floor(_e7394);
                let _e7396 = (_e7394 - _e7395);
                let _e7398 = i32(_e7395.x);
                let _e7400 = i32(_e7395.y);
                phi_21118_ = _e7398;
                if (_e7398 < 0i) {
                    phi_21118_ = (_e7398 + _e7390.z);
                }
                let _e7405 = phi_21118_;
                phi_21119_ = _e7405;
                if (_e7405 >= _e7390.z) {
                    phi_21119_ = (_e7405 - _e7390.z);
                }
                let _e7410 = phi_21119_;
                let _e7411 = (_e7410 + 1i);
                let _e7413 = select(_e7411, 0i, (_e7411 == _e7390.z));
                let _e7417 = min((_e7400 + 1i), (_e7390.w - 1i));
                let _e7418 = max(_e7400, 0i);
                let _e7419 = _e7390.xy;
                let _e7422 = textureLoad(global_3, (_e7419 + vec2<i32>(_e7410, _e7418)), 0i);
                let _e7426 = textureLoad(global_3, (_e7419 + vec2<i32>(_e7413, _e7418)), 0i);
                let _e7430 = textureLoad(global_3, (_e7419 + vec2<i32>(_e7410, _e7417)), 0i);
                let _e7434 = textureLoad(global_3, (_e7419 + vec2<i32>(_e7413, _e7417)), 0i);
                let _e7437 = vec3(_e7396.x);
                phi_21132_ = (mix(mix(mix(_e7367.xyz, _e7371.xyz, _e7382), mix(_e7375.xyz, _e7379.xyz, _e7382), vec3(_e7341.y)), mix(mix(_e7422.xyz, _e7426.xyz, _e7437), mix(_e7430.xyz, _e7434.xyz, _e7437), vec3(_e7396.y)), vec3((_e7331 - f32(_e7333)))) * _e7312);
                phi_21125_ = (max(_e7308, vec3<f32>(0f, 0f, 0f)) * _e7312);
            } else {
                let _e7449 = global.member_9;
                let _e7450 = _e7449.xyz;
                let _e7452 = global.member_8;
                let _e7453 = _e7452.xyz;
                let _e7461 = global.member_8[3u];
                let _e7462 = (mix(_e7450, _e7453, vec3(((_e4861.y * 0.5f) + 0.5f))) * _e7461);
                phi_21132_ = mix((mix(_e7450, _e7453, vec3(((_e7258.y * 0.5f) + 0.5f))) * _e7461), _e7462, vec3(_e7256));
                phi_21125_ = _e7462;
            }
            let _e7472 = phi_21132_;
            let _e7474 = phi_21125_;
            if _e7262 {
                let _e7479 = textureSample(global_5, global_6, (((vec2<f32>(_e4863, _e7256) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_21133_ = _e7479.xy;
            } else {
                let _e7482 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e7256) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_21133_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e7482.x * _e7482.x), exp2((-9.28f * _e4863))) * _e7482.x) + _e7482.y)) + _e7482.zw);
            }
            let _e7495 = phi_21133_;
            let _e7500 = ((_e4867 * _e7495.x) + vec3(_e7495.y));
            let _e7509 = (_e7242 + ((_e7500 * _e7472) * _e1809));
            phi_21713_ = _e7509;
            phi_21571_ = (((_e1752 * (1f - _e2490)) * ((_e7244 * (vec3<f32>(1f, 1f, 1f) - _e4867)) + (((vec3<f32>(1f, 1f, 1f) - _e7500) * _e7474) * _e1809))) + _e7509);
        }
        let _e7513 = phi_21713_;
        let _e7515 = phi_21571_;
        phi_21708_ = _e7513;
        phi_21568_ = _e7515;
    }
    let _e7517 = phi_21708_;
    let _e7519 = phi_21568_;
    let _e7522 = global_7.member_1[1u];
    let _e7526 = global_7.member_5;
    let _e7528 = textureSample(global_30, global_4, _e401);
    let _e7531 = global_27;
    let _e7537 = -(length(_e1328));
    let _e7540 = global.member_7[3u];
    let _e7546 = global.member_9[3u];
    phi_21704_ = (1f - exp((_e7537 * _e7540)));
    if (_e7546 != 0f) {
        let _e7550 = (_e7546 * (_e1327 - _e1326).y);
        if (abs(_e7550) < 0.0001f) {
            phi_21701_ = (1f - (0.5f * _e7550));
        } else {
            phi_21701_ = ((1f - exp(min(-(_e7550), 60f))) / _e7550);
        }
        let _e7561 = phi_21701_;
        let _e7565 = global.member_6[1u];
        let _e7568 = global.member_6[3u];
        phi_21704_ = (1f - exp(((_e7537 * (_e7540 * exp(min((-(_e7546) * (_e7565 - _e7568)), 30f)))) * _e7561)));
    }
    let _e7579 = phi_21704_;
    let _e7581 = global.member_7;
    let _e7584 = mix((mix(_e7519, _e1752, vec3(_e7522)) + ((_e7526.xyz * _e7528.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7531.yzw))), _e7581.xyz, vec3(_e7579));
    let _e7587 = global.member_33[3u];
    phi_21719_ = _e7584;
    if (_e7587 > 0.5f) {
        phi_21719_ = (_e7584 / (vec3<f32>(1f, 1f, 1f) + _e7584));
    }
    let _e7592 = phi_21719_;
    let _e7595 = global_22.member_1[3u];
    let _e7596 = (_e7595 > 0.5f);
    phi_5599_ = _e7596;
    if _e7596 {
        phi_5599_ = (_e7587 < 0.5f);
    }
    let _e7599 = phi_5599_;
    phi_21720_ = ((_e569 * _e572) * _e559.w);
    if _e7599 {
        phi_21720_ = (-1f - max(dot((_e7517 * (1f - _e7579)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e7606 = phi_21720_;
    global_31 = vec4<f32>(_e7592.x, _e7592.y, _e7592.z, _e7606);
    let _e7611 = global_33;
    let _e7612 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e7612.w <= 0f) {
                phi_21910_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_21910_ = (((_e7612.xy / vec2(_e7612.w)) - (_e7611.xy / vec2(_e7611.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e7626 = phi_21910_;
    global_32 = _e7626;
    return;
}

@fragment 
fn main(@location(1) param: vec3<f32>, @location(8) param_1: vec4<f32>, @location(4) param_2: vec3<f32>, @location(11) param_3: vec3<f32>, @location(12) param_4: vec3<f32>, @location(13) param_5: vec3<f32>, @location(0) param_6: vec3<f32>, @builtin(position) param_7: vec4<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_8 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    global_12 = param_4;
    global_13 = param_5;
    global_16 = param_6;
    global_19 = param_7;
    global_23 = param_8;
    global_24 = param_9;
    global_26 = param_10;
    global_27 = param_11;
    global_33 = param_12;
    global_34 = param_13;
    function_();
    let _e30 = global_31;
    let _e31 = global_32;
    return FragmentOutput(_e30, _e31);
}

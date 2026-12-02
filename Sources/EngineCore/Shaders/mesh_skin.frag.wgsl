// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 8bc3fc1a3921e2aa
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
@group(2) @binding(12) 
var global_27: texture_2d<f32>;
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
    var phi_20369_: vec2<f32>;
    var phi_20370_: vec2<f32>;
    var phi_20371_: vec2<f32>;
    var phi_20372_: vec2<f32>;
    var phi_20373_: vec2<f32>;
    var phi_20374_: vec2<f32>;
    var phi_20375_: vec2<f32>;
    var phi_20376_: vec2<f32>;
    var phi_20377_: vec2<f32>;
    var phi_20378_: vec4<f32>;
    var phi_20379_: vec4<f32>;
    var phi_20380_: vec4<f32>;
    var phi_20551_: vec4<f32>;
    var phi_20529_: vec2<f32>;
    var phi_20502_: vec4<f32>;
    var phi_20482_: vec2<f32>;
    var phi_20457_: vec4<f32>;
    var phi_20438_: vec2<f32>;
    var phi_20419_: vec3<f32>;
    var phi_20399_: vec3<f32>;
    var phi_20381_: vec4<f32>;
    var phi_20384_: vec3<f32>;
    var phi_20382_: f32;
    var local_47: vec3<f32>;
    var phi_21180_: vec2<f32>;
    var phi_21121_: f32;
    var phi_20666_: vec3<f32>;
    var phi_20387_: vec3<f32>;
    var phi_20414_: vec3<f32>;
    var phi_21019_: vec4<f32>;
    var phi_20396_: vec3<f32>;
    var phi_20388_: vec3<f32>;
    var phi_20469_: vec2<f32>;
    var phi_20470_: vec3<f32>;
    var phi_20520_: vec3<f32>;
    var phi_20513_: vec2<f32>;
    var phi_20514_: vec3<f32>;
    var phi_20569_: vec3<f32>;
    var phi_20562_: vec2<f32>;
    var phi_20563_: vec3<f32>;
    var phi_20570_: vec3<f32>;
    var phi_20390_: vec2<f32>;
    var phi_20391_: vec3<f32>;
    var phi_20576_: vec3<f32>;
    var phi_20575_: vec3<f32>;
    var phi_20574_: vec3<f32>;
    var phi_20571_: f32;
    var phi_5226_: bool;
    var phi_21249_: vec3<f32>;
    var phi_20577_: i32;
    var phi_7439_: bool;
    var local_48: i32;
    var local_49: i32;
    var local_50: i32;
    var phi_7552_: bool;
    var phi_7559_: bool;
    var phi_7566_: bool;
    var local_51: i32;
    var local_52: i32;
    var local_53: i32;
    var phi_20582_: f32;
    var phi_20579_: i32;
    var phi_20588_: f32;
    var phi_20585_: i32;
    var local_54: f32;
    var phi_20589_: f32;
    var phi_20590_: f32;
    var local_55: i32;
    var local_56: i32;
    var local_57: i32;
    var phi_7839_: bool;
    var phi_7846_: bool;
    var phi_7853_: bool;
    var phi_20602_: f32;
    var phi_20599_: i32;
    var phi_20608_: f32;
    var phi_20605_: i32;
    var local_58: f32;
    var phi_20609_: f32;
    var phi_20610_: f32;
    var phi_20631_: f32;
    var phi_20628_: vec3<f32>;
    var phi_20630_: f32;
    var phi_20627_: vec3<f32>;
    var phi_20633_: vec3<f32>;
    var phi_20632_: f32;
    var phi_21288_: f32;
    var phi_21231_: vec3<f32>;
    var phi_20889_: vec4<f32>;
    var phi_20963_: vec4<f32>;
    var phi_20964_: vec4<f32>;
    var phi_20965_: vec4<f32>;
    var phi_20966_: f32;
    var phi_20991_: vec4<f32>;
    var phi_21003_: vec4<f32>;
    var phi_21004_: vec4<f32>;
    var phi_21005_: vec4<f32>;
    var phi_21058_: f32;
    var phi_21302_: f32;
    var phi_21893_: vec3<f32>;
    var phi_21892_: i32;
    var local_59: vec3<f32>;
    var phi_21894_: vec3<f32>;
    var phi_21904_: vec3<f32>;
    var phi_21901_: u32;
    var phi_8616_: bool;
    var phi_8623_: bool;
    var phi_8630_: bool;
    var phi_8637_: bool;
    var phi_22271_: f32;
    var phi_22268_: i32;
    var phi_22277_: f32;
    var phi_22274_: i32;
    var local_60: f32;
    var phi_22278_: f32;
    var phi_8707_: bool;
    var phi_22256_: i32;
    var phi_22255_: i32;
    var phi_22253_: f32;
    var phi_22260_: f32;
    var phi_22257_: i32;
    var phi_22266_: f32;
    var phi_22263_: i32;
    var local_61: f32;
    var phi_22267_: f32;
    var phi_22279_: f32;
    var phi_22333_: vec3<f32>;
    var phi_21903_: vec3<f32>;
    var phi_21088_: vec4<f32>;
    var phi_21102_: vec4<f32>;
    var phi_21103_: vec4<f32>;
    var phi_21104_: vec4<f32>;
    var phi_21304_: f32;
    var phi_21303_: f32;
    var phi_21794_: vec2<f32>;
    var phi_21795_: vec3<f32>;
    var phi_21796_: vec3<f32>;
    var phi_21797_: vec3<f32>;
    var phi_21801_: vec3<f32>;
    var phi_21800_: vec3<f32>;
    var phi_21799_: vec3<f32>;
    var local_62: vec3<f32>;
    var phi_9517_: bool;
    var local_63: vec3<f32>;
    var local_64: vec3<f32>;
    var local_65: vec3<f32>;
    var phi_21805_: vec2<f32>;
    var phi_21812_: f32;
    var phi_21810_: f32;
    var phi_21806_: vec3<f32>;
    var phi_21815_: vec3<f32>;
    var phi_21814_: i32;
    var local_66: vec3<f32>;
    var phi_21816_: i32;
    var phi_21817_: i32;
    var phi_21823_: i32;
    var phi_21824_: i32;
    var phi_21837_: vec3<f32>;
    var phi_21830_: vec3<f32>;
    var phi_21864_: vec3<f32>;
    var phi_21850_: vec3<f32>;
    var phi_21846_: u32;
    var phi_21863_: vec3<f32>;
    var phi_21849_: vec3<f32>;
    var phi_21847_: vec2<f32>;
    var phi_21305_: vec3<f32>;
    var phi_13402_: bool;
    var phi_21306_: f32;
    var phi_21307_: f32;
    var phi_21308_: i32;
    var phi_21314_: vec3<f32>;
    var phi_21316_: vec3<f32>;
    var phi_21318_: vec3<f32>;
    var phi_21320_: vec3<f32>;
    var phi_21319_: i32;
    var local_67: vec3<f32>;
    var phi_21321_: vec3<f32>;
    var phi_21327_: f32;
    var phi_21328_: vec3<f32>;
    var phi_13531_: bool;
    var phi_13537_: bool;
    var phi_21333_: i32;
    var phi_15224_: bool;
    var local_68: i32;
    var local_69: i32;
    var local_70: i32;
    var phi_15411_: bool;
    var phi_15418_: bool;
    var phi_15425_: bool;
    var local_71: i32;
    var local_72: i32;
    var local_73: i32;
    var phi_21338_: f32;
    var phi_21335_: i32;
    var phi_21344_: f32;
    var phi_21341_: i32;
    var local_74: f32;
    var phi_21345_: f32;
    var phi_21346_: f32;
    var phi_21349_: vec3<f32>;
    var phi_21348_: vec3<f32>;
    var phi_21347_: i32;
    var local_75: mat4x4<f32>;
    var phi_15743_: bool;
    var phi_15750_: bool;
    var phi_15757_: bool;
    var local_76: i32;
    var local_77: i32;
    var local_78: i32;
    var phi_21362_: f32;
    var phi_21359_: i32;
    var phi_21368_: f32;
    var phi_21365_: i32;
    var local_79: f32;
    var phi_21369_: f32;
    var phi_21370_: f32;
    var phi_21387_: vec3<f32>;
    var phi_21388_: vec3<f32>;
    var phi_21478_: vec3<f32>;
    var phi_21514_: vec3<f32>;
    var phi_21479_: vec3<f32>;
    var phi_21414_: u32;
    var phi_16297_: bool;
    var phi_16304_: bool;
    var phi_16311_: bool;
    var phi_16318_: bool;
    var phi_21533_: f32;
    var phi_21530_: i32;
    var phi_21539_: f32;
    var phi_21536_: i32;
    var local_80: f32;
    var phi_21540_: f32;
    var phi_16388_: bool;
    var phi_21518_: i32;
    var phi_21517_: i32;
    var phi_21515_: f32;
    var phi_21522_: f32;
    var phi_21519_: i32;
    var phi_21528_: f32;
    var phi_21525_: i32;
    var local_81: f32;
    var phi_21529_: f32;
    var phi_21541_: f32;
    var phi_21542_: f32;
    var phi_21544_: vec3<f32>;
    var phi_21543_: i32;
    var local_82: vec3<f32>;
    var phi_21545_: vec3<f32>;
    var phi_21584_: f32;
    var phi_21585_: vec3<f32>;
    var phi_13650_: bool;
    var phi_17458_: bool;
    var phi_17465_: bool;
    var phi_17472_: bool;
    var phi_17479_: bool;
    var phi_21625_: f32;
    var phi_21622_: i32;
    var phi_21631_: f32;
    var phi_21628_: i32;
    var local_83: f32;
    var phi_21632_: f32;
    var phi_17549_: bool;
    var phi_21610_: i32;
    var phi_21609_: i32;
    var phi_21607_: f32;
    var phi_21614_: f32;
    var phi_21611_: i32;
    var phi_21620_: f32;
    var phi_21617_: i32;
    var local_84: f32;
    var phi_21621_: f32;
    var phi_21633_: f32;
    var phi_21636_: vec3<f32>;
    var phi_21635_: vec3<f32>;
    var phi_21634_: i32;
    var local_85: bool;
    var phi_18215_: bool;
    var phi_18222_: bool;
    var phi_18229_: bool;
    var phi_18236_: bool;
    var phi_21655_: f32;
    var phi_21652_: i32;
    var phi_21661_: f32;
    var phi_21658_: i32;
    var local_86: f32;
    var phi_21662_: f32;
    var local_87: u32;
    var phi_18306_: bool;
    var phi_21640_: i32;
    var phi_21639_: i32;
    var phi_21637_: f32;
    var phi_21644_: f32;
    var phi_21641_: i32;
    var phi_21650_: f32;
    var phi_21647_: i32;
    var local_88: f32;
    var phi_21651_: f32;
    var phi_21663_: f32;
    var phi_21696_: vec3<f32>;
    var phi_21697_: vec3<f32>;
    var phi_22419_: vec3<f32>;
    var phi_21489_: vec3<f32>;
    var phi_21477_: vec3<f32>;
    var phi_21444_: vec3<f32>;
    var phi_21443_: i32;
    var local_89: vec3<f32>;
    var phi_21445_: i32;
    var phi_21446_: i32;
    var phi_21452_: i32;
    var phi_21453_: i32;
    var phi_21466_: vec3<f32>;
    var phi_21459_: vec3<f32>;
    var phi_21467_: vec2<f32>;
    var phi_22047_: vec3<f32>;
    var phi_21905_: vec3<f32>;
    var phi_22042_: vec3<f32>;
    var phi_21902_: vec3<f32>;
    var phi_22035_: f32;
    var phi_22038_: f32;
    var phi_22053_: vec3<f32>;
    var phi_5708_: bool;
    var phi_22054_: f32;
    var phi_22252_: vec2<f32>;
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

    let _e386 = global_7.member_2;
    let _e388 = global_24;
    let _e392 = global_7.member_2[2u];
    let _e395 = global_7.member_3;
    let _e400 = global_7.member_3[2u];
    let _e402 = vec2<f32>((dot(_e386.xy, _e388) + _e392), (dot(_e395.xy, _e388) + _e400));
    let _e405 = global_7.member_7[0u];
    let _e406 = (_e405 > 0f);
    if _e406 {
        let _e409 = global_7.member_7[1u];
        let _e410 = global_11;
        let _e411 = global_12;
        let _e412 = global_13;
        let _e415 = global_8;
        let _e418 = normalize((transpose(mat3x3<f32>(_e410, _e411, _e412)) * normalize(_e415)));
        let _e421 = max((abs(_e418) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e422 = (_e421 * _e421);
        let _e430 = (_e422 / vec3(max(((_e422.x + _e422.y) + _e422.z), 0.00000001f)));
        let _e431 = global_10;
        let _e432 = (_e431 * _e405);
        let _e433 = dpdx(_e431);
        let _e434 = (_e433 * _e405);
        let _e435 = dpdy(_e431);
        let _e436 = (_e435 * _e405);
        let _e438 = global_7.member_7;
        let _e439 = _e438.zw;
        let _e442 = ((_e409 > 0.5f) && (_e409 < 1.5f));
        if _e442 {
            phi_20369_ = _e432.yz;
        } else {
            phi_20369_ = vec2<f32>(_e432.z, -(_e432.y));
        }
        let _e449 = phi_20369_;
        let _e450 = (_e449 + _e439);
        let _e451 = (_e409 > 1.5f);
        if _e451 {
            phi_20370_ = _e432.zx;
        } else {
            phi_20370_ = _e432.xz;
        }
        let _e455 = phi_20370_;
        let _e456 = (_e455 + _e439);
        if _e442 {
            phi_20371_ = _e432.yx;
        } else {
            phi_20371_ = vec2<f32>(_e432.x, -(_e432.y));
        }
        let _e463 = phi_20371_;
        let _e464 = (_e463 + _e439);
        if _e442 {
            phi_20372_ = _e434.yz;
        } else {
            phi_20372_ = vec2<f32>(_e434.z, -(_e434.y));
        }
        let _e471 = phi_20372_;
        if _e442 {
            phi_20373_ = _e436.yz;
        } else {
            phi_20373_ = vec2<f32>(_e436.z, -(_e436.y));
        }
        let _e478 = phi_20373_;
        let _e483 = vec4<f32>(_e471.x, _e471.y, _e478.x, _e478.y);
        if _e451 {
            phi_20374_ = _e434.zx;
        } else {
            phi_20374_ = _e434.xz;
        }
        let _e487 = phi_20374_;
        if _e451 {
            phi_20375_ = _e436.zx;
        } else {
            phi_20375_ = _e436.xz;
        }
        let _e491 = phi_20375_;
        let _e496 = vec4<f32>(_e487.x, _e487.y, _e491.x, _e491.y);
        if _e442 {
            phi_20376_ = _e434.yx;
        } else {
            phi_20376_ = vec2<f32>(_e434.x, -(_e434.y));
        }
        let _e503 = phi_20376_;
        if _e442 {
            phi_20377_ = _e436.yx;
        } else {
            phi_20377_ = vec2<f32>(_e436.x, -(_e436.y));
        }
        let _e510 = phi_20377_;
        let _e515 = vec4<f32>(_e503.x, _e503.y, _e510.x, _e510.y);
        phi_20378_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e430.x > 0f) {
            let _e520 = textureSampleGrad(global_25, global_4, _e450, _e483.xy, _e483.zw);
            phi_20378_ = (_e520 * _e430.x);
        }
        let _e523 = phi_20378_;
        phi_20379_ = _e523;
        if (_e430.y > 0f) {
            let _e528 = textureSampleGrad(global_25, global_4, _e456, _e496.xy, _e496.zw);
            phi_20379_ = (_e523 + (_e528 * _e430.y));
        }
        let _e532 = phi_20379_;
        phi_20380_ = _e532;
        if (_e430.z > 0f) {
            let _e537 = textureSampleGrad(global_25, global_4, _e464, _e515.xy, _e515.zw);
            phi_20380_ = (_e532 + (_e537 * _e430.z));
        }
        let _e541 = phi_20380_;
        phi_20551_ = _e515;
        phi_20529_ = _e464;
        phi_20502_ = _e496;
        phi_20482_ = _e456;
        phi_20457_ = _e483;
        phi_20438_ = _e450;
        phi_20419_ = _e430;
        phi_20399_ = _e418;
        phi_20381_ = _e541;
    } else {
        let _e542 = textureSample(global_25, global_4, _e402);
        phi_20551_ = vec4<f32>();
        phi_20529_ = vec2<f32>();
        phi_20502_ = vec4<f32>();
        phi_20482_ = vec2<f32>();
        phi_20457_ = vec4<f32>();
        phi_20438_ = vec2<f32>();
        phi_20419_ = vec3<f32>();
        phi_20399_ = vec3<f32>();
        phi_20381_ = _e542;
    }
    let _e544 = phi_20551_;
    let _e546 = phi_20529_;
    let _e548 = phi_20502_;
    let _e550 = phi_20482_;
    let _e552 = phi_20457_;
    let _e554 = phi_20438_;
    let _e556 = phi_20419_;
    let _e558 = phi_20399_;
    let _e560 = phi_20381_;
    let _e561 = global_26;
    let _e562 = _e561.xyz;
    let _e564 = global_7.member;
    let _e567 = _e560.xyz;
    let _e568 = ((_e562 * _e564.xyz) * _e567);
    let _e570 = global_26[3u];
    let _e573 = global_7.member[3u];
    let _e579 = global_7.member_1[0u];
    phi_20384_ = _e568;
    if (_e579 > 0.5f) {
        let _e581 = global_16;
        let _e584 = floor((_e581.xz * vec2<f32>(0.5f, 0.5f)));
        let _e588 = abs((_e584.x + _e584.y));
        phi_20384_ = (_e568 * select(0.75f, 1f, ((_e588 - (floor((_e588 / 2f)) * 2f)) < 0.5f)));
    }
    let _e597 = phi_20384_;
    let _e600 = global_7.member_3[3u];
    phi_21180_ = vec2<f32>(0f, 0f);
    phi_21121_ = 0f;
    phi_20666_ = _e597;
    if (_e600 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e605 = global_7.member_2[3u];
                let _e607 = vec4<f32>(_e605, _e600, 0f, 0f).xyy;
                let _e609 = floor((_e607 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e611 = (_e607 - (_e609 * 65536f));
                let _e613 = floor((_e611 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e615 = (_e611 - (_e613 * 256f));
                let _e627 = (_e609.y - 128f);
                let _e634 = (floor((_e627 * 0.03125f)) * 0.33333334f);
                let _e638 = global_8;
                let _e639 = normalize(_e638);
                let _e640 = global_9;
                let _e641 = _e640.xyz;
                let _e642 = dot(_e639, _e641);
                let _e648 = ((_e642 / max(length((_e641 - (_e639 * _e642))), 0.000001f)) * 25.5f);
                local_47 = ((vec3<f32>(_e615.x, _e613.x, _e609.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_90 = (vec2<f32>(_e615.y, _e613.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e648) < -2f) {
                    phi_20382_ = 0f;
                    break;
                }
                let _e651 = global_10;
                let _e652 = (_e651 * (4f * exp2(((_e627 - (floor((_e627 / 32f)) * 32f)) * 0.33333334f))));
                let _e653 = floor(_e652);
                let _e654 = (_e652 - _e653);
                let _e658 = ((_e654 * _e654) * (vec3<f32>(3f, 3f, 3f) - (_e654 * 2f)));
                let _e660 = bitcast<vec3<u32>>(vec3<i32>(_e653));
                let _e669 = ((((_e660.x * 1597334677u) ^ (_e660.y * 3812015801u)) ^ (_e660.z * 2798796415u)) * 1597334677u);
                let _e678 = bitcast<vec3<u32>>(vec3<i32>((_e653 + vec3<f32>(1f, 0f, 0f))));
                let _e687 = ((((_e678.x * 1597334677u) ^ (_e678.y * 3812015801u)) ^ (_e678.z * 2798796415u)) * 1597334677u);
                let _e698 = bitcast<vec3<u32>>(vec3<i32>((_e653 + vec3<f32>(0f, 1f, 0f))));
                let _e707 = ((((_e698.x * 1597334677u) ^ (_e698.y * 3812015801u)) ^ (_e698.z * 2798796415u)) * 1597334677u);
                let _e716 = bitcast<vec3<u32>>(vec3<i32>((_e653 + vec3<f32>(1f, 1f, 0f))));
                let _e725 = ((((_e716.x * 1597334677u) ^ (_e716.y * 3812015801u)) ^ (_e716.z * 2798796415u)) * 1597334677u);
                let _e737 = bitcast<vec3<u32>>(vec3<i32>((_e653 + vec3<f32>(0f, 0f, 1f))));
                let _e746 = ((((_e737.x * 1597334677u) ^ (_e737.y * 3812015801u)) ^ (_e737.z * 2798796415u)) * 1597334677u);
                let _e755 = bitcast<vec3<u32>>(vec3<i32>((_e653 + vec3<f32>(1f, 0f, 1f))));
                let _e764 = ((((_e755.x * 1597334677u) ^ (_e755.y * 3812015801u)) ^ (_e755.z * 2798796415u)) * 1597334677u);
                let _e774 = bitcast<vec3<u32>>(vec3<i32>((_e653 + vec3<f32>(0f, 1f, 1f))));
                let _e783 = ((((_e774.x * 1597334677u) ^ (_e774.y * 3812015801u)) ^ (_e774.z * 2798796415u)) * 1597334677u);
                let _e792 = bitcast<vec3<u32>>(vec3<i32>((_e653 + vec3<f32>(1f, 1f, 1f))));
                let _e801 = ((((_e792.x * 1597334677u) ^ (_e792.y * 3812015801u)) ^ (_e792.z * 2798796415u)) * 1597334677u);
                let _e814 = ((_e652 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e815 = floor(_e814);
                let _e816 = (_e814 - _e815);
                let _e820 = ((_e816 * _e816) * (vec3<f32>(3f, 3f, 3f) - (_e816 * 2f)));
                let _e822 = bitcast<vec3<u32>>(vec3<i32>(_e815));
                let _e831 = ((((_e822.x * 1597334677u) ^ (_e822.y * 3812015801u)) ^ (_e822.z * 2798796415u)) * 1597334677u);
                let _e840 = bitcast<vec3<u32>>(vec3<i32>((_e815 + vec3<f32>(1f, 0f, 0f))));
                let _e849 = ((((_e840.x * 1597334677u) ^ (_e840.y * 3812015801u)) ^ (_e840.z * 2798796415u)) * 1597334677u);
                let _e860 = bitcast<vec3<u32>>(vec3<i32>((_e815 + vec3<f32>(0f, 1f, 0f))));
                let _e869 = ((((_e860.x * 1597334677u) ^ (_e860.y * 3812015801u)) ^ (_e860.z * 2798796415u)) * 1597334677u);
                let _e878 = bitcast<vec3<u32>>(vec3<i32>((_e815 + vec3<f32>(1f, 1f, 0f))));
                let _e887 = ((((_e878.x * 1597334677u) ^ (_e878.y * 3812015801u)) ^ (_e878.z * 2798796415u)) * 1597334677u);
                let _e899 = bitcast<vec3<u32>>(vec3<i32>((_e815 + vec3<f32>(0f, 0f, 1f))));
                let _e908 = ((((_e899.x * 1597334677u) ^ (_e899.y * 3812015801u)) ^ (_e899.z * 2798796415u)) * 1597334677u);
                let _e917 = bitcast<vec3<u32>>(vec3<i32>((_e815 + vec3<f32>(1f, 0f, 1f))));
                let _e926 = ((((_e917.x * 1597334677u) ^ (_e917.y * 3812015801u)) ^ (_e917.z * 2798796415u)) * 1597334677u);
                let _e936 = bitcast<vec3<u32>>(vec3<i32>((_e815 + vec3<f32>(0f, 1f, 1f))));
                let _e945 = ((((_e936.x * 1597334677u) ^ (_e936.y * 3812015801u)) ^ (_e936.z * 2798796415u)) * 1597334677u);
                let _e954 = bitcast<vec3<u32>>(vec3<i32>((_e815 + vec3<f32>(1f, 1f, 1f))));
                let _e963 = ((((_e954.x * 1597334677u) ^ (_e954.y * 3812015801u)) ^ (_e954.z * 2798796415u)) * 1597334677u);
                let _e976 = mix(0.45f, 0.05f, _e634);
                phi_20382_ = smoothstep(-(_e976), _e976, ((_e648 + -24.45f) + ((((mix(mix(mix((f32(((_e669 ^ (_e669 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e687 ^ (_e687 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e658.x), mix((f32(((_e707 ^ (_e707 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e725 ^ (_e725 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e658.x), _e658.y), mix(mix((f32(((_e746 ^ (_e746 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e764 ^ (_e764 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e658.x), mix((f32(((_e783 ^ (_e783 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e801 ^ (_e801 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e658.x), _e658.y), _e658.z) * 0.65f) + (mix(mix(mix((f32(((_e831 ^ (_e831 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e849 ^ (_e849 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e820.x), mix((f32(((_e869 ^ (_e869 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e887 ^ (_e887 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e820.x), _e820.y), mix(mix((f32(((_e908 ^ (_e908 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e926 ^ (_e926 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e820.x), mix((f32(((_e945 ^ (_e945 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e963 ^ (_e963 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e820.x), _e820.y), _e820.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e634))));
                break;
            }
        }
        let _e985 = phi_20382_;
        let _e987 = local_47;
        let _e7742 = local_90;
        phi_21180_ = _e7742;
        phi_21121_ = _e985;
        phi_20666_ = mix(_e597, ((_e562 * _e987) * mix(vec3<f32>(1f, 1f, 1f), (_e567 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e985));
    }
    let _e995 = phi_21180_;
    let _e997 = phi_21121_;
    let _e999 = phi_20666_;
    let _e1000 = global_8;
    let _e1001 = normalize(_e1000);
    let _e1004 = global_7.member_6[3u];
    let _e1005 = (_e1004 < -0.5f);
    phi_21019_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_20396_ = _e558;
    phi_20388_ = _e1001;
    if _e1005 {
        let _e1006 = textureSample(global_27, global_4, _e388);
        let _e1007 = global_9;
        let _e1008 = _e1007.xyz;
        let _e1011 = (_e1008 - (_e1001 * dot(_e1001, _e1008)));
        phi_20387_ = _e1001;
        if (dot(_e1011, _e1011) > 0.000000000001f) {
            let _e1014 = normalize(_e1011);
            let _e1017 = global_9[3u];
            phi_20387_ = normalize((((_e1014 * ((_e1006.x * 2f) - 1f)) + ((cross(_e1001, _e1014) * select(1f, -1f, (_e1017 < 0f))) * ((_e1006.y * 2f) - 1f))) + (_e1001 * ((_e1006.z * 2f) - 1f))));
        }
        let _e1037 = phi_20387_;
        phi_20414_ = _e558;
        if _e406 {
            let _e1038 = global_11;
            let _e1039 = global_12;
            let _e1040 = global_13;
            phi_20414_ = normalize((transpose(mat3x3<f32>(_e1038, _e1039, _e1040)) * _e1037));
        }
        let _e1046 = phi_20414_;
        phi_21019_ = _e1006;
        phi_20396_ = _e1046;
        phi_20388_ = _e1037;
    }
    let _e1048 = phi_21019_;
    let _e1050 = phi_20396_;
    let _e1052 = phi_20388_;
    let _e1055 = global_7.member_6[1u];
    let _e1056 = (_e1055 > 0.5f);
    if (_e1056 && _e406) {
        let _e1060 = global_7.member_7[1u];
        let _e1063 = ((_e1060 > 0.5f) && (_e1060 < 1.5f));
        let _e1065 = sign((_e1050 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_20520_ = vec3<f32>(0f, 0f, 0f);
        if (_e556.x > 0f) {
            let _e1068 = vec3(_e1063);
            let _e1069 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1068);
            let _e1070 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1068);
            let _e1072 = vec3<f32>(_e1065.x, 0f, 0f);
            let _e1075 = textureSampleGrad(global_14, global_4, _e554, _e552.xy, _e552.zw);
            let _e1078 = global_7.member_6[2u];
            if (_e1078 > 0.5f) {
                if (_e1078 > 1.5f) {
                    phi_20469_ = _e1075.xw;
                } else {
                    phi_20469_ = _e1075.xy;
                }
                let _e1084 = phi_20469_;
                let _e1086 = ((_e1084 * 2f) - vec2<f32>(1f, 1f));
                phi_20470_ = vec3<f32>(_e1086.x, _e1086.y, sqrt(clamp((1f - dot(_e1086, _e1086)), 0f, 1f)));
            } else {
                phi_20470_ = ((_e1075.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1098 = phi_20470_;
            let _e1101 = global_7.member_4[2u];
            let _e1103 = (_e1098.xy * _e1101);
            let _e1108 = vec3<f32>(_e1103.x, _e1098.y, _e1098.z);
            let _e1118 = (vec3<f32>(dot(_e1050, _e1069), dot(_e1050, _e1070), dot(_e1050, _e1072)) + vec3<f32>(0f, 0f, 1f));
            let _e1119 = (vec3<f32>(_e1108.x, _e1103.y, _e1108.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1125 = (((_e1118 * dot(_e1118, _e1119)) / vec3(_e1118.z)) - _e1119);
            phi_20520_ = ((((_e1069 * _e1125.x) + (_e1070 * _e1125.y)) + (_e1072 * _e1125.z)) * _e556.x);
        }
        let _e1136 = phi_20520_;
        phi_20569_ = _e1136;
        if (_e556.y > 0f) {
            let _e1140 = vec3((_e1060 > 1.5f));
            let _e1141 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1140);
            let _e1142 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1140);
            let _e1144 = vec3<f32>(0f, _e1065.y, 0f);
            let _e1147 = textureSampleGrad(global_14, global_4, _e550, _e548.xy, _e548.zw);
            let _e1150 = global_7.member_6[2u];
            if (_e1150 > 0.5f) {
                if (_e1150 > 1.5f) {
                    phi_20513_ = _e1147.xw;
                } else {
                    phi_20513_ = _e1147.xy;
                }
                let _e1156 = phi_20513_;
                let _e1158 = ((_e1156 * 2f) - vec2<f32>(1f, 1f));
                phi_20514_ = vec3<f32>(_e1158.x, _e1158.y, sqrt(clamp((1f - dot(_e1158, _e1158)), 0f, 1f)));
            } else {
                phi_20514_ = ((_e1147.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1170 = phi_20514_;
            let _e1173 = global_7.member_4[2u];
            let _e1175 = (_e1170.xy * _e1173);
            let _e1180 = vec3<f32>(_e1175.x, _e1170.y, _e1170.z);
            let _e1190 = (vec3<f32>(dot(_e1050, _e1141), dot(_e1050, _e1142), dot(_e1050, _e1144)) + vec3<f32>(0f, 0f, 1f));
            let _e1191 = (vec3<f32>(_e1180.x, _e1175.y, _e1180.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1197 = (((_e1190 * dot(_e1190, _e1191)) / vec3(_e1190.z)) - _e1191);
            phi_20569_ = (_e1136 + ((((_e1141 * _e1197.x) + (_e1142 * _e1197.y)) + (_e1144 * _e1197.z)) * _e556.y));
        }
        let _e1209 = phi_20569_;
        phi_20570_ = _e1209;
        if (_e556.z > 0f) {
            let _e1212 = vec3(_e1063);
            let _e1213 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1212);
            let _e1214 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1212);
            let _e1216 = vec3<f32>(0f, 0f, _e1065.z);
            let _e1219 = textureSampleGrad(global_14, global_4, _e546, _e544.xy, _e544.zw);
            let _e1222 = global_7.member_6[2u];
            if (_e1222 > 0.5f) {
                if (_e1222 > 1.5f) {
                    phi_20562_ = _e1219.xw;
                } else {
                    phi_20562_ = _e1219.xy;
                }
                let _e1228 = phi_20562_;
                let _e1230 = ((_e1228 * 2f) - vec2<f32>(1f, 1f));
                phi_20563_ = vec3<f32>(_e1230.x, _e1230.y, sqrt(clamp((1f - dot(_e1230, _e1230)), 0f, 1f)));
            } else {
                phi_20563_ = ((_e1219.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1242 = phi_20563_;
            let _e1245 = global_7.member_4[2u];
            let _e1247 = (_e1242.xy * _e1245);
            let _e1252 = vec3<f32>(_e1247.x, _e1242.y, _e1242.z);
            let _e1262 = (vec3<f32>(dot(_e1050, _e1213), dot(_e1050, _e1214), dot(_e1050, _e1216)) + vec3<f32>(0f, 0f, 1f));
            let _e1263 = (vec3<f32>(_e1252.x, _e1247.y, _e1252.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1269 = (((_e1262 * dot(_e1262, _e1263)) / vec3(_e1262.z)) - _e1263);
            phi_20570_ = (_e1209 + ((((_e1213 * _e1269.x) + (_e1214 * _e1269.y)) + (_e1216 * _e1269.z)) * _e556.z));
        }
        let _e1281 = phi_20570_;
        let _e1282 = global_11;
        let _e1283 = global_12;
        let _e1284 = global_13;
        let _e1287 = cross(_e1282, _e1283);
        phi_20574_ = normalize(((mat3x3<f32>(cross(_e1283, _e1284), cross(_e1284, _e1282), _e1287) * _e1281) * select(1f, -1f, (dot(_e1287, _e1284) < 0f))));
    } else {
        phi_20575_ = _e1052;
        if _e1056 {
            let _e1295 = global_9;
            let _e1296 = _e1295.xyz;
            let _e1299 = (_e1296 - (_e1052 * dot(_e1052, _e1296)));
            phi_20576_ = _e1052;
            if (dot(_e1299, _e1299) > 0.000000000001f) {
                let _e1302 = normalize(_e1299);
                let _e1305 = global_9[3u];
                let _e1309 = textureSample(global_14, global_4, _e402);
                let _e1312 = global_7.member_6[2u];
                if (_e1312 > 0.5f) {
                    if (_e1312 > 1.5f) {
                        phi_20390_ = _e1309.xw;
                    } else {
                        phi_20390_ = _e1309.xy;
                    }
                    let _e1318 = phi_20390_;
                    let _e1320 = ((_e1318 * 2f) - vec2<f32>(1f, 1f));
                    phi_20391_ = vec3<f32>(_e1320.x, _e1320.y, sqrt(clamp((1f - dot(_e1320, _e1320)), 0f, 1f)));
                } else {
                    phi_20391_ = ((_e1309.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1332 = phi_20391_;
                let _e1335 = global_7.member_4[2u];
                let _e1337 = (_e1332.xy * _e1335);
                phi_20576_ = normalize((((_e1302 * _e1337.x) + ((cross(_e1052, _e1302) * select(1f, -1f, (_e1305 < 0f))) * _e1337.y)) + (_e1052 * _e1332.z)));
            }
            let _e1348 = phi_20576_;
            phi_20575_ = _e1348;
        }
        let _e1350 = phi_20575_;
        phi_20574_ = _e1350;
    }
    let _e1352 = phi_20574_;
    let _e1355 = global_7.member_5[3u];
    let _e1356 = (_e1355 > 0.5f);
    if _e1356 {
        let _e1359 = global_7.member_1[2u];
        phi_20571_ = clamp(_e1359, 0f, 1f);
    } else {
        phi_20571_ = 0f;
    }
    let _e1362 = phi_20571_;
    phi_5226_ = _e1356;
    if _e1356 {
        let _e1363 = global_23;
        phi_5226_ = !(_e1363);
    }
    let _e1366 = phi_5226_;
    phi_21249_ = _e1352;
    if (_e1366 && (_e1362 <= 0f)) {
        phi_21249_ = -(_e1352);
    }
    let _e1371 = phi_21249_;
    let _e1373 = global.member_4;
    let _e1375 = normalize(_e1373.xyz);
    let _e1377 = global.member_6;
    let _e1378 = _e1377.xyz;
    let _e1379 = global_16;
    let _e1380 = (_e1378 - _e1379);
    let _e1381 = normalize(_e1380);
    let _e1383 = normalize((_e1375 + _e1381));
    let _e1384 = global_23;
    let _e1386 = (_e1001 * select(-1f, 1f, _e1384));
    let _e1388 = global_28[0u];
    let _e1389 = (_e1388 > 0.5f);
    let _e1392 = global.member_5[3u];
    phi_21288_ = 1f;
    phi_21231_ = _e999;
    if ((_e1392 > 0.5f) && _e1389) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1398 = global.member_21[0u];
                let _e1399 = i32(_e1398);
                let _e1401 = global.member_20;
                let _e1406 = global.member_20[3u];
                let _e1407 = (dot(_e1401.xyz, _e1379) + _e1406);
                phi_20577_ = 0i;
                loop {
                    let _e1409 = phi_20577_;
                    local_48 = _e1409;
                    local_49 = _e1409;
                    local_50 = _e1409;
                    local_51 = _e1409;
                    local_52 = _e1409;
                    local_53 = _e1409;
                    local_55 = _e1409;
                    local_56 = _e1409;
                    local_57 = _e1409;
                    let _e1411 = (_e1409 < (_e1399 - 1i));
                    phi_7439_ = _e1411;
                    if _e1411 {
                        let _e1414 = global.member_16[_e1409];
                        phi_7439_ = (_e1407 > _e1414);
                    }
                    let _e1417 = phi_7439_;
                    if _e1417 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_20577_ = (_e1409 + 1i);
                    }
                }
                let _e1421 = local_48;
                let _e1423 = global.member_16[_e1421];
                if (_e1407 > _e1423) {
                    phi_20633_ = vec3<f32>(1f, 1f, 1f);
                    phi_20632_ = 1f;
                    break;
                }
                let _e1427 = local_49;
                let _e1429 = global.member_18[_e1427];
                let _e1431 = (_e1379 + (_e1386 * _e1429));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1435 = local_50;
                        let _e1437 = global.member_14[_e1435];
                        let _e1442 = (_e1437 * vec4<f32>(_e1431.x, _e1431.y, _e1431.z, 1f));
                        let _e1444 = (_e1442.x < 0f);
                        phi_7552_ = _e1444;
                        if !(_e1444) {
                            phi_7552_ = (_e1442.x > 1f);
                        }
                        let _e1448 = phi_7552_;
                        phi_7559_ = _e1448;
                        if !(_e1448) {
                            phi_7559_ = (_e1442.y < 0f);
                        }
                        let _e1453 = phi_7559_;
                        phi_7566_ = _e1453;
                        if !(_e1453) {
                            phi_7566_ = (_e1442.y > 1f);
                        }
                        let _e1458 = phi_7566_;
                        if _e1458 {
                            phi_20590_ = 1f;
                            break;
                        }
                        let _e1460 = local_51;
                        let _e1464 = local_52;
                        let _e1470 = global.member_23;
                        let _e1471 = _e1470.xy;
                        let _e1472 = (vec2<f32>(f32((_e1460 & 1i)), f32((_e1464 >> bitcast<u32>(1i)))) * _e1471);
                        let _e1477 = local_53;
                        let _e1479 = global.member_19[_e1477];
                        let _e1480 = (min(_e1442.z, 1f) - _e1479);
                        let _e1483 = global.member_22;
                        let _e1484 = _e1483.xy;
                        let _e1485 = (_e1484 * 0.5f);
                        let _e1487 = (_e1472 + (_e1442.xy * _e1471));
                        let _e1488 = (_e1472 + _e1485);
                        let _e1490 = ((_e1472 + _e1471) - _e1485);
                        let _e1495 = vec4<f32>(_e1488.x, _e1488.y, _e1490.x, _e1490.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1499 = global.member_22[2u];
                                let _e1500 = i32(_e1499);
                                if (_e1500 <= 0i) {
                                    let _e1504 = clamp(_e1487, _e1495.xy, _e1495.zw);
                                    let _e1509 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1504.x, _e1504.y, _e1480).xy, _e1480);
                                    phi_20589_ = _e1509;
                                    break;
                                }
                                let _e1511 = ((_e1487 / _e1484) + vec2<f32>(0.5f, 0.5f));
                                let _e1512 = floor(_e1511);
                                let _e1513 = (_e1511 - _e1512);
                                let _e1515 = (_e1500 == 1i);
                                if _e1515 {
                                    let _e1516 = (_e1513 * 2f);
                                    local_43[0i] = (vec2<f32>(3f, 3f) - _e1516);
                                    local_43[1i] = (vec2<f32>(1f, 1f) + _e1516);
                                    let _e1522 = local_43[0i];
                                    local_44[0i] = (((vec2<f32>(2f, 2f) - _e1513) / _e1522) - vec2<f32>(1f, 1f));
                                    let _e1526 = local_43[1i];
                                    local_44[1i] = ((_e1513 / _e1526) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1530 = (_e1513 * 3f);
                                    local_43[0i] = (vec2<f32>(4f, 4f) - _e1530);
                                    local_43[1i] = vec2<f32>(7f, 7f);
                                    local_43[2i] = (vec2<f32>(1f, 1f) + _e1530);
                                    let _e1538 = local_43[0i];
                                    local_44[0i] = (((vec2<f32>(3f, 3f) - (_e1513 * 2f)) / _e1538) - vec2<f32>(2f, 2f));
                                    let _e1543 = local_43[1i];
                                    local_44[1i] = ((vec2<f32>(3f, 3f) + _e1513) / _e1543);
                                    let _e1546 = local_43[2i];
                                    local_44[2i] = ((_e1513 / _e1546) + vec2<f32>(2f, 2f));
                                }
                                let _e1551 = select(3i, 2i, _e1515);
                                phi_20582_ = 0f;
                                phi_20579_ = 0i;
                                loop {
                                    let _e1553 = phi_20582_;
                                    let _e1555 = phi_20579_;
                                    local_54 = _e1553;
                                    if (_e1555 < _e1551) {
                                        phi_20588_ = _e1553;
                                        phi_20585_ = 0i;
                                        loop {
                                            let _e1558 = phi_20588_;
                                            let _e1560 = phi_20585_;
                                            local_91 = _e1558;
                                            if (_e1560 < _e1551) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1564 = local_44[_e1560][0u];
                                                let _e1567 = local_44[_e1555][1u];
                                                let _e1573 = clamp((_e1484 * ((_e1512 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1564, _e1567))), _e1495.xy, _e1495.zw);
                                                let _e1576 = local_43[_e1560][0u];
                                                let _e1579 = local_43[_e1555][1u];
                                                let _e1585 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1573.x, _e1573.y, _e1480).xy, _e1480);
                                                phi_20588_ = (_e1558 + ((_e1576 * _e1579) * _e1585));
                                                phi_20585_ = (_e1560 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e7780 = local_91;
                                        phi_20582_ = _e7780;
                                        phi_20579_ = (_e1555 + 1i);
                                    }
                                }
                                let _e1591 = local_54;
                                phi_20589_ = (_e1591 * select(0.0069444445f, 0.0625f, _e1515));
                                break;
                            }
                        }
                        let _e1594 = phi_20589_;
                        phi_20590_ = _e1594;
                        break;
                    }
                }
                let _e1596 = phi_20590_;
                local_45 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1598 = local_55;
                let _e1600 = local_45[_e1598];
                let _e1603 = local_56;
                let _e1605 = global.member_17[_e1603];
                phi_20630_ = _e1596;
                phi_20627_ = _e1600;
                if (_e1407 > _e1605) {
                    let _e1609 = ((_e1407 - _e1605) / (_e1423 - _e1605));
                    let _e1611 = local_57;
                    let _e1612 = (_e1611 + 1i);
                    if (_e1612 < _e1399) {
                        let _e1616 = global.member_18[_e1612];
                        let _e1618 = (_e1379 + (_e1386 * _e1616));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1622 = global.member_14[_e1612];
                                let _e1627 = (_e1622 * vec4<f32>(_e1618.x, _e1618.y, _e1618.z, 1f));
                                let _e1629 = (_e1627.x < 0f);
                                phi_7839_ = _e1629;
                                if !(_e1629) {
                                    phi_7839_ = (_e1627.x > 1f);
                                }
                                let _e1633 = phi_7839_;
                                phi_7846_ = _e1633;
                                if !(_e1633) {
                                    phi_7846_ = (_e1627.y < 0f);
                                }
                                let _e1638 = phi_7846_;
                                phi_7853_ = _e1638;
                                if !(_e1638) {
                                    phi_7853_ = (_e1627.y > 1f);
                                }
                                let _e1643 = phi_7853_;
                                if _e1643 {
                                    phi_20610_ = 1f;
                                    break;
                                }
                                let _e1651 = global.member_23;
                                let _e1652 = _e1651.xy;
                                let _e1653 = (vec2<f32>(f32((_e1612 & 1i)), f32((_e1612 >> bitcast<u32>(1i)))) * _e1652);
                                let _e1658 = global.member_19[_e1612];
                                let _e1659 = (min(_e1627.z, 1f) - _e1658);
                                let _e1662 = global.member_22;
                                let _e1663 = _e1662.xy;
                                let _e1664 = (_e1663 * 0.5f);
                                let _e1666 = (_e1653 + (_e1627.xy * _e1652));
                                let _e1667 = (_e1653 + _e1664);
                                let _e1669 = ((_e1653 + _e1652) - _e1664);
                                let _e1674 = vec4<f32>(_e1667.x, _e1667.y, _e1669.x, _e1669.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1678 = global.member_22[2u];
                                        let _e1679 = i32(_e1678);
                                        if (_e1679 <= 0i) {
                                            let _e1683 = clamp(_e1666, _e1674.xy, _e1674.zw);
                                            let _e1688 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1683.x, _e1683.y, _e1659).xy, _e1659);
                                            phi_20609_ = _e1688;
                                            break;
                                        }
                                        let _e1690 = ((_e1666 / _e1663) + vec2<f32>(0.5f, 0.5f));
                                        let _e1691 = floor(_e1690);
                                        let _e1692 = (_e1690 - _e1691);
                                        let _e1694 = (_e1679 == 1i);
                                        if _e1694 {
                                            let _e1695 = (_e1692 * 2f);
                                            local_41[0i] = (vec2<f32>(3f, 3f) - _e1695);
                                            local_41[1i] = (vec2<f32>(1f, 1f) + _e1695);
                                            let _e1701 = local_41[0i];
                                            local_42[0i] = (((vec2<f32>(2f, 2f) - _e1692) / _e1701) - vec2<f32>(1f, 1f));
                                            let _e1705 = local_41[1i];
                                            local_42[1i] = ((_e1692 / _e1705) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1709 = (_e1692 * 3f);
                                            local_41[0i] = (vec2<f32>(4f, 4f) - _e1709);
                                            local_41[1i] = vec2<f32>(7f, 7f);
                                            local_41[2i] = (vec2<f32>(1f, 1f) + _e1709);
                                            let _e1717 = local_41[0i];
                                            local_42[0i] = (((vec2<f32>(3f, 3f) - (_e1692 * 2f)) / _e1717) - vec2<f32>(2f, 2f));
                                            let _e1722 = local_41[1i];
                                            local_42[1i] = ((vec2<f32>(3f, 3f) + _e1692) / _e1722);
                                            let _e1725 = local_41[2i];
                                            local_42[2i] = ((_e1692 / _e1725) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1730 = select(3i, 2i, _e1694);
                                        phi_20602_ = 0f;
                                        phi_20599_ = 0i;
                                        loop {
                                            let _e1732 = phi_20602_;
                                            let _e1734 = phi_20599_;
                                            local_58 = _e1732;
                                            if (_e1734 < _e1730) {
                                                phi_20608_ = _e1732;
                                                phi_20605_ = 0i;
                                                loop {
                                                    let _e1737 = phi_20608_;
                                                    let _e1739 = phi_20605_;
                                                    local_92 = _e1737;
                                                    if (_e1739 < _e1730) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1743 = local_42[_e1739][0u];
                                                        let _e1746 = local_42[_e1734][1u];
                                                        let _e1752 = clamp((_e1663 * ((_e1691 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1743, _e1746))), _e1674.xy, _e1674.zw);
                                                        let _e1755 = local_41[_e1739][0u];
                                                        let _e1758 = local_41[_e1734][1u];
                                                        let _e1764 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1752.x, _e1752.y, _e1659).xy, _e1659);
                                                        phi_20608_ = (_e1737 + ((_e1755 * _e1758) * _e1764));
                                                        phi_20605_ = (_e1739 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e7795 = local_92;
                                                phi_20602_ = _e7795;
                                                phi_20599_ = (_e1734 + 1i);
                                            }
                                        }
                                        let _e1770 = local_58;
                                        phi_20609_ = (_e1770 * select(0.0069444445f, 0.0625f, _e1694));
                                        break;
                                    }
                                }
                                let _e1773 = phi_20609_;
                                phi_20610_ = _e1773;
                                break;
                            }
                        }
                        let _e1775 = phi_20610_;
                        local_46 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1778 = local_46[_e1612];
                        phi_20631_ = mix(_e1596, _e1775, _e1609);
                        phi_20628_ = mix(_e1600, _e1778, vec3(_e1609));
                    } else {
                        phi_20631_ = mix(_e1596, 1f, _e1609);
                        phi_20628_ = _e1600;
                    }
                    let _e1783 = phi_20631_;
                    let _e1785 = phi_20628_;
                    phi_20630_ = _e1783;
                    phi_20627_ = _e1785;
                }
                let _e1787 = phi_20630_;
                let _e1789 = phi_20627_;
                let _e1792 = global.member_22[3u];
                phi_20633_ = select(vec3<f32>(1f, 1f, 1f), _e1789, vec3((_e1792 > 0.5f)));
                phi_20632_ = _e1787;
                break;
            }
        }
        let _e1797 = phi_20633_;
        let _e1799 = phi_20632_;
        phi_21288_ = _e1799;
        phi_21231_ = (_e999 * _e1797);
    }
    let _e1802 = phi_21288_;
    let _e1804 = phi_21231_;
    let _e1806 = global.member_5;
    let _e1810 = global.member_4[3u];
    let _e1811 = (_e1806.xyz * _e1810);
    if (_e1004 > 0.5f) {
        phi_20966_ = 1f;
    } else {
        let _e1815 = global_7.member_4[3u];
        if _e406 {
            phi_20889_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e556.x > 0f) {
                let _e1820 = textureSampleGrad(global_27, global_4, _e554, _e552.xy, _e552.zw);
                phi_20889_ = (_e1820 * _e556.x);
            }
            let _e1823 = phi_20889_;
            phi_20963_ = _e1823;
            if (_e556.y > 0f) {
                let _e1828 = textureSampleGrad(global_27, global_4, _e550, _e548.xy, _e548.zw);
                phi_20963_ = (_e1823 + (_e1828 * _e556.y));
            }
            let _e1832 = phi_20963_;
            phi_20964_ = _e1832;
            if (_e556.z > 0f) {
                let _e1837 = textureSampleGrad(global_27, global_4, _e546, _e544.xy, _e544.zw);
                phi_20964_ = (_e1832 + (_e1837 * _e556.z));
            }
            let _e1841 = phi_20964_;
            phi_20965_ = _e1841;
        } else {
            let _e1842 = textureSample(global_27, global_4, _e402);
            phi_20965_ = _e1842;
        }
        let _e1844 = phi_20965_;
        phi_20966_ = (1f + (_e1815 * (_e1844.x - 1f)));
    }
    let _e1850 = phi_20966_;
    phi_21058_ = _e1850;
    if _e1005 {
        let _e1853 = global_7.member_4[3u];
        if _e406 {
            phi_20991_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e556.x > 0f) {
                let _e1858 = textureSampleGrad(global_29, global_4, _e554, _e552.xy, _e552.zw);
                phi_20991_ = (_e1858 * _e556.x);
            }
            let _e1861 = phi_20991_;
            phi_21003_ = _e1861;
            if (_e556.y > 0f) {
                let _e1866 = textureSampleGrad(global_29, global_4, _e550, _e548.xy, _e548.zw);
                phi_21003_ = (_e1861 + (_e1866 * _e556.y));
            }
            let _e1870 = phi_21003_;
            phi_21004_ = _e1870;
            if (_e556.z > 0f) {
                let _e1875 = textureSampleGrad(global_29, global_4, _e546, _e544.xy, _e544.zw);
                phi_21004_ = (_e1870 + (_e1875 * _e556.z));
            }
            let _e1879 = phi_21004_;
            phi_21005_ = _e1879;
        } else {
            let _e1880 = textureSample(global_29, global_4, _e402);
            phi_21005_ = _e1880;
        }
        let _e1882 = phi_21005_;
        phi_21058_ = ((1f + (_e1853 * (_e1882.x - 1f))) * _e1048.w);
    }
    let _e1890 = phi_21058_;
    let _e1892 = global_9[3u];
    let _e1893 = abs(_e1892);
    phi_21302_ = _e1890;
    if (_e1893 > 0f) {
        phi_21302_ = (_e1890 * min(_e1893, 1f));
    }
    let _e1898 = phi_21302_;
    if !(_e1356) {
        let _e1900 = dot(_e1371, _e1375);
        let _e1907 = global_7.member_1[3u];
        let _e1911 = global_7.member_1[2u];
        let _e1918 = global.member_29[0u];
        if (_e1918 > 0.5f) {
            let _e1921 = global.member_29;
            let _e1928 = ((_e1921.z * _e1371.x) - (_e1921.w * _e1371.z));
            let _e1932 = ((_e1921.w * _e1371.x) + (_e1921.z * _e1371.z));
            let _e1936 = (1.092548f * _e1928);
            local_40 = array<f32, 9>(0.282095f, (0.488603f * _e1371.y), (0.488603f * _e1932), (0.488603f * _e1928), (_e1936 * _e1371.y), ((1.092548f * _e1371.y) * _e1932), (0.315392f * (((3f * _e1932) * _e1932) - 1f)), (_e1936 * _e1932), (0.546274f * ((_e1928 * _e1928) - (_e1371.y * _e1371.y))));
            phi_21893_ = vec3<f32>(0f, 0f, 0f);
            phi_21892_ = 0i;
            loop {
                let _e1951 = phi_21893_;
                let _e1953 = phi_21892_;
                local_59 = _e1951;
                if (_e1953 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1957 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1953, 0i)), 0i);
                    let _e1960 = local_40[_e1953];
                    phi_21893_ = (_e1951 + (_e1957.xyz * _e1960));
                    phi_21892_ = (_e1953 + 1i);
                }
            }
            let _e1965 = local_59;
            let _e1969 = global.member_29[1u];
            phi_21894_ = (max(_e1965, vec3<f32>(0f, 0f, 0f)) * _e1969);
        } else {
            let _e1972 = global.member_9;
            let _e1975 = global.member_8;
            let _e1984 = global.member_8[3u];
            phi_21894_ = (mix(_e1972.xyz, _e1975.xyz, vec3(((_e1371.y * 0.5f) + 0.5f))) * _e1984);
        }
        let _e1987 = phi_21894_;
        let _e1993 = ((_e1804 * ((_e1987 * _e1898) + ((_e1811 * max(_e1900, 0f)) * _e1802))) + ((_e1811 * ((pow(max(dot(_e1371, _e1383), 0f), _e1907) * _e1911) * step(0f, _e1900))) * _e1802));
        let _e1996 = global.member_13[3u];
        phi_21903_ = _e1993;
        if (_e1996 > 0.5f) {
            let _e1999 = global.member_11;
            let _e2004 = global.member_11[3u];
            let _e2006 = global_19;
            let _e2009 = global.member_12;
            let _e2014 = global.member_13;
            let _e2017 = clamp(floor((_e2006.xy * _e2009.xy)), vec2<f32>(0f, 0f), (_e2014.xy - vec2<f32>(1f, 1f)));
            let _e2022 = global.member_12[2u];
            let _e2026 = global.member_12[3u];
            let _e2031 = global.member_13[2u];
            let _e2036 = global.member_13[1u];
            let _e2042 = global.member_13[0u];
            let _e2046 = u32(((((clamp(floor(((log2(max((dot(_e1999.xyz, _e1379) + _e2004), 0.000001f)) * _e2022) + _e2026)), 0f, (_e2031 - 1f)) * _e2036) + _e2017.y) * _e2042) + _e2017.x));
            let _e2053 = global_20.member[(_e2046 >> bitcast<u32>(2i))][(_e2046 & 3u)];
            let _e2054 = (_e2053 & 65535u);
            phi_21904_ = _e1993;
            phi_21901_ = _e2054;
            loop {
                let _e2058 = phi_21904_;
                let _e2060 = phi_21901_;
                local_96 = _e2058;
                if (_e2060 < (_e2054 + (_e2053 >> bitcast<u32>(16i)))) {
                    let _e2063 = (_e2060 / 3u);
                    let _e2070 = global_21.member[(_e2063 >> bitcast<u32>(2i))][(_e2063 & 3u)];
                    let _e2076 = ((_e2070 >> bitcast<u32>(((_e2060 - (_e2063 * 3u)) * 10u))) & 1023u);
                    let _e2079 = global_15.member[_e2076];
                    let _e2081 = (_e2079.xyz - _e1379);
                    let _e2082 = dot(_e2081, _e2081);
                    let _e2084 = (_e2082 * _e2079.w);
                    let _e2087 = clamp((1f - (_e2084 * _e2084)), 0f, 1f);
                    let _e2090 = (_e2081 * inverseSqrt(max(_e2082, 0.00000001f)));
                    let _e2093 = global_17.member[_e2076];
                    let _e2096 = global_18.member[_e2076];
                    let _e2104 = clamp(((dot(-(_e2090), _e2096.xyz) * _e2093.w) + _e2096.w), 0f, 1f);
                    let _e2111 = (_e2093.xyz * ((((_e2087 * _e2087) * _e2104) * _e2104) / max(_e2082, 0.0001f)));
                    phi_22333_ = _e2111;
                    if _e1389 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2115 = global.member_21[2u];
                                let _e2116 = u32(_e2115);
                                if (_e2076 < _e2116) {
                                    let _e2120 = global.member_26[_e2076];
                                    let _e2123 = global.member_15[_e2076];
                                    let _e2132 = (_e2120.z * max((_e2123 * vec4<f32>(_e1379.x, _e1379.y, _e1379.z, 1f)).w, 0f));
                                    let _e2135 = global.member_25[0u];
                                    let _e2141 = global.member_25[1u];
                                    let _e2144 = ((_e1379 + (_e1386 * (_e2132 * _e2135))) + (_e2090 * (_e2132 * _e2141)));
                                    let _e2149 = (_e2123 * vec4<f32>(_e2144.x, _e2144.y, _e2144.z, 1f));
                                    if (_e2149.w <= 0f) {
                                        phi_22279_ = 1f;
                                        break;
                                    }
                                    let _e2154 = (_e2149.xyz / vec3(_e2149.w));
                                    let _e2156 = (_e2154.x < 0f);
                                    phi_8616_ = _e2156;
                                    if !(_e2156) {
                                        phi_8616_ = (_e2154.x > 1f);
                                    }
                                    let _e2160 = phi_8616_;
                                    phi_8623_ = _e2160;
                                    if !(_e2160) {
                                        phi_8623_ = (_e2154.y < 0f);
                                    }
                                    let _e2165 = phi_8623_;
                                    phi_8630_ = _e2165;
                                    if !(_e2165) {
                                        phi_8630_ = (_e2154.y > 1f);
                                    }
                                    let _e2170 = phi_8630_;
                                    phi_8637_ = _e2170;
                                    if !(_e2170) {
                                        phi_8637_ = (_e2154.z > 1f);
                                    }
                                    let _e2175 = phi_8637_;
                                    if _e2175 {
                                        phi_22279_ = 1f;
                                        break;
                                    }
                                    let _e2178 = _e2120.xy;
                                    let _e2180 = global.member_23;
                                    let _e2181 = _e2180.zw;
                                    let _e2183 = global.member_22;
                                    let _e2184 = _e2183.xy;
                                    let _e2185 = (_e2184 * 0.5f);
                                    let _e2187 = (_e2178 + (_e2154.xy * _e2181));
                                    let _e2188 = (_e2178 + _e2185);
                                    let _e2190 = ((_e2178 + _e2181) - _e2185);
                                    let _e2195 = vec4<f32>(_e2188.x, _e2188.y, _e2190.x, _e2190.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2199 = global.member_22[2u];
                                            let _e2200 = i32(_e2199);
                                            if (_e2200 <= 0i) {
                                                let _e2204 = clamp(_e2187, _e2195.xy, _e2195.zw);
                                                let _e2209 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2204.x, _e2204.y, _e2154.z).xy, _e2154.z);
                                                phi_22278_ = _e2209;
                                                break;
                                            }
                                            let _e2211 = ((_e2187 / _e2184) + vec2<f32>(0.5f, 0.5f));
                                            let _e2212 = floor(_e2211);
                                            let _e2213 = (_e2211 - _e2212);
                                            let _e2215 = (_e2200 == 1i);
                                            if _e2215 {
                                                let _e2216 = (_e2213 * 2f);
                                                local_36[0i] = (vec2<f32>(3f, 3f) - _e2216);
                                                local_36[1i] = (vec2<f32>(1f, 1f) + _e2216);
                                                let _e2222 = local_36[0i];
                                                local_37[0i] = (((vec2<f32>(2f, 2f) - _e2213) / _e2222) - vec2<f32>(1f, 1f));
                                                let _e2226 = local_36[1i];
                                                local_37[1i] = ((_e2213 / _e2226) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2230 = (_e2213 * 3f);
                                                local_36[0i] = (vec2<f32>(4f, 4f) - _e2230);
                                                local_36[1i] = vec2<f32>(7f, 7f);
                                                local_36[2i] = (vec2<f32>(1f, 1f) + _e2230);
                                                let _e2238 = local_36[0i];
                                                local_37[0i] = (((vec2<f32>(3f, 3f) - (_e2213 * 2f)) / _e2238) - vec2<f32>(2f, 2f));
                                                let _e2243 = local_36[1i];
                                                local_37[1i] = ((vec2<f32>(3f, 3f) + _e2213) / _e2243);
                                                let _e2246 = local_36[2i];
                                                local_37[2i] = ((_e2213 / _e2246) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2251 = select(3i, 2i, _e2215);
                                            phi_22271_ = 0f;
                                            phi_22268_ = 0i;
                                            loop {
                                                let _e2253 = phi_22271_;
                                                let _e2255 = phi_22268_;
                                                local_60 = _e2253;
                                                if (_e2255 < _e2251) {
                                                    phi_22277_ = _e2253;
                                                    phi_22274_ = 0i;
                                                    loop {
                                                        let _e2258 = phi_22277_;
                                                        let _e2260 = phi_22274_;
                                                        local_94 = _e2258;
                                                        if (_e2260 < _e2251) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2264 = local_37[_e2260][0u];
                                                            let _e2267 = local_37[_e2255][1u];
                                                            let _e2273 = clamp((_e2184 * ((_e2212 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2264, _e2267))), _e2195.xy, _e2195.zw);
                                                            let _e2276 = local_36[_e2260][0u];
                                                            let _e2279 = local_36[_e2255][1u];
                                                            let _e2285 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2273.x, _e2273.y, _e2154.z).xy, _e2154.z);
                                                            phi_22277_ = (_e2258 + ((_e2276 * _e2279) * _e2285));
                                                            phi_22274_ = (_e2260 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7835 = local_94;
                                                    phi_22271_ = _e7835;
                                                    phi_22268_ = (_e2255 + 1i);
                                                }
                                            }
                                            let _e2291 = local_60;
                                            phi_22278_ = (_e2291 * select(0.0069444445f, 0.0625f, _e2215));
                                            break;
                                        }
                                    }
                                    let _e2294 = phi_22278_;
                                    phi_22279_ = _e2294;
                                    break;
                                }
                                let _e2295 = (_e2076 - _e2116);
                                let _e2298 = global.member_21[3u];
                                if (_e2295 >= u32(_e2298)) {
                                    phi_22279_ = 1f;
                                    break;
                                }
                                let _e2303 = global.member_27[_e2295];
                                let _e2306 = global.member_28[_e2295];
                                let _e2308 = _e2303.xyz;
                                let _e2311 = (_e2303.w * length((_e1379 - _e2308)));
                                let _e2314 = global.member_25[0u];
                                let _e2320 = global.member_25[1u];
                                let _e2324 = (((_e1379 + (_e1386 * (_e2311 * _e2314))) + (_e2090 * (_e2311 * _e2320))) - _e2308);
                                let _e2325 = abs(_e2324);
                                let _e2328 = (_e2325.x >= _e2325.y);
                                phi_8707_ = _e2328;
                                if _e2328 {
                                    phi_8707_ = (_e2325.x >= _e2325.z);
                                }
                                let _e2332 = phi_8707_;
                                if _e2332 {
                                    phi_22255_ = select(1i, 0i, (_e2324.x > 0f));
                                    phi_22253_ = _e2325.x;
                                } else {
                                    let _e2337 = (_e2325.y >= _e2325.z);
                                    if _e2337 {
                                        phi_22256_ = select(3i, 2i, (_e2324.y > 0f));
                                    } else {
                                        phi_22256_ = select(5i, 4i, (_e2324.z > 0f));
                                    }
                                    let _e2345 = phi_22256_;
                                    phi_22255_ = _e2345;
                                    phi_22253_ = select(_e2325.z, _e2325.y, _e2337);
                                }
                                let _e2348 = phi_22255_;
                                let _e2350 = phi_22253_;
                                if (_e2350 <= 0f) {
                                    phi_22279_ = 1f;
                                    break;
                                }
                                local_38 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2353 = local_38[_e2348];
                                local_39 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2356 = local_39[_e2348];
                                let _e2361 = global.member_24[2u];
                                let _e2364 = (vec2<f32>(dot(_e2324, _e2353), dot(_e2324, _e2356)) / vec2((_e2350 * _e2361)));
                                let _e2368 = (_e2306.z + (_e2306.w / _e2350));
                                if (_e2368 > 1f) {
                                    phi_22279_ = 1f;
                                    break;
                                }
                                let _e2383 = global.member_24;
                                let _e2384 = _e2383.xy;
                                let _e2386 = (_e2306.xy + (vec2<f32>(f32((_e2348 - (i32(floor((f32(_e2348) / f32(3i)))) * 3i))), f32((_e2348 / 3i))) * _e2384));
                                let _e2395 = global.member_22;
                                let _e2396 = _e2395.xy;
                                let _e2397 = (_e2396 * 0.5f);
                                let _e2399 = (_e2386 + (vec2<f32>((0.5f + (0.5f * _e2364.x)), (0.5f - (0.5f * _e2364.y))) * _e2384));
                                let _e2400 = (_e2386 + _e2397);
                                let _e2402 = ((_e2386 + _e2384) - _e2397);
                                let _e2407 = vec4<f32>(_e2400.x, _e2400.y, _e2402.x, _e2402.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2411 = global.member_22[2u];
                                        let _e2412 = i32(_e2411);
                                        if (_e2412 <= 0i) {
                                            let _e2416 = clamp(_e2399, _e2407.xy, _e2407.zw);
                                            let _e2421 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2416.x, _e2416.y, _e2368).xy, _e2368);
                                            phi_22267_ = _e2421;
                                            break;
                                        }
                                        let _e2423 = ((_e2399 / _e2396) + vec2<f32>(0.5f, 0.5f));
                                        let _e2424 = floor(_e2423);
                                        let _e2425 = (_e2423 - _e2424);
                                        let _e2427 = (_e2412 == 1i);
                                        if _e2427 {
                                            let _e2428 = (_e2425 * 2f);
                                            local_34[0i] = (vec2<f32>(3f, 3f) - _e2428);
                                            local_34[1i] = (vec2<f32>(1f, 1f) + _e2428);
                                            let _e2434 = local_34[0i];
                                            local_35[0i] = (((vec2<f32>(2f, 2f) - _e2425) / _e2434) - vec2<f32>(1f, 1f));
                                            let _e2438 = local_34[1i];
                                            local_35[1i] = ((_e2425 / _e2438) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2442 = (_e2425 * 3f);
                                            local_34[0i] = (vec2<f32>(4f, 4f) - _e2442);
                                            local_34[1i] = vec2<f32>(7f, 7f);
                                            local_34[2i] = (vec2<f32>(1f, 1f) + _e2442);
                                            let _e2450 = local_34[0i];
                                            local_35[0i] = (((vec2<f32>(3f, 3f) - (_e2425 * 2f)) / _e2450) - vec2<f32>(2f, 2f));
                                            let _e2455 = local_34[1i];
                                            local_35[1i] = ((vec2<f32>(3f, 3f) + _e2425) / _e2455);
                                            let _e2458 = local_34[2i];
                                            local_35[2i] = ((_e2425 / _e2458) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2463 = select(3i, 2i, _e2427);
                                        phi_22260_ = 0f;
                                        phi_22257_ = 0i;
                                        loop {
                                            let _e2465 = phi_22260_;
                                            let _e2467 = phi_22257_;
                                            local_61 = _e2465;
                                            if (_e2467 < _e2463) {
                                                phi_22266_ = _e2465;
                                                phi_22263_ = 0i;
                                                loop {
                                                    let _e2470 = phi_22266_;
                                                    let _e2472 = phi_22263_;
                                                    local_95 = _e2470;
                                                    if (_e2472 < _e2463) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2476 = local_35[_e2472][0u];
                                                        let _e2479 = local_35[_e2467][1u];
                                                        let _e2485 = clamp((_e2396 * ((_e2424 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2476, _e2479))), _e2407.xy, _e2407.zw);
                                                        let _e2488 = local_34[_e2472][0u];
                                                        let _e2491 = local_34[_e2467][1u];
                                                        let _e2497 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2485.x, _e2485.y, _e2368).xy, _e2368);
                                                        phi_22266_ = (_e2470 + ((_e2488 * _e2491) * _e2497));
                                                        phi_22263_ = (_e2472 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e7847 = local_95;
                                                phi_22260_ = _e7847;
                                                phi_22257_ = (_e2467 + 1i);
                                            }
                                        }
                                        let _e2503 = local_61;
                                        phi_22267_ = (_e2503 * select(0.0069444445f, 0.0625f, _e2427));
                                        break;
                                    }
                                }
                                let _e2506 = phi_22267_;
                                phi_22279_ = _e2506;
                                break;
                            }
                        }
                        let _e2508 = phi_22279_;
                        phi_22333_ = (_e2111 * _e2508);
                    }
                    let _e2511 = phi_22333_;
                    let _e2512 = dot(_e1371, _e2090);
                    local_93 = (_e2058 + (((_e1804 * max(_e2512, 0f)) * _e2511) + (_e2511 * ((pow(max(dot(_e1371, normalize((_e2090 + _e1381))), 0f), _e1907) * _e1911) * step(0f, _e2512)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7827 = local_93;
                    phi_21904_ = _e7827;
                    phi_21901_ = (_e2060 + bitcast<u32>(1i));
                }
            }
            let _e7857 = local_96;
            phi_21903_ = _e7857;
        }
        let _e2530 = phi_21903_;
        phi_22042_ = vec3<f32>(0f, 0f, 0f);
        phi_21902_ = _e2530;
    } else {
        if _e406 {
            phi_21088_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e556.x > 0f) {
                let _e2535 = textureSampleGrad(global_29, global_4, _e554, _e552.xy, _e552.zw);
                phi_21088_ = (_e2535 * _e556.x);
            }
            let _e2538 = phi_21088_;
            phi_21102_ = _e2538;
            if (_e556.y > 0f) {
                let _e2543 = textureSampleGrad(global_29, global_4, _e550, _e548.xy, _e548.zw);
                phi_21102_ = (_e2538 + (_e2543 * _e556.y));
            }
            let _e2547 = phi_21102_;
            phi_21103_ = _e2547;
            if (_e556.z > 0f) {
                let _e2552 = textureSampleGrad(global_29, global_4, _e546, _e544.xy, _e544.zw);
                phi_21103_ = (_e2547 + (_e2552 * _e556.z));
            }
            let _e2556 = phi_21103_;
            phi_21104_ = _e2556;
        } else {
            let _e2557 = textureSample(global_29, global_4, _e402);
            phi_21104_ = _e2557;
        }
        let _e2559 = phi_21104_;
        let _e2562 = global_7.member_4[0u];
        let _e2565 = clamp((_e2562 * _e2559.z), 0f, 1f);
        let _e2568 = global_7.member_4[1u];
        let _e2571 = clamp((_e2568 * _e2559.y), 0.045f, 1f);
        phi_21304_ = _e2565;
        phi_21303_ = _e2571;
        if (_e997 > 0f) {
            phi_21304_ = mix(_e2565, _e995.y, _e997);
            phi_21303_ = mix(_e2571, max(_e995.x, 0.045f), _e997);
        }
        let _e2579 = phi_21304_;
        let _e2581 = phi_21303_;
        let _e2584 = global_22.member_1[2u];
        if (_e2584 > 0.5f) {
            let _e2587 = ((_e388 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e2588 = length(_e2587);
            let _e2591 = global_22.member_4[3u];
            let _e2594 = global_22.member_5[3u];
            let _e2595 = (_e2588 > 1f);
            if _e2595 {
                phi_21794_ = (_e2587 / vec2(_e2588));
            } else {
                phi_21794_ = _e2587;
            }
            let _e2599 = phi_21794_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e2603 = asin(min(length(_e2599), 1f));
                    let _e2605 = asin(clamp(_e2591, 0.05f, 0.95f));
                    let _e2607 = min((_e2603 / _e2605), 1f);
                    let _e2609 = (1f - (_e2607 * _e2607));
                    let _e2615 = atan2(_e2599.y, (_e2599.x + 0.000000001f));
                    let _e2616 = sin(_e2603);
                    let _e2617 = cos(_e2615);
                    let _e2619 = sin(_e2615);
                    let _e2621 = cos(_e2603);
                    let _e2622 = vec3<f32>((_e2616 * _e2617), (_e2616 * _e2619), _e2621);
                    let _e2623 = (1f + ((0.08f * _e2609) * _e2609));
                    let _e2624 = (_e2622 * _e2623);
                    local_62 = _e2624;
                    local_63 = _e2624;
                    local_64 = _e2624;
                    local_65 = _e2624;
                    if (_e2603 >= _e2605) {
                        phi_21795_ = _e2622;
                        break;
                    }
                    phi_21795_ = normalize((_e2622 + ((vec3<f32>((_e2621 * _e2617), (_e2621 * _e2619), -(_e2616)) * (((0.32f * _e2607) * _e2609) / _e2605)) / vec3(_e2623))));
                    break;
                }
            }
            let _e2639 = phi_21795_;
            phi_21796_ = _e2639;
            if _e2595 {
                phi_21796_ = vec3<f32>(_e2639.x, _e2639.y, -(_e2639.z));
            }
            let _e2646 = phi_21796_;
            let _e2647 = global_9;
            let _e2648 = _e2647.xyz;
            if (dot(_e2648, _e2648) < 0.000000000001f) {
                let _e2653 = normalize((cross(_e1386, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_21801_ = _e1386;
                phi_21800_ = _e2653;
                phi_21799_ = cross(_e2653, _e1386);
            } else {
                let _e2655 = normalize(_e2648);
                let _e2658 = (_e1386 - (_e2655 * _e2646.x));
                let _e2659 = length(_e2658);
                let _e2660 = _e2646.yz;
                let _e2664 = (_e2660 / vec2(max(length(_e2660), 0.000001f)));
                if (_e2659 > 0.000001f) {
                    phi_21797_ = (_e2658 / vec3(_e2659));
                } else {
                    phi_21797_ = _e1386;
                }
                let _e2669 = phi_21797_;
                let _e2670 = cross(_e2655, _e2669);
                phi_21801_ = ((_e2669 * _e2664.y) + (_e2670 * _e2664.x));
                phi_21800_ = ((_e2669 * _e2664.x) - (_e2670 * _e2664.y));
                phi_21799_ = _e2655;
            }
            let _e2680 = phi_21801_;
            let _e2682 = phi_21800_;
            let _e2684 = phi_21799_;
            let _e2691 = global_22.member_6[2u];
            let _e2692 = (1.08f - _e2691);
            let _e2693 = (_e2588 < 1f);
            phi_9517_ = _e2693;
            if _e2693 {
                let _e2695 = local_62;
                phi_9517_ = (_e2695.z > _e2692);
            }
            let _e2699 = phi_9517_;
            if _e2699 {
                let _e2701 = refract(-(vec3<f32>(dot(_e1381, _e2684), dot(_e1381, _e2682), dot(_e1381, _e2680))), _e2646, 0.74850297f);
                phi_21805_ = _e2587;
                if (_e2701.z < -0.001f) {
                    let _e2705 = local_63;
                    let _e2711 = local_65;
                    phi_21805_ = (_e2705.xy + (_e2701.xy * ((_e2692 - _e2711.z) / _e2701.z)));
                }
                let _e2718 = phi_21805_;
                let _e2721 = length(_e2718);
                let _e2722 = smoothstep((_e2591 - 0.035f), (_e2591 + 0.015f), _e2721);
                let _e2724 = global_22.member_4;
                let _e2725 = _e2724.xyz;
                let _e2726 = (_e2721 / _e2591);
                let _e2730 = atan2(_e2718.y, (_e2718.x + 0.000000001f));
                let _e2733 = vec2<f32>(cos(_e2730), sin(_e2730));
                let _e2734 = (_e2733 * 26f);
                let _e2738 = vec3<f32>(_e2734.x, _e2734.y, (_e2726 * 2.2f));
                let _e2739 = floor(_e2738);
                let _e2740 = (_e2738 - _e2739);
                let _e2744 = ((_e2740 * _e2740) * (vec3<f32>(3f, 3f, 3f) - (_e2740 * 2f)));
                let _e2746 = bitcast<vec3<u32>>(vec3<i32>(_e2739));
                let _e2755 = ((((_e2746.x * 1597334677u) ^ (_e2746.y * 3812015801u)) ^ (_e2746.z * 2798796415u)) * 1597334677u);
                let _e2764 = bitcast<vec3<u32>>(vec3<i32>((_e2739 + vec3<f32>(1f, 0f, 0f))));
                let _e2773 = ((((_e2764.x * 1597334677u) ^ (_e2764.y * 3812015801u)) ^ (_e2764.z * 2798796415u)) * 1597334677u);
                let _e2784 = bitcast<vec3<u32>>(vec3<i32>((_e2739 + vec3<f32>(0f, 1f, 0f))));
                let _e2793 = ((((_e2784.x * 1597334677u) ^ (_e2784.y * 3812015801u)) ^ (_e2784.z * 2798796415u)) * 1597334677u);
                let _e2802 = bitcast<vec3<u32>>(vec3<i32>((_e2739 + vec3<f32>(1f, 1f, 0f))));
                let _e2811 = ((((_e2802.x * 1597334677u) ^ (_e2802.y * 3812015801u)) ^ (_e2802.z * 2798796415u)) * 1597334677u);
                let _e2823 = bitcast<vec3<u32>>(vec3<i32>((_e2739 + vec3<f32>(0f, 0f, 1f))));
                let _e2832 = ((((_e2823.x * 1597334677u) ^ (_e2823.y * 3812015801u)) ^ (_e2823.z * 2798796415u)) * 1597334677u);
                let _e2841 = bitcast<vec3<u32>>(vec3<i32>((_e2739 + vec3<f32>(1f, 0f, 1f))));
                let _e2850 = ((((_e2841.x * 1597334677u) ^ (_e2841.y * 3812015801u)) ^ (_e2841.z * 2798796415u)) * 1597334677u);
                let _e2860 = bitcast<vec3<u32>>(vec3<i32>((_e2739 + vec3<f32>(0f, 1f, 1f))));
                let _e2869 = ((((_e2860.x * 1597334677u) ^ (_e2860.y * 3812015801u)) ^ (_e2860.z * 2798796415u)) * 1597334677u);
                let _e2878 = bitcast<vec3<u32>>(vec3<i32>((_e2739 + vec3<f32>(1f, 1f, 1f))));
                let _e2887 = ((((_e2878.x * 1597334677u) ^ (_e2878.y * 3812015801u)) ^ (_e2878.z * 2798796415u)) * 1597334677u);
                let _e2899 = (_e2733 * 61f);
                let _e2904 = vec3<f32>(_e2899.x, _e2899.y, ((_e2726 * 4f) + 7f));
                let _e2905 = floor(_e2904);
                let _e2906 = (_e2904 - _e2905);
                let _e2910 = ((_e2906 * _e2906) * (vec3<f32>(3f, 3f, 3f) - (_e2906 * 2f)));
                let _e2912 = bitcast<vec3<u32>>(vec3<i32>(_e2905));
                let _e2921 = ((((_e2912.x * 1597334677u) ^ (_e2912.y * 3812015801u)) ^ (_e2912.z * 2798796415u)) * 1597334677u);
                let _e2930 = bitcast<vec3<u32>>(vec3<i32>((_e2905 + vec3<f32>(1f, 0f, 0f))));
                let _e2939 = ((((_e2930.x * 1597334677u) ^ (_e2930.y * 3812015801u)) ^ (_e2930.z * 2798796415u)) * 1597334677u);
                let _e2950 = bitcast<vec3<u32>>(vec3<i32>((_e2905 + vec3<f32>(0f, 1f, 0f))));
                let _e2959 = ((((_e2950.x * 1597334677u) ^ (_e2950.y * 3812015801u)) ^ (_e2950.z * 2798796415u)) * 1597334677u);
                let _e2968 = bitcast<vec3<u32>>(vec3<i32>((_e2905 + vec3<f32>(1f, 1f, 0f))));
                let _e2977 = ((((_e2968.x * 1597334677u) ^ (_e2968.y * 3812015801u)) ^ (_e2968.z * 2798796415u)) * 1597334677u);
                let _e2989 = bitcast<vec3<u32>>(vec3<i32>((_e2905 + vec3<f32>(0f, 0f, 1f))));
                let _e2998 = ((((_e2989.x * 1597334677u) ^ (_e2989.y * 3812015801u)) ^ (_e2989.z * 2798796415u)) * 1597334677u);
                let _e3007 = bitcast<vec3<u32>>(vec3<i32>((_e2905 + vec3<f32>(1f, 0f, 1f))));
                let _e3016 = ((((_e3007.x * 1597334677u) ^ (_e3007.y * 3812015801u)) ^ (_e3007.z * 2798796415u)) * 1597334677u);
                let _e3026 = bitcast<vec3<u32>>(vec3<i32>((_e2905 + vec3<f32>(0f, 1f, 1f))));
                let _e3035 = ((((_e3026.x * 1597334677u) ^ (_e3026.y * 3812015801u)) ^ (_e3026.z * 2798796415u)) * 1597334677u);
                let _e3044 = bitcast<vec3<u32>>(vec3<i32>((_e2905 + vec3<f32>(1f, 1f, 1f))));
                let _e3053 = ((((_e3044.x * 1597334677u) ^ (_e3044.y * 3812015801u)) ^ (_e3044.z * 2798796415u)) * 1597334677u);
                let _e3066 = (_e2733 * 9f);
                let _e3071 = vec3<f32>(_e3066.x, _e3066.y, ((_e2726 * 7f) + 3f));
                let _e3072 = floor(_e3071);
                let _e3073 = (_e3071 - _e3072);
                let _e3077 = ((_e3073 * _e3073) * (vec3<f32>(3f, 3f, 3f) - (_e3073 * 2f)));
                let _e3079 = bitcast<vec3<u32>>(vec3<i32>(_e3072));
                let _e3088 = ((((_e3079.x * 1597334677u) ^ (_e3079.y * 3812015801u)) ^ (_e3079.z * 2798796415u)) * 1597334677u);
                let _e3097 = bitcast<vec3<u32>>(vec3<i32>((_e3072 + vec3<f32>(1f, 0f, 0f))));
                let _e3106 = ((((_e3097.x * 1597334677u) ^ (_e3097.y * 3812015801u)) ^ (_e3097.z * 2798796415u)) * 1597334677u);
                let _e3117 = bitcast<vec3<u32>>(vec3<i32>((_e3072 + vec3<f32>(0f, 1f, 0f))));
                let _e3126 = ((((_e3117.x * 1597334677u) ^ (_e3117.y * 3812015801u)) ^ (_e3117.z * 2798796415u)) * 1597334677u);
                let _e3135 = bitcast<vec3<u32>>(vec3<i32>((_e3072 + vec3<f32>(1f, 1f, 0f))));
                let _e3144 = ((((_e3135.x * 1597334677u) ^ (_e3135.y * 3812015801u)) ^ (_e3135.z * 2798796415u)) * 1597334677u);
                let _e3156 = bitcast<vec3<u32>>(vec3<i32>((_e3072 + vec3<f32>(0f, 0f, 1f))));
                let _e3165 = ((((_e3156.x * 1597334677u) ^ (_e3156.y * 3812015801u)) ^ (_e3156.z * 2798796415u)) * 1597334677u);
                let _e3174 = bitcast<vec3<u32>>(vec3<i32>((_e3072 + vec3<f32>(1f, 0f, 1f))));
                let _e3183 = ((((_e3174.x * 1597334677u) ^ (_e3174.y * 3812015801u)) ^ (_e3174.z * 2798796415u)) * 1597334677u);
                let _e3193 = bitcast<vec3<u32>>(vec3<i32>((_e3072 + vec3<f32>(0f, 1f, 1f))));
                let _e3202 = ((((_e3193.x * 1597334677u) ^ (_e3193.y * 3812015801u)) ^ (_e3193.z * 2798796415u)) * 1597334677u);
                let _e3211 = bitcast<vec3<u32>>(vec3<i32>((_e3072 + vec3<f32>(1f, 1f, 1f))));
                let _e3220 = ((((_e3211.x * 1597334677u) ^ (_e3211.y * 3812015801u)) ^ (_e3211.z * 2798796415u)) * 1597334677u);
                let _e3250 = global_22.member_6[0u];
                let _e3262 = global_22.member_5;
                let _e3270 = (_e2587 / vec2(max(_e2588, 0.0001f)));
                let _e3271 = (_e3270 * 6f);
                let _e3276 = vec3<f32>(_e3271.x, _e3271.y, ((_e2588 * 2.2f) + 1.7f));
                let _e3277 = floor(_e3276);
                let _e3278 = (_e3276 - _e3277);
                let _e3282 = ((_e3278 * _e3278) * (vec3<f32>(3f, 3f, 3f) - (_e3278 * 2f)));
                let _e3284 = bitcast<vec3<u32>>(vec3<i32>(_e3277));
                let _e3293 = ((((_e3284.x * 1597334677u) ^ (_e3284.y * 3812015801u)) ^ (_e3284.z * 2798796415u)) * 1597334677u);
                let _e3302 = bitcast<vec3<u32>>(vec3<i32>((_e3277 + vec3<f32>(1f, 0f, 0f))));
                let _e3311 = ((((_e3302.x * 1597334677u) ^ (_e3302.y * 3812015801u)) ^ (_e3302.z * 2798796415u)) * 1597334677u);
                let _e3322 = bitcast<vec3<u32>>(vec3<i32>((_e3277 + vec3<f32>(0f, 1f, 0f))));
                let _e3331 = ((((_e3322.x * 1597334677u) ^ (_e3322.y * 3812015801u)) ^ (_e3322.z * 2798796415u)) * 1597334677u);
                let _e3340 = bitcast<vec3<u32>>(vec3<i32>((_e3277 + vec3<f32>(1f, 1f, 0f))));
                let _e3349 = ((((_e3340.x * 1597334677u) ^ (_e3340.y * 3812015801u)) ^ (_e3340.z * 2798796415u)) * 1597334677u);
                let _e3361 = bitcast<vec3<u32>>(vec3<i32>((_e3277 + vec3<f32>(0f, 0f, 1f))));
                let _e3370 = ((((_e3361.x * 1597334677u) ^ (_e3361.y * 3812015801u)) ^ (_e3361.z * 2798796415u)) * 1597334677u);
                let _e3379 = bitcast<vec3<u32>>(vec3<i32>((_e3277 + vec3<f32>(1f, 0f, 1f))));
                let _e3388 = ((((_e3379.x * 1597334677u) ^ (_e3379.y * 3812015801u)) ^ (_e3379.z * 2798796415u)) * 1597334677u);
                let _e3398 = bitcast<vec3<u32>>(vec3<i32>((_e3277 + vec3<f32>(0f, 1f, 1f))));
                let _e3407 = ((((_e3398.x * 1597334677u) ^ (_e3398.y * 3812015801u)) ^ (_e3398.z * 2798796415u)) * 1597334677u);
                let _e3416 = bitcast<vec3<u32>>(vec3<i32>((_e3277 + vec3<f32>(1f, 1f, 1f))));
                let _e3425 = ((((_e3416.x * 1597334677u) ^ (_e3416.y * 3812015801u)) ^ (_e3416.z * 2798796415u)) * 1597334677u);
                let _e3436 = (_e3270 * 15f);
                let _e3441 = vec3<f32>(_e3436.x, _e3436.y, ((_e2588 * 5f) + 9.3f));
                let _e3442 = floor(_e3441);
                let _e3443 = (_e3441 - _e3442);
                let _e3447 = ((_e3443 * _e3443) * (vec3<f32>(3f, 3f, 3f) - (_e3443 * 2f)));
                let _e3449 = bitcast<vec3<u32>>(vec3<i32>(_e3442));
                let _e3458 = ((((_e3449.x * 1597334677u) ^ (_e3449.y * 3812015801u)) ^ (_e3449.z * 2798796415u)) * 1597334677u);
                let _e3467 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(1f, 0f, 0f))));
                let _e3476 = ((((_e3467.x * 1597334677u) ^ (_e3467.y * 3812015801u)) ^ (_e3467.z * 2798796415u)) * 1597334677u);
                let _e3487 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(0f, 1f, 0f))));
                let _e3496 = ((((_e3487.x * 1597334677u) ^ (_e3487.y * 3812015801u)) ^ (_e3487.z * 2798796415u)) * 1597334677u);
                let _e3505 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(1f, 1f, 0f))));
                let _e3514 = ((((_e3505.x * 1597334677u) ^ (_e3505.y * 3812015801u)) ^ (_e3505.z * 2798796415u)) * 1597334677u);
                let _e3526 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(0f, 0f, 1f))));
                let _e3535 = ((((_e3526.x * 1597334677u) ^ (_e3526.y * 3812015801u)) ^ (_e3526.z * 2798796415u)) * 1597334677u);
                let _e3544 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(1f, 0f, 1f))));
                let _e3553 = ((((_e3544.x * 1597334677u) ^ (_e3544.y * 3812015801u)) ^ (_e3544.z * 2798796415u)) * 1597334677u);
                let _e3563 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(0f, 1f, 1f))));
                let _e3572 = ((((_e3563.x * 1597334677u) ^ (_e3563.y * 3812015801u)) ^ (_e3563.z * 2798796415u)) * 1597334677u);
                let _e3581 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(1f, 1f, 1f))));
                let _e3590 = ((((_e3581.x * 1597334677u) ^ (_e3581.y * 3812015801u)) ^ (_e3581.z * 2798796415u)) * 1597334677u);
                let _e3620 = global_22.member_6[1u];
                phi_21812_ = _e2722;
                phi_21810_ = (1f - _e2722);
                phi_21806_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e2725 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e2755 ^ (_e2755 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2773 ^ (_e2773 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2744.x), mix((f32(((_e2793 ^ (_e2793 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2811 ^ (_e2811 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2744.x), _e2744.y), mix(mix((f32(((_e2832 ^ (_e2832 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2850 ^ (_e2850 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2744.x), mix((f32(((_e2869 ^ (_e2869 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2887 ^ (_e2887 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2744.x), _e2744.y), _e2744.z) * 0.65f) + (mix(mix(mix((f32(((_e2921 ^ (_e2921 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2939 ^ (_e2939 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2910.x), mix((f32(((_e2959 ^ (_e2959 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e2977 ^ (_e2977 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2910.x), _e2910.y), mix(mix((f32(((_e2998 ^ (_e2998 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3016 ^ (_e3016 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2910.x), mix((f32(((_e3035 ^ (_e3035 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3053 ^ (_e3053 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e2910.x), _e2910.y), _e2910.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e3088 ^ (_e3088 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3106 ^ (_e3106 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3077.x), mix((f32(((_e3126 ^ (_e3126 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3144 ^ (_e3144 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3077.x), _e3077.y), mix(mix((f32(((_e3165 ^ (_e3165 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3183 ^ (_e3183 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3077.x), mix((f32(((_e3202 ^ (_e3202 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3220 ^ (_e3220 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3077.x), _e3077.y), _e3077.z)))), ((_e2725 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e2726 - (_e2594 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e3250 * 0.85f) * smoothstep(0.72f, 1f, _e2726)))), vec3(smoothstep((_e2594 - 0.025f), (_e2594 + 0.025f), _e2726))), (mix((_e3262.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e2588)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e3293 ^ (_e3293 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3311 ^ (_e3311 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3282.x), mix((f32(((_e3331 ^ (_e3331 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3349 ^ (_e3349 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3282.x), _e3282.y), mix(mix((f32(((_e3370 ^ (_e3370 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3388 ^ (_e3388 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3282.x), mix((f32(((_e3407 ^ (_e3407 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3425 ^ (_e3425 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3282.x), _e3282.y), _e3282.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e3458 ^ (_e3458 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3476 ^ (_e3476 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3447.x), mix((f32(((_e3496 ^ (_e3496 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3514 ^ (_e3514 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3447.x), _e3447.y), mix(mix((f32(((_e3535 ^ (_e3535 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3553 ^ (_e3553 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3447.x), mix((f32(((_e3572 ^ (_e3572 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3590 ^ (_e3590 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3447.x), _e3447.y), _e3447.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e2588))) * smoothstep((_e2591 + 0.08f), 0.95f, _e2588)) * _e3620) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e3250))), vec3(_e2722));
            } else {
                let _e3633 = global_22.member_5;
                let _e3641 = (_e2587 / vec2(max(_e2588, 0.0001f)));
                let _e3642 = (_e3641 * 6f);
                let _e3647 = vec3<f32>(_e3642.x, _e3642.y, ((_e2588 * 2.2f) + 1.7f));
                let _e3648 = floor(_e3647);
                let _e3649 = (_e3647 - _e3648);
                let _e3653 = ((_e3649 * _e3649) * (vec3<f32>(3f, 3f, 3f) - (_e3649 * 2f)));
                let _e3655 = bitcast<vec3<u32>>(vec3<i32>(_e3648));
                let _e3664 = ((((_e3655.x * 1597334677u) ^ (_e3655.y * 3812015801u)) ^ (_e3655.z * 2798796415u)) * 1597334677u);
                let _e3673 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 0f, 0f))));
                let _e3682 = ((((_e3673.x * 1597334677u) ^ (_e3673.y * 3812015801u)) ^ (_e3673.z * 2798796415u)) * 1597334677u);
                let _e3693 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(0f, 1f, 0f))));
                let _e3702 = ((((_e3693.x * 1597334677u) ^ (_e3693.y * 3812015801u)) ^ (_e3693.z * 2798796415u)) * 1597334677u);
                let _e3711 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 1f, 0f))));
                let _e3720 = ((((_e3711.x * 1597334677u) ^ (_e3711.y * 3812015801u)) ^ (_e3711.z * 2798796415u)) * 1597334677u);
                let _e3732 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(0f, 0f, 1f))));
                let _e3741 = ((((_e3732.x * 1597334677u) ^ (_e3732.y * 3812015801u)) ^ (_e3732.z * 2798796415u)) * 1597334677u);
                let _e3750 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 0f, 1f))));
                let _e3759 = ((((_e3750.x * 1597334677u) ^ (_e3750.y * 3812015801u)) ^ (_e3750.z * 2798796415u)) * 1597334677u);
                let _e3769 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(0f, 1f, 1f))));
                let _e3778 = ((((_e3769.x * 1597334677u) ^ (_e3769.y * 3812015801u)) ^ (_e3769.z * 2798796415u)) * 1597334677u);
                let _e3787 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 1f, 1f))));
                let _e3796 = ((((_e3787.x * 1597334677u) ^ (_e3787.y * 3812015801u)) ^ (_e3787.z * 2798796415u)) * 1597334677u);
                let _e3807 = (_e3641 * 15f);
                let _e3812 = vec3<f32>(_e3807.x, _e3807.y, ((_e2588 * 5f) + 9.3f));
                let _e3813 = floor(_e3812);
                let _e3814 = (_e3812 - _e3813);
                let _e3818 = ((_e3814 * _e3814) * (vec3<f32>(3f, 3f, 3f) - (_e3814 * 2f)));
                let _e3820 = bitcast<vec3<u32>>(vec3<i32>(_e3813));
                let _e3829 = ((((_e3820.x * 1597334677u) ^ (_e3820.y * 3812015801u)) ^ (_e3820.z * 2798796415u)) * 1597334677u);
                let _e3838 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(1f, 0f, 0f))));
                let _e3847 = ((((_e3838.x * 1597334677u) ^ (_e3838.y * 3812015801u)) ^ (_e3838.z * 2798796415u)) * 1597334677u);
                let _e3858 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(0f, 1f, 0f))));
                let _e3867 = ((((_e3858.x * 1597334677u) ^ (_e3858.y * 3812015801u)) ^ (_e3858.z * 2798796415u)) * 1597334677u);
                let _e3876 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(1f, 1f, 0f))));
                let _e3885 = ((((_e3876.x * 1597334677u) ^ (_e3876.y * 3812015801u)) ^ (_e3876.z * 2798796415u)) * 1597334677u);
                let _e3897 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(0f, 0f, 1f))));
                let _e3906 = ((((_e3897.x * 1597334677u) ^ (_e3897.y * 3812015801u)) ^ (_e3897.z * 2798796415u)) * 1597334677u);
                let _e3915 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(1f, 0f, 1f))));
                let _e3924 = ((((_e3915.x * 1597334677u) ^ (_e3915.y * 3812015801u)) ^ (_e3915.z * 2798796415u)) * 1597334677u);
                let _e3934 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(0f, 1f, 1f))));
                let _e3943 = ((((_e3934.x * 1597334677u) ^ (_e3934.y * 3812015801u)) ^ (_e3934.z * 2798796415u)) * 1597334677u);
                let _e3952 = bitcast<vec3<u32>>(vec3<i32>((_e3813 + vec3<f32>(1f, 1f, 1f))));
                let _e3961 = ((((_e3952.x * 1597334677u) ^ (_e3952.y * 3812015801u)) ^ (_e3952.z * 2798796415u)) * 1597334677u);
                let _e3991 = global_22.member_6[1u];
                let _e3999 = global_22.member_6[0u];
                phi_21812_ = 1f;
                phi_21810_ = 0f;
                phi_21806_ = (mix((_e3633.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e2588)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e3664 ^ (_e3664 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3682 ^ (_e3682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), mix((f32(((_e3702 ^ (_e3702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3720 ^ (_e3720 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), _e3653.y), mix(mix((f32(((_e3741 ^ (_e3741 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3759 ^ (_e3759 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), mix((f32(((_e3778 ^ (_e3778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3796 ^ (_e3796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), _e3653.y), _e3653.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e3829 ^ (_e3829 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3847 ^ (_e3847 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3818.x), mix((f32(((_e3867 ^ (_e3867 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3885 ^ (_e3885 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3818.x), _e3818.y), mix(mix((f32(((_e3906 ^ (_e3906 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3924 ^ (_e3924 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3818.x), mix((f32(((_e3943 ^ (_e3943 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3961 ^ (_e3961 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3818.x), _e3818.y), _e3818.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e2588))) * smoothstep((_e2591 + 0.08f), 0.95f, _e2588)) * _e3991) * 1.4f), 0f, 0.8f))) * (1f - ((_e3999 * 0.35f) * (1f - smoothstep(_e2591, (_e2591 + 0.07f), _e2588)))));
            }
            let _e4008 = phi_21812_;
            let _e4010 = phi_21810_;
            let _e4012 = phi_21806_;
            let _e4029 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e2587.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e2587.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e2587.y))))), 0.2f, _e2595);
            let _e4030 = mix(1f, _e4029, 0.6f);
            let _e4031 = dot(_e1386, _e1375);
            let _e4048 = mix(_e1386, _e2680, vec3(_e4010));
            let _e4050 = reflect(-(_e1381), _e1386);
            let _e4053 = global.member_29[0u];
            let _e4054 = (_e4053 > 0.5f);
            if _e4054 {
                let _e4056 = global.member_29;
                let _e4063 = ((_e4056.z * _e4048.x) - (_e4056.w * _e4048.z));
                let _e4067 = ((_e4056.w * _e4048.x) + (_e4056.z * _e4048.z));
                let _e4071 = (1.092548f * _e4063);
                local_33 = array<f32, 9>(0.282095f, (0.488603f * _e4048.y), (0.488603f * _e4067), (0.488603f * _e4063), (_e4071 * _e4048.y), ((1.092548f * _e4048.y) * _e4067), (0.315392f * (((3f * _e4067) * _e4067) - 1f)), (_e4071 * _e4067), (0.546274f * ((_e4063 * _e4063) - (_e4048.y * _e4048.y))));
                phi_21815_ = vec3<f32>(0f, 0f, 0f);
                phi_21814_ = 0i;
                loop {
                    let _e4086 = phi_21815_;
                    let _e4088 = phi_21814_;
                    local_66 = _e4086;
                    if (_e4088 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4092 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e4088, 0i)), 0i);
                        let _e4095 = local_33[_e4088];
                        phi_21815_ = (_e4086 + (_e4092.xyz * _e4095));
                        phi_21814_ = (_e4088 + 1i);
                    }
                }
                let _e4100 = local_66;
                let _e4104 = global.member_29[1u];
                let _e4122 = vec2<f32>(((atan2(((_e4056.z * _e4050.x) - (_e4056.w * _e4050.z)), -(((_e4056.w * _e4050.x) + (_e4056.z * _e4050.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4050.y, -1f, 1f)) * 0.31830987f));
                let _e4124 = ((_e4122 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e4125 = floor(_e4124);
                let _e4126 = (_e4124 - _e4125);
                let _e4128 = i32(_e4125.x);
                let _e4130 = i32(_e4125.y);
                phi_21816_ = _e4128;
                if (_e4128 < 0i) {
                    phi_21816_ = (_e4128 + 512i);
                }
                let _e4134 = phi_21816_;
                phi_21817_ = _e4134;
                if (_e4134 >= 512i) {
                    phi_21817_ = (_e4134 - 512i);
                }
                let _e4138 = phi_21817_;
                let _e4139 = (_e4138 + 1i);
                let _e4141 = select(_e4139, 0i, (_e4139 == 512i));
                let _e4143 = min((_e4130 + 1i), 255i);
                let _e4144 = max(_e4130, 0i);
                let _e4146 = textureLoad(global_3, vec2<i32>(_e4138, _e4144), 0i);
                let _e4149 = textureLoad(global_3, vec2<i32>(_e4141, _e4144), 0i);
                let _e4152 = textureLoad(global_3, vec2<i32>(_e4138, _e4143), 0i);
                let _e4155 = textureLoad(global_3, vec2<i32>(_e4141, _e4143), 0i);
                let _e4158 = vec3(_e4126.x);
                let _e4165 = ((_e4122 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e4166 = floor(_e4165);
                let _e4167 = (_e4165 - _e4166);
                let _e4169 = i32(_e4166.x);
                let _e4171 = i32(_e4166.y);
                phi_21823_ = _e4169;
                if (_e4169 < 0i) {
                    phi_21823_ = (_e4169 + 256i);
                }
                let _e4175 = phi_21823_;
                phi_21824_ = _e4175;
                if (_e4175 >= 256i) {
                    phi_21824_ = (_e4175 - 256i);
                }
                let _e4179 = phi_21824_;
                let _e4180 = (_e4179 + 1i);
                let _e4182 = select(_e4180, 0i, (_e4180 == 256i));
                let _e4184 = min((_e4171 + 1i), 127i);
                let _e4185 = max(_e4171, 0i);
                let _e4188 = textureLoad(global_3, (vec2<i32>(0i, 256i) + vec2<i32>(_e4179, _e4185)), 0i);
                let _e4192 = textureLoad(global_3, (vec2<i32>(0i, 256i) + vec2<i32>(_e4182, _e4185)), 0i);
                let _e4196 = textureLoad(global_3, (vec2<i32>(0i, 256i) + vec2<i32>(_e4179, _e4184)), 0i);
                let _e4200 = textureLoad(global_3, (vec2<i32>(0i, 256i) + vec2<i32>(_e4182, _e4184)), 0i);
                let _e4203 = vec3(_e4167.x);
                phi_21837_ = (mix(mix(mix(_e4146.xyz, _e4149.xyz, _e4158), mix(_e4152.xyz, _e4155.xyz, _e4158), vec3(_e4126.y)), mix(mix(_e4188.xyz, _e4192.xyz, _e4203), mix(_e4196.xyz, _e4200.xyz, _e4203), vec3(_e4167.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e4104);
                phi_21830_ = (max(_e4100, vec3<f32>(0f, 0f, 0f)) * _e4104);
            } else {
                let _e4212 = global.member_9;
                let _e4213 = _e4212.xyz;
                let _e4215 = global.member_8;
                let _e4216 = _e4215.xyz;
                let _e4224 = global.member_8[3u];
                let _e4225 = (mix(_e4213, _e4216, vec3(((_e4048.y * 0.5f) + 0.5f))) * _e4224);
                phi_21837_ = mix((mix(_e4213, _e4216, vec3(((_e4050.y * 0.5f) + 0.5f))) * _e4224), _e4225, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_21830_ = _e4225;
            }
            let _e4234 = phi_21837_;
            let _e4236 = phi_21830_;
            let _e4239 = ((((vec3(((max(((dot(_e2680, _e1375) * 0.65f) + (_e4031 * 0.35f)), 0f) * _e4010) + (max(((_e4031 + 0.3f) * 0.7692308f), 0f) * _e4008))) * _e1811) * _e1802) * _e4030) + ((_e4236 * _e1898) * _e4029));
            let _e4241 = max(dot(_e1386, _e1381), 0.0001f);
            let _e4242 = clamp(_e4031, 0f, 1f);
            let _e4250 = clamp(dot(_e1386, _e1383), 0f, 1f);
            let _e4253 = (((_e4250 * _e4250) * -0.999976f) + 1f);
            let _e4259 = sqrt((((_e4241 * _e4241) * 0.999976f) + 0.00002401f));
            let _e4275 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1381, _e1383), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4253) * _e4253) * max(((_e4242 * _e4259) + (_e4241 * sqrt((((_e4242 * _e4242) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4242) * _e1811) * _e1802) * _e4030);
            let _e4278 = global.member_13[3u];
            phi_21863_ = _e4239;
            phi_21849_ = _e4275;
            if (_e4278 > 0.5f) {
                let _e4281 = global.member_11;
                let _e4286 = global.member_11[3u];
                let _e4288 = global_19;
                let _e4291 = global.member_12;
                let _e4296 = global.member_13;
                let _e4299 = clamp(floor((_e4288.xy * _e4291.xy)), vec2<f32>(0f, 0f), (_e4296.xy - vec2<f32>(1f, 1f)));
                let _e4304 = global.member_12[2u];
                let _e4308 = global.member_12[3u];
                let _e4313 = global.member_13[2u];
                let _e4318 = global.member_13[1u];
                let _e4324 = global.member_13[0u];
                let _e4328 = u32(((((clamp(floor(((log2(max((dot(_e4281.xyz, _e1379) + _e4286), 0.000001f)) * _e4304) + _e4308)), 0f, (_e4313 - 1f)) * _e4318) + _e4299.y) * _e4324) + _e4299.x));
                let _e4335 = global_20.member[(_e4328 >> bitcast<u32>(2i))][(_e4328 & 3u)];
                let _e4336 = (_e4335 & 65535u);
                phi_21864_ = _e4239;
                phi_21850_ = _e4275;
                phi_21846_ = _e4336;
                loop {
                    let _e4340 = phi_21864_;
                    let _e4342 = phi_21850_;
                    let _e4344 = phi_21846_;
                    local_97 = _e4340;
                    local_98 = _e4342;
                    if (_e4344 < (_e4336 + (_e4335 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4347 = (_e4344 / 3u);
                        let _e4354 = global_21.member[(_e4347 >> bitcast<u32>(2i))][(_e4347 & 3u)];
                        let _e4360 = ((_e4354 >> bitcast<u32>(((_e4344 - (_e4347 * 3u)) * 10u))) & 1023u);
                        let _e4363 = global_15.member[_e4360];
                        let _e4365 = (_e4363.xyz - _e1379);
                        let _e4366 = dot(_e4365, _e4365);
                        let _e4368 = (_e4366 * _e4363.w);
                        let _e4371 = clamp((1f - (_e4368 * _e4368)), 0f, 1f);
                        let _e4374 = (_e4365 * inverseSqrt(max(_e4366, 0.00000001f)));
                        let _e4377 = global_17.member[_e4360];
                        let _e4380 = global_18.member[_e4360];
                        let _e4388 = clamp(((dot(-(_e4374), _e4380.xyz) * _e4377.w) + _e4380.w), 0f, 1f);
                        let _e4396 = ((_e4377.xyz * ((((_e4371 * _e4371) * _e4388) * _e4388) / max(_e4366, 0.0001f))) * _e4030);
                        let _e4397 = dot(_e1386, _e4374);
                        let _e4413 = normalize((_e4374 + _e1381));
                        let _e4414 = clamp(_e4397, 0f, 1f);
                        let _e4422 = clamp(dot(_e1386, _e4413), 0f, 1f);
                        let _e4425 = (((_e4422 * _e4422) * -0.999976f) + 1f);
                        phi_21864_ = (_e4340 + (vec3(((max(((dot(_e2680, _e4374) * 0.65f) + (_e4397 * 0.35f)), 0f) * _e4010) + (max(((_e4397 + 0.3f) * 0.7692308f), 0f) * _e4008))) * _e4396));
                        phi_21850_ = (_e4342 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1381, _e4413), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4425) * _e4425) * max(((_e4414 * _e4259) + (_e4241 * sqrt((((_e4414 * _e4414) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4414) * _e4396));
                        phi_21846_ = (_e4344 + bitcast<u32>(1i));
                    }
                }
                let _e7894 = local_97;
                phi_21863_ = _e7894;
                let _e7897 = local_98;
                phi_21849_ = _e7897;
            }
            let _e4446 = phi_21863_;
            let _e4448 = phi_21849_;
            if _e4054 {
                let _e4453 = textureSample(global_5, global_6, (((vec2<f32>(_e4241, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_21847_ = _e4453.xy;
            } else {
                phi_21847_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e4241))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e4463 = phi_21847_;
            let _e4468 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e4463.x) + vec3(_e4463.y));
            let _e4472 = (_e4448 + ((_e4468 * _e4234) * mix(1f, _e4029, 0.7f)));
            phi_22047_ = _e4472;
            phi_21905_ = ((((_e4012 * _e1804) * _e4446) * (vec3<f32>(1f, 1f, 1f) - _e4468)) + _e4472);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4480 = global_22.member_3[1u];
                    let _e4483 = global_22.member_3[0u];
                    if ((_e4483 <= 0f) || (_e4480 <= 0f)) {
                        phi_21305_ = _e1371;
                        break;
                    }
                    let _e4487 = global_10;
                    let _e4488 = dpdx(_e4487);
                    let _e4489 = dpdy(_e4487);
                    let _e4493 = (max(length(_e4488), length(_e4489)) * _e4480);
                    let _e4495 = (1f - smoothstep(0.25f, 0.7f, _e4493));
                    if (_e4495 <= 0f) {
                        phi_21305_ = _e1371;
                        break;
                    }
                    let _e4497 = (_e4487 * _e4480);
                    let _e4498 = floor(_e4497);
                    let _e4499 = (_e4497 - _e4498);
                    let _e4503 = ((_e4499 * _e4499) * (vec3<f32>(3f, 3f, 3f) - (_e4499 * 2f)));
                    let _e4508 = bitcast<vec3<u32>>(vec3<i32>(_e4498));
                    let _e4517 = ((((_e4508.x * 1597334677u) ^ (_e4508.y * 3812015801u)) ^ (_e4508.z * 2798796415u)) * 1597334677u);
                    let _e4522 = f32(((_e4517 ^ (_e4517 >> bitcast<u32>(16i))) & 65535u));
                    let _e4523 = (_e4522 * 0.000015259022f);
                    let _e4526 = bitcast<vec3<u32>>(vec3<i32>((_e4498 + vec3<f32>(1f, 0f, 0f))));
                    let _e4535 = ((((_e4526.x * 1597334677u) ^ (_e4526.y * 3812015801u)) ^ (_e4526.z * 2798796415u)) * 1597334677u);
                    let _e4541 = (f32(((_e4535 ^ (_e4535 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4544 = bitcast<vec3<u32>>(vec3<i32>((_e4498 + vec3<f32>(0f, 1f, 0f))));
                    let _e4553 = ((((_e4544.x * 1597334677u) ^ (_e4544.y * 3812015801u)) ^ (_e4544.z * 2798796415u)) * 1597334677u);
                    let _e4559 = (f32(((_e4553 ^ (_e4553 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4562 = bitcast<vec3<u32>>(vec3<i32>((_e4498 + vec3<f32>(1f, 1f, 0f))));
                    let _e4571 = ((((_e4562.x * 1597334677u) ^ (_e4562.y * 3812015801u)) ^ (_e4562.z * 2798796415u)) * 1597334677u);
                    let _e4577 = (f32(((_e4571 ^ (_e4571 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4580 = bitcast<vec3<u32>>(vec3<i32>((_e4498 + vec3<f32>(0f, 0f, 1f))));
                    let _e4589 = ((((_e4580.x * 1597334677u) ^ (_e4580.y * 3812015801u)) ^ (_e4580.z * 2798796415u)) * 1597334677u);
                    let _e4595 = (f32(((_e4589 ^ (_e4589 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4598 = bitcast<vec3<u32>>(vec3<i32>((_e4498 + vec3<f32>(1f, 0f, 1f))));
                    let _e4607 = ((((_e4598.x * 1597334677u) ^ (_e4598.y * 3812015801u)) ^ (_e4598.z * 2798796415u)) * 1597334677u);
                    let _e4613 = (f32(((_e4607 ^ (_e4607 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4616 = bitcast<vec3<u32>>(vec3<i32>((_e4498 + vec3<f32>(0f, 1f, 1f))));
                    let _e4625 = ((((_e4616.x * 1597334677u) ^ (_e4616.y * 3812015801u)) ^ (_e4616.z * 2798796415u)) * 1597334677u);
                    let _e4631 = (f32(((_e4625 ^ (_e4625 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4634 = bitcast<vec3<u32>>(vec3<i32>((_e4498 + vec3<f32>(1f, 1f, 1f))));
                    let _e4643 = ((((_e4634.x * 1597334677u) ^ (_e4634.y * 3812015801u)) ^ (_e4634.z * 2798796415u)) * 1597334677u);
                    let _e4650 = (_e4541 - _e4523);
                    let _e4651 = (_e4559 - _e4523);
                    let _e4652 = (_e4595 - _e4523);
                    let _e4653 = (_e4523 - _e4541);
                    let _e4655 = ((_e4653 - _e4559) + _e4577);
                    let _e4658 = (((_e4523 - _e4559) - _e4595) + _e4631);
                    let _e4660 = ((_e4653 - _e4595) + _e4613);
                    let _e4668 = ((((((((_e4522 * -0.000015259022f) + _e4541) + _e4559) - _e4577) + _e4595) - _e4613) - _e4631) + (f32(((_e4643 ^ (_e4643 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e4678 = (_e4655 * _e4503.x);
                    let _e4681 = (_e4658 * _e4503.y);
                    let _e4684 = (_e4660 * _e4503.z);
                    let _e4688 = ((_e4668 * _e4503.x) * _e4503.y);
                    let _e4690 = (((((((_e4523 + (_e4650 * _e4503.x)) + (_e4651 * _e4503.y)) + (_e4652 * _e4503.z)) + (_e4678 * _e4503.y)) + (_e4681 * _e4503.z)) + (_e4684 * _e4503.x)) + (_e4688 * _e4503.z));
                    let _e4708 = (((_e4499 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e4499)) * vec3<f32>((((_e4650 + (_e4655 * _e4503.y)) + _e4684) + ((_e4668 * _e4503.y) * _e4503.z)), (((_e4651 + (_e4658 * _e4503.z)) + _e4678) + ((_e4668 * _e4503.z) * _e4503.x)), (((_e4652 + (_e4660 * _e4503.x)) + _e4681) + _e4688)));
                    let _e4713 = (1f - _e4690);
                    let _e4720 = ((_e4497 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e4721 = floor(_e4720);
                    let _e4722 = (_e4720 - _e4721);
                    let _e4726 = ((_e4722 * _e4722) * (vec3<f32>(3f, 3f, 3f) - (_e4722 * 2f)));
                    let _e4731 = bitcast<vec3<u32>>(vec3<i32>(_e4721));
                    let _e4740 = ((((_e4731.x * 1597334677u) ^ (_e4731.y * 3812015801u)) ^ (_e4731.z * 2798796415u)) * 1597334677u);
                    let _e4745 = f32(((_e4740 ^ (_e4740 >> bitcast<u32>(16i))) & 65535u));
                    let _e4746 = (_e4745 * 0.000015259022f);
                    let _e4749 = bitcast<vec3<u32>>(vec3<i32>((_e4721 + vec3<f32>(1f, 0f, 0f))));
                    let _e4758 = ((((_e4749.x * 1597334677u) ^ (_e4749.y * 3812015801u)) ^ (_e4749.z * 2798796415u)) * 1597334677u);
                    let _e4764 = (f32(((_e4758 ^ (_e4758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4767 = bitcast<vec3<u32>>(vec3<i32>((_e4721 + vec3<f32>(0f, 1f, 0f))));
                    let _e4776 = ((((_e4767.x * 1597334677u) ^ (_e4767.y * 3812015801u)) ^ (_e4767.z * 2798796415u)) * 1597334677u);
                    let _e4782 = (f32(((_e4776 ^ (_e4776 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4785 = bitcast<vec3<u32>>(vec3<i32>((_e4721 + vec3<f32>(1f, 1f, 0f))));
                    let _e4794 = ((((_e4785.x * 1597334677u) ^ (_e4785.y * 3812015801u)) ^ (_e4785.z * 2798796415u)) * 1597334677u);
                    let _e4800 = (f32(((_e4794 ^ (_e4794 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4803 = bitcast<vec3<u32>>(vec3<i32>((_e4721 + vec3<f32>(0f, 0f, 1f))));
                    let _e4812 = ((((_e4803.x * 1597334677u) ^ (_e4803.y * 3812015801u)) ^ (_e4803.z * 2798796415u)) * 1597334677u);
                    let _e4818 = (f32(((_e4812 ^ (_e4812 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4821 = bitcast<vec3<u32>>(vec3<i32>((_e4721 + vec3<f32>(1f, 0f, 1f))));
                    let _e4830 = ((((_e4821.x * 1597334677u) ^ (_e4821.y * 3812015801u)) ^ (_e4821.z * 2798796415u)) * 1597334677u);
                    let _e4836 = (f32(((_e4830 ^ (_e4830 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4839 = bitcast<vec3<u32>>(vec3<i32>((_e4721 + vec3<f32>(0f, 1f, 1f))));
                    let _e4848 = ((((_e4839.x * 1597334677u) ^ (_e4839.y * 3812015801u)) ^ (_e4839.z * 2798796415u)) * 1597334677u);
                    let _e4854 = (f32(((_e4848 ^ (_e4848 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e4857 = bitcast<vec3<u32>>(vec3<i32>((_e4721 + vec3<f32>(1f, 1f, 1f))));
                    let _e4866 = ((((_e4857.x * 1597334677u) ^ (_e4857.y * 3812015801u)) ^ (_e4857.z * 2798796415u)) * 1597334677u);
                    let _e4876 = (_e4746 - _e4764);
                    let _e4878 = ((_e4876 - _e4782) + _e4800);
                    let _e4881 = (((_e4746 - _e4782) - _e4818) + _e4854);
                    let _e4883 = ((_e4876 - _e4818) + _e4836);
                    let _e4891 = ((((((((_e4745 * -0.000015259022f) + _e4764) + _e4782) - _e4800) + _e4818) - _e4836) - _e4854) + (f32(((_e4866 ^ (_e4866 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e4917 = (((_e4722 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e4722)) * vec3<f32>(((((_e4764 - _e4746) + (_e4878 * _e4726.y)) + (_e4883 * _e4726.z)) + ((_e4891 * _e4726.y) * _e4726.z)), ((((_e4782 - _e4746) + (_e4881 * _e4726.z)) + (_e4878 * _e4726.x)) + ((_e4891 * _e4726.z) * _e4726.x)), ((((_e4818 - _e4746) + (_e4883 * _e4726.x)) + (_e4881 * _e4726.y)) + ((_e4891 * _e4726.x) * _e4726.y))));
                    let _e4931 = (((vec4<f32>(_e4690, _e4708.x, _e4708.y, _e4708.z).yzw * (((4f * _e4713) * _e4713) * _e4713)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e4917.x, _e4917.y, _e4917.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e4493 * 2.9f))))) * ((0.25f * _e4483) * _e4495));
                    let _e4934 = dpdx(_e1379);
                    let _e4935 = dpdy(_e1379);
                    let _e4936 = cross(_e4935, _e1371);
                    let _e4938 = dot(_e4934, _e4936);
                    let _e4939 = abs(_e4938);
                    if (_e4939 < 0.00000000000000000001f) {
                        phi_21305_ = _e1371;
                        break;
                    }
                    phi_21305_ = normalize(((_e1371 * _e4939) - (((_e4936 * dot(_e4931, _e4488)) + (cross(_e1371, _e4934) * dot(_e4931, _e4489))) * sign(_e4938))));
                    break;
                }
            }
            let _e4950 = phi_21305_;
            let _e4952 = max(dot(_e4950, _e1381), 0.0001f);
            let _e4956 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e1804, vec3(_e2579));
            let _e4959 = global_22.member[3u];
            let _e4961 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e4959), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e4962 = (_e4959 > 0f);
            phi_13402_ = _e4962;
            if _e4962 {
                let _e4965 = global_22.member_1[0u];
                phi_13402_ = (_e4965 > 0f);
            }
            let _e4968 = phi_13402_;
            let _e4971 = global_22.member_1[3u];
            let _e4973 = (_e4968 && (_e4971 <= 0.5f));
            if _e4968 {
                let _e4976 = global_22.member_1[1u];
                phi_21306_ = _e4976;
            } else {
                phi_21306_ = 0f;
            }
            let _e4978 = phi_21306_;
            let _e4979 = (_e4978 > 0f);
            phi_21307_ = 0f;
            if (_e4973 || _e4979) {
                let _e4981 = fwidth(_e1386);
                let _e4983 = fwidth(_e1379);
                phi_21307_ = clamp((length(_e4981) / max(length(_e4983), 0.0000001f)), 0f, 400f);
            }
            let _e4989 = phi_21307_;
            let _e4990 = max(_e4989, 2f);
            if _e4973 {
                let _e4992 = global_22.member;
                let _e4996 = global_22.member_1[0u];
                phi_21308_ = 0i;
                loop {
                    let _e5001 = phi_21308_;
                    if (_e5001 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5005 = (((_e4992.xyz * (_e4996 * 0.5f)) * _e4989) * select(1.72f, 0.52f, (_e5001 == 0i)));
                        let _e5006 = (_e5005 * 1.3556262f);
                        local_3[_e5001] = cos(_e5006);
                        local_2[_e5001] = sin(_e5006);
                        let _e5011 = (_e5005 * 2.85697f);
                        local_1[_e5001] = cos(_e5011);
                        local[_e5001] = sin(_e5011);
                        phi_21308_ = (_e5001 + 1i);
                    }
                }
            }
            if _e4973 {
                phi_21314_ = normalize(mix(_e4950, _e1386, vec3(_e4961.x)));
            } else {
                phi_21314_ = _e4950;
            }
            let _e5022 = phi_21314_;
            if _e4973 {
                phi_21316_ = normalize(mix(_e4950, _e1386, vec3((_e4961.y * 0.6f))));
            } else {
                phi_21316_ = _e4950;
            }
            let _e5029 = phi_21316_;
            if _e4973 {
                phi_21318_ = normalize(mix(_e4950, _e1386, vec3((_e4961.z * 0.4f))));
            } else {
                phi_21318_ = _e4950;
            }
            let _e5036 = phi_21318_;
            let _e5038 = dot(_e5029, _e1375);
            let _e5040 = vec3<f32>(dot(_e5022, _e1375), _e5038, dot(_e5036, _e1375));
            if _e4973 {
                let _e5041 = clamp(_e5040, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e5045 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e5041 * _e5041)), vec3<f32>(0f, 0f, 0f)));
                phi_21320_ = vec3<f32>(0f, 0f, 0f);
                phi_21319_ = 0i;
                loop {
                    let _e5047 = phi_21320_;
                    let _e5049 = phi_21319_;
                    local_67 = _e5047;
                    if (_e5049 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5054 = local_3[_e5049];
                        let _e5057 = local_2[_e5049];
                        let _e5061 = local_3[_e5049];
                        let _e5063 = local_2[_e5049];
                        let _e5071 = local_1[_e5049];
                        let _e5074 = local[_e5049];
                        let _e5078 = local_1[_e5049];
                        let _e5080 = local[_e5049];
                        phi_21320_ = (_e5047 + ((((max(_e5041, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e5041 * _e5054) - (_e5045 * _e5057)), vec3<f32>(0f, 0f, 0f)) + max(((_e5041 * _e5061) + (_e5045 * _e5063)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e5041 * _e5071) - (_e5045 * _e5074)), vec3<f32>(0f, 0f, 0f)) + max(((_e5041 * _e5078) + (_e5045 * _e5080)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e5049 == 0i))));
                        phi_21319_ = (_e5049 + 1i);
                    }
                }
                let _e5094 = local_67;
                phi_21321_ = mix(max(_e5040, vec3<f32>(0f, 0f, 0f)), _e5094, _e4961);
            } else {
                phi_21321_ = vec3(max(_e5038, 0f));
            }
            let _e5099 = phi_21321_;
            let _e5101 = ((_e5099 * _e1811) * _e1802);
            switch bitcast<i32>(0u) {
                default: {
                    let _e5104 = clamp(dot(_e4950, _e1375), 0f, 1f);
                    if (_e5104 <= 0f) {
                        phi_21328_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e5107 = clamp(dot(_e4950, _e1383), 0f, 1f);
                    let _e5117 = global_22.member_2[0u];
                    let _e5119 = clamp((_e2581 * _e5117), 0.045f, 1f);
                    let _e5120 = (_e5119 * _e5119);
                    let _e5121 = (_e5120 * _e5120);
                    let _e5122 = (_e5107 * _e5107);
                    let _e5125 = ((_e5122 * (_e5121 - 1f)) + 1f);
                    let _e5129 = (_e4952 * _e4952);
                    let _e5130 = (1f - _e5121);
                    let _e5135 = (_e5104 * _e5104);
                    let _e5143 = ((_e5121 / ((3.1415927f * _e5125) * _e5125)) * (0.5f / max(((_e5104 * sqrt(((_e5129 * _e5130) + _e5121))) + (_e4952 * sqrt(((_e5135 * _e5130) + _e5121)))), 0.00001f)));
                    let _e5146 = global_22.member_2[3u];
                    phi_21327_ = _e5143;
                    if (_e5146 > 0.5f) {
                        let _e5150 = global_22.member_2[1u];
                        let _e5152 = clamp((_e2581 * _e5150), 0.045f, 1f);
                        let _e5153 = (_e5152 * _e5152);
                        let _e5154 = (_e5153 * _e5153);
                        let _e5157 = ((_e5122 * (_e5154 - 1f)) + 1f);
                        let _e5161 = (1f - _e5154);
                        let _e5176 = global_22.member_2[2u];
                        phi_21327_ = mix(_e5143, ((_e5154 / ((3.1415927f * _e5157) * _e5157)) * (0.5f / max(((_e5104 * sqrt(((_e5129 * _e5161) + _e5154))) + (_e4952 * sqrt(((_e5135 * _e5161) + _e5154)))), 0.00001f))), _e5176);
                    }
                    let _e5179 = phi_21327_;
                    phi_21328_ = ((_e4956 + ((vec3<f32>(1f, 1f, 1f) - _e4956) * pow((1f - clamp(dot(_e1381, _e1383), 0f, 1f)), 5f))) * ((_e5179 * 3.1415927f) * _e5104));
                    break;
                }
            }
            let _e5184 = phi_21328_;
            let _e5186 = ((_e5184 * _e1811) * _e1802);
            phi_13531_ = _e4979;
            if _e4979 {
                phi_13531_ = (dot(_e1386, _e1375) < 0.35f);
            }
            let _e5190 = phi_13531_;
            phi_13537_ = _e5190;
            if _e5190 {
                phi_13537_ = (_e1810 > 0f);
            }
            let _e5193 = phi_13537_;
            phi_21478_ = _e5101;
            if _e5193 {
                if _e1389 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e5197 = global.member_21[0u];
                            let _e5198 = i32(_e5197);
                            if ((_e1392 < 0.5f) || (_e5198 == 0i)) {
                                let _e5205 = global_22.member_1[1u];
                                let _e5208 = ((1200f / _e4990) / (0.6f + (6f * _e5205)));
                                let _e5210 = (-(_e5208) * _e5208);
                                phi_21387_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5210 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5210 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5210 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5210 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5210 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5210 * 0.13495277f))));
                                break;
                            }
                            let _e5235 = global.member_20;
                            let _e5240 = global.member_20[3u];
                            let _e5241 = (dot(_e5235.xyz, _e1379) + _e5240);
                            phi_21333_ = 0i;
                            loop {
                                let _e5243 = phi_21333_;
                                local_68 = _e5243;
                                local_69 = _e5243;
                                local_70 = _e5243;
                                local_71 = _e5243;
                                local_72 = _e5243;
                                local_73 = _e5243;
                                local_76 = _e5243;
                                local_77 = _e5243;
                                local_78 = _e5243;
                                let _e5245 = (_e5243 < (_e5198 - 1i));
                                phi_15224_ = _e5245;
                                if _e5245 {
                                    let _e5248 = global.member_16[_e5243];
                                    phi_15224_ = (_e5241 > _e5248);
                                }
                                let _e5251 = phi_15224_;
                                if _e5251 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_21333_ = (_e5243 + 1i);
                                }
                            }
                            let _e5255 = local_68;
                            let _e5257 = global.member_16[_e5255];
                            if (_e5241 > _e5257) {
                                let _e5262 = global_22.member_1[1u];
                                let _e5265 = ((1200f / _e4990) / (0.6f + (6f * _e5262)));
                                let _e5267 = (-(_e5265) * _e5265);
                                phi_21387_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5267 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5267 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5267 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5267 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5267 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5267 * 0.13495277f))));
                                break;
                            }
                            let _e5293 = local_69;
                            let _e5295 = global.member_18[_e5293];
                            let _e5299 = (_e1379 - (_e1386 * max((_e5295 * 2f), 0.004f)));
                            let _e5301 = (_e5299 + (_e1375 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e5305 = local_70;
                                    let _e5307 = global.member_14[_e5305];
                                    let _e5312 = (_e5307 * vec4<f32>(_e5301.x, _e5301.y, _e5301.z, 1f));
                                    let _e5314 = (_e5312.x < 0f);
                                    phi_15411_ = _e5314;
                                    local_75 = _e5307;
                                    if !(_e5314) {
                                        phi_15411_ = (_e5312.x > 1f);
                                    }
                                    let _e5318 = phi_15411_;
                                    phi_15418_ = _e5318;
                                    if !(_e5318) {
                                        phi_15418_ = (_e5312.y < 0f);
                                    }
                                    let _e5323 = phi_15418_;
                                    phi_15425_ = _e5323;
                                    if !(_e5323) {
                                        phi_15425_ = (_e5312.y > 1f);
                                    }
                                    let _e5328 = phi_15425_;
                                    if _e5328 {
                                        phi_21346_ = 1f;
                                        break;
                                    }
                                    let _e5330 = local_71;
                                    let _e5334 = local_72;
                                    let _e5340 = global.member_23;
                                    let _e5341 = _e5340.xy;
                                    let _e5342 = (vec2<f32>(f32((_e5330 & 1i)), f32((_e5334 >> bitcast<u32>(1i)))) * _e5341);
                                    let _e5347 = local_73;
                                    let _e5349 = global.member_19[_e5347];
                                    let _e5350 = (min(_e5312.z, 1f) - _e5349);
                                    let _e5353 = global.member_22;
                                    let _e5354 = _e5353.xy;
                                    let _e5355 = (_e5354 * 0.5f);
                                    let _e5357 = (_e5342 + (_e5312.xy * _e5341));
                                    let _e5358 = (_e5342 + _e5355);
                                    let _e5360 = ((_e5342 + _e5341) - _e5355);
                                    let _e5365 = vec4<f32>(_e5358.x, _e5358.y, _e5360.x, _e5360.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5369 = global.member_22[2u];
                                            let _e5370 = i32(_e5369);
                                            if (_e5370 <= 0i) {
                                                let _e5374 = clamp(_e5357, _e5365.xy, _e5365.zw);
                                                let _e5379 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5374.x, _e5374.y, _e5350).xy, _e5350);
                                                phi_21345_ = _e5379;
                                                break;
                                            }
                                            let _e5381 = ((_e5357 / _e5354) + vec2<f32>(0.5f, 0.5f));
                                            let _e5382 = floor(_e5381);
                                            let _e5383 = (_e5381 - _e5382);
                                            let _e5385 = (_e5370 == 1i);
                                            if _e5385 {
                                                let _e5386 = (_e5383 * 2f);
                                                local_29[0i] = (vec2<f32>(3f, 3f) - _e5386);
                                                local_29[1i] = (vec2<f32>(1f, 1f) + _e5386);
                                                let _e5392 = local_29[0i];
                                                local_30[0i] = (((vec2<f32>(2f, 2f) - _e5383) / _e5392) - vec2<f32>(1f, 1f));
                                                let _e5396 = local_29[1i];
                                                local_30[1i] = ((_e5383 / _e5396) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e5400 = (_e5383 * 3f);
                                                local_29[0i] = (vec2<f32>(4f, 4f) - _e5400);
                                                local_29[1i] = vec2<f32>(7f, 7f);
                                                local_29[2i] = (vec2<f32>(1f, 1f) + _e5400);
                                                let _e5408 = local_29[0i];
                                                local_30[0i] = (((vec2<f32>(3f, 3f) - (_e5383 * 2f)) / _e5408) - vec2<f32>(2f, 2f));
                                                let _e5413 = local_29[1i];
                                                local_30[1i] = ((vec2<f32>(3f, 3f) + _e5383) / _e5413);
                                                let _e5416 = local_29[2i];
                                                local_30[2i] = ((_e5383 / _e5416) + vec2<f32>(2f, 2f));
                                            }
                                            let _e5421 = select(3i, 2i, _e5385);
                                            phi_21338_ = 0f;
                                            phi_21335_ = 0i;
                                            loop {
                                                let _e5423 = phi_21338_;
                                                let _e5425 = phi_21335_;
                                                local_74 = _e5423;
                                                if (_e5425 < _e5421) {
                                                    phi_21344_ = _e5423;
                                                    phi_21341_ = 0i;
                                                    loop {
                                                        let _e5428 = phi_21344_;
                                                        let _e5430 = phi_21341_;
                                                        local_99 = _e5428;
                                                        if (_e5430 < _e5421) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5434 = local_30[_e5430][0u];
                                                            let _e5437 = local_30[_e5425][1u];
                                                            let _e5443 = clamp((_e5354 * ((_e5382 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5434, _e5437))), _e5365.xy, _e5365.zw);
                                                            let _e5446 = local_29[_e5430][0u];
                                                            let _e5449 = local_29[_e5425][1u];
                                                            let _e5455 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5443.x, _e5443.y, _e5350).xy, _e5350);
                                                            phi_21344_ = (_e5428 + ((_e5446 * _e5449) * _e5455));
                                                            phi_21341_ = (_e5430 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7928 = local_99;
                                                    phi_21338_ = _e7928;
                                                    phi_21335_ = (_e5425 + 1i);
                                                }
                                            }
                                            let _e5461 = local_74;
                                            phi_21345_ = (_e5461 * select(0.0069444445f, 0.0625f, _e5385));
                                            break;
                                        }
                                    }
                                    let _e5464 = phi_21345_;
                                    phi_21346_ = _e5464;
                                    break;
                                }
                            }
                            let _e5466 = phi_21346_;
                            if (_e5466 <= 0f) {
                                phi_21387_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_21349_ = vec3<f32>(1f, 1f, 1f);
                            phi_21348_ = vec3<f32>(0f, 0f, 0f);
                            phi_21347_ = 0i;
                            loop {
                                let _e5469 = phi_21349_;
                                let _e5471 = phi_21348_;
                                let _e5473 = phi_21347_;
                                local_103 = _e5471;
                                if (_e5473 < 4i) {
                                    local_31 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e5476 = local_31[_e5473];
                                    let _e5480 = global_22.member_1[1u];
                                    let _e5483 = ((_e5476 * 1000f) / (0.6f + (6f * _e5480)));
                                    let _e5485 = (-(_e5483) * _e5483);
                                    let _e5508 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5485 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5485 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5485 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5485 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5485 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5485 * 0.13495277f))));
                                    local_32 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e5511 = local_32[_e5473];
                                    let _e5513 = (_e5299 + (_e1375 * _e5511));
                                    local_100 = _e5508;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5520 = local_75;
                                            let _e5521 = (_e5520 * vec4<f32>(_e5513.x, _e5513.y, _e5513.z, 1f));
                                            let _e5523 = (_e5521.x < 0f);
                                            phi_15743_ = _e5523;
                                            if !(_e5523) {
                                                phi_15743_ = (_e5521.x > 1f);
                                            }
                                            let _e5527 = phi_15743_;
                                            phi_15750_ = _e5527;
                                            if !(_e5527) {
                                                phi_15750_ = (_e5521.y < 0f);
                                            }
                                            let _e5532 = phi_15750_;
                                            phi_15757_ = _e5532;
                                            if !(_e5532) {
                                                phi_15757_ = (_e5521.y > 1f);
                                            }
                                            let _e5537 = phi_15757_;
                                            if _e5537 {
                                                phi_21370_ = 1f;
                                                break;
                                            }
                                            let _e5539 = local_76;
                                            let _e5543 = local_77;
                                            let _e5549 = global.member_23;
                                            let _e5550 = _e5549.xy;
                                            let _e5551 = (vec2<f32>(f32((_e5539 & 1i)), f32((_e5543 >> bitcast<u32>(1i)))) * _e5550);
                                            let _e5556 = local_78;
                                            let _e5558 = global.member_19[_e5556];
                                            let _e5559 = (min(_e5521.z, 1f) - _e5558);
                                            let _e5562 = global.member_22;
                                            let _e5563 = _e5562.xy;
                                            let _e5564 = (_e5563 * 0.5f);
                                            let _e5566 = (_e5551 + (_e5521.xy * _e5550));
                                            let _e5567 = (_e5551 + _e5564);
                                            let _e5569 = ((_e5551 + _e5550) - _e5564);
                                            let _e5574 = vec4<f32>(_e5567.x, _e5567.y, _e5569.x, _e5569.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e5578 = global.member_22[2u];
                                                    let _e5579 = i32(_e5578);
                                                    if (_e5579 <= 0i) {
                                                        let _e5583 = clamp(_e5566, _e5574.xy, _e5574.zw);
                                                        let _e5588 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5583.x, _e5583.y, _e5559).xy, _e5559);
                                                        phi_21369_ = _e5588;
                                                        break;
                                                    }
                                                    let _e5590 = ((_e5566 / _e5563) + vec2<f32>(0.5f, 0.5f));
                                                    let _e5591 = floor(_e5590);
                                                    let _e5592 = (_e5590 - _e5591);
                                                    let _e5594 = (_e5579 == 1i);
                                                    if _e5594 {
                                                        let _e5595 = (_e5592 * 2f);
                                                        local_27[0i] = (vec2<f32>(3f, 3f) - _e5595);
                                                        local_27[1i] = (vec2<f32>(1f, 1f) + _e5595);
                                                        let _e5601 = local_27[0i];
                                                        local_28[0i] = (((vec2<f32>(2f, 2f) - _e5592) / _e5601) - vec2<f32>(1f, 1f));
                                                        let _e5605 = local_27[1i];
                                                        local_28[1i] = ((_e5592 / _e5605) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e5609 = (_e5592 * 3f);
                                                        local_27[0i] = (vec2<f32>(4f, 4f) - _e5609);
                                                        local_27[1i] = vec2<f32>(7f, 7f);
                                                        local_27[2i] = (vec2<f32>(1f, 1f) + _e5609);
                                                        let _e5617 = local_27[0i];
                                                        local_28[0i] = (((vec2<f32>(3f, 3f) - (_e5592 * 2f)) / _e5617) - vec2<f32>(2f, 2f));
                                                        let _e5622 = local_27[1i];
                                                        local_28[1i] = ((vec2<f32>(3f, 3f) + _e5592) / _e5622);
                                                        let _e5625 = local_27[2i];
                                                        local_28[2i] = ((_e5592 / _e5625) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e5630 = select(3i, 2i, _e5594);
                                                    phi_21362_ = 0f;
                                                    phi_21359_ = 0i;
                                                    loop {
                                                        let _e5632 = phi_21362_;
                                                        let _e5634 = phi_21359_;
                                                        local_79 = _e5632;
                                                        if (_e5634 < _e5630) {
                                                            phi_21368_ = _e5632;
                                                            phi_21365_ = 0i;
                                                            loop {
                                                                let _e5637 = phi_21368_;
                                                                let _e5639 = phi_21365_;
                                                                local_102 = _e5637;
                                                                if (_e5639 < _e5630) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e5643 = local_28[_e5639][0u];
                                                                    let _e5646 = local_28[_e5634][1u];
                                                                    let _e5652 = clamp((_e5563 * ((_e5591 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5643, _e5646))), _e5574.xy, _e5574.zw);
                                                                    let _e5655 = local_27[_e5639][0u];
                                                                    let _e5658 = local_27[_e5634][1u];
                                                                    let _e5664 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5652.x, _e5652.y, _e5559).xy, _e5559);
                                                                    phi_21368_ = (_e5637 + ((_e5655 * _e5658) * _e5664));
                                                                    phi_21365_ = (_e5639 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e7951 = local_102;
                                                            phi_21362_ = _e7951;
                                                            phi_21359_ = (_e5634 + 1i);
                                                        }
                                                    }
                                                    let _e5670 = local_79;
                                                    phi_21369_ = (_e5670 * select(0.0069444445f, 0.0625f, _e5594));
                                                    break;
                                                }
                                            }
                                            let _e5673 = phi_21369_;
                                            phi_21370_ = _e5673;
                                            break;
                                        }
                                    }
                                    let _e5675 = phi_21370_;
                                    local_101 = (_e5471 + ((_e5469 - _e5508) * _e5675));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7937 = local_100;
                                    phi_21349_ = _e7937;
                                    let _e7940 = local_101;
                                    phi_21348_ = _e7940;
                                    phi_21347_ = (_e5473 + 1i);
                                }
                            }
                            let _e7960 = local_103;
                            phi_21387_ = _e7960;
                            break;
                        }
                    }
                    let _e5680 = phi_21387_;
                    phi_21388_ = _e5680;
                } else {
                    let _e5684 = global_22.member_1[1u];
                    let _e5687 = ((1200f / _e4990) / (0.6f + (6f * _e5684)));
                    let _e5689 = (-(_e5687) * _e5687);
                    phi_21388_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5689 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5689 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5689 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5689 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5689 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5689 * 0.13495277f))));
                }
                let _e5714 = phi_21388_;
                phi_21478_ = (_e5101 + ((_e5714 * _e1811) * ((clamp((0.3f - dot(_e1386, _e1375)), 0f, 1f) * _e4978) * 2f)));
            }
            let _e5724 = phi_21478_;
            let _e5727 = global.member_13[3u];
            phi_21489_ = _e5186;
            phi_21477_ = _e5724;
            if (_e5727 > 0.5f) {
                let _e5730 = global.member_11;
                let _e5735 = global.member_11[3u];
                let _e5737 = global_19;
                let _e5740 = global.member_12;
                let _e5745 = global.member_13;
                let _e5748 = clamp(floor((_e5737.xy * _e5740.xy)), vec2<f32>(0f, 0f), (_e5745.xy - vec2<f32>(1f, 1f)));
                let _e5753 = global.member_12[2u];
                let _e5757 = global.member_12[3u];
                let _e5762 = global.member_13[2u];
                let _e5767 = global.member_13[1u];
                let _e5773 = global.member_13[0u];
                let _e5777 = u32(((((clamp(floor(((log2(max((dot(_e5730.xyz, _e1379) + _e5735), 0.000001f)) * _e5753) + _e5757)), 0f, (_e5762 - 1f)) * _e5767) + _e5748.y) * _e5773) + _e5748.x));
                let _e5784 = global_20.member[(_e5777 >> bitcast<u32>(2i))][(_e5777 & 3u)];
                let _e5785 = (_e5784 & 65535u);
                phi_21514_ = _e5186;
                phi_21479_ = _e5724;
                phi_21414_ = _e5785;
                loop {
                    let _e5789 = phi_21514_;
                    let _e5791 = phi_21479_;
                    let _e5793 = phi_21414_;
                    local_115 = _e5789;
                    local_116 = _e5791;
                    if (_e5793 < (_e5785 + (_e5784 >> bitcast<u32>(16i)))) {
                        let _e5796 = (_e5793 / 3u);
                        let _e5803 = global_21.member[(_e5796 >> bitcast<u32>(2i))][(_e5796 & 3u)];
                        let _e5809 = ((_e5803 >> bitcast<u32>(((_e5793 - (_e5796 * 3u)) * 10u))) & 1023u);
                        let _e5812 = global_15.member[_e5809];
                        let _e5814 = (_e5812.xyz - _e1379);
                        let _e5815 = dot(_e5814, _e5814);
                        let _e5817 = (_e5815 * _e5812.w);
                        let _e5820 = clamp((1f - (_e5817 * _e5817)), 0f, 1f);
                        let _e5823 = (_e5814 * inverseSqrt(max(_e5815, 0.00000001f)));
                        let _e5826 = global_17.member[_e5809];
                        let _e5829 = global_18.member[_e5809];
                        let _e5837 = clamp(((dot(-(_e5823), _e5829.xyz) * _e5826.w) + _e5829.w), 0f, 1f);
                        let _e5844 = (_e5826.xyz * ((((_e5820 * _e5820) * _e5837) * _e5837) / max(_e5815, 0.0001f)));
                        if _e1389 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e5848 = global.member_21[2u];
                                    let _e5849 = u32(_e5848);
                                    if (_e5809 < _e5849) {
                                        let _e5853 = global.member_26[_e5809];
                                        let _e5856 = global.member_15[_e5809];
                                        let _e5865 = (_e5853.z * max((_e5856 * vec4<f32>(_e1379.x, _e1379.y, _e1379.z, 1f)).w, 0f));
                                        let _e5868 = global.member_25[0u];
                                        let _e5874 = global.member_25[1u];
                                        let _e5877 = ((_e1379 + (_e1386 * (_e5865 * _e5868))) + (_e5823 * (_e5865 * _e5874)));
                                        let _e5882 = (_e5856 * vec4<f32>(_e5877.x, _e5877.y, _e5877.z, 1f));
                                        if (_e5882.w <= 0f) {
                                            phi_21541_ = 1f;
                                            break;
                                        }
                                        let _e5887 = (_e5882.xyz / vec3(_e5882.w));
                                        let _e5889 = (_e5887.x < 0f);
                                        phi_16297_ = _e5889;
                                        if !(_e5889) {
                                            phi_16297_ = (_e5887.x > 1f);
                                        }
                                        let _e5893 = phi_16297_;
                                        phi_16304_ = _e5893;
                                        if !(_e5893) {
                                            phi_16304_ = (_e5887.y < 0f);
                                        }
                                        let _e5898 = phi_16304_;
                                        phi_16311_ = _e5898;
                                        if !(_e5898) {
                                            phi_16311_ = (_e5887.y > 1f);
                                        }
                                        let _e5903 = phi_16311_;
                                        phi_16318_ = _e5903;
                                        if !(_e5903) {
                                            phi_16318_ = (_e5887.z > 1f);
                                        }
                                        let _e5908 = phi_16318_;
                                        if _e5908 {
                                            phi_21541_ = 1f;
                                            break;
                                        }
                                        let _e5911 = _e5853.xy;
                                        let _e5913 = global.member_23;
                                        let _e5914 = _e5913.zw;
                                        let _e5916 = global.member_22;
                                        let _e5917 = _e5916.xy;
                                        let _e5918 = (_e5917 * 0.5f);
                                        let _e5920 = (_e5911 + (_e5887.xy * _e5914));
                                        let _e5921 = (_e5911 + _e5918);
                                        let _e5923 = ((_e5911 + _e5914) - _e5918);
                                        let _e5928 = vec4<f32>(_e5921.x, _e5921.y, _e5923.x, _e5923.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5932 = global.member_22[2u];
                                                let _e5933 = i32(_e5932);
                                                if (_e5933 <= 0i) {
                                                    let _e5937 = clamp(_e5920, _e5928.xy, _e5928.zw);
                                                    let _e5942 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5937.x, _e5937.y, _e5887.z).xy, _e5887.z);
                                                    phi_21540_ = _e5942;
                                                    break;
                                                }
                                                let _e5944 = ((_e5920 / _e5917) + vec2<f32>(0.5f, 0.5f));
                                                let _e5945 = floor(_e5944);
                                                let _e5946 = (_e5944 - _e5945);
                                                let _e5948 = (_e5933 == 1i);
                                                if _e5948 {
                                                    let _e5949 = (_e5946 * 2f);
                                                    local_23[0i] = (vec2<f32>(3f, 3f) - _e5949);
                                                    local_23[1i] = (vec2<f32>(1f, 1f) + _e5949);
                                                    let _e5955 = local_23[0i];
                                                    local_24[0i] = (((vec2<f32>(2f, 2f) - _e5946) / _e5955) - vec2<f32>(1f, 1f));
                                                    let _e5959 = local_23[1i];
                                                    local_24[1i] = ((_e5946 / _e5959) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e5963 = (_e5946 * 3f);
                                                    local_23[0i] = (vec2<f32>(4f, 4f) - _e5963);
                                                    local_23[1i] = vec2<f32>(7f, 7f);
                                                    local_23[2i] = (vec2<f32>(1f, 1f) + _e5963);
                                                    let _e5971 = local_23[0i];
                                                    local_24[0i] = (((vec2<f32>(3f, 3f) - (_e5946 * 2f)) / _e5971) - vec2<f32>(2f, 2f));
                                                    let _e5976 = local_23[1i];
                                                    local_24[1i] = ((vec2<f32>(3f, 3f) + _e5946) / _e5976);
                                                    let _e5979 = local_23[2i];
                                                    local_24[2i] = ((_e5946 / _e5979) + vec2<f32>(2f, 2f));
                                                }
                                                let _e5984 = select(3i, 2i, _e5948);
                                                phi_21533_ = 0f;
                                                phi_21530_ = 0i;
                                                loop {
                                                    let _e5986 = phi_21533_;
                                                    let _e5988 = phi_21530_;
                                                    local_80 = _e5986;
                                                    if (_e5988 < _e5984) {
                                                        phi_21539_ = _e5986;
                                                        phi_21536_ = 0i;
                                                        loop {
                                                            let _e5991 = phi_21539_;
                                                            let _e5993 = phi_21536_;
                                                            local_106 = _e5991;
                                                            if (_e5993 < _e5984) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e5997 = local_24[_e5993][0u];
                                                                let _e6000 = local_24[_e5988][1u];
                                                                let _e6006 = clamp((_e5917 * ((_e5945 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5997, _e6000))), _e5928.xy, _e5928.zw);
                                                                let _e6009 = local_23[_e5993][0u];
                                                                let _e6012 = local_23[_e5988][1u];
                                                                let _e6018 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6006.x, _e6006.y, _e5887.z).xy, _e5887.z);
                                                                phi_21539_ = (_e5991 + ((_e6009 * _e6012) * _e6018));
                                                                phi_21536_ = (_e5993 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7976 = local_106;
                                                        phi_21533_ = _e7976;
                                                        phi_21530_ = (_e5988 + 1i);
                                                    }
                                                }
                                                let _e6024 = local_80;
                                                phi_21540_ = (_e6024 * select(0.0069444445f, 0.0625f, _e5948));
                                                break;
                                            }
                                        }
                                        let _e6027 = phi_21540_;
                                        phi_21541_ = _e6027;
                                        break;
                                    }
                                    let _e6028 = (_e5809 - _e5849);
                                    let _e6031 = global.member_21[3u];
                                    if (_e6028 >= u32(_e6031)) {
                                        phi_21541_ = 1f;
                                        break;
                                    }
                                    let _e6036 = global.member_27[_e6028];
                                    let _e6039 = global.member_28[_e6028];
                                    let _e6041 = _e6036.xyz;
                                    let _e6044 = (_e6036.w * length((_e1379 - _e6041)));
                                    let _e6047 = global.member_25[0u];
                                    let _e6053 = global.member_25[1u];
                                    let _e6057 = (((_e1379 + (_e1386 * (_e6044 * _e6047))) + (_e5823 * (_e6044 * _e6053))) - _e6041);
                                    let _e6058 = abs(_e6057);
                                    let _e6061 = (_e6058.x >= _e6058.y);
                                    phi_16388_ = _e6061;
                                    if _e6061 {
                                        phi_16388_ = (_e6058.x >= _e6058.z);
                                    }
                                    let _e6065 = phi_16388_;
                                    if _e6065 {
                                        phi_21517_ = select(1i, 0i, (_e6057.x > 0f));
                                        phi_21515_ = _e6058.x;
                                    } else {
                                        let _e6070 = (_e6058.y >= _e6058.z);
                                        if _e6070 {
                                            phi_21518_ = select(3i, 2i, (_e6057.y > 0f));
                                        } else {
                                            phi_21518_ = select(5i, 4i, (_e6057.z > 0f));
                                        }
                                        let _e6078 = phi_21518_;
                                        phi_21517_ = _e6078;
                                        phi_21515_ = select(_e6058.z, _e6058.y, _e6070);
                                    }
                                    let _e6081 = phi_21517_;
                                    let _e6083 = phi_21515_;
                                    if (_e6083 <= 0f) {
                                        phi_21541_ = 1f;
                                        break;
                                    }
                                    local_25 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e6086 = local_25[_e6081];
                                    local_26 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e6089 = local_26[_e6081];
                                    let _e6094 = global.member_24[2u];
                                    let _e6097 = (vec2<f32>(dot(_e6057, _e6086), dot(_e6057, _e6089)) / vec2((_e6083 * _e6094)));
                                    let _e6101 = (_e6039.z + (_e6039.w / _e6083));
                                    if (_e6101 > 1f) {
                                        phi_21541_ = 1f;
                                        break;
                                    }
                                    let _e6116 = global.member_24;
                                    let _e6117 = _e6116.xy;
                                    let _e6119 = (_e6039.xy + (vec2<f32>(f32((_e6081 - (i32(floor((f32(_e6081) / f32(3i)))) * 3i))), f32((_e6081 / 3i))) * _e6117));
                                    let _e6128 = global.member_22;
                                    let _e6129 = _e6128.xy;
                                    let _e6130 = (_e6129 * 0.5f);
                                    let _e6132 = (_e6119 + (vec2<f32>((0.5f + (0.5f * _e6097.x)), (0.5f - (0.5f * _e6097.y))) * _e6117));
                                    let _e6133 = (_e6119 + _e6130);
                                    let _e6135 = ((_e6119 + _e6117) - _e6130);
                                    let _e6140 = vec4<f32>(_e6133.x, _e6133.y, _e6135.x, _e6135.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6144 = global.member_22[2u];
                                            let _e6145 = i32(_e6144);
                                            if (_e6145 <= 0i) {
                                                let _e6149 = clamp(_e6132, _e6140.xy, _e6140.zw);
                                                let _e6154 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6149.x, _e6149.y, _e6101).xy, _e6101);
                                                phi_21529_ = _e6154;
                                                break;
                                            }
                                            let _e6156 = ((_e6132 / _e6129) + vec2<f32>(0.5f, 0.5f));
                                            let _e6157 = floor(_e6156);
                                            let _e6158 = (_e6156 - _e6157);
                                            let _e6160 = (_e6145 == 1i);
                                            if _e6160 {
                                                let _e6161 = (_e6158 * 2f);
                                                local_21[0i] = (vec2<f32>(3f, 3f) - _e6161);
                                                local_21[1i] = (vec2<f32>(1f, 1f) + _e6161);
                                                let _e6167 = local_21[0i];
                                                local_22[0i] = (((vec2<f32>(2f, 2f) - _e6158) / _e6167) - vec2<f32>(1f, 1f));
                                                let _e6171 = local_21[1i];
                                                local_22[1i] = ((_e6158 / _e6171) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e6175 = (_e6158 * 3f);
                                                local_21[0i] = (vec2<f32>(4f, 4f) - _e6175);
                                                local_21[1i] = vec2<f32>(7f, 7f);
                                                local_21[2i] = (vec2<f32>(1f, 1f) + _e6175);
                                                let _e6183 = local_21[0i];
                                                local_22[0i] = (((vec2<f32>(3f, 3f) - (_e6158 * 2f)) / _e6183) - vec2<f32>(2f, 2f));
                                                let _e6188 = local_21[1i];
                                                local_22[1i] = ((vec2<f32>(3f, 3f) + _e6158) / _e6188);
                                                let _e6191 = local_21[2i];
                                                local_22[2i] = ((_e6158 / _e6191) + vec2<f32>(2f, 2f));
                                            }
                                            let _e6196 = select(3i, 2i, _e6160);
                                            phi_21522_ = 0f;
                                            phi_21519_ = 0i;
                                            loop {
                                                let _e6198 = phi_21522_;
                                                let _e6200 = phi_21519_;
                                                local_81 = _e6198;
                                                if (_e6200 < _e6196) {
                                                    phi_21528_ = _e6198;
                                                    phi_21525_ = 0i;
                                                    loop {
                                                        let _e6203 = phi_21528_;
                                                        let _e6205 = phi_21525_;
                                                        local_107 = _e6203;
                                                        if (_e6205 < _e6196) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6209 = local_22[_e6205][0u];
                                                            let _e6212 = local_22[_e6200][1u];
                                                            let _e6218 = clamp((_e6129 * ((_e6157 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6209, _e6212))), _e6140.xy, _e6140.zw);
                                                            let _e6221 = local_21[_e6205][0u];
                                                            let _e6224 = local_21[_e6200][1u];
                                                            let _e6230 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6218.x, _e6218.y, _e6101).xy, _e6101);
                                                            phi_21528_ = (_e6203 + ((_e6221 * _e6224) * _e6230));
                                                            phi_21525_ = (_e6205 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7988 = local_107;
                                                    phi_21522_ = _e7988;
                                                    phi_21519_ = (_e6200 + 1i);
                                                }
                                            }
                                            let _e6236 = local_81;
                                            phi_21529_ = (_e6236 * select(0.0069444445f, 0.0625f, _e6160));
                                            break;
                                        }
                                    }
                                    let _e6239 = phi_21529_;
                                    phi_21541_ = _e6239;
                                    break;
                                }
                            }
                            let _e6241 = phi_21541_;
                            phi_21542_ = _e6241;
                        } else {
                            phi_21542_ = 1f;
                        }
                        let _e6243 = phi_21542_;
                        let _e6245 = dot(_e5029, _e5823);
                        let _e6247 = vec3<f32>(dot(_e5022, _e5823), _e6245, dot(_e5036, _e5823));
                        if _e4973 {
                            let _e6248 = clamp(_e6247, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e6252 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e6248 * _e6248)), vec3<f32>(0f, 0f, 0f)));
                            phi_21544_ = vec3<f32>(0f, 0f, 0f);
                            phi_21543_ = 0i;
                            loop {
                                let _e6254 = phi_21544_;
                                let _e6256 = phi_21543_;
                                local_82 = _e6254;
                                if (_e6256 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6261 = local_3[_e6256];
                                    let _e6264 = local_2[_e6256];
                                    let _e6268 = local_3[_e6256];
                                    let _e6270 = local_2[_e6256];
                                    let _e6278 = local_1[_e6256];
                                    let _e6281 = local[_e6256];
                                    let _e6285 = local_1[_e6256];
                                    let _e6287 = local[_e6256];
                                    phi_21544_ = (_e6254 + ((((max(_e6248, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e6248 * _e6261) - (_e6252 * _e6264)), vec3<f32>(0f, 0f, 0f)) + max(((_e6248 * _e6268) + (_e6252 * _e6270)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e6248 * _e6278) - (_e6252 * _e6281)), vec3<f32>(0f, 0f, 0f)) + max(((_e6248 * _e6285) + (_e6252 * _e6287)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e6256 == 0i))));
                                    phi_21543_ = (_e6256 + 1i);
                                }
                            }
                            let _e6301 = local_82;
                            phi_21545_ = mix(max(_e6247, vec3<f32>(0f, 0f, 0f)), _e6301, _e4961);
                        } else {
                            phi_21545_ = vec3(max(_e6245, 0f));
                        }
                        let _e6306 = phi_21545_;
                        let _e6309 = (_e5791 + ((_e6306 * _e5844) * _e6243));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6312 = normalize((_e5823 + _e1381));
                                let _e6314 = clamp(dot(_e4950, _e5823), 0f, 1f);
                                if (_e6314 <= 0f) {
                                    phi_21585_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e6317 = clamp(dot(_e4950, _e6312), 0f, 1f);
                                let _e6327 = global_22.member_2[0u];
                                let _e6329 = clamp((_e2581 * _e6327), 0.045f, 1f);
                                let _e6330 = (_e6329 * _e6329);
                                let _e6331 = (_e6330 * _e6330);
                                let _e6332 = (_e6317 * _e6317);
                                let _e6335 = ((_e6332 * (_e6331 - 1f)) + 1f);
                                let _e6339 = (_e4952 * _e4952);
                                let _e6340 = (1f - _e6331);
                                let _e6345 = (_e6314 * _e6314);
                                let _e6353 = ((_e6331 / ((3.1415927f * _e6335) * _e6335)) * (0.5f / max(((_e6314 * sqrt(((_e6339 * _e6340) + _e6331))) + (_e4952 * sqrt(((_e6345 * _e6340) + _e6331)))), 0.00001f)));
                                let _e6356 = global_22.member_2[3u];
                                phi_21584_ = _e6353;
                                if (_e6356 > 0.5f) {
                                    let _e6360 = global_22.member_2[1u];
                                    let _e6362 = clamp((_e2581 * _e6360), 0.045f, 1f);
                                    let _e6363 = (_e6362 * _e6362);
                                    let _e6364 = (_e6363 * _e6363);
                                    let _e6367 = ((_e6332 * (_e6364 - 1f)) + 1f);
                                    let _e6371 = (1f - _e6364);
                                    let _e6386 = global_22.member_2[2u];
                                    phi_21584_ = mix(_e6353, ((_e6364 / ((3.1415927f * _e6367) * _e6367)) * (0.5f / max(((_e6314 * sqrt(((_e6339 * _e6371) + _e6364))) + (_e4952 * sqrt(((_e6345 * _e6371) + _e6364)))), 0.00001f))), _e6386);
                                }
                                let _e6389 = phi_21584_;
                                phi_21585_ = ((_e4956 + ((vec3<f32>(1f, 1f, 1f) - _e4956) * pow((1f - clamp(dot(_e1381, _e6312), 0f, 1f)), 5f))) * ((_e6389 * 3.1415927f) * _e6314));
                                break;
                            }
                        }
                        let _e6394 = phi_21585_;
                        local_104 = (_e5789 + ((_e6394 * _e5844) * _e6243));
                        phi_13650_ = _e4979;
                        if _e4979 {
                            phi_13650_ = (dot(_e1386, _e5823) < 0.35f);
                        }
                        let _e6401 = phi_13650_;
                        phi_22419_ = _e6309;
                        if _e6401 {
                            if _e1389 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e6405 = global.member_21[2u];
                                        let _e6408 = global.member_21[3u];
                                        if (_e5809 >= u32((_e6405 + _e6408))) {
                                            let _e6415 = global_22.member_1[1u];
                                            let _e6418 = ((1200f / _e4990) / (0.6f + (6f * _e6415)));
                                            let _e6420 = (-(_e6418) * _e6418);
                                            phi_21696_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6420 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6420 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6420 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6420 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6420 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6420 * 0.13495277f))));
                                            break;
                                        }
                                        let _e6445 = (_e1379 - (_e1386 * 0.004f));
                                        let _e6447 = (_e6445 + (_e5823 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e6449 = u32(_e6405);
                                                let _e6450 = (_e5809 < _e6449);
                                                local_85 = _e6450;
                                                local_87 = _e6449;
                                                if _e6450 {
                                                    let _e6453 = global.member_26[_e5809];
                                                    let _e6456 = global.member_15[_e5809];
                                                    let _e6465 = (_e6453.z * max((_e6456 * vec4<f32>(_e6447.x, _e6447.y, _e6447.z, 1f)).w, 0f));
                                                    let _e6468 = global.member_25[0u];
                                                    let _e6474 = global.member_25[1u];
                                                    let _e6477 = ((_e6447 + (_e1386 * (_e6465 * _e6468))) + (_e5823 * (_e6465 * _e6474)));
                                                    let _e6482 = (_e6456 * vec4<f32>(_e6477.x, _e6477.y, _e6477.z, 1f));
                                                    if (_e6482.w <= 0f) {
                                                        phi_21633_ = 1f;
                                                        break;
                                                    }
                                                    let _e6487 = (_e6482.xyz / vec3(_e6482.w));
                                                    let _e6489 = (_e6487.x < 0f);
                                                    phi_17458_ = _e6489;
                                                    if !(_e6489) {
                                                        phi_17458_ = (_e6487.x > 1f);
                                                    }
                                                    let _e6493 = phi_17458_;
                                                    phi_17465_ = _e6493;
                                                    if !(_e6493) {
                                                        phi_17465_ = (_e6487.y < 0f);
                                                    }
                                                    let _e6498 = phi_17465_;
                                                    phi_17472_ = _e6498;
                                                    if !(_e6498) {
                                                        phi_17472_ = (_e6487.y > 1f);
                                                    }
                                                    let _e6503 = phi_17472_;
                                                    phi_17479_ = _e6503;
                                                    if !(_e6503) {
                                                        phi_17479_ = (_e6487.z > 1f);
                                                    }
                                                    let _e6508 = phi_17479_;
                                                    if _e6508 {
                                                        phi_21633_ = 1f;
                                                        break;
                                                    }
                                                    let _e6511 = _e6453.xy;
                                                    let _e6513 = global.member_23;
                                                    let _e6514 = _e6513.zw;
                                                    let _e6516 = global.member_22;
                                                    let _e6517 = _e6516.xy;
                                                    let _e6518 = (_e6517 * 0.5f);
                                                    let _e6520 = (_e6511 + (_e6487.xy * _e6514));
                                                    let _e6521 = (_e6511 + _e6518);
                                                    let _e6523 = ((_e6511 + _e6514) - _e6518);
                                                    let _e6528 = vec4<f32>(_e6521.x, _e6521.y, _e6523.x, _e6523.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e6532 = global.member_22[2u];
                                                            let _e6533 = i32(_e6532);
                                                            if (_e6533 <= 0i) {
                                                                let _e6537 = clamp(_e6520, _e6528.xy, _e6528.zw);
                                                                let _e6542 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6537.x, _e6537.y, _e6487.z).xy, _e6487.z);
                                                                phi_21632_ = _e6542;
                                                                break;
                                                            }
                                                            let _e6544 = ((_e6520 / _e6517) + vec2<f32>(0.5f, 0.5f));
                                                            let _e6545 = floor(_e6544);
                                                            let _e6546 = (_e6544 - _e6545);
                                                            let _e6548 = (_e6533 == 1i);
                                                            if _e6548 {
                                                                let _e6549 = (_e6546 * 2f);
                                                                local_15[0i] = (vec2<f32>(3f, 3f) - _e6549);
                                                                local_15[1i] = (vec2<f32>(1f, 1f) + _e6549);
                                                                let _e6555 = local_15[0i];
                                                                local_16[0i] = (((vec2<f32>(2f, 2f) - _e6546) / _e6555) - vec2<f32>(1f, 1f));
                                                                let _e6559 = local_15[1i];
                                                                local_16[1i] = ((_e6546 / _e6559) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e6563 = (_e6546 * 3f);
                                                                local_15[0i] = (vec2<f32>(4f, 4f) - _e6563);
                                                                local_15[1i] = vec2<f32>(7f, 7f);
                                                                local_15[2i] = (vec2<f32>(1f, 1f) + _e6563);
                                                                let _e6571 = local_15[0i];
                                                                local_16[0i] = (((vec2<f32>(3f, 3f) - (_e6546 * 2f)) / _e6571) - vec2<f32>(2f, 2f));
                                                                let _e6576 = local_15[1i];
                                                                local_16[1i] = ((vec2<f32>(3f, 3f) + _e6546) / _e6576);
                                                                let _e6579 = local_15[2i];
                                                                local_16[2i] = ((_e6546 / _e6579) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e6584 = select(3i, 2i, _e6548);
                                                            phi_21625_ = 0f;
                                                            phi_21622_ = 0i;
                                                            loop {
                                                                let _e6586 = phi_21625_;
                                                                let _e6588 = phi_21622_;
                                                                local_83 = _e6586;
                                                                if (_e6588 < _e6584) {
                                                                    phi_21631_ = _e6586;
                                                                    phi_21628_ = 0i;
                                                                    loop {
                                                                        let _e6591 = phi_21631_;
                                                                        let _e6593 = phi_21628_;
                                                                        local_108 = _e6591;
                                                                        if (_e6593 < _e6584) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6597 = local_16[_e6593][0u];
                                                                            let _e6600 = local_16[_e6588][1u];
                                                                            let _e6606 = clamp((_e6517 * ((_e6545 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6597, _e6600))), _e6528.xy, _e6528.zw);
                                                                            let _e6609 = local_15[_e6593][0u];
                                                                            let _e6612 = local_15[_e6588][1u];
                                                                            let _e6618 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6606.x, _e6606.y, _e6487.z).xy, _e6487.z);
                                                                            phi_21631_ = (_e6591 + ((_e6609 * _e6612) * _e6618));
                                                                            phi_21628_ = (_e6593 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8009 = local_108;
                                                                    phi_21625_ = _e8009;
                                                                    phi_21622_ = (_e6588 + 1i);
                                                                }
                                                            }
                                                            let _e6624 = local_83;
                                                            phi_21632_ = (_e6624 * select(0.0069444445f, 0.0625f, _e6548));
                                                            break;
                                                        }
                                                    }
                                                    let _e6627 = phi_21632_;
                                                    phi_21633_ = _e6627;
                                                    break;
                                                }
                                                let _e6628 = (_e5809 - _e6449);
                                                if (_e6628 >= u32(_e6408)) {
                                                    phi_21633_ = 1f;
                                                    break;
                                                }
                                                let _e6633 = global.member_27[_e6628];
                                                let _e6636 = global.member_28[_e6628];
                                                let _e6638 = _e6633.xyz;
                                                let _e6641 = (_e6633.w * length((_e6447 - _e6638)));
                                                let _e6644 = global.member_25[0u];
                                                let _e6650 = global.member_25[1u];
                                                let _e6654 = (((_e6447 + (_e1386 * (_e6641 * _e6644))) + (_e5823 * (_e6641 * _e6650))) - _e6638);
                                                let _e6655 = abs(_e6654);
                                                let _e6658 = (_e6655.x >= _e6655.y);
                                                phi_17549_ = _e6658;
                                                if _e6658 {
                                                    phi_17549_ = (_e6655.x >= _e6655.z);
                                                }
                                                let _e6662 = phi_17549_;
                                                if _e6662 {
                                                    phi_21609_ = select(1i, 0i, (_e6654.x > 0f));
                                                    phi_21607_ = _e6655.x;
                                                } else {
                                                    let _e6667 = (_e6655.y >= _e6655.z);
                                                    if _e6667 {
                                                        phi_21610_ = select(3i, 2i, (_e6654.y > 0f));
                                                    } else {
                                                        phi_21610_ = select(5i, 4i, (_e6654.z > 0f));
                                                    }
                                                    let _e6675 = phi_21610_;
                                                    phi_21609_ = _e6675;
                                                    phi_21607_ = select(_e6655.z, _e6655.y, _e6667);
                                                }
                                                let _e6678 = phi_21609_;
                                                let _e6680 = phi_21607_;
                                                if (_e6680 <= 0f) {
                                                    phi_21633_ = 1f;
                                                    break;
                                                }
                                                local_17 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e6683 = local_17[_e6678];
                                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e6686 = local_18[_e6678];
                                                let _e6691 = global.member_24[2u];
                                                let _e6694 = (vec2<f32>(dot(_e6654, _e6683), dot(_e6654, _e6686)) / vec2((_e6680 * _e6691)));
                                                let _e6698 = (_e6636.z + (_e6636.w / _e6680));
                                                if (_e6698 > 1f) {
                                                    phi_21633_ = 1f;
                                                    break;
                                                }
                                                let _e6713 = global.member_24;
                                                let _e6714 = _e6713.xy;
                                                let _e6716 = (_e6636.xy + (vec2<f32>(f32((_e6678 - (i32(floor((f32(_e6678) / f32(3i)))) * 3i))), f32((_e6678 / 3i))) * _e6714));
                                                let _e6725 = global.member_22;
                                                let _e6726 = _e6725.xy;
                                                let _e6727 = (_e6726 * 0.5f);
                                                let _e6729 = (_e6716 + (vec2<f32>((0.5f + (0.5f * _e6694.x)), (0.5f - (0.5f * _e6694.y))) * _e6714));
                                                let _e6730 = (_e6716 + _e6727);
                                                let _e6732 = ((_e6716 + _e6714) - _e6727);
                                                let _e6737 = vec4<f32>(_e6730.x, _e6730.y, _e6732.x, _e6732.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6741 = global.member_22[2u];
                                                        let _e6742 = i32(_e6741);
                                                        if (_e6742 <= 0i) {
                                                            let _e6746 = clamp(_e6729, _e6737.xy, _e6737.zw);
                                                            let _e6751 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6746.x, _e6746.y, _e6698).xy, _e6698);
                                                            phi_21621_ = _e6751;
                                                            break;
                                                        }
                                                        let _e6753 = ((_e6729 / _e6726) + vec2<f32>(0.5f, 0.5f));
                                                        let _e6754 = floor(_e6753);
                                                        let _e6755 = (_e6753 - _e6754);
                                                        let _e6757 = (_e6742 == 1i);
                                                        if _e6757 {
                                                            let _e6758 = (_e6755 * 2f);
                                                            local_13[0i] = (vec2<f32>(3f, 3f) - _e6758);
                                                            local_13[1i] = (vec2<f32>(1f, 1f) + _e6758);
                                                            let _e6764 = local_13[0i];
                                                            local_14[0i] = (((vec2<f32>(2f, 2f) - _e6755) / _e6764) - vec2<f32>(1f, 1f));
                                                            let _e6768 = local_13[1i];
                                                            local_14[1i] = ((_e6755 / _e6768) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e6772 = (_e6755 * 3f);
                                                            local_13[0i] = (vec2<f32>(4f, 4f) - _e6772);
                                                            local_13[1i] = vec2<f32>(7f, 7f);
                                                            local_13[2i] = (vec2<f32>(1f, 1f) + _e6772);
                                                            let _e6780 = local_13[0i];
                                                            local_14[0i] = (((vec2<f32>(3f, 3f) - (_e6755 * 2f)) / _e6780) - vec2<f32>(2f, 2f));
                                                            let _e6785 = local_13[1i];
                                                            local_14[1i] = ((vec2<f32>(3f, 3f) + _e6755) / _e6785);
                                                            let _e6788 = local_13[2i];
                                                            local_14[2i] = ((_e6755 / _e6788) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e6793 = select(3i, 2i, _e6757);
                                                        phi_21614_ = 0f;
                                                        phi_21611_ = 0i;
                                                        loop {
                                                            let _e6795 = phi_21614_;
                                                            let _e6797 = phi_21611_;
                                                            local_84 = _e6795;
                                                            if (_e6797 < _e6793) {
                                                                phi_21620_ = _e6795;
                                                                phi_21617_ = 0i;
                                                                loop {
                                                                    let _e6800 = phi_21620_;
                                                                    let _e6802 = phi_21617_;
                                                                    local_109 = _e6800;
                                                                    if (_e6802 < _e6793) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e6806 = local_14[_e6802][0u];
                                                                        let _e6809 = local_14[_e6797][1u];
                                                                        let _e6815 = clamp((_e6726 * ((_e6754 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6806, _e6809))), _e6737.xy, _e6737.zw);
                                                                        let _e6818 = local_13[_e6802][0u];
                                                                        let _e6821 = local_13[_e6797][1u];
                                                                        let _e6827 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6815.x, _e6815.y, _e6698).xy, _e6698);
                                                                        phi_21620_ = (_e6800 + ((_e6818 * _e6821) * _e6827));
                                                                        phi_21617_ = (_e6802 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8021 = local_109;
                                                                phi_21614_ = _e8021;
                                                                phi_21611_ = (_e6797 + 1i);
                                                            }
                                                        }
                                                        let _e6833 = local_84;
                                                        phi_21621_ = (_e6833 * select(0.0069444445f, 0.0625f, _e6757));
                                                        break;
                                                    }
                                                }
                                                let _e6836 = phi_21621_;
                                                phi_21633_ = _e6836;
                                                break;
                                            }
                                        }
                                        let _e6838 = phi_21633_;
                                        if (_e6838 <= 0f) {
                                            phi_21696_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_21636_ = vec3<f32>(1f, 1f, 1f);
                                        phi_21635_ = vec3<f32>(0f, 0f, 0f);
                                        phi_21634_ = 0i;
                                        loop {
                                            let _e6841 = phi_21636_;
                                            let _e6843 = phi_21635_;
                                            let _e6845 = phi_21634_;
                                            local_114 = _e6843;
                                            if (_e6845 < 4i) {
                                                local_19 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e6848 = local_19[_e6845];
                                                let _e6852 = global_22.member_1[1u];
                                                let _e6855 = ((_e6848 * 1000f) / (0.6f + (6f * _e6852)));
                                                let _e6857 = (-(_e6855) * _e6855);
                                                let _e6880 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6857 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6857 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6857 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6857 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6857 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6857 * 0.13495277f))));
                                                local_20 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e6883 = local_20[_e6845];
                                                let _e6885 = (_e6445 + (_e5823 * _e6883));
                                                local_110 = _e6880;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6888 = local_85;
                                                        if _e6888 {
                                                            let _e6891 = global.member_26[_e5809];
                                                            let _e6894 = global.member_15[_e5809];
                                                            let _e6903 = (_e6891.z * max((_e6894 * vec4<f32>(_e6885.x, _e6885.y, _e6885.z, 1f)).w, 0f));
                                                            let _e6906 = global.member_25[0u];
                                                            let _e6912 = global.member_25[1u];
                                                            let _e6915 = ((_e6885 + (_e1386 * (_e6903 * _e6906))) + (_e5823 * (_e6903 * _e6912)));
                                                            let _e6920 = (_e6894 * vec4<f32>(_e6915.x, _e6915.y, _e6915.z, 1f));
                                                            if (_e6920.w <= 0f) {
                                                                phi_21663_ = 1f;
                                                                break;
                                                            }
                                                            let _e6925 = (_e6920.xyz / vec3(_e6920.w));
                                                            let _e6927 = (_e6925.x < 0f);
                                                            phi_18215_ = _e6927;
                                                            if !(_e6927) {
                                                                phi_18215_ = (_e6925.x > 1f);
                                                            }
                                                            let _e6931 = phi_18215_;
                                                            phi_18222_ = _e6931;
                                                            if !(_e6931) {
                                                                phi_18222_ = (_e6925.y < 0f);
                                                            }
                                                            let _e6936 = phi_18222_;
                                                            phi_18229_ = _e6936;
                                                            if !(_e6936) {
                                                                phi_18229_ = (_e6925.y > 1f);
                                                            }
                                                            let _e6941 = phi_18229_;
                                                            phi_18236_ = _e6941;
                                                            if !(_e6941) {
                                                                phi_18236_ = (_e6925.z > 1f);
                                                            }
                                                            let _e6946 = phi_18236_;
                                                            if _e6946 {
                                                                phi_21663_ = 1f;
                                                                break;
                                                            }
                                                            let _e6949 = _e6891.xy;
                                                            let _e6951 = global.member_23;
                                                            let _e6952 = _e6951.zw;
                                                            let _e6954 = global.member_22;
                                                            let _e6955 = _e6954.xy;
                                                            let _e6956 = (_e6955 * 0.5f);
                                                            let _e6958 = (_e6949 + (_e6925.xy * _e6952));
                                                            let _e6959 = (_e6949 + _e6956);
                                                            let _e6961 = ((_e6949 + _e6952) - _e6956);
                                                            let _e6966 = vec4<f32>(_e6959.x, _e6959.y, _e6961.x, _e6961.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e6970 = global.member_22[2u];
                                                                    let _e6971 = i32(_e6970);
                                                                    if (_e6971 <= 0i) {
                                                                        let _e6975 = clamp(_e6958, _e6966.xy, _e6966.zw);
                                                                        let _e6980 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6975.x, _e6975.y, _e6925.z).xy, _e6925.z);
                                                                        phi_21662_ = _e6980;
                                                                        break;
                                                                    }
                                                                    let _e6982 = ((_e6958 / _e6955) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e6983 = floor(_e6982);
                                                                    let _e6984 = (_e6982 - _e6983);
                                                                    let _e6986 = (_e6971 == 1i);
                                                                    if _e6986 {
                                                                        let _e6987 = (_e6984 * 2f);
                                                                        local_9[0i] = (vec2<f32>(3f, 3f) - _e6987);
                                                                        local_9[1i] = (vec2<f32>(1f, 1f) + _e6987);
                                                                        let _e6993 = local_9[0i];
                                                                        local_10[0i] = (((vec2<f32>(2f, 2f) - _e6984) / _e6993) - vec2<f32>(1f, 1f));
                                                                        let _e6997 = local_9[1i];
                                                                        local_10[1i] = ((_e6984 / _e6997) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e7001 = (_e6984 * 3f);
                                                                        local_9[0i] = (vec2<f32>(4f, 4f) - _e7001);
                                                                        local_9[1i] = vec2<f32>(7f, 7f);
                                                                        local_9[2i] = (vec2<f32>(1f, 1f) + _e7001);
                                                                        let _e7009 = local_9[0i];
                                                                        local_10[0i] = (((vec2<f32>(3f, 3f) - (_e6984 * 2f)) / _e7009) - vec2<f32>(2f, 2f));
                                                                        let _e7014 = local_9[1i];
                                                                        local_10[1i] = ((vec2<f32>(3f, 3f) + _e6984) / _e7014);
                                                                        let _e7017 = local_9[2i];
                                                                        local_10[2i] = ((_e6984 / _e7017) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e7022 = select(3i, 2i, _e6986);
                                                                    phi_21655_ = 0f;
                                                                    phi_21652_ = 0i;
                                                                    loop {
                                                                        let _e7024 = phi_21655_;
                                                                        let _e7026 = phi_21652_;
                                                                        local_86 = _e7024;
                                                                        if (_e7026 < _e7022) {
                                                                            phi_21661_ = _e7024;
                                                                            phi_21658_ = 0i;
                                                                            loop {
                                                                                let _e7029 = phi_21661_;
                                                                                let _e7031 = phi_21658_;
                                                                                local_112 = _e7029;
                                                                                if (_e7031 < _e7022) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e7035 = local_10[_e7031][0u];
                                                                                    let _e7038 = local_10[_e7026][1u];
                                                                                    let _e7044 = clamp((_e6955 * ((_e6983 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7035, _e7038))), _e6966.xy, _e6966.zw);
                                                                                    let _e7047 = local_9[_e7031][0u];
                                                                                    let _e7050 = local_9[_e7026][1u];
                                                                                    let _e7056 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7044.x, _e7044.y, _e6925.z).xy, _e6925.z);
                                                                                    phi_21661_ = (_e7029 + ((_e7047 * _e7050) * _e7056));
                                                                                    phi_21658_ = (_e7031 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e8042 = local_112;
                                                                            phi_21655_ = _e8042;
                                                                            phi_21652_ = (_e7026 + 1i);
                                                                        }
                                                                    }
                                                                    let _e7062 = local_86;
                                                                    phi_21662_ = (_e7062 * select(0.0069444445f, 0.0625f, _e6986));
                                                                    break;
                                                                }
                                                            }
                                                            let _e7065 = phi_21662_;
                                                            phi_21663_ = _e7065;
                                                            break;
                                                        }
                                                        let _e7067 = local_87;
                                                        let _e7068 = (_e5809 - _e7067);
                                                        if (_e7068 >= u32(_e6408)) {
                                                            phi_21663_ = 1f;
                                                            break;
                                                        }
                                                        let _e7073 = global.member_27[_e7068];
                                                        let _e7076 = global.member_28[_e7068];
                                                        let _e7078 = _e7073.xyz;
                                                        let _e7081 = (_e7073.w * length((_e6885 - _e7078)));
                                                        let _e7084 = global.member_25[0u];
                                                        let _e7090 = global.member_25[1u];
                                                        let _e7094 = (((_e6885 + (_e1386 * (_e7081 * _e7084))) + (_e5823 * (_e7081 * _e7090))) - _e7078);
                                                        let _e7095 = abs(_e7094);
                                                        let _e7098 = (_e7095.x >= _e7095.y);
                                                        phi_18306_ = _e7098;
                                                        if _e7098 {
                                                            phi_18306_ = (_e7095.x >= _e7095.z);
                                                        }
                                                        let _e7102 = phi_18306_;
                                                        if _e7102 {
                                                            phi_21639_ = select(1i, 0i, (_e7094.x > 0f));
                                                            phi_21637_ = _e7095.x;
                                                        } else {
                                                            let _e7107 = (_e7095.y >= _e7095.z);
                                                            if _e7107 {
                                                                phi_21640_ = select(3i, 2i, (_e7094.y > 0f));
                                                            } else {
                                                                phi_21640_ = select(5i, 4i, (_e7094.z > 0f));
                                                            }
                                                            let _e7115 = phi_21640_;
                                                            phi_21639_ = _e7115;
                                                            phi_21637_ = select(_e7095.z, _e7095.y, _e7107);
                                                        }
                                                        let _e7118 = phi_21639_;
                                                        let _e7120 = phi_21637_;
                                                        if (_e7120 <= 0f) {
                                                            phi_21663_ = 1f;
                                                            break;
                                                        }
                                                        local_11 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e7123 = local_11[_e7118];
                                                        local_12 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e7126 = local_12[_e7118];
                                                        let _e7131 = global.member_24[2u];
                                                        let _e7134 = (vec2<f32>(dot(_e7094, _e7123), dot(_e7094, _e7126)) / vec2((_e7120 * _e7131)));
                                                        let _e7138 = (_e7076.z + (_e7076.w / _e7120));
                                                        if (_e7138 > 1f) {
                                                            phi_21663_ = 1f;
                                                            break;
                                                        }
                                                        let _e7153 = global.member_24;
                                                        let _e7154 = _e7153.xy;
                                                        let _e7156 = (_e7076.xy + (vec2<f32>(f32((_e7118 - (i32(floor((f32(_e7118) / f32(3i)))) * 3i))), f32((_e7118 / 3i))) * _e7154));
                                                        let _e7165 = global.member_22;
                                                        let _e7166 = _e7165.xy;
                                                        let _e7167 = (_e7166 * 0.5f);
                                                        let _e7169 = (_e7156 + (vec2<f32>((0.5f + (0.5f * _e7134.x)), (0.5f - (0.5f * _e7134.y))) * _e7154));
                                                        let _e7170 = (_e7156 + _e7167);
                                                        let _e7172 = ((_e7156 + _e7154) - _e7167);
                                                        let _e7177 = vec4<f32>(_e7170.x, _e7170.y, _e7172.x, _e7172.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e7181 = global.member_22[2u];
                                                                let _e7182 = i32(_e7181);
                                                                if (_e7182 <= 0i) {
                                                                    let _e7186 = clamp(_e7169, _e7177.xy, _e7177.zw);
                                                                    let _e7191 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7186.x, _e7186.y, _e7138).xy, _e7138);
                                                                    phi_21651_ = _e7191;
                                                                    break;
                                                                }
                                                                let _e7193 = ((_e7169 / _e7166) + vec2<f32>(0.5f, 0.5f));
                                                                let _e7194 = floor(_e7193);
                                                                let _e7195 = (_e7193 - _e7194);
                                                                let _e7197 = (_e7182 == 1i);
                                                                if _e7197 {
                                                                    let _e7198 = (_e7195 * 2f);
                                                                    local_7[0i] = (vec2<f32>(3f, 3f) - _e7198);
                                                                    local_7[1i] = (vec2<f32>(1f, 1f) + _e7198);
                                                                    let _e7204 = local_7[0i];
                                                                    local_8[0i] = (((vec2<f32>(2f, 2f) - _e7195) / _e7204) - vec2<f32>(1f, 1f));
                                                                    let _e7208 = local_7[1i];
                                                                    local_8[1i] = ((_e7195 / _e7208) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e7212 = (_e7195 * 3f);
                                                                    local_7[0i] = (vec2<f32>(4f, 4f) - _e7212);
                                                                    local_7[1i] = vec2<f32>(7f, 7f);
                                                                    local_7[2i] = (vec2<f32>(1f, 1f) + _e7212);
                                                                    let _e7220 = local_7[0i];
                                                                    local_8[0i] = (((vec2<f32>(3f, 3f) - (_e7195 * 2f)) / _e7220) - vec2<f32>(2f, 2f));
                                                                    let _e7225 = local_7[1i];
                                                                    local_8[1i] = ((vec2<f32>(3f, 3f) + _e7195) / _e7225);
                                                                    let _e7228 = local_7[2i];
                                                                    local_8[2i] = ((_e7195 / _e7228) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e7233 = select(3i, 2i, _e7197);
                                                                phi_21644_ = 0f;
                                                                phi_21641_ = 0i;
                                                                loop {
                                                                    let _e7235 = phi_21644_;
                                                                    let _e7237 = phi_21641_;
                                                                    local_88 = _e7235;
                                                                    if (_e7237 < _e7233) {
                                                                        phi_21650_ = _e7235;
                                                                        phi_21647_ = 0i;
                                                                        loop {
                                                                            let _e7240 = phi_21650_;
                                                                            let _e7242 = phi_21647_;
                                                                            local_113 = _e7240;
                                                                            if (_e7242 < _e7233) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7246 = local_8[_e7242][0u];
                                                                                let _e7249 = local_8[_e7237][1u];
                                                                                let _e7255 = clamp((_e7166 * ((_e7194 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7246, _e7249))), _e7177.xy, _e7177.zw);
                                                                                let _e7258 = local_7[_e7242][0u];
                                                                                let _e7261 = local_7[_e7237][1u];
                                                                                let _e7267 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7255.x, _e7255.y, _e7138).xy, _e7138);
                                                                                phi_21650_ = (_e7240 + ((_e7258 * _e7261) * _e7267));
                                                                                phi_21647_ = (_e7242 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e8055 = local_113;
                                                                        phi_21644_ = _e8055;
                                                                        phi_21641_ = (_e7237 + 1i);
                                                                    }
                                                                }
                                                                let _e7273 = local_88;
                                                                phi_21651_ = (_e7273 * select(0.0069444445f, 0.0625f, _e7197));
                                                                break;
                                                            }
                                                        }
                                                        let _e7276 = phi_21651_;
                                                        phi_21663_ = _e7276;
                                                        break;
                                                    }
                                                }
                                                let _e7278 = phi_21663_;
                                                local_111 = (_e6843 + ((_e6841 - _e6880) * _e7278));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8030 = local_110;
                                                phi_21636_ = _e8030;
                                                let _e8033 = local_111;
                                                phi_21635_ = _e8033;
                                                phi_21634_ = (_e6845 + 1i);
                                            }
                                        }
                                        let _e8064 = local_114;
                                        phi_21696_ = _e8064;
                                        break;
                                    }
                                }
                                let _e7283 = phi_21696_;
                                phi_21697_ = _e7283;
                            } else {
                                let _e7287 = global_22.member_1[1u];
                                let _e7290 = ((1200f / _e4990) / (0.6f + (6f * _e7287)));
                                let _e7292 = (-(_e7290) * _e7290);
                                phi_21697_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7292 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7292 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7292 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7292 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7292 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7292 * 0.13495277f))));
                            }
                            let _e7317 = phi_21697_;
                            phi_22419_ = (_e6309 + ((_e7317 * _e5844) * ((clamp((0.3f - dot(_e1386, _e5823)), 0f, 1f) * _e4978) * 2f)));
                        }
                        let _e7327 = phi_22419_;
                        local_105 = _e7327;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7965 = local_104;
                        phi_21514_ = _e7965;
                        let _e7968 = local_105;
                        phi_21479_ = _e7968;
                        phi_21414_ = (_e5793 + bitcast<u32>(1i));
                    }
                }
                let _e8069 = local_115;
                phi_21489_ = _e8069;
                let _e8072 = local_116;
                phi_21477_ = _e8072;
            }
            let _e7331 = phi_21489_;
            let _e7333 = phi_21477_;
            let _e7336 = global_22.member_2[0u];
            let _e7339 = global_22.member_2[1u];
            let _e7342 = global_22.member_2[2u];
            let _e7345 = clamp((_e2581 * mix(_e7336, _e7339, _e7342)), 0.045f, 1f);
            let _e7347 = reflect(-(_e1381), _e4950);
            let _e7350 = global.member_29[0u];
            let _e7351 = (_e7350 > 0.5f);
            if _e7351 {
                let _e7353 = global.member_29;
                let _e7360 = ((_e7353.z * _e4950.x) - (_e7353.w * _e4950.z));
                let _e7364 = ((_e7353.w * _e4950.x) + (_e7353.z * _e4950.z));
                let _e7368 = (1.092548f * _e7360);
                local_6 = array<f32, 9>(0.282095f, (0.488603f * _e4950.y), (0.488603f * _e7364), (0.488603f * _e7360), (_e7368 * _e4950.y), ((1.092548f * _e4950.y) * _e7364), (0.315392f * (((3f * _e7364) * _e7364) - 1f)), (_e7368 * _e7364), (0.546274f * ((_e7360 * _e7360) - (_e4950.y * _e4950.y))));
                phi_21444_ = vec3<f32>(0f, 0f, 0f);
                phi_21443_ = 0i;
                loop {
                    let _e7383 = phi_21444_;
                    let _e7385 = phi_21443_;
                    local_89 = _e7383;
                    if (_e7385 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7389 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e7385, 0i)), 0i);
                        let _e7392 = local_6[_e7385];
                        phi_21444_ = (_e7383 + (_e7389.xyz * _e7392));
                        phi_21443_ = (_e7385 + 1i);
                    }
                }
                let _e7397 = local_89;
                let _e7401 = global.member_29[1u];
                let _e7419 = vec2<f32>(((atan2(((_e7353.z * _e7347.x) - (_e7353.w * _e7347.z)), -(((_e7353.w * _e7347.x) + (_e7353.z * _e7347.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e7347.y, -1f, 1f)) * 0.31830987f));
                let _e7420 = (_e7345 * 5f);
                let _e7422 = min(i32(_e7420), 4i);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e7424 = local_4[_e7422];
                let _e7428 = ((_e7419 * vec2<f32>(_e7424.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e7429 = floor(_e7428);
                let _e7430 = (_e7428 - _e7429);
                let _e7432 = i32(_e7429.x);
                let _e7434 = i32(_e7429.y);
                phi_21445_ = _e7432;
                if (_e7432 < 0i) {
                    phi_21445_ = (_e7432 + _e7424.z);
                }
                let _e7439 = phi_21445_;
                phi_21446_ = _e7439;
                if (_e7439 >= _e7424.z) {
                    phi_21446_ = (_e7439 - _e7424.z);
                }
                let _e7444 = phi_21446_;
                let _e7445 = (_e7444 + 1i);
                let _e7447 = select(_e7445, 0i, (_e7445 == _e7424.z));
                let _e7451 = min((_e7434 + 1i), (_e7424.w - 1i));
                let _e7452 = max(_e7434, 0i);
                let _e7453 = _e7424.xy;
                let _e7456 = textureLoad(global_3, (_e7453 + vec2<i32>(_e7444, _e7452)), 0i);
                let _e7460 = textureLoad(global_3, (_e7453 + vec2<i32>(_e7447, _e7452)), 0i);
                let _e7464 = textureLoad(global_3, (_e7453 + vec2<i32>(_e7444, _e7451)), 0i);
                let _e7468 = textureLoad(global_3, (_e7453 + vec2<i32>(_e7447, _e7451)), 0i);
                let _e7471 = vec3(_e7430.x);
                local_5 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e7479 = local_5[(_e7422 + 1i)];
                let _e7483 = ((_e7419 * vec2<f32>(_e7479.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e7484 = floor(_e7483);
                let _e7485 = (_e7483 - _e7484);
                let _e7487 = i32(_e7484.x);
                let _e7489 = i32(_e7484.y);
                phi_21452_ = _e7487;
                if (_e7487 < 0i) {
                    phi_21452_ = (_e7487 + _e7479.z);
                }
                let _e7494 = phi_21452_;
                phi_21453_ = _e7494;
                if (_e7494 >= _e7479.z) {
                    phi_21453_ = (_e7494 - _e7479.z);
                }
                let _e7499 = phi_21453_;
                let _e7500 = (_e7499 + 1i);
                let _e7502 = select(_e7500, 0i, (_e7500 == _e7479.z));
                let _e7506 = min((_e7489 + 1i), (_e7479.w - 1i));
                let _e7507 = max(_e7489, 0i);
                let _e7508 = _e7479.xy;
                let _e7511 = textureLoad(global_3, (_e7508 + vec2<i32>(_e7499, _e7507)), 0i);
                let _e7515 = textureLoad(global_3, (_e7508 + vec2<i32>(_e7502, _e7507)), 0i);
                let _e7519 = textureLoad(global_3, (_e7508 + vec2<i32>(_e7499, _e7506)), 0i);
                let _e7523 = textureLoad(global_3, (_e7508 + vec2<i32>(_e7502, _e7506)), 0i);
                let _e7526 = vec3(_e7485.x);
                phi_21466_ = (mix(mix(mix(_e7456.xyz, _e7460.xyz, _e7471), mix(_e7464.xyz, _e7468.xyz, _e7471), vec3(_e7430.y)), mix(mix(_e7511.xyz, _e7515.xyz, _e7526), mix(_e7519.xyz, _e7523.xyz, _e7526), vec3(_e7485.y)), vec3((_e7420 - f32(_e7422)))) * _e7401);
                phi_21459_ = (max(_e7397, vec3<f32>(0f, 0f, 0f)) * _e7401);
            } else {
                let _e7538 = global.member_9;
                let _e7539 = _e7538.xyz;
                let _e7541 = global.member_8;
                let _e7542 = _e7541.xyz;
                let _e7550 = global.member_8[3u];
                let _e7551 = (mix(_e7539, _e7542, vec3(((_e4950.y * 0.5f) + 0.5f))) * _e7550);
                phi_21466_ = mix((mix(_e7539, _e7542, vec3(((_e7347.y * 0.5f) + 0.5f))) * _e7550), _e7551, vec3(_e7345));
                phi_21459_ = _e7551;
            }
            let _e7561 = phi_21466_;
            let _e7563 = phi_21459_;
            if _e7351 {
                let _e7568 = textureSample(global_5, global_6, (((vec2<f32>(_e4952, _e7345) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_21467_ = _e7568.xy;
            } else {
                let _e7571 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e7345) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_21467_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e7571.x * _e7571.x), exp2((-9.28f * _e4952))) * _e7571.x) + _e7571.y)) + _e7571.zw);
            }
            let _e7584 = phi_21467_;
            let _e7589 = ((_e4956 * _e7584.x) + vec3(_e7584.y));
            let _e7598 = (_e7331 + ((_e7589 * _e7561) * _e1898));
            phi_22047_ = _e7598;
            phi_21905_ = (((_e1804 * (1f - _e2579)) * ((_e7333 * (vec3<f32>(1f, 1f, 1f) - _e4956)) + (((vec3<f32>(1f, 1f, 1f) - _e7589) * _e7563) * _e1898))) + _e7598);
        }
        let _e7602 = phi_22047_;
        let _e7604 = phi_21905_;
        phi_22042_ = _e7602;
        phi_21902_ = _e7604;
    }
    let _e7606 = phi_22042_;
    let _e7608 = phi_21902_;
    let _e7611 = global_7.member_1[1u];
    let _e7615 = global_7.member_5;
    let _e7617 = textureSample(global_30, global_4, _e402);
    let _e7620 = global_28;
    let _e7626 = -(length(_e1380));
    let _e7629 = global.member_7[3u];
    let _e7635 = global.member_9[3u];
    phi_22038_ = (1f - exp((_e7626 * _e7629)));
    if (_e7635 != 0f) {
        let _e7639 = (_e7635 * (_e1379 - _e1378).y);
        if (abs(_e7639) < 0.0001f) {
            phi_22035_ = (1f - (0.5f * _e7639));
        } else {
            phi_22035_ = ((1f - exp(min(-(_e7639), 60f))) / _e7639);
        }
        let _e7650 = phi_22035_;
        let _e7654 = global.member_6[1u];
        let _e7657 = global.member_6[3u];
        phi_22038_ = (1f - exp(((_e7626 * (_e7629 * exp(min((-(_e7635) * (_e7654 - _e7657)), 30f)))) * _e7650)));
    }
    let _e7668 = phi_22038_;
    let _e7670 = global.member_7;
    let _e7673 = mix((mix(_e7608, _e1804, vec3(_e7611)) + ((_e7615.xyz * _e7617.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7620.yzw))), _e7670.xyz, vec3(_e7668));
    let _e7676 = global.member_33[3u];
    phi_22053_ = _e7673;
    if (_e7676 > 0.5f) {
        phi_22053_ = (_e7673 / (vec3<f32>(1f, 1f, 1f) + _e7673));
    }
    let _e7681 = phi_22053_;
    let _e7684 = global_22.member_1[3u];
    let _e7685 = (_e7684 > 0.5f);
    phi_5708_ = _e7685;
    if _e7685 {
        phi_5708_ = (_e7676 < 0.5f);
    }
    let _e7688 = phi_5708_;
    phi_22054_ = ((_e570 * _e573) * _e560.w);
    if _e7688 {
        phi_22054_ = (-1f - max(dot((_e7606 * (1f - _e7668)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e7695 = phi_22054_;
    global_31 = vec4<f32>(_e7681.x, _e7681.y, _e7681.z, _e7695);
    let _e7700 = global_33;
    let _e7701 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e7701.w <= 0f) {
                phi_22252_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_22252_ = (((_e7701.xy / vec2(_e7701.w)) - (_e7700.xy / vec2(_e7700.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e7715 = phi_22252_;
    global_32 = _e7715;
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
    global_28 = param_11;
    global_33 = param_12;
    global_34 = param_13;
    function_();
    let _e30 = global_31;
    let _e31 = global_32;
    return FragmentOutput(_e30, _e31);
}

// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 5bd22b84330150ec
// glsl-fnv1a64: 2d33f3637186cf8f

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
    var phi_24372_: vec2<f32>;
    var phi_24373_: vec2<f32>;
    var phi_24374_: vec2<f32>;
    var phi_24375_: vec2<f32>;
    var phi_24376_: vec2<f32>;
    var phi_24377_: vec2<f32>;
    var phi_24378_: vec2<f32>;
    var phi_24379_: vec2<f32>;
    var phi_24380_: vec2<f32>;
    var phi_24381_: vec4<f32>;
    var phi_24382_: vec4<f32>;
    var phi_24383_: vec4<f32>;
    var phi_24554_: vec4<f32>;
    var phi_24532_: vec2<f32>;
    var phi_24505_: vec4<f32>;
    var phi_24485_: vec2<f32>;
    var phi_24460_: vec4<f32>;
    var phi_24441_: vec2<f32>;
    var phi_24422_: vec3<f32>;
    var phi_24402_: vec3<f32>;
    var phi_24384_: vec4<f32>;
    var phi_24387_: vec3<f32>;
    var phi_24385_: f32;
    var local_28: vec3<f32>;
    var phi_25376_: vec2<f32>;
    var phi_25303_: f32;
    var phi_24723_: vec3<f32>;
    var phi_24390_: vec3<f32>;
    var phi_24417_: vec3<f32>;
    var phi_25187_: vec4<f32>;
    var phi_24399_: vec3<f32>;
    var phi_24391_: vec3<f32>;
    var phi_24472_: vec2<f32>;
    var phi_24473_: vec3<f32>;
    var phi_24523_: vec3<f32>;
    var phi_24516_: vec2<f32>;
    var phi_24517_: vec3<f32>;
    var phi_24572_: vec3<f32>;
    var phi_24565_: vec2<f32>;
    var phi_24566_: vec3<f32>;
    var phi_24573_: vec3<f32>;
    var phi_24393_: vec2<f32>;
    var phi_24394_: vec3<f32>;
    var phi_24579_: vec3<f32>;
    var phi_24578_: vec3<f32>;
    var phi_24577_: vec3<f32>;
    var phi_24574_: f32;
    var phi_4756_: bool;
    var phi_25461_: vec3<f32>;
    var phi_24580_: i32;
    var phi_7439_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24582_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7629_: bool;
    var phi_7636_: bool;
    var phi_7643_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24599_: vec2<f32>;
    var phi_24597_: f32;
    var phi_24596_: f32;
    var phi_24595_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24587_: f32;
    var phi_24584_: i32;
    var phi_24593_: f32;
    var phi_24590_: i32;
    var local_39: f32;
    var phi_24594_: f32;
    var phi_24598_: f32;
    var phi_24600_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24611_: f32;
    var phi_8115_: bool;
    var phi_8122_: bool;
    var phi_8129_: bool;
    var local_44: f32;
    var phi_24629_: vec2<f32>;
    var phi_24627_: f32;
    var phi_24626_: f32;
    var phi_24625_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24617_: f32;
    var phi_24614_: i32;
    var phi_24623_: f32;
    var phi_24620_: i32;
    var local_47: f32;
    var phi_24624_: f32;
    var phi_24628_: f32;
    var phi_24630_: f32;
    var phi_24656_: f32;
    var phi_24653_: vec3<f32>;
    var phi_24655_: f32;
    var phi_24652_: vec3<f32>;
    var phi_24658_: vec3<f32>;
    var phi_24657_: f32;
    var local_48: f32;
    var phi_24688_: f32;
    var phi_24687_: f32;
    var phi_24686_: i32;
    var phi_24698_: f32;
    var phi_24694_: f32;
    var phi_24689_: i32;
    var phi_8612_: bool;
    var phi_8620_: bool;
    var local_49: f32;
    var phi_8657_: bool;
    var phi_26511_: f32;
    var phi_26510_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var phi_24703_: f32;
    var phi_25523_: f32;
    var phi_25522_: f32;
    var phi_25442_: vec3<f32>;
    var phi_25029_: vec4<f32>;
    var phi_25131_: vec4<f32>;
    var phi_25132_: vec4<f32>;
    var phi_25133_: vec4<f32>;
    var phi_25134_: f32;
    var phi_25159_: vec4<f32>;
    var phi_25171_: vec4<f32>;
    var phi_25172_: vec4<f32>;
    var phi_25173_: vec4<f32>;
    var phi_25240_: f32;
    var phi_25625_: f32;
    var phi_26182_: vec3<f32>;
    var phi_26181_: i32;
    var local_53: vec3<f32>;
    var phi_26183_: vec3<f32>;
    var phi_26193_: vec3<f32>;
    var phi_26192_: i32;
    var local_54: vec3<f32>;
    var phi_26194_: vec3<f32>;
    var phi_26200_: vec3<f32>;
    var phi_26199_: i32;
    var phi_26499_: f32;
    var phi_26543_: vec3<f32>;
    var phi_26542_: vec3<f32>;
    var local_55: vec3<f32>;
    var phi_26210_: vec3<f32>;
    var phi_26211_: vec3<f32>;
    var phi_26207_: u32;
    var phi_12123_: bool;
    var phi_12130_: bool;
    var phi_12137_: bool;
    var phi_12144_: bool;
    var phi_26392_: vec2<f32>;
    var phi_26390_: f32;
    var phi_26389_: f32;
    var phi_26388_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_26380_: f32;
    var phi_26377_: i32;
    var phi_26386_: f32;
    var phi_26383_: i32;
    var local_58: f32;
    var phi_26387_: f32;
    var phi_26391_: f32;
    var phi_12216_: bool;
    var phi_26360_: i32;
    var phi_26359_: i32;
    var phi_26357_: f32;
    var phi_26376_: vec2<f32>;
    var phi_26374_: f32;
    var phi_26373_: f32;
    var phi_26372_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_26364_: f32;
    var phi_26361_: i32;
    var phi_26370_: f32;
    var phi_26367_: i32;
    var local_61: f32;
    var phi_26371_: f32;
    var phi_26375_: f32;
    var phi_26393_: f32;
    var phi_26456_: vec3<f32>;
    var phi_26209_: vec3<f32>;
    var phi_25270_: vec4<f32>;
    var phi_25284_: vec4<f32>;
    var phi_25285_: vec4<f32>;
    var phi_25286_: vec4<f32>;
    var phi_25451_: f32;
    var phi_25433_: f32;
    var phi_25507_: vec3<f32>;
    var phi_25506_: vec3<f32>;
    var phi_25511_: f32;
    var phi_25510_: f32;
    var phi_25639_: vec3<f32>;
    var phi_25543_: vec3<f32>;
    var phi_25542_: i32;
    var local_62: vec3<f32>;
    var phi_25546_: i32;
    var phi_25547_: i32;
    var phi_25553_: i32;
    var phi_25554_: i32;
    var phi_25597_: vec3<f32>;
    var phi_25585_: vec2<f32>;
    var phi_25561_: vec3<f32>;
    var phi_5325_: bool;
    var phi_25581_: f32;
    var phi_25580_: vec3<f32>;
    var phi_25579_: i32;
    var local_63: vec3<f32>;
    var local_64: f32;
    var phi_25582_: vec3<f32>;
    var phi_25606_: vec3<f32>;
    var phi_25646_: vec3<f32>;
    var phi_25645_: i32;
    var phi_26176_: f32;
    var phi_26513_: vec3<f32>;
    var phi_26512_: vec3<f32>;
    var phi_25647_: vec3<f32>;
    var phi_25670_: i32;
    var phi_25671_: i32;
    var phi_25677_: i32;
    var phi_25678_: i32;
    var phi_25684_: vec3<f32>;
    var phi_25766_: vec3<f32>;
    var phi_25700_: f32;
    var phi_25699_: i32;
    var phi_25701_: f32;
    var phi_25702_: vec3<f32>;
    var phi_25703_: vec3<f32>;
    var phi_25704_: i32;
    var phi_25705_: i32;
    var phi_25711_: vec2<u32>;
    var phi_25713_: vec2<u32>;
    var phi_25716_: vec2<u32>;
    var phi_25717_: vec2<u32>;
    var phi_25718_: i32;
    var phi_25719_: i32;
    var phi_25725_: vec2<u32>;
    var phi_25727_: vec2<u32>;
    var phi_25730_: vec2<u32>;
    var phi_25731_: vec2<u32>;
    var phi_26527_: vec3<f32>;
    var phi_26526_: f32;
    var local_65: f32;
    var local_66: vec3<f32>;
    var phi_5443_: bool;
    var phi_25841_: f32;
    var phi_25840_: vec3<f32>;
    var phi_25839_: i32;
    var local_67: vec3<f32>;
    var local_68: f32;
    var phi_25842_: vec3<f32>;
    var phi_25876_: vec3<f32>;
    var phi_25875_: vec3<f32>;
    var phi_26134_: vec3<f32>;
    var phi_26133_: vec3<f32>;
    var phi_25977_: u32;
    var phi_18467_: bool;
    var phi_18474_: bool;
    var phi_18481_: bool;
    var phi_18488_: bool;
    var phi_26013_: vec2<f32>;
    var phi_26011_: f32;
    var phi_26010_: f32;
    var phi_26009_: i32;
    var local_69: f32;
    var local_70: f32;
    var phi_26001_: f32;
    var phi_25998_: i32;
    var phi_26007_: f32;
    var phi_26004_: i32;
    var local_71: f32;
    var phi_26008_: f32;
    var phi_26012_: f32;
    var phi_18560_: bool;
    var phi_25981_: i32;
    var phi_25980_: i32;
    var phi_25978_: f32;
    var phi_25997_: vec2<f32>;
    var phi_25995_: f32;
    var phi_25994_: f32;
    var phi_25993_: i32;
    var local_72: f32;
    var local_73: f32;
    var phi_25985_: f32;
    var phi_25982_: i32;
    var phi_25991_: f32;
    var phi_25988_: i32;
    var local_74: f32;
    var phi_25992_: f32;
    var phi_25996_: f32;
    var phi_26014_: f32;
    var phi_26131_: vec3<f32>;
    var phi_26212_: vec3<f32>;
    var phi_26208_: vec3<f32>;
    var phi_26295_: f32;
    var phi_26298_: f32;
    var phi_26308_: vec3<f32>;
    var phi_26307_: i32;
    var local_75: vec3<f32>;
    var phi_26309_: vec3<f32>;
    var phi_26313_: vec3<f32>;
    var phi_26312_: i32;
    var phi_26352_: f32;
    var phi_26557_: vec3<f32>;
    var phi_26556_: vec3<f32>;
    var phi_26314_: vec3<f32>;
    var phi_26349_: vec3<f32>;
    var phi_26350_: vec3<f32>;
    var phi_26351_: vec2<f32>;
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
            phi_24372_ = _e340.yz;
        } else {
            phi_24372_ = vec2<f32>(_e340.z, -(_e340.y));
        }
        let _e357 = phi_24372_;
        let _e358 = (_e357 + _e347);
        let _e359 = (_e317 > 1.5f);
        if _e359 {
            phi_24373_ = _e340.zx;
        } else {
            phi_24373_ = _e340.xz;
        }
        let _e363 = phi_24373_;
        let _e364 = (_e363 + _e347);
        if _e350 {
            phi_24374_ = _e340.yx;
        } else {
            phi_24374_ = vec2<f32>(_e340.x, -(_e340.y));
        }
        let _e371 = phi_24374_;
        let _e372 = (_e371 + _e347);
        if _e350 {
            phi_24375_ = _e342.yz;
        } else {
            phi_24375_ = vec2<f32>(_e342.z, -(_e342.y));
        }
        let _e379 = phi_24375_;
        if _e350 {
            phi_24376_ = _e344.yz;
        } else {
            phi_24376_ = vec2<f32>(_e344.z, -(_e344.y));
        }
        let _e386 = phi_24376_;
        let _e391 = vec4<f32>(_e379.x, _e379.y, _e386.x, _e386.y);
        if _e359 {
            phi_24377_ = _e342.zx;
        } else {
            phi_24377_ = _e342.xz;
        }
        let _e395 = phi_24377_;
        if _e359 {
            phi_24378_ = _e344.zx;
        } else {
            phi_24378_ = _e344.xz;
        }
        let _e399 = phi_24378_;
        let _e404 = vec4<f32>(_e395.x, _e395.y, _e399.x, _e399.y);
        if _e350 {
            phi_24379_ = _e342.yx;
        } else {
            phi_24379_ = vec2<f32>(_e342.x, -(_e342.y));
        }
        let _e411 = phi_24379_;
        if _e350 {
            phi_24380_ = _e344.yx;
        } else {
            phi_24380_ = vec2<f32>(_e344.x, -(_e344.y));
        }
        let _e418 = phi_24380_;
        let _e423 = vec4<f32>(_e411.x, _e411.y, _e418.x, _e418.y);
        phi_24381_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e338.x > 0f) {
            let _e428 = textureSampleGrad(global_26, global_7, _e358, _e391.xy, _e391.zw);
            phi_24381_ = (_e428 * _e338.x);
        }
        let _e431 = phi_24381_;
        phi_24382_ = _e431;
        if (_e338.y > 0f) {
            let _e436 = textureSampleGrad(global_26, global_7, _e364, _e404.xy, _e404.zw);
            phi_24382_ = (_e431 + (_e436 * _e338.y));
        }
        let _e440 = phi_24382_;
        phi_24383_ = _e440;
        if (_e338.z > 0f) {
            let _e445 = textureSampleGrad(global_26, global_7, _e372, _e423.xy, _e423.zw);
            phi_24383_ = (_e440 + (_e445 * _e338.z));
        }
        let _e449 = phi_24383_;
        phi_24554_ = _e423;
        phi_24532_ = _e372;
        phi_24505_ = _e404;
        phi_24485_ = _e364;
        phi_24460_ = _e391;
        phi_24441_ = _e358;
        phi_24422_ = _e338;
        phi_24402_ = _e326;
        phi_24384_ = _e449;
    } else {
        let _e450 = textureSample(global_26, global_7, _e310);
        phi_24554_ = vec4<f32>();
        phi_24532_ = vec2<f32>();
        phi_24505_ = vec4<f32>();
        phi_24485_ = vec2<f32>();
        phi_24460_ = vec4<f32>();
        phi_24441_ = vec2<f32>();
        phi_24422_ = vec3<f32>();
        phi_24402_ = vec3<f32>();
        phi_24384_ = _e450;
    }
    let _e452 = phi_24554_;
    let _e454 = phi_24532_;
    let _e456 = phi_24505_;
    let _e458 = phi_24485_;
    let _e460 = phi_24460_;
    let _e462 = phi_24441_;
    let _e464 = phi_24422_;
    let _e466 = phi_24402_;
    let _e468 = phi_24384_;
    let _e469 = global_27;
    let _e470 = _e469.xyz;
    let _e472 = global_10.member;
    let _e475 = _e468.xyz;
    let _e478 = global_27[3u];
    let _e481 = global_10.member[3u];
    let _e485 = global_28;
    let _e487 = (((_e470 * _e472.xyz) * _e475) * _e485.xyz);
    let _e489 = global_28[3u];
    let _e493 = global_10.member_1[0u];
    phi_24387_ = _e487;
    if (_e493 > 0.5f) {
        let _e495 = global_19;
        let _e498 = floor((_e495.xz * vec2<f32>(0.5f, 0.5f)));
        let _e502 = abs((_e498.x + _e498.y));
        phi_24387_ = (_e487 * select(0.75f, 1f, ((_e502 - (floor((_e502 / 2f)) * 2f)) < 0.5f)));
    }
    let _e511 = phi_24387_;
    let _e514 = global_10.member_3[3u];
    phi_25376_ = vec2<f32>(0f, 0f);
    phi_25303_ = 0f;
    phi_24723_ = _e511;
    if (_e514 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e519 = global_10.member_2[3u];
                let _e521 = vec4<f32>(_e519, _e514, 0f, 0f).xyy;
                let _e523 = floor((_e521 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e525 = (_e521 - (_e523 * 65536f));
                let _e527 = floor((_e525 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e529 = (_e525 - (_e527 * 256f));
                let _e541 = (_e523.y - 128f);
                let _e548 = (floor((_e541 * 0.03125f)) * 0.33333334f);
                let _e552 = global_11;
                let _e553 = normalize(_e552);
                let _e554 = global_12;
                let _e555 = _e554.xyz;
                let _e556 = dot(_e553, _e555);
                let _e562 = ((_e556 / max(length((_e555 - (_e553 * _e556))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e529.x, _e527.x, _e523.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_76 = (vec2<f32>(_e529.y, _e527.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e562) < -2f) {
                    phi_24385_ = 0f;
                    break;
                }
                let _e565 = global_13;
                let _e566 = (_e565 * (4f * exp2(((_e541 - (floor((_e541 / 32f)) * 32f)) * 0.33333334f))));
                let _e567 = floor(_e566);
                let _e568 = (_e566 - _e567);
                let _e572 = ((_e568 * _e568) * (vec3<f32>(3f, 3f, 3f) - (_e568 * 2f)));
                let _e574 = bitcast<vec3<u32>>(vec3<i32>(_e567));
                let _e583 = ((((_e574.x * 1597334677u) ^ (_e574.y * 3812015801u)) ^ (_e574.z * 2798796415u)) * 1597334677u);
                let _e592 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(1f, 0f, 0f))));
                let _e601 = ((((_e592.x * 1597334677u) ^ (_e592.y * 3812015801u)) ^ (_e592.z * 2798796415u)) * 1597334677u);
                let _e612 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(0f, 1f, 0f))));
                let _e621 = ((((_e612.x * 1597334677u) ^ (_e612.y * 3812015801u)) ^ (_e612.z * 2798796415u)) * 1597334677u);
                let _e630 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(1f, 1f, 0f))));
                let _e639 = ((((_e630.x * 1597334677u) ^ (_e630.y * 3812015801u)) ^ (_e630.z * 2798796415u)) * 1597334677u);
                let _e651 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(0f, 0f, 1f))));
                let _e660 = ((((_e651.x * 1597334677u) ^ (_e651.y * 3812015801u)) ^ (_e651.z * 2798796415u)) * 1597334677u);
                let _e669 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(1f, 0f, 1f))));
                let _e678 = ((((_e669.x * 1597334677u) ^ (_e669.y * 3812015801u)) ^ (_e669.z * 2798796415u)) * 1597334677u);
                let _e688 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(0f, 1f, 1f))));
                let _e697 = ((((_e688.x * 1597334677u) ^ (_e688.y * 3812015801u)) ^ (_e688.z * 2798796415u)) * 1597334677u);
                let _e706 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(1f, 1f, 1f))));
                let _e715 = ((((_e706.x * 1597334677u) ^ (_e706.y * 3812015801u)) ^ (_e706.z * 2798796415u)) * 1597334677u);
                let _e728 = ((_e566 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e729 = floor(_e728);
                let _e730 = (_e728 - _e729);
                let _e734 = ((_e730 * _e730) * (vec3<f32>(3f, 3f, 3f) - (_e730 * 2f)));
                let _e736 = bitcast<vec3<u32>>(vec3<i32>(_e729));
                let _e745 = ((((_e736.x * 1597334677u) ^ (_e736.y * 3812015801u)) ^ (_e736.z * 2798796415u)) * 1597334677u);
                let _e754 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(1f, 0f, 0f))));
                let _e763 = ((((_e754.x * 1597334677u) ^ (_e754.y * 3812015801u)) ^ (_e754.z * 2798796415u)) * 1597334677u);
                let _e774 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(0f, 1f, 0f))));
                let _e783 = ((((_e774.x * 1597334677u) ^ (_e774.y * 3812015801u)) ^ (_e774.z * 2798796415u)) * 1597334677u);
                let _e792 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(1f, 1f, 0f))));
                let _e801 = ((((_e792.x * 1597334677u) ^ (_e792.y * 3812015801u)) ^ (_e792.z * 2798796415u)) * 1597334677u);
                let _e813 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(0f, 0f, 1f))));
                let _e822 = ((((_e813.x * 1597334677u) ^ (_e813.y * 3812015801u)) ^ (_e813.z * 2798796415u)) * 1597334677u);
                let _e831 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(1f, 0f, 1f))));
                let _e840 = ((((_e831.x * 1597334677u) ^ (_e831.y * 3812015801u)) ^ (_e831.z * 2798796415u)) * 1597334677u);
                let _e850 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(0f, 1f, 1f))));
                let _e859 = ((((_e850.x * 1597334677u) ^ (_e850.y * 3812015801u)) ^ (_e850.z * 2798796415u)) * 1597334677u);
                let _e868 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(1f, 1f, 1f))));
                let _e877 = ((((_e868.x * 1597334677u) ^ (_e868.y * 3812015801u)) ^ (_e868.z * 2798796415u)) * 1597334677u);
                let _e890 = mix(0.45f, 0.05f, _e548);
                phi_24385_ = smoothstep(-(_e890), _e890, ((_e562 + -24.45f) + ((((mix(mix(mix((f32(((_e583 ^ (_e583 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e601 ^ (_e601 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e572.x), mix((f32(((_e621 ^ (_e621 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e639 ^ (_e639 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e572.x), _e572.y), mix(mix((f32(((_e660 ^ (_e660 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e678 ^ (_e678 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e572.x), mix((f32(((_e697 ^ (_e697 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e715 ^ (_e715 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e572.x), _e572.y), _e572.z) * 0.65f) + (mix(mix(mix((f32(((_e745 ^ (_e745 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e763 ^ (_e763 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e734.x), mix((f32(((_e783 ^ (_e783 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e801 ^ (_e801 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e734.x), _e734.y), mix(mix((f32(((_e822 ^ (_e822 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e840 ^ (_e840 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e734.x), mix((f32(((_e859 ^ (_e859 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e877 ^ (_e877 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e734.x), _e734.y), _e734.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e548))));
                break;
            }
        }
        let _e899 = phi_24385_;
        let _e901 = local_28;
        let _e8974 = local_76;
        phi_25376_ = _e8974;
        phi_25303_ = _e899;
        phi_24723_ = mix(_e511, ((_e470 * _e901) * mix(vec3<f32>(1f, 1f, 1f), (_e475 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e899));
    }
    let _e909 = phi_25376_;
    let _e911 = phi_25303_;
    let _e913 = phi_24723_;
    let _e914 = global_11;
    let _e915 = normalize(_e914);
    let _e918 = global_10.member_6[3u];
    let _e919 = (_e918 < -0.5f);
    phi_25187_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_24399_ = _e466;
    phi_24391_ = _e915;
    if _e919 {
        let _e920 = textureSample(global_24, global_7, _e296);
        let _e921 = global_12;
        let _e922 = _e921.xyz;
        let _e925 = (_e922 - (_e915 * dot(_e915, _e922)));
        phi_24390_ = _e915;
        if (dot(_e925, _e925) > 0.000000000001f) {
            let _e928 = normalize(_e925);
            let _e931 = global_12[3u];
            phi_24390_ = normalize((((_e928 * ((_e920.x * 2f) - 1f)) + ((cross(_e915, _e928) * select(1f, -1f, (_e931 < 0f))) * ((_e920.y * 2f) - 1f))) + (_e915 * ((_e920.z * 2f) - 1f))));
        }
        let _e951 = phi_24390_;
        phi_24417_ = _e466;
        if _e314 {
            let _e952 = global_14;
            let _e953 = global_15;
            let _e954 = global_16;
            phi_24417_ = normalize((transpose(mat3x3<f32>(_e952, _e953, _e954)) * _e951));
        }
        let _e960 = phi_24417_;
        phi_25187_ = _e920;
        phi_24399_ = _e960;
        phi_24391_ = _e951;
    }
    let _e962 = phi_25187_;
    let _e964 = phi_24399_;
    let _e966 = phi_24391_;
    let _e969 = global_10.member_6[1u];
    let _e970 = (_e969 > 0.5f);
    if (_e970 && _e314) {
        let _e974 = global_10.member_7[1u];
        let _e977 = ((_e974 > 0.5f) && (_e974 < 1.5f));
        let _e979 = sign((_e964 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24523_ = vec3<f32>(0f, 0f, 0f);
        if (_e464.x > 0f) {
            let _e982 = vec3(_e977);
            let _e983 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e982);
            let _e984 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e982);
            let _e986 = vec3<f32>(_e979.x, 0f, 0f);
            let _e989 = textureSampleGrad(global_17, global_7, _e462, _e460.xy, _e460.zw);
            let _e992 = global_10.member_6[2u];
            if (_e992 > 0.5f) {
                if (_e992 > 1.5f) {
                    phi_24472_ = _e989.xw;
                } else {
                    phi_24472_ = _e989.xy;
                }
                let _e998 = phi_24472_;
                let _e1000 = ((_e998 * 2f) - vec2<f32>(1f, 1f));
                phi_24473_ = vec3<f32>(_e1000.x, _e1000.y, sqrt(clamp((1f - dot(_e1000, _e1000)), 0f, 1f)));
            } else {
                phi_24473_ = ((_e989.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1012 = phi_24473_;
            let _e1015 = global_10.member_4[2u];
            let _e1017 = (_e1012.xy * _e1015);
            let _e1022 = vec3<f32>(_e1017.x, _e1012.y, _e1012.z);
            let _e1032 = (vec3<f32>(dot(_e964, _e983), dot(_e964, _e984), dot(_e964, _e986)) + vec3<f32>(0f, 0f, 1f));
            let _e1033 = (vec3<f32>(_e1022.x, _e1017.y, _e1022.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1039 = (((_e1032 * dot(_e1032, _e1033)) / vec3(_e1032.z)) - _e1033);
            phi_24523_ = ((((_e983 * _e1039.x) + (_e984 * _e1039.y)) + (_e986 * _e1039.z)) * _e464.x);
        }
        let _e1050 = phi_24523_;
        phi_24572_ = _e1050;
        if (_e464.y > 0f) {
            let _e1054 = vec3((_e974 > 1.5f));
            let _e1055 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1054);
            let _e1056 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1054);
            let _e1058 = vec3<f32>(0f, _e979.y, 0f);
            let _e1061 = textureSampleGrad(global_17, global_7, _e458, _e456.xy, _e456.zw);
            let _e1064 = global_10.member_6[2u];
            if (_e1064 > 0.5f) {
                if (_e1064 > 1.5f) {
                    phi_24516_ = _e1061.xw;
                } else {
                    phi_24516_ = _e1061.xy;
                }
                let _e1070 = phi_24516_;
                let _e1072 = ((_e1070 * 2f) - vec2<f32>(1f, 1f));
                phi_24517_ = vec3<f32>(_e1072.x, _e1072.y, sqrt(clamp((1f - dot(_e1072, _e1072)), 0f, 1f)));
            } else {
                phi_24517_ = ((_e1061.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1084 = phi_24517_;
            let _e1087 = global_10.member_4[2u];
            let _e1089 = (_e1084.xy * _e1087);
            let _e1094 = vec3<f32>(_e1089.x, _e1084.y, _e1084.z);
            let _e1104 = (vec3<f32>(dot(_e964, _e1055), dot(_e964, _e1056), dot(_e964, _e1058)) + vec3<f32>(0f, 0f, 1f));
            let _e1105 = (vec3<f32>(_e1094.x, _e1089.y, _e1094.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1111 = (((_e1104 * dot(_e1104, _e1105)) / vec3(_e1104.z)) - _e1105);
            phi_24572_ = (_e1050 + ((((_e1055 * _e1111.x) + (_e1056 * _e1111.y)) + (_e1058 * _e1111.z)) * _e464.y));
        }
        let _e1123 = phi_24572_;
        phi_24573_ = _e1123;
        if (_e464.z > 0f) {
            let _e1126 = vec3(_e977);
            let _e1127 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1126);
            let _e1128 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1126);
            let _e1130 = vec3<f32>(0f, 0f, _e979.z);
            let _e1133 = textureSampleGrad(global_17, global_7, _e454, _e452.xy, _e452.zw);
            let _e1136 = global_10.member_6[2u];
            if (_e1136 > 0.5f) {
                if (_e1136 > 1.5f) {
                    phi_24565_ = _e1133.xw;
                } else {
                    phi_24565_ = _e1133.xy;
                }
                let _e1142 = phi_24565_;
                let _e1144 = ((_e1142 * 2f) - vec2<f32>(1f, 1f));
                phi_24566_ = vec3<f32>(_e1144.x, _e1144.y, sqrt(clamp((1f - dot(_e1144, _e1144)), 0f, 1f)));
            } else {
                phi_24566_ = ((_e1133.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1156 = phi_24566_;
            let _e1159 = global_10.member_4[2u];
            let _e1161 = (_e1156.xy * _e1159);
            let _e1166 = vec3<f32>(_e1161.x, _e1156.y, _e1156.z);
            let _e1176 = (vec3<f32>(dot(_e964, _e1127), dot(_e964, _e1128), dot(_e964, _e1130)) + vec3<f32>(0f, 0f, 1f));
            let _e1177 = (vec3<f32>(_e1166.x, _e1161.y, _e1166.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1183 = (((_e1176 * dot(_e1176, _e1177)) / vec3(_e1176.z)) - _e1177);
            phi_24573_ = (_e1123 + ((((_e1127 * _e1183.x) + (_e1128 * _e1183.y)) + (_e1130 * _e1183.z)) * _e464.z));
        }
        let _e1195 = phi_24573_;
        let _e1196 = global_14;
        let _e1197 = global_15;
        let _e1198 = global_16;
        let _e1201 = cross(_e1196, _e1197);
        phi_24577_ = normalize(((mat3x3<f32>(cross(_e1197, _e1198), cross(_e1198, _e1196), _e1201) * _e1195) * select(1f, -1f, (dot(_e1201, _e1198) < 0f))));
    } else {
        phi_24578_ = _e966;
        if _e970 {
            let _e1209 = global_12;
            let _e1210 = _e1209.xyz;
            let _e1213 = (_e1210 - (_e966 * dot(_e966, _e1210)));
            phi_24579_ = _e966;
            if (dot(_e1213, _e1213) > 0.000000000001f) {
                let _e1216 = normalize(_e1213);
                let _e1219 = global_12[3u];
                let _e1223 = textureSample(global_17, global_7, _e310);
                let _e1226 = global_10.member_6[2u];
                if (_e1226 > 0.5f) {
                    if (_e1226 > 1.5f) {
                        phi_24393_ = _e1223.xw;
                    } else {
                        phi_24393_ = _e1223.xy;
                    }
                    let _e1232 = phi_24393_;
                    let _e1234 = ((_e1232 * 2f) - vec2<f32>(1f, 1f));
                    phi_24394_ = vec3<f32>(_e1234.x, _e1234.y, sqrt(clamp((1f - dot(_e1234, _e1234)), 0f, 1f)));
                } else {
                    phi_24394_ = ((_e1223.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1246 = phi_24394_;
                let _e1249 = global_10.member_4[2u];
                let _e1251 = (_e1246.xy * _e1249);
                phi_24579_ = normalize((((_e1216 * _e1251.x) + ((cross(_e966, _e1216) * select(1f, -1f, (_e1219 < 0f))) * _e1251.y)) + (_e966 * _e1246.z)));
            }
            let _e1262 = phi_24579_;
            phi_24578_ = _e1262;
        }
        let _e1264 = phi_24578_;
        phi_24577_ = _e1264;
    }
    let _e1266 = phi_24577_;
    let _e1269 = global_10.member_5[3u];
    let _e1270 = (_e1269 > 0.5f);
    if _e1270 {
        let _e1273 = global_10.member_1[2u];
        phi_24574_ = clamp(_e1273, 0f, 1f);
    } else {
        phi_24574_ = 0f;
    }
    let _e1276 = phi_24574_;
    phi_4756_ = _e1270;
    if _e1270 {
        let _e1277 = global_29;
        phi_4756_ = !(_e1277);
    }
    let _e1280 = phi_4756_;
    phi_25461_ = _e1266;
    if (_e1280 && (_e1276 <= 0f)) {
        phi_25461_ = -(_e1266);
    }
    let _e1285 = phi_25461_;
    let _e1287 = global.member_4;
    let _e1289 = normalize(_e1287.xyz);
    let _e1291 = global.member_6;
    let _e1292 = _e1291.xyz;
    let _e1293 = global_19;
    let _e1294 = (_e1292 - _e1293);
    let _e1295 = normalize(_e1294);
    let _e1297 = normalize((_e1289 + _e1295));
    let _e1298 = global_29;
    let _e1300 = (_e915 * select(-1f, 1f, _e1298));
    let _e1302 = global_30[0u];
    let _e1303 = (_e1302 > 0.5f);
    let _e1306 = global.member_5[3u];
    phi_25522_ = 1f;
    phi_25442_ = _e913;
    if ((_e1306 > 0.5f) && _e1303) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1312 = global.member_21[0u];
                let _e1313 = i32(_e1312);
                let _e1315 = global.member_20;
                let _e1320 = global.member_20[3u];
                let _e1321 = (dot(_e1315.xyz, _e1293) + _e1320);
                phi_24580_ = 0i;
                local_48 = _e1321;
                local_49 = _e1321;
                loop {
                    let _e1323 = phi_24580_;
                    local_29 = _e1323;
                    local_30 = _e1323;
                    local_31 = _e1323;
                    local_32 = _e1323;
                    local_33 = _e1323;
                    local_34 = _e1323;
                    local_35 = _e1323;
                    local_40 = _e1323;
                    local_41 = _e1323;
                    local_42 = _e1323;
                    let _e1325 = (_e1323 < (_e1313 - 1i));
                    phi_7439_ = _e1325;
                    if _e1325 {
                        let _e1328 = global.member_16[_e1323];
                        phi_7439_ = (_e1321 > _e1328);
                    }
                    let _e1331 = phi_7439_;
                    if _e1331 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24580_ = (_e1323 + 1i);
                    }
                }
                let _e1335 = local_29;
                let _e1337 = global.member_16[_e1335];
                if (_e1321 > _e1337) {
                    phi_24658_ = vec3<f32>(1f, 1f, 1f);
                    phi_24657_ = 1f;
                    break;
                }
                let _e1339 = dot(_e1300, _e1289);
                let _e1343 = sqrt(max((1f - (_e1339 * _e1339)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1347 = global.member_25[2u];
                        let _e1348 = (_e1347 <= 0f);
                        local_36 = _e1347;
                        local_43 = _e1348;
                        local_44 = _e1347;
                        if _e1348 {
                            let _e1351 = global.member_22[2u];
                            phi_24582_ = _e1351;
                            break;
                        }
                        let _e1354 = global.member_14[0i];
                        let _e1357 = local_30;
                        let _e1359 = global.member_14[_e1357];
                        let _e1379 = global.member_25[3u];
                        phi_24582_ = max((_e1379 * (length(vec3<f32>(_e1359[0].x, _e1359[1].x, _e1359[2].x)) / length(vec3<f32>(_e1354[0].x, _e1354[1].x, _e1354[2].x)))), min(_e1379, 1f));
                        break;
                    }
                }
                let _e1384 = phi_24582_;
                let _e1387 = local_31;
                let _e1389 = global.member_18[_e1387];
                let _e1394 = (_e1293 + (_e1300 * (_e1389 * (1f + (_e1384 * _e1343)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1398 = local_32;
                        let _e1400 = global.member_14[_e1398];
                        let _e1405 = (_e1400 * vec4<f32>(_e1394.x, _e1394.y, _e1394.z, 1f));
                        let _e1407 = (_e1405.x < 0f);
                        phi_7629_ = _e1407;
                        if !(_e1407) {
                            phi_7629_ = (_e1405.x > 1f);
                        }
                        let _e1411 = phi_7629_;
                        phi_7636_ = _e1411;
                        if !(_e1411) {
                            phi_7636_ = (_e1405.y < 0f);
                        }
                        let _e1416 = phi_7636_;
                        phi_7643_ = _e1416;
                        if !(_e1416) {
                            phi_7643_ = (_e1405.y > 1f);
                        }
                        let _e1421 = phi_7643_;
                        if _e1421 {
                            phi_24600_ = 1f;
                            break;
                        }
                        let _e1423 = local_33;
                        let _e1427 = local_34;
                        let _e1433 = global.member_23;
                        let _e1434 = _e1433.xy;
                        let _e1435 = (vec2<f32>(f32((_e1423 & 1i)), f32((_e1427 >> bitcast<u32>(1i)))) * _e1434);
                        let _e1440 = local_35;
                        let _e1442 = global.member_19[_e1440];
                        let _e1443 = (min(_e1405.z, 1f) - _e1442);
                        let _e1446 = (_e1435 + (_e1405.xy * _e1434));
                        let _e1448 = global.member_22;
                        let _e1449 = _e1448.xy;
                        let _e1450 = (_e1449 * 0.5f);
                        let _e1451 = (_e1435 + _e1450);
                        let _e1453 = ((_e1435 + _e1434) - _e1450);
                        let _e1458 = vec4<f32>(_e1451.x, _e1451.y, _e1453.x, _e1453.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1461 = local_36;
                                let _e1462 = i32(_e1461);
                                if (_e1462 > 0i) {
                                    let _e1465 = global_3;
                                    let _e1469 = global.member_10[3u];
                                    let _e1477 = (fract((52.982918f * fract(dot((_e1465.xy + vec2((5.588238f * _e1469))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24599_ = vec2<f32>(cos(_e1477), sin(_e1477));
                                    phi_24597_ = 0f;
                                    phi_24596_ = 0f;
                                    phi_24595_ = 0i;
                                    loop {
                                        let _e1484 = phi_24599_;
                                        let _e1486 = phi_24597_;
                                        let _e1488 = phi_24596_;
                                        let _e1490 = phi_24595_;
                                        local_37 = _e1488;
                                        local_38 = _e1486;
                                        if (_e1490 < _e1462) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1494 = ((f32(_e1490) + 0.5f) * (1f / f32(_e1462)));
                                            let _e1498 = (1f - (0.5f * _e1494));
                                            let _e1503 = clamp((_e1446 + ((_e1484 * sqrt(_e1494)) * (_e1449 * _e1384))), _e1458.xy, _e1458.zw);
                                            let _e1508 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1503.x, _e1503.y, _e1443).xy, _e1443);
                                            phi_24599_ = vec2<f32>(((_e1484.x * -0.7373688f) - (_e1484.y * 0.6754903f)), ((_e1484.x * 0.6754903f) + (_e1484.y * -0.7373688f)));
                                            phi_24597_ = (_e1486 + _e1498);
                                            phi_24596_ = (_e1488 + (_e1498 * _e1508));
                                            phi_24595_ = (_e1490 + 1i);
                                        }
                                    }
                                    let _e1523 = local_37;
                                    let _e1525 = local_38;
                                    phi_24598_ = (_e1523 / _e1525);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1530 = global.member_22[2u];
                                        let _e1531 = i32(_e1530);
                                        if (_e1531 <= 0i) {
                                            let _e1535 = clamp(_e1446, _e1458.xy, _e1458.zw);
                                            let _e1540 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1535.x, _e1535.y, _e1443).xy, _e1443);
                                            phi_24594_ = _e1540;
                                            break;
                                        }
                                        let _e1542 = ((_e1446 / _e1449) + vec2<f32>(0.5f, 0.5f));
                                        let _e1543 = floor(_e1542);
                                        let _e1544 = (_e1542 - _e1543);
                                        let _e1546 = (_e1531 == 1i);
                                        if _e1546 {
                                            let _e1547 = (_e1544 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1547);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1547);
                                            let _e1553 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1544) / _e1553) - vec2<f32>(1f, 1f));
                                            let _e1557 = local_24[1i];
                                            local_25[1i] = ((_e1544 / _e1557) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1561 = (_e1544 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1561);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1561);
                                            let _e1569 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1544 * 2f)) / _e1569) - vec2<f32>(2f, 2f));
                                            let _e1574 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1544) / _e1574);
                                            let _e1577 = local_24[2i];
                                            local_25[2i] = ((_e1544 / _e1577) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1582 = select(3i, 2i, _e1546);
                                        phi_24587_ = 0f;
                                        phi_24584_ = 0i;
                                        loop {
                                            let _e1584 = phi_24587_;
                                            let _e1586 = phi_24584_;
                                            local_39 = _e1584;
                                            if (_e1586 < _e1582) {
                                                phi_24593_ = _e1584;
                                                phi_24590_ = 0i;
                                                loop {
                                                    let _e1589 = phi_24593_;
                                                    let _e1591 = phi_24590_;
                                                    local_77 = _e1589;
                                                    if (_e1591 < _e1582) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1595 = local_25[_e1591][0u];
                                                        let _e1598 = local_25[_e1586][1u];
                                                        let _e1604 = clamp((_e1449 * ((_e1543 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1595, _e1598))), _e1458.xy, _e1458.zw);
                                                        let _e1607 = local_24[_e1591][0u];
                                                        let _e1610 = local_24[_e1586][1u];
                                                        let _e1616 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1604.x, _e1604.y, _e1443).xy, _e1443);
                                                        phi_24593_ = (_e1589 + ((_e1607 * _e1610) * _e1616));
                                                        phi_24590_ = (_e1591 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9021 = local_77;
                                                phi_24587_ = _e9021;
                                                phi_24584_ = (_e1586 + 1i);
                                            }
                                        }
                                        let _e1622 = local_39;
                                        phi_24594_ = (_e1622 * select(0.0069444445f, 0.0625f, _e1546));
                                        break;
                                    }
                                }
                                let _e1625 = phi_24594_;
                                phi_24598_ = _e1625;
                                break;
                            }
                        }
                        let _e1627 = phi_24598_;
                        phi_24600_ = _e1627;
                        break;
                    }
                }
                let _e1629 = phi_24600_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1631 = local_40;
                let _e1633 = local_26[_e1631];
                let _e1636 = local_41;
                let _e1638 = global.member_17[_e1636];
                phi_24655_ = _e1629;
                phi_24652_ = _e1633;
                if (_e1321 > _e1638) {
                    let _e1642 = ((_e1321 - _e1638) / (_e1337 - _e1638));
                    let _e1644 = local_42;
                    let _e1645 = (_e1644 + 1i);
                    if (_e1645 < _e1313) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1649 = local_43;
                                if _e1649 {
                                    let _e1652 = global.member_22[2u];
                                    phi_24611_ = _e1652;
                                    break;
                                }
                                let _e1655 = global.member_14[0i];
                                let _e1658 = global.member_14[_e1645];
                                let _e1678 = global.member_25[3u];
                                phi_24611_ = max((_e1678 * (length(vec3<f32>(_e1658[0].x, _e1658[1].x, _e1658[2].x)) / length(vec3<f32>(_e1655[0].x, _e1655[1].x, _e1655[2].x)))), min(_e1678, 1f));
                                break;
                            }
                        }
                        let _e1683 = phi_24611_;
                        let _e1686 = global.member_18[_e1645];
                        let _e1691 = (_e1293 + (_e1300 * (_e1686 * (1f + (_e1683 * _e1343)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1695 = global.member_14[_e1645];
                                let _e1700 = (_e1695 * vec4<f32>(_e1691.x, _e1691.y, _e1691.z, 1f));
                                let _e1702 = (_e1700.x < 0f);
                                phi_8115_ = _e1702;
                                if !(_e1702) {
                                    phi_8115_ = (_e1700.x > 1f);
                                }
                                let _e1706 = phi_8115_;
                                phi_8122_ = _e1706;
                                if !(_e1706) {
                                    phi_8122_ = (_e1700.y < 0f);
                                }
                                let _e1711 = phi_8122_;
                                phi_8129_ = _e1711;
                                if !(_e1711) {
                                    phi_8129_ = (_e1700.y > 1f);
                                }
                                let _e1716 = phi_8129_;
                                if _e1716 {
                                    phi_24630_ = 1f;
                                    break;
                                }
                                let _e1724 = global.member_23;
                                let _e1725 = _e1724.xy;
                                let _e1726 = (vec2<f32>(f32((_e1645 & 1i)), f32((_e1645 >> bitcast<u32>(1i)))) * _e1725);
                                let _e1731 = global.member_19[_e1645];
                                let _e1732 = (min(_e1700.z, 1f) - _e1731);
                                let _e1735 = (_e1726 + (_e1700.xy * _e1725));
                                let _e1737 = global.member_22;
                                let _e1738 = _e1737.xy;
                                let _e1739 = (_e1738 * 0.5f);
                                let _e1740 = (_e1726 + _e1739);
                                let _e1742 = ((_e1726 + _e1725) - _e1739);
                                let _e1747 = vec4<f32>(_e1740.x, _e1740.y, _e1742.x, _e1742.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1750 = local_44;
                                        let _e1751 = i32(_e1750);
                                        if (_e1751 > 0i) {
                                            let _e1754 = global_3;
                                            let _e1758 = global.member_10[3u];
                                            let _e1766 = (fract((52.982918f * fract(dot((_e1754.xy + vec2((5.588238f * _e1758))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24629_ = vec2<f32>(cos(_e1766), sin(_e1766));
                                            phi_24627_ = 0f;
                                            phi_24626_ = 0f;
                                            phi_24625_ = 0i;
                                            loop {
                                                let _e1773 = phi_24629_;
                                                let _e1775 = phi_24627_;
                                                let _e1777 = phi_24626_;
                                                let _e1779 = phi_24625_;
                                                local_45 = _e1777;
                                                local_46 = _e1775;
                                                if (_e1779 < _e1751) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1783 = ((f32(_e1779) + 0.5f) * (1f / f32(_e1751)));
                                                    let _e1787 = (1f - (0.5f * _e1783));
                                                    let _e1792 = clamp((_e1735 + ((_e1773 * sqrt(_e1783)) * (_e1738 * _e1683))), _e1747.xy, _e1747.zw);
                                                    let _e1797 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1792.x, _e1792.y, _e1732).xy, _e1732);
                                                    phi_24629_ = vec2<f32>(((_e1773.x * -0.7373688f) - (_e1773.y * 0.6754903f)), ((_e1773.x * 0.6754903f) + (_e1773.y * -0.7373688f)));
                                                    phi_24627_ = (_e1775 + _e1787);
                                                    phi_24626_ = (_e1777 + (_e1787 * _e1797));
                                                    phi_24625_ = (_e1779 + 1i);
                                                }
                                            }
                                            let _e1812 = local_45;
                                            let _e1814 = local_46;
                                            phi_24628_ = (_e1812 / _e1814);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1819 = global.member_22[2u];
                                                let _e1820 = i32(_e1819);
                                                if (_e1820 <= 0i) {
                                                    let _e1824 = clamp(_e1735, _e1747.xy, _e1747.zw);
                                                    let _e1829 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1824.x, _e1824.y, _e1732).xy, _e1732);
                                                    phi_24624_ = _e1829;
                                                    break;
                                                }
                                                let _e1831 = ((_e1735 / _e1738) + vec2<f32>(0.5f, 0.5f));
                                                let _e1832 = floor(_e1831);
                                                let _e1833 = (_e1831 - _e1832);
                                                let _e1835 = (_e1820 == 1i);
                                                if _e1835 {
                                                    let _e1836 = (_e1833 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1836);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1836);
                                                    let _e1842 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1833) / _e1842) - vec2<f32>(1f, 1f));
                                                    let _e1846 = local_22[1i];
                                                    local_23[1i] = ((_e1833 / _e1846) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1850 = (_e1833 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1850);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1850);
                                                    let _e1858 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1833 * 2f)) / _e1858) - vec2<f32>(2f, 2f));
                                                    let _e1863 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1833) / _e1863);
                                                    let _e1866 = local_22[2i];
                                                    local_23[2i] = ((_e1833 / _e1866) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1871 = select(3i, 2i, _e1835);
                                                phi_24617_ = 0f;
                                                phi_24614_ = 0i;
                                                loop {
                                                    let _e1873 = phi_24617_;
                                                    let _e1875 = phi_24614_;
                                                    local_47 = _e1873;
                                                    if (_e1875 < _e1871) {
                                                        phi_24623_ = _e1873;
                                                        phi_24620_ = 0i;
                                                        loop {
                                                            let _e1878 = phi_24623_;
                                                            let _e1880 = phi_24620_;
                                                            local_78 = _e1878;
                                                            if (_e1880 < _e1871) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1884 = local_23[_e1880][0u];
                                                                let _e1887 = local_23[_e1875][1u];
                                                                let _e1893 = clamp((_e1738 * ((_e1832 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1884, _e1887))), _e1747.xy, _e1747.zw);
                                                                let _e1896 = local_22[_e1880][0u];
                                                                let _e1899 = local_22[_e1875][1u];
                                                                let _e1905 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1893.x, _e1893.y, _e1732).xy, _e1732);
                                                                phi_24623_ = (_e1878 + ((_e1896 * _e1899) * _e1905));
                                                                phi_24620_ = (_e1880 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9046 = local_78;
                                                        phi_24617_ = _e9046;
                                                        phi_24614_ = (_e1875 + 1i);
                                                    }
                                                }
                                                let _e1911 = local_47;
                                                phi_24624_ = (_e1911 * select(0.0069444445f, 0.0625f, _e1835));
                                                break;
                                            }
                                        }
                                        let _e1914 = phi_24624_;
                                        phi_24628_ = _e1914;
                                        break;
                                    }
                                }
                                let _e1916 = phi_24628_;
                                phi_24630_ = _e1916;
                                break;
                            }
                        }
                        let _e1918 = phi_24630_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1921 = local_27[_e1645];
                        phi_24656_ = mix(_e1629, _e1918, _e1642);
                        phi_24653_ = mix(_e1633, _e1921, vec3(_e1642));
                    } else {
                        phi_24656_ = mix(_e1629, 1f, _e1642);
                        phi_24653_ = _e1633;
                    }
                    let _e1926 = phi_24656_;
                    let _e1928 = phi_24653_;
                    phi_24655_ = _e1926;
                    phi_24652_ = _e1928;
                }
                let _e1930 = phi_24655_;
                let _e1932 = phi_24652_;
                let _e1935 = global.member_22[3u];
                phi_24658_ = select(vec3<f32>(1f, 1f, 1f), _e1932, vec3((_e1935 > 0.5f)));
                phi_24657_ = _e1930;
                break;
            }
        }
        let _e1940 = phi_24658_;
        let _e1942 = phi_24657_;
        phi_25523_ = _e1942;
        if (_e1942 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1946 = smoothstep(0f, 0.1f, dot(_e1300, _e1289));
                    let _e1949 = global.member_21[1u];
                    if ((_e1949 < 0.5f) || (_e1946 <= 0f)) {
                        phi_24703_ = 1f;
                        break;
                    }
                    let _e1955 = global.member_24[3u];
                    let _e1956 = i32(_e1955);
                    let _e1957 = global_3;
                    let _e1959 = vec2<i32>(_e1957.xy);
                    let _e1969 = i32(_e1949);
                    let _e1971 = local_48;
                    phi_24688_ = 0f;
                    phi_24687_ = 0f;
                    phi_24686_ = -1i;
                    loop {
                        let _e1975 = phi_24688_;
                        let _e1977 = phi_24687_;
                        let _e1979 = phi_24686_;
                        local_50 = _e1977;
                        local_51 = _e1977;
                        local_52 = _e1975;
                        if (_e1979 <= 1i) {
                            phi_24698_ = _e1977;
                            phi_24694_ = _e1975;
                            phi_24689_ = -1i;
                            loop {
                                let _e1982 = phi_24698_;
                                let _e1984 = phi_24694_;
                                let _e1986 = phi_24689_;
                                local_79 = _e1984;
                                local_80 = _e1982;
                                if (_e1986 <= 1i) {
                                    let _e1989 = ((_e1959 >> bitcast<vec2<u32>>(vec2(_e1956))) + vec2<i32>(_e1986, _e1979));
                                    let _e1991 = (_e1989.x < 0i);
                                    phi_8612_ = _e1991;
                                    if !(_e1991) {
                                        phi_8612_ = (_e1989.y < 0i);
                                    }
                                    let _e1996 = phi_8612_;
                                    phi_8620_ = _e1996;
                                    if !(_e1996) {
                                        phi_8620_ = (_e1989.x >= _e1969);
                                    }
                                    let _e2000 = phi_8620_;
                                    if _e2000 {
                                        phi_26511_ = _e1982;
                                        phi_26510_ = _e1984;
                                        continue;
                                    }
                                    let _e2005 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1959) / vec2(f32((1i << bitcast<u32>(_e1956))))) - vec2<f32>(_e1989)))), vec2<f32>(0f, 0f));
                                    let _e2008 = (_e2005.x * _e2005.y);
                                    let _e2014 = global_4.member[((_e1989.y * _e1969) + _e1989.x)];
                                    let _e2015 = (_e2008 <= 0f);
                                    phi_8657_ = _e2015;
                                    if !(_e2015) {
                                        let _e2020 = local_49;
                                        phi_8657_ = (abs((bitcast<f32>((_e2014 & 4294967040u)) - _e2020)) > ((0.01f * _e1971) + 0.002f));
                                    }
                                    let _e2025 = phi_8657_;
                                    if _e2025 {
                                        phi_26511_ = _e1982;
                                        phi_26510_ = _e1984;
                                        continue;
                                    }
                                    phi_26511_ = (_e1982 + _e2008);
                                    phi_26510_ = (_e1984 + (_e2008 * f32((_e2014 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2032 = phi_26511_;
                                    let _e2034 = phi_26510_;
                                    phi_24698_ = _e2032;
                                    phi_24694_ = _e2034;
                                    phi_24689_ = (_e1986 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9063 = local_79;
                            phi_24688_ = _e9063;
                            let _e9066 = local_80;
                            phi_24687_ = _e9066;
                            phi_24686_ = (_e1979 + 1i);
                        }
                    }
                    let _e2038 = local_50;
                    if (_e2038 <= 0f) {
                        phi_24703_ = 1f;
                        break;
                    }
                    let _e2041 = local_51;
                    let _e2044 = local_52;
                    phi_24703_ = mix(1f, (_e2044 / (255f * _e2041)), _e1946);
                    break;
                }
            }
            let _e2048 = phi_24703_;
            phi_25523_ = (_e1942 * _e2048);
        }
        let _e2051 = phi_25523_;
        phi_25522_ = _e2051;
        phi_25442_ = (_e913 * _e1940);
    }
    let _e2054 = phi_25522_;
    let _e2056 = phi_25442_;
    let _e2058 = global.member_5;
    let _e2062 = global.member_4[3u];
    let _e2063 = (_e2058.xyz * _e2062);
    let _e2064 = (_e918 > 0.5f);
    if _e2064 {
        phi_25134_ = 1f;
    } else {
        let _e2067 = global_10.member_4[3u];
        if _e314 {
            phi_25029_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e2072 = textureSampleGrad(global_24, global_7, _e462, _e460.xy, _e460.zw);
                phi_25029_ = (_e2072 * _e464.x);
            }
            let _e2075 = phi_25029_;
            phi_25131_ = _e2075;
            if (_e464.y > 0f) {
                let _e2080 = textureSampleGrad(global_24, global_7, _e458, _e456.xy, _e456.zw);
                phi_25131_ = (_e2075 + (_e2080 * _e464.y));
            }
            let _e2084 = phi_25131_;
            phi_25132_ = _e2084;
            if (_e464.z > 0f) {
                let _e2089 = textureSampleGrad(global_24, global_7, _e454, _e452.xy, _e452.zw);
                phi_25132_ = (_e2084 + (_e2089 * _e464.z));
            }
            let _e2093 = phi_25132_;
            phi_25133_ = _e2093;
        } else {
            let _e2094 = textureSample(global_24, global_7, _e310);
            phi_25133_ = _e2094;
        }
        let _e2096 = phi_25133_;
        phi_25134_ = (1f + (_e2067 * (_e2096.x - 1f)));
    }
    let _e2102 = phi_25134_;
    phi_25240_ = _e2102;
    if _e919 {
        let _e2105 = global_10.member_4[3u];
        if _e314 {
            phi_25159_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e2110 = textureSampleGrad(global_31, global_7, _e462, _e460.xy, _e460.zw);
                phi_25159_ = (_e2110 * _e464.x);
            }
            let _e2113 = phi_25159_;
            phi_25171_ = _e2113;
            if (_e464.y > 0f) {
                let _e2118 = textureSampleGrad(global_31, global_7, _e458, _e456.xy, _e456.zw);
                phi_25171_ = (_e2113 + (_e2118 * _e464.y));
            }
            let _e2122 = phi_25171_;
            phi_25172_ = _e2122;
            if (_e464.z > 0f) {
                let _e2127 = textureSampleGrad(global_31, global_7, _e454, _e452.xy, _e452.zw);
                phi_25172_ = (_e2122 + (_e2127 * _e464.z));
            }
            let _e2131 = phi_25172_;
            phi_25173_ = _e2131;
        } else {
            let _e2132 = textureSample(global_31, global_7, _e310);
            phi_25173_ = _e2132;
        }
        let _e2134 = phi_25173_;
        phi_25240_ = ((1f + (_e2105 * (_e2134.x - 1f))) * _e962.w);
    }
    let _e2142 = phi_25240_;
    let _e2144 = global_12[3u];
    let _e2145 = abs(_e2144);
    phi_25625_ = _e2142;
    if (_e2145 > 0f) {
        phi_25625_ = (_e2142 * min(_e2145, 1f));
    }
    let _e2150 = phi_25625_;
    if !(_e1270) {
        let _e2152 = dot(_e1285, _e1289);
        let _e2159 = global_10.member_1[3u];
        let _e2163 = global_10.member_1[2u];
        let _e2170 = global.member_29[0u];
        let _e2171 = (_e2170 > 0.5f);
        if _e2171 {
            let _e2173 = global.member_29;
            let _e2180 = ((_e2173.z * _e1285.x) - (_e2173.w * _e1285.z));
            let _e2184 = ((_e2173.w * _e1285.x) + (_e2173.z * _e1285.z));
            let _e2188 = (1.092548f * _e2180);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1285.y), (0.488603f * _e2184), (0.488603f * _e2180), (_e2188 * _e1285.y), ((1.092548f * _e1285.y) * _e2184), (0.315392f * (((3f * _e2184) * _e2184) - 1f)), (_e2188 * _e2184), (0.546274f * ((_e2180 * _e2180) - (_e1285.y * _e1285.y))));
            phi_26182_ = vec3<f32>(0f, 0f, 0f);
            phi_26181_ = 0i;
            loop {
                let _e2203 = phi_26182_;
                let _e2205 = phi_26181_;
                local_53 = _e2203;
                if (_e2205 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2209 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2205, 0i)), 0i);
                    let _e2212 = local_21[_e2205];
                    phi_26182_ = (_e2203 + (_e2209.xyz * _e2212));
                    phi_26181_ = (_e2205 + 1i);
                }
            }
            let _e2217 = local_53;
            let _e2221 = global.member_29[1u];
            phi_26183_ = (max(_e2217, vec3<f32>(0f, 0f, 0f)) * _e2221);
        } else {
            let _e2224 = global.member_9;
            let _e2227 = global.member_8;
            let _e2236 = global.member_8[3u];
            phi_26183_ = (mix(_e2224.xyz, _e2227.xyz, vec3(((_e1285.y * 0.5f) + 0.5f))) * _e2236);
        }
        let _e2239 = phi_26183_;
        let _e2245 = ((_e2056 * ((_e2239 * _e2150) + ((_e2063 * max(_e2152, 0f)) * _e2054))) + ((_e2063 * ((pow(max(dot(_e1285, _e1297), 0f), _e2159) * _e2163) * step(0f, _e2152))) * _e2054));
        let _e2248 = global.member_34[1u];
        phi_26210_ = _e2245;
        if (_e2248 > 0.5f) {
            if _e2171 {
                let _e2251 = global.member_29;
                let _e2258 = ((_e2251.z * _e1285.x) - (_e2251.w * _e1285.z));
                let _e2262 = ((_e2251.w * _e1285.x) + (_e2251.z * _e1285.z));
                let _e2266 = (1.092548f * _e2258);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1285.y), (0.488603f * _e2262), (0.488603f * _e2258), (_e2266 * _e1285.y), ((1.092548f * _e1285.y) * _e2262), (0.315392f * (((3f * _e2262) * _e2262) - 1f)), (_e2266 * _e2262), (0.546274f * ((_e2258 * _e2258) - (_e1285.y * _e1285.y))));
                phi_26193_ = vec3<f32>(0f, 0f, 0f);
                phi_26192_ = 0i;
                loop {
                    let _e2281 = phi_26193_;
                    let _e2283 = phi_26192_;
                    local_54 = _e2281;
                    if (_e2283 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2287 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2283, 0i)), 0i);
                        let _e2290 = local_20[_e2283];
                        phi_26193_ = (_e2281 + (_e2287.xyz * _e2290));
                        phi_26192_ = (_e2283 + 1i);
                    }
                }
                let _e2295 = local_54;
                let _e2299 = global.member_29[1u];
                phi_26194_ = (max(_e2295, vec3<f32>(0f, 0f, 0f)) * _e2299);
            } else {
                let _e2302 = global.member_9;
                let _e2305 = global.member_8;
                let _e2314 = global.member_8[3u];
                phi_26194_ = (mix(_e2302.xyz, _e2305.xyz, vec3(((_e1285.y * 0.5f) + 0.5f))) * _e2314);
            }
            let _e2317 = phi_26194_;
            let _e2321 = global.member_34[0u];
            phi_26200_ = _e2317;
            phi_26199_ = 0i;
            loop {
                let _e2324 = phi_26200_;
                let _e2326 = phi_26199_;
                local_55 = _e2324;
                if (_e2326 < i32(_e2248)) {
                    let _e2329 = (8i * (i32(_e2321) + _e2326));
                    let _e2333 = global_5.member[(_e2329 + 3i)];
                    let _e2334 = bitcast<vec4<f32>>(_e2333);
                    let _e2337 = global_5.member[_e2329];
                    let _e2338 = bitcast<vec4<f32>>(_e2337);
                    let _e2342 = global_5.member[(_e2329 + 1i)];
                    let _e2343 = bitcast<vec4<f32>>(_e2342);
                    let _e2347 = global_5.member[(_e2329 + 2i)];
                    let _e2348 = bitcast<vec4<f32>>(_e2347);
                    let _e2349 = _e2338.xyz;
                    let _e2353 = _e2343.xyz;
                    let _e2357 = _e2348.xyz;
                    let _e2361 = vec3<f32>((dot(_e2349, _e1293) + _e2338.w), (dot(_e2353, _e1293) + _e2343.w), (dot(_e2357, _e1293) + _e2348.w));
                    let _e2362 = _e2334.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2366 = (_e2362 - abs(_e2361));
                            let _e2371 = min(_e2366.x, min(_e2366.y, _e2366.z));
                            if (_e2371 <= 0f) {
                                phi_26499_ = 0f;
                                break;
                            }
                            if (_e2334.w <= 0f) {
                                phi_26499_ = 1f;
                                break;
                            }
                            let _e2375 = min((_e2371 / _e2334.w), 1f);
                            phi_26499_ = ((_e2375 * _e2375) * (3f - (2f * _e2375)));
                            break;
                        }
                    }
                    let _e2381 = phi_26499_;
                    if (_e2381 <= 0f) {
                        phi_26542_ = _e2324;
                        continue;
                    }
                    let _e2386 = global_5.member[(_e2329 + 4i)];
                    let _e2388 = bitcast<vec4<f32>>(_e2386).xyz;
                    let _e2392 = global_5.member[(_e2329 + 5i)];
                    let _e2393 = bitcast<vec4<f32>>(_e2392);
                    let _e2398 = global_5.member[(_e2329 + 6i)][0u];
                    let _e2399 = bitcast<i32>(_e2398);
                    let _e2400 = dot(_e2349, _e1285);
                    let _e2401 = dot(_e2353, _e1285);
                    let _e2402 = dot(_e2357, _e1285);
                    let _e2403 = vec3<f32>(_e2400, _e2401, _e2402);
                    let _e2409 = ((_e1293 + (_e1285 * _e2393.x)) + (_e1295 * _e2393.y));
                    let _e2424 = clamp(((((vec3<f32>((dot(_e2349, _e2409) + _e2338.w), (dot(_e2353, _e2409) + _e2343.w), (dot(_e2357, _e2409) + _e2348.w)) + _e2362) / max((_e2362 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2388) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2388 - vec3<f32>(1f, 1f, 1f)));
                    let _e2425 = vec3<i32>(_e2388);
                    let _e2429 = min(vec3<i32>(_e2424), max((_e2425 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2431 = (_e2424 - vec3<f32>(_e2429));
                    let _e2432 = (0.488603f * _e2401);
                    let _e2433 = (0.488603f * _e2402);
                    let _e2434 = (0.488603f * _e2400);
                    let _e2435 = (1.092548f * _e2400);
                    let _e2436 = (_e2435 * _e2401);
                    let _e2438 = ((1.092548f * _e2401) * _e2402);
                    let _e2442 = (0.315392f * (((3f * _e2402) * _e2402) - 1f));
                    let _e2443 = (_e2435 * _e2402);
                    let _e2447 = (0.546274f * ((_e2400 * _e2400) - (_e2401 * _e2401)));
                    let _e2448 = (_e2425 - vec3<i32>(1i, 1i, 1i));
                    let _e2449 = min(_e2429, _e2448);
                    let _e2460 = (_e2399 + ((_e2449.x + (_e2425.x * (_e2449.y + (_e2425.y * _e2449.z)))) * 4i));
                    let _e2461 = (vec3<f32>(1f, 1f, 1f) - _e2431);
                    let _e2468 = ((((((vec3<f32>(_e2449) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2388) * _e2362) * 2f) - _e2362) - _e2361);
                    let _e2474 = (dot((_e2468 * inverseSqrt(max(dot(_e2468, _e2468), 0.0000000001f))), _e2403) + 1f);
                    let _e2477 = (_e2461.x * _e2461.y);
                    let _e2484 = (_e2460 + 3i);
                    let _e2488 = global_5.member[_e2484][1u];
                    let _e2493 = (((_e2477 * _e2461.z) * ((0.25f * (_e2474 * _e2474)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2488).y > 0.5f)));
                    let _e2496 = global_5.member[_e2460];
                    let _e2500 = global_5.member[(_e2460 + 1i)];
                    let _e2504 = global_5.member[(_e2460 + 2i)];
                    let _e2507 = global_5.member[_e2484];
                    let _e2509 = unpack2x16float(_e2496.x);
                    let _e2511 = unpack2x16float(_e2496.y);
                    let _e2513 = unpack2x16float(_e2496.z);
                    let _e2515 = unpack2x16float(_e2496.w);
                    let _e2517 = unpack2x16float(_e2500.x);
                    let _e2519 = unpack2x16float(_e2500.y);
                    let _e2521 = unpack2x16float(_e2500.z);
                    let _e2523 = unpack2x16float(_e2500.w);
                    let _e2525 = unpack2x16float(_e2504.x);
                    let _e2527 = unpack2x16float(_e2504.y);
                    let _e2529 = unpack2x16float(_e2504.z);
                    let _e2531 = unpack2x16float(_e2504.w);
                    let _e2533 = unpack2x16float(_e2507.x);
                    let _e2589 = ((((((((((vec3<f32>(_e2509.x, _e2509.y, _e2511.x) * 0.282095f) + (vec3<f32>(_e2511.y, _e2513.x, _e2513.y) * _e2432)) + (vec3<f32>(_e2515.x, _e2515.y, _e2517.x) * _e2433)) + (vec3<f32>(_e2517.y, _e2519.x, _e2519.y) * _e2434)) + (vec3<f32>(_e2521.x, _e2521.y, _e2523.x) * _e2436)) + (vec3<f32>(_e2523.y, _e2525.x, _e2525.y) * _e2438)) + (vec3<f32>(_e2527.x, _e2527.y, _e2529.x) * _e2442)) + (vec3<f32>(_e2529.y, _e2531.x, _e2531.y) * _e2443)) + (vec3<f32>(_e2533.x, _e2533.y, unpack2x16float(_e2507.y).x) * _e2447)) * _e2493);
                    let _e2595 = min((_e2429 + vec3<i32>(1i, 0i, 0i)), _e2448);
                    let _e2604 = (_e2399 + ((_e2595.x + (_e2425.x * (_e2595.y + (_e2425.y * _e2595.z)))) * 4i));
                    let _e2611 = ((((((vec3<f32>(_e2595) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2388) * _e2362) * 2f) - _e2362) - _e2361);
                    let _e2617 = (dot((_e2611 * inverseSqrt(max(dot(_e2611, _e2611), 0.0000000001f))), _e2403) + 1f);
                    let _e2619 = (_e2431.x * _e2461.y);
                    let _e2625 = (_e2604 + 3i);
                    let _e2629 = global_5.member[_e2625][1u];
                    let _e2634 = (((_e2619 * _e2461.z) * ((0.25f * (_e2617 * _e2617)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2629).y > 0.5f)));
                    let _e2637 = global_5.member[_e2604];
                    let _e2641 = global_5.member[(_e2604 + 1i)];
                    let _e2645 = global_5.member[(_e2604 + 2i)];
                    let _e2648 = global_5.member[_e2625];
                    let _e2650 = unpack2x16float(_e2637.x);
                    let _e2652 = unpack2x16float(_e2637.y);
                    let _e2654 = unpack2x16float(_e2637.z);
                    let _e2656 = unpack2x16float(_e2637.w);
                    let _e2658 = unpack2x16float(_e2641.x);
                    let _e2660 = unpack2x16float(_e2641.y);
                    let _e2662 = unpack2x16float(_e2641.z);
                    let _e2664 = unpack2x16float(_e2641.w);
                    let _e2666 = unpack2x16float(_e2645.x);
                    let _e2668 = unpack2x16float(_e2645.y);
                    let _e2670 = unpack2x16float(_e2645.z);
                    let _e2672 = unpack2x16float(_e2645.w);
                    let _e2674 = unpack2x16float(_e2648.x);
                    let _e2730 = ((((((((((vec3<f32>(_e2650.x, _e2650.y, _e2652.x) * 0.282095f) + (vec3<f32>(_e2652.y, _e2654.x, _e2654.y) * _e2432)) + (vec3<f32>(_e2656.x, _e2656.y, _e2658.x) * _e2433)) + (vec3<f32>(_e2658.y, _e2660.x, _e2660.y) * _e2434)) + (vec3<f32>(_e2662.x, _e2662.y, _e2664.x) * _e2436)) + (vec3<f32>(_e2664.y, _e2666.x, _e2666.y) * _e2438)) + (vec3<f32>(_e2668.x, _e2668.y, _e2670.x) * _e2442)) + (vec3<f32>(_e2670.y, _e2672.x, _e2672.y) * _e2443)) + (vec3<f32>(_e2674.x, _e2674.y, unpack2x16float(_e2648.y).x) * _e2447)) * _e2634);
                    let _e2737 = min((_e2429 + vec3<i32>(0i, 1i, 0i)), _e2448);
                    let _e2746 = (_e2399 + ((_e2737.x + (_e2425.x * (_e2737.y + (_e2425.y * _e2737.z)))) * 4i));
                    let _e2753 = ((((((vec3<f32>(_e2737) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2388) * _e2362) * 2f) - _e2362) - _e2361);
                    let _e2759 = (dot((_e2753 * inverseSqrt(max(dot(_e2753, _e2753), 0.0000000001f))), _e2403) + 1f);
                    let _e2761 = (_e2461.x * _e2431.y);
                    let _e2767 = (_e2746 + 3i);
                    let _e2771 = global_5.member[_e2767][1u];
                    let _e2776 = (((_e2761 * _e2461.z) * ((0.25f * (_e2759 * _e2759)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2771).y > 0.5f)));
                    let _e2779 = global_5.member[_e2746];
                    let _e2783 = global_5.member[(_e2746 + 1i)];
                    let _e2787 = global_5.member[(_e2746 + 2i)];
                    let _e2790 = global_5.member[_e2767];
                    let _e2792 = unpack2x16float(_e2779.x);
                    let _e2794 = unpack2x16float(_e2779.y);
                    let _e2796 = unpack2x16float(_e2779.z);
                    let _e2798 = unpack2x16float(_e2779.w);
                    let _e2800 = unpack2x16float(_e2783.x);
                    let _e2802 = unpack2x16float(_e2783.y);
                    let _e2804 = unpack2x16float(_e2783.z);
                    let _e2806 = unpack2x16float(_e2783.w);
                    let _e2808 = unpack2x16float(_e2787.x);
                    let _e2810 = unpack2x16float(_e2787.y);
                    let _e2812 = unpack2x16float(_e2787.z);
                    let _e2814 = unpack2x16float(_e2787.w);
                    let _e2816 = unpack2x16float(_e2790.x);
                    let _e2872 = ((((((((((vec3<f32>(_e2792.x, _e2792.y, _e2794.x) * 0.282095f) + (vec3<f32>(_e2794.y, _e2796.x, _e2796.y) * _e2432)) + (vec3<f32>(_e2798.x, _e2798.y, _e2800.x) * _e2433)) + (vec3<f32>(_e2800.y, _e2802.x, _e2802.y) * _e2434)) + (vec3<f32>(_e2804.x, _e2804.y, _e2806.x) * _e2436)) + (vec3<f32>(_e2806.y, _e2808.x, _e2808.y) * _e2438)) + (vec3<f32>(_e2810.x, _e2810.y, _e2812.x) * _e2442)) + (vec3<f32>(_e2812.y, _e2814.x, _e2814.y) * _e2443)) + (vec3<f32>(_e2816.x, _e2816.y, unpack2x16float(_e2790.y).x) * _e2447)) * _e2776);
                    let _e2879 = min((_e2429 + vec3<i32>(1i, 1i, 0i)), _e2448);
                    let _e2888 = (_e2399 + ((_e2879.x + (_e2425.x * (_e2879.y + (_e2425.y * _e2879.z)))) * 4i));
                    let _e2895 = ((((((vec3<f32>(_e2879) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2388) * _e2362) * 2f) - _e2362) - _e2361);
                    let _e2901 = (dot((_e2895 * inverseSqrt(max(dot(_e2895, _e2895), 0.0000000001f))), _e2403) + 1f);
                    let _e2902 = (_e2431.x * _e2431.y);
                    let _e2908 = (_e2888 + 3i);
                    let _e2912 = global_5.member[_e2908][1u];
                    let _e2917 = (((_e2902 * _e2461.z) * ((0.25f * (_e2901 * _e2901)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2912).y > 0.5f)));
                    let _e2920 = global_5.member[_e2888];
                    let _e2924 = global_5.member[(_e2888 + 1i)];
                    let _e2928 = global_5.member[(_e2888 + 2i)];
                    let _e2931 = global_5.member[_e2908];
                    let _e2933 = unpack2x16float(_e2920.x);
                    let _e2935 = unpack2x16float(_e2920.y);
                    let _e2937 = unpack2x16float(_e2920.z);
                    let _e2939 = unpack2x16float(_e2920.w);
                    let _e2941 = unpack2x16float(_e2924.x);
                    let _e2943 = unpack2x16float(_e2924.y);
                    let _e2945 = unpack2x16float(_e2924.z);
                    let _e2947 = unpack2x16float(_e2924.w);
                    let _e2949 = unpack2x16float(_e2928.x);
                    let _e2951 = unpack2x16float(_e2928.y);
                    let _e2953 = unpack2x16float(_e2928.z);
                    let _e2955 = unpack2x16float(_e2928.w);
                    let _e2957 = unpack2x16float(_e2931.x);
                    let _e3013 = ((((((((((vec3<f32>(_e2933.x, _e2933.y, _e2935.x) * 0.282095f) + (vec3<f32>(_e2935.y, _e2937.x, _e2937.y) * _e2432)) + (vec3<f32>(_e2939.x, _e2939.y, _e2941.x) * _e2433)) + (vec3<f32>(_e2941.y, _e2943.x, _e2943.y) * _e2434)) + (vec3<f32>(_e2945.x, _e2945.y, _e2947.x) * _e2436)) + (vec3<f32>(_e2947.y, _e2949.x, _e2949.y) * _e2438)) + (vec3<f32>(_e2951.x, _e2951.y, _e2953.x) * _e2442)) + (vec3<f32>(_e2953.y, _e2955.x, _e2955.y) * _e2443)) + (vec3<f32>(_e2957.x, _e2957.y, unpack2x16float(_e2931.y).x) * _e2447)) * _e2917);
                    let _e3020 = min((_e2429 + vec3<i32>(0i, 0i, 1i)), _e2448);
                    let _e3029 = (_e2399 + ((_e3020.x + (_e2425.x * (_e3020.y + (_e2425.y * _e3020.z)))) * 4i));
                    let _e3036 = ((((((vec3<f32>(_e3020) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2388) * _e2362) * 2f) - _e2362) - _e2361);
                    let _e3042 = (dot((_e3036 * inverseSqrt(max(dot(_e3036, _e3036), 0.0000000001f))), _e2403) + 1f);
                    let _e3049 = (_e3029 + 3i);
                    let _e3053 = global_5.member[_e3049][1u];
                    let _e3058 = (((_e2477 * _e2431.z) * ((0.25f * (_e3042 * _e3042)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3053).y > 0.5f)));
                    let _e3061 = global_5.member[_e3029];
                    let _e3065 = global_5.member[(_e3029 + 1i)];
                    let _e3069 = global_5.member[(_e3029 + 2i)];
                    let _e3072 = global_5.member[_e3049];
                    let _e3074 = unpack2x16float(_e3061.x);
                    let _e3076 = unpack2x16float(_e3061.y);
                    let _e3078 = unpack2x16float(_e3061.z);
                    let _e3080 = unpack2x16float(_e3061.w);
                    let _e3082 = unpack2x16float(_e3065.x);
                    let _e3084 = unpack2x16float(_e3065.y);
                    let _e3086 = unpack2x16float(_e3065.z);
                    let _e3088 = unpack2x16float(_e3065.w);
                    let _e3090 = unpack2x16float(_e3069.x);
                    let _e3092 = unpack2x16float(_e3069.y);
                    let _e3094 = unpack2x16float(_e3069.z);
                    let _e3096 = unpack2x16float(_e3069.w);
                    let _e3098 = unpack2x16float(_e3072.x);
                    let _e3154 = ((((((((((vec3<f32>(_e3074.x, _e3074.y, _e3076.x) * 0.282095f) + (vec3<f32>(_e3076.y, _e3078.x, _e3078.y) * _e2432)) + (vec3<f32>(_e3080.x, _e3080.y, _e3082.x) * _e2433)) + (vec3<f32>(_e3082.y, _e3084.x, _e3084.y) * _e2434)) + (vec3<f32>(_e3086.x, _e3086.y, _e3088.x) * _e2436)) + (vec3<f32>(_e3088.y, _e3090.x, _e3090.y) * _e2438)) + (vec3<f32>(_e3092.x, _e3092.y, _e3094.x) * _e2442)) + (vec3<f32>(_e3094.y, _e3096.x, _e3096.y) * _e2443)) + (vec3<f32>(_e3098.x, _e3098.y, unpack2x16float(_e3072.y).x) * _e2447)) * _e3058);
                    let _e3161 = min((_e2429 + vec3<i32>(1i, 0i, 1i)), _e2448);
                    let _e3170 = (_e2399 + ((_e3161.x + (_e2425.x * (_e3161.y + (_e2425.y * _e3161.z)))) * 4i));
                    let _e3177 = ((((((vec3<f32>(_e3161) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2388) * _e2362) * 2f) - _e2362) - _e2361);
                    let _e3183 = (dot((_e3177 * inverseSqrt(max(dot(_e3177, _e3177), 0.0000000001f))), _e2403) + 1f);
                    let _e3189 = (_e3170 + 3i);
                    let _e3193 = global_5.member[_e3189][1u];
                    let _e3198 = (((_e2619 * _e2431.z) * ((0.25f * (_e3183 * _e3183)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3193).y > 0.5f)));
                    let _e3201 = global_5.member[_e3170];
                    let _e3205 = global_5.member[(_e3170 + 1i)];
                    let _e3209 = global_5.member[(_e3170 + 2i)];
                    let _e3212 = global_5.member[_e3189];
                    let _e3214 = unpack2x16float(_e3201.x);
                    let _e3216 = unpack2x16float(_e3201.y);
                    let _e3218 = unpack2x16float(_e3201.z);
                    let _e3220 = unpack2x16float(_e3201.w);
                    let _e3222 = unpack2x16float(_e3205.x);
                    let _e3224 = unpack2x16float(_e3205.y);
                    let _e3226 = unpack2x16float(_e3205.z);
                    let _e3228 = unpack2x16float(_e3205.w);
                    let _e3230 = unpack2x16float(_e3209.x);
                    let _e3232 = unpack2x16float(_e3209.y);
                    let _e3234 = unpack2x16float(_e3209.z);
                    let _e3236 = unpack2x16float(_e3209.w);
                    let _e3238 = unpack2x16float(_e3212.x);
                    let _e3294 = ((((((((((vec3<f32>(_e3214.x, _e3214.y, _e3216.x) * 0.282095f) + (vec3<f32>(_e3216.y, _e3218.x, _e3218.y) * _e2432)) + (vec3<f32>(_e3220.x, _e3220.y, _e3222.x) * _e2433)) + (vec3<f32>(_e3222.y, _e3224.x, _e3224.y) * _e2434)) + (vec3<f32>(_e3226.x, _e3226.y, _e3228.x) * _e2436)) + (vec3<f32>(_e3228.y, _e3230.x, _e3230.y) * _e2438)) + (vec3<f32>(_e3232.x, _e3232.y, _e3234.x) * _e2442)) + (vec3<f32>(_e3234.y, _e3236.x, _e3236.y) * _e2443)) + (vec3<f32>(_e3238.x, _e3238.y, unpack2x16float(_e3212.y).x) * _e2447)) * _e3198);
                    let _e3301 = min((_e2429 + vec3<i32>(0i, 1i, 1i)), _e2448);
                    let _e3310 = (_e2399 + ((_e3301.x + (_e2425.x * (_e3301.y + (_e2425.y * _e3301.z)))) * 4i));
                    let _e3317 = ((((((vec3<f32>(_e3301) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2388) * _e2362) * 2f) - _e2362) - _e2361);
                    let _e3323 = (dot((_e3317 * inverseSqrt(max(dot(_e3317, _e3317), 0.0000000001f))), _e2403) + 1f);
                    let _e3329 = (_e3310 + 3i);
                    let _e3333 = global_5.member[_e3329][1u];
                    let _e3338 = (((_e2761 * _e2431.z) * ((0.25f * (_e3323 * _e3323)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3333).y > 0.5f)));
                    let _e3341 = global_5.member[_e3310];
                    let _e3345 = global_5.member[(_e3310 + 1i)];
                    let _e3349 = global_5.member[(_e3310 + 2i)];
                    let _e3352 = global_5.member[_e3329];
                    let _e3354 = unpack2x16float(_e3341.x);
                    let _e3356 = unpack2x16float(_e3341.y);
                    let _e3358 = unpack2x16float(_e3341.z);
                    let _e3360 = unpack2x16float(_e3341.w);
                    let _e3362 = unpack2x16float(_e3345.x);
                    let _e3364 = unpack2x16float(_e3345.y);
                    let _e3366 = unpack2x16float(_e3345.z);
                    let _e3368 = unpack2x16float(_e3345.w);
                    let _e3370 = unpack2x16float(_e3349.x);
                    let _e3372 = unpack2x16float(_e3349.y);
                    let _e3374 = unpack2x16float(_e3349.z);
                    let _e3376 = unpack2x16float(_e3349.w);
                    let _e3378 = unpack2x16float(_e3352.x);
                    let _e3434 = ((((((((((vec3<f32>(_e3354.x, _e3354.y, _e3356.x) * 0.282095f) + (vec3<f32>(_e3356.y, _e3358.x, _e3358.y) * _e2432)) + (vec3<f32>(_e3360.x, _e3360.y, _e3362.x) * _e2433)) + (vec3<f32>(_e3362.y, _e3364.x, _e3364.y) * _e2434)) + (vec3<f32>(_e3366.x, _e3366.y, _e3368.x) * _e2436)) + (vec3<f32>(_e3368.y, _e3370.x, _e3370.y) * _e2438)) + (vec3<f32>(_e3372.x, _e3372.y, _e3374.x) * _e2442)) + (vec3<f32>(_e3374.y, _e3376.x, _e3376.y) * _e2443)) + (vec3<f32>(_e3378.x, _e3378.y, unpack2x16float(_e3352.y).x) * _e2447)) * _e3338);
                    let _e3441 = min((_e2429 + vec3<i32>(1i, 1i, 1i)), _e2448);
                    let _e3450 = (_e2399 + ((_e3441.x + (_e2425.x * (_e3441.y + (_e2425.y * _e3441.z)))) * 4i));
                    let _e3457 = ((((((vec3<f32>(_e3441) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2388) * _e2362) * 2f) - _e2362) - _e2361);
                    let _e3463 = (dot((_e3457 * inverseSqrt(max(dot(_e3457, _e3457), 0.0000000001f))), _e2403) + 1f);
                    let _e3469 = (_e3450 + 3i);
                    let _e3473 = global_5.member[_e3469][1u];
                    let _e3478 = (((_e2902 * _e2431.z) * ((0.25f * (_e3463 * _e3463)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3473).y > 0.5f)));
                    let _e3481 = global_5.member[_e3450];
                    let _e3485 = global_5.member[(_e3450 + 1i)];
                    let _e3489 = global_5.member[(_e3450 + 2i)];
                    let _e3492 = global_5.member[_e3469];
                    let _e3494 = unpack2x16float(_e3481.x);
                    let _e3496 = unpack2x16float(_e3481.y);
                    let _e3498 = unpack2x16float(_e3481.z);
                    let _e3500 = unpack2x16float(_e3481.w);
                    let _e3502 = unpack2x16float(_e3485.x);
                    let _e3504 = unpack2x16float(_e3485.y);
                    let _e3506 = unpack2x16float(_e3485.z);
                    let _e3508 = unpack2x16float(_e3485.w);
                    let _e3510 = unpack2x16float(_e3489.x);
                    let _e3512 = unpack2x16float(_e3489.y);
                    let _e3514 = unpack2x16float(_e3489.z);
                    let _e3516 = unpack2x16float(_e3489.w);
                    let _e3518 = unpack2x16float(_e3492.x);
                    let _e3574 = ((((((((((vec3<f32>(_e3494.x, _e3494.y, _e3496.x) * 0.282095f) + (vec3<f32>(_e3496.y, _e3498.x, _e3498.y) * _e2432)) + (vec3<f32>(_e3500.x, _e3500.y, _e3502.x) * _e2433)) + (vec3<f32>(_e3502.y, _e3504.x, _e3504.y) * _e2434)) + (vec3<f32>(_e3506.x, _e3506.y, _e3508.x) * _e2436)) + (vec3<f32>(_e3508.y, _e3510.x, _e3510.y) * _e2438)) + (vec3<f32>(_e3512.x, _e3512.y, _e3514.x) * _e2442)) + (vec3<f32>(_e3514.y, _e3516.x, _e3516.y) * _e2443)) + (vec3<f32>(_e3518.x, _e3518.y, unpack2x16float(_e3492.y).x) * _e2447)) * _e3478);
                    let _e3579 = (((((((vec4<f32>(_e2589.x, _e2589.y, _e2589.z, _e2493) + vec4<f32>(_e2730.x, _e2730.y, _e2730.z, _e2634)) + vec4<f32>(_e2872.x, _e2872.y, _e2872.z, _e2776)) + vec4<f32>(_e3013.x, _e3013.y, _e3013.z, _e2917)) + vec4<f32>(_e3154.x, _e3154.y, _e3154.z, _e3058)) + vec4<f32>(_e3294.x, _e3294.y, _e3294.z, _e3198)) + vec4<f32>(_e3434.x, _e3434.y, _e3434.z, _e3338)) + vec4<f32>(_e3574.x, _e3574.y, _e3574.z, _e3478));
                    phi_26543_ = _e2324;
                    if (_e3579.w > 0.00001f) {
                        phi_26543_ = mix(_e2324, ((max(_e3579.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3579.w)) * _e2393.z), vec3(_e2381));
                    }
                    let _e3591 = phi_26543_;
                    phi_26542_ = _e3591;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3593 = phi_26542_;
                    phi_26200_ = _e3593;
                    phi_26199_ = (_e2326 + 1i);
                }
            }
            let _e3596 = local_55;
            phi_26210_ = (_e2245 + ((_e2056 * (_e3596 - _e2317)) * _e2150));
        }
        let _e3602 = phi_26210_;
        let _e3605 = global.member_13[3u];
        phi_26209_ = _e3602;
        if (_e3605 > 0.5f) {
            let _e3608 = global.member_11;
            let _e3613 = global.member_11[3u];
            let _e3615 = global_3;
            let _e3616 = _e3615.xy;
            let _e3618 = global.member_12;
            let _e3623 = global.member_13;
            let _e3626 = clamp(floor((_e3616 * _e3618.xy)), vec2<f32>(0f, 0f), (_e3623.xy - vec2<f32>(1f, 1f)));
            let _e3631 = global.member_12[2u];
            let _e3635 = global.member_12[3u];
            let _e3640 = global.member_13[2u];
            let _e3645 = global.member_13[1u];
            let _e3651 = global.member_13[0u];
            let _e3655 = u32(((((clamp(floor(((log2(max((dot(_e3608.xyz, _e1293) + _e3613), 0.000001f)) * _e3631) + _e3635)), 0f, (_e3640 - 1f)) * _e3645) + _e3626.y) * _e3651) + _e3626.x));
            let _e3662 = global_22.member[(_e3655 >> bitcast<u32>(2i))][(_e3655 & 3u)];
            let _e3663 = (_e3662 & 65535u);
            phi_26211_ = _e3602;
            phi_26207_ = _e3663;
            loop {
                let _e3667 = phi_26211_;
                let _e3669 = phi_26207_;
                local_84 = _e3667;
                if (_e3669 < (_e3663 + (_e3662 >> bitcast<u32>(16i)))) {
                    let _e3672 = (_e3669 / 3u);
                    let _e3679 = global_23.member[(_e3672 >> bitcast<u32>(2i))][(_e3672 & 3u)];
                    let _e3685 = ((_e3679 >> bitcast<u32>(((_e3669 - (_e3672 * 3u)) * 10u))) & 1023u);
                    let _e3688 = global_18.member[_e3685];
                    let _e3690 = (_e3688.xyz - _e1293);
                    let _e3691 = dot(_e3690, _e3690);
                    let _e3693 = (_e3691 * _e3688.w);
                    let _e3696 = clamp((1f - (_e3693 * _e3693)), 0f, 1f);
                    let _e3699 = (_e3690 * inverseSqrt(max(_e3691, 0.00000001f)));
                    let _e3702 = global_20.member[_e3685];
                    let _e3705 = global_21.member[_e3685];
                    let _e3713 = clamp(((dot(-(_e3699), _e3705.xyz) * _e3702.w) + _e3705.w), 0f, 1f);
                    let _e3720 = (_e3702.xyz * ((((_e3696 * _e3696) * _e3713) * _e3713) / max(_e3691, 0.0001f)));
                    phi_26456_ = _e3720;
                    if _e1303 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3724 = global.member_21[2u];
                                let _e3725 = u32(_e3724);
                                if (_e3685 < _e3725) {
                                    let _e3729 = global.member_26[_e3685];
                                    let _e3732 = global.member_15[_e3685];
                                    let _e3741 = (_e3729.z * max((_e3732 * vec4<f32>(_e1293.x, _e1293.y, _e1293.z, 1f)).w, 0f));
                                    let _e3744 = global.member_25[0u];
                                    let _e3750 = global.member_25[1u];
                                    let _e3753 = ((_e1293 + (_e1300 * (_e3741 * _e3744))) + (_e3699 * (_e3741 * _e3750)));
                                    let _e3758 = (_e3732 * vec4<f32>(_e3753.x, _e3753.y, _e3753.z, 1f));
                                    if (_e3758.w <= 0f) {
                                        phi_26393_ = 1f;
                                        break;
                                    }
                                    let _e3763 = (_e3758.xyz / vec3(_e3758.w));
                                    let _e3765 = (_e3763.x < 0f);
                                    phi_12123_ = _e3765;
                                    if !(_e3765) {
                                        phi_12123_ = (_e3763.x > 1f);
                                    }
                                    let _e3769 = phi_12123_;
                                    phi_12130_ = _e3769;
                                    if !(_e3769) {
                                        phi_12130_ = (_e3763.y < 0f);
                                    }
                                    let _e3774 = phi_12130_;
                                    phi_12137_ = _e3774;
                                    if !(_e3774) {
                                        phi_12137_ = (_e3763.y > 1f);
                                    }
                                    let _e3779 = phi_12137_;
                                    phi_12144_ = _e3779;
                                    if !(_e3779) {
                                        phi_12144_ = (_e3763.z > 1f);
                                    }
                                    let _e3784 = phi_12144_;
                                    if _e3784 {
                                        phi_26393_ = 1f;
                                        break;
                                    }
                                    let _e3787 = _e3729.xy;
                                    let _e3789 = global.member_23;
                                    let _e3790 = _e3789.zw;
                                    let _e3793 = global.member_25[3u];
                                    let _e3795 = (_e3787 + (_e3763.xy * _e3790));
                                    let _e3797 = global.member_22;
                                    let _e3798 = _e3797.xy;
                                    let _e3799 = (_e3798 * 0.5f);
                                    let _e3800 = (_e3787 + _e3799);
                                    let _e3802 = ((_e3787 + _e3790) - _e3799);
                                    let _e3807 = vec4<f32>(_e3800.x, _e3800.y, _e3802.x, _e3802.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3811 = global.member_25[2u];
                                            let _e3812 = i32(_e3811);
                                            if (_e3812 > 0i) {
                                                let _e3817 = global.member_10[3u];
                                                let _e3825 = (fract((52.982918f * fract(dot((_e3616 + vec2((5.588238f * _e3817))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26392_ = vec2<f32>(cos(_e3825), sin(_e3825));
                                                phi_26390_ = 0f;
                                                phi_26389_ = 0f;
                                                phi_26388_ = 0i;
                                                loop {
                                                    let _e3832 = phi_26392_;
                                                    let _e3834 = phi_26390_;
                                                    let _e3836 = phi_26389_;
                                                    let _e3838 = phi_26388_;
                                                    local_56 = _e3836;
                                                    local_57 = _e3834;
                                                    if (_e3838 < _e3812) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3842 = ((f32(_e3838) + 0.5f) * (1f / f32(_e3812)));
                                                        let _e3846 = (1f - (0.5f * _e3842));
                                                        let _e3851 = clamp((_e3795 + ((_e3832 * sqrt(_e3842)) * (_e3798 * _e3793))), _e3807.xy, _e3807.zw);
                                                        let _e3856 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3851.x, _e3851.y, _e3763.z).xy, _e3763.z);
                                                        phi_26392_ = vec2<f32>(((_e3832.x * -0.7373688f) - (_e3832.y * 0.6754903f)), ((_e3832.x * 0.6754903f) + (_e3832.y * -0.7373688f)));
                                                        phi_26390_ = (_e3834 + _e3846);
                                                        phi_26389_ = (_e3836 + (_e3846 * _e3856));
                                                        phi_26388_ = (_e3838 + 1i);
                                                    }
                                                }
                                                let _e3871 = local_56;
                                                let _e3873 = local_57;
                                                phi_26391_ = (_e3871 / _e3873);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3878 = global.member_22[2u];
                                                    let _e3879 = i32(_e3878);
                                                    if (_e3879 <= 0i) {
                                                        let _e3883 = clamp(_e3795, _e3807.xy, _e3807.zw);
                                                        let _e3888 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3883.x, _e3883.y, _e3763.z).xy, _e3763.z);
                                                        phi_26387_ = _e3888;
                                                        break;
                                                    }
                                                    let _e3890 = ((_e3795 / _e3798) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3891 = floor(_e3890);
                                                    let _e3892 = (_e3890 - _e3891);
                                                    let _e3894 = (_e3879 == 1i);
                                                    if _e3894 {
                                                        let _e3895 = (_e3892 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3895);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3895);
                                                        let _e3901 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3892) / _e3901) - vec2<f32>(1f, 1f));
                                                        let _e3905 = local_16[1i];
                                                        local_17[1i] = ((_e3892 / _e3905) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3909 = (_e3892 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3909);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3909);
                                                        let _e3917 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3892 * 2f)) / _e3917) - vec2<f32>(2f, 2f));
                                                        let _e3922 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3892) / _e3922);
                                                        let _e3925 = local_16[2i];
                                                        local_17[2i] = ((_e3892 / _e3925) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3930 = select(3i, 2i, _e3894);
                                                    phi_26380_ = 0f;
                                                    phi_26377_ = 0i;
                                                    loop {
                                                        let _e3932 = phi_26380_;
                                                        let _e3934 = phi_26377_;
                                                        local_58 = _e3932;
                                                        if (_e3934 < _e3930) {
                                                            phi_26386_ = _e3932;
                                                            phi_26383_ = 0i;
                                                            loop {
                                                                let _e3937 = phi_26386_;
                                                                let _e3939 = phi_26383_;
                                                                local_82 = _e3937;
                                                                if (_e3939 < _e3930) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3943 = local_17[_e3939][0u];
                                                                    let _e3946 = local_17[_e3934][1u];
                                                                    let _e3952 = clamp((_e3798 * ((_e3891 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3943, _e3946))), _e3807.xy, _e3807.zw);
                                                                    let _e3955 = local_16[_e3939][0u];
                                                                    let _e3958 = local_16[_e3934][1u];
                                                                    let _e3964 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3952.x, _e3952.y, _e3763.z).xy, _e3763.z);
                                                                    phi_26386_ = (_e3937 + ((_e3955 * _e3958) * _e3964));
                                                                    phi_26383_ = (_e3939 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9126 = local_82;
                                                            phi_26380_ = _e9126;
                                                            phi_26377_ = (_e3934 + 1i);
                                                        }
                                                    }
                                                    let _e3970 = local_58;
                                                    phi_26387_ = (_e3970 * select(0.0069444445f, 0.0625f, _e3894));
                                                    break;
                                                }
                                            }
                                            let _e3973 = phi_26387_;
                                            phi_26391_ = _e3973;
                                            break;
                                        }
                                    }
                                    let _e3975 = phi_26391_;
                                    phi_26393_ = _e3975;
                                    break;
                                }
                                let _e3976 = (_e3685 - _e3725);
                                let _e3979 = global.member_21[3u];
                                if (_e3976 >= u32(_e3979)) {
                                    phi_26393_ = 1f;
                                    break;
                                }
                                let _e3984 = global.member_27[_e3976];
                                let _e3987 = global.member_28[_e3976];
                                let _e3989 = _e3984.xyz;
                                let _e3992 = (_e3984.w * length((_e1293 - _e3989)));
                                let _e3995 = global.member_25[0u];
                                let _e4001 = global.member_25[1u];
                                let _e4005 = (((_e1293 + (_e1300 * (_e3992 * _e3995))) + (_e3699 * (_e3992 * _e4001))) - _e3989);
                                let _e4006 = abs(_e4005);
                                let _e4009 = (_e4006.x >= _e4006.y);
                                phi_12216_ = _e4009;
                                if _e4009 {
                                    phi_12216_ = (_e4006.x >= _e4006.z);
                                }
                                let _e4013 = phi_12216_;
                                if _e4013 {
                                    phi_26359_ = select(1i, 0i, (_e4005.x > 0f));
                                    phi_26357_ = _e4006.x;
                                } else {
                                    let _e4018 = (_e4006.y >= _e4006.z);
                                    if _e4018 {
                                        phi_26360_ = select(3i, 2i, (_e4005.y > 0f));
                                    } else {
                                        phi_26360_ = select(5i, 4i, (_e4005.z > 0f));
                                    }
                                    let _e4026 = phi_26360_;
                                    phi_26359_ = _e4026;
                                    phi_26357_ = select(_e4006.z, _e4006.y, _e4018);
                                }
                                let _e4029 = phi_26359_;
                                let _e4031 = phi_26357_;
                                if (_e4031 <= 0f) {
                                    phi_26393_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4034 = local_18[_e4029];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4037 = local_19[_e4029];
                                let _e4042 = global.member_24[2u];
                                let _e4045 = (vec2<f32>(dot(_e4005, _e4034), dot(_e4005, _e4037)) / vec2((_e4031 * _e4042)));
                                let _e4049 = (_e3987.z + (_e3987.w / _e4031));
                                if (_e4049 > 1f) {
                                    phi_26393_ = 1f;
                                    break;
                                }
                                let _e4064 = global.member_24;
                                let _e4065 = _e4064.xy;
                                let _e4067 = (_e3987.xy + (vec2<f32>(f32((_e4029 - (i32(floor((f32(_e4029) / f32(3i)))) * 3i))), f32((_e4029 / 3i))) * _e4065));
                                let _e4077 = global.member_25[3u];
                                let _e4079 = (_e4067 + (vec2<f32>((0.5f + (0.5f * _e4045.x)), (0.5f - (0.5f * _e4045.y))) * _e4065));
                                let _e4081 = global.member_22;
                                let _e4082 = _e4081.xy;
                                let _e4083 = (_e4082 * 0.5f);
                                let _e4084 = (_e4067 + _e4083);
                                let _e4086 = ((_e4067 + _e4065) - _e4083);
                                let _e4091 = vec4<f32>(_e4084.x, _e4084.y, _e4086.x, _e4086.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4095 = global.member_25[2u];
                                        let _e4096 = i32(_e4095);
                                        if (_e4096 > 0i) {
                                            let _e4101 = global.member_10[3u];
                                            let _e4109 = (fract((52.982918f * fract(dot((_e3616 + vec2((5.588238f * _e4101))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26376_ = vec2<f32>(cos(_e4109), sin(_e4109));
                                            phi_26374_ = 0f;
                                            phi_26373_ = 0f;
                                            phi_26372_ = 0i;
                                            loop {
                                                let _e4116 = phi_26376_;
                                                let _e4118 = phi_26374_;
                                                let _e4120 = phi_26373_;
                                                let _e4122 = phi_26372_;
                                                local_59 = _e4120;
                                                local_60 = _e4118;
                                                if (_e4122 < _e4096) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4126 = ((f32(_e4122) + 0.5f) * (1f / f32(_e4096)));
                                                    let _e4130 = (1f - (0.5f * _e4126));
                                                    let _e4135 = clamp((_e4079 + ((_e4116 * sqrt(_e4126)) * (_e4082 * _e4077))), _e4091.xy, _e4091.zw);
                                                    let _e4140 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4135.x, _e4135.y, _e4049).xy, _e4049);
                                                    phi_26376_ = vec2<f32>(((_e4116.x * -0.7373688f) - (_e4116.y * 0.6754903f)), ((_e4116.x * 0.6754903f) + (_e4116.y * -0.7373688f)));
                                                    phi_26374_ = (_e4118 + _e4130);
                                                    phi_26373_ = (_e4120 + (_e4130 * _e4140));
                                                    phi_26372_ = (_e4122 + 1i);
                                                }
                                            }
                                            let _e4155 = local_59;
                                            let _e4157 = local_60;
                                            phi_26375_ = (_e4155 / _e4157);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4162 = global.member_22[2u];
                                                let _e4163 = i32(_e4162);
                                                if (_e4163 <= 0i) {
                                                    let _e4167 = clamp(_e4079, _e4091.xy, _e4091.zw);
                                                    let _e4172 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4167.x, _e4167.y, _e4049).xy, _e4049);
                                                    phi_26371_ = _e4172;
                                                    break;
                                                }
                                                let _e4174 = ((_e4079 / _e4082) + vec2<f32>(0.5f, 0.5f));
                                                let _e4175 = floor(_e4174);
                                                let _e4176 = (_e4174 - _e4175);
                                                let _e4178 = (_e4163 == 1i);
                                                if _e4178 {
                                                    let _e4179 = (_e4176 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4179);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4179);
                                                    let _e4185 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4176) / _e4185) - vec2<f32>(1f, 1f));
                                                    let _e4189 = local_14[1i];
                                                    local_15[1i] = ((_e4176 / _e4189) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4193 = (_e4176 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4193);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4193);
                                                    let _e4201 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4176 * 2f)) / _e4201) - vec2<f32>(2f, 2f));
                                                    let _e4206 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4176) / _e4206);
                                                    let _e4209 = local_14[2i];
                                                    local_15[2i] = ((_e4176 / _e4209) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4214 = select(3i, 2i, _e4178);
                                                phi_26364_ = 0f;
                                                phi_26361_ = 0i;
                                                loop {
                                                    let _e4216 = phi_26364_;
                                                    let _e4218 = phi_26361_;
                                                    local_61 = _e4216;
                                                    if (_e4218 < _e4214) {
                                                        phi_26370_ = _e4216;
                                                        phi_26367_ = 0i;
                                                        loop {
                                                            let _e4221 = phi_26370_;
                                                            let _e4223 = phi_26367_;
                                                            local_83 = _e4221;
                                                            if (_e4223 < _e4214) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4227 = local_15[_e4223][0u];
                                                                let _e4230 = local_15[_e4218][1u];
                                                                let _e4236 = clamp((_e4082 * ((_e4175 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4227, _e4230))), _e4091.xy, _e4091.zw);
                                                                let _e4239 = local_14[_e4223][0u];
                                                                let _e4242 = local_14[_e4218][1u];
                                                                let _e4248 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4236.x, _e4236.y, _e4049).xy, _e4049);
                                                                phi_26370_ = (_e4221 + ((_e4239 * _e4242) * _e4248));
                                                                phi_26367_ = (_e4223 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9145 = local_83;
                                                        phi_26364_ = _e9145;
                                                        phi_26361_ = (_e4218 + 1i);
                                                    }
                                                }
                                                let _e4254 = local_61;
                                                phi_26371_ = (_e4254 * select(0.0069444445f, 0.0625f, _e4178));
                                                break;
                                            }
                                        }
                                        let _e4257 = phi_26371_;
                                        phi_26375_ = _e4257;
                                        break;
                                    }
                                }
                                let _e4259 = phi_26375_;
                                phi_26393_ = _e4259;
                                break;
                            }
                        }
                        let _e4261 = phi_26393_;
                        phi_26456_ = (_e3720 * _e4261);
                    }
                    let _e4264 = phi_26456_;
                    let _e4265 = dot(_e1285, _e3699);
                    local_81 = (_e3667 + (((_e2056 * max(_e4265, 0f)) * _e4264) + (_e4264 * ((pow(max(dot(_e1285, normalize((_e3699 + _e1295))), 0f), _e2159) * _e2163) * step(0f, _e4265)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9112 = local_81;
                    phi_26211_ = _e9112;
                    phi_26207_ = (_e3669 + bitcast<u32>(1i));
                }
            }
            let _e9156 = local_84;
            phi_26209_ = _e9156;
        }
        let _e4283 = phi_26209_;
        phi_26208_ = _e4283;
    } else {
        if _e314 {
            phi_25270_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e4288 = textureSampleGrad(global_31, global_7, _e462, _e460.xy, _e460.zw);
                phi_25270_ = (_e4288 * _e464.x);
            }
            let _e4291 = phi_25270_;
            phi_25284_ = _e4291;
            if (_e464.y > 0f) {
                let _e4296 = textureSampleGrad(global_31, global_7, _e458, _e456.xy, _e456.zw);
                phi_25284_ = (_e4291 + (_e4296 * _e464.y));
            }
            let _e4300 = phi_25284_;
            phi_25285_ = _e4300;
            if (_e464.z > 0f) {
                let _e4305 = textureSampleGrad(global_31, global_7, _e454, _e452.xy, _e452.zw);
                phi_25285_ = (_e4300 + (_e4305 * _e464.z));
            }
            let _e4309 = phi_25285_;
            phi_25286_ = _e4309;
        } else {
            let _e4310 = textureSample(global_31, global_7, _e310);
            phi_25286_ = _e4310;
        }
        let _e4312 = phi_25286_;
        let _e4315 = global_10.member_4[0u];
        let _e4319 = global_32[1u];
        let _e4321 = clamp(((_e4315 * _e4312.z) * _e4319), 0f, 1f);
        let _e4324 = global_10.member_4[1u];
        let _e4328 = global_32[0u];
        let _e4330 = clamp(((_e4324 * _e4312.y) * _e4328), 0.045f, 1f);
        phi_25451_ = _e4321;
        phi_25433_ = _e4330;
        if (_e911 > 0f) {
            phi_25451_ = mix(_e4321, _e909.y, _e911);
            phi_25433_ = mix(_e4330, max(_e909.x, 0.045f), _e911);
        }
        let _e4338 = phi_25451_;
        let _e4340 = phi_25433_;
        let _e4341 = (_e4340 * _e4340);
        let _e4343 = (_e2056 * (1f - _e4338));
        let _e4345 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2056, vec3(_e4338));
        let _e4346 = (_e1276 > 0f);
        phi_25506_ = _e1285;
        if _e4346 {
            let _e4347 = dpdx(_e1293);
            let _e4348 = dpdy(_e1293);
            let _e4349 = cross(_e4347, _e4348);
            phi_25507_ = _e1285;
            if (dot(_e4349, _e4349) > 0.00000000000000000001f) {
                phi_25507_ = normalize(((normalize(_e4349) * select(1f, -1f, (dot(_e4349, _e1295) < 0f))) + (_e1285 - _e915)));
            }
            let _e4361 = phi_25507_;
            phi_25506_ = _e4361;
        }
        let _e4363 = phi_25506_;
        let _e4365 = max(dot(_e4363, _e1295), 0.0001f);
        let _e4368 = dot(_e4363, _e1289);
        let _e4369 = clamp(_e4368, 0f, 1f);
        let _e4371 = clamp(dot(_e4363, _e1297), 0f, 1f);
        let _e4373 = clamp(dot(_e1295, _e1297), 0f, 1f);
        phi_25511_ = _e4365;
        phi_25510_ = _e4373;
        if _e4346 {
            phi_25511_ = max(_e4365, 0.5f);
            phi_25510_ = max(_e4373, 0.5f);
        }
        let _e4377 = phi_25511_;
        let _e4379 = phi_25510_;
        let _e4382 = (vec3<f32>(1f, 1f, 1f) - _e4345);
        let _e4384 = (_e4345 + (_e4382 * pow((1f - _e4379), 5f)));
        let _e4385 = (_e4341 * _e4341);
        let _e4387 = (_e4385 - 1f);
        let _e4389 = (((_e4371 * _e4371) * _e4387) + 1f);
        let _e4394 = (1f - _e4385);
        let _e4397 = sqrt((((_e4377 * _e4377) * _e4394) + _e4385));
        let _e4416 = ((((((vec3<f32>(1f, 1f, 1f) - _e4384) * _e4343) * clamp(dot(_e1285, _e1289), 0f, 1f)) + (((_e4384 * ((_e4385 / ((3.1415927f * _e4389) * _e4389)) * (0.5f / max(((_e4369 * _e4397) + (_e4377 * sqrt((((_e4369 * _e4369) * _e4394) + _e4385)))), 0.00001f)))) * 3.1415927f) * _e4369)) * _e2063) * _e2054);
        phi_25639_ = _e4416;
        if _e4346 {
            phi_25639_ = (_e4416 + (((((_e4343 * _e2063) * _e2054) * _e1276) * clamp(-(_e4368), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1295), _e1289), 0f, 1f), 3f)))));
        }
        let _e4432 = phi_25639_;
        let _e4435 = global.member_29[0u];
        let _e4436 = (_e4435 > 0.5f);
        if _e4436 {
            let _e4441 = textureSample(global_8, global_9, (((vec2<f32>(_e4377, _e4340) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4444 = global.member_29;
            let _e4451 = ((_e4444.z * _e1285.x) - (_e4444.w * _e1285.z));
            let _e4455 = ((_e4444.w * _e1285.x) + (_e4444.z * _e1285.z));
            let _e4459 = (1.092548f * _e4451);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1285.y), (0.488603f * _e4455), (0.488603f * _e4451), (_e4459 * _e1285.y), ((1.092548f * _e1285.y) * _e4455), (0.315392f * (((3f * _e4455) * _e4455) - 1f)), (_e4459 * _e4455), (0.546274f * ((_e4451 * _e4451) - (_e1285.y * _e1285.y))));
            phi_25543_ = vec3<f32>(0f, 0f, 0f);
            phi_25542_ = 0i;
            loop {
                let _e4474 = phi_25543_;
                let _e4476 = phi_25542_;
                local_62 = _e4474;
                if (_e4476 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4480 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e4476, 0i)), 0i);
                    let _e4483 = local_13[_e4476];
                    phi_25543_ = (_e4474 + (_e4480.xyz * _e4483));
                    phi_25542_ = (_e4476 + 1i);
                }
            }
            let _e4488 = local_62;
            let _e4492 = global.member_29[1u];
            let _e4495 = reflect(-(_e1295), _e4363);
            let _e4512 = vec2<f32>(((atan2(((_e4444.z * _e4495.x) - (_e4444.w * _e4495.z)), -(((_e4444.w * _e4495.x) + (_e4444.z * _e4495.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4495.y, -1f, 1f)) * 0.31830987f));
            let _e4513 = (_e4340 * 5f);
            let _e4515 = min(i32(_e4513), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4517 = local_11[_e4515];
            let _e4521 = ((_e4512 * vec2<f32>(_e4517.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4522 = floor(_e4521);
            let _e4523 = (_e4521 - _e4522);
            let _e4525 = i32(_e4522.x);
            let _e4527 = i32(_e4522.y);
            phi_25546_ = _e4525;
            if (_e4525 < 0i) {
                phi_25546_ = (_e4525 + _e4517.z);
            }
            let _e4532 = phi_25546_;
            phi_25547_ = _e4532;
            if (_e4532 >= _e4517.z) {
                phi_25547_ = (_e4532 - _e4517.z);
            }
            let _e4537 = phi_25547_;
            let _e4538 = (_e4537 + 1i);
            let _e4540 = select(_e4538, 0i, (_e4538 == _e4517.z));
            let _e4544 = min((_e4527 + 1i), (_e4517.w - 1i));
            let _e4545 = max(_e4527, 0i);
            let _e4546 = _e4517.xy;
            let _e4549 = textureLoad(global_6, (_e4546 + vec2<i32>(_e4537, _e4545)), 0i);
            let _e4553 = textureLoad(global_6, (_e4546 + vec2<i32>(_e4540, _e4545)), 0i);
            let _e4557 = textureLoad(global_6, (_e4546 + vec2<i32>(_e4537, _e4544)), 0i);
            let _e4561 = textureLoad(global_6, (_e4546 + vec2<i32>(_e4540, _e4544)), 0i);
            let _e4564 = vec3(_e4523.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4572 = local_12[(_e4515 + 1i)];
            let _e4576 = ((_e4512 * vec2<f32>(_e4572.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4577 = floor(_e4576);
            let _e4578 = (_e4576 - _e4577);
            let _e4580 = i32(_e4577.x);
            let _e4582 = i32(_e4577.y);
            phi_25553_ = _e4580;
            if (_e4580 < 0i) {
                phi_25553_ = (_e4580 + _e4572.z);
            }
            let _e4587 = phi_25553_;
            phi_25554_ = _e4587;
            if (_e4587 >= _e4572.z) {
                phi_25554_ = (_e4587 - _e4572.z);
            }
            let _e4592 = phi_25554_;
            let _e4593 = (_e4592 + 1i);
            let _e4595 = select(_e4593, 0i, (_e4593 == _e4572.z));
            let _e4599 = min((_e4582 + 1i), (_e4572.w - 1i));
            let _e4600 = max(_e4582, 0i);
            let _e4601 = _e4572.xy;
            let _e4604 = textureLoad(global_6, (_e4601 + vec2<i32>(_e4592, _e4600)), 0i);
            let _e4608 = textureLoad(global_6, (_e4601 + vec2<i32>(_e4595, _e4600)), 0i);
            let _e4612 = textureLoad(global_6, (_e4601 + vec2<i32>(_e4592, _e4599)), 0i);
            let _e4616 = textureLoad(global_6, (_e4601 + vec2<i32>(_e4595, _e4599)), 0i);
            let _e4619 = vec3(_e4578.x);
            phi_25597_ = (max(_e4488, vec3<f32>(0f, 0f, 0f)) * _e4492);
            phi_25585_ = _e4441.xy;
            phi_25561_ = (mix(mix(mix(_e4549.xyz, _e4553.xyz, _e4564), mix(_e4557.xyz, _e4561.xyz, _e4564), vec3(_e4523.y)), mix(mix(_e4604.xyz, _e4608.xyz, _e4619), mix(_e4612.xyz, _e4616.xyz, _e4619), vec3(_e4578.y)), vec3((_e4513 - f32(_e4515)))) * _e4492);
        } else {
            let _e4631 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4340) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4644 = global.member_9;
            let _e4645 = _e4644.xyz;
            let _e4647 = global.member_8;
            let _e4648 = _e4647.xyz;
            let _e4656 = global.member_8[3u];
            let _e4657 = (mix(_e4645, _e4648, vec3(((_e1285.y * 0.5f) + 0.5f))) * _e4656);
            phi_25597_ = _e4657;
            phi_25585_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4631.x * _e4631.x), exp2((-9.28f * _e4377))) * _e4631.x) + _e4631.y)) + _e4631.zw);
            phi_25561_ = mix((mix(_e4645, _e4648, vec3(((reflect(-(_e1295), _e4363).y * 0.5f) + 0.5f))) * _e4656), _e4657, vec3(_e4340));
        }
        let _e4669 = phi_25597_;
        let _e4671 = phi_25585_;
        let _e4673 = phi_25561_;
        phi_5325_ = _e2064;
        if _e2064 {
            let _e4676 = global.member_33[2u];
            phi_5325_ = (_e4676 > 0.5f);
        }
        let _e4679 = phi_5325_;
        phi_25606_ = _e4673;
        if _e4679 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4682 = global.member_31;
                    let _e4683 = _e4682.xyz;
                    let _e4686 = global.member_33[0u];
                    let _e4691 = global.member_31[3u];
                    let _e4700 = global.member_32[1u];
                    let _e4706 = global.member_32[0u];
                    let _e4709 = (((_e4706 * (1f - smoothstep((_e4686 * 0.5f), _e4686, abs((dot(_e4683, _e1293) - _e4691))))) * smoothstep(0.5f, 0.9f, dot(_e1300, _e4683))) * (1f - smoothstep((_e4700 * 0.5f), _e4700, _e4340)));
                    if (_e4709 <= 0f) {
                        phi_25582_ = _e4673;
                        break;
                    }
                    let _e4716 = global.member_32[3u];
                    let _e4718 = (_e1293 + ((_e1285 - (_e4683 * dot(_e1285, _e4683))) * _e4716));
                    let _e4720 = global.member_30;
                    let _e4725 = (_e4720 * vec4<f32>(_e4718.x, _e4718.y, _e4718.z, 1f));
                    let _e4737 = global.member_32[2u];
                    phi_25581_ = 0f;
                    phi_25580_ = vec3<f32>(0f, 0f, 0f);
                    phi_25579_ = 0i;
                    loop {
                        let _e4740 = phi_25581_;
                        let _e4742 = phi_25580_;
                        let _e4744 = phi_25579_;
                        local_63 = _e4742;
                        local_64 = _e4740;
                        if (_e4744 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4746 = f32(_e4744);
                            let _e4751 = (_e4746 * 2.3999631f);
                            let _e4755 = global.member_33[1u];
                            let _e4760 = ((((vec2<f32>(_e4725.x, -(_e4725.y)) / vec2(_e4725.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4751) * _e4755), sin(_e4751)) * (sqrt(((_e4746 + 0.5f) * 0.083333336f)) * (_e4737 * _e4340))));
                            let _e4762 = min(_e4760, (vec2<f32>(1f, 1f) - _e4760));
                            let _e4766 = smoothstep(0f, 0.04f, min(_e4762.x, _e4762.y));
                            let _e4768 = textureSampleLevel(global_24, global_7, clamp(_e4760, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4769 = _e4768.xyz;
                            phi_25581_ = (_e4740 + (_e4768.w * _e4766));
                            phi_25580_ = (_e4742 + ((_e4769 / (vec3<f32>(1f, 1f, 1f) - min(_e4769, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4766));
                            phi_25579_ = (_e4744 + 1i);
                        }
                    }
                    let _e4780 = local_63;
                    let _e4783 = local_64;
                    phi_25582_ = mix(_e4673, ((_e4780 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4673 * (1f - (_e4783 * 0.083333336f)))), vec3(_e4709));
                    break;
                }
            }
            let _e4791 = phi_25582_;
            phi_25606_ = _e4791;
        }
        let _e4793 = phi_25606_;
        let _e4798 = ((_e4345 * _e4671.x) + vec3(_e4671.y));
        let _e4800 = ((vec3<f32>(1f, 1f, 1f) - _e4798) * _e4343);
        let _e4805 = (_e4432 + (((_e4800 * _e4669) + (_e4798 * _e4793)) * _e2150));
        let _e4808 = global.member_34[0u];
        let _e4811 = global.member_34[1u];
        phi_26134_ = _e4805;
        if ((_e4808 + _e4811) > 0.5f) {
            if (_e4811 > 0.5f) {
                phi_25646_ = _e4669;
                phi_25645_ = 0i;
                loop {
                    let _e4818 = phi_25646_;
                    let _e4820 = phi_25645_;
                    local_85 = _e4818;
                    if (_e4820 < i32(_e4811)) {
                        let _e4823 = (8i * (i32(_e4808) + _e4820));
                        let _e4827 = global_5.member[(_e4823 + 3i)];
                        let _e4828 = bitcast<vec4<f32>>(_e4827);
                        let _e4831 = global_5.member[_e4823];
                        let _e4832 = bitcast<vec4<f32>>(_e4831);
                        let _e4836 = global_5.member[(_e4823 + 1i)];
                        let _e4837 = bitcast<vec4<f32>>(_e4836);
                        let _e4841 = global_5.member[(_e4823 + 2i)];
                        let _e4842 = bitcast<vec4<f32>>(_e4841);
                        let _e4843 = _e4832.xyz;
                        let _e4847 = _e4837.xyz;
                        let _e4851 = _e4842.xyz;
                        let _e4855 = vec3<f32>((dot(_e4843, _e1293) + _e4832.w), (dot(_e4847, _e1293) + _e4837.w), (dot(_e4851, _e1293) + _e4842.w));
                        let _e4856 = _e4828.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4860 = (_e4856 - abs(_e4855));
                                let _e4865 = min(_e4860.x, min(_e4860.y, _e4860.z));
                                if (_e4865 <= 0f) {
                                    phi_26176_ = 0f;
                                    break;
                                }
                                if (_e4828.w <= 0f) {
                                    phi_26176_ = 1f;
                                    break;
                                }
                                let _e4869 = min((_e4865 / _e4828.w), 1f);
                                phi_26176_ = ((_e4869 * _e4869) * (3f - (2f * _e4869)));
                                break;
                            }
                        }
                        let _e4875 = phi_26176_;
                        if (_e4875 <= 0f) {
                            phi_26512_ = _e4818;
                            continue;
                        }
                        let _e4880 = global_5.member[(_e4823 + 4i)];
                        let _e4882 = bitcast<vec4<f32>>(_e4880).xyz;
                        let _e4886 = global_5.member[(_e4823 + 5i)];
                        let _e4887 = bitcast<vec4<f32>>(_e4886);
                        let _e4892 = global_5.member[(_e4823 + 6i)][0u];
                        let _e4893 = bitcast<i32>(_e4892);
                        let _e4894 = dot(_e4843, _e1285);
                        let _e4895 = dot(_e4847, _e1285);
                        let _e4896 = dot(_e4851, _e1285);
                        let _e4897 = vec3<f32>(_e4894, _e4895, _e4896);
                        let _e4903 = ((_e1293 + (_e1285 * _e4887.x)) + (_e1295 * _e4887.y));
                        let _e4918 = clamp(((((vec3<f32>((dot(_e4843, _e4903) + _e4832.w), (dot(_e4847, _e4903) + _e4837.w), (dot(_e4851, _e4903) + _e4842.w)) + _e4856) / max((_e4856 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4882) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4882 - vec3<f32>(1f, 1f, 1f)));
                        let _e4919 = vec3<i32>(_e4882);
                        let _e4923 = min(vec3<i32>(_e4918), max((_e4919 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4925 = (_e4918 - vec3<f32>(_e4923));
                        let _e4926 = (0.488603f * _e4895);
                        let _e4927 = (0.488603f * _e4896);
                        let _e4928 = (0.488603f * _e4894);
                        let _e4929 = (1.092548f * _e4894);
                        let _e4930 = (_e4929 * _e4895);
                        let _e4932 = ((1.092548f * _e4895) * _e4896);
                        let _e4936 = (0.315392f * (((3f * _e4896) * _e4896) - 1f));
                        let _e4937 = (_e4929 * _e4896);
                        let _e4941 = (0.546274f * ((_e4894 * _e4894) - (_e4895 * _e4895)));
                        let _e4942 = (_e4919 - vec3<i32>(1i, 1i, 1i));
                        let _e4943 = min(_e4923, _e4942);
                        let _e4954 = (_e4893 + ((_e4943.x + (_e4919.x * (_e4943.y + (_e4919.y * _e4943.z)))) * 4i));
                        let _e4955 = (vec3<f32>(1f, 1f, 1f) - _e4925);
                        let _e4962 = ((((((vec3<f32>(_e4943) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4882) * _e4856) * 2f) - _e4856) - _e4855);
                        let _e4968 = (dot((_e4962 * inverseSqrt(max(dot(_e4962, _e4962), 0.0000000001f))), _e4897) + 1f);
                        let _e4971 = (_e4955.x * _e4955.y);
                        let _e4978 = (_e4954 + 3i);
                        let _e4982 = global_5.member[_e4978][1u];
                        let _e4987 = (((_e4971 * _e4955.z) * ((0.25f * (_e4968 * _e4968)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4982).y > 0.5f)));
                        let _e4990 = global_5.member[_e4954];
                        let _e4994 = global_5.member[(_e4954 + 1i)];
                        let _e4998 = global_5.member[(_e4954 + 2i)];
                        let _e5001 = global_5.member[_e4978];
                        let _e5003 = unpack2x16float(_e4990.x);
                        let _e5005 = unpack2x16float(_e4990.y);
                        let _e5007 = unpack2x16float(_e4990.z);
                        let _e5009 = unpack2x16float(_e4990.w);
                        let _e5011 = unpack2x16float(_e4994.x);
                        let _e5013 = unpack2x16float(_e4994.y);
                        let _e5015 = unpack2x16float(_e4994.z);
                        let _e5017 = unpack2x16float(_e4994.w);
                        let _e5019 = unpack2x16float(_e4998.x);
                        let _e5021 = unpack2x16float(_e4998.y);
                        let _e5023 = unpack2x16float(_e4998.z);
                        let _e5025 = unpack2x16float(_e4998.w);
                        let _e5027 = unpack2x16float(_e5001.x);
                        let _e5083 = ((((((((((vec3<f32>(_e5003.x, _e5003.y, _e5005.x) * 0.282095f) + (vec3<f32>(_e5005.y, _e5007.x, _e5007.y) * _e4926)) + (vec3<f32>(_e5009.x, _e5009.y, _e5011.x) * _e4927)) + (vec3<f32>(_e5011.y, _e5013.x, _e5013.y) * _e4928)) + (vec3<f32>(_e5015.x, _e5015.y, _e5017.x) * _e4930)) + (vec3<f32>(_e5017.y, _e5019.x, _e5019.y) * _e4932)) + (vec3<f32>(_e5021.x, _e5021.y, _e5023.x) * _e4936)) + (vec3<f32>(_e5023.y, _e5025.x, _e5025.y) * _e4937)) + (vec3<f32>(_e5027.x, _e5027.y, unpack2x16float(_e5001.y).x) * _e4941)) * _e4987);
                        let _e5089 = min((_e4923 + vec3<i32>(1i, 0i, 0i)), _e4942);
                        let _e5098 = (_e4893 + ((_e5089.x + (_e4919.x * (_e5089.y + (_e4919.y * _e5089.z)))) * 4i));
                        let _e5105 = ((((((vec3<f32>(_e5089) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4882) * _e4856) * 2f) - _e4856) - _e4855);
                        let _e5111 = (dot((_e5105 * inverseSqrt(max(dot(_e5105, _e5105), 0.0000000001f))), _e4897) + 1f);
                        let _e5113 = (_e4925.x * _e4955.y);
                        let _e5119 = (_e5098 + 3i);
                        let _e5123 = global_5.member[_e5119][1u];
                        let _e5128 = (((_e5113 * _e4955.z) * ((0.25f * (_e5111 * _e5111)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5123).y > 0.5f)));
                        let _e5131 = global_5.member[_e5098];
                        let _e5135 = global_5.member[(_e5098 + 1i)];
                        let _e5139 = global_5.member[(_e5098 + 2i)];
                        let _e5142 = global_5.member[_e5119];
                        let _e5144 = unpack2x16float(_e5131.x);
                        let _e5146 = unpack2x16float(_e5131.y);
                        let _e5148 = unpack2x16float(_e5131.z);
                        let _e5150 = unpack2x16float(_e5131.w);
                        let _e5152 = unpack2x16float(_e5135.x);
                        let _e5154 = unpack2x16float(_e5135.y);
                        let _e5156 = unpack2x16float(_e5135.z);
                        let _e5158 = unpack2x16float(_e5135.w);
                        let _e5160 = unpack2x16float(_e5139.x);
                        let _e5162 = unpack2x16float(_e5139.y);
                        let _e5164 = unpack2x16float(_e5139.z);
                        let _e5166 = unpack2x16float(_e5139.w);
                        let _e5168 = unpack2x16float(_e5142.x);
                        let _e5224 = ((((((((((vec3<f32>(_e5144.x, _e5144.y, _e5146.x) * 0.282095f) + (vec3<f32>(_e5146.y, _e5148.x, _e5148.y) * _e4926)) + (vec3<f32>(_e5150.x, _e5150.y, _e5152.x) * _e4927)) + (vec3<f32>(_e5152.y, _e5154.x, _e5154.y) * _e4928)) + (vec3<f32>(_e5156.x, _e5156.y, _e5158.x) * _e4930)) + (vec3<f32>(_e5158.y, _e5160.x, _e5160.y) * _e4932)) + (vec3<f32>(_e5162.x, _e5162.y, _e5164.x) * _e4936)) + (vec3<f32>(_e5164.y, _e5166.x, _e5166.y) * _e4937)) + (vec3<f32>(_e5168.x, _e5168.y, unpack2x16float(_e5142.y).x) * _e4941)) * _e5128);
                        let _e5231 = min((_e4923 + vec3<i32>(0i, 1i, 0i)), _e4942);
                        let _e5240 = (_e4893 + ((_e5231.x + (_e4919.x * (_e5231.y + (_e4919.y * _e5231.z)))) * 4i));
                        let _e5247 = ((((((vec3<f32>(_e5231) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4882) * _e4856) * 2f) - _e4856) - _e4855);
                        let _e5253 = (dot((_e5247 * inverseSqrt(max(dot(_e5247, _e5247), 0.0000000001f))), _e4897) + 1f);
                        let _e5255 = (_e4955.x * _e4925.y);
                        let _e5261 = (_e5240 + 3i);
                        let _e5265 = global_5.member[_e5261][1u];
                        let _e5270 = (((_e5255 * _e4955.z) * ((0.25f * (_e5253 * _e5253)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5265).y > 0.5f)));
                        let _e5273 = global_5.member[_e5240];
                        let _e5277 = global_5.member[(_e5240 + 1i)];
                        let _e5281 = global_5.member[(_e5240 + 2i)];
                        let _e5284 = global_5.member[_e5261];
                        let _e5286 = unpack2x16float(_e5273.x);
                        let _e5288 = unpack2x16float(_e5273.y);
                        let _e5290 = unpack2x16float(_e5273.z);
                        let _e5292 = unpack2x16float(_e5273.w);
                        let _e5294 = unpack2x16float(_e5277.x);
                        let _e5296 = unpack2x16float(_e5277.y);
                        let _e5298 = unpack2x16float(_e5277.z);
                        let _e5300 = unpack2x16float(_e5277.w);
                        let _e5302 = unpack2x16float(_e5281.x);
                        let _e5304 = unpack2x16float(_e5281.y);
                        let _e5306 = unpack2x16float(_e5281.z);
                        let _e5308 = unpack2x16float(_e5281.w);
                        let _e5310 = unpack2x16float(_e5284.x);
                        let _e5366 = ((((((((((vec3<f32>(_e5286.x, _e5286.y, _e5288.x) * 0.282095f) + (vec3<f32>(_e5288.y, _e5290.x, _e5290.y) * _e4926)) + (vec3<f32>(_e5292.x, _e5292.y, _e5294.x) * _e4927)) + (vec3<f32>(_e5294.y, _e5296.x, _e5296.y) * _e4928)) + (vec3<f32>(_e5298.x, _e5298.y, _e5300.x) * _e4930)) + (vec3<f32>(_e5300.y, _e5302.x, _e5302.y) * _e4932)) + (vec3<f32>(_e5304.x, _e5304.y, _e5306.x) * _e4936)) + (vec3<f32>(_e5306.y, _e5308.x, _e5308.y) * _e4937)) + (vec3<f32>(_e5310.x, _e5310.y, unpack2x16float(_e5284.y).x) * _e4941)) * _e5270);
                        let _e5373 = min((_e4923 + vec3<i32>(1i, 1i, 0i)), _e4942);
                        let _e5382 = (_e4893 + ((_e5373.x + (_e4919.x * (_e5373.y + (_e4919.y * _e5373.z)))) * 4i));
                        let _e5389 = ((((((vec3<f32>(_e5373) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4882) * _e4856) * 2f) - _e4856) - _e4855);
                        let _e5395 = (dot((_e5389 * inverseSqrt(max(dot(_e5389, _e5389), 0.0000000001f))), _e4897) + 1f);
                        let _e5396 = (_e4925.x * _e4925.y);
                        let _e5402 = (_e5382 + 3i);
                        let _e5406 = global_5.member[_e5402][1u];
                        let _e5411 = (((_e5396 * _e4955.z) * ((0.25f * (_e5395 * _e5395)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5406).y > 0.5f)));
                        let _e5414 = global_5.member[_e5382];
                        let _e5418 = global_5.member[(_e5382 + 1i)];
                        let _e5422 = global_5.member[(_e5382 + 2i)];
                        let _e5425 = global_5.member[_e5402];
                        let _e5427 = unpack2x16float(_e5414.x);
                        let _e5429 = unpack2x16float(_e5414.y);
                        let _e5431 = unpack2x16float(_e5414.z);
                        let _e5433 = unpack2x16float(_e5414.w);
                        let _e5435 = unpack2x16float(_e5418.x);
                        let _e5437 = unpack2x16float(_e5418.y);
                        let _e5439 = unpack2x16float(_e5418.z);
                        let _e5441 = unpack2x16float(_e5418.w);
                        let _e5443 = unpack2x16float(_e5422.x);
                        let _e5445 = unpack2x16float(_e5422.y);
                        let _e5447 = unpack2x16float(_e5422.z);
                        let _e5449 = unpack2x16float(_e5422.w);
                        let _e5451 = unpack2x16float(_e5425.x);
                        let _e5507 = ((((((((((vec3<f32>(_e5427.x, _e5427.y, _e5429.x) * 0.282095f) + (vec3<f32>(_e5429.y, _e5431.x, _e5431.y) * _e4926)) + (vec3<f32>(_e5433.x, _e5433.y, _e5435.x) * _e4927)) + (vec3<f32>(_e5435.y, _e5437.x, _e5437.y) * _e4928)) + (vec3<f32>(_e5439.x, _e5439.y, _e5441.x) * _e4930)) + (vec3<f32>(_e5441.y, _e5443.x, _e5443.y) * _e4932)) + (vec3<f32>(_e5445.x, _e5445.y, _e5447.x) * _e4936)) + (vec3<f32>(_e5447.y, _e5449.x, _e5449.y) * _e4937)) + (vec3<f32>(_e5451.x, _e5451.y, unpack2x16float(_e5425.y).x) * _e4941)) * _e5411);
                        let _e5514 = min((_e4923 + vec3<i32>(0i, 0i, 1i)), _e4942);
                        let _e5523 = (_e4893 + ((_e5514.x + (_e4919.x * (_e5514.y + (_e4919.y * _e5514.z)))) * 4i));
                        let _e5530 = ((((((vec3<f32>(_e5514) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4882) * _e4856) * 2f) - _e4856) - _e4855);
                        let _e5536 = (dot((_e5530 * inverseSqrt(max(dot(_e5530, _e5530), 0.0000000001f))), _e4897) + 1f);
                        let _e5543 = (_e5523 + 3i);
                        let _e5547 = global_5.member[_e5543][1u];
                        let _e5552 = (((_e4971 * _e4925.z) * ((0.25f * (_e5536 * _e5536)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5547).y > 0.5f)));
                        let _e5555 = global_5.member[_e5523];
                        let _e5559 = global_5.member[(_e5523 + 1i)];
                        let _e5563 = global_5.member[(_e5523 + 2i)];
                        let _e5566 = global_5.member[_e5543];
                        let _e5568 = unpack2x16float(_e5555.x);
                        let _e5570 = unpack2x16float(_e5555.y);
                        let _e5572 = unpack2x16float(_e5555.z);
                        let _e5574 = unpack2x16float(_e5555.w);
                        let _e5576 = unpack2x16float(_e5559.x);
                        let _e5578 = unpack2x16float(_e5559.y);
                        let _e5580 = unpack2x16float(_e5559.z);
                        let _e5582 = unpack2x16float(_e5559.w);
                        let _e5584 = unpack2x16float(_e5563.x);
                        let _e5586 = unpack2x16float(_e5563.y);
                        let _e5588 = unpack2x16float(_e5563.z);
                        let _e5590 = unpack2x16float(_e5563.w);
                        let _e5592 = unpack2x16float(_e5566.x);
                        let _e5648 = ((((((((((vec3<f32>(_e5568.x, _e5568.y, _e5570.x) * 0.282095f) + (vec3<f32>(_e5570.y, _e5572.x, _e5572.y) * _e4926)) + (vec3<f32>(_e5574.x, _e5574.y, _e5576.x) * _e4927)) + (vec3<f32>(_e5576.y, _e5578.x, _e5578.y) * _e4928)) + (vec3<f32>(_e5580.x, _e5580.y, _e5582.x) * _e4930)) + (vec3<f32>(_e5582.y, _e5584.x, _e5584.y) * _e4932)) + (vec3<f32>(_e5586.x, _e5586.y, _e5588.x) * _e4936)) + (vec3<f32>(_e5588.y, _e5590.x, _e5590.y) * _e4937)) + (vec3<f32>(_e5592.x, _e5592.y, unpack2x16float(_e5566.y).x) * _e4941)) * _e5552);
                        let _e5655 = min((_e4923 + vec3<i32>(1i, 0i, 1i)), _e4942);
                        let _e5664 = (_e4893 + ((_e5655.x + (_e4919.x * (_e5655.y + (_e4919.y * _e5655.z)))) * 4i));
                        let _e5671 = ((((((vec3<f32>(_e5655) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4882) * _e4856) * 2f) - _e4856) - _e4855);
                        let _e5677 = (dot((_e5671 * inverseSqrt(max(dot(_e5671, _e5671), 0.0000000001f))), _e4897) + 1f);
                        let _e5683 = (_e5664 + 3i);
                        let _e5687 = global_5.member[_e5683][1u];
                        let _e5692 = (((_e5113 * _e4925.z) * ((0.25f * (_e5677 * _e5677)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5687).y > 0.5f)));
                        let _e5695 = global_5.member[_e5664];
                        let _e5699 = global_5.member[(_e5664 + 1i)];
                        let _e5703 = global_5.member[(_e5664 + 2i)];
                        let _e5706 = global_5.member[_e5683];
                        let _e5708 = unpack2x16float(_e5695.x);
                        let _e5710 = unpack2x16float(_e5695.y);
                        let _e5712 = unpack2x16float(_e5695.z);
                        let _e5714 = unpack2x16float(_e5695.w);
                        let _e5716 = unpack2x16float(_e5699.x);
                        let _e5718 = unpack2x16float(_e5699.y);
                        let _e5720 = unpack2x16float(_e5699.z);
                        let _e5722 = unpack2x16float(_e5699.w);
                        let _e5724 = unpack2x16float(_e5703.x);
                        let _e5726 = unpack2x16float(_e5703.y);
                        let _e5728 = unpack2x16float(_e5703.z);
                        let _e5730 = unpack2x16float(_e5703.w);
                        let _e5732 = unpack2x16float(_e5706.x);
                        let _e5788 = ((((((((((vec3<f32>(_e5708.x, _e5708.y, _e5710.x) * 0.282095f) + (vec3<f32>(_e5710.y, _e5712.x, _e5712.y) * _e4926)) + (vec3<f32>(_e5714.x, _e5714.y, _e5716.x) * _e4927)) + (vec3<f32>(_e5716.y, _e5718.x, _e5718.y) * _e4928)) + (vec3<f32>(_e5720.x, _e5720.y, _e5722.x) * _e4930)) + (vec3<f32>(_e5722.y, _e5724.x, _e5724.y) * _e4932)) + (vec3<f32>(_e5726.x, _e5726.y, _e5728.x) * _e4936)) + (vec3<f32>(_e5728.y, _e5730.x, _e5730.y) * _e4937)) + (vec3<f32>(_e5732.x, _e5732.y, unpack2x16float(_e5706.y).x) * _e4941)) * _e5692);
                        let _e5795 = min((_e4923 + vec3<i32>(0i, 1i, 1i)), _e4942);
                        let _e5804 = (_e4893 + ((_e5795.x + (_e4919.x * (_e5795.y + (_e4919.y * _e5795.z)))) * 4i));
                        let _e5811 = ((((((vec3<f32>(_e5795) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4882) * _e4856) * 2f) - _e4856) - _e4855);
                        let _e5817 = (dot((_e5811 * inverseSqrt(max(dot(_e5811, _e5811), 0.0000000001f))), _e4897) + 1f);
                        let _e5823 = (_e5804 + 3i);
                        let _e5827 = global_5.member[_e5823][1u];
                        let _e5832 = (((_e5255 * _e4925.z) * ((0.25f * (_e5817 * _e5817)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5827).y > 0.5f)));
                        let _e5835 = global_5.member[_e5804];
                        let _e5839 = global_5.member[(_e5804 + 1i)];
                        let _e5843 = global_5.member[(_e5804 + 2i)];
                        let _e5846 = global_5.member[_e5823];
                        let _e5848 = unpack2x16float(_e5835.x);
                        let _e5850 = unpack2x16float(_e5835.y);
                        let _e5852 = unpack2x16float(_e5835.z);
                        let _e5854 = unpack2x16float(_e5835.w);
                        let _e5856 = unpack2x16float(_e5839.x);
                        let _e5858 = unpack2x16float(_e5839.y);
                        let _e5860 = unpack2x16float(_e5839.z);
                        let _e5862 = unpack2x16float(_e5839.w);
                        let _e5864 = unpack2x16float(_e5843.x);
                        let _e5866 = unpack2x16float(_e5843.y);
                        let _e5868 = unpack2x16float(_e5843.z);
                        let _e5870 = unpack2x16float(_e5843.w);
                        let _e5872 = unpack2x16float(_e5846.x);
                        let _e5928 = ((((((((((vec3<f32>(_e5848.x, _e5848.y, _e5850.x) * 0.282095f) + (vec3<f32>(_e5850.y, _e5852.x, _e5852.y) * _e4926)) + (vec3<f32>(_e5854.x, _e5854.y, _e5856.x) * _e4927)) + (vec3<f32>(_e5856.y, _e5858.x, _e5858.y) * _e4928)) + (vec3<f32>(_e5860.x, _e5860.y, _e5862.x) * _e4930)) + (vec3<f32>(_e5862.y, _e5864.x, _e5864.y) * _e4932)) + (vec3<f32>(_e5866.x, _e5866.y, _e5868.x) * _e4936)) + (vec3<f32>(_e5868.y, _e5870.x, _e5870.y) * _e4937)) + (vec3<f32>(_e5872.x, _e5872.y, unpack2x16float(_e5846.y).x) * _e4941)) * _e5832);
                        let _e5935 = min((_e4923 + vec3<i32>(1i, 1i, 1i)), _e4942);
                        let _e5944 = (_e4893 + ((_e5935.x + (_e4919.x * (_e5935.y + (_e4919.y * _e5935.z)))) * 4i));
                        let _e5951 = ((((((vec3<f32>(_e5935) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4882) * _e4856) * 2f) - _e4856) - _e4855);
                        let _e5957 = (dot((_e5951 * inverseSqrt(max(dot(_e5951, _e5951), 0.0000000001f))), _e4897) + 1f);
                        let _e5963 = (_e5944 + 3i);
                        let _e5967 = global_5.member[_e5963][1u];
                        let _e5972 = (((_e5396 * _e4925.z) * ((0.25f * (_e5957 * _e5957)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5967).y > 0.5f)));
                        let _e5975 = global_5.member[_e5944];
                        let _e5979 = global_5.member[(_e5944 + 1i)];
                        let _e5983 = global_5.member[(_e5944 + 2i)];
                        let _e5986 = global_5.member[_e5963];
                        let _e5988 = unpack2x16float(_e5975.x);
                        let _e5990 = unpack2x16float(_e5975.y);
                        let _e5992 = unpack2x16float(_e5975.z);
                        let _e5994 = unpack2x16float(_e5975.w);
                        let _e5996 = unpack2x16float(_e5979.x);
                        let _e5998 = unpack2x16float(_e5979.y);
                        let _e6000 = unpack2x16float(_e5979.z);
                        let _e6002 = unpack2x16float(_e5979.w);
                        let _e6004 = unpack2x16float(_e5983.x);
                        let _e6006 = unpack2x16float(_e5983.y);
                        let _e6008 = unpack2x16float(_e5983.z);
                        let _e6010 = unpack2x16float(_e5983.w);
                        let _e6012 = unpack2x16float(_e5986.x);
                        let _e6068 = ((((((((((vec3<f32>(_e5988.x, _e5988.y, _e5990.x) * 0.282095f) + (vec3<f32>(_e5990.y, _e5992.x, _e5992.y) * _e4926)) + (vec3<f32>(_e5994.x, _e5994.y, _e5996.x) * _e4927)) + (vec3<f32>(_e5996.y, _e5998.x, _e5998.y) * _e4928)) + (vec3<f32>(_e6000.x, _e6000.y, _e6002.x) * _e4930)) + (vec3<f32>(_e6002.y, _e6004.x, _e6004.y) * _e4932)) + (vec3<f32>(_e6006.x, _e6006.y, _e6008.x) * _e4936)) + (vec3<f32>(_e6008.y, _e6010.x, _e6010.y) * _e4937)) + (vec3<f32>(_e6012.x, _e6012.y, unpack2x16float(_e5986.y).x) * _e4941)) * _e5972);
                        let _e6073 = (((((((vec4<f32>(_e5083.x, _e5083.y, _e5083.z, _e4987) + vec4<f32>(_e5224.x, _e5224.y, _e5224.z, _e5128)) + vec4<f32>(_e5366.x, _e5366.y, _e5366.z, _e5270)) + vec4<f32>(_e5507.x, _e5507.y, _e5507.z, _e5411)) + vec4<f32>(_e5648.x, _e5648.y, _e5648.z, _e5552)) + vec4<f32>(_e5788.x, _e5788.y, _e5788.z, _e5692)) + vec4<f32>(_e5928.x, _e5928.y, _e5928.z, _e5832)) + vec4<f32>(_e6068.x, _e6068.y, _e6068.z, _e5972));
                        phi_26513_ = _e4818;
                        if (_e6073.w > 0.00001f) {
                            phi_26513_ = mix(_e4818, ((max(_e6073.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6073.w)) * _e4887.z), vec3(_e4875));
                        }
                        let _e6085 = phi_26513_;
                        phi_26512_ = _e6085;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6087 = phi_26512_;
                        phi_25646_ = _e6087;
                        phi_25645_ = (_e4820 + 1i);
                    }
                }
                let _e9193 = local_85;
                phi_25647_ = _e9193;
            } else {
                phi_25647_ = _e4669;
            }
            let _e6090 = phi_25647_;
            phi_25875_ = _e4793;
            if (_e4808 > 0.5f) {
                if _e4436 {
                    let _e6093 = reflect(-(_e1295), _e4363);
                    let _e6095 = global.member_29;
                    let _e6114 = vec2<f32>(((atan2(((_e6095.z * _e6093.x) - (_e6095.w * _e6093.z)), -(((_e6095.w * _e6093.x) + (_e6095.z * _e6093.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6093.y, -1f, 1f)) * 0.31830987f));
                    let _e6115 = (_e4340 * 5f);
                    let _e6117 = min(i32(_e6115), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6119 = local_9[_e6117];
                    let _e6123 = ((_e6114 * vec2<f32>(_e6119.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6124 = floor(_e6123);
                    let _e6125 = (_e6123 - _e6124);
                    let _e6127 = i32(_e6124.x);
                    let _e6129 = i32(_e6124.y);
                    phi_25670_ = _e6127;
                    if (_e6127 < 0i) {
                        phi_25670_ = (_e6127 + _e6119.z);
                    }
                    let _e6134 = phi_25670_;
                    phi_25671_ = _e6134;
                    if (_e6134 >= _e6119.z) {
                        phi_25671_ = (_e6134 - _e6119.z);
                    }
                    let _e6139 = phi_25671_;
                    let _e6140 = (_e6139 + 1i);
                    let _e6142 = select(_e6140, 0i, (_e6140 == _e6119.z));
                    let _e6146 = min((_e6129 + 1i), (_e6119.w - 1i));
                    let _e6147 = max(_e6129, 0i);
                    let _e6148 = _e6119.xy;
                    let _e6151 = textureLoad(global_6, (_e6148 + vec2<i32>(_e6139, _e6147)), 0i);
                    let _e6155 = textureLoad(global_6, (_e6148 + vec2<i32>(_e6142, _e6147)), 0i);
                    let _e6159 = textureLoad(global_6, (_e6148 + vec2<i32>(_e6139, _e6146)), 0i);
                    let _e6163 = textureLoad(global_6, (_e6148 + vec2<i32>(_e6142, _e6146)), 0i);
                    let _e6166 = vec3(_e6125.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6174 = local_10[(_e6117 + 1i)];
                    let _e6178 = ((_e6114 * vec2<f32>(_e6174.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6179 = floor(_e6178);
                    let _e6180 = (_e6178 - _e6179);
                    let _e6182 = i32(_e6179.x);
                    let _e6184 = i32(_e6179.y);
                    phi_25677_ = _e6182;
                    if (_e6182 < 0i) {
                        phi_25677_ = (_e6182 + _e6174.z);
                    }
                    let _e6189 = phi_25677_;
                    phi_25678_ = _e6189;
                    if (_e6189 >= _e6174.z) {
                        phi_25678_ = (_e6189 - _e6174.z);
                    }
                    let _e6194 = phi_25678_;
                    let _e6195 = (_e6194 + 1i);
                    let _e6197 = select(_e6195, 0i, (_e6195 == _e6174.z));
                    let _e6201 = min((_e6184 + 1i), (_e6174.w - 1i));
                    let _e6202 = max(_e6184, 0i);
                    let _e6203 = _e6174.xy;
                    let _e6206 = textureLoad(global_6, (_e6203 + vec2<i32>(_e6194, _e6202)), 0i);
                    let _e6210 = textureLoad(global_6, (_e6203 + vec2<i32>(_e6197, _e6202)), 0i);
                    let _e6214 = textureLoad(global_6, (_e6203 + vec2<i32>(_e6194, _e6201)), 0i);
                    let _e6218 = textureLoad(global_6, (_e6203 + vec2<i32>(_e6197, _e6201)), 0i);
                    let _e6221 = vec3(_e6180.x);
                    let _e6233 = global.member_29[1u];
                    phi_25684_ = (mix(mix(mix(_e6151.xyz, _e6155.xyz, _e6166), mix(_e6159.xyz, _e6163.xyz, _e6166), vec3(_e6125.y)), mix(mix(_e6206.xyz, _e6210.xyz, _e6221), mix(_e6214.xyz, _e6218.xyz, _e6221), vec3(_e6180.y)), vec3((_e6115 - f32(_e6117)))) * _e6233);
                } else {
                    let _e6238 = global.member_9;
                    let _e6241 = global.member_8;
                    let _e6250 = global.member_8[3u];
                    phi_25684_ = mix((mix(_e6238.xyz, _e6241.xyz, vec3(((reflect(-(_e1295), _e4363).y * 0.5f) + 0.5f))) * _e6250), _e4669, vec3(_e4340));
                }
                let _e6255 = phi_25684_;
                let _e6257 = reflect(-(_e1295), _e4363);
                phi_25766_ = vec3<f32>(0f, 0f, 0f);
                phi_25700_ = 0f;
                phi_25699_ = 0i;
                loop {
                    let _e6260 = phi_25766_;
                    let _e6262 = phi_25700_;
                    let _e6264 = phi_25699_;
                    local_65 = _e6262;
                    local_66 = _e6260;
                    if (_e6264 < i32(_e4808)) {
                        if (_e6262 > 0.999f) {
                            break;
                        }
                        let _e6267 = (_e6264 * 8i);
                        let _e6270 = global_5.member[_e6267];
                        let _e6271 = bitcast<vec4<f32>>(_e6270);
                        let _e6275 = global_5.member[(_e6267 + 1i)];
                        let _e6276 = bitcast<vec4<f32>>(_e6275);
                        let _e6280 = global_5.member[(_e6267 + 2i)];
                        let _e6281 = bitcast<vec4<f32>>(_e6280);
                        let _e6282 = _e6271.xyz;
                        let _e6286 = _e6276.xyz;
                        let _e6290 = _e6281.xyz;
                        let _e6294 = vec3<f32>((dot(_e6282, _e1293) + _e6271.w), (dot(_e6286, _e1293) + _e6276.w), (dot(_e6290, _e1293) + _e6281.w));
                        let _e6298 = global_5.member[(_e6267 + 3i)];
                        let _e6299 = bitcast<vec4<f32>>(_e6298);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6304 = (_e6299.xyz - abs(_e6294));
                                let _e6309 = min(_e6304.x, min(_e6304.y, _e6304.z));
                                if (_e6309 <= 0f) {
                                    phi_25701_ = 0f;
                                    break;
                                }
                                if (_e6299.w <= 0f) {
                                    phi_25701_ = 1f;
                                    break;
                                }
                                let _e6313 = min((_e6309 / _e6299.w), 1f);
                                phi_25701_ = ((_e6313 * _e6313) * (3f - (2f * _e6313)));
                                break;
                            }
                        }
                        let _e6319 = phi_25701_;
                        if (_e6319 <= 0f) {
                            phi_26527_ = _e6260;
                            phi_26526_ = _e6262;
                            continue;
                        }
                        let _e6324 = global_5.member[(_e6267 + 4i)];
                        let _e6325 = bitcast<vec4<f32>>(_e6324);
                        let _e6329 = global_5.member[(_e6267 + 5i)];
                        let _e6330 = bitcast<vec4<f32>>(_e6329);
                        let _e6334 = vec3<f32>(dot(_e6282, _e6257), dot(_e6286, _e6257), dot(_e6290, _e6257));
                        if (_e6325.w > 0.5f) {
                            let _e6337 = _e6325.xyz;
                            let _e6339 = -(_e6337);
                            let _e6340 = clamp(_e6294, _e6339, _e6337);
                            let _e6344 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6334));
                            let _e6348 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6339, _e6337, step(vec3<f32>(0f, 0f, 0f), _e6334)) - _e6340) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6334, _e6344)), _e6344);
                            let _e6357 = ((_e6340 + (_e6334 * max(min(_e6348.x, min(_e6348.y, _e6348.z)), 0f))) - _e6330.xyz);
                            if (dot(_e6357, _e6357) > 0.000000000001f) {
                                phi_25702_ = normalize(_e6357);
                            } else {
                                phi_25702_ = _e6334;
                            }
                            let _e6362 = phi_25702_;
                            phi_25703_ = _e6362;
                        } else {
                            phi_25703_ = _e6334;
                        }
                        let _e6364 = phi_25703_;
                        let _e6369 = global_5.member[(_e6267 + 6i)][0u];
                        let _e6370 = bitcast<i32>(_e6369);
                        let _e6381 = vec2<f32>(((atan2(_e6364.x, -(_e6364.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6364.y, -1f, 1f)) * 0.31830987f));
                        let _e6382 = (_e4340 * 5f);
                        let _e6384 = min(i32(_e6382), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6386 = local_8[_e6384];
                        let _e6388 = (_e6370 + _e6386.x);
                        let _e6392 = ((_e6381 * vec2<f32>(_e6386.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6393 = floor(_e6392);
                        let _e6394 = (_e6392 - _e6393);
                        let _e6396 = i32(_e6393.x);
                        let _e6398 = i32(_e6393.y);
                        phi_25704_ = _e6396;
                        if (_e6396 < 0i) {
                            phi_25704_ = (_e6396 + _e6386.y);
                        }
                        let _e6403 = phi_25704_;
                        phi_25705_ = _e6403;
                        if (_e6403 >= _e6386.y) {
                            phi_25705_ = (_e6403 - _e6386.y);
                        }
                        let _e6408 = phi_25705_;
                        let _e6409 = (_e6408 + 1i);
                        let _e6411 = select(_e6409, 0i, (_e6409 == _e6386.y));
                        let _e6418 = (_e6388 + (max(_e6398, 0i) * _e6386.y));
                        let _e6419 = (_e6418 + _e6408);
                        let _e6424 = global_5.member[(_e6419 >> bitcast<u32>(1i))];
                        if ((_e6419 & 1i) == 0i) {
                            phi_25711_ = _e6424.xy;
                        } else {
                            phi_25711_ = _e6424.zw;
                        }
                        let _e6430 = phi_25711_;
                        let _e6432 = unpack2x16float(_e6430.x);
                        let _e6439 = (_e6418 + _e6411);
                        let _e6444 = global_5.member[(_e6439 >> bitcast<u32>(1i))];
                        if ((_e6439 & 1i) == 0i) {
                            phi_25713_ = _e6444.xy;
                        } else {
                            phi_25713_ = _e6444.zw;
                        }
                        let _e6450 = phi_25713_;
                        let _e6452 = unpack2x16float(_e6450.x);
                        let _e6460 = (_e6388 + (min((_e6398 + 1i), (_e6386.z - 1i)) * _e6386.y));
                        let _e6461 = (_e6460 + _e6408);
                        let _e6466 = global_5.member[(_e6461 >> bitcast<u32>(1i))];
                        if ((_e6461 & 1i) == 0i) {
                            phi_25716_ = _e6466.xy;
                        } else {
                            phi_25716_ = _e6466.zw;
                        }
                        let _e6472 = phi_25716_;
                        let _e6474 = unpack2x16float(_e6472.x);
                        let _e6481 = (_e6460 + _e6411);
                        let _e6486 = global_5.member[(_e6481 >> bitcast<u32>(1i))];
                        if ((_e6481 & 1i) == 0i) {
                            phi_25717_ = _e6486.xy;
                        } else {
                            phi_25717_ = _e6486.zw;
                        }
                        let _e6492 = phi_25717_;
                        let _e6494 = unpack2x16float(_e6492.x);
                        let _e6502 = vec3(_e6394.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6510 = local_7[(_e6384 + 1i)];
                        let _e6512 = (_e6370 + _e6510.x);
                        let _e6516 = ((_e6381 * vec2<f32>(_e6510.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6517 = floor(_e6516);
                        let _e6518 = (_e6516 - _e6517);
                        let _e6520 = i32(_e6517.x);
                        let _e6522 = i32(_e6517.y);
                        phi_25718_ = _e6520;
                        if (_e6520 < 0i) {
                            phi_25718_ = (_e6520 + _e6510.y);
                        }
                        let _e6527 = phi_25718_;
                        phi_25719_ = _e6527;
                        if (_e6527 >= _e6510.y) {
                            phi_25719_ = (_e6527 - _e6510.y);
                        }
                        let _e6532 = phi_25719_;
                        let _e6533 = (_e6532 + 1i);
                        let _e6535 = select(_e6533, 0i, (_e6533 == _e6510.y));
                        let _e6542 = (_e6512 + (max(_e6522, 0i) * _e6510.y));
                        let _e6543 = (_e6542 + _e6532);
                        let _e6548 = global_5.member[(_e6543 >> bitcast<u32>(1i))];
                        if ((_e6543 & 1i) == 0i) {
                            phi_25725_ = _e6548.xy;
                        } else {
                            phi_25725_ = _e6548.zw;
                        }
                        let _e6554 = phi_25725_;
                        let _e6556 = unpack2x16float(_e6554.x);
                        let _e6563 = (_e6542 + _e6535);
                        let _e6568 = global_5.member[(_e6563 >> bitcast<u32>(1i))];
                        if ((_e6563 & 1i) == 0i) {
                            phi_25727_ = _e6568.xy;
                        } else {
                            phi_25727_ = _e6568.zw;
                        }
                        let _e6574 = phi_25727_;
                        let _e6576 = unpack2x16float(_e6574.x);
                        let _e6584 = (_e6512 + (min((_e6522 + 1i), (_e6510.z - 1i)) * _e6510.y));
                        let _e6585 = (_e6584 + _e6532);
                        let _e6590 = global_5.member[(_e6585 >> bitcast<u32>(1i))];
                        if ((_e6585 & 1i) == 0i) {
                            phi_25730_ = _e6590.xy;
                        } else {
                            phi_25730_ = _e6590.zw;
                        }
                        let _e6596 = phi_25730_;
                        let _e6598 = unpack2x16float(_e6596.x);
                        let _e6605 = (_e6584 + _e6535);
                        let _e6610 = global_5.member[(_e6605 >> bitcast<u32>(1i))];
                        if ((_e6605 & 1i) == 0i) {
                            phi_25731_ = _e6610.xy;
                        } else {
                            phi_25731_ = _e6610.zw;
                        }
                        let _e6616 = phi_25731_;
                        let _e6618 = unpack2x16float(_e6616.x);
                        let _e6626 = vec3(_e6518.x);
                        let _e6639 = (_e6319 * (1f - _e6262));
                        phi_26527_ = (_e6260 + ((mix(mix(mix(vec3<f32>(_e6432.x, _e6432.y, unpack2x16float(_e6430.y).x), vec3<f32>(_e6452.x, _e6452.y, unpack2x16float(_e6450.y).x), _e6502), mix(vec3<f32>(_e6474.x, _e6474.y, unpack2x16float(_e6472.y).x), vec3<f32>(_e6494.x, _e6494.y, unpack2x16float(_e6492.y).x), _e6502), vec3(_e6394.y)), mix(mix(vec3<f32>(_e6556.x, _e6556.y, unpack2x16float(_e6554.y).x), vec3<f32>(_e6576.x, _e6576.y, unpack2x16float(_e6574.y).x), _e6626), mix(vec3<f32>(_e6598.x, _e6598.y, unpack2x16float(_e6596.y).x), vec3<f32>(_e6618.x, _e6618.y, unpack2x16float(_e6616.y).x), _e6626), vec3(_e6518.y)), vec3((_e6382 - f32(_e6384)))) * _e6330.w) * _e6639));
                        phi_26526_ = (_e6262 + _e6639);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6644 = phi_26527_;
                        let _e6646 = phi_26526_;
                        phi_25766_ = _e6644;
                        phi_25700_ = _e6646;
                        phi_25699_ = (_e6264 + 1i);
                    }
                }
                let _e6649 = local_65;
                let _e6653 = local_66;
                let _e6654 = (_e6653 + (_e6255 * (1f - _e6649)));
                phi_5443_ = _e2064;
                if _e2064 {
                    let _e6657 = global.member_33[2u];
                    phi_5443_ = (_e6657 > 0.5f);
                }
                let _e6660 = phi_5443_;
                phi_25876_ = _e6654;
                if _e6660 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6663 = global.member_31;
                            let _e6664 = _e6663.xyz;
                            let _e6667 = global.member_33[0u];
                            let _e6672 = global.member_31[3u];
                            let _e6681 = global.member_32[1u];
                            let _e6687 = global.member_32[0u];
                            let _e6690 = (((_e6687 * (1f - smoothstep((_e6667 * 0.5f), _e6667, abs((dot(_e6664, _e1293) - _e6672))))) * smoothstep(0.5f, 0.9f, dot(_e1300, _e6664))) * (1f - smoothstep((_e6681 * 0.5f), _e6681, _e4340)));
                            if (_e6690 <= 0f) {
                                phi_25842_ = _e6654;
                                break;
                            }
                            let _e6697 = global.member_32[3u];
                            let _e6699 = (_e1293 + ((_e1285 - (_e6664 * dot(_e1285, _e6664))) * _e6697));
                            let _e6701 = global.member_30;
                            let _e6706 = (_e6701 * vec4<f32>(_e6699.x, _e6699.y, _e6699.z, 1f));
                            let _e6718 = global.member_32[2u];
                            phi_25841_ = 0f;
                            phi_25840_ = vec3<f32>(0f, 0f, 0f);
                            phi_25839_ = 0i;
                            loop {
                                let _e6721 = phi_25841_;
                                let _e6723 = phi_25840_;
                                let _e6725 = phi_25839_;
                                local_67 = _e6723;
                                local_68 = _e6721;
                                if (_e6725 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6727 = f32(_e6725);
                                    let _e6732 = (_e6727 * 2.3999631f);
                                    let _e6736 = global.member_33[1u];
                                    let _e6741 = ((((vec2<f32>(_e6706.x, -(_e6706.y)) / vec2(_e6706.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6732) * _e6736), sin(_e6732)) * (sqrt(((_e6727 + 0.5f) * 0.083333336f)) * (_e6718 * _e4340))));
                                    let _e6743 = min(_e6741, (vec2<f32>(1f, 1f) - _e6741));
                                    let _e6747 = smoothstep(0f, 0.04f, min(_e6743.x, _e6743.y));
                                    let _e6749 = textureSampleLevel(global_24, global_7, clamp(_e6741, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6750 = _e6749.xyz;
                                    phi_25841_ = (_e6721 + (_e6749.w * _e6747));
                                    phi_25840_ = (_e6723 + ((_e6750 / (vec3<f32>(1f, 1f, 1f) - min(_e6750, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6747));
                                    phi_25839_ = (_e6725 + 1i);
                                }
                            }
                            let _e6761 = local_67;
                            let _e6764 = local_68;
                            phi_25842_ = mix(_e6654, ((_e6761 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6654 * (1f - (_e6764 * 0.083333336f)))), vec3(_e6690));
                            break;
                        }
                    }
                    let _e6772 = phi_25842_;
                    phi_25876_ = _e6772;
                }
                let _e6774 = phi_25876_;
                phi_25875_ = _e6774;
            }
            let _e6776 = phi_25875_;
            phi_26134_ = (_e4805 + (((_e4800 * (_e6090 - _e4669)) + (_e4798 * (_e6776 - _e4793))) * _e2150));
        }
        let _e6785 = phi_26134_;
        let _e6788 = global.member_13[3u];
        phi_26212_ = _e6785;
        if (_e6788 > 0.5f) {
            let _e6791 = global.member_11;
            let _e6796 = global.member_11[3u];
            let _e6798 = global_3;
            let _e6799 = _e6798.xy;
            let _e6801 = global.member_12;
            let _e6806 = global.member_13;
            let _e6809 = clamp(floor((_e6799 * _e6801.xy)), vec2<f32>(0f, 0f), (_e6806.xy - vec2<f32>(1f, 1f)));
            let _e6814 = global.member_12[2u];
            let _e6818 = global.member_12[3u];
            let _e6823 = global.member_13[2u];
            let _e6828 = global.member_13[1u];
            let _e6834 = global.member_13[0u];
            let _e6838 = u32(((((clamp(floor(((log2(max((dot(_e6791.xyz, _e1293) + _e6796), 0.000001f)) * _e6814) + _e6818)), 0f, (_e6823 - 1f)) * _e6828) + _e6809.y) * _e6834) + _e6809.x));
            let _e6845 = global_22.member[(_e6838 >> bitcast<u32>(2i))][(_e6838 & 3u)];
            let _e6846 = (_e6845 & 65535u);
            phi_26133_ = _e6785;
            phi_25977_ = _e6846;
            loop {
                let _e6850 = phi_26133_;
                let _e6852 = phi_25977_;
                local_89 = _e6850;
                if (_e6852 < (_e6846 + (_e6845 >> bitcast<u32>(16i)))) {
                    let _e6855 = (_e6852 / 3u);
                    let _e6862 = global_23.member[(_e6855 >> bitcast<u32>(2i))][(_e6855 & 3u)];
                    let _e6868 = ((_e6862 >> bitcast<u32>(((_e6852 - (_e6855 * 3u)) * 10u))) & 1023u);
                    let _e6871 = global_18.member[_e6868];
                    let _e6873 = (_e6871.xyz - _e1293);
                    let _e6874 = dot(_e6873, _e6873);
                    let _e6876 = (_e6874 * _e6871.w);
                    let _e6879 = clamp((1f - (_e6876 * _e6876)), 0f, 1f);
                    let _e6882 = (_e6873 * inverseSqrt(max(_e6874, 0.00000001f)));
                    let _e6885 = global_20.member[_e6868];
                    let _e6888 = global_21.member[_e6868];
                    let _e6896 = clamp(((dot(-(_e6882), _e6888.xyz) * _e6885.w) + _e6888.w), 0f, 1f);
                    let _e6903 = (_e6885.xyz * ((((_e6879 * _e6879) * _e6896) * _e6896) / max(_e6874, 0.0001f)));
                    phi_26131_ = _e6903;
                    if _e1303 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6907 = global.member_21[2u];
                                let _e6908 = u32(_e6907);
                                if (_e6868 < _e6908) {
                                    let _e6912 = global.member_26[_e6868];
                                    let _e6915 = global.member_15[_e6868];
                                    let _e6924 = (_e6912.z * max((_e6915 * vec4<f32>(_e1293.x, _e1293.y, _e1293.z, 1f)).w, 0f));
                                    let _e6927 = global.member_25[0u];
                                    let _e6933 = global.member_25[1u];
                                    let _e6936 = ((_e1293 + (_e1300 * (_e6924 * _e6927))) + (_e6882 * (_e6924 * _e6933)));
                                    let _e6941 = (_e6915 * vec4<f32>(_e6936.x, _e6936.y, _e6936.z, 1f));
                                    if (_e6941.w <= 0f) {
                                        phi_26014_ = 1f;
                                        break;
                                    }
                                    let _e6946 = (_e6941.xyz / vec3(_e6941.w));
                                    let _e6948 = (_e6946.x < 0f);
                                    phi_18467_ = _e6948;
                                    if !(_e6948) {
                                        phi_18467_ = (_e6946.x > 1f);
                                    }
                                    let _e6952 = phi_18467_;
                                    phi_18474_ = _e6952;
                                    if !(_e6952) {
                                        phi_18474_ = (_e6946.y < 0f);
                                    }
                                    let _e6957 = phi_18474_;
                                    phi_18481_ = _e6957;
                                    if !(_e6957) {
                                        phi_18481_ = (_e6946.y > 1f);
                                    }
                                    let _e6962 = phi_18481_;
                                    phi_18488_ = _e6962;
                                    if !(_e6962) {
                                        phi_18488_ = (_e6946.z > 1f);
                                    }
                                    let _e6967 = phi_18488_;
                                    if _e6967 {
                                        phi_26014_ = 1f;
                                        break;
                                    }
                                    let _e6970 = _e6912.xy;
                                    let _e6972 = global.member_23;
                                    let _e6973 = _e6972.zw;
                                    let _e6976 = global.member_25[3u];
                                    let _e6978 = (_e6970 + (_e6946.xy * _e6973));
                                    let _e6980 = global.member_22;
                                    let _e6981 = _e6980.xy;
                                    let _e6982 = (_e6981 * 0.5f);
                                    let _e6983 = (_e6970 + _e6982);
                                    let _e6985 = ((_e6970 + _e6973) - _e6982);
                                    let _e6990 = vec4<f32>(_e6983.x, _e6983.y, _e6985.x, _e6985.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6994 = global.member_25[2u];
                                            let _e6995 = i32(_e6994);
                                            if (_e6995 > 0i) {
                                                let _e7000 = global.member_10[3u];
                                                let _e7008 = (fract((52.982918f * fract(dot((_e6799 + vec2((5.588238f * _e7000))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26013_ = vec2<f32>(cos(_e7008), sin(_e7008));
                                                phi_26011_ = 0f;
                                                phi_26010_ = 0f;
                                                phi_26009_ = 0i;
                                                loop {
                                                    let _e7015 = phi_26013_;
                                                    let _e7017 = phi_26011_;
                                                    let _e7019 = phi_26010_;
                                                    let _e7021 = phi_26009_;
                                                    local_69 = _e7019;
                                                    local_70 = _e7017;
                                                    if (_e7021 < _e6995) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7025 = ((f32(_e7021) + 0.5f) * (1f / f32(_e6995)));
                                                        let _e7029 = (1f - (0.5f * _e7025));
                                                        let _e7034 = clamp((_e6978 + ((_e7015 * sqrt(_e7025)) * (_e6981 * _e6976))), _e6990.xy, _e6990.zw);
                                                        let _e7039 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7034.x, _e7034.y, _e6946.z).xy, _e6946.z);
                                                        phi_26013_ = vec2<f32>(((_e7015.x * -0.7373688f) - (_e7015.y * 0.6754903f)), ((_e7015.x * 0.6754903f) + (_e7015.y * -0.7373688f)));
                                                        phi_26011_ = (_e7017 + _e7029);
                                                        phi_26010_ = (_e7019 + (_e7029 * _e7039));
                                                        phi_26009_ = (_e7021 + 1i);
                                                    }
                                                }
                                                let _e7054 = local_69;
                                                let _e7056 = local_70;
                                                phi_26012_ = (_e7054 / _e7056);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7061 = global.member_22[2u];
                                                    let _e7062 = i32(_e7061);
                                                    if (_e7062 <= 0i) {
                                                        let _e7066 = clamp(_e6978, _e6990.xy, _e6990.zw);
                                                        let _e7071 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7066.x, _e7066.y, _e6946.z).xy, _e6946.z);
                                                        phi_26008_ = _e7071;
                                                        break;
                                                    }
                                                    let _e7073 = ((_e6978 / _e6981) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7074 = floor(_e7073);
                                                    let _e7075 = (_e7073 - _e7074);
                                                    let _e7077 = (_e7062 == 1i);
                                                    if _e7077 {
                                                        let _e7078 = (_e7075 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7078);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7078);
                                                        let _e7084 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7075) / _e7084) - vec2<f32>(1f, 1f));
                                                        let _e7088 = local_3[1i];
                                                        local_4[1i] = ((_e7075 / _e7088) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7092 = (_e7075 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7092);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7092);
                                                        let _e7100 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7075 * 2f)) / _e7100) - vec2<f32>(2f, 2f));
                                                        let _e7105 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7075) / _e7105);
                                                        let _e7108 = local_3[2i];
                                                        local_4[2i] = ((_e7075 / _e7108) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7113 = select(3i, 2i, _e7077);
                                                    phi_26001_ = 0f;
                                                    phi_25998_ = 0i;
                                                    loop {
                                                        let _e7115 = phi_26001_;
                                                        let _e7117 = phi_25998_;
                                                        local_71 = _e7115;
                                                        if (_e7117 < _e7113) {
                                                            phi_26007_ = _e7115;
                                                            phi_26004_ = 0i;
                                                            loop {
                                                                let _e7120 = phi_26007_;
                                                                let _e7122 = phi_26004_;
                                                                local_87 = _e7120;
                                                                if (_e7122 < _e7113) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7126 = local_4[_e7122][0u];
                                                                    let _e7129 = local_4[_e7117][1u];
                                                                    let _e7135 = clamp((_e6981 * ((_e7074 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7126, _e7129))), _e6990.xy, _e6990.zw);
                                                                    let _e7138 = local_3[_e7122][0u];
                                                                    let _e7141 = local_3[_e7117][1u];
                                                                    let _e7147 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7135.x, _e7135.y, _e6946.z).xy, _e6946.z);
                                                                    phi_26007_ = (_e7120 + ((_e7138 * _e7141) * _e7147));
                                                                    phi_26004_ = (_e7122 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9247 = local_87;
                                                            phi_26001_ = _e9247;
                                                            phi_25998_ = (_e7117 + 1i);
                                                        }
                                                    }
                                                    let _e7153 = local_71;
                                                    phi_26008_ = (_e7153 * select(0.0069444445f, 0.0625f, _e7077));
                                                    break;
                                                }
                                            }
                                            let _e7156 = phi_26008_;
                                            phi_26012_ = _e7156;
                                            break;
                                        }
                                    }
                                    let _e7158 = phi_26012_;
                                    phi_26014_ = _e7158;
                                    break;
                                }
                                let _e7159 = (_e6868 - _e6908);
                                let _e7162 = global.member_21[3u];
                                if (_e7159 >= u32(_e7162)) {
                                    phi_26014_ = 1f;
                                    break;
                                }
                                let _e7167 = global.member_27[_e7159];
                                let _e7170 = global.member_28[_e7159];
                                let _e7172 = _e7167.xyz;
                                let _e7175 = (_e7167.w * length((_e1293 - _e7172)));
                                let _e7178 = global.member_25[0u];
                                let _e7184 = global.member_25[1u];
                                let _e7188 = (((_e1293 + (_e1300 * (_e7175 * _e7178))) + (_e6882 * (_e7175 * _e7184))) - _e7172);
                                let _e7189 = abs(_e7188);
                                let _e7192 = (_e7189.x >= _e7189.y);
                                phi_18560_ = _e7192;
                                if _e7192 {
                                    phi_18560_ = (_e7189.x >= _e7189.z);
                                }
                                let _e7196 = phi_18560_;
                                if _e7196 {
                                    phi_25980_ = select(1i, 0i, (_e7188.x > 0f));
                                    phi_25978_ = _e7189.x;
                                } else {
                                    let _e7201 = (_e7189.y >= _e7189.z);
                                    if _e7201 {
                                        phi_25981_ = select(3i, 2i, (_e7188.y > 0f));
                                    } else {
                                        phi_25981_ = select(5i, 4i, (_e7188.z > 0f));
                                    }
                                    let _e7209 = phi_25981_;
                                    phi_25980_ = _e7209;
                                    phi_25978_ = select(_e7189.z, _e7189.y, _e7201);
                                }
                                let _e7212 = phi_25980_;
                                let _e7214 = phi_25978_;
                                if (_e7214 <= 0f) {
                                    phi_26014_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7217 = local_5[_e7212];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7220 = local_6[_e7212];
                                let _e7225 = global.member_24[2u];
                                let _e7228 = (vec2<f32>(dot(_e7188, _e7217), dot(_e7188, _e7220)) / vec2((_e7214 * _e7225)));
                                let _e7232 = (_e7170.z + (_e7170.w / _e7214));
                                if (_e7232 > 1f) {
                                    phi_26014_ = 1f;
                                    break;
                                }
                                let _e7247 = global.member_24;
                                let _e7248 = _e7247.xy;
                                let _e7250 = (_e7170.xy + (vec2<f32>(f32((_e7212 - (i32(floor((f32(_e7212) / f32(3i)))) * 3i))), f32((_e7212 / 3i))) * _e7248));
                                let _e7260 = global.member_25[3u];
                                let _e7262 = (_e7250 + (vec2<f32>((0.5f + (0.5f * _e7228.x)), (0.5f - (0.5f * _e7228.y))) * _e7248));
                                let _e7264 = global.member_22;
                                let _e7265 = _e7264.xy;
                                let _e7266 = (_e7265 * 0.5f);
                                let _e7267 = (_e7250 + _e7266);
                                let _e7269 = ((_e7250 + _e7248) - _e7266);
                                let _e7274 = vec4<f32>(_e7267.x, _e7267.y, _e7269.x, _e7269.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7278 = global.member_25[2u];
                                        let _e7279 = i32(_e7278);
                                        if (_e7279 > 0i) {
                                            let _e7284 = global.member_10[3u];
                                            let _e7292 = (fract((52.982918f * fract(dot((_e6799 + vec2((5.588238f * _e7284))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25997_ = vec2<f32>(cos(_e7292), sin(_e7292));
                                            phi_25995_ = 0f;
                                            phi_25994_ = 0f;
                                            phi_25993_ = 0i;
                                            loop {
                                                let _e7299 = phi_25997_;
                                                let _e7301 = phi_25995_;
                                                let _e7303 = phi_25994_;
                                                let _e7305 = phi_25993_;
                                                local_72 = _e7303;
                                                local_73 = _e7301;
                                                if (_e7305 < _e7279) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7309 = ((f32(_e7305) + 0.5f) * (1f / f32(_e7279)));
                                                    let _e7313 = (1f - (0.5f * _e7309));
                                                    let _e7318 = clamp((_e7262 + ((_e7299 * sqrt(_e7309)) * (_e7265 * _e7260))), _e7274.xy, _e7274.zw);
                                                    let _e7323 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7318.x, _e7318.y, _e7232).xy, _e7232);
                                                    phi_25997_ = vec2<f32>(((_e7299.x * -0.7373688f) - (_e7299.y * 0.6754903f)), ((_e7299.x * 0.6754903f) + (_e7299.y * -0.7373688f)));
                                                    phi_25995_ = (_e7301 + _e7313);
                                                    phi_25994_ = (_e7303 + (_e7313 * _e7323));
                                                    phi_25993_ = (_e7305 + 1i);
                                                }
                                            }
                                            let _e7338 = local_72;
                                            let _e7340 = local_73;
                                            phi_25996_ = (_e7338 / _e7340);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7345 = global.member_22[2u];
                                                let _e7346 = i32(_e7345);
                                                if (_e7346 <= 0i) {
                                                    let _e7350 = clamp(_e7262, _e7274.xy, _e7274.zw);
                                                    let _e7355 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7350.x, _e7350.y, _e7232).xy, _e7232);
                                                    phi_25992_ = _e7355;
                                                    break;
                                                }
                                                let _e7357 = ((_e7262 / _e7265) + vec2<f32>(0.5f, 0.5f));
                                                let _e7358 = floor(_e7357);
                                                let _e7359 = (_e7357 - _e7358);
                                                let _e7361 = (_e7346 == 1i);
                                                if _e7361 {
                                                    let _e7362 = (_e7359 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7362);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7362);
                                                    let _e7368 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7359) / _e7368) - vec2<f32>(1f, 1f));
                                                    let _e7372 = local_1[1i];
                                                    local_2[1i] = ((_e7359 / _e7372) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7376 = (_e7359 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7376);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7376);
                                                    let _e7384 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7359 * 2f)) / _e7384) - vec2<f32>(2f, 2f));
                                                    let _e7389 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7359) / _e7389);
                                                    let _e7392 = local_1[2i];
                                                    local_2[2i] = ((_e7359 / _e7392) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7397 = select(3i, 2i, _e7361);
                                                phi_25985_ = 0f;
                                                phi_25982_ = 0i;
                                                loop {
                                                    let _e7399 = phi_25985_;
                                                    let _e7401 = phi_25982_;
                                                    local_74 = _e7399;
                                                    if (_e7401 < _e7397) {
                                                        phi_25991_ = _e7399;
                                                        phi_25988_ = 0i;
                                                        loop {
                                                            let _e7404 = phi_25991_;
                                                            let _e7406 = phi_25988_;
                                                            local_88 = _e7404;
                                                            if (_e7406 < _e7397) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7410 = local_2[_e7406][0u];
                                                                let _e7413 = local_2[_e7401][1u];
                                                                let _e7419 = clamp((_e7265 * ((_e7358 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7410, _e7413))), _e7274.xy, _e7274.zw);
                                                                let _e7422 = local_1[_e7406][0u];
                                                                let _e7425 = local_1[_e7401][1u];
                                                                let _e7431 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7419.x, _e7419.y, _e7232).xy, _e7232);
                                                                phi_25991_ = (_e7404 + ((_e7422 * _e7425) * _e7431));
                                                                phi_25988_ = (_e7406 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9266 = local_88;
                                                        phi_25985_ = _e9266;
                                                        phi_25982_ = (_e7401 + 1i);
                                                    }
                                                }
                                                let _e7437 = local_74;
                                                phi_25992_ = (_e7437 * select(0.0069444445f, 0.0625f, _e7361));
                                                break;
                                            }
                                        }
                                        let _e7440 = phi_25992_;
                                        phi_25996_ = _e7440;
                                        break;
                                    }
                                }
                                let _e7442 = phi_25996_;
                                phi_26014_ = _e7442;
                                break;
                            }
                        }
                        let _e7444 = phi_26014_;
                        phi_26131_ = (_e6903 * _e7444);
                    }
                    let _e7447 = phi_26131_;
                    let _e7449 = normalize((_e6882 + _e1295));
                    let _e7451 = clamp(dot(_e1285, _e6882), 0f, 1f);
                    let _e7453 = clamp(dot(_e1285, _e7449), 0f, 1f);
                    let _e7459 = (_e4345 + (_e4382 * pow((1f - clamp(dot(_e1295, _e7449), 0f, 1f)), 5f)));
                    let _e7462 = (((_e7453 * _e7453) * _e4387) + 1f);
                    local_86 = (_e6850 + (((((vec3<f32>(1f, 1f, 1f) - _e7459) * _e4343) + ((_e7459 * ((_e4385 / ((3.1415927f * _e7462) * _e7462)) * (0.5f / max(((_e7451 * _e4397) + (_e4377 * sqrt((((_e7451 * _e7451) * _e4394) + _e4385)))), 0.00001f)))) * 3.1415927f)) * _e7451) * _e7447));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9233 = local_86;
                    phi_26133_ = _e9233;
                    phi_25977_ = (_e6852 + bitcast<u32>(1i));
                }
            }
            let _e9277 = local_89;
            phi_26212_ = _e9277;
        }
        let _e7487 = phi_26212_;
        phi_26208_ = _e7487;
    }
    let _e7489 = phi_26208_;
    let _e7492 = global_10.member_1[1u];
    let _e7496 = global_10.member_5;
    let _e7498 = textureSample(global_33, global_7, _e310);
    let _e7501 = global_30;
    let _e7506 = global_32[2u];
    let _e7510 = -(length(_e1294));
    let _e7513 = global.member_7[3u];
    let _e7519 = global.member_9[3u];
    phi_26298_ = (1f - exp((_e7510 * _e7513)));
    if (_e7519 != 0f) {
        let _e7523 = (_e7519 * (_e1293 - _e1292).y);
        if (abs(_e7523) < 0.0001f) {
            phi_26295_ = (1f - (0.5f * _e7523));
        } else {
            phi_26295_ = ((1f - exp(min(-(_e7523), 60f))) / _e7523);
        }
        let _e7534 = phi_26295_;
        let _e7538 = global.member_6[1u];
        let _e7541 = global.member_6[3u];
        phi_26298_ = (1f - exp(((_e7510 * (_e7513 * exp(min((-(_e7519) * (_e7538 - _e7541)), 30f)))) * _e7534)));
    }
    let _e7552 = phi_26298_;
    let _e7554 = global.member_7;
    let _e7560 = global.member_34[2u];
    phi_26349_ = mix((mix(_e7489, _e2056, vec3(_e7492)) + (((_e7496.xyz * _e7498.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7501.yzw)) * _e7506)), _e7554.xyz, vec3(_e7552));
    if (_e7560 > 0.5f) {
        let _e7564 = global.member_29[0u];
        if (_e7564 > 0.5f) {
            let _e7567 = global.member_29;
            let _e7574 = ((_e7567.z * _e1285.x) - (_e7567.w * _e1285.z));
            let _e7578 = ((_e7567.w * _e1285.x) + (_e7567.z * _e1285.z));
            let _e7582 = (1.092548f * _e7574);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1285.y), (0.488603f * _e7578), (0.488603f * _e7574), (_e7582 * _e1285.y), ((1.092548f * _e1285.y) * _e7578), (0.315392f * (((3f * _e7578) * _e7578) - 1f)), (_e7582 * _e7578), (0.546274f * ((_e7574 * _e7574) - (_e1285.y * _e1285.y))));
            phi_26308_ = vec3<f32>(0f, 0f, 0f);
            phi_26307_ = 0i;
            loop {
                let _e7597 = phi_26308_;
                let _e7599 = phi_26307_;
                local_75 = _e7597;
                if (_e7599 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7603 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e7599, 0i)), 0i);
                    let _e7606 = local[_e7599];
                    phi_26308_ = (_e7597 + (_e7603.xyz * _e7606));
                    phi_26307_ = (_e7599 + 1i);
                }
            }
            let _e7611 = local_75;
            let _e7615 = global.member_29[1u];
            phi_26309_ = (max(_e7611, vec3<f32>(0f, 0f, 0f)) * _e7615);
        } else {
            let _e7618 = global.member_9;
            let _e7621 = global.member_8;
            let _e7630 = global.member_8[3u];
            phi_26309_ = (mix(_e7618.xyz, _e7621.xyz, vec3(((_e1285.y * 0.5f) + 0.5f))) * _e7630);
        }
        let _e7633 = phi_26309_;
        let _e7636 = global.member_34[1u];
        phi_26314_ = _e7633;
        if (_e7636 > 0.5f) {
            let _e7641 = global.member_34[0u];
            phi_26313_ = _e7633;
            phi_26312_ = 0i;
            loop {
                let _e7644 = phi_26313_;
                let _e7646 = phi_26312_;
                local_90 = _e7644;
                if (_e7646 < i32(_e7636)) {
                    let _e7649 = (8i * (i32(_e7641) + _e7646));
                    let _e7653 = global_5.member[(_e7649 + 3i)];
                    let _e7654 = bitcast<vec4<f32>>(_e7653);
                    let _e7657 = global_5.member[_e7649];
                    let _e7658 = bitcast<vec4<f32>>(_e7657);
                    let _e7662 = global_5.member[(_e7649 + 1i)];
                    let _e7663 = bitcast<vec4<f32>>(_e7662);
                    let _e7667 = global_5.member[(_e7649 + 2i)];
                    let _e7668 = bitcast<vec4<f32>>(_e7667);
                    let _e7669 = _e7658.xyz;
                    let _e7673 = _e7663.xyz;
                    let _e7677 = _e7668.xyz;
                    let _e7681 = vec3<f32>((dot(_e7669, _e1293) + _e7658.w), (dot(_e7673, _e1293) + _e7663.w), (dot(_e7677, _e1293) + _e7668.w));
                    let _e7682 = _e7654.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7686 = (_e7682 - abs(_e7681));
                            let _e7691 = min(_e7686.x, min(_e7686.y, _e7686.z));
                            if (_e7691 <= 0f) {
                                phi_26352_ = 0f;
                                break;
                            }
                            if (_e7654.w <= 0f) {
                                phi_26352_ = 1f;
                                break;
                            }
                            let _e7695 = min((_e7691 / _e7654.w), 1f);
                            phi_26352_ = ((_e7695 * _e7695) * (3f - (2f * _e7695)));
                            break;
                        }
                    }
                    let _e7701 = phi_26352_;
                    if (_e7701 <= 0f) {
                        phi_26556_ = _e7644;
                        continue;
                    }
                    let _e7706 = global_5.member[(_e7649 + 4i)];
                    let _e7708 = bitcast<vec4<f32>>(_e7706).xyz;
                    let _e7712 = global_5.member[(_e7649 + 5i)];
                    let _e7713 = bitcast<vec4<f32>>(_e7712);
                    let _e7718 = global_5.member[(_e7649 + 6i)][0u];
                    let _e7719 = bitcast<i32>(_e7718);
                    let _e7720 = dot(_e7669, _e1285);
                    let _e7721 = dot(_e7673, _e1285);
                    let _e7722 = dot(_e7677, _e1285);
                    let _e7723 = vec3<f32>(_e7720, _e7721, _e7722);
                    let _e7729 = ((_e1293 + (_e1285 * _e7713.x)) + (_e1295 * _e7713.y));
                    let _e7744 = clamp(((((vec3<f32>((dot(_e7669, _e7729) + _e7658.w), (dot(_e7673, _e7729) + _e7663.w), (dot(_e7677, _e7729) + _e7668.w)) + _e7682) / max((_e7682 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7708) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7708 - vec3<f32>(1f, 1f, 1f)));
                    let _e7745 = vec3<i32>(_e7708);
                    let _e7749 = min(vec3<i32>(_e7744), max((_e7745 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7751 = (_e7744 - vec3<f32>(_e7749));
                    let _e7752 = (0.488603f * _e7721);
                    let _e7753 = (0.488603f * _e7722);
                    let _e7754 = (0.488603f * _e7720);
                    let _e7755 = (1.092548f * _e7720);
                    let _e7756 = (_e7755 * _e7721);
                    let _e7758 = ((1.092548f * _e7721) * _e7722);
                    let _e7762 = (0.315392f * (((3f * _e7722) * _e7722) - 1f));
                    let _e7763 = (_e7755 * _e7722);
                    let _e7767 = (0.546274f * ((_e7720 * _e7720) - (_e7721 * _e7721)));
                    let _e7768 = (_e7745 - vec3<i32>(1i, 1i, 1i));
                    let _e7769 = min(_e7749, _e7768);
                    let _e7780 = (_e7719 + ((_e7769.x + (_e7745.x * (_e7769.y + (_e7745.y * _e7769.z)))) * 4i));
                    let _e7781 = (vec3<f32>(1f, 1f, 1f) - _e7751);
                    let _e7788 = ((((((vec3<f32>(_e7769) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7708) * _e7682) * 2f) - _e7682) - _e7681);
                    let _e7794 = (dot((_e7788 * inverseSqrt(max(dot(_e7788, _e7788), 0.0000000001f))), _e7723) + 1f);
                    let _e7797 = (_e7781.x * _e7781.y);
                    let _e7804 = (_e7780 + 3i);
                    let _e7808 = global_5.member[_e7804][1u];
                    let _e7813 = (((_e7797 * _e7781.z) * ((0.25f * (_e7794 * _e7794)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7808).y > 0.5f)));
                    let _e7816 = global_5.member[_e7780];
                    let _e7820 = global_5.member[(_e7780 + 1i)];
                    let _e7824 = global_5.member[(_e7780 + 2i)];
                    let _e7827 = global_5.member[_e7804];
                    let _e7829 = unpack2x16float(_e7816.x);
                    let _e7831 = unpack2x16float(_e7816.y);
                    let _e7833 = unpack2x16float(_e7816.z);
                    let _e7835 = unpack2x16float(_e7816.w);
                    let _e7837 = unpack2x16float(_e7820.x);
                    let _e7839 = unpack2x16float(_e7820.y);
                    let _e7841 = unpack2x16float(_e7820.z);
                    let _e7843 = unpack2x16float(_e7820.w);
                    let _e7845 = unpack2x16float(_e7824.x);
                    let _e7847 = unpack2x16float(_e7824.y);
                    let _e7849 = unpack2x16float(_e7824.z);
                    let _e7851 = unpack2x16float(_e7824.w);
                    let _e7853 = unpack2x16float(_e7827.x);
                    let _e7909 = ((((((((((vec3<f32>(_e7829.x, _e7829.y, _e7831.x) * 0.282095f) + (vec3<f32>(_e7831.y, _e7833.x, _e7833.y) * _e7752)) + (vec3<f32>(_e7835.x, _e7835.y, _e7837.x) * _e7753)) + (vec3<f32>(_e7837.y, _e7839.x, _e7839.y) * _e7754)) + (vec3<f32>(_e7841.x, _e7841.y, _e7843.x) * _e7756)) + (vec3<f32>(_e7843.y, _e7845.x, _e7845.y) * _e7758)) + (vec3<f32>(_e7847.x, _e7847.y, _e7849.x) * _e7762)) + (vec3<f32>(_e7849.y, _e7851.x, _e7851.y) * _e7763)) + (vec3<f32>(_e7853.x, _e7853.y, unpack2x16float(_e7827.y).x) * _e7767)) * _e7813);
                    let _e7915 = min((_e7749 + vec3<i32>(1i, 0i, 0i)), _e7768);
                    let _e7924 = (_e7719 + ((_e7915.x + (_e7745.x * (_e7915.y + (_e7745.y * _e7915.z)))) * 4i));
                    let _e7931 = ((((((vec3<f32>(_e7915) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7708) * _e7682) * 2f) - _e7682) - _e7681);
                    let _e7937 = (dot((_e7931 * inverseSqrt(max(dot(_e7931, _e7931), 0.0000000001f))), _e7723) + 1f);
                    let _e7939 = (_e7751.x * _e7781.y);
                    let _e7945 = (_e7924 + 3i);
                    let _e7949 = global_5.member[_e7945][1u];
                    let _e7954 = (((_e7939 * _e7781.z) * ((0.25f * (_e7937 * _e7937)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7949).y > 0.5f)));
                    let _e7957 = global_5.member[_e7924];
                    let _e7961 = global_5.member[(_e7924 + 1i)];
                    let _e7965 = global_5.member[(_e7924 + 2i)];
                    let _e7968 = global_5.member[_e7945];
                    let _e7970 = unpack2x16float(_e7957.x);
                    let _e7972 = unpack2x16float(_e7957.y);
                    let _e7974 = unpack2x16float(_e7957.z);
                    let _e7976 = unpack2x16float(_e7957.w);
                    let _e7978 = unpack2x16float(_e7961.x);
                    let _e7980 = unpack2x16float(_e7961.y);
                    let _e7982 = unpack2x16float(_e7961.z);
                    let _e7984 = unpack2x16float(_e7961.w);
                    let _e7986 = unpack2x16float(_e7965.x);
                    let _e7988 = unpack2x16float(_e7965.y);
                    let _e7990 = unpack2x16float(_e7965.z);
                    let _e7992 = unpack2x16float(_e7965.w);
                    let _e7994 = unpack2x16float(_e7968.x);
                    let _e8050 = ((((((((((vec3<f32>(_e7970.x, _e7970.y, _e7972.x) * 0.282095f) + (vec3<f32>(_e7972.y, _e7974.x, _e7974.y) * _e7752)) + (vec3<f32>(_e7976.x, _e7976.y, _e7978.x) * _e7753)) + (vec3<f32>(_e7978.y, _e7980.x, _e7980.y) * _e7754)) + (vec3<f32>(_e7982.x, _e7982.y, _e7984.x) * _e7756)) + (vec3<f32>(_e7984.y, _e7986.x, _e7986.y) * _e7758)) + (vec3<f32>(_e7988.x, _e7988.y, _e7990.x) * _e7762)) + (vec3<f32>(_e7990.y, _e7992.x, _e7992.y) * _e7763)) + (vec3<f32>(_e7994.x, _e7994.y, unpack2x16float(_e7968.y).x) * _e7767)) * _e7954);
                    let _e8057 = min((_e7749 + vec3<i32>(0i, 1i, 0i)), _e7768);
                    let _e8066 = (_e7719 + ((_e8057.x + (_e7745.x * (_e8057.y + (_e7745.y * _e8057.z)))) * 4i));
                    let _e8073 = ((((((vec3<f32>(_e8057) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7708) * _e7682) * 2f) - _e7682) - _e7681);
                    let _e8079 = (dot((_e8073 * inverseSqrt(max(dot(_e8073, _e8073), 0.0000000001f))), _e7723) + 1f);
                    let _e8081 = (_e7781.x * _e7751.y);
                    let _e8087 = (_e8066 + 3i);
                    let _e8091 = global_5.member[_e8087][1u];
                    let _e8096 = (((_e8081 * _e7781.z) * ((0.25f * (_e8079 * _e8079)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8091).y > 0.5f)));
                    let _e8099 = global_5.member[_e8066];
                    let _e8103 = global_5.member[(_e8066 + 1i)];
                    let _e8107 = global_5.member[(_e8066 + 2i)];
                    let _e8110 = global_5.member[_e8087];
                    let _e8112 = unpack2x16float(_e8099.x);
                    let _e8114 = unpack2x16float(_e8099.y);
                    let _e8116 = unpack2x16float(_e8099.z);
                    let _e8118 = unpack2x16float(_e8099.w);
                    let _e8120 = unpack2x16float(_e8103.x);
                    let _e8122 = unpack2x16float(_e8103.y);
                    let _e8124 = unpack2x16float(_e8103.z);
                    let _e8126 = unpack2x16float(_e8103.w);
                    let _e8128 = unpack2x16float(_e8107.x);
                    let _e8130 = unpack2x16float(_e8107.y);
                    let _e8132 = unpack2x16float(_e8107.z);
                    let _e8134 = unpack2x16float(_e8107.w);
                    let _e8136 = unpack2x16float(_e8110.x);
                    let _e8192 = ((((((((((vec3<f32>(_e8112.x, _e8112.y, _e8114.x) * 0.282095f) + (vec3<f32>(_e8114.y, _e8116.x, _e8116.y) * _e7752)) + (vec3<f32>(_e8118.x, _e8118.y, _e8120.x) * _e7753)) + (vec3<f32>(_e8120.y, _e8122.x, _e8122.y) * _e7754)) + (vec3<f32>(_e8124.x, _e8124.y, _e8126.x) * _e7756)) + (vec3<f32>(_e8126.y, _e8128.x, _e8128.y) * _e7758)) + (vec3<f32>(_e8130.x, _e8130.y, _e8132.x) * _e7762)) + (vec3<f32>(_e8132.y, _e8134.x, _e8134.y) * _e7763)) + (vec3<f32>(_e8136.x, _e8136.y, unpack2x16float(_e8110.y).x) * _e7767)) * _e8096);
                    let _e8199 = min((_e7749 + vec3<i32>(1i, 1i, 0i)), _e7768);
                    let _e8208 = (_e7719 + ((_e8199.x + (_e7745.x * (_e8199.y + (_e7745.y * _e8199.z)))) * 4i));
                    let _e8215 = ((((((vec3<f32>(_e8199) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7708) * _e7682) * 2f) - _e7682) - _e7681);
                    let _e8221 = (dot((_e8215 * inverseSqrt(max(dot(_e8215, _e8215), 0.0000000001f))), _e7723) + 1f);
                    let _e8222 = (_e7751.x * _e7751.y);
                    let _e8228 = (_e8208 + 3i);
                    let _e8232 = global_5.member[_e8228][1u];
                    let _e8237 = (((_e8222 * _e7781.z) * ((0.25f * (_e8221 * _e8221)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8232).y > 0.5f)));
                    let _e8240 = global_5.member[_e8208];
                    let _e8244 = global_5.member[(_e8208 + 1i)];
                    let _e8248 = global_5.member[(_e8208 + 2i)];
                    let _e8251 = global_5.member[_e8228];
                    let _e8253 = unpack2x16float(_e8240.x);
                    let _e8255 = unpack2x16float(_e8240.y);
                    let _e8257 = unpack2x16float(_e8240.z);
                    let _e8259 = unpack2x16float(_e8240.w);
                    let _e8261 = unpack2x16float(_e8244.x);
                    let _e8263 = unpack2x16float(_e8244.y);
                    let _e8265 = unpack2x16float(_e8244.z);
                    let _e8267 = unpack2x16float(_e8244.w);
                    let _e8269 = unpack2x16float(_e8248.x);
                    let _e8271 = unpack2x16float(_e8248.y);
                    let _e8273 = unpack2x16float(_e8248.z);
                    let _e8275 = unpack2x16float(_e8248.w);
                    let _e8277 = unpack2x16float(_e8251.x);
                    let _e8333 = ((((((((((vec3<f32>(_e8253.x, _e8253.y, _e8255.x) * 0.282095f) + (vec3<f32>(_e8255.y, _e8257.x, _e8257.y) * _e7752)) + (vec3<f32>(_e8259.x, _e8259.y, _e8261.x) * _e7753)) + (vec3<f32>(_e8261.y, _e8263.x, _e8263.y) * _e7754)) + (vec3<f32>(_e8265.x, _e8265.y, _e8267.x) * _e7756)) + (vec3<f32>(_e8267.y, _e8269.x, _e8269.y) * _e7758)) + (vec3<f32>(_e8271.x, _e8271.y, _e8273.x) * _e7762)) + (vec3<f32>(_e8273.y, _e8275.x, _e8275.y) * _e7763)) + (vec3<f32>(_e8277.x, _e8277.y, unpack2x16float(_e8251.y).x) * _e7767)) * _e8237);
                    let _e8340 = min((_e7749 + vec3<i32>(0i, 0i, 1i)), _e7768);
                    let _e8349 = (_e7719 + ((_e8340.x + (_e7745.x * (_e8340.y + (_e7745.y * _e8340.z)))) * 4i));
                    let _e8356 = ((((((vec3<f32>(_e8340) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7708) * _e7682) * 2f) - _e7682) - _e7681);
                    let _e8362 = (dot((_e8356 * inverseSqrt(max(dot(_e8356, _e8356), 0.0000000001f))), _e7723) + 1f);
                    let _e8369 = (_e8349 + 3i);
                    let _e8373 = global_5.member[_e8369][1u];
                    let _e8378 = (((_e7797 * _e7751.z) * ((0.25f * (_e8362 * _e8362)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8373).y > 0.5f)));
                    let _e8381 = global_5.member[_e8349];
                    let _e8385 = global_5.member[(_e8349 + 1i)];
                    let _e8389 = global_5.member[(_e8349 + 2i)];
                    let _e8392 = global_5.member[_e8369];
                    let _e8394 = unpack2x16float(_e8381.x);
                    let _e8396 = unpack2x16float(_e8381.y);
                    let _e8398 = unpack2x16float(_e8381.z);
                    let _e8400 = unpack2x16float(_e8381.w);
                    let _e8402 = unpack2x16float(_e8385.x);
                    let _e8404 = unpack2x16float(_e8385.y);
                    let _e8406 = unpack2x16float(_e8385.z);
                    let _e8408 = unpack2x16float(_e8385.w);
                    let _e8410 = unpack2x16float(_e8389.x);
                    let _e8412 = unpack2x16float(_e8389.y);
                    let _e8414 = unpack2x16float(_e8389.z);
                    let _e8416 = unpack2x16float(_e8389.w);
                    let _e8418 = unpack2x16float(_e8392.x);
                    let _e8474 = ((((((((((vec3<f32>(_e8394.x, _e8394.y, _e8396.x) * 0.282095f) + (vec3<f32>(_e8396.y, _e8398.x, _e8398.y) * _e7752)) + (vec3<f32>(_e8400.x, _e8400.y, _e8402.x) * _e7753)) + (vec3<f32>(_e8402.y, _e8404.x, _e8404.y) * _e7754)) + (vec3<f32>(_e8406.x, _e8406.y, _e8408.x) * _e7756)) + (vec3<f32>(_e8408.y, _e8410.x, _e8410.y) * _e7758)) + (vec3<f32>(_e8412.x, _e8412.y, _e8414.x) * _e7762)) + (vec3<f32>(_e8414.y, _e8416.x, _e8416.y) * _e7763)) + (vec3<f32>(_e8418.x, _e8418.y, unpack2x16float(_e8392.y).x) * _e7767)) * _e8378);
                    let _e8481 = min((_e7749 + vec3<i32>(1i, 0i, 1i)), _e7768);
                    let _e8490 = (_e7719 + ((_e8481.x + (_e7745.x * (_e8481.y + (_e7745.y * _e8481.z)))) * 4i));
                    let _e8497 = ((((((vec3<f32>(_e8481) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7708) * _e7682) * 2f) - _e7682) - _e7681);
                    let _e8503 = (dot((_e8497 * inverseSqrt(max(dot(_e8497, _e8497), 0.0000000001f))), _e7723) + 1f);
                    let _e8509 = (_e8490 + 3i);
                    let _e8513 = global_5.member[_e8509][1u];
                    let _e8518 = (((_e7939 * _e7751.z) * ((0.25f * (_e8503 * _e8503)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8513).y > 0.5f)));
                    let _e8521 = global_5.member[_e8490];
                    let _e8525 = global_5.member[(_e8490 + 1i)];
                    let _e8529 = global_5.member[(_e8490 + 2i)];
                    let _e8532 = global_5.member[_e8509];
                    let _e8534 = unpack2x16float(_e8521.x);
                    let _e8536 = unpack2x16float(_e8521.y);
                    let _e8538 = unpack2x16float(_e8521.z);
                    let _e8540 = unpack2x16float(_e8521.w);
                    let _e8542 = unpack2x16float(_e8525.x);
                    let _e8544 = unpack2x16float(_e8525.y);
                    let _e8546 = unpack2x16float(_e8525.z);
                    let _e8548 = unpack2x16float(_e8525.w);
                    let _e8550 = unpack2x16float(_e8529.x);
                    let _e8552 = unpack2x16float(_e8529.y);
                    let _e8554 = unpack2x16float(_e8529.z);
                    let _e8556 = unpack2x16float(_e8529.w);
                    let _e8558 = unpack2x16float(_e8532.x);
                    let _e8614 = ((((((((((vec3<f32>(_e8534.x, _e8534.y, _e8536.x) * 0.282095f) + (vec3<f32>(_e8536.y, _e8538.x, _e8538.y) * _e7752)) + (vec3<f32>(_e8540.x, _e8540.y, _e8542.x) * _e7753)) + (vec3<f32>(_e8542.y, _e8544.x, _e8544.y) * _e7754)) + (vec3<f32>(_e8546.x, _e8546.y, _e8548.x) * _e7756)) + (vec3<f32>(_e8548.y, _e8550.x, _e8550.y) * _e7758)) + (vec3<f32>(_e8552.x, _e8552.y, _e8554.x) * _e7762)) + (vec3<f32>(_e8554.y, _e8556.x, _e8556.y) * _e7763)) + (vec3<f32>(_e8558.x, _e8558.y, unpack2x16float(_e8532.y).x) * _e7767)) * _e8518);
                    let _e8621 = min((_e7749 + vec3<i32>(0i, 1i, 1i)), _e7768);
                    let _e8630 = (_e7719 + ((_e8621.x + (_e7745.x * (_e8621.y + (_e7745.y * _e8621.z)))) * 4i));
                    let _e8637 = ((((((vec3<f32>(_e8621) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7708) * _e7682) * 2f) - _e7682) - _e7681);
                    let _e8643 = (dot((_e8637 * inverseSqrt(max(dot(_e8637, _e8637), 0.0000000001f))), _e7723) + 1f);
                    let _e8649 = (_e8630 + 3i);
                    let _e8653 = global_5.member[_e8649][1u];
                    let _e8658 = (((_e8081 * _e7751.z) * ((0.25f * (_e8643 * _e8643)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8653).y > 0.5f)));
                    let _e8661 = global_5.member[_e8630];
                    let _e8665 = global_5.member[(_e8630 + 1i)];
                    let _e8669 = global_5.member[(_e8630 + 2i)];
                    let _e8672 = global_5.member[_e8649];
                    let _e8674 = unpack2x16float(_e8661.x);
                    let _e8676 = unpack2x16float(_e8661.y);
                    let _e8678 = unpack2x16float(_e8661.z);
                    let _e8680 = unpack2x16float(_e8661.w);
                    let _e8682 = unpack2x16float(_e8665.x);
                    let _e8684 = unpack2x16float(_e8665.y);
                    let _e8686 = unpack2x16float(_e8665.z);
                    let _e8688 = unpack2x16float(_e8665.w);
                    let _e8690 = unpack2x16float(_e8669.x);
                    let _e8692 = unpack2x16float(_e8669.y);
                    let _e8694 = unpack2x16float(_e8669.z);
                    let _e8696 = unpack2x16float(_e8669.w);
                    let _e8698 = unpack2x16float(_e8672.x);
                    let _e8754 = ((((((((((vec3<f32>(_e8674.x, _e8674.y, _e8676.x) * 0.282095f) + (vec3<f32>(_e8676.y, _e8678.x, _e8678.y) * _e7752)) + (vec3<f32>(_e8680.x, _e8680.y, _e8682.x) * _e7753)) + (vec3<f32>(_e8682.y, _e8684.x, _e8684.y) * _e7754)) + (vec3<f32>(_e8686.x, _e8686.y, _e8688.x) * _e7756)) + (vec3<f32>(_e8688.y, _e8690.x, _e8690.y) * _e7758)) + (vec3<f32>(_e8692.x, _e8692.y, _e8694.x) * _e7762)) + (vec3<f32>(_e8694.y, _e8696.x, _e8696.y) * _e7763)) + (vec3<f32>(_e8698.x, _e8698.y, unpack2x16float(_e8672.y).x) * _e7767)) * _e8658);
                    let _e8761 = min((_e7749 + vec3<i32>(1i, 1i, 1i)), _e7768);
                    let _e8770 = (_e7719 + ((_e8761.x + (_e7745.x * (_e8761.y + (_e7745.y * _e8761.z)))) * 4i));
                    let _e8777 = ((((((vec3<f32>(_e8761) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7708) * _e7682) * 2f) - _e7682) - _e7681);
                    let _e8783 = (dot((_e8777 * inverseSqrt(max(dot(_e8777, _e8777), 0.0000000001f))), _e7723) + 1f);
                    let _e8789 = (_e8770 + 3i);
                    let _e8793 = global_5.member[_e8789][1u];
                    let _e8798 = (((_e8222 * _e7751.z) * ((0.25f * (_e8783 * _e8783)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8793).y > 0.5f)));
                    let _e8801 = global_5.member[_e8770];
                    let _e8805 = global_5.member[(_e8770 + 1i)];
                    let _e8809 = global_5.member[(_e8770 + 2i)];
                    let _e8812 = global_5.member[_e8789];
                    let _e8814 = unpack2x16float(_e8801.x);
                    let _e8816 = unpack2x16float(_e8801.y);
                    let _e8818 = unpack2x16float(_e8801.z);
                    let _e8820 = unpack2x16float(_e8801.w);
                    let _e8822 = unpack2x16float(_e8805.x);
                    let _e8824 = unpack2x16float(_e8805.y);
                    let _e8826 = unpack2x16float(_e8805.z);
                    let _e8828 = unpack2x16float(_e8805.w);
                    let _e8830 = unpack2x16float(_e8809.x);
                    let _e8832 = unpack2x16float(_e8809.y);
                    let _e8834 = unpack2x16float(_e8809.z);
                    let _e8836 = unpack2x16float(_e8809.w);
                    let _e8838 = unpack2x16float(_e8812.x);
                    let _e8894 = ((((((((((vec3<f32>(_e8814.x, _e8814.y, _e8816.x) * 0.282095f) + (vec3<f32>(_e8816.y, _e8818.x, _e8818.y) * _e7752)) + (vec3<f32>(_e8820.x, _e8820.y, _e8822.x) * _e7753)) + (vec3<f32>(_e8822.y, _e8824.x, _e8824.y) * _e7754)) + (vec3<f32>(_e8826.x, _e8826.y, _e8828.x) * _e7756)) + (vec3<f32>(_e8828.y, _e8830.x, _e8830.y) * _e7758)) + (vec3<f32>(_e8832.x, _e8832.y, _e8834.x) * _e7762)) + (vec3<f32>(_e8834.y, _e8836.x, _e8836.y) * _e7763)) + (vec3<f32>(_e8838.x, _e8838.y, unpack2x16float(_e8812.y).x) * _e7767)) * _e8798);
                    let _e8899 = (((((((vec4<f32>(_e7909.x, _e7909.y, _e7909.z, _e7813) + vec4<f32>(_e8050.x, _e8050.y, _e8050.z, _e7954)) + vec4<f32>(_e8192.x, _e8192.y, _e8192.z, _e8096)) + vec4<f32>(_e8333.x, _e8333.y, _e8333.z, _e8237)) + vec4<f32>(_e8474.x, _e8474.y, _e8474.z, _e8378)) + vec4<f32>(_e8614.x, _e8614.y, _e8614.z, _e8518)) + vec4<f32>(_e8754.x, _e8754.y, _e8754.z, _e8658)) + vec4<f32>(_e8894.x, _e8894.y, _e8894.z, _e8798));
                    phi_26557_ = _e7644;
                    if (_e8899.w > 0.00001f) {
                        phi_26557_ = mix(_e7644, ((max(_e8899.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8899.w)) * _e7713.z), vec3(_e7701));
                    }
                    let _e8911 = phi_26557_;
                    phi_26556_ = _e8911;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8913 = phi_26556_;
                    phi_26313_ = _e8913;
                    phi_26312_ = (_e7646 + 1i);
                }
            }
            let _e9292 = local_90;
            phi_26314_ = _e9292;
        }
        let _e8916 = phi_26314_;
        phi_26349_ = (_e8916 * _e2150);
    }
    let _e8919 = phi_26349_;
    let _e8922 = global.member_33[3u];
    phi_26350_ = _e8919;
    if (_e8922 > 0.5f) {
        phi_26350_ = (_e8919 / (vec3<f32>(1f, 1f, 1f) + _e8919));
    }
    let _e8927 = phi_26350_;
    global_34 = vec4<f32>(_e8927.x, _e8927.y, _e8927.z, (((_e478 * _e481) * _e468.w) * _e489));
    let _e8932 = global_36;
    let _e8933 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8933.w <= 0f) {
                phi_26351_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_26351_ = (((_e8933.xy / vec2(_e8933.w)) - (_e8932.xy / vec2(_e8932.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8947 = phi_26351_;
    global_35 = _e8947;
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

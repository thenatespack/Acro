// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ef64c87589c4098a
// glsl-fnv1a64: e309292037e28414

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
var<private> global_27: vec4<f32>;
var<private> global_28: bool;
var<private> global_29: vec4<f32>;
@group(2) @binding(10) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
@group(2) @binding(13) 
var global_32: texture_2d<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec2<f32>;
var<private> global_35: vec4<f32>;
var<private> global_36: vec4<f32>;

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
    var phi_22643_: vec2<f32>;
    var phi_22644_: vec2<f32>;
    var phi_22645_: vec2<f32>;
    var phi_22646_: vec2<f32>;
    var phi_22647_: vec2<f32>;
    var phi_22648_: vec2<f32>;
    var phi_22649_: vec2<f32>;
    var phi_22650_: vec2<f32>;
    var phi_22651_: vec2<f32>;
    var phi_22652_: vec4<f32>;
    var phi_22653_: vec4<f32>;
    var phi_22654_: vec4<f32>;
    var phi_22825_: vec4<f32>;
    var phi_22803_: vec2<f32>;
    var phi_22776_: vec4<f32>;
    var phi_22756_: vec2<f32>;
    var phi_22731_: vec4<f32>;
    var phi_22712_: vec2<f32>;
    var phi_22693_: vec3<f32>;
    var phi_22673_: vec3<f32>;
    var phi_22655_: vec4<f32>;
    var phi_22658_: vec3<f32>;
    var phi_22656_: f32;
    var local_28: vec3<f32>;
    var phi_23454_: vec2<f32>;
    var phi_23395_: f32;
    var phi_22940_: vec3<f32>;
    var phi_22661_: vec3<f32>;
    var phi_22688_: vec3<f32>;
    var phi_23293_: vec4<f32>;
    var phi_22670_: vec3<f32>;
    var phi_22662_: vec3<f32>;
    var phi_22743_: vec2<f32>;
    var phi_22744_: vec3<f32>;
    var phi_22794_: vec3<f32>;
    var phi_22787_: vec2<f32>;
    var phi_22788_: vec3<f32>;
    var phi_22843_: vec3<f32>;
    var phi_22836_: vec2<f32>;
    var phi_22837_: vec3<f32>;
    var phi_22844_: vec3<f32>;
    var phi_22664_: vec2<f32>;
    var phi_22665_: vec3<f32>;
    var phi_22850_: vec3<f32>;
    var phi_22849_: vec3<f32>;
    var phi_22848_: vec3<f32>;
    var phi_22845_: f32;
    var phi_4312_: bool;
    var phi_23525_: vec3<f32>;
    var phi_22851_: i32;
    var phi_6959_: bool;
    var local_29: i32;
    var local_30: i32;
    var local_31: i32;
    var phi_7072_: bool;
    var phi_7079_: bool;
    var phi_7086_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var phi_22856_: f32;
    var phi_22853_: i32;
    var phi_22862_: f32;
    var phi_22859_: i32;
    var local_35: f32;
    var phi_22863_: f32;
    var phi_22864_: f32;
    var local_36: i32;
    var local_37: i32;
    var local_38: i32;
    var phi_7359_: bool;
    var phi_7366_: bool;
    var phi_7373_: bool;
    var phi_22876_: f32;
    var phi_22873_: i32;
    var phi_22882_: f32;
    var phi_22879_: i32;
    var local_39: f32;
    var phi_22883_: f32;
    var phi_22884_: f32;
    var phi_22905_: f32;
    var phi_22902_: vec3<f32>;
    var phi_22904_: f32;
    var phi_22901_: vec3<f32>;
    var phi_22907_: vec3<f32>;
    var phi_22906_: f32;
    var phi_23572_: f32;
    var phi_23506_: vec3<f32>;
    var phi_23163_: vec4<f32>;
    var phi_23237_: vec4<f32>;
    var phi_23238_: vec4<f32>;
    var phi_23239_: vec4<f32>;
    var phi_23240_: f32;
    var phi_23265_: vec4<f32>;
    var phi_23277_: vec4<f32>;
    var phi_23278_: vec4<f32>;
    var phi_23279_: vec4<f32>;
    var phi_23332_: f32;
    var phi_23674_: f32;
    var phi_24201_: vec3<f32>;
    var phi_24200_: i32;
    var local_40: vec3<f32>;
    var phi_24202_: vec3<f32>;
    var phi_24212_: vec3<f32>;
    var phi_24211_: i32;
    var local_41: vec3<f32>;
    var phi_24213_: vec3<f32>;
    var phi_24219_: vec3<f32>;
    var phi_24218_: i32;
    var phi_24632_: f32;
    var phi_24670_: vec3<f32>;
    var phi_24669_: vec3<f32>;
    var local_42: vec3<f32>;
    var phi_24229_: vec3<f32>;
    var phi_24230_: vec3<f32>;
    var phi_24226_: u32;
    var phi_11046_: bool;
    var phi_11053_: bool;
    var phi_11060_: bool;
    var phi_11067_: bool;
    var phi_24538_: f32;
    var phi_24535_: i32;
    var phi_24544_: f32;
    var phi_24541_: i32;
    var local_43: f32;
    var phi_24545_: f32;
    var phi_11137_: bool;
    var phi_24523_: i32;
    var phi_24522_: i32;
    var phi_24520_: f32;
    var phi_24527_: f32;
    var phi_24524_: i32;
    var phi_24533_: f32;
    var phi_24530_: i32;
    var local_44: f32;
    var phi_24534_: f32;
    var phi_24546_: f32;
    var phi_24597_: vec3<f32>;
    var phi_24228_: vec3<f32>;
    var phi_23362_: vec4<f32>;
    var phi_23376_: vec4<f32>;
    var phi_23377_: vec4<f32>;
    var phi_23378_: vec4<f32>;
    var phi_23515_: f32;
    var phi_23497_: f32;
    var phi_23557_: vec3<f32>;
    var phi_23556_: vec3<f32>;
    var phi_23561_: f32;
    var phi_23560_: f32;
    var phi_23688_: vec3<f32>;
    var phi_23592_: vec3<f32>;
    var phi_23591_: i32;
    var local_45: vec3<f32>;
    var phi_23595_: i32;
    var phi_23596_: i32;
    var phi_23602_: i32;
    var phi_23603_: i32;
    var phi_23646_: vec3<f32>;
    var phi_23634_: vec2<f32>;
    var phi_23610_: vec3<f32>;
    var phi_4868_: bool;
    var phi_23630_: f32;
    var phi_23629_: vec3<f32>;
    var phi_23628_: i32;
    var local_46: vec3<f32>;
    var local_47: f32;
    var phi_23631_: vec3<f32>;
    var phi_23655_: vec3<f32>;
    var phi_23695_: vec3<f32>;
    var phi_23694_: i32;
    var phi_24195_: f32;
    var phi_24640_: vec3<f32>;
    var phi_24639_: vec3<f32>;
    var phi_23696_: vec3<f32>;
    var phi_23719_: i32;
    var phi_23720_: i32;
    var phi_23726_: i32;
    var phi_23727_: i32;
    var phi_23733_: vec3<f32>;
    var phi_23815_: vec3<f32>;
    var phi_23749_: f32;
    var phi_23748_: i32;
    var phi_23750_: f32;
    var phi_23751_: vec3<f32>;
    var phi_23752_: vec3<f32>;
    var phi_23753_: i32;
    var phi_23754_: i32;
    var phi_23760_: vec2<u32>;
    var phi_23762_: vec2<u32>;
    var phi_23765_: vec2<u32>;
    var phi_23766_: vec2<u32>;
    var phi_23767_: i32;
    var phi_23768_: i32;
    var phi_23774_: vec2<u32>;
    var phi_23776_: vec2<u32>;
    var phi_23779_: vec2<u32>;
    var phi_23780_: vec2<u32>;
    var phi_24654_: vec3<f32>;
    var phi_24653_: f32;
    var local_48: f32;
    var local_49: vec3<f32>;
    var phi_4986_: bool;
    var phi_23890_: f32;
    var phi_23889_: vec3<f32>;
    var phi_23888_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_23891_: vec3<f32>;
    var phi_23925_: vec3<f32>;
    var phi_23924_: vec3<f32>;
    var phi_24161_: vec3<f32>;
    var phi_24160_: vec3<f32>;
    var phi_24026_: u32;
    var phi_17084_: bool;
    var phi_17091_: bool;
    var phi_17098_: bool;
    var phi_17105_: bool;
    var phi_24045_: f32;
    var phi_24042_: i32;
    var phi_24051_: f32;
    var phi_24048_: i32;
    var local_52: f32;
    var phi_24052_: f32;
    var phi_17175_: bool;
    var phi_24030_: i32;
    var phi_24029_: i32;
    var phi_24027_: f32;
    var phi_24034_: f32;
    var phi_24031_: i32;
    var phi_24040_: f32;
    var phi_24037_: i32;
    var local_53: f32;
    var phi_24041_: f32;
    var phi_24053_: f32;
    var phi_24158_: vec3<f32>;
    var phi_24231_: vec3<f32>;
    var phi_24227_: vec3<f32>;
    var phi_24310_: f32;
    var phi_24313_: f32;
    var phi_24323_: vec3<f32>;
    var phi_24322_: i32;
    var local_54: vec3<f32>;
    var phi_24324_: vec3<f32>;
    var phi_24328_: vec3<f32>;
    var phi_24327_: i32;
    var phi_24515_: f32;
    var phi_24684_: vec3<f32>;
    var phi_24683_: vec3<f32>;
    var phi_24329_: vec3<f32>;
    var phi_24360_: vec3<f32>;
    var phi_24361_: vec3<f32>;
    var phi_24514_: vec2<f32>;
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

    let _e276 = global_8.member_2;
    let _e278 = global_24;
    let _e282 = global_8.member_2[2u];
    let _e285 = global_8.member_3;
    let _e290 = global_8.member_3[2u];
    let _e292 = vec2<f32>((dot(_e276.xy, _e278) + _e282), (dot(_e285.xy, _e278) + _e290));
    let _e295 = global_8.member_7[0u];
    let _e296 = (_e295 > 0f);
    if _e296 {
        let _e299 = global_8.member_7[1u];
        let _e300 = global_12;
        let _e301 = global_13;
        let _e302 = global_14;
        let _e305 = global_9;
        let _e308 = normalize((transpose(mat3x3<f32>(_e300, _e301, _e302)) * normalize(_e305)));
        let _e311 = max((abs(_e308) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e312 = (_e311 * _e311);
        let _e320 = (_e312 / vec3(max(((_e312.x + _e312.y) + _e312.z), 0.00000001f)));
        let _e321 = global_11;
        let _e322 = (_e321 * _e295);
        let _e323 = dpdx(_e321);
        let _e324 = (_e323 * _e295);
        let _e325 = dpdy(_e321);
        let _e326 = (_e325 * _e295);
        let _e328 = global_8.member_7;
        let _e329 = _e328.zw;
        let _e332 = ((_e299 > 0.5f) && (_e299 < 1.5f));
        if _e332 {
            phi_22643_ = _e322.yz;
        } else {
            phi_22643_ = vec2<f32>(_e322.z, -(_e322.y));
        }
        let _e339 = phi_22643_;
        let _e340 = (_e339 + _e329);
        let _e341 = (_e299 > 1.5f);
        if _e341 {
            phi_22644_ = _e322.zx;
        } else {
            phi_22644_ = _e322.xz;
        }
        let _e345 = phi_22644_;
        let _e346 = (_e345 + _e329);
        if _e332 {
            phi_22645_ = _e322.yx;
        } else {
            phi_22645_ = vec2<f32>(_e322.x, -(_e322.y));
        }
        let _e353 = phi_22645_;
        let _e354 = (_e353 + _e329);
        if _e332 {
            phi_22646_ = _e324.yz;
        } else {
            phi_22646_ = vec2<f32>(_e324.z, -(_e324.y));
        }
        let _e361 = phi_22646_;
        if _e332 {
            phi_22647_ = _e326.yz;
        } else {
            phi_22647_ = vec2<f32>(_e326.z, -(_e326.y));
        }
        let _e368 = phi_22647_;
        let _e373 = vec4<f32>(_e361.x, _e361.y, _e368.x, _e368.y);
        if _e341 {
            phi_22648_ = _e324.zx;
        } else {
            phi_22648_ = _e324.xz;
        }
        let _e377 = phi_22648_;
        if _e341 {
            phi_22649_ = _e326.zx;
        } else {
            phi_22649_ = _e326.xz;
        }
        let _e381 = phi_22649_;
        let _e386 = vec4<f32>(_e377.x, _e377.y, _e381.x, _e381.y);
        if _e332 {
            phi_22650_ = _e324.yx;
        } else {
            phi_22650_ = vec2<f32>(_e324.x, -(_e324.y));
        }
        let _e393 = phi_22650_;
        if _e332 {
            phi_22651_ = _e326.yx;
        } else {
            phi_22651_ = vec2<f32>(_e326.x, -(_e326.y));
        }
        let _e400 = phi_22651_;
        let _e405 = vec4<f32>(_e393.x, _e393.y, _e400.x, _e400.y);
        phi_22652_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e320.x > 0f) {
            let _e410 = textureSampleGrad(global_25, global_5, _e340, _e373.xy, _e373.zw);
            phi_22652_ = (_e410 * _e320.x);
        }
        let _e413 = phi_22652_;
        phi_22653_ = _e413;
        if (_e320.y > 0f) {
            let _e418 = textureSampleGrad(global_25, global_5, _e346, _e386.xy, _e386.zw);
            phi_22653_ = (_e413 + (_e418 * _e320.y));
        }
        let _e422 = phi_22653_;
        phi_22654_ = _e422;
        if (_e320.z > 0f) {
            let _e427 = textureSampleGrad(global_25, global_5, _e354, _e405.xy, _e405.zw);
            phi_22654_ = (_e422 + (_e427 * _e320.z));
        }
        let _e431 = phi_22654_;
        phi_22825_ = _e405;
        phi_22803_ = _e354;
        phi_22776_ = _e386;
        phi_22756_ = _e346;
        phi_22731_ = _e373;
        phi_22712_ = _e340;
        phi_22693_ = _e320;
        phi_22673_ = _e308;
        phi_22655_ = _e431;
    } else {
        let _e432 = textureSample(global_25, global_5, _e292);
        phi_22825_ = vec4<f32>();
        phi_22803_ = vec2<f32>();
        phi_22776_ = vec4<f32>();
        phi_22756_ = vec2<f32>();
        phi_22731_ = vec4<f32>();
        phi_22712_ = vec2<f32>();
        phi_22693_ = vec3<f32>();
        phi_22673_ = vec3<f32>();
        phi_22655_ = _e432;
    }
    let _e434 = phi_22825_;
    let _e436 = phi_22803_;
    let _e438 = phi_22776_;
    let _e440 = phi_22756_;
    let _e442 = phi_22731_;
    let _e444 = phi_22712_;
    let _e446 = phi_22693_;
    let _e448 = phi_22673_;
    let _e450 = phi_22655_;
    let _e451 = global_26;
    let _e452 = _e451.xyz;
    let _e454 = global_8.member;
    let _e457 = _e450.xyz;
    let _e461 = global_8.member[3u];
    let _e466 = global_8.member_6[0u];
    if ((_e461 * _e450.w) < _e466) {
        discard;
    }
    let _e469 = global_26[3u];
    let _e470 = global_27;
    let _e472 = (((_e452 * _e454.xyz) * _e457) * _e470.xyz);
    let _e474 = global_27[3u];
    let _e478 = global_8.member_1[0u];
    phi_22658_ = _e472;
    if (_e478 > 0.5f) {
        let _e480 = global_17;
        let _e483 = floor((_e480.xz * vec2<f32>(0.5f, 0.5f)));
        let _e487 = abs((_e483.x + _e483.y));
        phi_22658_ = (_e472 * select(0.75f, 1f, ((_e487 - (floor((_e487 / 2f)) * 2f)) < 0.5f)));
    }
    let _e496 = phi_22658_;
    let _e499 = global_8.member_3[3u];
    phi_23454_ = vec2<f32>(0f, 0f);
    phi_23395_ = 0f;
    phi_22940_ = _e496;
    if (_e499 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e504 = global_8.member_2[3u];
                let _e506 = vec4<f32>(_e504, _e499, 0f, 0f).xyy;
                let _e508 = floor((_e506 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e510 = (_e506 - (_e508 * 65536f));
                let _e512 = floor((_e510 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e514 = (_e510 - (_e512 * 256f));
                let _e526 = (_e508.y - 128f);
                let _e533 = (floor((_e526 * 0.03125f)) * 0.33333334f);
                let _e537 = global_9;
                let _e538 = normalize(_e537);
                let _e539 = global_10;
                let _e540 = _e539.xyz;
                let _e541 = dot(_e538, _e540);
                let _e547 = ((_e541 / max(length((_e540 - (_e538 * _e541))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e514.x, _e512.x, _e508.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_55 = (vec2<f32>(_e514.y, _e512.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e547) < -2f) {
                    phi_22656_ = 0f;
                    break;
                }
                let _e550 = global_11;
                let _e551 = (_e550 * (4f * exp2(((_e526 - (floor((_e526 / 32f)) * 32f)) * 0.33333334f))));
                let _e552 = floor(_e551);
                let _e553 = (_e551 - _e552);
                let _e557 = ((_e553 * _e553) * (vec3<f32>(3f, 3f, 3f) - (_e553 * 2f)));
                let _e559 = bitcast<vec3<u32>>(vec3<i32>(_e552));
                let _e568 = ((((_e559.x * 1597334677u) ^ (_e559.y * 3812015801u)) ^ (_e559.z * 2798796415u)) * 1597334677u);
                let _e577 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(1f, 0f, 0f))));
                let _e586 = ((((_e577.x * 1597334677u) ^ (_e577.y * 3812015801u)) ^ (_e577.z * 2798796415u)) * 1597334677u);
                let _e597 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(0f, 1f, 0f))));
                let _e606 = ((((_e597.x * 1597334677u) ^ (_e597.y * 3812015801u)) ^ (_e597.z * 2798796415u)) * 1597334677u);
                let _e615 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(1f, 1f, 0f))));
                let _e624 = ((((_e615.x * 1597334677u) ^ (_e615.y * 3812015801u)) ^ (_e615.z * 2798796415u)) * 1597334677u);
                let _e636 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(0f, 0f, 1f))));
                let _e645 = ((((_e636.x * 1597334677u) ^ (_e636.y * 3812015801u)) ^ (_e636.z * 2798796415u)) * 1597334677u);
                let _e654 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(1f, 0f, 1f))));
                let _e663 = ((((_e654.x * 1597334677u) ^ (_e654.y * 3812015801u)) ^ (_e654.z * 2798796415u)) * 1597334677u);
                let _e673 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(0f, 1f, 1f))));
                let _e682 = ((((_e673.x * 1597334677u) ^ (_e673.y * 3812015801u)) ^ (_e673.z * 2798796415u)) * 1597334677u);
                let _e691 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(1f, 1f, 1f))));
                let _e700 = ((((_e691.x * 1597334677u) ^ (_e691.y * 3812015801u)) ^ (_e691.z * 2798796415u)) * 1597334677u);
                let _e713 = ((_e551 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e714 = floor(_e713);
                let _e715 = (_e713 - _e714);
                let _e719 = ((_e715 * _e715) * (vec3<f32>(3f, 3f, 3f) - (_e715 * 2f)));
                let _e721 = bitcast<vec3<u32>>(vec3<i32>(_e714));
                let _e730 = ((((_e721.x * 1597334677u) ^ (_e721.y * 3812015801u)) ^ (_e721.z * 2798796415u)) * 1597334677u);
                let _e739 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(1f, 0f, 0f))));
                let _e748 = ((((_e739.x * 1597334677u) ^ (_e739.y * 3812015801u)) ^ (_e739.z * 2798796415u)) * 1597334677u);
                let _e759 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(0f, 1f, 0f))));
                let _e768 = ((((_e759.x * 1597334677u) ^ (_e759.y * 3812015801u)) ^ (_e759.z * 2798796415u)) * 1597334677u);
                let _e777 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(1f, 1f, 0f))));
                let _e786 = ((((_e777.x * 1597334677u) ^ (_e777.y * 3812015801u)) ^ (_e777.z * 2798796415u)) * 1597334677u);
                let _e798 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(0f, 0f, 1f))));
                let _e807 = ((((_e798.x * 1597334677u) ^ (_e798.y * 3812015801u)) ^ (_e798.z * 2798796415u)) * 1597334677u);
                let _e816 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(1f, 0f, 1f))));
                let _e825 = ((((_e816.x * 1597334677u) ^ (_e816.y * 3812015801u)) ^ (_e816.z * 2798796415u)) * 1597334677u);
                let _e835 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(0f, 1f, 1f))));
                let _e844 = ((((_e835.x * 1597334677u) ^ (_e835.y * 3812015801u)) ^ (_e835.z * 2798796415u)) * 1597334677u);
                let _e853 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(1f, 1f, 1f))));
                let _e862 = ((((_e853.x * 1597334677u) ^ (_e853.y * 3812015801u)) ^ (_e853.z * 2798796415u)) * 1597334677u);
                let _e875 = mix(0.45f, 0.05f, _e533);
                phi_22656_ = smoothstep(-(_e875), _e875, ((_e547 + -24.45f) + ((((mix(mix(mix((f32(((_e568 ^ (_e568 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e586 ^ (_e586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e557.x), mix((f32(((_e606 ^ (_e606 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e624 ^ (_e624 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e557.x), _e557.y), mix(mix((f32(((_e645 ^ (_e645 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e663 ^ (_e663 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e557.x), mix((f32(((_e682 ^ (_e682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e700 ^ (_e700 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e557.x), _e557.y), _e557.z) * 0.65f) + (mix(mix(mix((f32(((_e730 ^ (_e730 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e748 ^ (_e748 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e719.x), mix((f32(((_e768 ^ (_e768 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e786 ^ (_e786 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e719.x), _e719.y), mix(mix((f32(((_e807 ^ (_e807 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e825 ^ (_e825 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e719.x), mix((f32(((_e844 ^ (_e844 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e862 ^ (_e862 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e719.x), _e719.y), _e719.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e533))));
                break;
            }
        }
        let _e884 = phi_22656_;
        let _e886 = local_28;
        let _e8333 = local_55;
        phi_23454_ = _e8333;
        phi_23395_ = _e884;
        phi_22940_ = mix(_e496, ((_e452 * _e886) * mix(vec3<f32>(1f, 1f, 1f), (_e457 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e884));
    }
    let _e894 = phi_23454_;
    let _e896 = phi_23395_;
    let _e898 = phi_22940_;
    let _e899 = global_9;
    let _e900 = normalize(_e899);
    let _e903 = global_8.member_6[3u];
    let _e904 = (_e903 < -0.5f);
    phi_23293_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_22670_ = _e448;
    phi_22662_ = _e900;
    if _e904 {
        let _e905 = textureSample(global_23, global_5, _e278);
        let _e906 = global_10;
        let _e907 = _e906.xyz;
        let _e910 = (_e907 - (_e900 * dot(_e900, _e907)));
        phi_22661_ = _e900;
        if (dot(_e910, _e910) > 0.000000000001f) {
            let _e913 = normalize(_e910);
            let _e916 = global_10[3u];
            phi_22661_ = normalize((((_e913 * ((_e905.x * 2f) - 1f)) + ((cross(_e900, _e913) * select(1f, -1f, (_e916 < 0f))) * ((_e905.y * 2f) - 1f))) + (_e900 * ((_e905.z * 2f) - 1f))));
        }
        let _e936 = phi_22661_;
        phi_22688_ = _e448;
        if _e296 {
            let _e937 = global_12;
            let _e938 = global_13;
            let _e939 = global_14;
            phi_22688_ = normalize((transpose(mat3x3<f32>(_e937, _e938, _e939)) * _e936));
        }
        let _e945 = phi_22688_;
        phi_23293_ = _e905;
        phi_22670_ = _e945;
        phi_22662_ = _e936;
    }
    let _e947 = phi_23293_;
    let _e949 = phi_22670_;
    let _e951 = phi_22662_;
    let _e954 = global_8.member_6[1u];
    let _e955 = (_e954 > 0.5f);
    if (_e955 && _e296) {
        let _e959 = global_8.member_7[1u];
        let _e962 = ((_e959 > 0.5f) && (_e959 < 1.5f));
        let _e964 = sign((_e949 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_22794_ = vec3<f32>(0f, 0f, 0f);
        if (_e446.x > 0f) {
            let _e967 = vec3(_e962);
            let _e968 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e967);
            let _e969 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e967);
            let _e971 = vec3<f32>(_e964.x, 0f, 0f);
            let _e974 = textureSampleGrad(global_15, global_5, _e444, _e442.xy, _e442.zw);
            let _e977 = global_8.member_6[2u];
            if (_e977 > 0.5f) {
                if (_e977 > 1.5f) {
                    phi_22743_ = _e974.xw;
                } else {
                    phi_22743_ = _e974.xy;
                }
                let _e983 = phi_22743_;
                let _e985 = ((_e983 * 2f) - vec2<f32>(1f, 1f));
                phi_22744_ = vec3<f32>(_e985.x, _e985.y, sqrt(clamp((1f - dot(_e985, _e985)), 0f, 1f)));
            } else {
                phi_22744_ = ((_e974.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e997 = phi_22744_;
            let _e1000 = global_8.member_4[2u];
            let _e1002 = (_e997.xy * _e1000);
            let _e1007 = vec3<f32>(_e1002.x, _e997.y, _e997.z);
            let _e1017 = (vec3<f32>(dot(_e949, _e968), dot(_e949, _e969), dot(_e949, _e971)) + vec3<f32>(0f, 0f, 1f));
            let _e1018 = (vec3<f32>(_e1007.x, _e1002.y, _e1007.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1024 = (((_e1017 * dot(_e1017, _e1018)) / vec3(_e1017.z)) - _e1018);
            phi_22794_ = ((((_e968 * _e1024.x) + (_e969 * _e1024.y)) + (_e971 * _e1024.z)) * _e446.x);
        }
        let _e1035 = phi_22794_;
        phi_22843_ = _e1035;
        if (_e446.y > 0f) {
            let _e1039 = vec3((_e959 > 1.5f));
            let _e1040 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1039);
            let _e1041 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1039);
            let _e1043 = vec3<f32>(0f, _e964.y, 0f);
            let _e1046 = textureSampleGrad(global_15, global_5, _e440, _e438.xy, _e438.zw);
            let _e1049 = global_8.member_6[2u];
            if (_e1049 > 0.5f) {
                if (_e1049 > 1.5f) {
                    phi_22787_ = _e1046.xw;
                } else {
                    phi_22787_ = _e1046.xy;
                }
                let _e1055 = phi_22787_;
                let _e1057 = ((_e1055 * 2f) - vec2<f32>(1f, 1f));
                phi_22788_ = vec3<f32>(_e1057.x, _e1057.y, sqrt(clamp((1f - dot(_e1057, _e1057)), 0f, 1f)));
            } else {
                phi_22788_ = ((_e1046.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1069 = phi_22788_;
            let _e1072 = global_8.member_4[2u];
            let _e1074 = (_e1069.xy * _e1072);
            let _e1079 = vec3<f32>(_e1074.x, _e1069.y, _e1069.z);
            let _e1089 = (vec3<f32>(dot(_e949, _e1040), dot(_e949, _e1041), dot(_e949, _e1043)) + vec3<f32>(0f, 0f, 1f));
            let _e1090 = (vec3<f32>(_e1079.x, _e1074.y, _e1079.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1096 = (((_e1089 * dot(_e1089, _e1090)) / vec3(_e1089.z)) - _e1090);
            phi_22843_ = (_e1035 + ((((_e1040 * _e1096.x) + (_e1041 * _e1096.y)) + (_e1043 * _e1096.z)) * _e446.y));
        }
        let _e1108 = phi_22843_;
        phi_22844_ = _e1108;
        if (_e446.z > 0f) {
            let _e1111 = vec3(_e962);
            let _e1112 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1111);
            let _e1113 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1111);
            let _e1115 = vec3<f32>(0f, 0f, _e964.z);
            let _e1118 = textureSampleGrad(global_15, global_5, _e436, _e434.xy, _e434.zw);
            let _e1121 = global_8.member_6[2u];
            if (_e1121 > 0.5f) {
                if (_e1121 > 1.5f) {
                    phi_22836_ = _e1118.xw;
                } else {
                    phi_22836_ = _e1118.xy;
                }
                let _e1127 = phi_22836_;
                let _e1129 = ((_e1127 * 2f) - vec2<f32>(1f, 1f));
                phi_22837_ = vec3<f32>(_e1129.x, _e1129.y, sqrt(clamp((1f - dot(_e1129, _e1129)), 0f, 1f)));
            } else {
                phi_22837_ = ((_e1118.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1141 = phi_22837_;
            let _e1144 = global_8.member_4[2u];
            let _e1146 = (_e1141.xy * _e1144);
            let _e1151 = vec3<f32>(_e1146.x, _e1141.y, _e1141.z);
            let _e1161 = (vec3<f32>(dot(_e949, _e1112), dot(_e949, _e1113), dot(_e949, _e1115)) + vec3<f32>(0f, 0f, 1f));
            let _e1162 = (vec3<f32>(_e1151.x, _e1146.y, _e1151.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1168 = (((_e1161 * dot(_e1161, _e1162)) / vec3(_e1161.z)) - _e1162);
            phi_22844_ = (_e1108 + ((((_e1112 * _e1168.x) + (_e1113 * _e1168.y)) + (_e1115 * _e1168.z)) * _e446.z));
        }
        let _e1180 = phi_22844_;
        let _e1181 = global_12;
        let _e1182 = global_13;
        let _e1183 = global_14;
        let _e1186 = cross(_e1181, _e1182);
        phi_22848_ = normalize(((mat3x3<f32>(cross(_e1182, _e1183), cross(_e1183, _e1181), _e1186) * _e1180) * select(1f, -1f, (dot(_e1186, _e1183) < 0f))));
    } else {
        phi_22849_ = _e951;
        if _e955 {
            let _e1194 = global_10;
            let _e1195 = _e1194.xyz;
            let _e1198 = (_e1195 - (_e951 * dot(_e951, _e1195)));
            phi_22850_ = _e951;
            if (dot(_e1198, _e1198) > 0.000000000001f) {
                let _e1201 = normalize(_e1198);
                let _e1204 = global_10[3u];
                let _e1208 = textureSample(global_15, global_5, _e292);
                let _e1211 = global_8.member_6[2u];
                if (_e1211 > 0.5f) {
                    if (_e1211 > 1.5f) {
                        phi_22664_ = _e1208.xw;
                    } else {
                        phi_22664_ = _e1208.xy;
                    }
                    let _e1217 = phi_22664_;
                    let _e1219 = ((_e1217 * 2f) - vec2<f32>(1f, 1f));
                    phi_22665_ = vec3<f32>(_e1219.x, _e1219.y, sqrt(clamp((1f - dot(_e1219, _e1219)), 0f, 1f)));
                } else {
                    phi_22665_ = ((_e1208.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1231 = phi_22665_;
                let _e1234 = global_8.member_4[2u];
                let _e1236 = (_e1231.xy * _e1234);
                phi_22850_ = normalize((((_e1201 * _e1236.x) + ((cross(_e951, _e1201) * select(1f, -1f, (_e1204 < 0f))) * _e1236.y)) + (_e951 * _e1231.z)));
            }
            let _e1247 = phi_22850_;
            phi_22849_ = _e1247;
        }
        let _e1249 = phi_22849_;
        phi_22848_ = _e1249;
    }
    let _e1251 = phi_22848_;
    let _e1254 = global_8.member_5[3u];
    let _e1255 = (_e1254 > 0.5f);
    if _e1255 {
        let _e1258 = global_8.member_1[2u];
        phi_22845_ = clamp(_e1258, 0f, 1f);
    } else {
        phi_22845_ = 0f;
    }
    let _e1261 = phi_22845_;
    phi_4312_ = _e1255;
    if _e1255 {
        let _e1262 = global_28;
        phi_4312_ = !(_e1262);
    }
    let _e1265 = phi_4312_;
    phi_23525_ = _e1251;
    if (_e1265 && (_e1261 <= 0f)) {
        phi_23525_ = -(_e1251);
    }
    let _e1270 = phi_23525_;
    let _e1272 = global.member_4;
    let _e1274 = normalize(_e1272.xyz);
    let _e1276 = global.member_6;
    let _e1277 = _e1276.xyz;
    let _e1278 = global_17;
    let _e1279 = (_e1277 - _e1278);
    let _e1280 = normalize(_e1279);
    let _e1282 = normalize((_e1274 + _e1280));
    let _e1283 = global_28;
    let _e1285 = (_e900 * select(-1f, 1f, _e1283));
    let _e1287 = global_29[0u];
    let _e1288 = (_e1287 > 0.5f);
    let _e1291 = global.member_5[3u];
    phi_23572_ = 1f;
    phi_23506_ = _e898;
    if ((_e1291 > 0.5f) && _e1288) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1297 = global.member_21[0u];
                let _e1298 = i32(_e1297);
                let _e1300 = global.member_20;
                let _e1305 = global.member_20[3u];
                let _e1306 = (dot(_e1300.xyz, _e1278) + _e1305);
                phi_22851_ = 0i;
                loop {
                    let _e1308 = phi_22851_;
                    local_29 = _e1308;
                    local_30 = _e1308;
                    local_31 = _e1308;
                    local_32 = _e1308;
                    local_33 = _e1308;
                    local_34 = _e1308;
                    local_36 = _e1308;
                    local_37 = _e1308;
                    local_38 = _e1308;
                    let _e1310 = (_e1308 < (_e1298 - 1i));
                    phi_6959_ = _e1310;
                    if _e1310 {
                        let _e1313 = global.member_16[_e1308];
                        phi_6959_ = (_e1306 > _e1313);
                    }
                    let _e1316 = phi_6959_;
                    if _e1316 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_22851_ = (_e1308 + 1i);
                    }
                }
                let _e1320 = local_29;
                let _e1322 = global.member_16[_e1320];
                if (_e1306 > _e1322) {
                    phi_22907_ = vec3<f32>(1f, 1f, 1f);
                    phi_22906_ = 1f;
                    break;
                }
                let _e1326 = local_30;
                let _e1328 = global.member_18[_e1326];
                let _e1330 = (_e1278 + (_e1285 * _e1328));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1334 = local_31;
                        let _e1336 = global.member_14[_e1334];
                        let _e1341 = (_e1336 * vec4<f32>(_e1330.x, _e1330.y, _e1330.z, 1f));
                        let _e1343 = (_e1341.x < 0f);
                        phi_7072_ = _e1343;
                        if !(_e1343) {
                            phi_7072_ = (_e1341.x > 1f);
                        }
                        let _e1347 = phi_7072_;
                        phi_7079_ = _e1347;
                        if !(_e1347) {
                            phi_7079_ = (_e1341.y < 0f);
                        }
                        let _e1352 = phi_7079_;
                        phi_7086_ = _e1352;
                        if !(_e1352) {
                            phi_7086_ = (_e1341.y > 1f);
                        }
                        let _e1357 = phi_7086_;
                        if _e1357 {
                            phi_22864_ = 1f;
                            break;
                        }
                        let _e1359 = local_32;
                        let _e1363 = local_33;
                        let _e1369 = global.member_23;
                        let _e1370 = _e1369.xy;
                        let _e1371 = (vec2<f32>(f32((_e1359 & 1i)), f32((_e1363 >> bitcast<u32>(1i)))) * _e1370);
                        let _e1376 = local_34;
                        let _e1378 = global.member_19[_e1376];
                        let _e1379 = (min(_e1341.z, 1f) - _e1378);
                        let _e1382 = global.member_22;
                        let _e1383 = _e1382.xy;
                        let _e1384 = (_e1383 * 0.5f);
                        let _e1386 = (_e1371 + (_e1341.xy * _e1370));
                        let _e1387 = (_e1371 + _e1384);
                        let _e1389 = ((_e1371 + _e1370) - _e1384);
                        let _e1394 = vec4<f32>(_e1387.x, _e1387.y, _e1389.x, _e1389.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1398 = global.member_22[2u];
                                let _e1399 = i32(_e1398);
                                if (_e1399 <= 0i) {
                                    let _e1403 = clamp(_e1386, _e1394.xy, _e1394.zw);
                                    let _e1408 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1403.x, _e1403.y, _e1379).xy, _e1379);
                                    phi_22863_ = _e1408;
                                    break;
                                }
                                let _e1410 = ((_e1386 / _e1383) + vec2<f32>(0.5f, 0.5f));
                                let _e1411 = floor(_e1410);
                                let _e1412 = (_e1410 - _e1411);
                                let _e1414 = (_e1399 == 1i);
                                if _e1414 {
                                    let _e1415 = (_e1412 * 2f);
                                    local_24[0i] = (vec2<f32>(3f, 3f) - _e1415);
                                    local_24[1i] = (vec2<f32>(1f, 1f) + _e1415);
                                    let _e1421 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(2f, 2f) - _e1412) / _e1421) - vec2<f32>(1f, 1f));
                                    let _e1425 = local_24[1i];
                                    local_25[1i] = ((_e1412 / _e1425) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1429 = (_e1412 * 3f);
                                    local_24[0i] = (vec2<f32>(4f, 4f) - _e1429);
                                    local_24[1i] = vec2<f32>(7f, 7f);
                                    local_24[2i] = (vec2<f32>(1f, 1f) + _e1429);
                                    let _e1437 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1412 * 2f)) / _e1437) - vec2<f32>(2f, 2f));
                                    let _e1442 = local_24[1i];
                                    local_25[1i] = ((vec2<f32>(3f, 3f) + _e1412) / _e1442);
                                    let _e1445 = local_24[2i];
                                    local_25[2i] = ((_e1412 / _e1445) + vec2<f32>(2f, 2f));
                                }
                                let _e1450 = select(3i, 2i, _e1414);
                                phi_22856_ = 0f;
                                phi_22853_ = 0i;
                                loop {
                                    let _e1452 = phi_22856_;
                                    let _e1454 = phi_22853_;
                                    local_35 = _e1452;
                                    if (_e1454 < _e1450) {
                                        phi_22862_ = _e1452;
                                        phi_22859_ = 0i;
                                        loop {
                                            let _e1457 = phi_22862_;
                                            let _e1459 = phi_22859_;
                                            local_56 = _e1457;
                                            if (_e1459 < _e1450) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1463 = local_25[_e1459][0u];
                                                let _e1466 = local_25[_e1454][1u];
                                                let _e1472 = clamp((_e1383 * ((_e1411 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1463, _e1466))), _e1394.xy, _e1394.zw);
                                                let _e1475 = local_24[_e1459][0u];
                                                let _e1478 = local_24[_e1454][1u];
                                                let _e1484 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1472.x, _e1472.y, _e1379).xy, _e1379);
                                                phi_22862_ = (_e1457 + ((_e1475 * _e1478) * _e1484));
                                                phi_22859_ = (_e1459 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e8371 = local_56;
                                        phi_22856_ = _e8371;
                                        phi_22853_ = (_e1454 + 1i);
                                    }
                                }
                                let _e1490 = local_35;
                                phi_22863_ = (_e1490 * select(0.0069444445f, 0.0625f, _e1414));
                                break;
                            }
                        }
                        let _e1493 = phi_22863_;
                        phi_22864_ = _e1493;
                        break;
                    }
                }
                let _e1495 = phi_22864_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1497 = local_36;
                let _e1499 = local_26[_e1497];
                let _e1502 = local_37;
                let _e1504 = global.member_17[_e1502];
                phi_22904_ = _e1495;
                phi_22901_ = _e1499;
                if (_e1306 > _e1504) {
                    let _e1508 = ((_e1306 - _e1504) / (_e1322 - _e1504));
                    let _e1510 = local_38;
                    let _e1511 = (_e1510 + 1i);
                    if (_e1511 < _e1298) {
                        let _e1515 = global.member_18[_e1511];
                        let _e1517 = (_e1278 + (_e1285 * _e1515));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1521 = global.member_14[_e1511];
                                let _e1526 = (_e1521 * vec4<f32>(_e1517.x, _e1517.y, _e1517.z, 1f));
                                let _e1528 = (_e1526.x < 0f);
                                phi_7359_ = _e1528;
                                if !(_e1528) {
                                    phi_7359_ = (_e1526.x > 1f);
                                }
                                let _e1532 = phi_7359_;
                                phi_7366_ = _e1532;
                                if !(_e1532) {
                                    phi_7366_ = (_e1526.y < 0f);
                                }
                                let _e1537 = phi_7366_;
                                phi_7373_ = _e1537;
                                if !(_e1537) {
                                    phi_7373_ = (_e1526.y > 1f);
                                }
                                let _e1542 = phi_7373_;
                                if _e1542 {
                                    phi_22884_ = 1f;
                                    break;
                                }
                                let _e1550 = global.member_23;
                                let _e1551 = _e1550.xy;
                                let _e1552 = (vec2<f32>(f32((_e1511 & 1i)), f32((_e1511 >> bitcast<u32>(1i)))) * _e1551);
                                let _e1557 = global.member_19[_e1511];
                                let _e1558 = (min(_e1526.z, 1f) - _e1557);
                                let _e1561 = global.member_22;
                                let _e1562 = _e1561.xy;
                                let _e1563 = (_e1562 * 0.5f);
                                let _e1565 = (_e1552 + (_e1526.xy * _e1551));
                                let _e1566 = (_e1552 + _e1563);
                                let _e1568 = ((_e1552 + _e1551) - _e1563);
                                let _e1573 = vec4<f32>(_e1566.x, _e1566.y, _e1568.x, _e1568.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1577 = global.member_22[2u];
                                        let _e1578 = i32(_e1577);
                                        if (_e1578 <= 0i) {
                                            let _e1582 = clamp(_e1565, _e1573.xy, _e1573.zw);
                                            let _e1587 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1582.x, _e1582.y, _e1558).xy, _e1558);
                                            phi_22883_ = _e1587;
                                            break;
                                        }
                                        let _e1589 = ((_e1565 / _e1562) + vec2<f32>(0.5f, 0.5f));
                                        let _e1590 = floor(_e1589);
                                        let _e1591 = (_e1589 - _e1590);
                                        let _e1593 = (_e1578 == 1i);
                                        if _e1593 {
                                            let _e1594 = (_e1591 * 2f);
                                            local_22[0i] = (vec2<f32>(3f, 3f) - _e1594);
                                            local_22[1i] = (vec2<f32>(1f, 1f) + _e1594);
                                            let _e1600 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(2f, 2f) - _e1591) / _e1600) - vec2<f32>(1f, 1f));
                                            let _e1604 = local_22[1i];
                                            local_23[1i] = ((_e1591 / _e1604) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1608 = (_e1591 * 3f);
                                            local_22[0i] = (vec2<f32>(4f, 4f) - _e1608);
                                            local_22[1i] = vec2<f32>(7f, 7f);
                                            local_22[2i] = (vec2<f32>(1f, 1f) + _e1608);
                                            let _e1616 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1591 * 2f)) / _e1616) - vec2<f32>(2f, 2f));
                                            let _e1621 = local_22[1i];
                                            local_23[1i] = ((vec2<f32>(3f, 3f) + _e1591) / _e1621);
                                            let _e1624 = local_22[2i];
                                            local_23[2i] = ((_e1591 / _e1624) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1629 = select(3i, 2i, _e1593);
                                        phi_22876_ = 0f;
                                        phi_22873_ = 0i;
                                        loop {
                                            let _e1631 = phi_22876_;
                                            let _e1633 = phi_22873_;
                                            local_39 = _e1631;
                                            if (_e1633 < _e1629) {
                                                phi_22882_ = _e1631;
                                                phi_22879_ = 0i;
                                                loop {
                                                    let _e1636 = phi_22882_;
                                                    let _e1638 = phi_22879_;
                                                    local_57 = _e1636;
                                                    if (_e1638 < _e1629) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1642 = local_23[_e1638][0u];
                                                        let _e1645 = local_23[_e1633][1u];
                                                        let _e1651 = clamp((_e1562 * ((_e1590 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1642, _e1645))), _e1573.xy, _e1573.zw);
                                                        let _e1654 = local_22[_e1638][0u];
                                                        let _e1657 = local_22[_e1633][1u];
                                                        let _e1663 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1651.x, _e1651.y, _e1558).xy, _e1558);
                                                        phi_22882_ = (_e1636 + ((_e1654 * _e1657) * _e1663));
                                                        phi_22879_ = (_e1638 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8386 = local_57;
                                                phi_22876_ = _e8386;
                                                phi_22873_ = (_e1633 + 1i);
                                            }
                                        }
                                        let _e1669 = local_39;
                                        phi_22883_ = (_e1669 * select(0.0069444445f, 0.0625f, _e1593));
                                        break;
                                    }
                                }
                                let _e1672 = phi_22883_;
                                phi_22884_ = _e1672;
                                break;
                            }
                        }
                        let _e1674 = phi_22884_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1677 = local_27[_e1511];
                        phi_22905_ = mix(_e1495, _e1674, _e1508);
                        phi_22902_ = mix(_e1499, _e1677, vec3(_e1508));
                    } else {
                        phi_22905_ = mix(_e1495, 1f, _e1508);
                        phi_22902_ = _e1499;
                    }
                    let _e1682 = phi_22905_;
                    let _e1684 = phi_22902_;
                    phi_22904_ = _e1682;
                    phi_22901_ = _e1684;
                }
                let _e1686 = phi_22904_;
                let _e1688 = phi_22901_;
                let _e1691 = global.member_22[3u];
                phi_22907_ = select(vec3<f32>(1f, 1f, 1f), _e1688, vec3((_e1691 > 0.5f)));
                phi_22906_ = _e1686;
                break;
            }
        }
        let _e1696 = phi_22907_;
        let _e1698 = phi_22906_;
        phi_23572_ = _e1698;
        phi_23506_ = (_e898 * _e1696);
    }
    let _e1701 = phi_23572_;
    let _e1703 = phi_23506_;
    let _e1705 = global.member_5;
    let _e1709 = global.member_4[3u];
    let _e1710 = (_e1705.xyz * _e1709);
    let _e1711 = (_e903 > 0.5f);
    if _e1711 {
        phi_23240_ = 1f;
    } else {
        let _e1714 = global_8.member_4[3u];
        if _e296 {
            phi_23163_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e1719 = textureSampleGrad(global_23, global_5, _e444, _e442.xy, _e442.zw);
                phi_23163_ = (_e1719 * _e446.x);
            }
            let _e1722 = phi_23163_;
            phi_23237_ = _e1722;
            if (_e446.y > 0f) {
                let _e1727 = textureSampleGrad(global_23, global_5, _e440, _e438.xy, _e438.zw);
                phi_23237_ = (_e1722 + (_e1727 * _e446.y));
            }
            let _e1731 = phi_23237_;
            phi_23238_ = _e1731;
            if (_e446.z > 0f) {
                let _e1736 = textureSampleGrad(global_23, global_5, _e436, _e434.xy, _e434.zw);
                phi_23238_ = (_e1731 + (_e1736 * _e446.z));
            }
            let _e1740 = phi_23238_;
            phi_23239_ = _e1740;
        } else {
            let _e1741 = textureSample(global_23, global_5, _e292);
            phi_23239_ = _e1741;
        }
        let _e1743 = phi_23239_;
        phi_23240_ = (1f + (_e1714 * (_e1743.x - 1f)));
    }
    let _e1749 = phi_23240_;
    phi_23332_ = _e1749;
    if _e904 {
        let _e1752 = global_8.member_4[3u];
        if _e296 {
            phi_23265_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e1757 = textureSampleGrad(global_30, global_5, _e444, _e442.xy, _e442.zw);
                phi_23265_ = (_e1757 * _e446.x);
            }
            let _e1760 = phi_23265_;
            phi_23277_ = _e1760;
            if (_e446.y > 0f) {
                let _e1765 = textureSampleGrad(global_30, global_5, _e440, _e438.xy, _e438.zw);
                phi_23277_ = (_e1760 + (_e1765 * _e446.y));
            }
            let _e1769 = phi_23277_;
            phi_23278_ = _e1769;
            if (_e446.z > 0f) {
                let _e1774 = textureSampleGrad(global_30, global_5, _e436, _e434.xy, _e434.zw);
                phi_23278_ = (_e1769 + (_e1774 * _e446.z));
            }
            let _e1778 = phi_23278_;
            phi_23279_ = _e1778;
        } else {
            let _e1779 = textureSample(global_30, global_5, _e292);
            phi_23279_ = _e1779;
        }
        let _e1781 = phi_23279_;
        phi_23332_ = ((1f + (_e1752 * (_e1781.x - 1f))) * _e947.w);
    }
    let _e1789 = phi_23332_;
    let _e1791 = global_10[3u];
    let _e1792 = abs(_e1791);
    phi_23674_ = _e1789;
    if (_e1792 > 0f) {
        phi_23674_ = (_e1789 * min(_e1792, 1f));
    }
    let _e1797 = phi_23674_;
    if !(_e1255) {
        let _e1799 = dot(_e1270, _e1274);
        let _e1806 = global_8.member_1[3u];
        let _e1810 = global_8.member_1[2u];
        let _e1817 = global.member_29[0u];
        let _e1818 = (_e1817 > 0.5f);
        if _e1818 {
            let _e1820 = global.member_29;
            let _e1827 = ((_e1820.z * _e1270.x) - (_e1820.w * _e1270.z));
            let _e1831 = ((_e1820.w * _e1270.x) + (_e1820.z * _e1270.z));
            let _e1835 = (1.092548f * _e1827);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1270.y), (0.488603f * _e1831), (0.488603f * _e1827), (_e1835 * _e1270.y), ((1.092548f * _e1270.y) * _e1831), (0.315392f * (((3f * _e1831) * _e1831) - 1f)), (_e1835 * _e1831), (0.546274f * ((_e1827 * _e1827) - (_e1270.y * _e1270.y))));
            phi_24201_ = vec3<f32>(0f, 0f, 0f);
            phi_24200_ = 0i;
            loop {
                let _e1850 = phi_24201_;
                let _e1852 = phi_24200_;
                local_40 = _e1850;
                if (_e1852 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1856 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1852, 0i)), 0i);
                    let _e1859 = local_21[_e1852];
                    phi_24201_ = (_e1850 + (_e1856.xyz * _e1859));
                    phi_24200_ = (_e1852 + 1i);
                }
            }
            let _e1864 = local_40;
            let _e1868 = global.member_29[1u];
            phi_24202_ = (max(_e1864, vec3<f32>(0f, 0f, 0f)) * _e1868);
        } else {
            let _e1871 = global.member_9;
            let _e1874 = global.member_8;
            let _e1883 = global.member_8[3u];
            phi_24202_ = (mix(_e1871.xyz, _e1874.xyz, vec3(((_e1270.y * 0.5f) + 0.5f))) * _e1883);
        }
        let _e1886 = phi_24202_;
        let _e1892 = ((_e1703 * ((_e1886 * _e1797) + ((_e1710 * max(_e1799, 0f)) * _e1701))) + ((_e1710 * ((pow(max(dot(_e1270, _e1282), 0f), _e1806) * _e1810) * step(0f, _e1799))) * _e1701));
        let _e1895 = global.member_34[1u];
        phi_24229_ = _e1892;
        if (_e1895 > 0.5f) {
            if _e1818 {
                let _e1898 = global.member_29;
                let _e1905 = ((_e1898.z * _e1270.x) - (_e1898.w * _e1270.z));
                let _e1909 = ((_e1898.w * _e1270.x) + (_e1898.z * _e1270.z));
                let _e1913 = (1.092548f * _e1905);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1270.y), (0.488603f * _e1909), (0.488603f * _e1905), (_e1913 * _e1270.y), ((1.092548f * _e1270.y) * _e1909), (0.315392f * (((3f * _e1909) * _e1909) - 1f)), (_e1913 * _e1909), (0.546274f * ((_e1905 * _e1905) - (_e1270.y * _e1270.y))));
                phi_24212_ = vec3<f32>(0f, 0f, 0f);
                phi_24211_ = 0i;
                loop {
                    let _e1928 = phi_24212_;
                    let _e1930 = phi_24211_;
                    local_41 = _e1928;
                    if (_e1930 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1934 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1930, 0i)), 0i);
                        let _e1937 = local_20[_e1930];
                        phi_24212_ = (_e1928 + (_e1934.xyz * _e1937));
                        phi_24211_ = (_e1930 + 1i);
                    }
                }
                let _e1942 = local_41;
                let _e1946 = global.member_29[1u];
                phi_24213_ = (max(_e1942, vec3<f32>(0f, 0f, 0f)) * _e1946);
            } else {
                let _e1949 = global.member_9;
                let _e1952 = global.member_8;
                let _e1961 = global.member_8[3u];
                phi_24213_ = (mix(_e1949.xyz, _e1952.xyz, vec3(((_e1270.y * 0.5f) + 0.5f))) * _e1961);
            }
            let _e1964 = phi_24213_;
            let _e1968 = global.member_34[0u];
            phi_24219_ = _e1964;
            phi_24218_ = 0i;
            loop {
                let _e1971 = phi_24219_;
                let _e1973 = phi_24218_;
                local_42 = _e1971;
                if (_e1973 < i32(_e1895)) {
                    let _e1976 = (8i * (i32(_e1968) + _e1973));
                    let _e1980 = global_3.member[(_e1976 + 3i)];
                    let _e1981 = bitcast<vec4<f32>>(_e1980);
                    let _e1984 = global_3.member[_e1976];
                    let _e1985 = bitcast<vec4<f32>>(_e1984);
                    let _e1989 = global_3.member[(_e1976 + 1i)];
                    let _e1990 = bitcast<vec4<f32>>(_e1989);
                    let _e1994 = global_3.member[(_e1976 + 2i)];
                    let _e1995 = bitcast<vec4<f32>>(_e1994);
                    let _e1996 = _e1985.xyz;
                    let _e2000 = _e1990.xyz;
                    let _e2004 = _e1995.xyz;
                    let _e2008 = vec3<f32>((dot(_e1996, _e1278) + _e1985.w), (dot(_e2000, _e1278) + _e1990.w), (dot(_e2004, _e1278) + _e1995.w));
                    let _e2009 = _e1981.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2013 = (_e2009 - abs(_e2008));
                            let _e2018 = min(_e2013.x, min(_e2013.y, _e2013.z));
                            if (_e2018 <= 0f) {
                                phi_24632_ = 0f;
                                break;
                            }
                            if (_e1981.w <= 0f) {
                                phi_24632_ = 1f;
                                break;
                            }
                            let _e2022 = min((_e2018 / _e1981.w), 1f);
                            phi_24632_ = ((_e2022 * _e2022) * (3f - (2f * _e2022)));
                            break;
                        }
                    }
                    let _e2028 = phi_24632_;
                    if (_e2028 <= 0f) {
                        phi_24669_ = _e1971;
                        continue;
                    }
                    let _e2033 = global_3.member[(_e1976 + 4i)];
                    let _e2035 = bitcast<vec4<f32>>(_e2033).xyz;
                    let _e2039 = global_3.member[(_e1976 + 5i)];
                    let _e2040 = bitcast<vec4<f32>>(_e2039);
                    let _e2045 = global_3.member[(_e1976 + 6i)][0u];
                    let _e2046 = bitcast<i32>(_e2045);
                    let _e2047 = dot(_e1996, _e1270);
                    let _e2048 = dot(_e2000, _e1270);
                    let _e2049 = dot(_e2004, _e1270);
                    let _e2050 = vec3<f32>(_e2047, _e2048, _e2049);
                    let _e2056 = ((_e1278 + (_e1270 * _e2040.x)) + (_e1280 * _e2040.y));
                    let _e2071 = clamp(((((vec3<f32>((dot(_e1996, _e2056) + _e1985.w), (dot(_e2000, _e2056) + _e1990.w), (dot(_e2004, _e2056) + _e1995.w)) + _e2009) / max((_e2009 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2035) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2035 - vec3<f32>(1f, 1f, 1f)));
                    let _e2072 = vec3<i32>(_e2035);
                    let _e2076 = min(vec3<i32>(_e2071), max((_e2072 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2078 = (_e2071 - vec3<f32>(_e2076));
                    let _e2079 = (0.488603f * _e2048);
                    let _e2080 = (0.488603f * _e2049);
                    let _e2081 = (0.488603f * _e2047);
                    let _e2082 = (1.092548f * _e2047);
                    let _e2083 = (_e2082 * _e2048);
                    let _e2085 = ((1.092548f * _e2048) * _e2049);
                    let _e2089 = (0.315392f * (((3f * _e2049) * _e2049) - 1f));
                    let _e2090 = (_e2082 * _e2049);
                    let _e2094 = (0.546274f * ((_e2047 * _e2047) - (_e2048 * _e2048)));
                    let _e2095 = (_e2072 - vec3<i32>(1i, 1i, 1i));
                    let _e2096 = min(_e2076, _e2095);
                    let _e2107 = (_e2046 + ((_e2096.x + (_e2072.x * (_e2096.y + (_e2072.y * _e2096.z)))) * 4i));
                    let _e2108 = (vec3<f32>(1f, 1f, 1f) - _e2078);
                    let _e2115 = ((((((vec3<f32>(_e2096) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2035) * _e2009) * 2f) - _e2009) - _e2008);
                    let _e2121 = (dot((_e2115 * inverseSqrt(max(dot(_e2115, _e2115), 0.0000000001f))), _e2050) + 1f);
                    let _e2124 = (_e2108.x * _e2108.y);
                    let _e2131 = (_e2107 + 3i);
                    let _e2135 = global_3.member[_e2131][1u];
                    let _e2140 = (((_e2124 * _e2108.z) * ((0.25f * (_e2121 * _e2121)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2135).y > 0.5f)));
                    let _e2143 = global_3.member[_e2107];
                    let _e2147 = global_3.member[(_e2107 + 1i)];
                    let _e2151 = global_3.member[(_e2107 + 2i)];
                    let _e2154 = global_3.member[_e2131];
                    let _e2156 = unpack2x16float(_e2143.x);
                    let _e2158 = unpack2x16float(_e2143.y);
                    let _e2160 = unpack2x16float(_e2143.z);
                    let _e2162 = unpack2x16float(_e2143.w);
                    let _e2164 = unpack2x16float(_e2147.x);
                    let _e2166 = unpack2x16float(_e2147.y);
                    let _e2168 = unpack2x16float(_e2147.z);
                    let _e2170 = unpack2x16float(_e2147.w);
                    let _e2172 = unpack2x16float(_e2151.x);
                    let _e2174 = unpack2x16float(_e2151.y);
                    let _e2176 = unpack2x16float(_e2151.z);
                    let _e2178 = unpack2x16float(_e2151.w);
                    let _e2180 = unpack2x16float(_e2154.x);
                    let _e2236 = ((((((((((vec3<f32>(_e2156.x, _e2156.y, _e2158.x) * 0.282095f) + (vec3<f32>(_e2158.y, _e2160.x, _e2160.y) * _e2079)) + (vec3<f32>(_e2162.x, _e2162.y, _e2164.x) * _e2080)) + (vec3<f32>(_e2164.y, _e2166.x, _e2166.y) * _e2081)) + (vec3<f32>(_e2168.x, _e2168.y, _e2170.x) * _e2083)) + (vec3<f32>(_e2170.y, _e2172.x, _e2172.y) * _e2085)) + (vec3<f32>(_e2174.x, _e2174.y, _e2176.x) * _e2089)) + (vec3<f32>(_e2176.y, _e2178.x, _e2178.y) * _e2090)) + (vec3<f32>(_e2180.x, _e2180.y, unpack2x16float(_e2154.y).x) * _e2094)) * _e2140);
                    let _e2242 = min((_e2076 + vec3<i32>(1i, 0i, 0i)), _e2095);
                    let _e2251 = (_e2046 + ((_e2242.x + (_e2072.x * (_e2242.y + (_e2072.y * _e2242.z)))) * 4i));
                    let _e2258 = ((((((vec3<f32>(_e2242) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2035) * _e2009) * 2f) - _e2009) - _e2008);
                    let _e2264 = (dot((_e2258 * inverseSqrt(max(dot(_e2258, _e2258), 0.0000000001f))), _e2050) + 1f);
                    let _e2266 = (_e2078.x * _e2108.y);
                    let _e2272 = (_e2251 + 3i);
                    let _e2276 = global_3.member[_e2272][1u];
                    let _e2281 = (((_e2266 * _e2108.z) * ((0.25f * (_e2264 * _e2264)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2276).y > 0.5f)));
                    let _e2284 = global_3.member[_e2251];
                    let _e2288 = global_3.member[(_e2251 + 1i)];
                    let _e2292 = global_3.member[(_e2251 + 2i)];
                    let _e2295 = global_3.member[_e2272];
                    let _e2297 = unpack2x16float(_e2284.x);
                    let _e2299 = unpack2x16float(_e2284.y);
                    let _e2301 = unpack2x16float(_e2284.z);
                    let _e2303 = unpack2x16float(_e2284.w);
                    let _e2305 = unpack2x16float(_e2288.x);
                    let _e2307 = unpack2x16float(_e2288.y);
                    let _e2309 = unpack2x16float(_e2288.z);
                    let _e2311 = unpack2x16float(_e2288.w);
                    let _e2313 = unpack2x16float(_e2292.x);
                    let _e2315 = unpack2x16float(_e2292.y);
                    let _e2317 = unpack2x16float(_e2292.z);
                    let _e2319 = unpack2x16float(_e2292.w);
                    let _e2321 = unpack2x16float(_e2295.x);
                    let _e2377 = ((((((((((vec3<f32>(_e2297.x, _e2297.y, _e2299.x) * 0.282095f) + (vec3<f32>(_e2299.y, _e2301.x, _e2301.y) * _e2079)) + (vec3<f32>(_e2303.x, _e2303.y, _e2305.x) * _e2080)) + (vec3<f32>(_e2305.y, _e2307.x, _e2307.y) * _e2081)) + (vec3<f32>(_e2309.x, _e2309.y, _e2311.x) * _e2083)) + (vec3<f32>(_e2311.y, _e2313.x, _e2313.y) * _e2085)) + (vec3<f32>(_e2315.x, _e2315.y, _e2317.x) * _e2089)) + (vec3<f32>(_e2317.y, _e2319.x, _e2319.y) * _e2090)) + (vec3<f32>(_e2321.x, _e2321.y, unpack2x16float(_e2295.y).x) * _e2094)) * _e2281);
                    let _e2384 = min((_e2076 + vec3<i32>(0i, 1i, 0i)), _e2095);
                    let _e2393 = (_e2046 + ((_e2384.x + (_e2072.x * (_e2384.y + (_e2072.y * _e2384.z)))) * 4i));
                    let _e2400 = ((((((vec3<f32>(_e2384) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2035) * _e2009) * 2f) - _e2009) - _e2008);
                    let _e2406 = (dot((_e2400 * inverseSqrt(max(dot(_e2400, _e2400), 0.0000000001f))), _e2050) + 1f);
                    let _e2408 = (_e2108.x * _e2078.y);
                    let _e2414 = (_e2393 + 3i);
                    let _e2418 = global_3.member[_e2414][1u];
                    let _e2423 = (((_e2408 * _e2108.z) * ((0.25f * (_e2406 * _e2406)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2418).y > 0.5f)));
                    let _e2426 = global_3.member[_e2393];
                    let _e2430 = global_3.member[(_e2393 + 1i)];
                    let _e2434 = global_3.member[(_e2393 + 2i)];
                    let _e2437 = global_3.member[_e2414];
                    let _e2439 = unpack2x16float(_e2426.x);
                    let _e2441 = unpack2x16float(_e2426.y);
                    let _e2443 = unpack2x16float(_e2426.z);
                    let _e2445 = unpack2x16float(_e2426.w);
                    let _e2447 = unpack2x16float(_e2430.x);
                    let _e2449 = unpack2x16float(_e2430.y);
                    let _e2451 = unpack2x16float(_e2430.z);
                    let _e2453 = unpack2x16float(_e2430.w);
                    let _e2455 = unpack2x16float(_e2434.x);
                    let _e2457 = unpack2x16float(_e2434.y);
                    let _e2459 = unpack2x16float(_e2434.z);
                    let _e2461 = unpack2x16float(_e2434.w);
                    let _e2463 = unpack2x16float(_e2437.x);
                    let _e2519 = ((((((((((vec3<f32>(_e2439.x, _e2439.y, _e2441.x) * 0.282095f) + (vec3<f32>(_e2441.y, _e2443.x, _e2443.y) * _e2079)) + (vec3<f32>(_e2445.x, _e2445.y, _e2447.x) * _e2080)) + (vec3<f32>(_e2447.y, _e2449.x, _e2449.y) * _e2081)) + (vec3<f32>(_e2451.x, _e2451.y, _e2453.x) * _e2083)) + (vec3<f32>(_e2453.y, _e2455.x, _e2455.y) * _e2085)) + (vec3<f32>(_e2457.x, _e2457.y, _e2459.x) * _e2089)) + (vec3<f32>(_e2459.y, _e2461.x, _e2461.y) * _e2090)) + (vec3<f32>(_e2463.x, _e2463.y, unpack2x16float(_e2437.y).x) * _e2094)) * _e2423);
                    let _e2526 = min((_e2076 + vec3<i32>(1i, 1i, 0i)), _e2095);
                    let _e2535 = (_e2046 + ((_e2526.x + (_e2072.x * (_e2526.y + (_e2072.y * _e2526.z)))) * 4i));
                    let _e2542 = ((((((vec3<f32>(_e2526) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2035) * _e2009) * 2f) - _e2009) - _e2008);
                    let _e2548 = (dot((_e2542 * inverseSqrt(max(dot(_e2542, _e2542), 0.0000000001f))), _e2050) + 1f);
                    let _e2549 = (_e2078.x * _e2078.y);
                    let _e2555 = (_e2535 + 3i);
                    let _e2559 = global_3.member[_e2555][1u];
                    let _e2564 = (((_e2549 * _e2108.z) * ((0.25f * (_e2548 * _e2548)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2559).y > 0.5f)));
                    let _e2567 = global_3.member[_e2535];
                    let _e2571 = global_3.member[(_e2535 + 1i)];
                    let _e2575 = global_3.member[(_e2535 + 2i)];
                    let _e2578 = global_3.member[_e2555];
                    let _e2580 = unpack2x16float(_e2567.x);
                    let _e2582 = unpack2x16float(_e2567.y);
                    let _e2584 = unpack2x16float(_e2567.z);
                    let _e2586 = unpack2x16float(_e2567.w);
                    let _e2588 = unpack2x16float(_e2571.x);
                    let _e2590 = unpack2x16float(_e2571.y);
                    let _e2592 = unpack2x16float(_e2571.z);
                    let _e2594 = unpack2x16float(_e2571.w);
                    let _e2596 = unpack2x16float(_e2575.x);
                    let _e2598 = unpack2x16float(_e2575.y);
                    let _e2600 = unpack2x16float(_e2575.z);
                    let _e2602 = unpack2x16float(_e2575.w);
                    let _e2604 = unpack2x16float(_e2578.x);
                    let _e2660 = ((((((((((vec3<f32>(_e2580.x, _e2580.y, _e2582.x) * 0.282095f) + (vec3<f32>(_e2582.y, _e2584.x, _e2584.y) * _e2079)) + (vec3<f32>(_e2586.x, _e2586.y, _e2588.x) * _e2080)) + (vec3<f32>(_e2588.y, _e2590.x, _e2590.y) * _e2081)) + (vec3<f32>(_e2592.x, _e2592.y, _e2594.x) * _e2083)) + (vec3<f32>(_e2594.y, _e2596.x, _e2596.y) * _e2085)) + (vec3<f32>(_e2598.x, _e2598.y, _e2600.x) * _e2089)) + (vec3<f32>(_e2600.y, _e2602.x, _e2602.y) * _e2090)) + (vec3<f32>(_e2604.x, _e2604.y, unpack2x16float(_e2578.y).x) * _e2094)) * _e2564);
                    let _e2667 = min((_e2076 + vec3<i32>(0i, 0i, 1i)), _e2095);
                    let _e2676 = (_e2046 + ((_e2667.x + (_e2072.x * (_e2667.y + (_e2072.y * _e2667.z)))) * 4i));
                    let _e2683 = ((((((vec3<f32>(_e2667) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2035) * _e2009) * 2f) - _e2009) - _e2008);
                    let _e2689 = (dot((_e2683 * inverseSqrt(max(dot(_e2683, _e2683), 0.0000000001f))), _e2050) + 1f);
                    let _e2696 = (_e2676 + 3i);
                    let _e2700 = global_3.member[_e2696][1u];
                    let _e2705 = (((_e2124 * _e2078.z) * ((0.25f * (_e2689 * _e2689)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2700).y > 0.5f)));
                    let _e2708 = global_3.member[_e2676];
                    let _e2712 = global_3.member[(_e2676 + 1i)];
                    let _e2716 = global_3.member[(_e2676 + 2i)];
                    let _e2719 = global_3.member[_e2696];
                    let _e2721 = unpack2x16float(_e2708.x);
                    let _e2723 = unpack2x16float(_e2708.y);
                    let _e2725 = unpack2x16float(_e2708.z);
                    let _e2727 = unpack2x16float(_e2708.w);
                    let _e2729 = unpack2x16float(_e2712.x);
                    let _e2731 = unpack2x16float(_e2712.y);
                    let _e2733 = unpack2x16float(_e2712.z);
                    let _e2735 = unpack2x16float(_e2712.w);
                    let _e2737 = unpack2x16float(_e2716.x);
                    let _e2739 = unpack2x16float(_e2716.y);
                    let _e2741 = unpack2x16float(_e2716.z);
                    let _e2743 = unpack2x16float(_e2716.w);
                    let _e2745 = unpack2x16float(_e2719.x);
                    let _e2801 = ((((((((((vec3<f32>(_e2721.x, _e2721.y, _e2723.x) * 0.282095f) + (vec3<f32>(_e2723.y, _e2725.x, _e2725.y) * _e2079)) + (vec3<f32>(_e2727.x, _e2727.y, _e2729.x) * _e2080)) + (vec3<f32>(_e2729.y, _e2731.x, _e2731.y) * _e2081)) + (vec3<f32>(_e2733.x, _e2733.y, _e2735.x) * _e2083)) + (vec3<f32>(_e2735.y, _e2737.x, _e2737.y) * _e2085)) + (vec3<f32>(_e2739.x, _e2739.y, _e2741.x) * _e2089)) + (vec3<f32>(_e2741.y, _e2743.x, _e2743.y) * _e2090)) + (vec3<f32>(_e2745.x, _e2745.y, unpack2x16float(_e2719.y).x) * _e2094)) * _e2705);
                    let _e2808 = min((_e2076 + vec3<i32>(1i, 0i, 1i)), _e2095);
                    let _e2817 = (_e2046 + ((_e2808.x + (_e2072.x * (_e2808.y + (_e2072.y * _e2808.z)))) * 4i));
                    let _e2824 = ((((((vec3<f32>(_e2808) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2035) * _e2009) * 2f) - _e2009) - _e2008);
                    let _e2830 = (dot((_e2824 * inverseSqrt(max(dot(_e2824, _e2824), 0.0000000001f))), _e2050) + 1f);
                    let _e2836 = (_e2817 + 3i);
                    let _e2840 = global_3.member[_e2836][1u];
                    let _e2845 = (((_e2266 * _e2078.z) * ((0.25f * (_e2830 * _e2830)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2840).y > 0.5f)));
                    let _e2848 = global_3.member[_e2817];
                    let _e2852 = global_3.member[(_e2817 + 1i)];
                    let _e2856 = global_3.member[(_e2817 + 2i)];
                    let _e2859 = global_3.member[_e2836];
                    let _e2861 = unpack2x16float(_e2848.x);
                    let _e2863 = unpack2x16float(_e2848.y);
                    let _e2865 = unpack2x16float(_e2848.z);
                    let _e2867 = unpack2x16float(_e2848.w);
                    let _e2869 = unpack2x16float(_e2852.x);
                    let _e2871 = unpack2x16float(_e2852.y);
                    let _e2873 = unpack2x16float(_e2852.z);
                    let _e2875 = unpack2x16float(_e2852.w);
                    let _e2877 = unpack2x16float(_e2856.x);
                    let _e2879 = unpack2x16float(_e2856.y);
                    let _e2881 = unpack2x16float(_e2856.z);
                    let _e2883 = unpack2x16float(_e2856.w);
                    let _e2885 = unpack2x16float(_e2859.x);
                    let _e2941 = ((((((((((vec3<f32>(_e2861.x, _e2861.y, _e2863.x) * 0.282095f) + (vec3<f32>(_e2863.y, _e2865.x, _e2865.y) * _e2079)) + (vec3<f32>(_e2867.x, _e2867.y, _e2869.x) * _e2080)) + (vec3<f32>(_e2869.y, _e2871.x, _e2871.y) * _e2081)) + (vec3<f32>(_e2873.x, _e2873.y, _e2875.x) * _e2083)) + (vec3<f32>(_e2875.y, _e2877.x, _e2877.y) * _e2085)) + (vec3<f32>(_e2879.x, _e2879.y, _e2881.x) * _e2089)) + (vec3<f32>(_e2881.y, _e2883.x, _e2883.y) * _e2090)) + (vec3<f32>(_e2885.x, _e2885.y, unpack2x16float(_e2859.y).x) * _e2094)) * _e2845);
                    let _e2948 = min((_e2076 + vec3<i32>(0i, 1i, 1i)), _e2095);
                    let _e2957 = (_e2046 + ((_e2948.x + (_e2072.x * (_e2948.y + (_e2072.y * _e2948.z)))) * 4i));
                    let _e2964 = ((((((vec3<f32>(_e2948) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2035) * _e2009) * 2f) - _e2009) - _e2008);
                    let _e2970 = (dot((_e2964 * inverseSqrt(max(dot(_e2964, _e2964), 0.0000000001f))), _e2050) + 1f);
                    let _e2976 = (_e2957 + 3i);
                    let _e2980 = global_3.member[_e2976][1u];
                    let _e2985 = (((_e2408 * _e2078.z) * ((0.25f * (_e2970 * _e2970)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2980).y > 0.5f)));
                    let _e2988 = global_3.member[_e2957];
                    let _e2992 = global_3.member[(_e2957 + 1i)];
                    let _e2996 = global_3.member[(_e2957 + 2i)];
                    let _e2999 = global_3.member[_e2976];
                    let _e3001 = unpack2x16float(_e2988.x);
                    let _e3003 = unpack2x16float(_e2988.y);
                    let _e3005 = unpack2x16float(_e2988.z);
                    let _e3007 = unpack2x16float(_e2988.w);
                    let _e3009 = unpack2x16float(_e2992.x);
                    let _e3011 = unpack2x16float(_e2992.y);
                    let _e3013 = unpack2x16float(_e2992.z);
                    let _e3015 = unpack2x16float(_e2992.w);
                    let _e3017 = unpack2x16float(_e2996.x);
                    let _e3019 = unpack2x16float(_e2996.y);
                    let _e3021 = unpack2x16float(_e2996.z);
                    let _e3023 = unpack2x16float(_e2996.w);
                    let _e3025 = unpack2x16float(_e2999.x);
                    let _e3081 = ((((((((((vec3<f32>(_e3001.x, _e3001.y, _e3003.x) * 0.282095f) + (vec3<f32>(_e3003.y, _e3005.x, _e3005.y) * _e2079)) + (vec3<f32>(_e3007.x, _e3007.y, _e3009.x) * _e2080)) + (vec3<f32>(_e3009.y, _e3011.x, _e3011.y) * _e2081)) + (vec3<f32>(_e3013.x, _e3013.y, _e3015.x) * _e2083)) + (vec3<f32>(_e3015.y, _e3017.x, _e3017.y) * _e2085)) + (vec3<f32>(_e3019.x, _e3019.y, _e3021.x) * _e2089)) + (vec3<f32>(_e3021.y, _e3023.x, _e3023.y) * _e2090)) + (vec3<f32>(_e3025.x, _e3025.y, unpack2x16float(_e2999.y).x) * _e2094)) * _e2985);
                    let _e3088 = min((_e2076 + vec3<i32>(1i, 1i, 1i)), _e2095);
                    let _e3097 = (_e2046 + ((_e3088.x + (_e2072.x * (_e3088.y + (_e2072.y * _e3088.z)))) * 4i));
                    let _e3104 = ((((((vec3<f32>(_e3088) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2035) * _e2009) * 2f) - _e2009) - _e2008);
                    let _e3110 = (dot((_e3104 * inverseSqrt(max(dot(_e3104, _e3104), 0.0000000001f))), _e2050) + 1f);
                    let _e3116 = (_e3097 + 3i);
                    let _e3120 = global_3.member[_e3116][1u];
                    let _e3125 = (((_e2549 * _e2078.z) * ((0.25f * (_e3110 * _e3110)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3120).y > 0.5f)));
                    let _e3128 = global_3.member[_e3097];
                    let _e3132 = global_3.member[(_e3097 + 1i)];
                    let _e3136 = global_3.member[(_e3097 + 2i)];
                    let _e3139 = global_3.member[_e3116];
                    let _e3141 = unpack2x16float(_e3128.x);
                    let _e3143 = unpack2x16float(_e3128.y);
                    let _e3145 = unpack2x16float(_e3128.z);
                    let _e3147 = unpack2x16float(_e3128.w);
                    let _e3149 = unpack2x16float(_e3132.x);
                    let _e3151 = unpack2x16float(_e3132.y);
                    let _e3153 = unpack2x16float(_e3132.z);
                    let _e3155 = unpack2x16float(_e3132.w);
                    let _e3157 = unpack2x16float(_e3136.x);
                    let _e3159 = unpack2x16float(_e3136.y);
                    let _e3161 = unpack2x16float(_e3136.z);
                    let _e3163 = unpack2x16float(_e3136.w);
                    let _e3165 = unpack2x16float(_e3139.x);
                    let _e3221 = ((((((((((vec3<f32>(_e3141.x, _e3141.y, _e3143.x) * 0.282095f) + (vec3<f32>(_e3143.y, _e3145.x, _e3145.y) * _e2079)) + (vec3<f32>(_e3147.x, _e3147.y, _e3149.x) * _e2080)) + (vec3<f32>(_e3149.y, _e3151.x, _e3151.y) * _e2081)) + (vec3<f32>(_e3153.x, _e3153.y, _e3155.x) * _e2083)) + (vec3<f32>(_e3155.y, _e3157.x, _e3157.y) * _e2085)) + (vec3<f32>(_e3159.x, _e3159.y, _e3161.x) * _e2089)) + (vec3<f32>(_e3161.y, _e3163.x, _e3163.y) * _e2090)) + (vec3<f32>(_e3165.x, _e3165.y, unpack2x16float(_e3139.y).x) * _e2094)) * _e3125);
                    let _e3226 = (((((((vec4<f32>(_e2236.x, _e2236.y, _e2236.z, _e2140) + vec4<f32>(_e2377.x, _e2377.y, _e2377.z, _e2281)) + vec4<f32>(_e2519.x, _e2519.y, _e2519.z, _e2423)) + vec4<f32>(_e2660.x, _e2660.y, _e2660.z, _e2564)) + vec4<f32>(_e2801.x, _e2801.y, _e2801.z, _e2705)) + vec4<f32>(_e2941.x, _e2941.y, _e2941.z, _e2845)) + vec4<f32>(_e3081.x, _e3081.y, _e3081.z, _e2985)) + vec4<f32>(_e3221.x, _e3221.y, _e3221.z, _e3125));
                    phi_24670_ = _e1971;
                    if (_e3226.w > 0.00001f) {
                        phi_24670_ = mix(_e1971, ((max(_e3226.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3226.w)) * _e2040.z), vec3(_e2028));
                    }
                    let _e3238 = phi_24670_;
                    phi_24669_ = _e3238;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3240 = phi_24669_;
                    phi_24219_ = _e3240;
                    phi_24218_ = (_e1973 + 1i);
                }
            }
            let _e3243 = local_42;
            phi_24229_ = (_e1892 + ((_e1703 * (_e3243 - _e1964)) * _e1797));
        }
        let _e3249 = phi_24229_;
        let _e3252 = global.member_13[3u];
        phi_24228_ = _e3249;
        if (_e3252 > 0.5f) {
            let _e3255 = global.member_11;
            let _e3260 = global.member_11[3u];
            let _e3262 = global_20;
            let _e3265 = global.member_12;
            let _e3270 = global.member_13;
            let _e3273 = clamp(floor((_e3262.xy * _e3265.xy)), vec2<f32>(0f, 0f), (_e3270.xy - vec2<f32>(1f, 1f)));
            let _e3278 = global.member_12[2u];
            let _e3282 = global.member_12[3u];
            let _e3287 = global.member_13[2u];
            let _e3292 = global.member_13[1u];
            let _e3298 = global.member_13[0u];
            let _e3302 = u32(((((clamp(floor(((log2(max((dot(_e3255.xyz, _e1278) + _e3260), 0.000001f)) * _e3278) + _e3282)), 0f, (_e3287 - 1f)) * _e3292) + _e3273.y) * _e3298) + _e3273.x));
            let _e3309 = global_21.member[(_e3302 >> bitcast<u32>(2i))][(_e3302 & 3u)];
            let _e3310 = (_e3309 & 65535u);
            phi_24230_ = _e3249;
            phi_24226_ = _e3310;
            loop {
                let _e3314 = phi_24230_;
                let _e3316 = phi_24226_;
                local_61 = _e3314;
                if (_e3316 < (_e3310 + (_e3309 >> bitcast<u32>(16i)))) {
                    let _e3319 = (_e3316 / 3u);
                    let _e3326 = global_22.member[(_e3319 >> bitcast<u32>(2i))][(_e3319 & 3u)];
                    let _e3332 = ((_e3326 >> bitcast<u32>(((_e3316 - (_e3319 * 3u)) * 10u))) & 1023u);
                    let _e3335 = global_16.member[_e3332];
                    let _e3337 = (_e3335.xyz - _e1278);
                    let _e3338 = dot(_e3337, _e3337);
                    let _e3340 = (_e3338 * _e3335.w);
                    let _e3343 = clamp((1f - (_e3340 * _e3340)), 0f, 1f);
                    let _e3346 = (_e3337 * inverseSqrt(max(_e3338, 0.00000001f)));
                    let _e3349 = global_18.member[_e3332];
                    let _e3352 = global_19.member[_e3332];
                    let _e3360 = clamp(((dot(-(_e3346), _e3352.xyz) * _e3349.w) + _e3352.w), 0f, 1f);
                    let _e3367 = (_e3349.xyz * ((((_e3343 * _e3343) * _e3360) * _e3360) / max(_e3338, 0.0001f)));
                    phi_24597_ = _e3367;
                    if _e1288 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3371 = global.member_21[2u];
                                let _e3372 = u32(_e3371);
                                if (_e3332 < _e3372) {
                                    let _e3376 = global.member_26[_e3332];
                                    let _e3379 = global.member_15[_e3332];
                                    let _e3388 = (_e3376.z * max((_e3379 * vec4<f32>(_e1278.x, _e1278.y, _e1278.z, 1f)).w, 0f));
                                    let _e3391 = global.member_25[0u];
                                    let _e3397 = global.member_25[1u];
                                    let _e3400 = ((_e1278 + (_e1285 * (_e3388 * _e3391))) + (_e3346 * (_e3388 * _e3397)));
                                    let _e3405 = (_e3379 * vec4<f32>(_e3400.x, _e3400.y, _e3400.z, 1f));
                                    if (_e3405.w <= 0f) {
                                        phi_24546_ = 1f;
                                        break;
                                    }
                                    let _e3410 = (_e3405.xyz / vec3(_e3405.w));
                                    let _e3412 = (_e3410.x < 0f);
                                    phi_11046_ = _e3412;
                                    if !(_e3412) {
                                        phi_11046_ = (_e3410.x > 1f);
                                    }
                                    let _e3416 = phi_11046_;
                                    phi_11053_ = _e3416;
                                    if !(_e3416) {
                                        phi_11053_ = (_e3410.y < 0f);
                                    }
                                    let _e3421 = phi_11053_;
                                    phi_11060_ = _e3421;
                                    if !(_e3421) {
                                        phi_11060_ = (_e3410.y > 1f);
                                    }
                                    let _e3426 = phi_11060_;
                                    phi_11067_ = _e3426;
                                    if !(_e3426) {
                                        phi_11067_ = (_e3410.z > 1f);
                                    }
                                    let _e3431 = phi_11067_;
                                    if _e3431 {
                                        phi_24546_ = 1f;
                                        break;
                                    }
                                    let _e3434 = _e3376.xy;
                                    let _e3436 = global.member_23;
                                    let _e3437 = _e3436.zw;
                                    let _e3439 = global.member_22;
                                    let _e3440 = _e3439.xy;
                                    let _e3441 = (_e3440 * 0.5f);
                                    let _e3443 = (_e3434 + (_e3410.xy * _e3437));
                                    let _e3444 = (_e3434 + _e3441);
                                    let _e3446 = ((_e3434 + _e3437) - _e3441);
                                    let _e3451 = vec4<f32>(_e3444.x, _e3444.y, _e3446.x, _e3446.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3455 = global.member_22[2u];
                                            let _e3456 = i32(_e3455);
                                            if (_e3456 <= 0i) {
                                                let _e3460 = clamp(_e3443, _e3451.xy, _e3451.zw);
                                                let _e3465 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3460.x, _e3460.y, _e3410.z).xy, _e3410.z);
                                                phi_24545_ = _e3465;
                                                break;
                                            }
                                            let _e3467 = ((_e3443 / _e3440) + vec2<f32>(0.5f, 0.5f));
                                            let _e3468 = floor(_e3467);
                                            let _e3469 = (_e3467 - _e3468);
                                            let _e3471 = (_e3456 == 1i);
                                            if _e3471 {
                                                let _e3472 = (_e3469 * 2f);
                                                local_16[0i] = (vec2<f32>(3f, 3f) - _e3472);
                                                local_16[1i] = (vec2<f32>(1f, 1f) + _e3472);
                                                let _e3478 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(2f, 2f) - _e3469) / _e3478) - vec2<f32>(1f, 1f));
                                                let _e3482 = local_16[1i];
                                                local_17[1i] = ((_e3469 / _e3482) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3486 = (_e3469 * 3f);
                                                local_16[0i] = (vec2<f32>(4f, 4f) - _e3486);
                                                local_16[1i] = vec2<f32>(7f, 7f);
                                                local_16[2i] = (vec2<f32>(1f, 1f) + _e3486);
                                                let _e3494 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3469 * 2f)) / _e3494) - vec2<f32>(2f, 2f));
                                                let _e3499 = local_16[1i];
                                                local_17[1i] = ((vec2<f32>(3f, 3f) + _e3469) / _e3499);
                                                let _e3502 = local_16[2i];
                                                local_17[2i] = ((_e3469 / _e3502) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3507 = select(3i, 2i, _e3471);
                                            phi_24538_ = 0f;
                                            phi_24535_ = 0i;
                                            loop {
                                                let _e3509 = phi_24538_;
                                                let _e3511 = phi_24535_;
                                                local_43 = _e3509;
                                                if (_e3511 < _e3507) {
                                                    phi_24544_ = _e3509;
                                                    phi_24541_ = 0i;
                                                    loop {
                                                        let _e3514 = phi_24544_;
                                                        let _e3516 = phi_24541_;
                                                        local_59 = _e3514;
                                                        if (_e3516 < _e3507) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3520 = local_17[_e3516][0u];
                                                            let _e3523 = local_17[_e3511][1u];
                                                            let _e3529 = clamp((_e3440 * ((_e3468 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3520, _e3523))), _e3451.xy, _e3451.zw);
                                                            let _e3532 = local_16[_e3516][0u];
                                                            let _e3535 = local_16[_e3511][1u];
                                                            let _e3541 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3529.x, _e3529.y, _e3410.z).xy, _e3410.z);
                                                            phi_24544_ = (_e3514 + ((_e3532 * _e3535) * _e3541));
                                                            phi_24541_ = (_e3516 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8437 = local_59;
                                                    phi_24538_ = _e8437;
                                                    phi_24535_ = (_e3511 + 1i);
                                                }
                                            }
                                            let _e3547 = local_43;
                                            phi_24545_ = (_e3547 * select(0.0069444445f, 0.0625f, _e3471));
                                            break;
                                        }
                                    }
                                    let _e3550 = phi_24545_;
                                    phi_24546_ = _e3550;
                                    break;
                                }
                                let _e3551 = (_e3332 - _e3372);
                                let _e3554 = global.member_21[3u];
                                if (_e3551 >= u32(_e3554)) {
                                    phi_24546_ = 1f;
                                    break;
                                }
                                let _e3559 = global.member_27[_e3551];
                                let _e3562 = global.member_28[_e3551];
                                let _e3564 = _e3559.xyz;
                                let _e3567 = (_e3559.w * length((_e1278 - _e3564)));
                                let _e3570 = global.member_25[0u];
                                let _e3576 = global.member_25[1u];
                                let _e3580 = (((_e1278 + (_e1285 * (_e3567 * _e3570))) + (_e3346 * (_e3567 * _e3576))) - _e3564);
                                let _e3581 = abs(_e3580);
                                let _e3584 = (_e3581.x >= _e3581.y);
                                phi_11137_ = _e3584;
                                if _e3584 {
                                    phi_11137_ = (_e3581.x >= _e3581.z);
                                }
                                let _e3588 = phi_11137_;
                                if _e3588 {
                                    phi_24522_ = select(1i, 0i, (_e3580.x > 0f));
                                    phi_24520_ = _e3581.x;
                                } else {
                                    let _e3593 = (_e3581.y >= _e3581.z);
                                    if _e3593 {
                                        phi_24523_ = select(3i, 2i, (_e3580.y > 0f));
                                    } else {
                                        phi_24523_ = select(5i, 4i, (_e3580.z > 0f));
                                    }
                                    let _e3601 = phi_24523_;
                                    phi_24522_ = _e3601;
                                    phi_24520_ = select(_e3581.z, _e3581.y, _e3593);
                                }
                                let _e3604 = phi_24522_;
                                let _e3606 = phi_24520_;
                                if (_e3606 <= 0f) {
                                    phi_24546_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3609 = local_18[_e3604];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3612 = local_19[_e3604];
                                let _e3617 = global.member_24[2u];
                                let _e3620 = (vec2<f32>(dot(_e3580, _e3609), dot(_e3580, _e3612)) / vec2((_e3606 * _e3617)));
                                let _e3624 = (_e3562.z + (_e3562.w / _e3606));
                                if (_e3624 > 1f) {
                                    phi_24546_ = 1f;
                                    break;
                                }
                                let _e3639 = global.member_24;
                                let _e3640 = _e3639.xy;
                                let _e3642 = (_e3562.xy + (vec2<f32>(f32((_e3604 - (i32(floor((f32(_e3604) / f32(3i)))) * 3i))), f32((_e3604 / 3i))) * _e3640));
                                let _e3651 = global.member_22;
                                let _e3652 = _e3651.xy;
                                let _e3653 = (_e3652 * 0.5f);
                                let _e3655 = (_e3642 + (vec2<f32>((0.5f + (0.5f * _e3620.x)), (0.5f - (0.5f * _e3620.y))) * _e3640));
                                let _e3656 = (_e3642 + _e3653);
                                let _e3658 = ((_e3642 + _e3640) - _e3653);
                                let _e3663 = vec4<f32>(_e3656.x, _e3656.y, _e3658.x, _e3658.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3667 = global.member_22[2u];
                                        let _e3668 = i32(_e3667);
                                        if (_e3668 <= 0i) {
                                            let _e3672 = clamp(_e3655, _e3663.xy, _e3663.zw);
                                            let _e3677 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3672.x, _e3672.y, _e3624).xy, _e3624);
                                            phi_24534_ = _e3677;
                                            break;
                                        }
                                        let _e3679 = ((_e3655 / _e3652) + vec2<f32>(0.5f, 0.5f));
                                        let _e3680 = floor(_e3679);
                                        let _e3681 = (_e3679 - _e3680);
                                        let _e3683 = (_e3668 == 1i);
                                        if _e3683 {
                                            let _e3684 = (_e3681 * 2f);
                                            local_14[0i] = (vec2<f32>(3f, 3f) - _e3684);
                                            local_14[1i] = (vec2<f32>(1f, 1f) + _e3684);
                                            let _e3690 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(2f, 2f) - _e3681) / _e3690) - vec2<f32>(1f, 1f));
                                            let _e3694 = local_14[1i];
                                            local_15[1i] = ((_e3681 / _e3694) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3698 = (_e3681 * 3f);
                                            local_14[0i] = (vec2<f32>(4f, 4f) - _e3698);
                                            local_14[1i] = vec2<f32>(7f, 7f);
                                            local_14[2i] = (vec2<f32>(1f, 1f) + _e3698);
                                            let _e3706 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(3f, 3f) - (_e3681 * 2f)) / _e3706) - vec2<f32>(2f, 2f));
                                            let _e3711 = local_14[1i];
                                            local_15[1i] = ((vec2<f32>(3f, 3f) + _e3681) / _e3711);
                                            let _e3714 = local_14[2i];
                                            local_15[2i] = ((_e3681 / _e3714) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3719 = select(3i, 2i, _e3683);
                                        phi_24527_ = 0f;
                                        phi_24524_ = 0i;
                                        loop {
                                            let _e3721 = phi_24527_;
                                            let _e3723 = phi_24524_;
                                            local_44 = _e3721;
                                            if (_e3723 < _e3719) {
                                                phi_24533_ = _e3721;
                                                phi_24530_ = 0i;
                                                loop {
                                                    let _e3726 = phi_24533_;
                                                    let _e3728 = phi_24530_;
                                                    local_60 = _e3726;
                                                    if (_e3728 < _e3719) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3732 = local_15[_e3728][0u];
                                                        let _e3735 = local_15[_e3723][1u];
                                                        let _e3741 = clamp((_e3652 * ((_e3680 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3732, _e3735))), _e3663.xy, _e3663.zw);
                                                        let _e3744 = local_14[_e3728][0u];
                                                        let _e3747 = local_14[_e3723][1u];
                                                        let _e3753 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3741.x, _e3741.y, _e3624).xy, _e3624);
                                                        phi_24533_ = (_e3726 + ((_e3744 * _e3747) * _e3753));
                                                        phi_24530_ = (_e3728 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8449 = local_60;
                                                phi_24527_ = _e8449;
                                                phi_24524_ = (_e3723 + 1i);
                                            }
                                        }
                                        let _e3759 = local_44;
                                        phi_24534_ = (_e3759 * select(0.0069444445f, 0.0625f, _e3683));
                                        break;
                                    }
                                }
                                let _e3762 = phi_24534_;
                                phi_24546_ = _e3762;
                                break;
                            }
                        }
                        let _e3764 = phi_24546_;
                        phi_24597_ = (_e3367 * _e3764);
                    }
                    let _e3767 = phi_24597_;
                    let _e3768 = dot(_e1270, _e3346);
                    local_58 = (_e3314 + (((_e1703 * max(_e3768, 0f)) * _e3767) + (_e3767 * ((pow(max(dot(_e1270, normalize((_e3346 + _e1280))), 0f), _e1806) * _e1810) * step(0f, _e3768)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8429 = local_58;
                    phi_24230_ = _e8429;
                    phi_24226_ = (_e3316 + bitcast<u32>(1i));
                }
            }
            let _e8459 = local_61;
            phi_24228_ = _e8459;
        }
        let _e3786 = phi_24228_;
        phi_24227_ = _e3786;
    } else {
        if _e296 {
            phi_23362_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e3791 = textureSampleGrad(global_30, global_5, _e444, _e442.xy, _e442.zw);
                phi_23362_ = (_e3791 * _e446.x);
            }
            let _e3794 = phi_23362_;
            phi_23376_ = _e3794;
            if (_e446.y > 0f) {
                let _e3799 = textureSampleGrad(global_30, global_5, _e440, _e438.xy, _e438.zw);
                phi_23376_ = (_e3794 + (_e3799 * _e446.y));
            }
            let _e3803 = phi_23376_;
            phi_23377_ = _e3803;
            if (_e446.z > 0f) {
                let _e3808 = textureSampleGrad(global_30, global_5, _e436, _e434.xy, _e434.zw);
                phi_23377_ = (_e3803 + (_e3808 * _e446.z));
            }
            let _e3812 = phi_23377_;
            phi_23378_ = _e3812;
        } else {
            let _e3813 = textureSample(global_30, global_5, _e292);
            phi_23378_ = _e3813;
        }
        let _e3815 = phi_23378_;
        let _e3818 = global_8.member_4[0u];
        let _e3822 = global_31[1u];
        let _e3824 = clamp(((_e3818 * _e3815.z) * _e3822), 0f, 1f);
        let _e3827 = global_8.member_4[1u];
        let _e3831 = global_31[0u];
        let _e3833 = clamp(((_e3827 * _e3815.y) * _e3831), 0.045f, 1f);
        phi_23515_ = _e3824;
        phi_23497_ = _e3833;
        if (_e896 > 0f) {
            phi_23515_ = mix(_e3824, _e894.y, _e896);
            phi_23497_ = mix(_e3833, max(_e894.x, 0.045f), _e896);
        }
        let _e3841 = phi_23515_;
        let _e3843 = phi_23497_;
        let _e3844 = (_e3843 * _e3843);
        let _e3846 = (_e1703 * (1f - _e3841));
        let _e3848 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1703, vec3(_e3841));
        let _e3849 = (_e1261 > 0f);
        phi_23556_ = _e1270;
        if _e3849 {
            let _e3850 = dpdx(_e1278);
            let _e3851 = dpdy(_e1278);
            let _e3852 = cross(_e3850, _e3851);
            phi_23557_ = _e1270;
            if (dot(_e3852, _e3852) > 0.00000000000000000001f) {
                phi_23557_ = normalize(((normalize(_e3852) * select(1f, -1f, (dot(_e3852, _e1280) < 0f))) + (_e1270 - _e900)));
            }
            let _e3864 = phi_23557_;
            phi_23556_ = _e3864;
        }
        let _e3866 = phi_23556_;
        let _e3868 = max(dot(_e3866, _e1280), 0.0001f);
        let _e3871 = dot(_e3866, _e1274);
        let _e3872 = clamp(_e3871, 0f, 1f);
        let _e3874 = clamp(dot(_e3866, _e1282), 0f, 1f);
        let _e3876 = clamp(dot(_e1280, _e1282), 0f, 1f);
        phi_23561_ = _e3868;
        phi_23560_ = _e3876;
        if _e3849 {
            phi_23561_ = max(_e3868, 0.5f);
            phi_23560_ = max(_e3876, 0.5f);
        }
        let _e3880 = phi_23561_;
        let _e3882 = phi_23560_;
        let _e3885 = (vec3<f32>(1f, 1f, 1f) - _e3848);
        let _e3887 = (_e3848 + (_e3885 * pow((1f - _e3882), 5f)));
        let _e3888 = (_e3844 * _e3844);
        let _e3890 = (_e3888 - 1f);
        let _e3892 = (((_e3874 * _e3874) * _e3890) + 1f);
        let _e3897 = (1f - _e3888);
        let _e3900 = sqrt((((_e3880 * _e3880) * _e3897) + _e3888));
        let _e3919 = ((((((vec3<f32>(1f, 1f, 1f) - _e3887) * _e3846) * clamp(dot(_e1270, _e1274), 0f, 1f)) + (((_e3887 * ((_e3888 / ((3.1415927f * _e3892) * _e3892)) * (0.5f / max(((_e3872 * _e3900) + (_e3880 * sqrt((((_e3872 * _e3872) * _e3897) + _e3888)))), 0.00001f)))) * 3.1415927f) * _e3872)) * _e1710) * _e1701);
        phi_23688_ = _e3919;
        if _e3849 {
            phi_23688_ = (_e3919 + (((((_e3846 * _e1710) * _e1701) * _e1261) * clamp(-(_e3871), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1280), _e1274), 0f, 1f), 3f)))));
        }
        let _e3935 = phi_23688_;
        let _e3938 = global.member_29[0u];
        let _e3939 = (_e3938 > 0.5f);
        if _e3939 {
            let _e3944 = textureSample(global_6, global_7, (((vec2<f32>(_e3880, _e3843) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3947 = global.member_29;
            let _e3954 = ((_e3947.z * _e1270.x) - (_e3947.w * _e1270.z));
            let _e3958 = ((_e3947.w * _e1270.x) + (_e3947.z * _e1270.z));
            let _e3962 = (1.092548f * _e3954);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1270.y), (0.488603f * _e3958), (0.488603f * _e3954), (_e3962 * _e1270.y), ((1.092548f * _e1270.y) * _e3958), (0.315392f * (((3f * _e3958) * _e3958) - 1f)), (_e3962 * _e3958), (0.546274f * ((_e3954 * _e3954) - (_e1270.y * _e1270.y))));
            phi_23592_ = vec3<f32>(0f, 0f, 0f);
            phi_23591_ = 0i;
            loop {
                let _e3977 = phi_23592_;
                let _e3979 = phi_23591_;
                local_45 = _e3977;
                if (_e3979 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3983 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e3979, 0i)), 0i);
                    let _e3986 = local_13[_e3979];
                    phi_23592_ = (_e3977 + (_e3983.xyz * _e3986));
                    phi_23591_ = (_e3979 + 1i);
                }
            }
            let _e3991 = local_45;
            let _e3995 = global.member_29[1u];
            let _e3998 = reflect(-(_e1280), _e3866);
            let _e4015 = vec2<f32>(((atan2(((_e3947.z * _e3998.x) - (_e3947.w * _e3998.z)), -(((_e3947.w * _e3998.x) + (_e3947.z * _e3998.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3998.y, -1f, 1f)) * 0.31830987f));
            let _e4016 = (_e3843 * 5f);
            let _e4018 = min(i32(_e4016), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4020 = local_11[_e4018];
            let _e4024 = ((_e4015 * vec2<f32>(_e4020.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4025 = floor(_e4024);
            let _e4026 = (_e4024 - _e4025);
            let _e4028 = i32(_e4025.x);
            let _e4030 = i32(_e4025.y);
            phi_23595_ = _e4028;
            if (_e4028 < 0i) {
                phi_23595_ = (_e4028 + _e4020.z);
            }
            let _e4035 = phi_23595_;
            phi_23596_ = _e4035;
            if (_e4035 >= _e4020.z) {
                phi_23596_ = (_e4035 - _e4020.z);
            }
            let _e4040 = phi_23596_;
            let _e4041 = (_e4040 + 1i);
            let _e4043 = select(_e4041, 0i, (_e4041 == _e4020.z));
            let _e4047 = min((_e4030 + 1i), (_e4020.w - 1i));
            let _e4048 = max(_e4030, 0i);
            let _e4049 = _e4020.xy;
            let _e4052 = textureLoad(global_4, (_e4049 + vec2<i32>(_e4040, _e4048)), 0i);
            let _e4056 = textureLoad(global_4, (_e4049 + vec2<i32>(_e4043, _e4048)), 0i);
            let _e4060 = textureLoad(global_4, (_e4049 + vec2<i32>(_e4040, _e4047)), 0i);
            let _e4064 = textureLoad(global_4, (_e4049 + vec2<i32>(_e4043, _e4047)), 0i);
            let _e4067 = vec3(_e4026.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4075 = local_12[(_e4018 + 1i)];
            let _e4079 = ((_e4015 * vec2<f32>(_e4075.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4080 = floor(_e4079);
            let _e4081 = (_e4079 - _e4080);
            let _e4083 = i32(_e4080.x);
            let _e4085 = i32(_e4080.y);
            phi_23602_ = _e4083;
            if (_e4083 < 0i) {
                phi_23602_ = (_e4083 + _e4075.z);
            }
            let _e4090 = phi_23602_;
            phi_23603_ = _e4090;
            if (_e4090 >= _e4075.z) {
                phi_23603_ = (_e4090 - _e4075.z);
            }
            let _e4095 = phi_23603_;
            let _e4096 = (_e4095 + 1i);
            let _e4098 = select(_e4096, 0i, (_e4096 == _e4075.z));
            let _e4102 = min((_e4085 + 1i), (_e4075.w - 1i));
            let _e4103 = max(_e4085, 0i);
            let _e4104 = _e4075.xy;
            let _e4107 = textureLoad(global_4, (_e4104 + vec2<i32>(_e4095, _e4103)), 0i);
            let _e4111 = textureLoad(global_4, (_e4104 + vec2<i32>(_e4098, _e4103)), 0i);
            let _e4115 = textureLoad(global_4, (_e4104 + vec2<i32>(_e4095, _e4102)), 0i);
            let _e4119 = textureLoad(global_4, (_e4104 + vec2<i32>(_e4098, _e4102)), 0i);
            let _e4122 = vec3(_e4081.x);
            phi_23646_ = (max(_e3991, vec3<f32>(0f, 0f, 0f)) * _e3995);
            phi_23634_ = _e3944.xy;
            phi_23610_ = (mix(mix(mix(_e4052.xyz, _e4056.xyz, _e4067), mix(_e4060.xyz, _e4064.xyz, _e4067), vec3(_e4026.y)), mix(mix(_e4107.xyz, _e4111.xyz, _e4122), mix(_e4115.xyz, _e4119.xyz, _e4122), vec3(_e4081.y)), vec3((_e4016 - f32(_e4018)))) * _e3995);
        } else {
            let _e4134 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3843) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4147 = global.member_9;
            let _e4148 = _e4147.xyz;
            let _e4150 = global.member_8;
            let _e4151 = _e4150.xyz;
            let _e4159 = global.member_8[3u];
            let _e4160 = (mix(_e4148, _e4151, vec3(((_e1270.y * 0.5f) + 0.5f))) * _e4159);
            phi_23646_ = _e4160;
            phi_23634_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4134.x * _e4134.x), exp2((-9.28f * _e3880))) * _e4134.x) + _e4134.y)) + _e4134.zw);
            phi_23610_ = mix((mix(_e4148, _e4151, vec3(((reflect(-(_e1280), _e3866).y * 0.5f) + 0.5f))) * _e4159), _e4160, vec3(_e3843));
        }
        let _e4172 = phi_23646_;
        let _e4174 = phi_23634_;
        let _e4176 = phi_23610_;
        phi_4868_ = _e1711;
        if _e1711 {
            let _e4179 = global.member_33[2u];
            phi_4868_ = (_e4179 > 0.5f);
        }
        let _e4182 = phi_4868_;
        phi_23655_ = _e4176;
        if _e4182 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4185 = global.member_31;
                    let _e4186 = _e4185.xyz;
                    let _e4189 = global.member_33[0u];
                    let _e4194 = global.member_31[3u];
                    let _e4203 = global.member_32[1u];
                    let _e4209 = global.member_32[0u];
                    let _e4212 = (((_e4209 * (1f - smoothstep((_e4189 * 0.5f), _e4189, abs((dot(_e4186, _e1278) - _e4194))))) * smoothstep(0.5f, 0.9f, dot(_e1285, _e4186))) * (1f - smoothstep((_e4203 * 0.5f), _e4203, _e3843)));
                    if (_e4212 <= 0f) {
                        phi_23631_ = _e4176;
                        break;
                    }
                    let _e4219 = global.member_32[3u];
                    let _e4221 = (_e1278 + ((_e1270 - (_e4186 * dot(_e1270, _e4186))) * _e4219));
                    let _e4223 = global.member_30;
                    let _e4228 = (_e4223 * vec4<f32>(_e4221.x, _e4221.y, _e4221.z, 1f));
                    let _e4240 = global.member_32[2u];
                    phi_23630_ = 0f;
                    phi_23629_ = vec3<f32>(0f, 0f, 0f);
                    phi_23628_ = 0i;
                    loop {
                        let _e4243 = phi_23630_;
                        let _e4245 = phi_23629_;
                        let _e4247 = phi_23628_;
                        local_46 = _e4245;
                        local_47 = _e4243;
                        if (_e4247 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4249 = f32(_e4247);
                            let _e4254 = (_e4249 * 2.3999631f);
                            let _e4258 = global.member_33[1u];
                            let _e4263 = ((((vec2<f32>(_e4228.x, -(_e4228.y)) / vec2(_e4228.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4254) * _e4258), sin(_e4254)) * (sqrt(((_e4249 + 0.5f) * 0.083333336f)) * (_e4240 * _e3843))));
                            let _e4265 = min(_e4263, (vec2<f32>(1f, 1f) - _e4263));
                            let _e4269 = smoothstep(0f, 0.04f, min(_e4265.x, _e4265.y));
                            let _e4271 = textureSampleLevel(global_23, global_5, clamp(_e4263, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4272 = _e4271.xyz;
                            phi_23630_ = (_e4243 + (_e4271.w * _e4269));
                            phi_23629_ = (_e4245 + ((_e4272 / (vec3<f32>(1f, 1f, 1f) - min(_e4272, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4269));
                            phi_23628_ = (_e4247 + 1i);
                        }
                    }
                    let _e4283 = local_46;
                    let _e4286 = local_47;
                    phi_23631_ = mix(_e4176, ((_e4283 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4176 * (1f - (_e4286 * 0.083333336f)))), vec3(_e4212));
                    break;
                }
            }
            let _e4294 = phi_23631_;
            phi_23655_ = _e4294;
        }
        let _e4296 = phi_23655_;
        let _e4301 = ((_e3848 * _e4174.x) + vec3(_e4174.y));
        let _e4303 = ((vec3<f32>(1f, 1f, 1f) - _e4301) * _e3846);
        let _e4308 = (_e3935 + (((_e4303 * _e4172) + (_e4301 * _e4296)) * _e1797));
        let _e4311 = global.member_34[0u];
        let _e4314 = global.member_34[1u];
        phi_24161_ = _e4308;
        if ((_e4311 + _e4314) > 0.5f) {
            if (_e4314 > 0.5f) {
                phi_23695_ = _e4172;
                phi_23694_ = 0i;
                loop {
                    let _e4321 = phi_23695_;
                    let _e4323 = phi_23694_;
                    local_62 = _e4321;
                    if (_e4323 < i32(_e4314)) {
                        let _e4326 = (8i * (i32(_e4311) + _e4323));
                        let _e4330 = global_3.member[(_e4326 + 3i)];
                        let _e4331 = bitcast<vec4<f32>>(_e4330);
                        let _e4334 = global_3.member[_e4326];
                        let _e4335 = bitcast<vec4<f32>>(_e4334);
                        let _e4339 = global_3.member[(_e4326 + 1i)];
                        let _e4340 = bitcast<vec4<f32>>(_e4339);
                        let _e4344 = global_3.member[(_e4326 + 2i)];
                        let _e4345 = bitcast<vec4<f32>>(_e4344);
                        let _e4346 = _e4335.xyz;
                        let _e4350 = _e4340.xyz;
                        let _e4354 = _e4345.xyz;
                        let _e4358 = vec3<f32>((dot(_e4346, _e1278) + _e4335.w), (dot(_e4350, _e1278) + _e4340.w), (dot(_e4354, _e1278) + _e4345.w));
                        let _e4359 = _e4331.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4363 = (_e4359 - abs(_e4358));
                                let _e4368 = min(_e4363.x, min(_e4363.y, _e4363.z));
                                if (_e4368 <= 0f) {
                                    phi_24195_ = 0f;
                                    break;
                                }
                                if (_e4331.w <= 0f) {
                                    phi_24195_ = 1f;
                                    break;
                                }
                                let _e4372 = min((_e4368 / _e4331.w), 1f);
                                phi_24195_ = ((_e4372 * _e4372) * (3f - (2f * _e4372)));
                                break;
                            }
                        }
                        let _e4378 = phi_24195_;
                        if (_e4378 <= 0f) {
                            phi_24639_ = _e4321;
                            continue;
                        }
                        let _e4383 = global_3.member[(_e4326 + 4i)];
                        let _e4385 = bitcast<vec4<f32>>(_e4383).xyz;
                        let _e4389 = global_3.member[(_e4326 + 5i)];
                        let _e4390 = bitcast<vec4<f32>>(_e4389);
                        let _e4395 = global_3.member[(_e4326 + 6i)][0u];
                        let _e4396 = bitcast<i32>(_e4395);
                        let _e4397 = dot(_e4346, _e1270);
                        let _e4398 = dot(_e4350, _e1270);
                        let _e4399 = dot(_e4354, _e1270);
                        let _e4400 = vec3<f32>(_e4397, _e4398, _e4399);
                        let _e4406 = ((_e1278 + (_e1270 * _e4390.x)) + (_e1280 * _e4390.y));
                        let _e4421 = clamp(((((vec3<f32>((dot(_e4346, _e4406) + _e4335.w), (dot(_e4350, _e4406) + _e4340.w), (dot(_e4354, _e4406) + _e4345.w)) + _e4359) / max((_e4359 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4385) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4385 - vec3<f32>(1f, 1f, 1f)));
                        let _e4422 = vec3<i32>(_e4385);
                        let _e4426 = min(vec3<i32>(_e4421), max((_e4422 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4428 = (_e4421 - vec3<f32>(_e4426));
                        let _e4429 = (0.488603f * _e4398);
                        let _e4430 = (0.488603f * _e4399);
                        let _e4431 = (0.488603f * _e4397);
                        let _e4432 = (1.092548f * _e4397);
                        let _e4433 = (_e4432 * _e4398);
                        let _e4435 = ((1.092548f * _e4398) * _e4399);
                        let _e4439 = (0.315392f * (((3f * _e4399) * _e4399) - 1f));
                        let _e4440 = (_e4432 * _e4399);
                        let _e4444 = (0.546274f * ((_e4397 * _e4397) - (_e4398 * _e4398)));
                        let _e4445 = (_e4422 - vec3<i32>(1i, 1i, 1i));
                        let _e4446 = min(_e4426, _e4445);
                        let _e4457 = (_e4396 + ((_e4446.x + (_e4422.x * (_e4446.y + (_e4422.y * _e4446.z)))) * 4i));
                        let _e4458 = (vec3<f32>(1f, 1f, 1f) - _e4428);
                        let _e4465 = ((((((vec3<f32>(_e4446) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4385) * _e4359) * 2f) - _e4359) - _e4358);
                        let _e4471 = (dot((_e4465 * inverseSqrt(max(dot(_e4465, _e4465), 0.0000000001f))), _e4400) + 1f);
                        let _e4474 = (_e4458.x * _e4458.y);
                        let _e4481 = (_e4457 + 3i);
                        let _e4485 = global_3.member[_e4481][1u];
                        let _e4490 = (((_e4474 * _e4458.z) * ((0.25f * (_e4471 * _e4471)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4485).y > 0.5f)));
                        let _e4493 = global_3.member[_e4457];
                        let _e4497 = global_3.member[(_e4457 + 1i)];
                        let _e4501 = global_3.member[(_e4457 + 2i)];
                        let _e4504 = global_3.member[_e4481];
                        let _e4506 = unpack2x16float(_e4493.x);
                        let _e4508 = unpack2x16float(_e4493.y);
                        let _e4510 = unpack2x16float(_e4493.z);
                        let _e4512 = unpack2x16float(_e4493.w);
                        let _e4514 = unpack2x16float(_e4497.x);
                        let _e4516 = unpack2x16float(_e4497.y);
                        let _e4518 = unpack2x16float(_e4497.z);
                        let _e4520 = unpack2x16float(_e4497.w);
                        let _e4522 = unpack2x16float(_e4501.x);
                        let _e4524 = unpack2x16float(_e4501.y);
                        let _e4526 = unpack2x16float(_e4501.z);
                        let _e4528 = unpack2x16float(_e4501.w);
                        let _e4530 = unpack2x16float(_e4504.x);
                        let _e4586 = ((((((((((vec3<f32>(_e4506.x, _e4506.y, _e4508.x) * 0.282095f) + (vec3<f32>(_e4508.y, _e4510.x, _e4510.y) * _e4429)) + (vec3<f32>(_e4512.x, _e4512.y, _e4514.x) * _e4430)) + (vec3<f32>(_e4514.y, _e4516.x, _e4516.y) * _e4431)) + (vec3<f32>(_e4518.x, _e4518.y, _e4520.x) * _e4433)) + (vec3<f32>(_e4520.y, _e4522.x, _e4522.y) * _e4435)) + (vec3<f32>(_e4524.x, _e4524.y, _e4526.x) * _e4439)) + (vec3<f32>(_e4526.y, _e4528.x, _e4528.y) * _e4440)) + (vec3<f32>(_e4530.x, _e4530.y, unpack2x16float(_e4504.y).x) * _e4444)) * _e4490);
                        let _e4592 = min((_e4426 + vec3<i32>(1i, 0i, 0i)), _e4445);
                        let _e4601 = (_e4396 + ((_e4592.x + (_e4422.x * (_e4592.y + (_e4422.y * _e4592.z)))) * 4i));
                        let _e4608 = ((((((vec3<f32>(_e4592) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4385) * _e4359) * 2f) - _e4359) - _e4358);
                        let _e4614 = (dot((_e4608 * inverseSqrt(max(dot(_e4608, _e4608), 0.0000000001f))), _e4400) + 1f);
                        let _e4616 = (_e4428.x * _e4458.y);
                        let _e4622 = (_e4601 + 3i);
                        let _e4626 = global_3.member[_e4622][1u];
                        let _e4631 = (((_e4616 * _e4458.z) * ((0.25f * (_e4614 * _e4614)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4626).y > 0.5f)));
                        let _e4634 = global_3.member[_e4601];
                        let _e4638 = global_3.member[(_e4601 + 1i)];
                        let _e4642 = global_3.member[(_e4601 + 2i)];
                        let _e4645 = global_3.member[_e4622];
                        let _e4647 = unpack2x16float(_e4634.x);
                        let _e4649 = unpack2x16float(_e4634.y);
                        let _e4651 = unpack2x16float(_e4634.z);
                        let _e4653 = unpack2x16float(_e4634.w);
                        let _e4655 = unpack2x16float(_e4638.x);
                        let _e4657 = unpack2x16float(_e4638.y);
                        let _e4659 = unpack2x16float(_e4638.z);
                        let _e4661 = unpack2x16float(_e4638.w);
                        let _e4663 = unpack2x16float(_e4642.x);
                        let _e4665 = unpack2x16float(_e4642.y);
                        let _e4667 = unpack2x16float(_e4642.z);
                        let _e4669 = unpack2x16float(_e4642.w);
                        let _e4671 = unpack2x16float(_e4645.x);
                        let _e4727 = ((((((((((vec3<f32>(_e4647.x, _e4647.y, _e4649.x) * 0.282095f) + (vec3<f32>(_e4649.y, _e4651.x, _e4651.y) * _e4429)) + (vec3<f32>(_e4653.x, _e4653.y, _e4655.x) * _e4430)) + (vec3<f32>(_e4655.y, _e4657.x, _e4657.y) * _e4431)) + (vec3<f32>(_e4659.x, _e4659.y, _e4661.x) * _e4433)) + (vec3<f32>(_e4661.y, _e4663.x, _e4663.y) * _e4435)) + (vec3<f32>(_e4665.x, _e4665.y, _e4667.x) * _e4439)) + (vec3<f32>(_e4667.y, _e4669.x, _e4669.y) * _e4440)) + (vec3<f32>(_e4671.x, _e4671.y, unpack2x16float(_e4645.y).x) * _e4444)) * _e4631);
                        let _e4734 = min((_e4426 + vec3<i32>(0i, 1i, 0i)), _e4445);
                        let _e4743 = (_e4396 + ((_e4734.x + (_e4422.x * (_e4734.y + (_e4422.y * _e4734.z)))) * 4i));
                        let _e4750 = ((((((vec3<f32>(_e4734) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4385) * _e4359) * 2f) - _e4359) - _e4358);
                        let _e4756 = (dot((_e4750 * inverseSqrt(max(dot(_e4750, _e4750), 0.0000000001f))), _e4400) + 1f);
                        let _e4758 = (_e4458.x * _e4428.y);
                        let _e4764 = (_e4743 + 3i);
                        let _e4768 = global_3.member[_e4764][1u];
                        let _e4773 = (((_e4758 * _e4458.z) * ((0.25f * (_e4756 * _e4756)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4768).y > 0.5f)));
                        let _e4776 = global_3.member[_e4743];
                        let _e4780 = global_3.member[(_e4743 + 1i)];
                        let _e4784 = global_3.member[(_e4743 + 2i)];
                        let _e4787 = global_3.member[_e4764];
                        let _e4789 = unpack2x16float(_e4776.x);
                        let _e4791 = unpack2x16float(_e4776.y);
                        let _e4793 = unpack2x16float(_e4776.z);
                        let _e4795 = unpack2x16float(_e4776.w);
                        let _e4797 = unpack2x16float(_e4780.x);
                        let _e4799 = unpack2x16float(_e4780.y);
                        let _e4801 = unpack2x16float(_e4780.z);
                        let _e4803 = unpack2x16float(_e4780.w);
                        let _e4805 = unpack2x16float(_e4784.x);
                        let _e4807 = unpack2x16float(_e4784.y);
                        let _e4809 = unpack2x16float(_e4784.z);
                        let _e4811 = unpack2x16float(_e4784.w);
                        let _e4813 = unpack2x16float(_e4787.x);
                        let _e4869 = ((((((((((vec3<f32>(_e4789.x, _e4789.y, _e4791.x) * 0.282095f) + (vec3<f32>(_e4791.y, _e4793.x, _e4793.y) * _e4429)) + (vec3<f32>(_e4795.x, _e4795.y, _e4797.x) * _e4430)) + (vec3<f32>(_e4797.y, _e4799.x, _e4799.y) * _e4431)) + (vec3<f32>(_e4801.x, _e4801.y, _e4803.x) * _e4433)) + (vec3<f32>(_e4803.y, _e4805.x, _e4805.y) * _e4435)) + (vec3<f32>(_e4807.x, _e4807.y, _e4809.x) * _e4439)) + (vec3<f32>(_e4809.y, _e4811.x, _e4811.y) * _e4440)) + (vec3<f32>(_e4813.x, _e4813.y, unpack2x16float(_e4787.y).x) * _e4444)) * _e4773);
                        let _e4876 = min((_e4426 + vec3<i32>(1i, 1i, 0i)), _e4445);
                        let _e4885 = (_e4396 + ((_e4876.x + (_e4422.x * (_e4876.y + (_e4422.y * _e4876.z)))) * 4i));
                        let _e4892 = ((((((vec3<f32>(_e4876) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4385) * _e4359) * 2f) - _e4359) - _e4358);
                        let _e4898 = (dot((_e4892 * inverseSqrt(max(dot(_e4892, _e4892), 0.0000000001f))), _e4400) + 1f);
                        let _e4899 = (_e4428.x * _e4428.y);
                        let _e4905 = (_e4885 + 3i);
                        let _e4909 = global_3.member[_e4905][1u];
                        let _e4914 = (((_e4899 * _e4458.z) * ((0.25f * (_e4898 * _e4898)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4909).y > 0.5f)));
                        let _e4917 = global_3.member[_e4885];
                        let _e4921 = global_3.member[(_e4885 + 1i)];
                        let _e4925 = global_3.member[(_e4885 + 2i)];
                        let _e4928 = global_3.member[_e4905];
                        let _e4930 = unpack2x16float(_e4917.x);
                        let _e4932 = unpack2x16float(_e4917.y);
                        let _e4934 = unpack2x16float(_e4917.z);
                        let _e4936 = unpack2x16float(_e4917.w);
                        let _e4938 = unpack2x16float(_e4921.x);
                        let _e4940 = unpack2x16float(_e4921.y);
                        let _e4942 = unpack2x16float(_e4921.z);
                        let _e4944 = unpack2x16float(_e4921.w);
                        let _e4946 = unpack2x16float(_e4925.x);
                        let _e4948 = unpack2x16float(_e4925.y);
                        let _e4950 = unpack2x16float(_e4925.z);
                        let _e4952 = unpack2x16float(_e4925.w);
                        let _e4954 = unpack2x16float(_e4928.x);
                        let _e5010 = ((((((((((vec3<f32>(_e4930.x, _e4930.y, _e4932.x) * 0.282095f) + (vec3<f32>(_e4932.y, _e4934.x, _e4934.y) * _e4429)) + (vec3<f32>(_e4936.x, _e4936.y, _e4938.x) * _e4430)) + (vec3<f32>(_e4938.y, _e4940.x, _e4940.y) * _e4431)) + (vec3<f32>(_e4942.x, _e4942.y, _e4944.x) * _e4433)) + (vec3<f32>(_e4944.y, _e4946.x, _e4946.y) * _e4435)) + (vec3<f32>(_e4948.x, _e4948.y, _e4950.x) * _e4439)) + (vec3<f32>(_e4950.y, _e4952.x, _e4952.y) * _e4440)) + (vec3<f32>(_e4954.x, _e4954.y, unpack2x16float(_e4928.y).x) * _e4444)) * _e4914);
                        let _e5017 = min((_e4426 + vec3<i32>(0i, 0i, 1i)), _e4445);
                        let _e5026 = (_e4396 + ((_e5017.x + (_e4422.x * (_e5017.y + (_e4422.y * _e5017.z)))) * 4i));
                        let _e5033 = ((((((vec3<f32>(_e5017) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4385) * _e4359) * 2f) - _e4359) - _e4358);
                        let _e5039 = (dot((_e5033 * inverseSqrt(max(dot(_e5033, _e5033), 0.0000000001f))), _e4400) + 1f);
                        let _e5046 = (_e5026 + 3i);
                        let _e5050 = global_3.member[_e5046][1u];
                        let _e5055 = (((_e4474 * _e4428.z) * ((0.25f * (_e5039 * _e5039)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5050).y > 0.5f)));
                        let _e5058 = global_3.member[_e5026];
                        let _e5062 = global_3.member[(_e5026 + 1i)];
                        let _e5066 = global_3.member[(_e5026 + 2i)];
                        let _e5069 = global_3.member[_e5046];
                        let _e5071 = unpack2x16float(_e5058.x);
                        let _e5073 = unpack2x16float(_e5058.y);
                        let _e5075 = unpack2x16float(_e5058.z);
                        let _e5077 = unpack2x16float(_e5058.w);
                        let _e5079 = unpack2x16float(_e5062.x);
                        let _e5081 = unpack2x16float(_e5062.y);
                        let _e5083 = unpack2x16float(_e5062.z);
                        let _e5085 = unpack2x16float(_e5062.w);
                        let _e5087 = unpack2x16float(_e5066.x);
                        let _e5089 = unpack2x16float(_e5066.y);
                        let _e5091 = unpack2x16float(_e5066.z);
                        let _e5093 = unpack2x16float(_e5066.w);
                        let _e5095 = unpack2x16float(_e5069.x);
                        let _e5151 = ((((((((((vec3<f32>(_e5071.x, _e5071.y, _e5073.x) * 0.282095f) + (vec3<f32>(_e5073.y, _e5075.x, _e5075.y) * _e4429)) + (vec3<f32>(_e5077.x, _e5077.y, _e5079.x) * _e4430)) + (vec3<f32>(_e5079.y, _e5081.x, _e5081.y) * _e4431)) + (vec3<f32>(_e5083.x, _e5083.y, _e5085.x) * _e4433)) + (vec3<f32>(_e5085.y, _e5087.x, _e5087.y) * _e4435)) + (vec3<f32>(_e5089.x, _e5089.y, _e5091.x) * _e4439)) + (vec3<f32>(_e5091.y, _e5093.x, _e5093.y) * _e4440)) + (vec3<f32>(_e5095.x, _e5095.y, unpack2x16float(_e5069.y).x) * _e4444)) * _e5055);
                        let _e5158 = min((_e4426 + vec3<i32>(1i, 0i, 1i)), _e4445);
                        let _e5167 = (_e4396 + ((_e5158.x + (_e4422.x * (_e5158.y + (_e4422.y * _e5158.z)))) * 4i));
                        let _e5174 = ((((((vec3<f32>(_e5158) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4385) * _e4359) * 2f) - _e4359) - _e4358);
                        let _e5180 = (dot((_e5174 * inverseSqrt(max(dot(_e5174, _e5174), 0.0000000001f))), _e4400) + 1f);
                        let _e5186 = (_e5167 + 3i);
                        let _e5190 = global_3.member[_e5186][1u];
                        let _e5195 = (((_e4616 * _e4428.z) * ((0.25f * (_e5180 * _e5180)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5190).y > 0.5f)));
                        let _e5198 = global_3.member[_e5167];
                        let _e5202 = global_3.member[(_e5167 + 1i)];
                        let _e5206 = global_3.member[(_e5167 + 2i)];
                        let _e5209 = global_3.member[_e5186];
                        let _e5211 = unpack2x16float(_e5198.x);
                        let _e5213 = unpack2x16float(_e5198.y);
                        let _e5215 = unpack2x16float(_e5198.z);
                        let _e5217 = unpack2x16float(_e5198.w);
                        let _e5219 = unpack2x16float(_e5202.x);
                        let _e5221 = unpack2x16float(_e5202.y);
                        let _e5223 = unpack2x16float(_e5202.z);
                        let _e5225 = unpack2x16float(_e5202.w);
                        let _e5227 = unpack2x16float(_e5206.x);
                        let _e5229 = unpack2x16float(_e5206.y);
                        let _e5231 = unpack2x16float(_e5206.z);
                        let _e5233 = unpack2x16float(_e5206.w);
                        let _e5235 = unpack2x16float(_e5209.x);
                        let _e5291 = ((((((((((vec3<f32>(_e5211.x, _e5211.y, _e5213.x) * 0.282095f) + (vec3<f32>(_e5213.y, _e5215.x, _e5215.y) * _e4429)) + (vec3<f32>(_e5217.x, _e5217.y, _e5219.x) * _e4430)) + (vec3<f32>(_e5219.y, _e5221.x, _e5221.y) * _e4431)) + (vec3<f32>(_e5223.x, _e5223.y, _e5225.x) * _e4433)) + (vec3<f32>(_e5225.y, _e5227.x, _e5227.y) * _e4435)) + (vec3<f32>(_e5229.x, _e5229.y, _e5231.x) * _e4439)) + (vec3<f32>(_e5231.y, _e5233.x, _e5233.y) * _e4440)) + (vec3<f32>(_e5235.x, _e5235.y, unpack2x16float(_e5209.y).x) * _e4444)) * _e5195);
                        let _e5298 = min((_e4426 + vec3<i32>(0i, 1i, 1i)), _e4445);
                        let _e5307 = (_e4396 + ((_e5298.x + (_e4422.x * (_e5298.y + (_e4422.y * _e5298.z)))) * 4i));
                        let _e5314 = ((((((vec3<f32>(_e5298) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4385) * _e4359) * 2f) - _e4359) - _e4358);
                        let _e5320 = (dot((_e5314 * inverseSqrt(max(dot(_e5314, _e5314), 0.0000000001f))), _e4400) + 1f);
                        let _e5326 = (_e5307 + 3i);
                        let _e5330 = global_3.member[_e5326][1u];
                        let _e5335 = (((_e4758 * _e4428.z) * ((0.25f * (_e5320 * _e5320)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5330).y > 0.5f)));
                        let _e5338 = global_3.member[_e5307];
                        let _e5342 = global_3.member[(_e5307 + 1i)];
                        let _e5346 = global_3.member[(_e5307 + 2i)];
                        let _e5349 = global_3.member[_e5326];
                        let _e5351 = unpack2x16float(_e5338.x);
                        let _e5353 = unpack2x16float(_e5338.y);
                        let _e5355 = unpack2x16float(_e5338.z);
                        let _e5357 = unpack2x16float(_e5338.w);
                        let _e5359 = unpack2x16float(_e5342.x);
                        let _e5361 = unpack2x16float(_e5342.y);
                        let _e5363 = unpack2x16float(_e5342.z);
                        let _e5365 = unpack2x16float(_e5342.w);
                        let _e5367 = unpack2x16float(_e5346.x);
                        let _e5369 = unpack2x16float(_e5346.y);
                        let _e5371 = unpack2x16float(_e5346.z);
                        let _e5373 = unpack2x16float(_e5346.w);
                        let _e5375 = unpack2x16float(_e5349.x);
                        let _e5431 = ((((((((((vec3<f32>(_e5351.x, _e5351.y, _e5353.x) * 0.282095f) + (vec3<f32>(_e5353.y, _e5355.x, _e5355.y) * _e4429)) + (vec3<f32>(_e5357.x, _e5357.y, _e5359.x) * _e4430)) + (vec3<f32>(_e5359.y, _e5361.x, _e5361.y) * _e4431)) + (vec3<f32>(_e5363.x, _e5363.y, _e5365.x) * _e4433)) + (vec3<f32>(_e5365.y, _e5367.x, _e5367.y) * _e4435)) + (vec3<f32>(_e5369.x, _e5369.y, _e5371.x) * _e4439)) + (vec3<f32>(_e5371.y, _e5373.x, _e5373.y) * _e4440)) + (vec3<f32>(_e5375.x, _e5375.y, unpack2x16float(_e5349.y).x) * _e4444)) * _e5335);
                        let _e5438 = min((_e4426 + vec3<i32>(1i, 1i, 1i)), _e4445);
                        let _e5447 = (_e4396 + ((_e5438.x + (_e4422.x * (_e5438.y + (_e4422.y * _e5438.z)))) * 4i));
                        let _e5454 = ((((((vec3<f32>(_e5438) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4385) * _e4359) * 2f) - _e4359) - _e4358);
                        let _e5460 = (dot((_e5454 * inverseSqrt(max(dot(_e5454, _e5454), 0.0000000001f))), _e4400) + 1f);
                        let _e5466 = (_e5447 + 3i);
                        let _e5470 = global_3.member[_e5466][1u];
                        let _e5475 = (((_e4899 * _e4428.z) * ((0.25f * (_e5460 * _e5460)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5470).y > 0.5f)));
                        let _e5478 = global_3.member[_e5447];
                        let _e5482 = global_3.member[(_e5447 + 1i)];
                        let _e5486 = global_3.member[(_e5447 + 2i)];
                        let _e5489 = global_3.member[_e5466];
                        let _e5491 = unpack2x16float(_e5478.x);
                        let _e5493 = unpack2x16float(_e5478.y);
                        let _e5495 = unpack2x16float(_e5478.z);
                        let _e5497 = unpack2x16float(_e5478.w);
                        let _e5499 = unpack2x16float(_e5482.x);
                        let _e5501 = unpack2x16float(_e5482.y);
                        let _e5503 = unpack2x16float(_e5482.z);
                        let _e5505 = unpack2x16float(_e5482.w);
                        let _e5507 = unpack2x16float(_e5486.x);
                        let _e5509 = unpack2x16float(_e5486.y);
                        let _e5511 = unpack2x16float(_e5486.z);
                        let _e5513 = unpack2x16float(_e5486.w);
                        let _e5515 = unpack2x16float(_e5489.x);
                        let _e5571 = ((((((((((vec3<f32>(_e5491.x, _e5491.y, _e5493.x) * 0.282095f) + (vec3<f32>(_e5493.y, _e5495.x, _e5495.y) * _e4429)) + (vec3<f32>(_e5497.x, _e5497.y, _e5499.x) * _e4430)) + (vec3<f32>(_e5499.y, _e5501.x, _e5501.y) * _e4431)) + (vec3<f32>(_e5503.x, _e5503.y, _e5505.x) * _e4433)) + (vec3<f32>(_e5505.y, _e5507.x, _e5507.y) * _e4435)) + (vec3<f32>(_e5509.x, _e5509.y, _e5511.x) * _e4439)) + (vec3<f32>(_e5511.y, _e5513.x, _e5513.y) * _e4440)) + (vec3<f32>(_e5515.x, _e5515.y, unpack2x16float(_e5489.y).x) * _e4444)) * _e5475);
                        let _e5576 = (((((((vec4<f32>(_e4586.x, _e4586.y, _e4586.z, _e4490) + vec4<f32>(_e4727.x, _e4727.y, _e4727.z, _e4631)) + vec4<f32>(_e4869.x, _e4869.y, _e4869.z, _e4773)) + vec4<f32>(_e5010.x, _e5010.y, _e5010.z, _e4914)) + vec4<f32>(_e5151.x, _e5151.y, _e5151.z, _e5055)) + vec4<f32>(_e5291.x, _e5291.y, _e5291.z, _e5195)) + vec4<f32>(_e5431.x, _e5431.y, _e5431.z, _e5335)) + vec4<f32>(_e5571.x, _e5571.y, _e5571.z, _e5475));
                        phi_24640_ = _e4321;
                        if (_e5576.w > 0.00001f) {
                            phi_24640_ = mix(_e4321, ((max(_e5576.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5576.w)) * _e4390.z), vec3(_e4378));
                        }
                        let _e5588 = phi_24640_;
                        phi_24639_ = _e5588;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5590 = phi_24639_;
                        phi_23695_ = _e5590;
                        phi_23694_ = (_e4323 + 1i);
                    }
                }
                let _e8496 = local_62;
                phi_23696_ = _e8496;
            } else {
                phi_23696_ = _e4172;
            }
            let _e5593 = phi_23696_;
            phi_23924_ = _e4296;
            if (_e4311 > 0.5f) {
                if _e3939 {
                    let _e5596 = reflect(-(_e1280), _e3866);
                    let _e5598 = global.member_29;
                    let _e5617 = vec2<f32>(((atan2(((_e5598.z * _e5596.x) - (_e5598.w * _e5596.z)), -(((_e5598.w * _e5596.x) + (_e5598.z * _e5596.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5596.y, -1f, 1f)) * 0.31830987f));
                    let _e5618 = (_e3843 * 5f);
                    let _e5620 = min(i32(_e5618), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5622 = local_9[_e5620];
                    let _e5626 = ((_e5617 * vec2<f32>(_e5622.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5627 = floor(_e5626);
                    let _e5628 = (_e5626 - _e5627);
                    let _e5630 = i32(_e5627.x);
                    let _e5632 = i32(_e5627.y);
                    phi_23719_ = _e5630;
                    if (_e5630 < 0i) {
                        phi_23719_ = (_e5630 + _e5622.z);
                    }
                    let _e5637 = phi_23719_;
                    phi_23720_ = _e5637;
                    if (_e5637 >= _e5622.z) {
                        phi_23720_ = (_e5637 - _e5622.z);
                    }
                    let _e5642 = phi_23720_;
                    let _e5643 = (_e5642 + 1i);
                    let _e5645 = select(_e5643, 0i, (_e5643 == _e5622.z));
                    let _e5649 = min((_e5632 + 1i), (_e5622.w - 1i));
                    let _e5650 = max(_e5632, 0i);
                    let _e5651 = _e5622.xy;
                    let _e5654 = textureLoad(global_4, (_e5651 + vec2<i32>(_e5642, _e5650)), 0i);
                    let _e5658 = textureLoad(global_4, (_e5651 + vec2<i32>(_e5645, _e5650)), 0i);
                    let _e5662 = textureLoad(global_4, (_e5651 + vec2<i32>(_e5642, _e5649)), 0i);
                    let _e5666 = textureLoad(global_4, (_e5651 + vec2<i32>(_e5645, _e5649)), 0i);
                    let _e5669 = vec3(_e5628.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5677 = local_10[(_e5620 + 1i)];
                    let _e5681 = ((_e5617 * vec2<f32>(_e5677.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5682 = floor(_e5681);
                    let _e5683 = (_e5681 - _e5682);
                    let _e5685 = i32(_e5682.x);
                    let _e5687 = i32(_e5682.y);
                    phi_23726_ = _e5685;
                    if (_e5685 < 0i) {
                        phi_23726_ = (_e5685 + _e5677.z);
                    }
                    let _e5692 = phi_23726_;
                    phi_23727_ = _e5692;
                    if (_e5692 >= _e5677.z) {
                        phi_23727_ = (_e5692 - _e5677.z);
                    }
                    let _e5697 = phi_23727_;
                    let _e5698 = (_e5697 + 1i);
                    let _e5700 = select(_e5698, 0i, (_e5698 == _e5677.z));
                    let _e5704 = min((_e5687 + 1i), (_e5677.w - 1i));
                    let _e5705 = max(_e5687, 0i);
                    let _e5706 = _e5677.xy;
                    let _e5709 = textureLoad(global_4, (_e5706 + vec2<i32>(_e5697, _e5705)), 0i);
                    let _e5713 = textureLoad(global_4, (_e5706 + vec2<i32>(_e5700, _e5705)), 0i);
                    let _e5717 = textureLoad(global_4, (_e5706 + vec2<i32>(_e5697, _e5704)), 0i);
                    let _e5721 = textureLoad(global_4, (_e5706 + vec2<i32>(_e5700, _e5704)), 0i);
                    let _e5724 = vec3(_e5683.x);
                    let _e5736 = global.member_29[1u];
                    phi_23733_ = (mix(mix(mix(_e5654.xyz, _e5658.xyz, _e5669), mix(_e5662.xyz, _e5666.xyz, _e5669), vec3(_e5628.y)), mix(mix(_e5709.xyz, _e5713.xyz, _e5724), mix(_e5717.xyz, _e5721.xyz, _e5724), vec3(_e5683.y)), vec3((_e5618 - f32(_e5620)))) * _e5736);
                } else {
                    let _e5741 = global.member_9;
                    let _e5744 = global.member_8;
                    let _e5753 = global.member_8[3u];
                    phi_23733_ = mix((mix(_e5741.xyz, _e5744.xyz, vec3(((reflect(-(_e1280), _e3866).y * 0.5f) + 0.5f))) * _e5753), _e4172, vec3(_e3843));
                }
                let _e5758 = phi_23733_;
                let _e5760 = reflect(-(_e1280), _e3866);
                phi_23815_ = vec3<f32>(0f, 0f, 0f);
                phi_23749_ = 0f;
                phi_23748_ = 0i;
                loop {
                    let _e5763 = phi_23815_;
                    let _e5765 = phi_23749_;
                    let _e5767 = phi_23748_;
                    local_48 = _e5765;
                    local_49 = _e5763;
                    if (_e5767 < i32(_e4311)) {
                        if (_e5765 > 0.999f) {
                            break;
                        }
                        let _e5770 = (_e5767 * 8i);
                        let _e5773 = global_3.member[_e5770];
                        let _e5774 = bitcast<vec4<f32>>(_e5773);
                        let _e5778 = global_3.member[(_e5770 + 1i)];
                        let _e5779 = bitcast<vec4<f32>>(_e5778);
                        let _e5783 = global_3.member[(_e5770 + 2i)];
                        let _e5784 = bitcast<vec4<f32>>(_e5783);
                        let _e5785 = _e5774.xyz;
                        let _e5789 = _e5779.xyz;
                        let _e5793 = _e5784.xyz;
                        let _e5797 = vec3<f32>((dot(_e5785, _e1278) + _e5774.w), (dot(_e5789, _e1278) + _e5779.w), (dot(_e5793, _e1278) + _e5784.w));
                        let _e5801 = global_3.member[(_e5770 + 3i)];
                        let _e5802 = bitcast<vec4<f32>>(_e5801);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5807 = (_e5802.xyz - abs(_e5797));
                                let _e5812 = min(_e5807.x, min(_e5807.y, _e5807.z));
                                if (_e5812 <= 0f) {
                                    phi_23750_ = 0f;
                                    break;
                                }
                                if (_e5802.w <= 0f) {
                                    phi_23750_ = 1f;
                                    break;
                                }
                                let _e5816 = min((_e5812 / _e5802.w), 1f);
                                phi_23750_ = ((_e5816 * _e5816) * (3f - (2f * _e5816)));
                                break;
                            }
                        }
                        let _e5822 = phi_23750_;
                        if (_e5822 <= 0f) {
                            phi_24654_ = _e5763;
                            phi_24653_ = _e5765;
                            continue;
                        }
                        let _e5827 = global_3.member[(_e5770 + 4i)];
                        let _e5828 = bitcast<vec4<f32>>(_e5827);
                        let _e5832 = global_3.member[(_e5770 + 5i)];
                        let _e5833 = bitcast<vec4<f32>>(_e5832);
                        let _e5837 = vec3<f32>(dot(_e5785, _e5760), dot(_e5789, _e5760), dot(_e5793, _e5760));
                        if (_e5828.w > 0.5f) {
                            let _e5840 = _e5828.xyz;
                            let _e5842 = -(_e5840);
                            let _e5843 = clamp(_e5797, _e5842, _e5840);
                            let _e5847 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e5837));
                            let _e5851 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e5842, _e5840, step(vec3<f32>(0f, 0f, 0f), _e5837)) - _e5843) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e5837, _e5847)), _e5847);
                            let _e5860 = ((_e5843 + (_e5837 * max(min(_e5851.x, min(_e5851.y, _e5851.z)), 0f))) - _e5833.xyz);
                            if (dot(_e5860, _e5860) > 0.000000000001f) {
                                phi_23751_ = normalize(_e5860);
                            } else {
                                phi_23751_ = _e5837;
                            }
                            let _e5865 = phi_23751_;
                            phi_23752_ = _e5865;
                        } else {
                            phi_23752_ = _e5837;
                        }
                        let _e5867 = phi_23752_;
                        let _e5872 = global_3.member[(_e5770 + 6i)][0u];
                        let _e5873 = bitcast<i32>(_e5872);
                        let _e5884 = vec2<f32>(((atan2(_e5867.x, -(_e5867.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e5867.y, -1f, 1f)) * 0.31830987f));
                        let _e5885 = (_e3843 * 5f);
                        let _e5887 = min(i32(_e5885), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5889 = local_8[_e5887];
                        let _e5891 = (_e5873 + _e5889.x);
                        let _e5895 = ((_e5884 * vec2<f32>(_e5889.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5896 = floor(_e5895);
                        let _e5897 = (_e5895 - _e5896);
                        let _e5899 = i32(_e5896.x);
                        let _e5901 = i32(_e5896.y);
                        phi_23753_ = _e5899;
                        if (_e5899 < 0i) {
                            phi_23753_ = (_e5899 + _e5889.y);
                        }
                        let _e5906 = phi_23753_;
                        phi_23754_ = _e5906;
                        if (_e5906 >= _e5889.y) {
                            phi_23754_ = (_e5906 - _e5889.y);
                        }
                        let _e5911 = phi_23754_;
                        let _e5912 = (_e5911 + 1i);
                        let _e5914 = select(_e5912, 0i, (_e5912 == _e5889.y));
                        let _e5921 = (_e5891 + (max(_e5901, 0i) * _e5889.y));
                        let _e5922 = (_e5921 + _e5911);
                        let _e5927 = global_3.member[(_e5922 >> bitcast<u32>(1i))];
                        if ((_e5922 & 1i) == 0i) {
                            phi_23760_ = _e5927.xy;
                        } else {
                            phi_23760_ = _e5927.zw;
                        }
                        let _e5933 = phi_23760_;
                        let _e5935 = unpack2x16float(_e5933.x);
                        let _e5942 = (_e5921 + _e5914);
                        let _e5947 = global_3.member[(_e5942 >> bitcast<u32>(1i))];
                        if ((_e5942 & 1i) == 0i) {
                            phi_23762_ = _e5947.xy;
                        } else {
                            phi_23762_ = _e5947.zw;
                        }
                        let _e5953 = phi_23762_;
                        let _e5955 = unpack2x16float(_e5953.x);
                        let _e5963 = (_e5891 + (min((_e5901 + 1i), (_e5889.z - 1i)) * _e5889.y));
                        let _e5964 = (_e5963 + _e5911);
                        let _e5969 = global_3.member[(_e5964 >> bitcast<u32>(1i))];
                        if ((_e5964 & 1i) == 0i) {
                            phi_23765_ = _e5969.xy;
                        } else {
                            phi_23765_ = _e5969.zw;
                        }
                        let _e5975 = phi_23765_;
                        let _e5977 = unpack2x16float(_e5975.x);
                        let _e5984 = (_e5963 + _e5914);
                        let _e5989 = global_3.member[(_e5984 >> bitcast<u32>(1i))];
                        if ((_e5984 & 1i) == 0i) {
                            phi_23766_ = _e5989.xy;
                        } else {
                            phi_23766_ = _e5989.zw;
                        }
                        let _e5995 = phi_23766_;
                        let _e5997 = unpack2x16float(_e5995.x);
                        let _e6005 = vec3(_e5897.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6013 = local_7[(_e5887 + 1i)];
                        let _e6015 = (_e5873 + _e6013.x);
                        let _e6019 = ((_e5884 * vec2<f32>(_e6013.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6020 = floor(_e6019);
                        let _e6021 = (_e6019 - _e6020);
                        let _e6023 = i32(_e6020.x);
                        let _e6025 = i32(_e6020.y);
                        phi_23767_ = _e6023;
                        if (_e6023 < 0i) {
                            phi_23767_ = (_e6023 + _e6013.y);
                        }
                        let _e6030 = phi_23767_;
                        phi_23768_ = _e6030;
                        if (_e6030 >= _e6013.y) {
                            phi_23768_ = (_e6030 - _e6013.y);
                        }
                        let _e6035 = phi_23768_;
                        let _e6036 = (_e6035 + 1i);
                        let _e6038 = select(_e6036, 0i, (_e6036 == _e6013.y));
                        let _e6045 = (_e6015 + (max(_e6025, 0i) * _e6013.y));
                        let _e6046 = (_e6045 + _e6035);
                        let _e6051 = global_3.member[(_e6046 >> bitcast<u32>(1i))];
                        if ((_e6046 & 1i) == 0i) {
                            phi_23774_ = _e6051.xy;
                        } else {
                            phi_23774_ = _e6051.zw;
                        }
                        let _e6057 = phi_23774_;
                        let _e6059 = unpack2x16float(_e6057.x);
                        let _e6066 = (_e6045 + _e6038);
                        let _e6071 = global_3.member[(_e6066 >> bitcast<u32>(1i))];
                        if ((_e6066 & 1i) == 0i) {
                            phi_23776_ = _e6071.xy;
                        } else {
                            phi_23776_ = _e6071.zw;
                        }
                        let _e6077 = phi_23776_;
                        let _e6079 = unpack2x16float(_e6077.x);
                        let _e6087 = (_e6015 + (min((_e6025 + 1i), (_e6013.z - 1i)) * _e6013.y));
                        let _e6088 = (_e6087 + _e6035);
                        let _e6093 = global_3.member[(_e6088 >> bitcast<u32>(1i))];
                        if ((_e6088 & 1i) == 0i) {
                            phi_23779_ = _e6093.xy;
                        } else {
                            phi_23779_ = _e6093.zw;
                        }
                        let _e6099 = phi_23779_;
                        let _e6101 = unpack2x16float(_e6099.x);
                        let _e6108 = (_e6087 + _e6038);
                        let _e6113 = global_3.member[(_e6108 >> bitcast<u32>(1i))];
                        if ((_e6108 & 1i) == 0i) {
                            phi_23780_ = _e6113.xy;
                        } else {
                            phi_23780_ = _e6113.zw;
                        }
                        let _e6119 = phi_23780_;
                        let _e6121 = unpack2x16float(_e6119.x);
                        let _e6129 = vec3(_e6021.x);
                        let _e6142 = (_e5822 * (1f - _e5765));
                        phi_24654_ = (_e5763 + ((mix(mix(mix(vec3<f32>(_e5935.x, _e5935.y, unpack2x16float(_e5933.y).x), vec3<f32>(_e5955.x, _e5955.y, unpack2x16float(_e5953.y).x), _e6005), mix(vec3<f32>(_e5977.x, _e5977.y, unpack2x16float(_e5975.y).x), vec3<f32>(_e5997.x, _e5997.y, unpack2x16float(_e5995.y).x), _e6005), vec3(_e5897.y)), mix(mix(vec3<f32>(_e6059.x, _e6059.y, unpack2x16float(_e6057.y).x), vec3<f32>(_e6079.x, _e6079.y, unpack2x16float(_e6077.y).x), _e6129), mix(vec3<f32>(_e6101.x, _e6101.y, unpack2x16float(_e6099.y).x), vec3<f32>(_e6121.x, _e6121.y, unpack2x16float(_e6119.y).x), _e6129), vec3(_e6021.y)), vec3((_e5885 - f32(_e5887)))) * _e5833.w) * _e6142));
                        phi_24653_ = (_e5765 + _e6142);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6147 = phi_24654_;
                        let _e6149 = phi_24653_;
                        phi_23815_ = _e6147;
                        phi_23749_ = _e6149;
                        phi_23748_ = (_e5767 + 1i);
                    }
                }
                let _e6152 = local_48;
                let _e6156 = local_49;
                let _e6157 = (_e6156 + (_e5758 * (1f - _e6152)));
                phi_4986_ = _e1711;
                if _e1711 {
                    let _e6160 = global.member_33[2u];
                    phi_4986_ = (_e6160 > 0.5f);
                }
                let _e6163 = phi_4986_;
                phi_23925_ = _e6157;
                if _e6163 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6166 = global.member_31;
                            let _e6167 = _e6166.xyz;
                            let _e6170 = global.member_33[0u];
                            let _e6175 = global.member_31[3u];
                            let _e6184 = global.member_32[1u];
                            let _e6190 = global.member_32[0u];
                            let _e6193 = (((_e6190 * (1f - smoothstep((_e6170 * 0.5f), _e6170, abs((dot(_e6167, _e1278) - _e6175))))) * smoothstep(0.5f, 0.9f, dot(_e1285, _e6167))) * (1f - smoothstep((_e6184 * 0.5f), _e6184, _e3843)));
                            if (_e6193 <= 0f) {
                                phi_23891_ = _e6157;
                                break;
                            }
                            let _e6200 = global.member_32[3u];
                            let _e6202 = (_e1278 + ((_e1270 - (_e6167 * dot(_e1270, _e6167))) * _e6200));
                            let _e6204 = global.member_30;
                            let _e6209 = (_e6204 * vec4<f32>(_e6202.x, _e6202.y, _e6202.z, 1f));
                            let _e6221 = global.member_32[2u];
                            phi_23890_ = 0f;
                            phi_23889_ = vec3<f32>(0f, 0f, 0f);
                            phi_23888_ = 0i;
                            loop {
                                let _e6224 = phi_23890_;
                                let _e6226 = phi_23889_;
                                let _e6228 = phi_23888_;
                                local_50 = _e6226;
                                local_51 = _e6224;
                                if (_e6228 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6230 = f32(_e6228);
                                    let _e6235 = (_e6230 * 2.3999631f);
                                    let _e6239 = global.member_33[1u];
                                    let _e6244 = ((((vec2<f32>(_e6209.x, -(_e6209.y)) / vec2(_e6209.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6235) * _e6239), sin(_e6235)) * (sqrt(((_e6230 + 0.5f) * 0.083333336f)) * (_e6221 * _e3843))));
                                    let _e6246 = min(_e6244, (vec2<f32>(1f, 1f) - _e6244));
                                    let _e6250 = smoothstep(0f, 0.04f, min(_e6246.x, _e6246.y));
                                    let _e6252 = textureSampleLevel(global_23, global_5, clamp(_e6244, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6253 = _e6252.xyz;
                                    phi_23890_ = (_e6224 + (_e6252.w * _e6250));
                                    phi_23889_ = (_e6226 + ((_e6253 / (vec3<f32>(1f, 1f, 1f) - min(_e6253, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6250));
                                    phi_23888_ = (_e6228 + 1i);
                                }
                            }
                            let _e6264 = local_50;
                            let _e6267 = local_51;
                            phi_23891_ = mix(_e6157, ((_e6264 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6157 * (1f - (_e6267 * 0.083333336f)))), vec3(_e6193));
                            break;
                        }
                    }
                    let _e6275 = phi_23891_;
                    phi_23925_ = _e6275;
                }
                let _e6277 = phi_23925_;
                phi_23924_ = _e6277;
            }
            let _e6279 = phi_23924_;
            phi_24161_ = (_e4308 + (((_e4303 * (_e5593 - _e4172)) + (_e4301 * (_e6279 - _e4296))) * _e1797));
        }
        let _e6288 = phi_24161_;
        let _e6291 = global.member_13[3u];
        phi_24231_ = _e6288;
        if (_e6291 > 0.5f) {
            let _e6294 = global.member_11;
            let _e6299 = global.member_11[3u];
            let _e6301 = global_20;
            let _e6304 = global.member_12;
            let _e6309 = global.member_13;
            let _e6312 = clamp(floor((_e6301.xy * _e6304.xy)), vec2<f32>(0f, 0f), (_e6309.xy - vec2<f32>(1f, 1f)));
            let _e6317 = global.member_12[2u];
            let _e6321 = global.member_12[3u];
            let _e6326 = global.member_13[2u];
            let _e6331 = global.member_13[1u];
            let _e6337 = global.member_13[0u];
            let _e6341 = u32(((((clamp(floor(((log2(max((dot(_e6294.xyz, _e1278) + _e6299), 0.000001f)) * _e6317) + _e6321)), 0f, (_e6326 - 1f)) * _e6331) + _e6312.y) * _e6337) + _e6312.x));
            let _e6348 = global_21.member[(_e6341 >> bitcast<u32>(2i))][(_e6341 & 3u)];
            let _e6349 = (_e6348 & 65535u);
            phi_24160_ = _e6288;
            phi_24026_ = _e6349;
            loop {
                let _e6353 = phi_24160_;
                let _e6355 = phi_24026_;
                local_66 = _e6353;
                if (_e6355 < (_e6349 + (_e6348 >> bitcast<u32>(16i)))) {
                    let _e6358 = (_e6355 / 3u);
                    let _e6365 = global_22.member[(_e6358 >> bitcast<u32>(2i))][(_e6358 & 3u)];
                    let _e6371 = ((_e6365 >> bitcast<u32>(((_e6355 - (_e6358 * 3u)) * 10u))) & 1023u);
                    let _e6374 = global_16.member[_e6371];
                    let _e6376 = (_e6374.xyz - _e1278);
                    let _e6377 = dot(_e6376, _e6376);
                    let _e6379 = (_e6377 * _e6374.w);
                    let _e6382 = clamp((1f - (_e6379 * _e6379)), 0f, 1f);
                    let _e6385 = (_e6376 * inverseSqrt(max(_e6377, 0.00000001f)));
                    let _e6388 = global_18.member[_e6371];
                    let _e6391 = global_19.member[_e6371];
                    let _e6399 = clamp(((dot(-(_e6385), _e6391.xyz) * _e6388.w) + _e6391.w), 0f, 1f);
                    let _e6406 = (_e6388.xyz * ((((_e6382 * _e6382) * _e6399) * _e6399) / max(_e6377, 0.0001f)));
                    phi_24158_ = _e6406;
                    if _e1288 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6410 = global.member_21[2u];
                                let _e6411 = u32(_e6410);
                                if (_e6371 < _e6411) {
                                    let _e6415 = global.member_26[_e6371];
                                    let _e6418 = global.member_15[_e6371];
                                    let _e6427 = (_e6415.z * max((_e6418 * vec4<f32>(_e1278.x, _e1278.y, _e1278.z, 1f)).w, 0f));
                                    let _e6430 = global.member_25[0u];
                                    let _e6436 = global.member_25[1u];
                                    let _e6439 = ((_e1278 + (_e1285 * (_e6427 * _e6430))) + (_e6385 * (_e6427 * _e6436)));
                                    let _e6444 = (_e6418 * vec4<f32>(_e6439.x, _e6439.y, _e6439.z, 1f));
                                    if (_e6444.w <= 0f) {
                                        phi_24053_ = 1f;
                                        break;
                                    }
                                    let _e6449 = (_e6444.xyz / vec3(_e6444.w));
                                    let _e6451 = (_e6449.x < 0f);
                                    phi_17084_ = _e6451;
                                    if !(_e6451) {
                                        phi_17084_ = (_e6449.x > 1f);
                                    }
                                    let _e6455 = phi_17084_;
                                    phi_17091_ = _e6455;
                                    if !(_e6455) {
                                        phi_17091_ = (_e6449.y < 0f);
                                    }
                                    let _e6460 = phi_17091_;
                                    phi_17098_ = _e6460;
                                    if !(_e6460) {
                                        phi_17098_ = (_e6449.y > 1f);
                                    }
                                    let _e6465 = phi_17098_;
                                    phi_17105_ = _e6465;
                                    if !(_e6465) {
                                        phi_17105_ = (_e6449.z > 1f);
                                    }
                                    let _e6470 = phi_17105_;
                                    if _e6470 {
                                        phi_24053_ = 1f;
                                        break;
                                    }
                                    let _e6473 = _e6415.xy;
                                    let _e6475 = global.member_23;
                                    let _e6476 = _e6475.zw;
                                    let _e6478 = global.member_22;
                                    let _e6479 = _e6478.xy;
                                    let _e6480 = (_e6479 * 0.5f);
                                    let _e6482 = (_e6473 + (_e6449.xy * _e6476));
                                    let _e6483 = (_e6473 + _e6480);
                                    let _e6485 = ((_e6473 + _e6476) - _e6480);
                                    let _e6490 = vec4<f32>(_e6483.x, _e6483.y, _e6485.x, _e6485.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6494 = global.member_22[2u];
                                            let _e6495 = i32(_e6494);
                                            if (_e6495 <= 0i) {
                                                let _e6499 = clamp(_e6482, _e6490.xy, _e6490.zw);
                                                let _e6504 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6499.x, _e6499.y, _e6449.z).xy, _e6449.z);
                                                phi_24052_ = _e6504;
                                                break;
                                            }
                                            let _e6506 = ((_e6482 / _e6479) + vec2<f32>(0.5f, 0.5f));
                                            let _e6507 = floor(_e6506);
                                            let _e6508 = (_e6506 - _e6507);
                                            let _e6510 = (_e6495 == 1i);
                                            if _e6510 {
                                                let _e6511 = (_e6508 * 2f);
                                                local_3[0i] = (vec2<f32>(3f, 3f) - _e6511);
                                                local_3[1i] = (vec2<f32>(1f, 1f) + _e6511);
                                                let _e6517 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(2f, 2f) - _e6508) / _e6517) - vec2<f32>(1f, 1f));
                                                let _e6521 = local_3[1i];
                                                local_4[1i] = ((_e6508 / _e6521) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e6525 = (_e6508 * 3f);
                                                local_3[0i] = (vec2<f32>(4f, 4f) - _e6525);
                                                local_3[1i] = vec2<f32>(7f, 7f);
                                                local_3[2i] = (vec2<f32>(1f, 1f) + _e6525);
                                                let _e6533 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6508 * 2f)) / _e6533) - vec2<f32>(2f, 2f));
                                                let _e6538 = local_3[1i];
                                                local_4[1i] = ((vec2<f32>(3f, 3f) + _e6508) / _e6538);
                                                let _e6541 = local_3[2i];
                                                local_4[2i] = ((_e6508 / _e6541) + vec2<f32>(2f, 2f));
                                            }
                                            let _e6546 = select(3i, 2i, _e6510);
                                            phi_24045_ = 0f;
                                            phi_24042_ = 0i;
                                            loop {
                                                let _e6548 = phi_24045_;
                                                let _e6550 = phi_24042_;
                                                local_52 = _e6548;
                                                if (_e6550 < _e6546) {
                                                    phi_24051_ = _e6548;
                                                    phi_24048_ = 0i;
                                                    loop {
                                                        let _e6553 = phi_24051_;
                                                        let _e6555 = phi_24048_;
                                                        local_64 = _e6553;
                                                        if (_e6555 < _e6546) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6559 = local_4[_e6555][0u];
                                                            let _e6562 = local_4[_e6550][1u];
                                                            let _e6568 = clamp((_e6479 * ((_e6507 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6559, _e6562))), _e6490.xy, _e6490.zw);
                                                            let _e6571 = local_3[_e6555][0u];
                                                            let _e6574 = local_3[_e6550][1u];
                                                            let _e6580 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6568.x, _e6568.y, _e6449.z).xy, _e6449.z);
                                                            phi_24051_ = (_e6553 + ((_e6571 * _e6574) * _e6580));
                                                            phi_24048_ = (_e6555 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8544 = local_64;
                                                    phi_24045_ = _e8544;
                                                    phi_24042_ = (_e6550 + 1i);
                                                }
                                            }
                                            let _e6586 = local_52;
                                            phi_24052_ = (_e6586 * select(0.0069444445f, 0.0625f, _e6510));
                                            break;
                                        }
                                    }
                                    let _e6589 = phi_24052_;
                                    phi_24053_ = _e6589;
                                    break;
                                }
                                let _e6590 = (_e6371 - _e6411);
                                let _e6593 = global.member_21[3u];
                                if (_e6590 >= u32(_e6593)) {
                                    phi_24053_ = 1f;
                                    break;
                                }
                                let _e6598 = global.member_27[_e6590];
                                let _e6601 = global.member_28[_e6590];
                                let _e6603 = _e6598.xyz;
                                let _e6606 = (_e6598.w * length((_e1278 - _e6603)));
                                let _e6609 = global.member_25[0u];
                                let _e6615 = global.member_25[1u];
                                let _e6619 = (((_e1278 + (_e1285 * (_e6606 * _e6609))) + (_e6385 * (_e6606 * _e6615))) - _e6603);
                                let _e6620 = abs(_e6619);
                                let _e6623 = (_e6620.x >= _e6620.y);
                                phi_17175_ = _e6623;
                                if _e6623 {
                                    phi_17175_ = (_e6620.x >= _e6620.z);
                                }
                                let _e6627 = phi_17175_;
                                if _e6627 {
                                    phi_24029_ = select(1i, 0i, (_e6619.x > 0f));
                                    phi_24027_ = _e6620.x;
                                } else {
                                    let _e6632 = (_e6620.y >= _e6620.z);
                                    if _e6632 {
                                        phi_24030_ = select(3i, 2i, (_e6619.y > 0f));
                                    } else {
                                        phi_24030_ = select(5i, 4i, (_e6619.z > 0f));
                                    }
                                    let _e6640 = phi_24030_;
                                    phi_24029_ = _e6640;
                                    phi_24027_ = select(_e6620.z, _e6620.y, _e6632);
                                }
                                let _e6643 = phi_24029_;
                                let _e6645 = phi_24027_;
                                if (_e6645 <= 0f) {
                                    phi_24053_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e6648 = local_5[_e6643];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e6651 = local_6[_e6643];
                                let _e6656 = global.member_24[2u];
                                let _e6659 = (vec2<f32>(dot(_e6619, _e6648), dot(_e6619, _e6651)) / vec2((_e6645 * _e6656)));
                                let _e6663 = (_e6601.z + (_e6601.w / _e6645));
                                if (_e6663 > 1f) {
                                    phi_24053_ = 1f;
                                    break;
                                }
                                let _e6678 = global.member_24;
                                let _e6679 = _e6678.xy;
                                let _e6681 = (_e6601.xy + (vec2<f32>(f32((_e6643 - (i32(floor((f32(_e6643) / f32(3i)))) * 3i))), f32((_e6643 / 3i))) * _e6679));
                                let _e6690 = global.member_22;
                                let _e6691 = _e6690.xy;
                                let _e6692 = (_e6691 * 0.5f);
                                let _e6694 = (_e6681 + (vec2<f32>((0.5f + (0.5f * _e6659.x)), (0.5f - (0.5f * _e6659.y))) * _e6679));
                                let _e6695 = (_e6681 + _e6692);
                                let _e6697 = ((_e6681 + _e6679) - _e6692);
                                let _e6702 = vec4<f32>(_e6695.x, _e6695.y, _e6697.x, _e6697.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e6706 = global.member_22[2u];
                                        let _e6707 = i32(_e6706);
                                        if (_e6707 <= 0i) {
                                            let _e6711 = clamp(_e6694, _e6702.xy, _e6702.zw);
                                            let _e6716 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6711.x, _e6711.y, _e6663).xy, _e6663);
                                            phi_24041_ = _e6716;
                                            break;
                                        }
                                        let _e6718 = ((_e6694 / _e6691) + vec2<f32>(0.5f, 0.5f));
                                        let _e6719 = floor(_e6718);
                                        let _e6720 = (_e6718 - _e6719);
                                        let _e6722 = (_e6707 == 1i);
                                        if _e6722 {
                                            let _e6723 = (_e6720 * 2f);
                                            local_1[0i] = (vec2<f32>(3f, 3f) - _e6723);
                                            local_1[1i] = (vec2<f32>(1f, 1f) + _e6723);
                                            let _e6729 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(2f, 2f) - _e6720) / _e6729) - vec2<f32>(1f, 1f));
                                            let _e6733 = local_1[1i];
                                            local_2[1i] = ((_e6720 / _e6733) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e6737 = (_e6720 * 3f);
                                            local_1[0i] = (vec2<f32>(4f, 4f) - _e6737);
                                            local_1[1i] = vec2<f32>(7f, 7f);
                                            local_1[2i] = (vec2<f32>(1f, 1f) + _e6737);
                                            let _e6745 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(3f, 3f) - (_e6720 * 2f)) / _e6745) - vec2<f32>(2f, 2f));
                                            let _e6750 = local_1[1i];
                                            local_2[1i] = ((vec2<f32>(3f, 3f) + _e6720) / _e6750);
                                            let _e6753 = local_1[2i];
                                            local_2[2i] = ((_e6720 / _e6753) + vec2<f32>(2f, 2f));
                                        }
                                        let _e6758 = select(3i, 2i, _e6722);
                                        phi_24034_ = 0f;
                                        phi_24031_ = 0i;
                                        loop {
                                            let _e6760 = phi_24034_;
                                            let _e6762 = phi_24031_;
                                            local_53 = _e6760;
                                            if (_e6762 < _e6758) {
                                                phi_24040_ = _e6760;
                                                phi_24037_ = 0i;
                                                loop {
                                                    let _e6765 = phi_24040_;
                                                    let _e6767 = phi_24037_;
                                                    local_65 = _e6765;
                                                    if (_e6767 < _e6758) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6771 = local_2[_e6767][0u];
                                                        let _e6774 = local_2[_e6762][1u];
                                                        let _e6780 = clamp((_e6691 * ((_e6719 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6771, _e6774))), _e6702.xy, _e6702.zw);
                                                        let _e6783 = local_1[_e6767][0u];
                                                        let _e6786 = local_1[_e6762][1u];
                                                        let _e6792 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6780.x, _e6780.y, _e6663).xy, _e6663);
                                                        phi_24040_ = (_e6765 + ((_e6783 * _e6786) * _e6792));
                                                        phi_24037_ = (_e6767 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8556 = local_65;
                                                phi_24034_ = _e8556;
                                                phi_24031_ = (_e6762 + 1i);
                                            }
                                        }
                                        let _e6798 = local_53;
                                        phi_24041_ = (_e6798 * select(0.0069444445f, 0.0625f, _e6722));
                                        break;
                                    }
                                }
                                let _e6801 = phi_24041_;
                                phi_24053_ = _e6801;
                                break;
                            }
                        }
                        let _e6803 = phi_24053_;
                        phi_24158_ = (_e6406 * _e6803);
                    }
                    let _e6806 = phi_24158_;
                    let _e6808 = normalize((_e6385 + _e1280));
                    let _e6810 = clamp(dot(_e1270, _e6385), 0f, 1f);
                    let _e6812 = clamp(dot(_e1270, _e6808), 0f, 1f);
                    let _e6818 = (_e3848 + (_e3885 * pow((1f - clamp(dot(_e1280, _e6808), 0f, 1f)), 5f)));
                    let _e6821 = (((_e6812 * _e6812) * _e3890) + 1f);
                    local_63 = (_e6353 + (((((vec3<f32>(1f, 1f, 1f) - _e6818) * _e3846) + ((_e6818 * ((_e3888 / ((3.1415927f * _e6821) * _e6821)) * (0.5f / max(((_e6810 * _e3900) + (_e3880 * sqrt((((_e6810 * _e6810) * _e3897) + _e3888)))), 0.00001f)))) * 3.1415927f)) * _e6810) * _e6806));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8536 = local_63;
                    phi_24160_ = _e8536;
                    phi_24026_ = (_e6355 + bitcast<u32>(1i));
                }
            }
            let _e8566 = local_66;
            phi_24231_ = _e8566;
        }
        let _e6846 = phi_24231_;
        phi_24227_ = _e6846;
    }
    let _e6848 = phi_24227_;
    let _e6851 = global_8.member_1[1u];
    let _e6855 = global_8.member_5;
    let _e6857 = textureSample(global_32, global_5, _e292);
    let _e6860 = global_29;
    let _e6865 = global_31[2u];
    let _e6869 = -(length(_e1279));
    let _e6872 = global.member_7[3u];
    let _e6878 = global.member_9[3u];
    phi_24313_ = (1f - exp((_e6869 * _e6872)));
    if (_e6878 != 0f) {
        let _e6882 = (_e6878 * (_e1278 - _e1277).y);
        if (abs(_e6882) < 0.0001f) {
            phi_24310_ = (1f - (0.5f * _e6882));
        } else {
            phi_24310_ = ((1f - exp(min(-(_e6882), 60f))) / _e6882);
        }
        let _e6893 = phi_24310_;
        let _e6897 = global.member_6[1u];
        let _e6900 = global.member_6[3u];
        phi_24313_ = (1f - exp(((_e6869 * (_e6872 * exp(min((-(_e6878) * (_e6897 - _e6900)), 30f)))) * _e6893)));
    }
    let _e6911 = phi_24313_;
    let _e6913 = global.member_7;
    let _e6919 = global.member_34[2u];
    phi_24360_ = mix((mix(_e6848, _e1703, vec3(_e6851)) + (((_e6855.xyz * _e6857.xyz) * (vec3<f32>(1f, 1f, 1f) + _e6860.yzw)) * _e6865)), _e6913.xyz, vec3(_e6911));
    if (_e6919 > 0.5f) {
        let _e6923 = global.member_29[0u];
        if (_e6923 > 0.5f) {
            let _e6926 = global.member_29;
            let _e6933 = ((_e6926.z * _e1270.x) - (_e6926.w * _e1270.z));
            let _e6937 = ((_e6926.w * _e1270.x) + (_e6926.z * _e1270.z));
            let _e6941 = (1.092548f * _e6933);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1270.y), (0.488603f * _e6937), (0.488603f * _e6933), (_e6941 * _e1270.y), ((1.092548f * _e1270.y) * _e6937), (0.315392f * (((3f * _e6937) * _e6937) - 1f)), (_e6941 * _e6937), (0.546274f * ((_e6933 * _e6933) - (_e1270.y * _e1270.y))));
            phi_24323_ = vec3<f32>(0f, 0f, 0f);
            phi_24322_ = 0i;
            loop {
                let _e6956 = phi_24323_;
                let _e6958 = phi_24322_;
                local_54 = _e6956;
                if (_e6958 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e6962 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e6958, 0i)), 0i);
                    let _e6965 = local[_e6958];
                    phi_24323_ = (_e6956 + (_e6962.xyz * _e6965));
                    phi_24322_ = (_e6958 + 1i);
                }
            }
            let _e6970 = local_54;
            let _e6974 = global.member_29[1u];
            phi_24324_ = (max(_e6970, vec3<f32>(0f, 0f, 0f)) * _e6974);
        } else {
            let _e6977 = global.member_9;
            let _e6980 = global.member_8;
            let _e6989 = global.member_8[3u];
            phi_24324_ = (mix(_e6977.xyz, _e6980.xyz, vec3(((_e1270.y * 0.5f) + 0.5f))) * _e6989);
        }
        let _e6992 = phi_24324_;
        let _e6995 = global.member_34[1u];
        phi_24329_ = _e6992;
        if (_e6995 > 0.5f) {
            let _e7000 = global.member_34[0u];
            phi_24328_ = _e6992;
            phi_24327_ = 0i;
            loop {
                let _e7003 = phi_24328_;
                let _e7005 = phi_24327_;
                local_67 = _e7003;
                if (_e7005 < i32(_e6995)) {
                    let _e7008 = (8i * (i32(_e7000) + _e7005));
                    let _e7012 = global_3.member[(_e7008 + 3i)];
                    let _e7013 = bitcast<vec4<f32>>(_e7012);
                    let _e7016 = global_3.member[_e7008];
                    let _e7017 = bitcast<vec4<f32>>(_e7016);
                    let _e7021 = global_3.member[(_e7008 + 1i)];
                    let _e7022 = bitcast<vec4<f32>>(_e7021);
                    let _e7026 = global_3.member[(_e7008 + 2i)];
                    let _e7027 = bitcast<vec4<f32>>(_e7026);
                    let _e7028 = _e7017.xyz;
                    let _e7032 = _e7022.xyz;
                    let _e7036 = _e7027.xyz;
                    let _e7040 = vec3<f32>((dot(_e7028, _e1278) + _e7017.w), (dot(_e7032, _e1278) + _e7022.w), (dot(_e7036, _e1278) + _e7027.w));
                    let _e7041 = _e7013.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7045 = (_e7041 - abs(_e7040));
                            let _e7050 = min(_e7045.x, min(_e7045.y, _e7045.z));
                            if (_e7050 <= 0f) {
                                phi_24515_ = 0f;
                                break;
                            }
                            if (_e7013.w <= 0f) {
                                phi_24515_ = 1f;
                                break;
                            }
                            let _e7054 = min((_e7050 / _e7013.w), 1f);
                            phi_24515_ = ((_e7054 * _e7054) * (3f - (2f * _e7054)));
                            break;
                        }
                    }
                    let _e7060 = phi_24515_;
                    if (_e7060 <= 0f) {
                        phi_24683_ = _e7003;
                        continue;
                    }
                    let _e7065 = global_3.member[(_e7008 + 4i)];
                    let _e7067 = bitcast<vec4<f32>>(_e7065).xyz;
                    let _e7071 = global_3.member[(_e7008 + 5i)];
                    let _e7072 = bitcast<vec4<f32>>(_e7071);
                    let _e7077 = global_3.member[(_e7008 + 6i)][0u];
                    let _e7078 = bitcast<i32>(_e7077);
                    let _e7079 = dot(_e7028, _e1270);
                    let _e7080 = dot(_e7032, _e1270);
                    let _e7081 = dot(_e7036, _e1270);
                    let _e7082 = vec3<f32>(_e7079, _e7080, _e7081);
                    let _e7088 = ((_e1278 + (_e1270 * _e7072.x)) + (_e1280 * _e7072.y));
                    let _e7103 = clamp(((((vec3<f32>((dot(_e7028, _e7088) + _e7017.w), (dot(_e7032, _e7088) + _e7022.w), (dot(_e7036, _e7088) + _e7027.w)) + _e7041) / max((_e7041 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7067) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7067 - vec3<f32>(1f, 1f, 1f)));
                    let _e7104 = vec3<i32>(_e7067);
                    let _e7108 = min(vec3<i32>(_e7103), max((_e7104 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7110 = (_e7103 - vec3<f32>(_e7108));
                    let _e7111 = (0.488603f * _e7080);
                    let _e7112 = (0.488603f * _e7081);
                    let _e7113 = (0.488603f * _e7079);
                    let _e7114 = (1.092548f * _e7079);
                    let _e7115 = (_e7114 * _e7080);
                    let _e7117 = ((1.092548f * _e7080) * _e7081);
                    let _e7121 = (0.315392f * (((3f * _e7081) * _e7081) - 1f));
                    let _e7122 = (_e7114 * _e7081);
                    let _e7126 = (0.546274f * ((_e7079 * _e7079) - (_e7080 * _e7080)));
                    let _e7127 = (_e7104 - vec3<i32>(1i, 1i, 1i));
                    let _e7128 = min(_e7108, _e7127);
                    let _e7139 = (_e7078 + ((_e7128.x + (_e7104.x * (_e7128.y + (_e7104.y * _e7128.z)))) * 4i));
                    let _e7140 = (vec3<f32>(1f, 1f, 1f) - _e7110);
                    let _e7147 = ((((((vec3<f32>(_e7128) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7067) * _e7041) * 2f) - _e7041) - _e7040);
                    let _e7153 = (dot((_e7147 * inverseSqrt(max(dot(_e7147, _e7147), 0.0000000001f))), _e7082) + 1f);
                    let _e7156 = (_e7140.x * _e7140.y);
                    let _e7163 = (_e7139 + 3i);
                    let _e7167 = global_3.member[_e7163][1u];
                    let _e7172 = (((_e7156 * _e7140.z) * ((0.25f * (_e7153 * _e7153)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7167).y > 0.5f)));
                    let _e7175 = global_3.member[_e7139];
                    let _e7179 = global_3.member[(_e7139 + 1i)];
                    let _e7183 = global_3.member[(_e7139 + 2i)];
                    let _e7186 = global_3.member[_e7163];
                    let _e7188 = unpack2x16float(_e7175.x);
                    let _e7190 = unpack2x16float(_e7175.y);
                    let _e7192 = unpack2x16float(_e7175.z);
                    let _e7194 = unpack2x16float(_e7175.w);
                    let _e7196 = unpack2x16float(_e7179.x);
                    let _e7198 = unpack2x16float(_e7179.y);
                    let _e7200 = unpack2x16float(_e7179.z);
                    let _e7202 = unpack2x16float(_e7179.w);
                    let _e7204 = unpack2x16float(_e7183.x);
                    let _e7206 = unpack2x16float(_e7183.y);
                    let _e7208 = unpack2x16float(_e7183.z);
                    let _e7210 = unpack2x16float(_e7183.w);
                    let _e7212 = unpack2x16float(_e7186.x);
                    let _e7268 = ((((((((((vec3<f32>(_e7188.x, _e7188.y, _e7190.x) * 0.282095f) + (vec3<f32>(_e7190.y, _e7192.x, _e7192.y) * _e7111)) + (vec3<f32>(_e7194.x, _e7194.y, _e7196.x) * _e7112)) + (vec3<f32>(_e7196.y, _e7198.x, _e7198.y) * _e7113)) + (vec3<f32>(_e7200.x, _e7200.y, _e7202.x) * _e7115)) + (vec3<f32>(_e7202.y, _e7204.x, _e7204.y) * _e7117)) + (vec3<f32>(_e7206.x, _e7206.y, _e7208.x) * _e7121)) + (vec3<f32>(_e7208.y, _e7210.x, _e7210.y) * _e7122)) + (vec3<f32>(_e7212.x, _e7212.y, unpack2x16float(_e7186.y).x) * _e7126)) * _e7172);
                    let _e7274 = min((_e7108 + vec3<i32>(1i, 0i, 0i)), _e7127);
                    let _e7283 = (_e7078 + ((_e7274.x + (_e7104.x * (_e7274.y + (_e7104.y * _e7274.z)))) * 4i));
                    let _e7290 = ((((((vec3<f32>(_e7274) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7067) * _e7041) * 2f) - _e7041) - _e7040);
                    let _e7296 = (dot((_e7290 * inverseSqrt(max(dot(_e7290, _e7290), 0.0000000001f))), _e7082) + 1f);
                    let _e7298 = (_e7110.x * _e7140.y);
                    let _e7304 = (_e7283 + 3i);
                    let _e7308 = global_3.member[_e7304][1u];
                    let _e7313 = (((_e7298 * _e7140.z) * ((0.25f * (_e7296 * _e7296)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7308).y > 0.5f)));
                    let _e7316 = global_3.member[_e7283];
                    let _e7320 = global_3.member[(_e7283 + 1i)];
                    let _e7324 = global_3.member[(_e7283 + 2i)];
                    let _e7327 = global_3.member[_e7304];
                    let _e7329 = unpack2x16float(_e7316.x);
                    let _e7331 = unpack2x16float(_e7316.y);
                    let _e7333 = unpack2x16float(_e7316.z);
                    let _e7335 = unpack2x16float(_e7316.w);
                    let _e7337 = unpack2x16float(_e7320.x);
                    let _e7339 = unpack2x16float(_e7320.y);
                    let _e7341 = unpack2x16float(_e7320.z);
                    let _e7343 = unpack2x16float(_e7320.w);
                    let _e7345 = unpack2x16float(_e7324.x);
                    let _e7347 = unpack2x16float(_e7324.y);
                    let _e7349 = unpack2x16float(_e7324.z);
                    let _e7351 = unpack2x16float(_e7324.w);
                    let _e7353 = unpack2x16float(_e7327.x);
                    let _e7409 = ((((((((((vec3<f32>(_e7329.x, _e7329.y, _e7331.x) * 0.282095f) + (vec3<f32>(_e7331.y, _e7333.x, _e7333.y) * _e7111)) + (vec3<f32>(_e7335.x, _e7335.y, _e7337.x) * _e7112)) + (vec3<f32>(_e7337.y, _e7339.x, _e7339.y) * _e7113)) + (vec3<f32>(_e7341.x, _e7341.y, _e7343.x) * _e7115)) + (vec3<f32>(_e7343.y, _e7345.x, _e7345.y) * _e7117)) + (vec3<f32>(_e7347.x, _e7347.y, _e7349.x) * _e7121)) + (vec3<f32>(_e7349.y, _e7351.x, _e7351.y) * _e7122)) + (vec3<f32>(_e7353.x, _e7353.y, unpack2x16float(_e7327.y).x) * _e7126)) * _e7313);
                    let _e7416 = min((_e7108 + vec3<i32>(0i, 1i, 0i)), _e7127);
                    let _e7425 = (_e7078 + ((_e7416.x + (_e7104.x * (_e7416.y + (_e7104.y * _e7416.z)))) * 4i));
                    let _e7432 = ((((((vec3<f32>(_e7416) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7067) * _e7041) * 2f) - _e7041) - _e7040);
                    let _e7438 = (dot((_e7432 * inverseSqrt(max(dot(_e7432, _e7432), 0.0000000001f))), _e7082) + 1f);
                    let _e7440 = (_e7140.x * _e7110.y);
                    let _e7446 = (_e7425 + 3i);
                    let _e7450 = global_3.member[_e7446][1u];
                    let _e7455 = (((_e7440 * _e7140.z) * ((0.25f * (_e7438 * _e7438)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7450).y > 0.5f)));
                    let _e7458 = global_3.member[_e7425];
                    let _e7462 = global_3.member[(_e7425 + 1i)];
                    let _e7466 = global_3.member[(_e7425 + 2i)];
                    let _e7469 = global_3.member[_e7446];
                    let _e7471 = unpack2x16float(_e7458.x);
                    let _e7473 = unpack2x16float(_e7458.y);
                    let _e7475 = unpack2x16float(_e7458.z);
                    let _e7477 = unpack2x16float(_e7458.w);
                    let _e7479 = unpack2x16float(_e7462.x);
                    let _e7481 = unpack2x16float(_e7462.y);
                    let _e7483 = unpack2x16float(_e7462.z);
                    let _e7485 = unpack2x16float(_e7462.w);
                    let _e7487 = unpack2x16float(_e7466.x);
                    let _e7489 = unpack2x16float(_e7466.y);
                    let _e7491 = unpack2x16float(_e7466.z);
                    let _e7493 = unpack2x16float(_e7466.w);
                    let _e7495 = unpack2x16float(_e7469.x);
                    let _e7551 = ((((((((((vec3<f32>(_e7471.x, _e7471.y, _e7473.x) * 0.282095f) + (vec3<f32>(_e7473.y, _e7475.x, _e7475.y) * _e7111)) + (vec3<f32>(_e7477.x, _e7477.y, _e7479.x) * _e7112)) + (vec3<f32>(_e7479.y, _e7481.x, _e7481.y) * _e7113)) + (vec3<f32>(_e7483.x, _e7483.y, _e7485.x) * _e7115)) + (vec3<f32>(_e7485.y, _e7487.x, _e7487.y) * _e7117)) + (vec3<f32>(_e7489.x, _e7489.y, _e7491.x) * _e7121)) + (vec3<f32>(_e7491.y, _e7493.x, _e7493.y) * _e7122)) + (vec3<f32>(_e7495.x, _e7495.y, unpack2x16float(_e7469.y).x) * _e7126)) * _e7455);
                    let _e7558 = min((_e7108 + vec3<i32>(1i, 1i, 0i)), _e7127);
                    let _e7567 = (_e7078 + ((_e7558.x + (_e7104.x * (_e7558.y + (_e7104.y * _e7558.z)))) * 4i));
                    let _e7574 = ((((((vec3<f32>(_e7558) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7067) * _e7041) * 2f) - _e7041) - _e7040);
                    let _e7580 = (dot((_e7574 * inverseSqrt(max(dot(_e7574, _e7574), 0.0000000001f))), _e7082) + 1f);
                    let _e7581 = (_e7110.x * _e7110.y);
                    let _e7587 = (_e7567 + 3i);
                    let _e7591 = global_3.member[_e7587][1u];
                    let _e7596 = (((_e7581 * _e7140.z) * ((0.25f * (_e7580 * _e7580)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7591).y > 0.5f)));
                    let _e7599 = global_3.member[_e7567];
                    let _e7603 = global_3.member[(_e7567 + 1i)];
                    let _e7607 = global_3.member[(_e7567 + 2i)];
                    let _e7610 = global_3.member[_e7587];
                    let _e7612 = unpack2x16float(_e7599.x);
                    let _e7614 = unpack2x16float(_e7599.y);
                    let _e7616 = unpack2x16float(_e7599.z);
                    let _e7618 = unpack2x16float(_e7599.w);
                    let _e7620 = unpack2x16float(_e7603.x);
                    let _e7622 = unpack2x16float(_e7603.y);
                    let _e7624 = unpack2x16float(_e7603.z);
                    let _e7626 = unpack2x16float(_e7603.w);
                    let _e7628 = unpack2x16float(_e7607.x);
                    let _e7630 = unpack2x16float(_e7607.y);
                    let _e7632 = unpack2x16float(_e7607.z);
                    let _e7634 = unpack2x16float(_e7607.w);
                    let _e7636 = unpack2x16float(_e7610.x);
                    let _e7692 = ((((((((((vec3<f32>(_e7612.x, _e7612.y, _e7614.x) * 0.282095f) + (vec3<f32>(_e7614.y, _e7616.x, _e7616.y) * _e7111)) + (vec3<f32>(_e7618.x, _e7618.y, _e7620.x) * _e7112)) + (vec3<f32>(_e7620.y, _e7622.x, _e7622.y) * _e7113)) + (vec3<f32>(_e7624.x, _e7624.y, _e7626.x) * _e7115)) + (vec3<f32>(_e7626.y, _e7628.x, _e7628.y) * _e7117)) + (vec3<f32>(_e7630.x, _e7630.y, _e7632.x) * _e7121)) + (vec3<f32>(_e7632.y, _e7634.x, _e7634.y) * _e7122)) + (vec3<f32>(_e7636.x, _e7636.y, unpack2x16float(_e7610.y).x) * _e7126)) * _e7596);
                    let _e7699 = min((_e7108 + vec3<i32>(0i, 0i, 1i)), _e7127);
                    let _e7708 = (_e7078 + ((_e7699.x + (_e7104.x * (_e7699.y + (_e7104.y * _e7699.z)))) * 4i));
                    let _e7715 = ((((((vec3<f32>(_e7699) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7067) * _e7041) * 2f) - _e7041) - _e7040);
                    let _e7721 = (dot((_e7715 * inverseSqrt(max(dot(_e7715, _e7715), 0.0000000001f))), _e7082) + 1f);
                    let _e7728 = (_e7708 + 3i);
                    let _e7732 = global_3.member[_e7728][1u];
                    let _e7737 = (((_e7156 * _e7110.z) * ((0.25f * (_e7721 * _e7721)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7732).y > 0.5f)));
                    let _e7740 = global_3.member[_e7708];
                    let _e7744 = global_3.member[(_e7708 + 1i)];
                    let _e7748 = global_3.member[(_e7708 + 2i)];
                    let _e7751 = global_3.member[_e7728];
                    let _e7753 = unpack2x16float(_e7740.x);
                    let _e7755 = unpack2x16float(_e7740.y);
                    let _e7757 = unpack2x16float(_e7740.z);
                    let _e7759 = unpack2x16float(_e7740.w);
                    let _e7761 = unpack2x16float(_e7744.x);
                    let _e7763 = unpack2x16float(_e7744.y);
                    let _e7765 = unpack2x16float(_e7744.z);
                    let _e7767 = unpack2x16float(_e7744.w);
                    let _e7769 = unpack2x16float(_e7748.x);
                    let _e7771 = unpack2x16float(_e7748.y);
                    let _e7773 = unpack2x16float(_e7748.z);
                    let _e7775 = unpack2x16float(_e7748.w);
                    let _e7777 = unpack2x16float(_e7751.x);
                    let _e7833 = ((((((((((vec3<f32>(_e7753.x, _e7753.y, _e7755.x) * 0.282095f) + (vec3<f32>(_e7755.y, _e7757.x, _e7757.y) * _e7111)) + (vec3<f32>(_e7759.x, _e7759.y, _e7761.x) * _e7112)) + (vec3<f32>(_e7761.y, _e7763.x, _e7763.y) * _e7113)) + (vec3<f32>(_e7765.x, _e7765.y, _e7767.x) * _e7115)) + (vec3<f32>(_e7767.y, _e7769.x, _e7769.y) * _e7117)) + (vec3<f32>(_e7771.x, _e7771.y, _e7773.x) * _e7121)) + (vec3<f32>(_e7773.y, _e7775.x, _e7775.y) * _e7122)) + (vec3<f32>(_e7777.x, _e7777.y, unpack2x16float(_e7751.y).x) * _e7126)) * _e7737);
                    let _e7840 = min((_e7108 + vec3<i32>(1i, 0i, 1i)), _e7127);
                    let _e7849 = (_e7078 + ((_e7840.x + (_e7104.x * (_e7840.y + (_e7104.y * _e7840.z)))) * 4i));
                    let _e7856 = ((((((vec3<f32>(_e7840) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7067) * _e7041) * 2f) - _e7041) - _e7040);
                    let _e7862 = (dot((_e7856 * inverseSqrt(max(dot(_e7856, _e7856), 0.0000000001f))), _e7082) + 1f);
                    let _e7868 = (_e7849 + 3i);
                    let _e7872 = global_3.member[_e7868][1u];
                    let _e7877 = (((_e7298 * _e7110.z) * ((0.25f * (_e7862 * _e7862)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7872).y > 0.5f)));
                    let _e7880 = global_3.member[_e7849];
                    let _e7884 = global_3.member[(_e7849 + 1i)];
                    let _e7888 = global_3.member[(_e7849 + 2i)];
                    let _e7891 = global_3.member[_e7868];
                    let _e7893 = unpack2x16float(_e7880.x);
                    let _e7895 = unpack2x16float(_e7880.y);
                    let _e7897 = unpack2x16float(_e7880.z);
                    let _e7899 = unpack2x16float(_e7880.w);
                    let _e7901 = unpack2x16float(_e7884.x);
                    let _e7903 = unpack2x16float(_e7884.y);
                    let _e7905 = unpack2x16float(_e7884.z);
                    let _e7907 = unpack2x16float(_e7884.w);
                    let _e7909 = unpack2x16float(_e7888.x);
                    let _e7911 = unpack2x16float(_e7888.y);
                    let _e7913 = unpack2x16float(_e7888.z);
                    let _e7915 = unpack2x16float(_e7888.w);
                    let _e7917 = unpack2x16float(_e7891.x);
                    let _e7973 = ((((((((((vec3<f32>(_e7893.x, _e7893.y, _e7895.x) * 0.282095f) + (vec3<f32>(_e7895.y, _e7897.x, _e7897.y) * _e7111)) + (vec3<f32>(_e7899.x, _e7899.y, _e7901.x) * _e7112)) + (vec3<f32>(_e7901.y, _e7903.x, _e7903.y) * _e7113)) + (vec3<f32>(_e7905.x, _e7905.y, _e7907.x) * _e7115)) + (vec3<f32>(_e7907.y, _e7909.x, _e7909.y) * _e7117)) + (vec3<f32>(_e7911.x, _e7911.y, _e7913.x) * _e7121)) + (vec3<f32>(_e7913.y, _e7915.x, _e7915.y) * _e7122)) + (vec3<f32>(_e7917.x, _e7917.y, unpack2x16float(_e7891.y).x) * _e7126)) * _e7877);
                    let _e7980 = min((_e7108 + vec3<i32>(0i, 1i, 1i)), _e7127);
                    let _e7989 = (_e7078 + ((_e7980.x + (_e7104.x * (_e7980.y + (_e7104.y * _e7980.z)))) * 4i));
                    let _e7996 = ((((((vec3<f32>(_e7980) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7067) * _e7041) * 2f) - _e7041) - _e7040);
                    let _e8002 = (dot((_e7996 * inverseSqrt(max(dot(_e7996, _e7996), 0.0000000001f))), _e7082) + 1f);
                    let _e8008 = (_e7989 + 3i);
                    let _e8012 = global_3.member[_e8008][1u];
                    let _e8017 = (((_e7440 * _e7110.z) * ((0.25f * (_e8002 * _e8002)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8012).y > 0.5f)));
                    let _e8020 = global_3.member[_e7989];
                    let _e8024 = global_3.member[(_e7989 + 1i)];
                    let _e8028 = global_3.member[(_e7989 + 2i)];
                    let _e8031 = global_3.member[_e8008];
                    let _e8033 = unpack2x16float(_e8020.x);
                    let _e8035 = unpack2x16float(_e8020.y);
                    let _e8037 = unpack2x16float(_e8020.z);
                    let _e8039 = unpack2x16float(_e8020.w);
                    let _e8041 = unpack2x16float(_e8024.x);
                    let _e8043 = unpack2x16float(_e8024.y);
                    let _e8045 = unpack2x16float(_e8024.z);
                    let _e8047 = unpack2x16float(_e8024.w);
                    let _e8049 = unpack2x16float(_e8028.x);
                    let _e8051 = unpack2x16float(_e8028.y);
                    let _e8053 = unpack2x16float(_e8028.z);
                    let _e8055 = unpack2x16float(_e8028.w);
                    let _e8057 = unpack2x16float(_e8031.x);
                    let _e8113 = ((((((((((vec3<f32>(_e8033.x, _e8033.y, _e8035.x) * 0.282095f) + (vec3<f32>(_e8035.y, _e8037.x, _e8037.y) * _e7111)) + (vec3<f32>(_e8039.x, _e8039.y, _e8041.x) * _e7112)) + (vec3<f32>(_e8041.y, _e8043.x, _e8043.y) * _e7113)) + (vec3<f32>(_e8045.x, _e8045.y, _e8047.x) * _e7115)) + (vec3<f32>(_e8047.y, _e8049.x, _e8049.y) * _e7117)) + (vec3<f32>(_e8051.x, _e8051.y, _e8053.x) * _e7121)) + (vec3<f32>(_e8053.y, _e8055.x, _e8055.y) * _e7122)) + (vec3<f32>(_e8057.x, _e8057.y, unpack2x16float(_e8031.y).x) * _e7126)) * _e8017);
                    let _e8120 = min((_e7108 + vec3<i32>(1i, 1i, 1i)), _e7127);
                    let _e8129 = (_e7078 + ((_e8120.x + (_e7104.x * (_e8120.y + (_e7104.y * _e8120.z)))) * 4i));
                    let _e8136 = ((((((vec3<f32>(_e8120) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7067) * _e7041) * 2f) - _e7041) - _e7040);
                    let _e8142 = (dot((_e8136 * inverseSqrt(max(dot(_e8136, _e8136), 0.0000000001f))), _e7082) + 1f);
                    let _e8148 = (_e8129 + 3i);
                    let _e8152 = global_3.member[_e8148][1u];
                    let _e8157 = (((_e7581 * _e7110.z) * ((0.25f * (_e8142 * _e8142)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8152).y > 0.5f)));
                    let _e8160 = global_3.member[_e8129];
                    let _e8164 = global_3.member[(_e8129 + 1i)];
                    let _e8168 = global_3.member[(_e8129 + 2i)];
                    let _e8171 = global_3.member[_e8148];
                    let _e8173 = unpack2x16float(_e8160.x);
                    let _e8175 = unpack2x16float(_e8160.y);
                    let _e8177 = unpack2x16float(_e8160.z);
                    let _e8179 = unpack2x16float(_e8160.w);
                    let _e8181 = unpack2x16float(_e8164.x);
                    let _e8183 = unpack2x16float(_e8164.y);
                    let _e8185 = unpack2x16float(_e8164.z);
                    let _e8187 = unpack2x16float(_e8164.w);
                    let _e8189 = unpack2x16float(_e8168.x);
                    let _e8191 = unpack2x16float(_e8168.y);
                    let _e8193 = unpack2x16float(_e8168.z);
                    let _e8195 = unpack2x16float(_e8168.w);
                    let _e8197 = unpack2x16float(_e8171.x);
                    let _e8253 = ((((((((((vec3<f32>(_e8173.x, _e8173.y, _e8175.x) * 0.282095f) + (vec3<f32>(_e8175.y, _e8177.x, _e8177.y) * _e7111)) + (vec3<f32>(_e8179.x, _e8179.y, _e8181.x) * _e7112)) + (vec3<f32>(_e8181.y, _e8183.x, _e8183.y) * _e7113)) + (vec3<f32>(_e8185.x, _e8185.y, _e8187.x) * _e7115)) + (vec3<f32>(_e8187.y, _e8189.x, _e8189.y) * _e7117)) + (vec3<f32>(_e8191.x, _e8191.y, _e8193.x) * _e7121)) + (vec3<f32>(_e8193.y, _e8195.x, _e8195.y) * _e7122)) + (vec3<f32>(_e8197.x, _e8197.y, unpack2x16float(_e8171.y).x) * _e7126)) * _e8157);
                    let _e8258 = (((((((vec4<f32>(_e7268.x, _e7268.y, _e7268.z, _e7172) + vec4<f32>(_e7409.x, _e7409.y, _e7409.z, _e7313)) + vec4<f32>(_e7551.x, _e7551.y, _e7551.z, _e7455)) + vec4<f32>(_e7692.x, _e7692.y, _e7692.z, _e7596)) + vec4<f32>(_e7833.x, _e7833.y, _e7833.z, _e7737)) + vec4<f32>(_e7973.x, _e7973.y, _e7973.z, _e7877)) + vec4<f32>(_e8113.x, _e8113.y, _e8113.z, _e8017)) + vec4<f32>(_e8253.x, _e8253.y, _e8253.z, _e8157));
                    phi_24684_ = _e7003;
                    if (_e8258.w > 0.00001f) {
                        phi_24684_ = mix(_e7003, ((max(_e8258.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8258.w)) * _e7072.z), vec3(_e7060));
                    }
                    let _e8270 = phi_24684_;
                    phi_24683_ = _e8270;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8272 = phi_24683_;
                    phi_24328_ = _e8272;
                    phi_24327_ = (_e7005 + 1i);
                }
            }
            let _e8581 = local_67;
            phi_24329_ = _e8581;
        }
        let _e8275 = phi_24329_;
        phi_24360_ = (_e8275 * _e1797);
    }
    let _e8278 = phi_24360_;
    let _e8281 = global.member_33[3u];
    phi_24361_ = _e8278;
    if (_e8281 > 0.5f) {
        phi_24361_ = (_e8278 / (vec3<f32>(1f, 1f, 1f) + _e8278));
    }
    let _e8286 = phi_24361_;
    global_33 = vec4<f32>(_e8286.x, _e8286.y, _e8286.z, (_e469 * _e474));
    let _e8291 = global_35;
    let _e8292 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8292.w <= 0f) {
                phi_24514_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_24514_ = (((_e8292.xy / vec2(_e8292.w)) - (_e8291.xy / vec2(_e8291.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8306 = phi_24514_;
    global_34 = _e8306;
    return;
}

@fragment 
fn main(@location(1) param: vec3<f32>, @location(8) param_1: vec4<f32>, @location(4) param_2: vec3<f32>, @location(11) param_3: vec3<f32>, @location(12) param_4: vec3<f32>, @location(13) param_5: vec3<f32>, @location(0) param_6: vec3<f32>, @builtin(position) param_7: vec4<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @location(9) param_10: vec4<f32>, @builtin(front_facing) param_11: bool, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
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
    global_29 = param_12;
    global_31 = param_13;
    global_35 = param_14;
    global_36 = param_15;
    function_();
    let _e34 = global_33;
    let _e35 = global_34;
    return FragmentOutput(_e34, _e35);
}

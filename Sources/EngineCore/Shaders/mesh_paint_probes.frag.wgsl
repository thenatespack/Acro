// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ceb2625d3292977d
// glsl-fnv1a64: 8f48426acfe24a84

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
    var phi_22629_: vec2<f32>;
    var phi_22630_: vec2<f32>;
    var phi_22631_: vec2<f32>;
    var phi_22632_: vec2<f32>;
    var phi_22633_: vec2<f32>;
    var phi_22634_: vec2<f32>;
    var phi_22635_: vec2<f32>;
    var phi_22636_: vec2<f32>;
    var phi_22637_: vec2<f32>;
    var phi_22638_: vec4<f32>;
    var phi_22639_: vec4<f32>;
    var phi_22640_: vec4<f32>;
    var phi_22811_: vec4<f32>;
    var phi_22789_: vec2<f32>;
    var phi_22762_: vec4<f32>;
    var phi_22742_: vec2<f32>;
    var phi_22717_: vec4<f32>;
    var phi_22698_: vec2<f32>;
    var phi_22679_: vec3<f32>;
    var phi_22659_: vec3<f32>;
    var phi_22641_: vec4<f32>;
    var phi_22644_: vec3<f32>;
    var phi_22642_: f32;
    var local_28: vec3<f32>;
    var phi_23440_: vec2<f32>;
    var phi_23381_: f32;
    var phi_22926_: vec3<f32>;
    var phi_22647_: vec3<f32>;
    var phi_22674_: vec3<f32>;
    var phi_23279_: vec4<f32>;
    var phi_22656_: vec3<f32>;
    var phi_22648_: vec3<f32>;
    var phi_22729_: vec2<f32>;
    var phi_22730_: vec3<f32>;
    var phi_22780_: vec3<f32>;
    var phi_22773_: vec2<f32>;
    var phi_22774_: vec3<f32>;
    var phi_22829_: vec3<f32>;
    var phi_22822_: vec2<f32>;
    var phi_22823_: vec3<f32>;
    var phi_22830_: vec3<f32>;
    var phi_22650_: vec2<f32>;
    var phi_22651_: vec3<f32>;
    var phi_22836_: vec3<f32>;
    var phi_22835_: vec3<f32>;
    var phi_22834_: vec3<f32>;
    var phi_22831_: f32;
    var phi_4299_: bool;
    var phi_23511_: vec3<f32>;
    var phi_22837_: i32;
    var phi_6946_: bool;
    var local_29: i32;
    var local_30: i32;
    var local_31: i32;
    var phi_7059_: bool;
    var phi_7066_: bool;
    var phi_7073_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var phi_22842_: f32;
    var phi_22839_: i32;
    var phi_22848_: f32;
    var phi_22845_: i32;
    var local_35: f32;
    var phi_22849_: f32;
    var phi_22850_: f32;
    var local_36: i32;
    var local_37: i32;
    var local_38: i32;
    var phi_7346_: bool;
    var phi_7353_: bool;
    var phi_7360_: bool;
    var phi_22862_: f32;
    var phi_22859_: i32;
    var phi_22868_: f32;
    var phi_22865_: i32;
    var local_39: f32;
    var phi_22869_: f32;
    var phi_22870_: f32;
    var phi_22891_: f32;
    var phi_22888_: vec3<f32>;
    var phi_22890_: f32;
    var phi_22887_: vec3<f32>;
    var phi_22893_: vec3<f32>;
    var phi_22892_: f32;
    var phi_23558_: f32;
    var phi_23492_: vec3<f32>;
    var phi_23149_: vec4<f32>;
    var phi_23223_: vec4<f32>;
    var phi_23224_: vec4<f32>;
    var phi_23225_: vec4<f32>;
    var phi_23226_: f32;
    var phi_23251_: vec4<f32>;
    var phi_23263_: vec4<f32>;
    var phi_23264_: vec4<f32>;
    var phi_23265_: vec4<f32>;
    var phi_23318_: f32;
    var phi_23660_: f32;
    var phi_24187_: vec3<f32>;
    var phi_24186_: i32;
    var local_40: vec3<f32>;
    var phi_24188_: vec3<f32>;
    var phi_24198_: vec3<f32>;
    var phi_24197_: i32;
    var local_41: vec3<f32>;
    var phi_24199_: vec3<f32>;
    var phi_24205_: vec3<f32>;
    var phi_24204_: i32;
    var phi_24466_: f32;
    var phi_24504_: vec3<f32>;
    var phi_24503_: vec3<f32>;
    var local_42: vec3<f32>;
    var phi_24215_: vec3<f32>;
    var phi_24216_: vec3<f32>;
    var phi_24212_: u32;
    var phi_11033_: bool;
    var phi_11040_: bool;
    var phi_11047_: bool;
    var phi_11054_: bool;
    var phi_24372_: f32;
    var phi_24369_: i32;
    var phi_24378_: f32;
    var phi_24375_: i32;
    var local_43: f32;
    var phi_24379_: f32;
    var phi_11124_: bool;
    var phi_24357_: i32;
    var phi_24356_: i32;
    var phi_24354_: f32;
    var phi_24361_: f32;
    var phi_24358_: i32;
    var phi_24367_: f32;
    var phi_24364_: i32;
    var local_44: f32;
    var phi_24368_: f32;
    var phi_24380_: f32;
    var phi_24431_: vec3<f32>;
    var phi_24214_: vec3<f32>;
    var phi_23348_: vec4<f32>;
    var phi_23362_: vec4<f32>;
    var phi_23363_: vec4<f32>;
    var phi_23364_: vec4<f32>;
    var phi_23501_: f32;
    var phi_23483_: f32;
    var phi_23543_: vec3<f32>;
    var phi_23542_: vec3<f32>;
    var phi_23547_: f32;
    var phi_23546_: f32;
    var phi_23674_: vec3<f32>;
    var phi_23578_: vec3<f32>;
    var phi_23577_: i32;
    var local_45: vec3<f32>;
    var phi_23581_: i32;
    var phi_23582_: i32;
    var phi_23588_: i32;
    var phi_23589_: i32;
    var phi_23632_: vec3<f32>;
    var phi_23620_: vec2<f32>;
    var phi_23596_: vec3<f32>;
    var phi_4855_: bool;
    var phi_23616_: f32;
    var phi_23615_: vec3<f32>;
    var phi_23614_: i32;
    var local_46: vec3<f32>;
    var local_47: f32;
    var phi_23617_: vec3<f32>;
    var phi_23641_: vec3<f32>;
    var phi_23681_: vec3<f32>;
    var phi_23680_: i32;
    var phi_24181_: f32;
    var phi_24474_: vec3<f32>;
    var phi_24473_: vec3<f32>;
    var phi_23682_: vec3<f32>;
    var phi_23705_: i32;
    var phi_23706_: i32;
    var phi_23712_: i32;
    var phi_23713_: i32;
    var phi_23719_: vec3<f32>;
    var phi_23801_: vec3<f32>;
    var phi_23735_: f32;
    var phi_23734_: i32;
    var phi_23736_: f32;
    var phi_23737_: vec3<f32>;
    var phi_23738_: vec3<f32>;
    var phi_23739_: i32;
    var phi_23740_: i32;
    var phi_23746_: vec2<u32>;
    var phi_23748_: vec2<u32>;
    var phi_23751_: vec2<u32>;
    var phi_23752_: vec2<u32>;
    var phi_23753_: i32;
    var phi_23754_: i32;
    var phi_23760_: vec2<u32>;
    var phi_23762_: vec2<u32>;
    var phi_23765_: vec2<u32>;
    var phi_23766_: vec2<u32>;
    var phi_24488_: vec3<f32>;
    var phi_24487_: f32;
    var local_48: f32;
    var local_49: vec3<f32>;
    var phi_4973_: bool;
    var phi_23876_: f32;
    var phi_23875_: vec3<f32>;
    var phi_23874_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_23877_: vec3<f32>;
    var phi_23911_: vec3<f32>;
    var phi_23910_: vec3<f32>;
    var phi_24147_: vec3<f32>;
    var phi_24146_: vec3<f32>;
    var phi_24012_: u32;
    var phi_17071_: bool;
    var phi_17078_: bool;
    var phi_17085_: bool;
    var phi_17092_: bool;
    var phi_24031_: f32;
    var phi_24028_: i32;
    var phi_24037_: f32;
    var phi_24034_: i32;
    var local_52: f32;
    var phi_24038_: f32;
    var phi_17162_: bool;
    var phi_24016_: i32;
    var phi_24015_: i32;
    var phi_24013_: f32;
    var phi_24020_: f32;
    var phi_24017_: i32;
    var phi_24026_: f32;
    var phi_24023_: i32;
    var local_53: f32;
    var phi_24027_: f32;
    var phi_24039_: f32;
    var phi_24144_: vec3<f32>;
    var phi_24217_: vec3<f32>;
    var phi_24213_: vec3<f32>;
    var phi_24296_: f32;
    var phi_24299_: f32;
    var phi_24309_: vec3<f32>;
    var phi_24308_: i32;
    var local_54: vec3<f32>;
    var phi_24310_: vec3<f32>;
    var phi_24314_: vec3<f32>;
    var phi_24313_: i32;
    var phi_24349_: f32;
    var phi_24518_: vec3<f32>;
    var phi_24517_: vec3<f32>;
    var phi_24315_: vec3<f32>;
    var phi_24346_: vec3<f32>;
    var phi_24347_: vec3<f32>;
    var phi_24348_: vec2<f32>;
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
            phi_22629_ = _e322.yz;
        } else {
            phi_22629_ = vec2<f32>(_e322.z, -(_e322.y));
        }
        let _e339 = phi_22629_;
        let _e340 = (_e339 + _e329);
        let _e341 = (_e299 > 1.5f);
        if _e341 {
            phi_22630_ = _e322.zx;
        } else {
            phi_22630_ = _e322.xz;
        }
        let _e345 = phi_22630_;
        let _e346 = (_e345 + _e329);
        if _e332 {
            phi_22631_ = _e322.yx;
        } else {
            phi_22631_ = vec2<f32>(_e322.x, -(_e322.y));
        }
        let _e353 = phi_22631_;
        let _e354 = (_e353 + _e329);
        if _e332 {
            phi_22632_ = _e324.yz;
        } else {
            phi_22632_ = vec2<f32>(_e324.z, -(_e324.y));
        }
        let _e361 = phi_22632_;
        if _e332 {
            phi_22633_ = _e326.yz;
        } else {
            phi_22633_ = vec2<f32>(_e326.z, -(_e326.y));
        }
        let _e368 = phi_22633_;
        let _e373 = vec4<f32>(_e361.x, _e361.y, _e368.x, _e368.y);
        if _e341 {
            phi_22634_ = _e324.zx;
        } else {
            phi_22634_ = _e324.xz;
        }
        let _e377 = phi_22634_;
        if _e341 {
            phi_22635_ = _e326.zx;
        } else {
            phi_22635_ = _e326.xz;
        }
        let _e381 = phi_22635_;
        let _e386 = vec4<f32>(_e377.x, _e377.y, _e381.x, _e381.y);
        if _e332 {
            phi_22636_ = _e324.yx;
        } else {
            phi_22636_ = vec2<f32>(_e324.x, -(_e324.y));
        }
        let _e393 = phi_22636_;
        if _e332 {
            phi_22637_ = _e326.yx;
        } else {
            phi_22637_ = vec2<f32>(_e326.x, -(_e326.y));
        }
        let _e400 = phi_22637_;
        let _e405 = vec4<f32>(_e393.x, _e393.y, _e400.x, _e400.y);
        phi_22638_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e320.x > 0f) {
            let _e410 = textureSampleGrad(global_25, global_5, _e340, _e373.xy, _e373.zw);
            phi_22638_ = (_e410 * _e320.x);
        }
        let _e413 = phi_22638_;
        phi_22639_ = _e413;
        if (_e320.y > 0f) {
            let _e418 = textureSampleGrad(global_25, global_5, _e346, _e386.xy, _e386.zw);
            phi_22639_ = (_e413 + (_e418 * _e320.y));
        }
        let _e422 = phi_22639_;
        phi_22640_ = _e422;
        if (_e320.z > 0f) {
            let _e427 = textureSampleGrad(global_25, global_5, _e354, _e405.xy, _e405.zw);
            phi_22640_ = (_e422 + (_e427 * _e320.z));
        }
        let _e431 = phi_22640_;
        phi_22811_ = _e405;
        phi_22789_ = _e354;
        phi_22762_ = _e386;
        phi_22742_ = _e346;
        phi_22717_ = _e373;
        phi_22698_ = _e340;
        phi_22679_ = _e320;
        phi_22659_ = _e308;
        phi_22641_ = _e431;
    } else {
        let _e432 = textureSample(global_25, global_5, _e292);
        phi_22811_ = vec4<f32>();
        phi_22789_ = vec2<f32>();
        phi_22762_ = vec4<f32>();
        phi_22742_ = vec2<f32>();
        phi_22717_ = vec4<f32>();
        phi_22698_ = vec2<f32>();
        phi_22679_ = vec3<f32>();
        phi_22659_ = vec3<f32>();
        phi_22641_ = _e432;
    }
    let _e434 = phi_22811_;
    let _e436 = phi_22789_;
    let _e438 = phi_22762_;
    let _e440 = phi_22742_;
    let _e442 = phi_22717_;
    let _e444 = phi_22698_;
    let _e446 = phi_22679_;
    let _e448 = phi_22659_;
    let _e450 = phi_22641_;
    let _e451 = global_26;
    let _e452 = _e451.xyz;
    let _e454 = global_8.member;
    let _e457 = _e450.xyz;
    let _e460 = global_26[3u];
    let _e463 = global_8.member[3u];
    let _e467 = global_27;
    let _e469 = (((_e452 * _e454.xyz) * _e457) * _e467.xyz);
    let _e471 = global_27[3u];
    let _e475 = global_8.member_1[0u];
    phi_22644_ = _e469;
    if (_e475 > 0.5f) {
        let _e477 = global_17;
        let _e480 = floor((_e477.xz * vec2<f32>(0.5f, 0.5f)));
        let _e484 = abs((_e480.x + _e480.y));
        phi_22644_ = (_e469 * select(0.75f, 1f, ((_e484 - (floor((_e484 / 2f)) * 2f)) < 0.5f)));
    }
    let _e493 = phi_22644_;
    let _e496 = global_8.member_3[3u];
    phi_23440_ = vec2<f32>(0f, 0f);
    phi_23381_ = 0f;
    phi_22926_ = _e493;
    if (_e496 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e501 = global_8.member_2[3u];
                let _e503 = vec4<f32>(_e501, _e496, 0f, 0f).xyy;
                let _e505 = floor((_e503 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e507 = (_e503 - (_e505 * 65536f));
                let _e509 = floor((_e507 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e511 = (_e507 - (_e509 * 256f));
                let _e523 = (_e505.y - 128f);
                let _e530 = (floor((_e523 * 0.03125f)) * 0.33333334f);
                let _e534 = global_9;
                let _e535 = normalize(_e534);
                let _e536 = global_10;
                let _e537 = _e536.xyz;
                let _e538 = dot(_e535, _e537);
                let _e544 = ((_e538 / max(length((_e537 - (_e535 * _e538))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e511.x, _e509.x, _e505.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_55 = (vec2<f32>(_e511.y, _e509.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e544) < -2f) {
                    phi_22642_ = 0f;
                    break;
                }
                let _e547 = global_11;
                let _e548 = (_e547 * (4f * exp2(((_e523 - (floor((_e523 / 32f)) * 32f)) * 0.33333334f))));
                let _e549 = floor(_e548);
                let _e550 = (_e548 - _e549);
                let _e554 = ((_e550 * _e550) * (vec3<f32>(3f, 3f, 3f) - (_e550 * 2f)));
                let _e556 = bitcast<vec3<u32>>(vec3<i32>(_e549));
                let _e565 = ((((_e556.x * 1597334677u) ^ (_e556.y * 3812015801u)) ^ (_e556.z * 2798796415u)) * 1597334677u);
                let _e574 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(1f, 0f, 0f))));
                let _e583 = ((((_e574.x * 1597334677u) ^ (_e574.y * 3812015801u)) ^ (_e574.z * 2798796415u)) * 1597334677u);
                let _e594 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(0f, 1f, 0f))));
                let _e603 = ((((_e594.x * 1597334677u) ^ (_e594.y * 3812015801u)) ^ (_e594.z * 2798796415u)) * 1597334677u);
                let _e612 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(1f, 1f, 0f))));
                let _e621 = ((((_e612.x * 1597334677u) ^ (_e612.y * 3812015801u)) ^ (_e612.z * 2798796415u)) * 1597334677u);
                let _e633 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(0f, 0f, 1f))));
                let _e642 = ((((_e633.x * 1597334677u) ^ (_e633.y * 3812015801u)) ^ (_e633.z * 2798796415u)) * 1597334677u);
                let _e651 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(1f, 0f, 1f))));
                let _e660 = ((((_e651.x * 1597334677u) ^ (_e651.y * 3812015801u)) ^ (_e651.z * 2798796415u)) * 1597334677u);
                let _e670 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(0f, 1f, 1f))));
                let _e679 = ((((_e670.x * 1597334677u) ^ (_e670.y * 3812015801u)) ^ (_e670.z * 2798796415u)) * 1597334677u);
                let _e688 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(1f, 1f, 1f))));
                let _e697 = ((((_e688.x * 1597334677u) ^ (_e688.y * 3812015801u)) ^ (_e688.z * 2798796415u)) * 1597334677u);
                let _e710 = ((_e548 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e711 = floor(_e710);
                let _e712 = (_e710 - _e711);
                let _e716 = ((_e712 * _e712) * (vec3<f32>(3f, 3f, 3f) - (_e712 * 2f)));
                let _e718 = bitcast<vec3<u32>>(vec3<i32>(_e711));
                let _e727 = ((((_e718.x * 1597334677u) ^ (_e718.y * 3812015801u)) ^ (_e718.z * 2798796415u)) * 1597334677u);
                let _e736 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 0f, 0f))));
                let _e745 = ((((_e736.x * 1597334677u) ^ (_e736.y * 3812015801u)) ^ (_e736.z * 2798796415u)) * 1597334677u);
                let _e756 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(0f, 1f, 0f))));
                let _e765 = ((((_e756.x * 1597334677u) ^ (_e756.y * 3812015801u)) ^ (_e756.z * 2798796415u)) * 1597334677u);
                let _e774 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 1f, 0f))));
                let _e783 = ((((_e774.x * 1597334677u) ^ (_e774.y * 3812015801u)) ^ (_e774.z * 2798796415u)) * 1597334677u);
                let _e795 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(0f, 0f, 1f))));
                let _e804 = ((((_e795.x * 1597334677u) ^ (_e795.y * 3812015801u)) ^ (_e795.z * 2798796415u)) * 1597334677u);
                let _e813 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 0f, 1f))));
                let _e822 = ((((_e813.x * 1597334677u) ^ (_e813.y * 3812015801u)) ^ (_e813.z * 2798796415u)) * 1597334677u);
                let _e832 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(0f, 1f, 1f))));
                let _e841 = ((((_e832.x * 1597334677u) ^ (_e832.y * 3812015801u)) ^ (_e832.z * 2798796415u)) * 1597334677u);
                let _e850 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 1f, 1f))));
                let _e859 = ((((_e850.x * 1597334677u) ^ (_e850.y * 3812015801u)) ^ (_e850.z * 2798796415u)) * 1597334677u);
                let _e872 = mix(0.45f, 0.05f, _e530);
                phi_22642_ = smoothstep(-(_e872), _e872, ((_e544 + -24.45f) + ((((mix(mix(mix((f32(((_e565 ^ (_e565 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e583 ^ (_e583 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e554.x), mix((f32(((_e603 ^ (_e603 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e621 ^ (_e621 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e554.x), _e554.y), mix(mix((f32(((_e642 ^ (_e642 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e660 ^ (_e660 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e554.x), mix((f32(((_e679 ^ (_e679 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e697 ^ (_e697 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e554.x), _e554.y), _e554.z) * 0.65f) + (mix(mix(mix((f32(((_e727 ^ (_e727 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e745 ^ (_e745 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), mix((f32(((_e765 ^ (_e765 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e783 ^ (_e783 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), _e716.y), mix(mix((f32(((_e804 ^ (_e804 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e822 ^ (_e822 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), mix((f32(((_e841 ^ (_e841 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e859 ^ (_e859 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), _e716.y), _e716.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e530))));
                break;
            }
        }
        let _e881 = phi_22642_;
        let _e883 = local_28;
        let _e8330 = local_55;
        phi_23440_ = _e8330;
        phi_23381_ = _e881;
        phi_22926_ = mix(_e493, ((_e452 * _e883) * mix(vec3<f32>(1f, 1f, 1f), (_e457 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e881));
    }
    let _e891 = phi_23440_;
    let _e893 = phi_23381_;
    let _e895 = phi_22926_;
    let _e896 = global_9;
    let _e897 = normalize(_e896);
    let _e900 = global_8.member_6[3u];
    let _e901 = (_e900 < -0.5f);
    phi_23279_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_22656_ = _e448;
    phi_22648_ = _e897;
    if _e901 {
        let _e902 = textureSample(global_23, global_5, _e278);
        let _e903 = global_10;
        let _e904 = _e903.xyz;
        let _e907 = (_e904 - (_e897 * dot(_e897, _e904)));
        phi_22647_ = _e897;
        if (dot(_e907, _e907) > 0.000000000001f) {
            let _e910 = normalize(_e907);
            let _e913 = global_10[3u];
            phi_22647_ = normalize((((_e910 * ((_e902.x * 2f) - 1f)) + ((cross(_e897, _e910) * select(1f, -1f, (_e913 < 0f))) * ((_e902.y * 2f) - 1f))) + (_e897 * ((_e902.z * 2f) - 1f))));
        }
        let _e933 = phi_22647_;
        phi_22674_ = _e448;
        if _e296 {
            let _e934 = global_12;
            let _e935 = global_13;
            let _e936 = global_14;
            phi_22674_ = normalize((transpose(mat3x3<f32>(_e934, _e935, _e936)) * _e933));
        }
        let _e942 = phi_22674_;
        phi_23279_ = _e902;
        phi_22656_ = _e942;
        phi_22648_ = _e933;
    }
    let _e944 = phi_23279_;
    let _e946 = phi_22656_;
    let _e948 = phi_22648_;
    let _e951 = global_8.member_6[1u];
    let _e952 = (_e951 > 0.5f);
    if (_e952 && _e296) {
        let _e956 = global_8.member_7[1u];
        let _e959 = ((_e956 > 0.5f) && (_e956 < 1.5f));
        let _e961 = sign((_e946 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_22780_ = vec3<f32>(0f, 0f, 0f);
        if (_e446.x > 0f) {
            let _e964 = vec3(_e959);
            let _e965 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e964);
            let _e966 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e964);
            let _e968 = vec3<f32>(_e961.x, 0f, 0f);
            let _e971 = textureSampleGrad(global_15, global_5, _e444, _e442.xy, _e442.zw);
            let _e974 = global_8.member_6[2u];
            if (_e974 > 0.5f) {
                if (_e974 > 1.5f) {
                    phi_22729_ = _e971.xw;
                } else {
                    phi_22729_ = _e971.xy;
                }
                let _e980 = phi_22729_;
                let _e982 = ((_e980 * 2f) - vec2<f32>(1f, 1f));
                phi_22730_ = vec3<f32>(_e982.x, _e982.y, sqrt(clamp((1f - dot(_e982, _e982)), 0f, 1f)));
            } else {
                phi_22730_ = ((_e971.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e994 = phi_22730_;
            let _e997 = global_8.member_4[2u];
            let _e999 = (_e994.xy * _e997);
            let _e1004 = vec3<f32>(_e999.x, _e994.y, _e994.z);
            let _e1014 = (vec3<f32>(dot(_e946, _e965), dot(_e946, _e966), dot(_e946, _e968)) + vec3<f32>(0f, 0f, 1f));
            let _e1015 = (vec3<f32>(_e1004.x, _e999.y, _e1004.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1021 = (((_e1014 * dot(_e1014, _e1015)) / vec3(_e1014.z)) - _e1015);
            phi_22780_ = ((((_e965 * _e1021.x) + (_e966 * _e1021.y)) + (_e968 * _e1021.z)) * _e446.x);
        }
        let _e1032 = phi_22780_;
        phi_22829_ = _e1032;
        if (_e446.y > 0f) {
            let _e1036 = vec3((_e956 > 1.5f));
            let _e1037 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1036);
            let _e1038 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1036);
            let _e1040 = vec3<f32>(0f, _e961.y, 0f);
            let _e1043 = textureSampleGrad(global_15, global_5, _e440, _e438.xy, _e438.zw);
            let _e1046 = global_8.member_6[2u];
            if (_e1046 > 0.5f) {
                if (_e1046 > 1.5f) {
                    phi_22773_ = _e1043.xw;
                } else {
                    phi_22773_ = _e1043.xy;
                }
                let _e1052 = phi_22773_;
                let _e1054 = ((_e1052 * 2f) - vec2<f32>(1f, 1f));
                phi_22774_ = vec3<f32>(_e1054.x, _e1054.y, sqrt(clamp((1f - dot(_e1054, _e1054)), 0f, 1f)));
            } else {
                phi_22774_ = ((_e1043.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1066 = phi_22774_;
            let _e1069 = global_8.member_4[2u];
            let _e1071 = (_e1066.xy * _e1069);
            let _e1076 = vec3<f32>(_e1071.x, _e1066.y, _e1066.z);
            let _e1086 = (vec3<f32>(dot(_e946, _e1037), dot(_e946, _e1038), dot(_e946, _e1040)) + vec3<f32>(0f, 0f, 1f));
            let _e1087 = (vec3<f32>(_e1076.x, _e1071.y, _e1076.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1093 = (((_e1086 * dot(_e1086, _e1087)) / vec3(_e1086.z)) - _e1087);
            phi_22829_ = (_e1032 + ((((_e1037 * _e1093.x) + (_e1038 * _e1093.y)) + (_e1040 * _e1093.z)) * _e446.y));
        }
        let _e1105 = phi_22829_;
        phi_22830_ = _e1105;
        if (_e446.z > 0f) {
            let _e1108 = vec3(_e959);
            let _e1109 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1108);
            let _e1110 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1108);
            let _e1112 = vec3<f32>(0f, 0f, _e961.z);
            let _e1115 = textureSampleGrad(global_15, global_5, _e436, _e434.xy, _e434.zw);
            let _e1118 = global_8.member_6[2u];
            if (_e1118 > 0.5f) {
                if (_e1118 > 1.5f) {
                    phi_22822_ = _e1115.xw;
                } else {
                    phi_22822_ = _e1115.xy;
                }
                let _e1124 = phi_22822_;
                let _e1126 = ((_e1124 * 2f) - vec2<f32>(1f, 1f));
                phi_22823_ = vec3<f32>(_e1126.x, _e1126.y, sqrt(clamp((1f - dot(_e1126, _e1126)), 0f, 1f)));
            } else {
                phi_22823_ = ((_e1115.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1138 = phi_22823_;
            let _e1141 = global_8.member_4[2u];
            let _e1143 = (_e1138.xy * _e1141);
            let _e1148 = vec3<f32>(_e1143.x, _e1138.y, _e1138.z);
            let _e1158 = (vec3<f32>(dot(_e946, _e1109), dot(_e946, _e1110), dot(_e946, _e1112)) + vec3<f32>(0f, 0f, 1f));
            let _e1159 = (vec3<f32>(_e1148.x, _e1143.y, _e1148.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1165 = (((_e1158 * dot(_e1158, _e1159)) / vec3(_e1158.z)) - _e1159);
            phi_22830_ = (_e1105 + ((((_e1109 * _e1165.x) + (_e1110 * _e1165.y)) + (_e1112 * _e1165.z)) * _e446.z));
        }
        let _e1177 = phi_22830_;
        let _e1178 = global_12;
        let _e1179 = global_13;
        let _e1180 = global_14;
        let _e1183 = cross(_e1178, _e1179);
        phi_22834_ = normalize(((mat3x3<f32>(cross(_e1179, _e1180), cross(_e1180, _e1178), _e1183) * _e1177) * select(1f, -1f, (dot(_e1183, _e1180) < 0f))));
    } else {
        phi_22835_ = _e948;
        if _e952 {
            let _e1191 = global_10;
            let _e1192 = _e1191.xyz;
            let _e1195 = (_e1192 - (_e948 * dot(_e948, _e1192)));
            phi_22836_ = _e948;
            if (dot(_e1195, _e1195) > 0.000000000001f) {
                let _e1198 = normalize(_e1195);
                let _e1201 = global_10[3u];
                let _e1205 = textureSample(global_15, global_5, _e292);
                let _e1208 = global_8.member_6[2u];
                if (_e1208 > 0.5f) {
                    if (_e1208 > 1.5f) {
                        phi_22650_ = _e1205.xw;
                    } else {
                        phi_22650_ = _e1205.xy;
                    }
                    let _e1214 = phi_22650_;
                    let _e1216 = ((_e1214 * 2f) - vec2<f32>(1f, 1f));
                    phi_22651_ = vec3<f32>(_e1216.x, _e1216.y, sqrt(clamp((1f - dot(_e1216, _e1216)), 0f, 1f)));
                } else {
                    phi_22651_ = ((_e1205.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1228 = phi_22651_;
                let _e1231 = global_8.member_4[2u];
                let _e1233 = (_e1228.xy * _e1231);
                phi_22836_ = normalize((((_e1198 * _e1233.x) + ((cross(_e948, _e1198) * select(1f, -1f, (_e1201 < 0f))) * _e1233.y)) + (_e948 * _e1228.z)));
            }
            let _e1244 = phi_22836_;
            phi_22835_ = _e1244;
        }
        let _e1246 = phi_22835_;
        phi_22834_ = _e1246;
    }
    let _e1248 = phi_22834_;
    let _e1251 = global_8.member_5[3u];
    let _e1252 = (_e1251 > 0.5f);
    if _e1252 {
        let _e1255 = global_8.member_1[2u];
        phi_22831_ = clamp(_e1255, 0f, 1f);
    } else {
        phi_22831_ = 0f;
    }
    let _e1258 = phi_22831_;
    phi_4299_ = _e1252;
    if _e1252 {
        let _e1259 = global_28;
        phi_4299_ = !(_e1259);
    }
    let _e1262 = phi_4299_;
    phi_23511_ = _e1248;
    if (_e1262 && (_e1258 <= 0f)) {
        phi_23511_ = -(_e1248);
    }
    let _e1267 = phi_23511_;
    let _e1269 = global.member_4;
    let _e1271 = normalize(_e1269.xyz);
    let _e1273 = global.member_6;
    let _e1274 = _e1273.xyz;
    let _e1275 = global_17;
    let _e1276 = (_e1274 - _e1275);
    let _e1277 = normalize(_e1276);
    let _e1279 = normalize((_e1271 + _e1277));
    let _e1280 = global_28;
    let _e1282 = (_e897 * select(-1f, 1f, _e1280));
    let _e1284 = global_29[0u];
    let _e1285 = (_e1284 > 0.5f);
    let _e1288 = global.member_5[3u];
    phi_23558_ = 1f;
    phi_23492_ = _e895;
    if ((_e1288 > 0.5f) && _e1285) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1294 = global.member_21[0u];
                let _e1295 = i32(_e1294);
                let _e1297 = global.member_20;
                let _e1302 = global.member_20[3u];
                let _e1303 = (dot(_e1297.xyz, _e1275) + _e1302);
                phi_22837_ = 0i;
                loop {
                    let _e1305 = phi_22837_;
                    local_29 = _e1305;
                    local_30 = _e1305;
                    local_31 = _e1305;
                    local_32 = _e1305;
                    local_33 = _e1305;
                    local_34 = _e1305;
                    local_36 = _e1305;
                    local_37 = _e1305;
                    local_38 = _e1305;
                    let _e1307 = (_e1305 < (_e1295 - 1i));
                    phi_6946_ = _e1307;
                    if _e1307 {
                        let _e1310 = global.member_16[_e1305];
                        phi_6946_ = (_e1303 > _e1310);
                    }
                    let _e1313 = phi_6946_;
                    if _e1313 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_22837_ = (_e1305 + 1i);
                    }
                }
                let _e1317 = local_29;
                let _e1319 = global.member_16[_e1317];
                if (_e1303 > _e1319) {
                    phi_22893_ = vec3<f32>(1f, 1f, 1f);
                    phi_22892_ = 1f;
                    break;
                }
                let _e1323 = local_30;
                let _e1325 = global.member_18[_e1323];
                let _e1327 = (_e1275 + (_e1282 * _e1325));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1331 = local_31;
                        let _e1333 = global.member_14[_e1331];
                        let _e1338 = (_e1333 * vec4<f32>(_e1327.x, _e1327.y, _e1327.z, 1f));
                        let _e1340 = (_e1338.x < 0f);
                        phi_7059_ = _e1340;
                        if !(_e1340) {
                            phi_7059_ = (_e1338.x > 1f);
                        }
                        let _e1344 = phi_7059_;
                        phi_7066_ = _e1344;
                        if !(_e1344) {
                            phi_7066_ = (_e1338.y < 0f);
                        }
                        let _e1349 = phi_7066_;
                        phi_7073_ = _e1349;
                        if !(_e1349) {
                            phi_7073_ = (_e1338.y > 1f);
                        }
                        let _e1354 = phi_7073_;
                        if _e1354 {
                            phi_22850_ = 1f;
                            break;
                        }
                        let _e1356 = local_32;
                        let _e1360 = local_33;
                        let _e1366 = global.member_23;
                        let _e1367 = _e1366.xy;
                        let _e1368 = (vec2<f32>(f32((_e1356 & 1i)), f32((_e1360 >> bitcast<u32>(1i)))) * _e1367);
                        let _e1373 = local_34;
                        let _e1375 = global.member_19[_e1373];
                        let _e1376 = (min(_e1338.z, 1f) - _e1375);
                        let _e1379 = global.member_22;
                        let _e1380 = _e1379.xy;
                        let _e1381 = (_e1380 * 0.5f);
                        let _e1383 = (_e1368 + (_e1338.xy * _e1367));
                        let _e1384 = (_e1368 + _e1381);
                        let _e1386 = ((_e1368 + _e1367) - _e1381);
                        let _e1391 = vec4<f32>(_e1384.x, _e1384.y, _e1386.x, _e1386.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1395 = global.member_22[2u];
                                let _e1396 = i32(_e1395);
                                if (_e1396 <= 0i) {
                                    let _e1400 = clamp(_e1383, _e1391.xy, _e1391.zw);
                                    let _e1405 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1400.x, _e1400.y, _e1376).xy, _e1376);
                                    phi_22849_ = _e1405;
                                    break;
                                }
                                let _e1407 = ((_e1383 / _e1380) + vec2<f32>(0.5f, 0.5f));
                                let _e1408 = floor(_e1407);
                                let _e1409 = (_e1407 - _e1408);
                                let _e1411 = (_e1396 == 1i);
                                if _e1411 {
                                    let _e1412 = (_e1409 * 2f);
                                    local_24[0i] = (vec2<f32>(3f, 3f) - _e1412);
                                    local_24[1i] = (vec2<f32>(1f, 1f) + _e1412);
                                    let _e1418 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(2f, 2f) - _e1409) / _e1418) - vec2<f32>(1f, 1f));
                                    let _e1422 = local_24[1i];
                                    local_25[1i] = ((_e1409 / _e1422) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1426 = (_e1409 * 3f);
                                    local_24[0i] = (vec2<f32>(4f, 4f) - _e1426);
                                    local_24[1i] = vec2<f32>(7f, 7f);
                                    local_24[2i] = (vec2<f32>(1f, 1f) + _e1426);
                                    let _e1434 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1409 * 2f)) / _e1434) - vec2<f32>(2f, 2f));
                                    let _e1439 = local_24[1i];
                                    local_25[1i] = ((vec2<f32>(3f, 3f) + _e1409) / _e1439);
                                    let _e1442 = local_24[2i];
                                    local_25[2i] = ((_e1409 / _e1442) + vec2<f32>(2f, 2f));
                                }
                                let _e1447 = select(3i, 2i, _e1411);
                                phi_22842_ = 0f;
                                phi_22839_ = 0i;
                                loop {
                                    let _e1449 = phi_22842_;
                                    let _e1451 = phi_22839_;
                                    local_35 = _e1449;
                                    if (_e1451 < _e1447) {
                                        phi_22848_ = _e1449;
                                        phi_22845_ = 0i;
                                        loop {
                                            let _e1454 = phi_22848_;
                                            let _e1456 = phi_22845_;
                                            local_56 = _e1454;
                                            if (_e1456 < _e1447) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1460 = local_25[_e1456][0u];
                                                let _e1463 = local_25[_e1451][1u];
                                                let _e1469 = clamp((_e1380 * ((_e1408 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1460, _e1463))), _e1391.xy, _e1391.zw);
                                                let _e1472 = local_24[_e1456][0u];
                                                let _e1475 = local_24[_e1451][1u];
                                                let _e1481 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1469.x, _e1469.y, _e1376).xy, _e1376);
                                                phi_22848_ = (_e1454 + ((_e1472 * _e1475) * _e1481));
                                                phi_22845_ = (_e1456 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e8368 = local_56;
                                        phi_22842_ = _e8368;
                                        phi_22839_ = (_e1451 + 1i);
                                    }
                                }
                                let _e1487 = local_35;
                                phi_22849_ = (_e1487 * select(0.0069444445f, 0.0625f, _e1411));
                                break;
                            }
                        }
                        let _e1490 = phi_22849_;
                        phi_22850_ = _e1490;
                        break;
                    }
                }
                let _e1492 = phi_22850_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1494 = local_36;
                let _e1496 = local_26[_e1494];
                let _e1499 = local_37;
                let _e1501 = global.member_17[_e1499];
                phi_22890_ = _e1492;
                phi_22887_ = _e1496;
                if (_e1303 > _e1501) {
                    let _e1505 = ((_e1303 - _e1501) / (_e1319 - _e1501));
                    let _e1507 = local_38;
                    let _e1508 = (_e1507 + 1i);
                    if (_e1508 < _e1295) {
                        let _e1512 = global.member_18[_e1508];
                        let _e1514 = (_e1275 + (_e1282 * _e1512));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1518 = global.member_14[_e1508];
                                let _e1523 = (_e1518 * vec4<f32>(_e1514.x, _e1514.y, _e1514.z, 1f));
                                let _e1525 = (_e1523.x < 0f);
                                phi_7346_ = _e1525;
                                if !(_e1525) {
                                    phi_7346_ = (_e1523.x > 1f);
                                }
                                let _e1529 = phi_7346_;
                                phi_7353_ = _e1529;
                                if !(_e1529) {
                                    phi_7353_ = (_e1523.y < 0f);
                                }
                                let _e1534 = phi_7353_;
                                phi_7360_ = _e1534;
                                if !(_e1534) {
                                    phi_7360_ = (_e1523.y > 1f);
                                }
                                let _e1539 = phi_7360_;
                                if _e1539 {
                                    phi_22870_ = 1f;
                                    break;
                                }
                                let _e1547 = global.member_23;
                                let _e1548 = _e1547.xy;
                                let _e1549 = (vec2<f32>(f32((_e1508 & 1i)), f32((_e1508 >> bitcast<u32>(1i)))) * _e1548);
                                let _e1554 = global.member_19[_e1508];
                                let _e1555 = (min(_e1523.z, 1f) - _e1554);
                                let _e1558 = global.member_22;
                                let _e1559 = _e1558.xy;
                                let _e1560 = (_e1559 * 0.5f);
                                let _e1562 = (_e1549 + (_e1523.xy * _e1548));
                                let _e1563 = (_e1549 + _e1560);
                                let _e1565 = ((_e1549 + _e1548) - _e1560);
                                let _e1570 = vec4<f32>(_e1563.x, _e1563.y, _e1565.x, _e1565.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1574 = global.member_22[2u];
                                        let _e1575 = i32(_e1574);
                                        if (_e1575 <= 0i) {
                                            let _e1579 = clamp(_e1562, _e1570.xy, _e1570.zw);
                                            let _e1584 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1579.x, _e1579.y, _e1555).xy, _e1555);
                                            phi_22869_ = _e1584;
                                            break;
                                        }
                                        let _e1586 = ((_e1562 / _e1559) + vec2<f32>(0.5f, 0.5f));
                                        let _e1587 = floor(_e1586);
                                        let _e1588 = (_e1586 - _e1587);
                                        let _e1590 = (_e1575 == 1i);
                                        if _e1590 {
                                            let _e1591 = (_e1588 * 2f);
                                            local_22[0i] = (vec2<f32>(3f, 3f) - _e1591);
                                            local_22[1i] = (vec2<f32>(1f, 1f) + _e1591);
                                            let _e1597 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(2f, 2f) - _e1588) / _e1597) - vec2<f32>(1f, 1f));
                                            let _e1601 = local_22[1i];
                                            local_23[1i] = ((_e1588 / _e1601) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1605 = (_e1588 * 3f);
                                            local_22[0i] = (vec2<f32>(4f, 4f) - _e1605);
                                            local_22[1i] = vec2<f32>(7f, 7f);
                                            local_22[2i] = (vec2<f32>(1f, 1f) + _e1605);
                                            let _e1613 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1588 * 2f)) / _e1613) - vec2<f32>(2f, 2f));
                                            let _e1618 = local_22[1i];
                                            local_23[1i] = ((vec2<f32>(3f, 3f) + _e1588) / _e1618);
                                            let _e1621 = local_22[2i];
                                            local_23[2i] = ((_e1588 / _e1621) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1626 = select(3i, 2i, _e1590);
                                        phi_22862_ = 0f;
                                        phi_22859_ = 0i;
                                        loop {
                                            let _e1628 = phi_22862_;
                                            let _e1630 = phi_22859_;
                                            local_39 = _e1628;
                                            if (_e1630 < _e1626) {
                                                phi_22868_ = _e1628;
                                                phi_22865_ = 0i;
                                                loop {
                                                    let _e1633 = phi_22868_;
                                                    let _e1635 = phi_22865_;
                                                    local_57 = _e1633;
                                                    if (_e1635 < _e1626) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1639 = local_23[_e1635][0u];
                                                        let _e1642 = local_23[_e1630][1u];
                                                        let _e1648 = clamp((_e1559 * ((_e1587 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1639, _e1642))), _e1570.xy, _e1570.zw);
                                                        let _e1651 = local_22[_e1635][0u];
                                                        let _e1654 = local_22[_e1630][1u];
                                                        let _e1660 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1648.x, _e1648.y, _e1555).xy, _e1555);
                                                        phi_22868_ = (_e1633 + ((_e1651 * _e1654) * _e1660));
                                                        phi_22865_ = (_e1635 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8383 = local_57;
                                                phi_22862_ = _e8383;
                                                phi_22859_ = (_e1630 + 1i);
                                            }
                                        }
                                        let _e1666 = local_39;
                                        phi_22869_ = (_e1666 * select(0.0069444445f, 0.0625f, _e1590));
                                        break;
                                    }
                                }
                                let _e1669 = phi_22869_;
                                phi_22870_ = _e1669;
                                break;
                            }
                        }
                        let _e1671 = phi_22870_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1674 = local_27[_e1508];
                        phi_22891_ = mix(_e1492, _e1671, _e1505);
                        phi_22888_ = mix(_e1496, _e1674, vec3(_e1505));
                    } else {
                        phi_22891_ = mix(_e1492, 1f, _e1505);
                        phi_22888_ = _e1496;
                    }
                    let _e1679 = phi_22891_;
                    let _e1681 = phi_22888_;
                    phi_22890_ = _e1679;
                    phi_22887_ = _e1681;
                }
                let _e1683 = phi_22890_;
                let _e1685 = phi_22887_;
                let _e1688 = global.member_22[3u];
                phi_22893_ = select(vec3<f32>(1f, 1f, 1f), _e1685, vec3((_e1688 > 0.5f)));
                phi_22892_ = _e1683;
                break;
            }
        }
        let _e1693 = phi_22893_;
        let _e1695 = phi_22892_;
        phi_23558_ = _e1695;
        phi_23492_ = (_e895 * _e1693);
    }
    let _e1698 = phi_23558_;
    let _e1700 = phi_23492_;
    let _e1702 = global.member_5;
    let _e1706 = global.member_4[3u];
    let _e1707 = (_e1702.xyz * _e1706);
    let _e1708 = (_e900 > 0.5f);
    if _e1708 {
        phi_23226_ = 1f;
    } else {
        let _e1711 = global_8.member_4[3u];
        if _e296 {
            phi_23149_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e1716 = textureSampleGrad(global_23, global_5, _e444, _e442.xy, _e442.zw);
                phi_23149_ = (_e1716 * _e446.x);
            }
            let _e1719 = phi_23149_;
            phi_23223_ = _e1719;
            if (_e446.y > 0f) {
                let _e1724 = textureSampleGrad(global_23, global_5, _e440, _e438.xy, _e438.zw);
                phi_23223_ = (_e1719 + (_e1724 * _e446.y));
            }
            let _e1728 = phi_23223_;
            phi_23224_ = _e1728;
            if (_e446.z > 0f) {
                let _e1733 = textureSampleGrad(global_23, global_5, _e436, _e434.xy, _e434.zw);
                phi_23224_ = (_e1728 + (_e1733 * _e446.z));
            }
            let _e1737 = phi_23224_;
            phi_23225_ = _e1737;
        } else {
            let _e1738 = textureSample(global_23, global_5, _e292);
            phi_23225_ = _e1738;
        }
        let _e1740 = phi_23225_;
        phi_23226_ = (1f + (_e1711 * (_e1740.x - 1f)));
    }
    let _e1746 = phi_23226_;
    phi_23318_ = _e1746;
    if _e901 {
        let _e1749 = global_8.member_4[3u];
        if _e296 {
            phi_23251_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e1754 = textureSampleGrad(global_30, global_5, _e444, _e442.xy, _e442.zw);
                phi_23251_ = (_e1754 * _e446.x);
            }
            let _e1757 = phi_23251_;
            phi_23263_ = _e1757;
            if (_e446.y > 0f) {
                let _e1762 = textureSampleGrad(global_30, global_5, _e440, _e438.xy, _e438.zw);
                phi_23263_ = (_e1757 + (_e1762 * _e446.y));
            }
            let _e1766 = phi_23263_;
            phi_23264_ = _e1766;
            if (_e446.z > 0f) {
                let _e1771 = textureSampleGrad(global_30, global_5, _e436, _e434.xy, _e434.zw);
                phi_23264_ = (_e1766 + (_e1771 * _e446.z));
            }
            let _e1775 = phi_23264_;
            phi_23265_ = _e1775;
        } else {
            let _e1776 = textureSample(global_30, global_5, _e292);
            phi_23265_ = _e1776;
        }
        let _e1778 = phi_23265_;
        phi_23318_ = ((1f + (_e1749 * (_e1778.x - 1f))) * _e944.w);
    }
    let _e1786 = phi_23318_;
    let _e1788 = global_10[3u];
    let _e1789 = abs(_e1788);
    phi_23660_ = _e1786;
    if (_e1789 > 0f) {
        phi_23660_ = (_e1786 * min(_e1789, 1f));
    }
    let _e1794 = phi_23660_;
    if !(_e1252) {
        let _e1796 = dot(_e1267, _e1271);
        let _e1803 = global_8.member_1[3u];
        let _e1807 = global_8.member_1[2u];
        let _e1814 = global.member_29[0u];
        let _e1815 = (_e1814 > 0.5f);
        if _e1815 {
            let _e1817 = global.member_29;
            let _e1824 = ((_e1817.z * _e1267.x) - (_e1817.w * _e1267.z));
            let _e1828 = ((_e1817.w * _e1267.x) + (_e1817.z * _e1267.z));
            let _e1832 = (1.092548f * _e1824);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1267.y), (0.488603f * _e1828), (0.488603f * _e1824), (_e1832 * _e1267.y), ((1.092548f * _e1267.y) * _e1828), (0.315392f * (((3f * _e1828) * _e1828) - 1f)), (_e1832 * _e1828), (0.546274f * ((_e1824 * _e1824) - (_e1267.y * _e1267.y))));
            phi_24187_ = vec3<f32>(0f, 0f, 0f);
            phi_24186_ = 0i;
            loop {
                let _e1847 = phi_24187_;
                let _e1849 = phi_24186_;
                local_40 = _e1847;
                if (_e1849 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1853 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1849, 0i)), 0i);
                    let _e1856 = local_21[_e1849];
                    phi_24187_ = (_e1847 + (_e1853.xyz * _e1856));
                    phi_24186_ = (_e1849 + 1i);
                }
            }
            let _e1861 = local_40;
            let _e1865 = global.member_29[1u];
            phi_24188_ = (max(_e1861, vec3<f32>(0f, 0f, 0f)) * _e1865);
        } else {
            let _e1868 = global.member_9;
            let _e1871 = global.member_8;
            let _e1880 = global.member_8[3u];
            phi_24188_ = (mix(_e1868.xyz, _e1871.xyz, vec3(((_e1267.y * 0.5f) + 0.5f))) * _e1880);
        }
        let _e1883 = phi_24188_;
        let _e1889 = ((_e1700 * ((_e1883 * _e1794) + ((_e1707 * max(_e1796, 0f)) * _e1698))) + ((_e1707 * ((pow(max(dot(_e1267, _e1279), 0f), _e1803) * _e1807) * step(0f, _e1796))) * _e1698));
        let _e1892 = global.member_34[1u];
        phi_24215_ = _e1889;
        if (_e1892 > 0.5f) {
            if _e1815 {
                let _e1895 = global.member_29;
                let _e1902 = ((_e1895.z * _e1267.x) - (_e1895.w * _e1267.z));
                let _e1906 = ((_e1895.w * _e1267.x) + (_e1895.z * _e1267.z));
                let _e1910 = (1.092548f * _e1902);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1267.y), (0.488603f * _e1906), (0.488603f * _e1902), (_e1910 * _e1267.y), ((1.092548f * _e1267.y) * _e1906), (0.315392f * (((3f * _e1906) * _e1906) - 1f)), (_e1910 * _e1906), (0.546274f * ((_e1902 * _e1902) - (_e1267.y * _e1267.y))));
                phi_24198_ = vec3<f32>(0f, 0f, 0f);
                phi_24197_ = 0i;
                loop {
                    let _e1925 = phi_24198_;
                    let _e1927 = phi_24197_;
                    local_41 = _e1925;
                    if (_e1927 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1931 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1927, 0i)), 0i);
                        let _e1934 = local_20[_e1927];
                        phi_24198_ = (_e1925 + (_e1931.xyz * _e1934));
                        phi_24197_ = (_e1927 + 1i);
                    }
                }
                let _e1939 = local_41;
                let _e1943 = global.member_29[1u];
                phi_24199_ = (max(_e1939, vec3<f32>(0f, 0f, 0f)) * _e1943);
            } else {
                let _e1946 = global.member_9;
                let _e1949 = global.member_8;
                let _e1958 = global.member_8[3u];
                phi_24199_ = (mix(_e1946.xyz, _e1949.xyz, vec3(((_e1267.y * 0.5f) + 0.5f))) * _e1958);
            }
            let _e1961 = phi_24199_;
            let _e1965 = global.member_34[0u];
            phi_24205_ = _e1961;
            phi_24204_ = 0i;
            loop {
                let _e1968 = phi_24205_;
                let _e1970 = phi_24204_;
                local_42 = _e1968;
                if (_e1970 < i32(_e1892)) {
                    let _e1973 = (8i * (i32(_e1965) + _e1970));
                    let _e1977 = global_3.member[(_e1973 + 3i)];
                    let _e1978 = bitcast<vec4<f32>>(_e1977);
                    let _e1981 = global_3.member[_e1973];
                    let _e1982 = bitcast<vec4<f32>>(_e1981);
                    let _e1986 = global_3.member[(_e1973 + 1i)];
                    let _e1987 = bitcast<vec4<f32>>(_e1986);
                    let _e1991 = global_3.member[(_e1973 + 2i)];
                    let _e1992 = bitcast<vec4<f32>>(_e1991);
                    let _e1993 = _e1982.xyz;
                    let _e1997 = _e1987.xyz;
                    let _e2001 = _e1992.xyz;
                    let _e2005 = vec3<f32>((dot(_e1993, _e1275) + _e1982.w), (dot(_e1997, _e1275) + _e1987.w), (dot(_e2001, _e1275) + _e1992.w));
                    let _e2006 = _e1978.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2010 = (_e2006 - abs(_e2005));
                            let _e2015 = min(_e2010.x, min(_e2010.y, _e2010.z));
                            if (_e2015 <= 0f) {
                                phi_24466_ = 0f;
                                break;
                            }
                            if (_e1978.w <= 0f) {
                                phi_24466_ = 1f;
                                break;
                            }
                            let _e2019 = min((_e2015 / _e1978.w), 1f);
                            phi_24466_ = ((_e2019 * _e2019) * (3f - (2f * _e2019)));
                            break;
                        }
                    }
                    let _e2025 = phi_24466_;
                    if (_e2025 <= 0f) {
                        phi_24503_ = _e1968;
                        continue;
                    }
                    let _e2030 = global_3.member[(_e1973 + 4i)];
                    let _e2032 = bitcast<vec4<f32>>(_e2030).xyz;
                    let _e2036 = global_3.member[(_e1973 + 5i)];
                    let _e2037 = bitcast<vec4<f32>>(_e2036);
                    let _e2042 = global_3.member[(_e1973 + 6i)][0u];
                    let _e2043 = bitcast<i32>(_e2042);
                    let _e2044 = dot(_e1993, _e1267);
                    let _e2045 = dot(_e1997, _e1267);
                    let _e2046 = dot(_e2001, _e1267);
                    let _e2047 = vec3<f32>(_e2044, _e2045, _e2046);
                    let _e2053 = ((_e1275 + (_e1267 * _e2037.x)) + (_e1277 * _e2037.y));
                    let _e2068 = clamp(((((vec3<f32>((dot(_e1993, _e2053) + _e1982.w), (dot(_e1997, _e2053) + _e1987.w), (dot(_e2001, _e2053) + _e1992.w)) + _e2006) / max((_e2006 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2032) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2032 - vec3<f32>(1f, 1f, 1f)));
                    let _e2069 = vec3<i32>(_e2032);
                    let _e2073 = min(vec3<i32>(_e2068), max((_e2069 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2075 = (_e2068 - vec3<f32>(_e2073));
                    let _e2076 = (0.488603f * _e2045);
                    let _e2077 = (0.488603f * _e2046);
                    let _e2078 = (0.488603f * _e2044);
                    let _e2079 = (1.092548f * _e2044);
                    let _e2080 = (_e2079 * _e2045);
                    let _e2082 = ((1.092548f * _e2045) * _e2046);
                    let _e2086 = (0.315392f * (((3f * _e2046) * _e2046) - 1f));
                    let _e2087 = (_e2079 * _e2046);
                    let _e2091 = (0.546274f * ((_e2044 * _e2044) - (_e2045 * _e2045)));
                    let _e2092 = (_e2069 - vec3<i32>(1i, 1i, 1i));
                    let _e2093 = min(_e2073, _e2092);
                    let _e2104 = (_e2043 + ((_e2093.x + (_e2069.x * (_e2093.y + (_e2069.y * _e2093.z)))) * 4i));
                    let _e2105 = (vec3<f32>(1f, 1f, 1f) - _e2075);
                    let _e2112 = ((((((vec3<f32>(_e2093) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2032) * _e2006) * 2f) - _e2006) - _e2005);
                    let _e2118 = (dot((_e2112 * inverseSqrt(max(dot(_e2112, _e2112), 0.0000000001f))), _e2047) + 1f);
                    let _e2121 = (_e2105.x * _e2105.y);
                    let _e2128 = (_e2104 + 3i);
                    let _e2132 = global_3.member[_e2128][1u];
                    let _e2137 = (((_e2121 * _e2105.z) * ((0.25f * (_e2118 * _e2118)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2132).y > 0.5f)));
                    let _e2140 = global_3.member[_e2104];
                    let _e2144 = global_3.member[(_e2104 + 1i)];
                    let _e2148 = global_3.member[(_e2104 + 2i)];
                    let _e2151 = global_3.member[_e2128];
                    let _e2153 = unpack2x16float(_e2140.x);
                    let _e2155 = unpack2x16float(_e2140.y);
                    let _e2157 = unpack2x16float(_e2140.z);
                    let _e2159 = unpack2x16float(_e2140.w);
                    let _e2161 = unpack2x16float(_e2144.x);
                    let _e2163 = unpack2x16float(_e2144.y);
                    let _e2165 = unpack2x16float(_e2144.z);
                    let _e2167 = unpack2x16float(_e2144.w);
                    let _e2169 = unpack2x16float(_e2148.x);
                    let _e2171 = unpack2x16float(_e2148.y);
                    let _e2173 = unpack2x16float(_e2148.z);
                    let _e2175 = unpack2x16float(_e2148.w);
                    let _e2177 = unpack2x16float(_e2151.x);
                    let _e2233 = ((((((((((vec3<f32>(_e2153.x, _e2153.y, _e2155.x) * 0.282095f) + (vec3<f32>(_e2155.y, _e2157.x, _e2157.y) * _e2076)) + (vec3<f32>(_e2159.x, _e2159.y, _e2161.x) * _e2077)) + (vec3<f32>(_e2161.y, _e2163.x, _e2163.y) * _e2078)) + (vec3<f32>(_e2165.x, _e2165.y, _e2167.x) * _e2080)) + (vec3<f32>(_e2167.y, _e2169.x, _e2169.y) * _e2082)) + (vec3<f32>(_e2171.x, _e2171.y, _e2173.x) * _e2086)) + (vec3<f32>(_e2173.y, _e2175.x, _e2175.y) * _e2087)) + (vec3<f32>(_e2177.x, _e2177.y, unpack2x16float(_e2151.y).x) * _e2091)) * _e2137);
                    let _e2239 = min((_e2073 + vec3<i32>(1i, 0i, 0i)), _e2092);
                    let _e2248 = (_e2043 + ((_e2239.x + (_e2069.x * (_e2239.y + (_e2069.y * _e2239.z)))) * 4i));
                    let _e2255 = ((((((vec3<f32>(_e2239) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2032) * _e2006) * 2f) - _e2006) - _e2005);
                    let _e2261 = (dot((_e2255 * inverseSqrt(max(dot(_e2255, _e2255), 0.0000000001f))), _e2047) + 1f);
                    let _e2263 = (_e2075.x * _e2105.y);
                    let _e2269 = (_e2248 + 3i);
                    let _e2273 = global_3.member[_e2269][1u];
                    let _e2278 = (((_e2263 * _e2105.z) * ((0.25f * (_e2261 * _e2261)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2273).y > 0.5f)));
                    let _e2281 = global_3.member[_e2248];
                    let _e2285 = global_3.member[(_e2248 + 1i)];
                    let _e2289 = global_3.member[(_e2248 + 2i)];
                    let _e2292 = global_3.member[_e2269];
                    let _e2294 = unpack2x16float(_e2281.x);
                    let _e2296 = unpack2x16float(_e2281.y);
                    let _e2298 = unpack2x16float(_e2281.z);
                    let _e2300 = unpack2x16float(_e2281.w);
                    let _e2302 = unpack2x16float(_e2285.x);
                    let _e2304 = unpack2x16float(_e2285.y);
                    let _e2306 = unpack2x16float(_e2285.z);
                    let _e2308 = unpack2x16float(_e2285.w);
                    let _e2310 = unpack2x16float(_e2289.x);
                    let _e2312 = unpack2x16float(_e2289.y);
                    let _e2314 = unpack2x16float(_e2289.z);
                    let _e2316 = unpack2x16float(_e2289.w);
                    let _e2318 = unpack2x16float(_e2292.x);
                    let _e2374 = ((((((((((vec3<f32>(_e2294.x, _e2294.y, _e2296.x) * 0.282095f) + (vec3<f32>(_e2296.y, _e2298.x, _e2298.y) * _e2076)) + (vec3<f32>(_e2300.x, _e2300.y, _e2302.x) * _e2077)) + (vec3<f32>(_e2302.y, _e2304.x, _e2304.y) * _e2078)) + (vec3<f32>(_e2306.x, _e2306.y, _e2308.x) * _e2080)) + (vec3<f32>(_e2308.y, _e2310.x, _e2310.y) * _e2082)) + (vec3<f32>(_e2312.x, _e2312.y, _e2314.x) * _e2086)) + (vec3<f32>(_e2314.y, _e2316.x, _e2316.y) * _e2087)) + (vec3<f32>(_e2318.x, _e2318.y, unpack2x16float(_e2292.y).x) * _e2091)) * _e2278);
                    let _e2381 = min((_e2073 + vec3<i32>(0i, 1i, 0i)), _e2092);
                    let _e2390 = (_e2043 + ((_e2381.x + (_e2069.x * (_e2381.y + (_e2069.y * _e2381.z)))) * 4i));
                    let _e2397 = ((((((vec3<f32>(_e2381) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2032) * _e2006) * 2f) - _e2006) - _e2005);
                    let _e2403 = (dot((_e2397 * inverseSqrt(max(dot(_e2397, _e2397), 0.0000000001f))), _e2047) + 1f);
                    let _e2405 = (_e2105.x * _e2075.y);
                    let _e2411 = (_e2390 + 3i);
                    let _e2415 = global_3.member[_e2411][1u];
                    let _e2420 = (((_e2405 * _e2105.z) * ((0.25f * (_e2403 * _e2403)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2415).y > 0.5f)));
                    let _e2423 = global_3.member[_e2390];
                    let _e2427 = global_3.member[(_e2390 + 1i)];
                    let _e2431 = global_3.member[(_e2390 + 2i)];
                    let _e2434 = global_3.member[_e2411];
                    let _e2436 = unpack2x16float(_e2423.x);
                    let _e2438 = unpack2x16float(_e2423.y);
                    let _e2440 = unpack2x16float(_e2423.z);
                    let _e2442 = unpack2x16float(_e2423.w);
                    let _e2444 = unpack2x16float(_e2427.x);
                    let _e2446 = unpack2x16float(_e2427.y);
                    let _e2448 = unpack2x16float(_e2427.z);
                    let _e2450 = unpack2x16float(_e2427.w);
                    let _e2452 = unpack2x16float(_e2431.x);
                    let _e2454 = unpack2x16float(_e2431.y);
                    let _e2456 = unpack2x16float(_e2431.z);
                    let _e2458 = unpack2x16float(_e2431.w);
                    let _e2460 = unpack2x16float(_e2434.x);
                    let _e2516 = ((((((((((vec3<f32>(_e2436.x, _e2436.y, _e2438.x) * 0.282095f) + (vec3<f32>(_e2438.y, _e2440.x, _e2440.y) * _e2076)) + (vec3<f32>(_e2442.x, _e2442.y, _e2444.x) * _e2077)) + (vec3<f32>(_e2444.y, _e2446.x, _e2446.y) * _e2078)) + (vec3<f32>(_e2448.x, _e2448.y, _e2450.x) * _e2080)) + (vec3<f32>(_e2450.y, _e2452.x, _e2452.y) * _e2082)) + (vec3<f32>(_e2454.x, _e2454.y, _e2456.x) * _e2086)) + (vec3<f32>(_e2456.y, _e2458.x, _e2458.y) * _e2087)) + (vec3<f32>(_e2460.x, _e2460.y, unpack2x16float(_e2434.y).x) * _e2091)) * _e2420);
                    let _e2523 = min((_e2073 + vec3<i32>(1i, 1i, 0i)), _e2092);
                    let _e2532 = (_e2043 + ((_e2523.x + (_e2069.x * (_e2523.y + (_e2069.y * _e2523.z)))) * 4i));
                    let _e2539 = ((((((vec3<f32>(_e2523) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2032) * _e2006) * 2f) - _e2006) - _e2005);
                    let _e2545 = (dot((_e2539 * inverseSqrt(max(dot(_e2539, _e2539), 0.0000000001f))), _e2047) + 1f);
                    let _e2546 = (_e2075.x * _e2075.y);
                    let _e2552 = (_e2532 + 3i);
                    let _e2556 = global_3.member[_e2552][1u];
                    let _e2561 = (((_e2546 * _e2105.z) * ((0.25f * (_e2545 * _e2545)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2556).y > 0.5f)));
                    let _e2564 = global_3.member[_e2532];
                    let _e2568 = global_3.member[(_e2532 + 1i)];
                    let _e2572 = global_3.member[(_e2532 + 2i)];
                    let _e2575 = global_3.member[_e2552];
                    let _e2577 = unpack2x16float(_e2564.x);
                    let _e2579 = unpack2x16float(_e2564.y);
                    let _e2581 = unpack2x16float(_e2564.z);
                    let _e2583 = unpack2x16float(_e2564.w);
                    let _e2585 = unpack2x16float(_e2568.x);
                    let _e2587 = unpack2x16float(_e2568.y);
                    let _e2589 = unpack2x16float(_e2568.z);
                    let _e2591 = unpack2x16float(_e2568.w);
                    let _e2593 = unpack2x16float(_e2572.x);
                    let _e2595 = unpack2x16float(_e2572.y);
                    let _e2597 = unpack2x16float(_e2572.z);
                    let _e2599 = unpack2x16float(_e2572.w);
                    let _e2601 = unpack2x16float(_e2575.x);
                    let _e2657 = ((((((((((vec3<f32>(_e2577.x, _e2577.y, _e2579.x) * 0.282095f) + (vec3<f32>(_e2579.y, _e2581.x, _e2581.y) * _e2076)) + (vec3<f32>(_e2583.x, _e2583.y, _e2585.x) * _e2077)) + (vec3<f32>(_e2585.y, _e2587.x, _e2587.y) * _e2078)) + (vec3<f32>(_e2589.x, _e2589.y, _e2591.x) * _e2080)) + (vec3<f32>(_e2591.y, _e2593.x, _e2593.y) * _e2082)) + (vec3<f32>(_e2595.x, _e2595.y, _e2597.x) * _e2086)) + (vec3<f32>(_e2597.y, _e2599.x, _e2599.y) * _e2087)) + (vec3<f32>(_e2601.x, _e2601.y, unpack2x16float(_e2575.y).x) * _e2091)) * _e2561);
                    let _e2664 = min((_e2073 + vec3<i32>(0i, 0i, 1i)), _e2092);
                    let _e2673 = (_e2043 + ((_e2664.x + (_e2069.x * (_e2664.y + (_e2069.y * _e2664.z)))) * 4i));
                    let _e2680 = ((((((vec3<f32>(_e2664) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2032) * _e2006) * 2f) - _e2006) - _e2005);
                    let _e2686 = (dot((_e2680 * inverseSqrt(max(dot(_e2680, _e2680), 0.0000000001f))), _e2047) + 1f);
                    let _e2693 = (_e2673 + 3i);
                    let _e2697 = global_3.member[_e2693][1u];
                    let _e2702 = (((_e2121 * _e2075.z) * ((0.25f * (_e2686 * _e2686)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2697).y > 0.5f)));
                    let _e2705 = global_3.member[_e2673];
                    let _e2709 = global_3.member[(_e2673 + 1i)];
                    let _e2713 = global_3.member[(_e2673 + 2i)];
                    let _e2716 = global_3.member[_e2693];
                    let _e2718 = unpack2x16float(_e2705.x);
                    let _e2720 = unpack2x16float(_e2705.y);
                    let _e2722 = unpack2x16float(_e2705.z);
                    let _e2724 = unpack2x16float(_e2705.w);
                    let _e2726 = unpack2x16float(_e2709.x);
                    let _e2728 = unpack2x16float(_e2709.y);
                    let _e2730 = unpack2x16float(_e2709.z);
                    let _e2732 = unpack2x16float(_e2709.w);
                    let _e2734 = unpack2x16float(_e2713.x);
                    let _e2736 = unpack2x16float(_e2713.y);
                    let _e2738 = unpack2x16float(_e2713.z);
                    let _e2740 = unpack2x16float(_e2713.w);
                    let _e2742 = unpack2x16float(_e2716.x);
                    let _e2798 = ((((((((((vec3<f32>(_e2718.x, _e2718.y, _e2720.x) * 0.282095f) + (vec3<f32>(_e2720.y, _e2722.x, _e2722.y) * _e2076)) + (vec3<f32>(_e2724.x, _e2724.y, _e2726.x) * _e2077)) + (vec3<f32>(_e2726.y, _e2728.x, _e2728.y) * _e2078)) + (vec3<f32>(_e2730.x, _e2730.y, _e2732.x) * _e2080)) + (vec3<f32>(_e2732.y, _e2734.x, _e2734.y) * _e2082)) + (vec3<f32>(_e2736.x, _e2736.y, _e2738.x) * _e2086)) + (vec3<f32>(_e2738.y, _e2740.x, _e2740.y) * _e2087)) + (vec3<f32>(_e2742.x, _e2742.y, unpack2x16float(_e2716.y).x) * _e2091)) * _e2702);
                    let _e2805 = min((_e2073 + vec3<i32>(1i, 0i, 1i)), _e2092);
                    let _e2814 = (_e2043 + ((_e2805.x + (_e2069.x * (_e2805.y + (_e2069.y * _e2805.z)))) * 4i));
                    let _e2821 = ((((((vec3<f32>(_e2805) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2032) * _e2006) * 2f) - _e2006) - _e2005);
                    let _e2827 = (dot((_e2821 * inverseSqrt(max(dot(_e2821, _e2821), 0.0000000001f))), _e2047) + 1f);
                    let _e2833 = (_e2814 + 3i);
                    let _e2837 = global_3.member[_e2833][1u];
                    let _e2842 = (((_e2263 * _e2075.z) * ((0.25f * (_e2827 * _e2827)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2837).y > 0.5f)));
                    let _e2845 = global_3.member[_e2814];
                    let _e2849 = global_3.member[(_e2814 + 1i)];
                    let _e2853 = global_3.member[(_e2814 + 2i)];
                    let _e2856 = global_3.member[_e2833];
                    let _e2858 = unpack2x16float(_e2845.x);
                    let _e2860 = unpack2x16float(_e2845.y);
                    let _e2862 = unpack2x16float(_e2845.z);
                    let _e2864 = unpack2x16float(_e2845.w);
                    let _e2866 = unpack2x16float(_e2849.x);
                    let _e2868 = unpack2x16float(_e2849.y);
                    let _e2870 = unpack2x16float(_e2849.z);
                    let _e2872 = unpack2x16float(_e2849.w);
                    let _e2874 = unpack2x16float(_e2853.x);
                    let _e2876 = unpack2x16float(_e2853.y);
                    let _e2878 = unpack2x16float(_e2853.z);
                    let _e2880 = unpack2x16float(_e2853.w);
                    let _e2882 = unpack2x16float(_e2856.x);
                    let _e2938 = ((((((((((vec3<f32>(_e2858.x, _e2858.y, _e2860.x) * 0.282095f) + (vec3<f32>(_e2860.y, _e2862.x, _e2862.y) * _e2076)) + (vec3<f32>(_e2864.x, _e2864.y, _e2866.x) * _e2077)) + (vec3<f32>(_e2866.y, _e2868.x, _e2868.y) * _e2078)) + (vec3<f32>(_e2870.x, _e2870.y, _e2872.x) * _e2080)) + (vec3<f32>(_e2872.y, _e2874.x, _e2874.y) * _e2082)) + (vec3<f32>(_e2876.x, _e2876.y, _e2878.x) * _e2086)) + (vec3<f32>(_e2878.y, _e2880.x, _e2880.y) * _e2087)) + (vec3<f32>(_e2882.x, _e2882.y, unpack2x16float(_e2856.y).x) * _e2091)) * _e2842);
                    let _e2945 = min((_e2073 + vec3<i32>(0i, 1i, 1i)), _e2092);
                    let _e2954 = (_e2043 + ((_e2945.x + (_e2069.x * (_e2945.y + (_e2069.y * _e2945.z)))) * 4i));
                    let _e2961 = ((((((vec3<f32>(_e2945) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2032) * _e2006) * 2f) - _e2006) - _e2005);
                    let _e2967 = (dot((_e2961 * inverseSqrt(max(dot(_e2961, _e2961), 0.0000000001f))), _e2047) + 1f);
                    let _e2973 = (_e2954 + 3i);
                    let _e2977 = global_3.member[_e2973][1u];
                    let _e2982 = (((_e2405 * _e2075.z) * ((0.25f * (_e2967 * _e2967)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2977).y > 0.5f)));
                    let _e2985 = global_3.member[_e2954];
                    let _e2989 = global_3.member[(_e2954 + 1i)];
                    let _e2993 = global_3.member[(_e2954 + 2i)];
                    let _e2996 = global_3.member[_e2973];
                    let _e2998 = unpack2x16float(_e2985.x);
                    let _e3000 = unpack2x16float(_e2985.y);
                    let _e3002 = unpack2x16float(_e2985.z);
                    let _e3004 = unpack2x16float(_e2985.w);
                    let _e3006 = unpack2x16float(_e2989.x);
                    let _e3008 = unpack2x16float(_e2989.y);
                    let _e3010 = unpack2x16float(_e2989.z);
                    let _e3012 = unpack2x16float(_e2989.w);
                    let _e3014 = unpack2x16float(_e2993.x);
                    let _e3016 = unpack2x16float(_e2993.y);
                    let _e3018 = unpack2x16float(_e2993.z);
                    let _e3020 = unpack2x16float(_e2993.w);
                    let _e3022 = unpack2x16float(_e2996.x);
                    let _e3078 = ((((((((((vec3<f32>(_e2998.x, _e2998.y, _e3000.x) * 0.282095f) + (vec3<f32>(_e3000.y, _e3002.x, _e3002.y) * _e2076)) + (vec3<f32>(_e3004.x, _e3004.y, _e3006.x) * _e2077)) + (vec3<f32>(_e3006.y, _e3008.x, _e3008.y) * _e2078)) + (vec3<f32>(_e3010.x, _e3010.y, _e3012.x) * _e2080)) + (vec3<f32>(_e3012.y, _e3014.x, _e3014.y) * _e2082)) + (vec3<f32>(_e3016.x, _e3016.y, _e3018.x) * _e2086)) + (vec3<f32>(_e3018.y, _e3020.x, _e3020.y) * _e2087)) + (vec3<f32>(_e3022.x, _e3022.y, unpack2x16float(_e2996.y).x) * _e2091)) * _e2982);
                    let _e3085 = min((_e2073 + vec3<i32>(1i, 1i, 1i)), _e2092);
                    let _e3094 = (_e2043 + ((_e3085.x + (_e2069.x * (_e3085.y + (_e2069.y * _e3085.z)))) * 4i));
                    let _e3101 = ((((((vec3<f32>(_e3085) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2032) * _e2006) * 2f) - _e2006) - _e2005);
                    let _e3107 = (dot((_e3101 * inverseSqrt(max(dot(_e3101, _e3101), 0.0000000001f))), _e2047) + 1f);
                    let _e3113 = (_e3094 + 3i);
                    let _e3117 = global_3.member[_e3113][1u];
                    let _e3122 = (((_e2546 * _e2075.z) * ((0.25f * (_e3107 * _e3107)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3117).y > 0.5f)));
                    let _e3125 = global_3.member[_e3094];
                    let _e3129 = global_3.member[(_e3094 + 1i)];
                    let _e3133 = global_3.member[(_e3094 + 2i)];
                    let _e3136 = global_3.member[_e3113];
                    let _e3138 = unpack2x16float(_e3125.x);
                    let _e3140 = unpack2x16float(_e3125.y);
                    let _e3142 = unpack2x16float(_e3125.z);
                    let _e3144 = unpack2x16float(_e3125.w);
                    let _e3146 = unpack2x16float(_e3129.x);
                    let _e3148 = unpack2x16float(_e3129.y);
                    let _e3150 = unpack2x16float(_e3129.z);
                    let _e3152 = unpack2x16float(_e3129.w);
                    let _e3154 = unpack2x16float(_e3133.x);
                    let _e3156 = unpack2x16float(_e3133.y);
                    let _e3158 = unpack2x16float(_e3133.z);
                    let _e3160 = unpack2x16float(_e3133.w);
                    let _e3162 = unpack2x16float(_e3136.x);
                    let _e3218 = ((((((((((vec3<f32>(_e3138.x, _e3138.y, _e3140.x) * 0.282095f) + (vec3<f32>(_e3140.y, _e3142.x, _e3142.y) * _e2076)) + (vec3<f32>(_e3144.x, _e3144.y, _e3146.x) * _e2077)) + (vec3<f32>(_e3146.y, _e3148.x, _e3148.y) * _e2078)) + (vec3<f32>(_e3150.x, _e3150.y, _e3152.x) * _e2080)) + (vec3<f32>(_e3152.y, _e3154.x, _e3154.y) * _e2082)) + (vec3<f32>(_e3156.x, _e3156.y, _e3158.x) * _e2086)) + (vec3<f32>(_e3158.y, _e3160.x, _e3160.y) * _e2087)) + (vec3<f32>(_e3162.x, _e3162.y, unpack2x16float(_e3136.y).x) * _e2091)) * _e3122);
                    let _e3223 = (((((((vec4<f32>(_e2233.x, _e2233.y, _e2233.z, _e2137) + vec4<f32>(_e2374.x, _e2374.y, _e2374.z, _e2278)) + vec4<f32>(_e2516.x, _e2516.y, _e2516.z, _e2420)) + vec4<f32>(_e2657.x, _e2657.y, _e2657.z, _e2561)) + vec4<f32>(_e2798.x, _e2798.y, _e2798.z, _e2702)) + vec4<f32>(_e2938.x, _e2938.y, _e2938.z, _e2842)) + vec4<f32>(_e3078.x, _e3078.y, _e3078.z, _e2982)) + vec4<f32>(_e3218.x, _e3218.y, _e3218.z, _e3122));
                    phi_24504_ = _e1968;
                    if (_e3223.w > 0.00001f) {
                        phi_24504_ = mix(_e1968, ((max(_e3223.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3223.w)) * _e2037.z), vec3(_e2025));
                    }
                    let _e3235 = phi_24504_;
                    phi_24503_ = _e3235;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3237 = phi_24503_;
                    phi_24205_ = _e3237;
                    phi_24204_ = (_e1970 + 1i);
                }
            }
            let _e3240 = local_42;
            phi_24215_ = (_e1889 + ((_e1700 * (_e3240 - _e1961)) * _e1794));
        }
        let _e3246 = phi_24215_;
        let _e3249 = global.member_13[3u];
        phi_24214_ = _e3246;
        if (_e3249 > 0.5f) {
            let _e3252 = global.member_11;
            let _e3257 = global.member_11[3u];
            let _e3259 = global_20;
            let _e3262 = global.member_12;
            let _e3267 = global.member_13;
            let _e3270 = clamp(floor((_e3259.xy * _e3262.xy)), vec2<f32>(0f, 0f), (_e3267.xy - vec2<f32>(1f, 1f)));
            let _e3275 = global.member_12[2u];
            let _e3279 = global.member_12[3u];
            let _e3284 = global.member_13[2u];
            let _e3289 = global.member_13[1u];
            let _e3295 = global.member_13[0u];
            let _e3299 = u32(((((clamp(floor(((log2(max((dot(_e3252.xyz, _e1275) + _e3257), 0.000001f)) * _e3275) + _e3279)), 0f, (_e3284 - 1f)) * _e3289) + _e3270.y) * _e3295) + _e3270.x));
            let _e3306 = global_21.member[(_e3299 >> bitcast<u32>(2i))][(_e3299 & 3u)];
            let _e3307 = (_e3306 & 65535u);
            phi_24216_ = _e3246;
            phi_24212_ = _e3307;
            loop {
                let _e3311 = phi_24216_;
                let _e3313 = phi_24212_;
                local_61 = _e3311;
                if (_e3313 < (_e3307 + (_e3306 >> bitcast<u32>(16i)))) {
                    let _e3316 = (_e3313 / 3u);
                    let _e3323 = global_22.member[(_e3316 >> bitcast<u32>(2i))][(_e3316 & 3u)];
                    let _e3329 = ((_e3323 >> bitcast<u32>(((_e3313 - (_e3316 * 3u)) * 10u))) & 1023u);
                    let _e3332 = global_16.member[_e3329];
                    let _e3334 = (_e3332.xyz - _e1275);
                    let _e3335 = dot(_e3334, _e3334);
                    let _e3337 = (_e3335 * _e3332.w);
                    let _e3340 = clamp((1f - (_e3337 * _e3337)), 0f, 1f);
                    let _e3343 = (_e3334 * inverseSqrt(max(_e3335, 0.00000001f)));
                    let _e3346 = global_18.member[_e3329];
                    let _e3349 = global_19.member[_e3329];
                    let _e3357 = clamp(((dot(-(_e3343), _e3349.xyz) * _e3346.w) + _e3349.w), 0f, 1f);
                    let _e3364 = (_e3346.xyz * ((((_e3340 * _e3340) * _e3357) * _e3357) / max(_e3335, 0.0001f)));
                    phi_24431_ = _e3364;
                    if _e1285 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3368 = global.member_21[2u];
                                let _e3369 = u32(_e3368);
                                if (_e3329 < _e3369) {
                                    let _e3373 = global.member_26[_e3329];
                                    let _e3376 = global.member_15[_e3329];
                                    let _e3385 = (_e3373.z * max((_e3376 * vec4<f32>(_e1275.x, _e1275.y, _e1275.z, 1f)).w, 0f));
                                    let _e3388 = global.member_25[0u];
                                    let _e3394 = global.member_25[1u];
                                    let _e3397 = ((_e1275 + (_e1282 * (_e3385 * _e3388))) + (_e3343 * (_e3385 * _e3394)));
                                    let _e3402 = (_e3376 * vec4<f32>(_e3397.x, _e3397.y, _e3397.z, 1f));
                                    if (_e3402.w <= 0f) {
                                        phi_24380_ = 1f;
                                        break;
                                    }
                                    let _e3407 = (_e3402.xyz / vec3(_e3402.w));
                                    let _e3409 = (_e3407.x < 0f);
                                    phi_11033_ = _e3409;
                                    if !(_e3409) {
                                        phi_11033_ = (_e3407.x > 1f);
                                    }
                                    let _e3413 = phi_11033_;
                                    phi_11040_ = _e3413;
                                    if !(_e3413) {
                                        phi_11040_ = (_e3407.y < 0f);
                                    }
                                    let _e3418 = phi_11040_;
                                    phi_11047_ = _e3418;
                                    if !(_e3418) {
                                        phi_11047_ = (_e3407.y > 1f);
                                    }
                                    let _e3423 = phi_11047_;
                                    phi_11054_ = _e3423;
                                    if !(_e3423) {
                                        phi_11054_ = (_e3407.z > 1f);
                                    }
                                    let _e3428 = phi_11054_;
                                    if _e3428 {
                                        phi_24380_ = 1f;
                                        break;
                                    }
                                    let _e3431 = _e3373.xy;
                                    let _e3433 = global.member_23;
                                    let _e3434 = _e3433.zw;
                                    let _e3436 = global.member_22;
                                    let _e3437 = _e3436.xy;
                                    let _e3438 = (_e3437 * 0.5f);
                                    let _e3440 = (_e3431 + (_e3407.xy * _e3434));
                                    let _e3441 = (_e3431 + _e3438);
                                    let _e3443 = ((_e3431 + _e3434) - _e3438);
                                    let _e3448 = vec4<f32>(_e3441.x, _e3441.y, _e3443.x, _e3443.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3452 = global.member_22[2u];
                                            let _e3453 = i32(_e3452);
                                            if (_e3453 <= 0i) {
                                                let _e3457 = clamp(_e3440, _e3448.xy, _e3448.zw);
                                                let _e3462 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3457.x, _e3457.y, _e3407.z).xy, _e3407.z);
                                                phi_24379_ = _e3462;
                                                break;
                                            }
                                            let _e3464 = ((_e3440 / _e3437) + vec2<f32>(0.5f, 0.5f));
                                            let _e3465 = floor(_e3464);
                                            let _e3466 = (_e3464 - _e3465);
                                            let _e3468 = (_e3453 == 1i);
                                            if _e3468 {
                                                let _e3469 = (_e3466 * 2f);
                                                local_16[0i] = (vec2<f32>(3f, 3f) - _e3469);
                                                local_16[1i] = (vec2<f32>(1f, 1f) + _e3469);
                                                let _e3475 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(2f, 2f) - _e3466) / _e3475) - vec2<f32>(1f, 1f));
                                                let _e3479 = local_16[1i];
                                                local_17[1i] = ((_e3466 / _e3479) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3483 = (_e3466 * 3f);
                                                local_16[0i] = (vec2<f32>(4f, 4f) - _e3483);
                                                local_16[1i] = vec2<f32>(7f, 7f);
                                                local_16[2i] = (vec2<f32>(1f, 1f) + _e3483);
                                                let _e3491 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3466 * 2f)) / _e3491) - vec2<f32>(2f, 2f));
                                                let _e3496 = local_16[1i];
                                                local_17[1i] = ((vec2<f32>(3f, 3f) + _e3466) / _e3496);
                                                let _e3499 = local_16[2i];
                                                local_17[2i] = ((_e3466 / _e3499) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3504 = select(3i, 2i, _e3468);
                                            phi_24372_ = 0f;
                                            phi_24369_ = 0i;
                                            loop {
                                                let _e3506 = phi_24372_;
                                                let _e3508 = phi_24369_;
                                                local_43 = _e3506;
                                                if (_e3508 < _e3504) {
                                                    phi_24378_ = _e3506;
                                                    phi_24375_ = 0i;
                                                    loop {
                                                        let _e3511 = phi_24378_;
                                                        let _e3513 = phi_24375_;
                                                        local_59 = _e3511;
                                                        if (_e3513 < _e3504) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3517 = local_17[_e3513][0u];
                                                            let _e3520 = local_17[_e3508][1u];
                                                            let _e3526 = clamp((_e3437 * ((_e3465 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3517, _e3520))), _e3448.xy, _e3448.zw);
                                                            let _e3529 = local_16[_e3513][0u];
                                                            let _e3532 = local_16[_e3508][1u];
                                                            let _e3538 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3526.x, _e3526.y, _e3407.z).xy, _e3407.z);
                                                            phi_24378_ = (_e3511 + ((_e3529 * _e3532) * _e3538));
                                                            phi_24375_ = (_e3513 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8434 = local_59;
                                                    phi_24372_ = _e8434;
                                                    phi_24369_ = (_e3508 + 1i);
                                                }
                                            }
                                            let _e3544 = local_43;
                                            phi_24379_ = (_e3544 * select(0.0069444445f, 0.0625f, _e3468));
                                            break;
                                        }
                                    }
                                    let _e3547 = phi_24379_;
                                    phi_24380_ = _e3547;
                                    break;
                                }
                                let _e3548 = (_e3329 - _e3369);
                                let _e3551 = global.member_21[3u];
                                if (_e3548 >= u32(_e3551)) {
                                    phi_24380_ = 1f;
                                    break;
                                }
                                let _e3556 = global.member_27[_e3548];
                                let _e3559 = global.member_28[_e3548];
                                let _e3561 = _e3556.xyz;
                                let _e3564 = (_e3556.w * length((_e1275 - _e3561)));
                                let _e3567 = global.member_25[0u];
                                let _e3573 = global.member_25[1u];
                                let _e3577 = (((_e1275 + (_e1282 * (_e3564 * _e3567))) + (_e3343 * (_e3564 * _e3573))) - _e3561);
                                let _e3578 = abs(_e3577);
                                let _e3581 = (_e3578.x >= _e3578.y);
                                phi_11124_ = _e3581;
                                if _e3581 {
                                    phi_11124_ = (_e3578.x >= _e3578.z);
                                }
                                let _e3585 = phi_11124_;
                                if _e3585 {
                                    phi_24356_ = select(1i, 0i, (_e3577.x > 0f));
                                    phi_24354_ = _e3578.x;
                                } else {
                                    let _e3590 = (_e3578.y >= _e3578.z);
                                    if _e3590 {
                                        phi_24357_ = select(3i, 2i, (_e3577.y > 0f));
                                    } else {
                                        phi_24357_ = select(5i, 4i, (_e3577.z > 0f));
                                    }
                                    let _e3598 = phi_24357_;
                                    phi_24356_ = _e3598;
                                    phi_24354_ = select(_e3578.z, _e3578.y, _e3590);
                                }
                                let _e3601 = phi_24356_;
                                let _e3603 = phi_24354_;
                                if (_e3603 <= 0f) {
                                    phi_24380_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3606 = local_18[_e3601];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3609 = local_19[_e3601];
                                let _e3614 = global.member_24[2u];
                                let _e3617 = (vec2<f32>(dot(_e3577, _e3606), dot(_e3577, _e3609)) / vec2((_e3603 * _e3614)));
                                let _e3621 = (_e3559.z + (_e3559.w / _e3603));
                                if (_e3621 > 1f) {
                                    phi_24380_ = 1f;
                                    break;
                                }
                                let _e3636 = global.member_24;
                                let _e3637 = _e3636.xy;
                                let _e3639 = (_e3559.xy + (vec2<f32>(f32((_e3601 - (i32(floor((f32(_e3601) / f32(3i)))) * 3i))), f32((_e3601 / 3i))) * _e3637));
                                let _e3648 = global.member_22;
                                let _e3649 = _e3648.xy;
                                let _e3650 = (_e3649 * 0.5f);
                                let _e3652 = (_e3639 + (vec2<f32>((0.5f + (0.5f * _e3617.x)), (0.5f - (0.5f * _e3617.y))) * _e3637));
                                let _e3653 = (_e3639 + _e3650);
                                let _e3655 = ((_e3639 + _e3637) - _e3650);
                                let _e3660 = vec4<f32>(_e3653.x, _e3653.y, _e3655.x, _e3655.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3664 = global.member_22[2u];
                                        let _e3665 = i32(_e3664);
                                        if (_e3665 <= 0i) {
                                            let _e3669 = clamp(_e3652, _e3660.xy, _e3660.zw);
                                            let _e3674 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3669.x, _e3669.y, _e3621).xy, _e3621);
                                            phi_24368_ = _e3674;
                                            break;
                                        }
                                        let _e3676 = ((_e3652 / _e3649) + vec2<f32>(0.5f, 0.5f));
                                        let _e3677 = floor(_e3676);
                                        let _e3678 = (_e3676 - _e3677);
                                        let _e3680 = (_e3665 == 1i);
                                        if _e3680 {
                                            let _e3681 = (_e3678 * 2f);
                                            local_14[0i] = (vec2<f32>(3f, 3f) - _e3681);
                                            local_14[1i] = (vec2<f32>(1f, 1f) + _e3681);
                                            let _e3687 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(2f, 2f) - _e3678) / _e3687) - vec2<f32>(1f, 1f));
                                            let _e3691 = local_14[1i];
                                            local_15[1i] = ((_e3678 / _e3691) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3695 = (_e3678 * 3f);
                                            local_14[0i] = (vec2<f32>(4f, 4f) - _e3695);
                                            local_14[1i] = vec2<f32>(7f, 7f);
                                            local_14[2i] = (vec2<f32>(1f, 1f) + _e3695);
                                            let _e3703 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(3f, 3f) - (_e3678 * 2f)) / _e3703) - vec2<f32>(2f, 2f));
                                            let _e3708 = local_14[1i];
                                            local_15[1i] = ((vec2<f32>(3f, 3f) + _e3678) / _e3708);
                                            let _e3711 = local_14[2i];
                                            local_15[2i] = ((_e3678 / _e3711) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3716 = select(3i, 2i, _e3680);
                                        phi_24361_ = 0f;
                                        phi_24358_ = 0i;
                                        loop {
                                            let _e3718 = phi_24361_;
                                            let _e3720 = phi_24358_;
                                            local_44 = _e3718;
                                            if (_e3720 < _e3716) {
                                                phi_24367_ = _e3718;
                                                phi_24364_ = 0i;
                                                loop {
                                                    let _e3723 = phi_24367_;
                                                    let _e3725 = phi_24364_;
                                                    local_60 = _e3723;
                                                    if (_e3725 < _e3716) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3729 = local_15[_e3725][0u];
                                                        let _e3732 = local_15[_e3720][1u];
                                                        let _e3738 = clamp((_e3649 * ((_e3677 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3729, _e3732))), _e3660.xy, _e3660.zw);
                                                        let _e3741 = local_14[_e3725][0u];
                                                        let _e3744 = local_14[_e3720][1u];
                                                        let _e3750 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3738.x, _e3738.y, _e3621).xy, _e3621);
                                                        phi_24367_ = (_e3723 + ((_e3741 * _e3744) * _e3750));
                                                        phi_24364_ = (_e3725 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8446 = local_60;
                                                phi_24361_ = _e8446;
                                                phi_24358_ = (_e3720 + 1i);
                                            }
                                        }
                                        let _e3756 = local_44;
                                        phi_24368_ = (_e3756 * select(0.0069444445f, 0.0625f, _e3680));
                                        break;
                                    }
                                }
                                let _e3759 = phi_24368_;
                                phi_24380_ = _e3759;
                                break;
                            }
                        }
                        let _e3761 = phi_24380_;
                        phi_24431_ = (_e3364 * _e3761);
                    }
                    let _e3764 = phi_24431_;
                    let _e3765 = dot(_e1267, _e3343);
                    local_58 = (_e3311 + (((_e1700 * max(_e3765, 0f)) * _e3764) + (_e3764 * ((pow(max(dot(_e1267, normalize((_e3343 + _e1277))), 0f), _e1803) * _e1807) * step(0f, _e3765)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8426 = local_58;
                    phi_24216_ = _e8426;
                    phi_24212_ = (_e3313 + bitcast<u32>(1i));
                }
            }
            let _e8456 = local_61;
            phi_24214_ = _e8456;
        }
        let _e3783 = phi_24214_;
        phi_24213_ = _e3783;
    } else {
        if _e296 {
            phi_23348_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e3788 = textureSampleGrad(global_30, global_5, _e444, _e442.xy, _e442.zw);
                phi_23348_ = (_e3788 * _e446.x);
            }
            let _e3791 = phi_23348_;
            phi_23362_ = _e3791;
            if (_e446.y > 0f) {
                let _e3796 = textureSampleGrad(global_30, global_5, _e440, _e438.xy, _e438.zw);
                phi_23362_ = (_e3791 + (_e3796 * _e446.y));
            }
            let _e3800 = phi_23362_;
            phi_23363_ = _e3800;
            if (_e446.z > 0f) {
                let _e3805 = textureSampleGrad(global_30, global_5, _e436, _e434.xy, _e434.zw);
                phi_23363_ = (_e3800 + (_e3805 * _e446.z));
            }
            let _e3809 = phi_23363_;
            phi_23364_ = _e3809;
        } else {
            let _e3810 = textureSample(global_30, global_5, _e292);
            phi_23364_ = _e3810;
        }
        let _e3812 = phi_23364_;
        let _e3815 = global_8.member_4[0u];
        let _e3819 = global_31[1u];
        let _e3821 = clamp(((_e3815 * _e3812.z) * _e3819), 0f, 1f);
        let _e3824 = global_8.member_4[1u];
        let _e3828 = global_31[0u];
        let _e3830 = clamp(((_e3824 * _e3812.y) * _e3828), 0.045f, 1f);
        phi_23501_ = _e3821;
        phi_23483_ = _e3830;
        if (_e893 > 0f) {
            phi_23501_ = mix(_e3821, _e891.y, _e893);
            phi_23483_ = mix(_e3830, max(_e891.x, 0.045f), _e893);
        }
        let _e3838 = phi_23501_;
        let _e3840 = phi_23483_;
        let _e3841 = (_e3840 * _e3840);
        let _e3843 = (_e1700 * (1f - _e3838));
        let _e3845 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1700, vec3(_e3838));
        let _e3846 = (_e1258 > 0f);
        phi_23542_ = _e1267;
        if _e3846 {
            let _e3847 = dpdx(_e1275);
            let _e3848 = dpdy(_e1275);
            let _e3849 = cross(_e3847, _e3848);
            phi_23543_ = _e1267;
            if (dot(_e3849, _e3849) > 0.00000000000000000001f) {
                phi_23543_ = normalize(((normalize(_e3849) * select(1f, -1f, (dot(_e3849, _e1277) < 0f))) + (_e1267 - _e897)));
            }
            let _e3861 = phi_23543_;
            phi_23542_ = _e3861;
        }
        let _e3863 = phi_23542_;
        let _e3865 = max(dot(_e3863, _e1277), 0.0001f);
        let _e3868 = dot(_e3863, _e1271);
        let _e3869 = clamp(_e3868, 0f, 1f);
        let _e3871 = clamp(dot(_e3863, _e1279), 0f, 1f);
        let _e3873 = clamp(dot(_e1277, _e1279), 0f, 1f);
        phi_23547_ = _e3865;
        phi_23546_ = _e3873;
        if _e3846 {
            phi_23547_ = max(_e3865, 0.5f);
            phi_23546_ = max(_e3873, 0.5f);
        }
        let _e3877 = phi_23547_;
        let _e3879 = phi_23546_;
        let _e3882 = (vec3<f32>(1f, 1f, 1f) - _e3845);
        let _e3884 = (_e3845 + (_e3882 * pow((1f - _e3879), 5f)));
        let _e3885 = (_e3841 * _e3841);
        let _e3887 = (_e3885 - 1f);
        let _e3889 = (((_e3871 * _e3871) * _e3887) + 1f);
        let _e3894 = (1f - _e3885);
        let _e3897 = sqrt((((_e3877 * _e3877) * _e3894) + _e3885));
        let _e3916 = ((((((vec3<f32>(1f, 1f, 1f) - _e3884) * _e3843) * clamp(dot(_e1267, _e1271), 0f, 1f)) + (((_e3884 * ((_e3885 / ((3.1415927f * _e3889) * _e3889)) * (0.5f / max(((_e3869 * _e3897) + (_e3877 * sqrt((((_e3869 * _e3869) * _e3894) + _e3885)))), 0.00001f)))) * 3.1415927f) * _e3869)) * _e1707) * _e1698);
        phi_23674_ = _e3916;
        if _e3846 {
            phi_23674_ = (_e3916 + (((((_e3843 * _e1707) * _e1698) * _e1258) * clamp(-(_e3868), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1277), _e1271), 0f, 1f), 3f)))));
        }
        let _e3932 = phi_23674_;
        let _e3935 = global.member_29[0u];
        let _e3936 = (_e3935 > 0.5f);
        if _e3936 {
            let _e3941 = textureSample(global_6, global_7, (((vec2<f32>(_e3877, _e3840) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3944 = global.member_29;
            let _e3951 = ((_e3944.z * _e1267.x) - (_e3944.w * _e1267.z));
            let _e3955 = ((_e3944.w * _e1267.x) + (_e3944.z * _e1267.z));
            let _e3959 = (1.092548f * _e3951);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1267.y), (0.488603f * _e3955), (0.488603f * _e3951), (_e3959 * _e1267.y), ((1.092548f * _e1267.y) * _e3955), (0.315392f * (((3f * _e3955) * _e3955) - 1f)), (_e3959 * _e3955), (0.546274f * ((_e3951 * _e3951) - (_e1267.y * _e1267.y))));
            phi_23578_ = vec3<f32>(0f, 0f, 0f);
            phi_23577_ = 0i;
            loop {
                let _e3974 = phi_23578_;
                let _e3976 = phi_23577_;
                local_45 = _e3974;
                if (_e3976 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3980 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e3976, 0i)), 0i);
                    let _e3983 = local_13[_e3976];
                    phi_23578_ = (_e3974 + (_e3980.xyz * _e3983));
                    phi_23577_ = (_e3976 + 1i);
                }
            }
            let _e3988 = local_45;
            let _e3992 = global.member_29[1u];
            let _e3995 = reflect(-(_e1277), _e3863);
            let _e4012 = vec2<f32>(((atan2(((_e3944.z * _e3995.x) - (_e3944.w * _e3995.z)), -(((_e3944.w * _e3995.x) + (_e3944.z * _e3995.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3995.y, -1f, 1f)) * 0.31830987f));
            let _e4013 = (_e3840 * 5f);
            let _e4015 = min(i32(_e4013), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4017 = local_11[_e4015];
            let _e4021 = ((_e4012 * vec2<f32>(_e4017.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4022 = floor(_e4021);
            let _e4023 = (_e4021 - _e4022);
            let _e4025 = i32(_e4022.x);
            let _e4027 = i32(_e4022.y);
            phi_23581_ = _e4025;
            if (_e4025 < 0i) {
                phi_23581_ = (_e4025 + _e4017.z);
            }
            let _e4032 = phi_23581_;
            phi_23582_ = _e4032;
            if (_e4032 >= _e4017.z) {
                phi_23582_ = (_e4032 - _e4017.z);
            }
            let _e4037 = phi_23582_;
            let _e4038 = (_e4037 + 1i);
            let _e4040 = select(_e4038, 0i, (_e4038 == _e4017.z));
            let _e4044 = min((_e4027 + 1i), (_e4017.w - 1i));
            let _e4045 = max(_e4027, 0i);
            let _e4046 = _e4017.xy;
            let _e4049 = textureLoad(global_4, (_e4046 + vec2<i32>(_e4037, _e4045)), 0i);
            let _e4053 = textureLoad(global_4, (_e4046 + vec2<i32>(_e4040, _e4045)), 0i);
            let _e4057 = textureLoad(global_4, (_e4046 + vec2<i32>(_e4037, _e4044)), 0i);
            let _e4061 = textureLoad(global_4, (_e4046 + vec2<i32>(_e4040, _e4044)), 0i);
            let _e4064 = vec3(_e4023.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4072 = local_12[(_e4015 + 1i)];
            let _e4076 = ((_e4012 * vec2<f32>(_e4072.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4077 = floor(_e4076);
            let _e4078 = (_e4076 - _e4077);
            let _e4080 = i32(_e4077.x);
            let _e4082 = i32(_e4077.y);
            phi_23588_ = _e4080;
            if (_e4080 < 0i) {
                phi_23588_ = (_e4080 + _e4072.z);
            }
            let _e4087 = phi_23588_;
            phi_23589_ = _e4087;
            if (_e4087 >= _e4072.z) {
                phi_23589_ = (_e4087 - _e4072.z);
            }
            let _e4092 = phi_23589_;
            let _e4093 = (_e4092 + 1i);
            let _e4095 = select(_e4093, 0i, (_e4093 == _e4072.z));
            let _e4099 = min((_e4082 + 1i), (_e4072.w - 1i));
            let _e4100 = max(_e4082, 0i);
            let _e4101 = _e4072.xy;
            let _e4104 = textureLoad(global_4, (_e4101 + vec2<i32>(_e4092, _e4100)), 0i);
            let _e4108 = textureLoad(global_4, (_e4101 + vec2<i32>(_e4095, _e4100)), 0i);
            let _e4112 = textureLoad(global_4, (_e4101 + vec2<i32>(_e4092, _e4099)), 0i);
            let _e4116 = textureLoad(global_4, (_e4101 + vec2<i32>(_e4095, _e4099)), 0i);
            let _e4119 = vec3(_e4078.x);
            phi_23632_ = (max(_e3988, vec3<f32>(0f, 0f, 0f)) * _e3992);
            phi_23620_ = _e3941.xy;
            phi_23596_ = (mix(mix(mix(_e4049.xyz, _e4053.xyz, _e4064), mix(_e4057.xyz, _e4061.xyz, _e4064), vec3(_e4023.y)), mix(mix(_e4104.xyz, _e4108.xyz, _e4119), mix(_e4112.xyz, _e4116.xyz, _e4119), vec3(_e4078.y)), vec3((_e4013 - f32(_e4015)))) * _e3992);
        } else {
            let _e4131 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3840) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4144 = global.member_9;
            let _e4145 = _e4144.xyz;
            let _e4147 = global.member_8;
            let _e4148 = _e4147.xyz;
            let _e4156 = global.member_8[3u];
            let _e4157 = (mix(_e4145, _e4148, vec3(((_e1267.y * 0.5f) + 0.5f))) * _e4156);
            phi_23632_ = _e4157;
            phi_23620_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4131.x * _e4131.x), exp2((-9.28f * _e3877))) * _e4131.x) + _e4131.y)) + _e4131.zw);
            phi_23596_ = mix((mix(_e4145, _e4148, vec3(((reflect(-(_e1277), _e3863).y * 0.5f) + 0.5f))) * _e4156), _e4157, vec3(_e3840));
        }
        let _e4169 = phi_23632_;
        let _e4171 = phi_23620_;
        let _e4173 = phi_23596_;
        phi_4855_ = _e1708;
        if _e1708 {
            let _e4176 = global.member_33[2u];
            phi_4855_ = (_e4176 > 0.5f);
        }
        let _e4179 = phi_4855_;
        phi_23641_ = _e4173;
        if _e4179 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4182 = global.member_31;
                    let _e4183 = _e4182.xyz;
                    let _e4186 = global.member_33[0u];
                    let _e4191 = global.member_31[3u];
                    let _e4200 = global.member_32[1u];
                    let _e4206 = global.member_32[0u];
                    let _e4209 = (((_e4206 * (1f - smoothstep((_e4186 * 0.5f), _e4186, abs((dot(_e4183, _e1275) - _e4191))))) * smoothstep(0.5f, 0.9f, dot(_e1282, _e4183))) * (1f - smoothstep((_e4200 * 0.5f), _e4200, _e3840)));
                    if (_e4209 <= 0f) {
                        phi_23617_ = _e4173;
                        break;
                    }
                    let _e4216 = global.member_32[3u];
                    let _e4218 = (_e1275 + ((_e1267 - (_e4183 * dot(_e1267, _e4183))) * _e4216));
                    let _e4220 = global.member_30;
                    let _e4225 = (_e4220 * vec4<f32>(_e4218.x, _e4218.y, _e4218.z, 1f));
                    let _e4237 = global.member_32[2u];
                    phi_23616_ = 0f;
                    phi_23615_ = vec3<f32>(0f, 0f, 0f);
                    phi_23614_ = 0i;
                    loop {
                        let _e4240 = phi_23616_;
                        let _e4242 = phi_23615_;
                        let _e4244 = phi_23614_;
                        local_46 = _e4242;
                        local_47 = _e4240;
                        if (_e4244 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4246 = f32(_e4244);
                            let _e4251 = (_e4246 * 2.3999631f);
                            let _e4255 = global.member_33[1u];
                            let _e4260 = ((((vec2<f32>(_e4225.x, -(_e4225.y)) / vec2(_e4225.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4251) * _e4255), sin(_e4251)) * (sqrt(((_e4246 + 0.5f) * 0.083333336f)) * (_e4237 * _e3840))));
                            let _e4262 = min(_e4260, (vec2<f32>(1f, 1f) - _e4260));
                            let _e4266 = smoothstep(0f, 0.04f, min(_e4262.x, _e4262.y));
                            let _e4268 = textureSampleLevel(global_23, global_5, clamp(_e4260, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4269 = _e4268.xyz;
                            phi_23616_ = (_e4240 + (_e4268.w * _e4266));
                            phi_23615_ = (_e4242 + ((_e4269 / (vec3<f32>(1f, 1f, 1f) - min(_e4269, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4266));
                            phi_23614_ = (_e4244 + 1i);
                        }
                    }
                    let _e4280 = local_46;
                    let _e4283 = local_47;
                    phi_23617_ = mix(_e4173, ((_e4280 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4173 * (1f - (_e4283 * 0.083333336f)))), vec3(_e4209));
                    break;
                }
            }
            let _e4291 = phi_23617_;
            phi_23641_ = _e4291;
        }
        let _e4293 = phi_23641_;
        let _e4298 = ((_e3845 * _e4171.x) + vec3(_e4171.y));
        let _e4300 = ((vec3<f32>(1f, 1f, 1f) - _e4298) * _e3843);
        let _e4305 = (_e3932 + (((_e4300 * _e4169) + (_e4298 * _e4293)) * _e1794));
        let _e4308 = global.member_34[0u];
        let _e4311 = global.member_34[1u];
        phi_24147_ = _e4305;
        if ((_e4308 + _e4311) > 0.5f) {
            if (_e4311 > 0.5f) {
                phi_23681_ = _e4169;
                phi_23680_ = 0i;
                loop {
                    let _e4318 = phi_23681_;
                    let _e4320 = phi_23680_;
                    local_62 = _e4318;
                    if (_e4320 < i32(_e4311)) {
                        let _e4323 = (8i * (i32(_e4308) + _e4320));
                        let _e4327 = global_3.member[(_e4323 + 3i)];
                        let _e4328 = bitcast<vec4<f32>>(_e4327);
                        let _e4331 = global_3.member[_e4323];
                        let _e4332 = bitcast<vec4<f32>>(_e4331);
                        let _e4336 = global_3.member[(_e4323 + 1i)];
                        let _e4337 = bitcast<vec4<f32>>(_e4336);
                        let _e4341 = global_3.member[(_e4323 + 2i)];
                        let _e4342 = bitcast<vec4<f32>>(_e4341);
                        let _e4343 = _e4332.xyz;
                        let _e4347 = _e4337.xyz;
                        let _e4351 = _e4342.xyz;
                        let _e4355 = vec3<f32>((dot(_e4343, _e1275) + _e4332.w), (dot(_e4347, _e1275) + _e4337.w), (dot(_e4351, _e1275) + _e4342.w));
                        let _e4356 = _e4328.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4360 = (_e4356 - abs(_e4355));
                                let _e4365 = min(_e4360.x, min(_e4360.y, _e4360.z));
                                if (_e4365 <= 0f) {
                                    phi_24181_ = 0f;
                                    break;
                                }
                                if (_e4328.w <= 0f) {
                                    phi_24181_ = 1f;
                                    break;
                                }
                                let _e4369 = min((_e4365 / _e4328.w), 1f);
                                phi_24181_ = ((_e4369 * _e4369) * (3f - (2f * _e4369)));
                                break;
                            }
                        }
                        let _e4375 = phi_24181_;
                        if (_e4375 <= 0f) {
                            phi_24473_ = _e4318;
                            continue;
                        }
                        let _e4380 = global_3.member[(_e4323 + 4i)];
                        let _e4382 = bitcast<vec4<f32>>(_e4380).xyz;
                        let _e4386 = global_3.member[(_e4323 + 5i)];
                        let _e4387 = bitcast<vec4<f32>>(_e4386);
                        let _e4392 = global_3.member[(_e4323 + 6i)][0u];
                        let _e4393 = bitcast<i32>(_e4392);
                        let _e4394 = dot(_e4343, _e1267);
                        let _e4395 = dot(_e4347, _e1267);
                        let _e4396 = dot(_e4351, _e1267);
                        let _e4397 = vec3<f32>(_e4394, _e4395, _e4396);
                        let _e4403 = ((_e1275 + (_e1267 * _e4387.x)) + (_e1277 * _e4387.y));
                        let _e4418 = clamp(((((vec3<f32>((dot(_e4343, _e4403) + _e4332.w), (dot(_e4347, _e4403) + _e4337.w), (dot(_e4351, _e4403) + _e4342.w)) + _e4356) / max((_e4356 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4382) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4382 - vec3<f32>(1f, 1f, 1f)));
                        let _e4419 = vec3<i32>(_e4382);
                        let _e4423 = min(vec3<i32>(_e4418), max((_e4419 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4425 = (_e4418 - vec3<f32>(_e4423));
                        let _e4426 = (0.488603f * _e4395);
                        let _e4427 = (0.488603f * _e4396);
                        let _e4428 = (0.488603f * _e4394);
                        let _e4429 = (1.092548f * _e4394);
                        let _e4430 = (_e4429 * _e4395);
                        let _e4432 = ((1.092548f * _e4395) * _e4396);
                        let _e4436 = (0.315392f * (((3f * _e4396) * _e4396) - 1f));
                        let _e4437 = (_e4429 * _e4396);
                        let _e4441 = (0.546274f * ((_e4394 * _e4394) - (_e4395 * _e4395)));
                        let _e4442 = (_e4419 - vec3<i32>(1i, 1i, 1i));
                        let _e4443 = min(_e4423, _e4442);
                        let _e4454 = (_e4393 + ((_e4443.x + (_e4419.x * (_e4443.y + (_e4419.y * _e4443.z)))) * 4i));
                        let _e4455 = (vec3<f32>(1f, 1f, 1f) - _e4425);
                        let _e4462 = ((((((vec3<f32>(_e4443) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4382) * _e4356) * 2f) - _e4356) - _e4355);
                        let _e4468 = (dot((_e4462 * inverseSqrt(max(dot(_e4462, _e4462), 0.0000000001f))), _e4397) + 1f);
                        let _e4471 = (_e4455.x * _e4455.y);
                        let _e4478 = (_e4454 + 3i);
                        let _e4482 = global_3.member[_e4478][1u];
                        let _e4487 = (((_e4471 * _e4455.z) * ((0.25f * (_e4468 * _e4468)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4482).y > 0.5f)));
                        let _e4490 = global_3.member[_e4454];
                        let _e4494 = global_3.member[(_e4454 + 1i)];
                        let _e4498 = global_3.member[(_e4454 + 2i)];
                        let _e4501 = global_3.member[_e4478];
                        let _e4503 = unpack2x16float(_e4490.x);
                        let _e4505 = unpack2x16float(_e4490.y);
                        let _e4507 = unpack2x16float(_e4490.z);
                        let _e4509 = unpack2x16float(_e4490.w);
                        let _e4511 = unpack2x16float(_e4494.x);
                        let _e4513 = unpack2x16float(_e4494.y);
                        let _e4515 = unpack2x16float(_e4494.z);
                        let _e4517 = unpack2x16float(_e4494.w);
                        let _e4519 = unpack2x16float(_e4498.x);
                        let _e4521 = unpack2x16float(_e4498.y);
                        let _e4523 = unpack2x16float(_e4498.z);
                        let _e4525 = unpack2x16float(_e4498.w);
                        let _e4527 = unpack2x16float(_e4501.x);
                        let _e4583 = ((((((((((vec3<f32>(_e4503.x, _e4503.y, _e4505.x) * 0.282095f) + (vec3<f32>(_e4505.y, _e4507.x, _e4507.y) * _e4426)) + (vec3<f32>(_e4509.x, _e4509.y, _e4511.x) * _e4427)) + (vec3<f32>(_e4511.y, _e4513.x, _e4513.y) * _e4428)) + (vec3<f32>(_e4515.x, _e4515.y, _e4517.x) * _e4430)) + (vec3<f32>(_e4517.y, _e4519.x, _e4519.y) * _e4432)) + (vec3<f32>(_e4521.x, _e4521.y, _e4523.x) * _e4436)) + (vec3<f32>(_e4523.y, _e4525.x, _e4525.y) * _e4437)) + (vec3<f32>(_e4527.x, _e4527.y, unpack2x16float(_e4501.y).x) * _e4441)) * _e4487);
                        let _e4589 = min((_e4423 + vec3<i32>(1i, 0i, 0i)), _e4442);
                        let _e4598 = (_e4393 + ((_e4589.x + (_e4419.x * (_e4589.y + (_e4419.y * _e4589.z)))) * 4i));
                        let _e4605 = ((((((vec3<f32>(_e4589) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4382) * _e4356) * 2f) - _e4356) - _e4355);
                        let _e4611 = (dot((_e4605 * inverseSqrt(max(dot(_e4605, _e4605), 0.0000000001f))), _e4397) + 1f);
                        let _e4613 = (_e4425.x * _e4455.y);
                        let _e4619 = (_e4598 + 3i);
                        let _e4623 = global_3.member[_e4619][1u];
                        let _e4628 = (((_e4613 * _e4455.z) * ((0.25f * (_e4611 * _e4611)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4623).y > 0.5f)));
                        let _e4631 = global_3.member[_e4598];
                        let _e4635 = global_3.member[(_e4598 + 1i)];
                        let _e4639 = global_3.member[(_e4598 + 2i)];
                        let _e4642 = global_3.member[_e4619];
                        let _e4644 = unpack2x16float(_e4631.x);
                        let _e4646 = unpack2x16float(_e4631.y);
                        let _e4648 = unpack2x16float(_e4631.z);
                        let _e4650 = unpack2x16float(_e4631.w);
                        let _e4652 = unpack2x16float(_e4635.x);
                        let _e4654 = unpack2x16float(_e4635.y);
                        let _e4656 = unpack2x16float(_e4635.z);
                        let _e4658 = unpack2x16float(_e4635.w);
                        let _e4660 = unpack2x16float(_e4639.x);
                        let _e4662 = unpack2x16float(_e4639.y);
                        let _e4664 = unpack2x16float(_e4639.z);
                        let _e4666 = unpack2x16float(_e4639.w);
                        let _e4668 = unpack2x16float(_e4642.x);
                        let _e4724 = ((((((((((vec3<f32>(_e4644.x, _e4644.y, _e4646.x) * 0.282095f) + (vec3<f32>(_e4646.y, _e4648.x, _e4648.y) * _e4426)) + (vec3<f32>(_e4650.x, _e4650.y, _e4652.x) * _e4427)) + (vec3<f32>(_e4652.y, _e4654.x, _e4654.y) * _e4428)) + (vec3<f32>(_e4656.x, _e4656.y, _e4658.x) * _e4430)) + (vec3<f32>(_e4658.y, _e4660.x, _e4660.y) * _e4432)) + (vec3<f32>(_e4662.x, _e4662.y, _e4664.x) * _e4436)) + (vec3<f32>(_e4664.y, _e4666.x, _e4666.y) * _e4437)) + (vec3<f32>(_e4668.x, _e4668.y, unpack2x16float(_e4642.y).x) * _e4441)) * _e4628);
                        let _e4731 = min((_e4423 + vec3<i32>(0i, 1i, 0i)), _e4442);
                        let _e4740 = (_e4393 + ((_e4731.x + (_e4419.x * (_e4731.y + (_e4419.y * _e4731.z)))) * 4i));
                        let _e4747 = ((((((vec3<f32>(_e4731) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4382) * _e4356) * 2f) - _e4356) - _e4355);
                        let _e4753 = (dot((_e4747 * inverseSqrt(max(dot(_e4747, _e4747), 0.0000000001f))), _e4397) + 1f);
                        let _e4755 = (_e4455.x * _e4425.y);
                        let _e4761 = (_e4740 + 3i);
                        let _e4765 = global_3.member[_e4761][1u];
                        let _e4770 = (((_e4755 * _e4455.z) * ((0.25f * (_e4753 * _e4753)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4765).y > 0.5f)));
                        let _e4773 = global_3.member[_e4740];
                        let _e4777 = global_3.member[(_e4740 + 1i)];
                        let _e4781 = global_3.member[(_e4740 + 2i)];
                        let _e4784 = global_3.member[_e4761];
                        let _e4786 = unpack2x16float(_e4773.x);
                        let _e4788 = unpack2x16float(_e4773.y);
                        let _e4790 = unpack2x16float(_e4773.z);
                        let _e4792 = unpack2x16float(_e4773.w);
                        let _e4794 = unpack2x16float(_e4777.x);
                        let _e4796 = unpack2x16float(_e4777.y);
                        let _e4798 = unpack2x16float(_e4777.z);
                        let _e4800 = unpack2x16float(_e4777.w);
                        let _e4802 = unpack2x16float(_e4781.x);
                        let _e4804 = unpack2x16float(_e4781.y);
                        let _e4806 = unpack2x16float(_e4781.z);
                        let _e4808 = unpack2x16float(_e4781.w);
                        let _e4810 = unpack2x16float(_e4784.x);
                        let _e4866 = ((((((((((vec3<f32>(_e4786.x, _e4786.y, _e4788.x) * 0.282095f) + (vec3<f32>(_e4788.y, _e4790.x, _e4790.y) * _e4426)) + (vec3<f32>(_e4792.x, _e4792.y, _e4794.x) * _e4427)) + (vec3<f32>(_e4794.y, _e4796.x, _e4796.y) * _e4428)) + (vec3<f32>(_e4798.x, _e4798.y, _e4800.x) * _e4430)) + (vec3<f32>(_e4800.y, _e4802.x, _e4802.y) * _e4432)) + (vec3<f32>(_e4804.x, _e4804.y, _e4806.x) * _e4436)) + (vec3<f32>(_e4806.y, _e4808.x, _e4808.y) * _e4437)) + (vec3<f32>(_e4810.x, _e4810.y, unpack2x16float(_e4784.y).x) * _e4441)) * _e4770);
                        let _e4873 = min((_e4423 + vec3<i32>(1i, 1i, 0i)), _e4442);
                        let _e4882 = (_e4393 + ((_e4873.x + (_e4419.x * (_e4873.y + (_e4419.y * _e4873.z)))) * 4i));
                        let _e4889 = ((((((vec3<f32>(_e4873) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4382) * _e4356) * 2f) - _e4356) - _e4355);
                        let _e4895 = (dot((_e4889 * inverseSqrt(max(dot(_e4889, _e4889), 0.0000000001f))), _e4397) + 1f);
                        let _e4896 = (_e4425.x * _e4425.y);
                        let _e4902 = (_e4882 + 3i);
                        let _e4906 = global_3.member[_e4902][1u];
                        let _e4911 = (((_e4896 * _e4455.z) * ((0.25f * (_e4895 * _e4895)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4906).y > 0.5f)));
                        let _e4914 = global_3.member[_e4882];
                        let _e4918 = global_3.member[(_e4882 + 1i)];
                        let _e4922 = global_3.member[(_e4882 + 2i)];
                        let _e4925 = global_3.member[_e4902];
                        let _e4927 = unpack2x16float(_e4914.x);
                        let _e4929 = unpack2x16float(_e4914.y);
                        let _e4931 = unpack2x16float(_e4914.z);
                        let _e4933 = unpack2x16float(_e4914.w);
                        let _e4935 = unpack2x16float(_e4918.x);
                        let _e4937 = unpack2x16float(_e4918.y);
                        let _e4939 = unpack2x16float(_e4918.z);
                        let _e4941 = unpack2x16float(_e4918.w);
                        let _e4943 = unpack2x16float(_e4922.x);
                        let _e4945 = unpack2x16float(_e4922.y);
                        let _e4947 = unpack2x16float(_e4922.z);
                        let _e4949 = unpack2x16float(_e4922.w);
                        let _e4951 = unpack2x16float(_e4925.x);
                        let _e5007 = ((((((((((vec3<f32>(_e4927.x, _e4927.y, _e4929.x) * 0.282095f) + (vec3<f32>(_e4929.y, _e4931.x, _e4931.y) * _e4426)) + (vec3<f32>(_e4933.x, _e4933.y, _e4935.x) * _e4427)) + (vec3<f32>(_e4935.y, _e4937.x, _e4937.y) * _e4428)) + (vec3<f32>(_e4939.x, _e4939.y, _e4941.x) * _e4430)) + (vec3<f32>(_e4941.y, _e4943.x, _e4943.y) * _e4432)) + (vec3<f32>(_e4945.x, _e4945.y, _e4947.x) * _e4436)) + (vec3<f32>(_e4947.y, _e4949.x, _e4949.y) * _e4437)) + (vec3<f32>(_e4951.x, _e4951.y, unpack2x16float(_e4925.y).x) * _e4441)) * _e4911);
                        let _e5014 = min((_e4423 + vec3<i32>(0i, 0i, 1i)), _e4442);
                        let _e5023 = (_e4393 + ((_e5014.x + (_e4419.x * (_e5014.y + (_e4419.y * _e5014.z)))) * 4i));
                        let _e5030 = ((((((vec3<f32>(_e5014) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4382) * _e4356) * 2f) - _e4356) - _e4355);
                        let _e5036 = (dot((_e5030 * inverseSqrt(max(dot(_e5030, _e5030), 0.0000000001f))), _e4397) + 1f);
                        let _e5043 = (_e5023 + 3i);
                        let _e5047 = global_3.member[_e5043][1u];
                        let _e5052 = (((_e4471 * _e4425.z) * ((0.25f * (_e5036 * _e5036)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5047).y > 0.5f)));
                        let _e5055 = global_3.member[_e5023];
                        let _e5059 = global_3.member[(_e5023 + 1i)];
                        let _e5063 = global_3.member[(_e5023 + 2i)];
                        let _e5066 = global_3.member[_e5043];
                        let _e5068 = unpack2x16float(_e5055.x);
                        let _e5070 = unpack2x16float(_e5055.y);
                        let _e5072 = unpack2x16float(_e5055.z);
                        let _e5074 = unpack2x16float(_e5055.w);
                        let _e5076 = unpack2x16float(_e5059.x);
                        let _e5078 = unpack2x16float(_e5059.y);
                        let _e5080 = unpack2x16float(_e5059.z);
                        let _e5082 = unpack2x16float(_e5059.w);
                        let _e5084 = unpack2x16float(_e5063.x);
                        let _e5086 = unpack2x16float(_e5063.y);
                        let _e5088 = unpack2x16float(_e5063.z);
                        let _e5090 = unpack2x16float(_e5063.w);
                        let _e5092 = unpack2x16float(_e5066.x);
                        let _e5148 = ((((((((((vec3<f32>(_e5068.x, _e5068.y, _e5070.x) * 0.282095f) + (vec3<f32>(_e5070.y, _e5072.x, _e5072.y) * _e4426)) + (vec3<f32>(_e5074.x, _e5074.y, _e5076.x) * _e4427)) + (vec3<f32>(_e5076.y, _e5078.x, _e5078.y) * _e4428)) + (vec3<f32>(_e5080.x, _e5080.y, _e5082.x) * _e4430)) + (vec3<f32>(_e5082.y, _e5084.x, _e5084.y) * _e4432)) + (vec3<f32>(_e5086.x, _e5086.y, _e5088.x) * _e4436)) + (vec3<f32>(_e5088.y, _e5090.x, _e5090.y) * _e4437)) + (vec3<f32>(_e5092.x, _e5092.y, unpack2x16float(_e5066.y).x) * _e4441)) * _e5052);
                        let _e5155 = min((_e4423 + vec3<i32>(1i, 0i, 1i)), _e4442);
                        let _e5164 = (_e4393 + ((_e5155.x + (_e4419.x * (_e5155.y + (_e4419.y * _e5155.z)))) * 4i));
                        let _e5171 = ((((((vec3<f32>(_e5155) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4382) * _e4356) * 2f) - _e4356) - _e4355);
                        let _e5177 = (dot((_e5171 * inverseSqrt(max(dot(_e5171, _e5171), 0.0000000001f))), _e4397) + 1f);
                        let _e5183 = (_e5164 + 3i);
                        let _e5187 = global_3.member[_e5183][1u];
                        let _e5192 = (((_e4613 * _e4425.z) * ((0.25f * (_e5177 * _e5177)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5187).y > 0.5f)));
                        let _e5195 = global_3.member[_e5164];
                        let _e5199 = global_3.member[(_e5164 + 1i)];
                        let _e5203 = global_3.member[(_e5164 + 2i)];
                        let _e5206 = global_3.member[_e5183];
                        let _e5208 = unpack2x16float(_e5195.x);
                        let _e5210 = unpack2x16float(_e5195.y);
                        let _e5212 = unpack2x16float(_e5195.z);
                        let _e5214 = unpack2x16float(_e5195.w);
                        let _e5216 = unpack2x16float(_e5199.x);
                        let _e5218 = unpack2x16float(_e5199.y);
                        let _e5220 = unpack2x16float(_e5199.z);
                        let _e5222 = unpack2x16float(_e5199.w);
                        let _e5224 = unpack2x16float(_e5203.x);
                        let _e5226 = unpack2x16float(_e5203.y);
                        let _e5228 = unpack2x16float(_e5203.z);
                        let _e5230 = unpack2x16float(_e5203.w);
                        let _e5232 = unpack2x16float(_e5206.x);
                        let _e5288 = ((((((((((vec3<f32>(_e5208.x, _e5208.y, _e5210.x) * 0.282095f) + (vec3<f32>(_e5210.y, _e5212.x, _e5212.y) * _e4426)) + (vec3<f32>(_e5214.x, _e5214.y, _e5216.x) * _e4427)) + (vec3<f32>(_e5216.y, _e5218.x, _e5218.y) * _e4428)) + (vec3<f32>(_e5220.x, _e5220.y, _e5222.x) * _e4430)) + (vec3<f32>(_e5222.y, _e5224.x, _e5224.y) * _e4432)) + (vec3<f32>(_e5226.x, _e5226.y, _e5228.x) * _e4436)) + (vec3<f32>(_e5228.y, _e5230.x, _e5230.y) * _e4437)) + (vec3<f32>(_e5232.x, _e5232.y, unpack2x16float(_e5206.y).x) * _e4441)) * _e5192);
                        let _e5295 = min((_e4423 + vec3<i32>(0i, 1i, 1i)), _e4442);
                        let _e5304 = (_e4393 + ((_e5295.x + (_e4419.x * (_e5295.y + (_e4419.y * _e5295.z)))) * 4i));
                        let _e5311 = ((((((vec3<f32>(_e5295) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4382) * _e4356) * 2f) - _e4356) - _e4355);
                        let _e5317 = (dot((_e5311 * inverseSqrt(max(dot(_e5311, _e5311), 0.0000000001f))), _e4397) + 1f);
                        let _e5323 = (_e5304 + 3i);
                        let _e5327 = global_3.member[_e5323][1u];
                        let _e5332 = (((_e4755 * _e4425.z) * ((0.25f * (_e5317 * _e5317)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5327).y > 0.5f)));
                        let _e5335 = global_3.member[_e5304];
                        let _e5339 = global_3.member[(_e5304 + 1i)];
                        let _e5343 = global_3.member[(_e5304 + 2i)];
                        let _e5346 = global_3.member[_e5323];
                        let _e5348 = unpack2x16float(_e5335.x);
                        let _e5350 = unpack2x16float(_e5335.y);
                        let _e5352 = unpack2x16float(_e5335.z);
                        let _e5354 = unpack2x16float(_e5335.w);
                        let _e5356 = unpack2x16float(_e5339.x);
                        let _e5358 = unpack2x16float(_e5339.y);
                        let _e5360 = unpack2x16float(_e5339.z);
                        let _e5362 = unpack2x16float(_e5339.w);
                        let _e5364 = unpack2x16float(_e5343.x);
                        let _e5366 = unpack2x16float(_e5343.y);
                        let _e5368 = unpack2x16float(_e5343.z);
                        let _e5370 = unpack2x16float(_e5343.w);
                        let _e5372 = unpack2x16float(_e5346.x);
                        let _e5428 = ((((((((((vec3<f32>(_e5348.x, _e5348.y, _e5350.x) * 0.282095f) + (vec3<f32>(_e5350.y, _e5352.x, _e5352.y) * _e4426)) + (vec3<f32>(_e5354.x, _e5354.y, _e5356.x) * _e4427)) + (vec3<f32>(_e5356.y, _e5358.x, _e5358.y) * _e4428)) + (vec3<f32>(_e5360.x, _e5360.y, _e5362.x) * _e4430)) + (vec3<f32>(_e5362.y, _e5364.x, _e5364.y) * _e4432)) + (vec3<f32>(_e5366.x, _e5366.y, _e5368.x) * _e4436)) + (vec3<f32>(_e5368.y, _e5370.x, _e5370.y) * _e4437)) + (vec3<f32>(_e5372.x, _e5372.y, unpack2x16float(_e5346.y).x) * _e4441)) * _e5332);
                        let _e5435 = min((_e4423 + vec3<i32>(1i, 1i, 1i)), _e4442);
                        let _e5444 = (_e4393 + ((_e5435.x + (_e4419.x * (_e5435.y + (_e4419.y * _e5435.z)))) * 4i));
                        let _e5451 = ((((((vec3<f32>(_e5435) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4382) * _e4356) * 2f) - _e4356) - _e4355);
                        let _e5457 = (dot((_e5451 * inverseSqrt(max(dot(_e5451, _e5451), 0.0000000001f))), _e4397) + 1f);
                        let _e5463 = (_e5444 + 3i);
                        let _e5467 = global_3.member[_e5463][1u];
                        let _e5472 = (((_e4896 * _e4425.z) * ((0.25f * (_e5457 * _e5457)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5467).y > 0.5f)));
                        let _e5475 = global_3.member[_e5444];
                        let _e5479 = global_3.member[(_e5444 + 1i)];
                        let _e5483 = global_3.member[(_e5444 + 2i)];
                        let _e5486 = global_3.member[_e5463];
                        let _e5488 = unpack2x16float(_e5475.x);
                        let _e5490 = unpack2x16float(_e5475.y);
                        let _e5492 = unpack2x16float(_e5475.z);
                        let _e5494 = unpack2x16float(_e5475.w);
                        let _e5496 = unpack2x16float(_e5479.x);
                        let _e5498 = unpack2x16float(_e5479.y);
                        let _e5500 = unpack2x16float(_e5479.z);
                        let _e5502 = unpack2x16float(_e5479.w);
                        let _e5504 = unpack2x16float(_e5483.x);
                        let _e5506 = unpack2x16float(_e5483.y);
                        let _e5508 = unpack2x16float(_e5483.z);
                        let _e5510 = unpack2x16float(_e5483.w);
                        let _e5512 = unpack2x16float(_e5486.x);
                        let _e5568 = ((((((((((vec3<f32>(_e5488.x, _e5488.y, _e5490.x) * 0.282095f) + (vec3<f32>(_e5490.y, _e5492.x, _e5492.y) * _e4426)) + (vec3<f32>(_e5494.x, _e5494.y, _e5496.x) * _e4427)) + (vec3<f32>(_e5496.y, _e5498.x, _e5498.y) * _e4428)) + (vec3<f32>(_e5500.x, _e5500.y, _e5502.x) * _e4430)) + (vec3<f32>(_e5502.y, _e5504.x, _e5504.y) * _e4432)) + (vec3<f32>(_e5506.x, _e5506.y, _e5508.x) * _e4436)) + (vec3<f32>(_e5508.y, _e5510.x, _e5510.y) * _e4437)) + (vec3<f32>(_e5512.x, _e5512.y, unpack2x16float(_e5486.y).x) * _e4441)) * _e5472);
                        let _e5573 = (((((((vec4<f32>(_e4583.x, _e4583.y, _e4583.z, _e4487) + vec4<f32>(_e4724.x, _e4724.y, _e4724.z, _e4628)) + vec4<f32>(_e4866.x, _e4866.y, _e4866.z, _e4770)) + vec4<f32>(_e5007.x, _e5007.y, _e5007.z, _e4911)) + vec4<f32>(_e5148.x, _e5148.y, _e5148.z, _e5052)) + vec4<f32>(_e5288.x, _e5288.y, _e5288.z, _e5192)) + vec4<f32>(_e5428.x, _e5428.y, _e5428.z, _e5332)) + vec4<f32>(_e5568.x, _e5568.y, _e5568.z, _e5472));
                        phi_24474_ = _e4318;
                        if (_e5573.w > 0.00001f) {
                            phi_24474_ = mix(_e4318, ((max(_e5573.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5573.w)) * _e4387.z), vec3(_e4375));
                        }
                        let _e5585 = phi_24474_;
                        phi_24473_ = _e5585;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5587 = phi_24473_;
                        phi_23681_ = _e5587;
                        phi_23680_ = (_e4320 + 1i);
                    }
                }
                let _e8493 = local_62;
                phi_23682_ = _e8493;
            } else {
                phi_23682_ = _e4169;
            }
            let _e5590 = phi_23682_;
            phi_23910_ = _e4293;
            if (_e4308 > 0.5f) {
                if _e3936 {
                    let _e5593 = reflect(-(_e1277), _e3863);
                    let _e5595 = global.member_29;
                    let _e5614 = vec2<f32>(((atan2(((_e5595.z * _e5593.x) - (_e5595.w * _e5593.z)), -(((_e5595.w * _e5593.x) + (_e5595.z * _e5593.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5593.y, -1f, 1f)) * 0.31830987f));
                    let _e5615 = (_e3840 * 5f);
                    let _e5617 = min(i32(_e5615), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5619 = local_9[_e5617];
                    let _e5623 = ((_e5614 * vec2<f32>(_e5619.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5624 = floor(_e5623);
                    let _e5625 = (_e5623 - _e5624);
                    let _e5627 = i32(_e5624.x);
                    let _e5629 = i32(_e5624.y);
                    phi_23705_ = _e5627;
                    if (_e5627 < 0i) {
                        phi_23705_ = (_e5627 + _e5619.z);
                    }
                    let _e5634 = phi_23705_;
                    phi_23706_ = _e5634;
                    if (_e5634 >= _e5619.z) {
                        phi_23706_ = (_e5634 - _e5619.z);
                    }
                    let _e5639 = phi_23706_;
                    let _e5640 = (_e5639 + 1i);
                    let _e5642 = select(_e5640, 0i, (_e5640 == _e5619.z));
                    let _e5646 = min((_e5629 + 1i), (_e5619.w - 1i));
                    let _e5647 = max(_e5629, 0i);
                    let _e5648 = _e5619.xy;
                    let _e5651 = textureLoad(global_4, (_e5648 + vec2<i32>(_e5639, _e5647)), 0i);
                    let _e5655 = textureLoad(global_4, (_e5648 + vec2<i32>(_e5642, _e5647)), 0i);
                    let _e5659 = textureLoad(global_4, (_e5648 + vec2<i32>(_e5639, _e5646)), 0i);
                    let _e5663 = textureLoad(global_4, (_e5648 + vec2<i32>(_e5642, _e5646)), 0i);
                    let _e5666 = vec3(_e5625.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5674 = local_10[(_e5617 + 1i)];
                    let _e5678 = ((_e5614 * vec2<f32>(_e5674.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5679 = floor(_e5678);
                    let _e5680 = (_e5678 - _e5679);
                    let _e5682 = i32(_e5679.x);
                    let _e5684 = i32(_e5679.y);
                    phi_23712_ = _e5682;
                    if (_e5682 < 0i) {
                        phi_23712_ = (_e5682 + _e5674.z);
                    }
                    let _e5689 = phi_23712_;
                    phi_23713_ = _e5689;
                    if (_e5689 >= _e5674.z) {
                        phi_23713_ = (_e5689 - _e5674.z);
                    }
                    let _e5694 = phi_23713_;
                    let _e5695 = (_e5694 + 1i);
                    let _e5697 = select(_e5695, 0i, (_e5695 == _e5674.z));
                    let _e5701 = min((_e5684 + 1i), (_e5674.w - 1i));
                    let _e5702 = max(_e5684, 0i);
                    let _e5703 = _e5674.xy;
                    let _e5706 = textureLoad(global_4, (_e5703 + vec2<i32>(_e5694, _e5702)), 0i);
                    let _e5710 = textureLoad(global_4, (_e5703 + vec2<i32>(_e5697, _e5702)), 0i);
                    let _e5714 = textureLoad(global_4, (_e5703 + vec2<i32>(_e5694, _e5701)), 0i);
                    let _e5718 = textureLoad(global_4, (_e5703 + vec2<i32>(_e5697, _e5701)), 0i);
                    let _e5721 = vec3(_e5680.x);
                    let _e5733 = global.member_29[1u];
                    phi_23719_ = (mix(mix(mix(_e5651.xyz, _e5655.xyz, _e5666), mix(_e5659.xyz, _e5663.xyz, _e5666), vec3(_e5625.y)), mix(mix(_e5706.xyz, _e5710.xyz, _e5721), mix(_e5714.xyz, _e5718.xyz, _e5721), vec3(_e5680.y)), vec3((_e5615 - f32(_e5617)))) * _e5733);
                } else {
                    let _e5738 = global.member_9;
                    let _e5741 = global.member_8;
                    let _e5750 = global.member_8[3u];
                    phi_23719_ = mix((mix(_e5738.xyz, _e5741.xyz, vec3(((reflect(-(_e1277), _e3863).y * 0.5f) + 0.5f))) * _e5750), _e4169, vec3(_e3840));
                }
                let _e5755 = phi_23719_;
                let _e5757 = reflect(-(_e1277), _e3863);
                phi_23801_ = vec3<f32>(0f, 0f, 0f);
                phi_23735_ = 0f;
                phi_23734_ = 0i;
                loop {
                    let _e5760 = phi_23801_;
                    let _e5762 = phi_23735_;
                    let _e5764 = phi_23734_;
                    local_48 = _e5762;
                    local_49 = _e5760;
                    if (_e5764 < i32(_e4308)) {
                        if (_e5762 > 0.999f) {
                            break;
                        }
                        let _e5767 = (_e5764 * 8i);
                        let _e5770 = global_3.member[_e5767];
                        let _e5771 = bitcast<vec4<f32>>(_e5770);
                        let _e5775 = global_3.member[(_e5767 + 1i)];
                        let _e5776 = bitcast<vec4<f32>>(_e5775);
                        let _e5780 = global_3.member[(_e5767 + 2i)];
                        let _e5781 = bitcast<vec4<f32>>(_e5780);
                        let _e5782 = _e5771.xyz;
                        let _e5786 = _e5776.xyz;
                        let _e5790 = _e5781.xyz;
                        let _e5794 = vec3<f32>((dot(_e5782, _e1275) + _e5771.w), (dot(_e5786, _e1275) + _e5776.w), (dot(_e5790, _e1275) + _e5781.w));
                        let _e5798 = global_3.member[(_e5767 + 3i)];
                        let _e5799 = bitcast<vec4<f32>>(_e5798);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5804 = (_e5799.xyz - abs(_e5794));
                                let _e5809 = min(_e5804.x, min(_e5804.y, _e5804.z));
                                if (_e5809 <= 0f) {
                                    phi_23736_ = 0f;
                                    break;
                                }
                                if (_e5799.w <= 0f) {
                                    phi_23736_ = 1f;
                                    break;
                                }
                                let _e5813 = min((_e5809 / _e5799.w), 1f);
                                phi_23736_ = ((_e5813 * _e5813) * (3f - (2f * _e5813)));
                                break;
                            }
                        }
                        let _e5819 = phi_23736_;
                        if (_e5819 <= 0f) {
                            phi_24488_ = _e5760;
                            phi_24487_ = _e5762;
                            continue;
                        }
                        let _e5824 = global_3.member[(_e5767 + 4i)];
                        let _e5825 = bitcast<vec4<f32>>(_e5824);
                        let _e5829 = global_3.member[(_e5767 + 5i)];
                        let _e5830 = bitcast<vec4<f32>>(_e5829);
                        let _e5834 = vec3<f32>(dot(_e5782, _e5757), dot(_e5786, _e5757), dot(_e5790, _e5757));
                        if (_e5825.w > 0.5f) {
                            let _e5837 = _e5825.xyz;
                            let _e5839 = -(_e5837);
                            let _e5840 = clamp(_e5794, _e5839, _e5837);
                            let _e5844 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e5834));
                            let _e5848 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e5839, _e5837, step(vec3<f32>(0f, 0f, 0f), _e5834)) - _e5840) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e5834, _e5844)), _e5844);
                            let _e5857 = ((_e5840 + (_e5834 * max(min(_e5848.x, min(_e5848.y, _e5848.z)), 0f))) - _e5830.xyz);
                            if (dot(_e5857, _e5857) > 0.000000000001f) {
                                phi_23737_ = normalize(_e5857);
                            } else {
                                phi_23737_ = _e5834;
                            }
                            let _e5862 = phi_23737_;
                            phi_23738_ = _e5862;
                        } else {
                            phi_23738_ = _e5834;
                        }
                        let _e5864 = phi_23738_;
                        let _e5869 = global_3.member[(_e5767 + 6i)][0u];
                        let _e5870 = bitcast<i32>(_e5869);
                        let _e5881 = vec2<f32>(((atan2(_e5864.x, -(_e5864.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e5864.y, -1f, 1f)) * 0.31830987f));
                        let _e5882 = (_e3840 * 5f);
                        let _e5884 = min(i32(_e5882), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5886 = local_8[_e5884];
                        let _e5888 = (_e5870 + _e5886.x);
                        let _e5892 = ((_e5881 * vec2<f32>(_e5886.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5893 = floor(_e5892);
                        let _e5894 = (_e5892 - _e5893);
                        let _e5896 = i32(_e5893.x);
                        let _e5898 = i32(_e5893.y);
                        phi_23739_ = _e5896;
                        if (_e5896 < 0i) {
                            phi_23739_ = (_e5896 + _e5886.y);
                        }
                        let _e5903 = phi_23739_;
                        phi_23740_ = _e5903;
                        if (_e5903 >= _e5886.y) {
                            phi_23740_ = (_e5903 - _e5886.y);
                        }
                        let _e5908 = phi_23740_;
                        let _e5909 = (_e5908 + 1i);
                        let _e5911 = select(_e5909, 0i, (_e5909 == _e5886.y));
                        let _e5918 = (_e5888 + (max(_e5898, 0i) * _e5886.y));
                        let _e5919 = (_e5918 + _e5908);
                        let _e5924 = global_3.member[(_e5919 >> bitcast<u32>(1i))];
                        if ((_e5919 & 1i) == 0i) {
                            phi_23746_ = _e5924.xy;
                        } else {
                            phi_23746_ = _e5924.zw;
                        }
                        let _e5930 = phi_23746_;
                        let _e5932 = unpack2x16float(_e5930.x);
                        let _e5939 = (_e5918 + _e5911);
                        let _e5944 = global_3.member[(_e5939 >> bitcast<u32>(1i))];
                        if ((_e5939 & 1i) == 0i) {
                            phi_23748_ = _e5944.xy;
                        } else {
                            phi_23748_ = _e5944.zw;
                        }
                        let _e5950 = phi_23748_;
                        let _e5952 = unpack2x16float(_e5950.x);
                        let _e5960 = (_e5888 + (min((_e5898 + 1i), (_e5886.z - 1i)) * _e5886.y));
                        let _e5961 = (_e5960 + _e5908);
                        let _e5966 = global_3.member[(_e5961 >> bitcast<u32>(1i))];
                        if ((_e5961 & 1i) == 0i) {
                            phi_23751_ = _e5966.xy;
                        } else {
                            phi_23751_ = _e5966.zw;
                        }
                        let _e5972 = phi_23751_;
                        let _e5974 = unpack2x16float(_e5972.x);
                        let _e5981 = (_e5960 + _e5911);
                        let _e5986 = global_3.member[(_e5981 >> bitcast<u32>(1i))];
                        if ((_e5981 & 1i) == 0i) {
                            phi_23752_ = _e5986.xy;
                        } else {
                            phi_23752_ = _e5986.zw;
                        }
                        let _e5992 = phi_23752_;
                        let _e5994 = unpack2x16float(_e5992.x);
                        let _e6002 = vec3(_e5894.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6010 = local_7[(_e5884 + 1i)];
                        let _e6012 = (_e5870 + _e6010.x);
                        let _e6016 = ((_e5881 * vec2<f32>(_e6010.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6017 = floor(_e6016);
                        let _e6018 = (_e6016 - _e6017);
                        let _e6020 = i32(_e6017.x);
                        let _e6022 = i32(_e6017.y);
                        phi_23753_ = _e6020;
                        if (_e6020 < 0i) {
                            phi_23753_ = (_e6020 + _e6010.y);
                        }
                        let _e6027 = phi_23753_;
                        phi_23754_ = _e6027;
                        if (_e6027 >= _e6010.y) {
                            phi_23754_ = (_e6027 - _e6010.y);
                        }
                        let _e6032 = phi_23754_;
                        let _e6033 = (_e6032 + 1i);
                        let _e6035 = select(_e6033, 0i, (_e6033 == _e6010.y));
                        let _e6042 = (_e6012 + (max(_e6022, 0i) * _e6010.y));
                        let _e6043 = (_e6042 + _e6032);
                        let _e6048 = global_3.member[(_e6043 >> bitcast<u32>(1i))];
                        if ((_e6043 & 1i) == 0i) {
                            phi_23760_ = _e6048.xy;
                        } else {
                            phi_23760_ = _e6048.zw;
                        }
                        let _e6054 = phi_23760_;
                        let _e6056 = unpack2x16float(_e6054.x);
                        let _e6063 = (_e6042 + _e6035);
                        let _e6068 = global_3.member[(_e6063 >> bitcast<u32>(1i))];
                        if ((_e6063 & 1i) == 0i) {
                            phi_23762_ = _e6068.xy;
                        } else {
                            phi_23762_ = _e6068.zw;
                        }
                        let _e6074 = phi_23762_;
                        let _e6076 = unpack2x16float(_e6074.x);
                        let _e6084 = (_e6012 + (min((_e6022 + 1i), (_e6010.z - 1i)) * _e6010.y));
                        let _e6085 = (_e6084 + _e6032);
                        let _e6090 = global_3.member[(_e6085 >> bitcast<u32>(1i))];
                        if ((_e6085 & 1i) == 0i) {
                            phi_23765_ = _e6090.xy;
                        } else {
                            phi_23765_ = _e6090.zw;
                        }
                        let _e6096 = phi_23765_;
                        let _e6098 = unpack2x16float(_e6096.x);
                        let _e6105 = (_e6084 + _e6035);
                        let _e6110 = global_3.member[(_e6105 >> bitcast<u32>(1i))];
                        if ((_e6105 & 1i) == 0i) {
                            phi_23766_ = _e6110.xy;
                        } else {
                            phi_23766_ = _e6110.zw;
                        }
                        let _e6116 = phi_23766_;
                        let _e6118 = unpack2x16float(_e6116.x);
                        let _e6126 = vec3(_e6018.x);
                        let _e6139 = (_e5819 * (1f - _e5762));
                        phi_24488_ = (_e5760 + ((mix(mix(mix(vec3<f32>(_e5932.x, _e5932.y, unpack2x16float(_e5930.y).x), vec3<f32>(_e5952.x, _e5952.y, unpack2x16float(_e5950.y).x), _e6002), mix(vec3<f32>(_e5974.x, _e5974.y, unpack2x16float(_e5972.y).x), vec3<f32>(_e5994.x, _e5994.y, unpack2x16float(_e5992.y).x), _e6002), vec3(_e5894.y)), mix(mix(vec3<f32>(_e6056.x, _e6056.y, unpack2x16float(_e6054.y).x), vec3<f32>(_e6076.x, _e6076.y, unpack2x16float(_e6074.y).x), _e6126), mix(vec3<f32>(_e6098.x, _e6098.y, unpack2x16float(_e6096.y).x), vec3<f32>(_e6118.x, _e6118.y, unpack2x16float(_e6116.y).x), _e6126), vec3(_e6018.y)), vec3((_e5882 - f32(_e5884)))) * _e5830.w) * _e6139));
                        phi_24487_ = (_e5762 + _e6139);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6144 = phi_24488_;
                        let _e6146 = phi_24487_;
                        phi_23801_ = _e6144;
                        phi_23735_ = _e6146;
                        phi_23734_ = (_e5764 + 1i);
                    }
                }
                let _e6149 = local_48;
                let _e6153 = local_49;
                let _e6154 = (_e6153 + (_e5755 * (1f - _e6149)));
                phi_4973_ = _e1708;
                if _e1708 {
                    let _e6157 = global.member_33[2u];
                    phi_4973_ = (_e6157 > 0.5f);
                }
                let _e6160 = phi_4973_;
                phi_23911_ = _e6154;
                if _e6160 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6163 = global.member_31;
                            let _e6164 = _e6163.xyz;
                            let _e6167 = global.member_33[0u];
                            let _e6172 = global.member_31[3u];
                            let _e6181 = global.member_32[1u];
                            let _e6187 = global.member_32[0u];
                            let _e6190 = (((_e6187 * (1f - smoothstep((_e6167 * 0.5f), _e6167, abs((dot(_e6164, _e1275) - _e6172))))) * smoothstep(0.5f, 0.9f, dot(_e1282, _e6164))) * (1f - smoothstep((_e6181 * 0.5f), _e6181, _e3840)));
                            if (_e6190 <= 0f) {
                                phi_23877_ = _e6154;
                                break;
                            }
                            let _e6197 = global.member_32[3u];
                            let _e6199 = (_e1275 + ((_e1267 - (_e6164 * dot(_e1267, _e6164))) * _e6197));
                            let _e6201 = global.member_30;
                            let _e6206 = (_e6201 * vec4<f32>(_e6199.x, _e6199.y, _e6199.z, 1f));
                            let _e6218 = global.member_32[2u];
                            phi_23876_ = 0f;
                            phi_23875_ = vec3<f32>(0f, 0f, 0f);
                            phi_23874_ = 0i;
                            loop {
                                let _e6221 = phi_23876_;
                                let _e6223 = phi_23875_;
                                let _e6225 = phi_23874_;
                                local_50 = _e6223;
                                local_51 = _e6221;
                                if (_e6225 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6227 = f32(_e6225);
                                    let _e6232 = (_e6227 * 2.3999631f);
                                    let _e6236 = global.member_33[1u];
                                    let _e6241 = ((((vec2<f32>(_e6206.x, -(_e6206.y)) / vec2(_e6206.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6232) * _e6236), sin(_e6232)) * (sqrt(((_e6227 + 0.5f) * 0.083333336f)) * (_e6218 * _e3840))));
                                    let _e6243 = min(_e6241, (vec2<f32>(1f, 1f) - _e6241));
                                    let _e6247 = smoothstep(0f, 0.04f, min(_e6243.x, _e6243.y));
                                    let _e6249 = textureSampleLevel(global_23, global_5, clamp(_e6241, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6250 = _e6249.xyz;
                                    phi_23876_ = (_e6221 + (_e6249.w * _e6247));
                                    phi_23875_ = (_e6223 + ((_e6250 / (vec3<f32>(1f, 1f, 1f) - min(_e6250, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6247));
                                    phi_23874_ = (_e6225 + 1i);
                                }
                            }
                            let _e6261 = local_50;
                            let _e6264 = local_51;
                            phi_23877_ = mix(_e6154, ((_e6261 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6154 * (1f - (_e6264 * 0.083333336f)))), vec3(_e6190));
                            break;
                        }
                    }
                    let _e6272 = phi_23877_;
                    phi_23911_ = _e6272;
                }
                let _e6274 = phi_23911_;
                phi_23910_ = _e6274;
            }
            let _e6276 = phi_23910_;
            phi_24147_ = (_e4305 + (((_e4300 * (_e5590 - _e4169)) + (_e4298 * (_e6276 - _e4293))) * _e1794));
        }
        let _e6285 = phi_24147_;
        let _e6288 = global.member_13[3u];
        phi_24217_ = _e6285;
        if (_e6288 > 0.5f) {
            let _e6291 = global.member_11;
            let _e6296 = global.member_11[3u];
            let _e6298 = global_20;
            let _e6301 = global.member_12;
            let _e6306 = global.member_13;
            let _e6309 = clamp(floor((_e6298.xy * _e6301.xy)), vec2<f32>(0f, 0f), (_e6306.xy - vec2<f32>(1f, 1f)));
            let _e6314 = global.member_12[2u];
            let _e6318 = global.member_12[3u];
            let _e6323 = global.member_13[2u];
            let _e6328 = global.member_13[1u];
            let _e6334 = global.member_13[0u];
            let _e6338 = u32(((((clamp(floor(((log2(max((dot(_e6291.xyz, _e1275) + _e6296), 0.000001f)) * _e6314) + _e6318)), 0f, (_e6323 - 1f)) * _e6328) + _e6309.y) * _e6334) + _e6309.x));
            let _e6345 = global_21.member[(_e6338 >> bitcast<u32>(2i))][(_e6338 & 3u)];
            let _e6346 = (_e6345 & 65535u);
            phi_24146_ = _e6285;
            phi_24012_ = _e6346;
            loop {
                let _e6350 = phi_24146_;
                let _e6352 = phi_24012_;
                local_66 = _e6350;
                if (_e6352 < (_e6346 + (_e6345 >> bitcast<u32>(16i)))) {
                    let _e6355 = (_e6352 / 3u);
                    let _e6362 = global_22.member[(_e6355 >> bitcast<u32>(2i))][(_e6355 & 3u)];
                    let _e6368 = ((_e6362 >> bitcast<u32>(((_e6352 - (_e6355 * 3u)) * 10u))) & 1023u);
                    let _e6371 = global_16.member[_e6368];
                    let _e6373 = (_e6371.xyz - _e1275);
                    let _e6374 = dot(_e6373, _e6373);
                    let _e6376 = (_e6374 * _e6371.w);
                    let _e6379 = clamp((1f - (_e6376 * _e6376)), 0f, 1f);
                    let _e6382 = (_e6373 * inverseSqrt(max(_e6374, 0.00000001f)));
                    let _e6385 = global_18.member[_e6368];
                    let _e6388 = global_19.member[_e6368];
                    let _e6396 = clamp(((dot(-(_e6382), _e6388.xyz) * _e6385.w) + _e6388.w), 0f, 1f);
                    let _e6403 = (_e6385.xyz * ((((_e6379 * _e6379) * _e6396) * _e6396) / max(_e6374, 0.0001f)));
                    phi_24144_ = _e6403;
                    if _e1285 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6407 = global.member_21[2u];
                                let _e6408 = u32(_e6407);
                                if (_e6368 < _e6408) {
                                    let _e6412 = global.member_26[_e6368];
                                    let _e6415 = global.member_15[_e6368];
                                    let _e6424 = (_e6412.z * max((_e6415 * vec4<f32>(_e1275.x, _e1275.y, _e1275.z, 1f)).w, 0f));
                                    let _e6427 = global.member_25[0u];
                                    let _e6433 = global.member_25[1u];
                                    let _e6436 = ((_e1275 + (_e1282 * (_e6424 * _e6427))) + (_e6382 * (_e6424 * _e6433)));
                                    let _e6441 = (_e6415 * vec4<f32>(_e6436.x, _e6436.y, _e6436.z, 1f));
                                    if (_e6441.w <= 0f) {
                                        phi_24039_ = 1f;
                                        break;
                                    }
                                    let _e6446 = (_e6441.xyz / vec3(_e6441.w));
                                    let _e6448 = (_e6446.x < 0f);
                                    phi_17071_ = _e6448;
                                    if !(_e6448) {
                                        phi_17071_ = (_e6446.x > 1f);
                                    }
                                    let _e6452 = phi_17071_;
                                    phi_17078_ = _e6452;
                                    if !(_e6452) {
                                        phi_17078_ = (_e6446.y < 0f);
                                    }
                                    let _e6457 = phi_17078_;
                                    phi_17085_ = _e6457;
                                    if !(_e6457) {
                                        phi_17085_ = (_e6446.y > 1f);
                                    }
                                    let _e6462 = phi_17085_;
                                    phi_17092_ = _e6462;
                                    if !(_e6462) {
                                        phi_17092_ = (_e6446.z > 1f);
                                    }
                                    let _e6467 = phi_17092_;
                                    if _e6467 {
                                        phi_24039_ = 1f;
                                        break;
                                    }
                                    let _e6470 = _e6412.xy;
                                    let _e6472 = global.member_23;
                                    let _e6473 = _e6472.zw;
                                    let _e6475 = global.member_22;
                                    let _e6476 = _e6475.xy;
                                    let _e6477 = (_e6476 * 0.5f);
                                    let _e6479 = (_e6470 + (_e6446.xy * _e6473));
                                    let _e6480 = (_e6470 + _e6477);
                                    let _e6482 = ((_e6470 + _e6473) - _e6477);
                                    let _e6487 = vec4<f32>(_e6480.x, _e6480.y, _e6482.x, _e6482.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6491 = global.member_22[2u];
                                            let _e6492 = i32(_e6491);
                                            if (_e6492 <= 0i) {
                                                let _e6496 = clamp(_e6479, _e6487.xy, _e6487.zw);
                                                let _e6501 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6496.x, _e6496.y, _e6446.z).xy, _e6446.z);
                                                phi_24038_ = _e6501;
                                                break;
                                            }
                                            let _e6503 = ((_e6479 / _e6476) + vec2<f32>(0.5f, 0.5f));
                                            let _e6504 = floor(_e6503);
                                            let _e6505 = (_e6503 - _e6504);
                                            let _e6507 = (_e6492 == 1i);
                                            if _e6507 {
                                                let _e6508 = (_e6505 * 2f);
                                                local_3[0i] = (vec2<f32>(3f, 3f) - _e6508);
                                                local_3[1i] = (vec2<f32>(1f, 1f) + _e6508);
                                                let _e6514 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(2f, 2f) - _e6505) / _e6514) - vec2<f32>(1f, 1f));
                                                let _e6518 = local_3[1i];
                                                local_4[1i] = ((_e6505 / _e6518) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e6522 = (_e6505 * 3f);
                                                local_3[0i] = (vec2<f32>(4f, 4f) - _e6522);
                                                local_3[1i] = vec2<f32>(7f, 7f);
                                                local_3[2i] = (vec2<f32>(1f, 1f) + _e6522);
                                                let _e6530 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6505 * 2f)) / _e6530) - vec2<f32>(2f, 2f));
                                                let _e6535 = local_3[1i];
                                                local_4[1i] = ((vec2<f32>(3f, 3f) + _e6505) / _e6535);
                                                let _e6538 = local_3[2i];
                                                local_4[2i] = ((_e6505 / _e6538) + vec2<f32>(2f, 2f));
                                            }
                                            let _e6543 = select(3i, 2i, _e6507);
                                            phi_24031_ = 0f;
                                            phi_24028_ = 0i;
                                            loop {
                                                let _e6545 = phi_24031_;
                                                let _e6547 = phi_24028_;
                                                local_52 = _e6545;
                                                if (_e6547 < _e6543) {
                                                    phi_24037_ = _e6545;
                                                    phi_24034_ = 0i;
                                                    loop {
                                                        let _e6550 = phi_24037_;
                                                        let _e6552 = phi_24034_;
                                                        local_64 = _e6550;
                                                        if (_e6552 < _e6543) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6556 = local_4[_e6552][0u];
                                                            let _e6559 = local_4[_e6547][1u];
                                                            let _e6565 = clamp((_e6476 * ((_e6504 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6556, _e6559))), _e6487.xy, _e6487.zw);
                                                            let _e6568 = local_3[_e6552][0u];
                                                            let _e6571 = local_3[_e6547][1u];
                                                            let _e6577 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6565.x, _e6565.y, _e6446.z).xy, _e6446.z);
                                                            phi_24037_ = (_e6550 + ((_e6568 * _e6571) * _e6577));
                                                            phi_24034_ = (_e6552 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8541 = local_64;
                                                    phi_24031_ = _e8541;
                                                    phi_24028_ = (_e6547 + 1i);
                                                }
                                            }
                                            let _e6583 = local_52;
                                            phi_24038_ = (_e6583 * select(0.0069444445f, 0.0625f, _e6507));
                                            break;
                                        }
                                    }
                                    let _e6586 = phi_24038_;
                                    phi_24039_ = _e6586;
                                    break;
                                }
                                let _e6587 = (_e6368 - _e6408);
                                let _e6590 = global.member_21[3u];
                                if (_e6587 >= u32(_e6590)) {
                                    phi_24039_ = 1f;
                                    break;
                                }
                                let _e6595 = global.member_27[_e6587];
                                let _e6598 = global.member_28[_e6587];
                                let _e6600 = _e6595.xyz;
                                let _e6603 = (_e6595.w * length((_e1275 - _e6600)));
                                let _e6606 = global.member_25[0u];
                                let _e6612 = global.member_25[1u];
                                let _e6616 = (((_e1275 + (_e1282 * (_e6603 * _e6606))) + (_e6382 * (_e6603 * _e6612))) - _e6600);
                                let _e6617 = abs(_e6616);
                                let _e6620 = (_e6617.x >= _e6617.y);
                                phi_17162_ = _e6620;
                                if _e6620 {
                                    phi_17162_ = (_e6617.x >= _e6617.z);
                                }
                                let _e6624 = phi_17162_;
                                if _e6624 {
                                    phi_24015_ = select(1i, 0i, (_e6616.x > 0f));
                                    phi_24013_ = _e6617.x;
                                } else {
                                    let _e6629 = (_e6617.y >= _e6617.z);
                                    if _e6629 {
                                        phi_24016_ = select(3i, 2i, (_e6616.y > 0f));
                                    } else {
                                        phi_24016_ = select(5i, 4i, (_e6616.z > 0f));
                                    }
                                    let _e6637 = phi_24016_;
                                    phi_24015_ = _e6637;
                                    phi_24013_ = select(_e6617.z, _e6617.y, _e6629);
                                }
                                let _e6640 = phi_24015_;
                                let _e6642 = phi_24013_;
                                if (_e6642 <= 0f) {
                                    phi_24039_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e6645 = local_5[_e6640];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e6648 = local_6[_e6640];
                                let _e6653 = global.member_24[2u];
                                let _e6656 = (vec2<f32>(dot(_e6616, _e6645), dot(_e6616, _e6648)) / vec2((_e6642 * _e6653)));
                                let _e6660 = (_e6598.z + (_e6598.w / _e6642));
                                if (_e6660 > 1f) {
                                    phi_24039_ = 1f;
                                    break;
                                }
                                let _e6675 = global.member_24;
                                let _e6676 = _e6675.xy;
                                let _e6678 = (_e6598.xy + (vec2<f32>(f32((_e6640 - (i32(floor((f32(_e6640) / f32(3i)))) * 3i))), f32((_e6640 / 3i))) * _e6676));
                                let _e6687 = global.member_22;
                                let _e6688 = _e6687.xy;
                                let _e6689 = (_e6688 * 0.5f);
                                let _e6691 = (_e6678 + (vec2<f32>((0.5f + (0.5f * _e6656.x)), (0.5f - (0.5f * _e6656.y))) * _e6676));
                                let _e6692 = (_e6678 + _e6689);
                                let _e6694 = ((_e6678 + _e6676) - _e6689);
                                let _e6699 = vec4<f32>(_e6692.x, _e6692.y, _e6694.x, _e6694.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e6703 = global.member_22[2u];
                                        let _e6704 = i32(_e6703);
                                        if (_e6704 <= 0i) {
                                            let _e6708 = clamp(_e6691, _e6699.xy, _e6699.zw);
                                            let _e6713 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6708.x, _e6708.y, _e6660).xy, _e6660);
                                            phi_24027_ = _e6713;
                                            break;
                                        }
                                        let _e6715 = ((_e6691 / _e6688) + vec2<f32>(0.5f, 0.5f));
                                        let _e6716 = floor(_e6715);
                                        let _e6717 = (_e6715 - _e6716);
                                        let _e6719 = (_e6704 == 1i);
                                        if _e6719 {
                                            let _e6720 = (_e6717 * 2f);
                                            local_1[0i] = (vec2<f32>(3f, 3f) - _e6720);
                                            local_1[1i] = (vec2<f32>(1f, 1f) + _e6720);
                                            let _e6726 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(2f, 2f) - _e6717) / _e6726) - vec2<f32>(1f, 1f));
                                            let _e6730 = local_1[1i];
                                            local_2[1i] = ((_e6717 / _e6730) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e6734 = (_e6717 * 3f);
                                            local_1[0i] = (vec2<f32>(4f, 4f) - _e6734);
                                            local_1[1i] = vec2<f32>(7f, 7f);
                                            local_1[2i] = (vec2<f32>(1f, 1f) + _e6734);
                                            let _e6742 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(3f, 3f) - (_e6717 * 2f)) / _e6742) - vec2<f32>(2f, 2f));
                                            let _e6747 = local_1[1i];
                                            local_2[1i] = ((vec2<f32>(3f, 3f) + _e6717) / _e6747);
                                            let _e6750 = local_1[2i];
                                            local_2[2i] = ((_e6717 / _e6750) + vec2<f32>(2f, 2f));
                                        }
                                        let _e6755 = select(3i, 2i, _e6719);
                                        phi_24020_ = 0f;
                                        phi_24017_ = 0i;
                                        loop {
                                            let _e6757 = phi_24020_;
                                            let _e6759 = phi_24017_;
                                            local_53 = _e6757;
                                            if (_e6759 < _e6755) {
                                                phi_24026_ = _e6757;
                                                phi_24023_ = 0i;
                                                loop {
                                                    let _e6762 = phi_24026_;
                                                    let _e6764 = phi_24023_;
                                                    local_65 = _e6762;
                                                    if (_e6764 < _e6755) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6768 = local_2[_e6764][0u];
                                                        let _e6771 = local_2[_e6759][1u];
                                                        let _e6777 = clamp((_e6688 * ((_e6716 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6768, _e6771))), _e6699.xy, _e6699.zw);
                                                        let _e6780 = local_1[_e6764][0u];
                                                        let _e6783 = local_1[_e6759][1u];
                                                        let _e6789 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6777.x, _e6777.y, _e6660).xy, _e6660);
                                                        phi_24026_ = (_e6762 + ((_e6780 * _e6783) * _e6789));
                                                        phi_24023_ = (_e6764 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8553 = local_65;
                                                phi_24020_ = _e8553;
                                                phi_24017_ = (_e6759 + 1i);
                                            }
                                        }
                                        let _e6795 = local_53;
                                        phi_24027_ = (_e6795 * select(0.0069444445f, 0.0625f, _e6719));
                                        break;
                                    }
                                }
                                let _e6798 = phi_24027_;
                                phi_24039_ = _e6798;
                                break;
                            }
                        }
                        let _e6800 = phi_24039_;
                        phi_24144_ = (_e6403 * _e6800);
                    }
                    let _e6803 = phi_24144_;
                    let _e6805 = normalize((_e6382 + _e1277));
                    let _e6807 = clamp(dot(_e1267, _e6382), 0f, 1f);
                    let _e6809 = clamp(dot(_e1267, _e6805), 0f, 1f);
                    let _e6815 = (_e3845 + (_e3882 * pow((1f - clamp(dot(_e1277, _e6805), 0f, 1f)), 5f)));
                    let _e6818 = (((_e6809 * _e6809) * _e3887) + 1f);
                    local_63 = (_e6350 + (((((vec3<f32>(1f, 1f, 1f) - _e6815) * _e3843) + ((_e6815 * ((_e3885 / ((3.1415927f * _e6818) * _e6818)) * (0.5f / max(((_e6807 * _e3897) + (_e3877 * sqrt((((_e6807 * _e6807) * _e3894) + _e3885)))), 0.00001f)))) * 3.1415927f)) * _e6807) * _e6803));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8533 = local_63;
                    phi_24146_ = _e8533;
                    phi_24012_ = (_e6352 + bitcast<u32>(1i));
                }
            }
            let _e8563 = local_66;
            phi_24217_ = _e8563;
        }
        let _e6843 = phi_24217_;
        phi_24213_ = _e6843;
    }
    let _e6845 = phi_24213_;
    let _e6848 = global_8.member_1[1u];
    let _e6852 = global_8.member_5;
    let _e6854 = textureSample(global_32, global_5, _e292);
    let _e6857 = global_29;
    let _e6862 = global_31[2u];
    let _e6866 = -(length(_e1276));
    let _e6869 = global.member_7[3u];
    let _e6875 = global.member_9[3u];
    phi_24299_ = (1f - exp((_e6866 * _e6869)));
    if (_e6875 != 0f) {
        let _e6879 = (_e6875 * (_e1275 - _e1274).y);
        if (abs(_e6879) < 0.0001f) {
            phi_24296_ = (1f - (0.5f * _e6879));
        } else {
            phi_24296_ = ((1f - exp(min(-(_e6879), 60f))) / _e6879);
        }
        let _e6890 = phi_24296_;
        let _e6894 = global.member_6[1u];
        let _e6897 = global.member_6[3u];
        phi_24299_ = (1f - exp(((_e6866 * (_e6869 * exp(min((-(_e6875) * (_e6894 - _e6897)), 30f)))) * _e6890)));
    }
    let _e6908 = phi_24299_;
    let _e6910 = global.member_7;
    let _e6916 = global.member_34[2u];
    phi_24346_ = mix((mix(_e6845, _e1700, vec3(_e6848)) + (((_e6852.xyz * _e6854.xyz) * (vec3<f32>(1f, 1f, 1f) + _e6857.yzw)) * _e6862)), _e6910.xyz, vec3(_e6908));
    if (_e6916 > 0.5f) {
        let _e6920 = global.member_29[0u];
        if (_e6920 > 0.5f) {
            let _e6923 = global.member_29;
            let _e6930 = ((_e6923.z * _e1267.x) - (_e6923.w * _e1267.z));
            let _e6934 = ((_e6923.w * _e1267.x) + (_e6923.z * _e1267.z));
            let _e6938 = (1.092548f * _e6930);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1267.y), (0.488603f * _e6934), (0.488603f * _e6930), (_e6938 * _e1267.y), ((1.092548f * _e1267.y) * _e6934), (0.315392f * (((3f * _e6934) * _e6934) - 1f)), (_e6938 * _e6934), (0.546274f * ((_e6930 * _e6930) - (_e1267.y * _e1267.y))));
            phi_24309_ = vec3<f32>(0f, 0f, 0f);
            phi_24308_ = 0i;
            loop {
                let _e6953 = phi_24309_;
                let _e6955 = phi_24308_;
                local_54 = _e6953;
                if (_e6955 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e6959 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e6955, 0i)), 0i);
                    let _e6962 = local[_e6955];
                    phi_24309_ = (_e6953 + (_e6959.xyz * _e6962));
                    phi_24308_ = (_e6955 + 1i);
                }
            }
            let _e6967 = local_54;
            let _e6971 = global.member_29[1u];
            phi_24310_ = (max(_e6967, vec3<f32>(0f, 0f, 0f)) * _e6971);
        } else {
            let _e6974 = global.member_9;
            let _e6977 = global.member_8;
            let _e6986 = global.member_8[3u];
            phi_24310_ = (mix(_e6974.xyz, _e6977.xyz, vec3(((_e1267.y * 0.5f) + 0.5f))) * _e6986);
        }
        let _e6989 = phi_24310_;
        let _e6992 = global.member_34[1u];
        phi_24315_ = _e6989;
        if (_e6992 > 0.5f) {
            let _e6997 = global.member_34[0u];
            phi_24314_ = _e6989;
            phi_24313_ = 0i;
            loop {
                let _e7000 = phi_24314_;
                let _e7002 = phi_24313_;
                local_67 = _e7000;
                if (_e7002 < i32(_e6992)) {
                    let _e7005 = (8i * (i32(_e6997) + _e7002));
                    let _e7009 = global_3.member[(_e7005 + 3i)];
                    let _e7010 = bitcast<vec4<f32>>(_e7009);
                    let _e7013 = global_3.member[_e7005];
                    let _e7014 = bitcast<vec4<f32>>(_e7013);
                    let _e7018 = global_3.member[(_e7005 + 1i)];
                    let _e7019 = bitcast<vec4<f32>>(_e7018);
                    let _e7023 = global_3.member[(_e7005 + 2i)];
                    let _e7024 = bitcast<vec4<f32>>(_e7023);
                    let _e7025 = _e7014.xyz;
                    let _e7029 = _e7019.xyz;
                    let _e7033 = _e7024.xyz;
                    let _e7037 = vec3<f32>((dot(_e7025, _e1275) + _e7014.w), (dot(_e7029, _e1275) + _e7019.w), (dot(_e7033, _e1275) + _e7024.w));
                    let _e7038 = _e7010.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7042 = (_e7038 - abs(_e7037));
                            let _e7047 = min(_e7042.x, min(_e7042.y, _e7042.z));
                            if (_e7047 <= 0f) {
                                phi_24349_ = 0f;
                                break;
                            }
                            if (_e7010.w <= 0f) {
                                phi_24349_ = 1f;
                                break;
                            }
                            let _e7051 = min((_e7047 / _e7010.w), 1f);
                            phi_24349_ = ((_e7051 * _e7051) * (3f - (2f * _e7051)));
                            break;
                        }
                    }
                    let _e7057 = phi_24349_;
                    if (_e7057 <= 0f) {
                        phi_24517_ = _e7000;
                        continue;
                    }
                    let _e7062 = global_3.member[(_e7005 + 4i)];
                    let _e7064 = bitcast<vec4<f32>>(_e7062).xyz;
                    let _e7068 = global_3.member[(_e7005 + 5i)];
                    let _e7069 = bitcast<vec4<f32>>(_e7068);
                    let _e7074 = global_3.member[(_e7005 + 6i)][0u];
                    let _e7075 = bitcast<i32>(_e7074);
                    let _e7076 = dot(_e7025, _e1267);
                    let _e7077 = dot(_e7029, _e1267);
                    let _e7078 = dot(_e7033, _e1267);
                    let _e7079 = vec3<f32>(_e7076, _e7077, _e7078);
                    let _e7085 = ((_e1275 + (_e1267 * _e7069.x)) + (_e1277 * _e7069.y));
                    let _e7100 = clamp(((((vec3<f32>((dot(_e7025, _e7085) + _e7014.w), (dot(_e7029, _e7085) + _e7019.w), (dot(_e7033, _e7085) + _e7024.w)) + _e7038) / max((_e7038 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7064) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7064 - vec3<f32>(1f, 1f, 1f)));
                    let _e7101 = vec3<i32>(_e7064);
                    let _e7105 = min(vec3<i32>(_e7100), max((_e7101 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7107 = (_e7100 - vec3<f32>(_e7105));
                    let _e7108 = (0.488603f * _e7077);
                    let _e7109 = (0.488603f * _e7078);
                    let _e7110 = (0.488603f * _e7076);
                    let _e7111 = (1.092548f * _e7076);
                    let _e7112 = (_e7111 * _e7077);
                    let _e7114 = ((1.092548f * _e7077) * _e7078);
                    let _e7118 = (0.315392f * (((3f * _e7078) * _e7078) - 1f));
                    let _e7119 = (_e7111 * _e7078);
                    let _e7123 = (0.546274f * ((_e7076 * _e7076) - (_e7077 * _e7077)));
                    let _e7124 = (_e7101 - vec3<i32>(1i, 1i, 1i));
                    let _e7125 = min(_e7105, _e7124);
                    let _e7136 = (_e7075 + ((_e7125.x + (_e7101.x * (_e7125.y + (_e7101.y * _e7125.z)))) * 4i));
                    let _e7137 = (vec3<f32>(1f, 1f, 1f) - _e7107);
                    let _e7144 = ((((((vec3<f32>(_e7125) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7064) * _e7038) * 2f) - _e7038) - _e7037);
                    let _e7150 = (dot((_e7144 * inverseSqrt(max(dot(_e7144, _e7144), 0.0000000001f))), _e7079) + 1f);
                    let _e7153 = (_e7137.x * _e7137.y);
                    let _e7160 = (_e7136 + 3i);
                    let _e7164 = global_3.member[_e7160][1u];
                    let _e7169 = (((_e7153 * _e7137.z) * ((0.25f * (_e7150 * _e7150)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7164).y > 0.5f)));
                    let _e7172 = global_3.member[_e7136];
                    let _e7176 = global_3.member[(_e7136 + 1i)];
                    let _e7180 = global_3.member[(_e7136 + 2i)];
                    let _e7183 = global_3.member[_e7160];
                    let _e7185 = unpack2x16float(_e7172.x);
                    let _e7187 = unpack2x16float(_e7172.y);
                    let _e7189 = unpack2x16float(_e7172.z);
                    let _e7191 = unpack2x16float(_e7172.w);
                    let _e7193 = unpack2x16float(_e7176.x);
                    let _e7195 = unpack2x16float(_e7176.y);
                    let _e7197 = unpack2x16float(_e7176.z);
                    let _e7199 = unpack2x16float(_e7176.w);
                    let _e7201 = unpack2x16float(_e7180.x);
                    let _e7203 = unpack2x16float(_e7180.y);
                    let _e7205 = unpack2x16float(_e7180.z);
                    let _e7207 = unpack2x16float(_e7180.w);
                    let _e7209 = unpack2x16float(_e7183.x);
                    let _e7265 = ((((((((((vec3<f32>(_e7185.x, _e7185.y, _e7187.x) * 0.282095f) + (vec3<f32>(_e7187.y, _e7189.x, _e7189.y) * _e7108)) + (vec3<f32>(_e7191.x, _e7191.y, _e7193.x) * _e7109)) + (vec3<f32>(_e7193.y, _e7195.x, _e7195.y) * _e7110)) + (vec3<f32>(_e7197.x, _e7197.y, _e7199.x) * _e7112)) + (vec3<f32>(_e7199.y, _e7201.x, _e7201.y) * _e7114)) + (vec3<f32>(_e7203.x, _e7203.y, _e7205.x) * _e7118)) + (vec3<f32>(_e7205.y, _e7207.x, _e7207.y) * _e7119)) + (vec3<f32>(_e7209.x, _e7209.y, unpack2x16float(_e7183.y).x) * _e7123)) * _e7169);
                    let _e7271 = min((_e7105 + vec3<i32>(1i, 0i, 0i)), _e7124);
                    let _e7280 = (_e7075 + ((_e7271.x + (_e7101.x * (_e7271.y + (_e7101.y * _e7271.z)))) * 4i));
                    let _e7287 = ((((((vec3<f32>(_e7271) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7064) * _e7038) * 2f) - _e7038) - _e7037);
                    let _e7293 = (dot((_e7287 * inverseSqrt(max(dot(_e7287, _e7287), 0.0000000001f))), _e7079) + 1f);
                    let _e7295 = (_e7107.x * _e7137.y);
                    let _e7301 = (_e7280 + 3i);
                    let _e7305 = global_3.member[_e7301][1u];
                    let _e7310 = (((_e7295 * _e7137.z) * ((0.25f * (_e7293 * _e7293)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7305).y > 0.5f)));
                    let _e7313 = global_3.member[_e7280];
                    let _e7317 = global_3.member[(_e7280 + 1i)];
                    let _e7321 = global_3.member[(_e7280 + 2i)];
                    let _e7324 = global_3.member[_e7301];
                    let _e7326 = unpack2x16float(_e7313.x);
                    let _e7328 = unpack2x16float(_e7313.y);
                    let _e7330 = unpack2x16float(_e7313.z);
                    let _e7332 = unpack2x16float(_e7313.w);
                    let _e7334 = unpack2x16float(_e7317.x);
                    let _e7336 = unpack2x16float(_e7317.y);
                    let _e7338 = unpack2x16float(_e7317.z);
                    let _e7340 = unpack2x16float(_e7317.w);
                    let _e7342 = unpack2x16float(_e7321.x);
                    let _e7344 = unpack2x16float(_e7321.y);
                    let _e7346 = unpack2x16float(_e7321.z);
                    let _e7348 = unpack2x16float(_e7321.w);
                    let _e7350 = unpack2x16float(_e7324.x);
                    let _e7406 = ((((((((((vec3<f32>(_e7326.x, _e7326.y, _e7328.x) * 0.282095f) + (vec3<f32>(_e7328.y, _e7330.x, _e7330.y) * _e7108)) + (vec3<f32>(_e7332.x, _e7332.y, _e7334.x) * _e7109)) + (vec3<f32>(_e7334.y, _e7336.x, _e7336.y) * _e7110)) + (vec3<f32>(_e7338.x, _e7338.y, _e7340.x) * _e7112)) + (vec3<f32>(_e7340.y, _e7342.x, _e7342.y) * _e7114)) + (vec3<f32>(_e7344.x, _e7344.y, _e7346.x) * _e7118)) + (vec3<f32>(_e7346.y, _e7348.x, _e7348.y) * _e7119)) + (vec3<f32>(_e7350.x, _e7350.y, unpack2x16float(_e7324.y).x) * _e7123)) * _e7310);
                    let _e7413 = min((_e7105 + vec3<i32>(0i, 1i, 0i)), _e7124);
                    let _e7422 = (_e7075 + ((_e7413.x + (_e7101.x * (_e7413.y + (_e7101.y * _e7413.z)))) * 4i));
                    let _e7429 = ((((((vec3<f32>(_e7413) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7064) * _e7038) * 2f) - _e7038) - _e7037);
                    let _e7435 = (dot((_e7429 * inverseSqrt(max(dot(_e7429, _e7429), 0.0000000001f))), _e7079) + 1f);
                    let _e7437 = (_e7137.x * _e7107.y);
                    let _e7443 = (_e7422 + 3i);
                    let _e7447 = global_3.member[_e7443][1u];
                    let _e7452 = (((_e7437 * _e7137.z) * ((0.25f * (_e7435 * _e7435)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7447).y > 0.5f)));
                    let _e7455 = global_3.member[_e7422];
                    let _e7459 = global_3.member[(_e7422 + 1i)];
                    let _e7463 = global_3.member[(_e7422 + 2i)];
                    let _e7466 = global_3.member[_e7443];
                    let _e7468 = unpack2x16float(_e7455.x);
                    let _e7470 = unpack2x16float(_e7455.y);
                    let _e7472 = unpack2x16float(_e7455.z);
                    let _e7474 = unpack2x16float(_e7455.w);
                    let _e7476 = unpack2x16float(_e7459.x);
                    let _e7478 = unpack2x16float(_e7459.y);
                    let _e7480 = unpack2x16float(_e7459.z);
                    let _e7482 = unpack2x16float(_e7459.w);
                    let _e7484 = unpack2x16float(_e7463.x);
                    let _e7486 = unpack2x16float(_e7463.y);
                    let _e7488 = unpack2x16float(_e7463.z);
                    let _e7490 = unpack2x16float(_e7463.w);
                    let _e7492 = unpack2x16float(_e7466.x);
                    let _e7548 = ((((((((((vec3<f32>(_e7468.x, _e7468.y, _e7470.x) * 0.282095f) + (vec3<f32>(_e7470.y, _e7472.x, _e7472.y) * _e7108)) + (vec3<f32>(_e7474.x, _e7474.y, _e7476.x) * _e7109)) + (vec3<f32>(_e7476.y, _e7478.x, _e7478.y) * _e7110)) + (vec3<f32>(_e7480.x, _e7480.y, _e7482.x) * _e7112)) + (vec3<f32>(_e7482.y, _e7484.x, _e7484.y) * _e7114)) + (vec3<f32>(_e7486.x, _e7486.y, _e7488.x) * _e7118)) + (vec3<f32>(_e7488.y, _e7490.x, _e7490.y) * _e7119)) + (vec3<f32>(_e7492.x, _e7492.y, unpack2x16float(_e7466.y).x) * _e7123)) * _e7452);
                    let _e7555 = min((_e7105 + vec3<i32>(1i, 1i, 0i)), _e7124);
                    let _e7564 = (_e7075 + ((_e7555.x + (_e7101.x * (_e7555.y + (_e7101.y * _e7555.z)))) * 4i));
                    let _e7571 = ((((((vec3<f32>(_e7555) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7064) * _e7038) * 2f) - _e7038) - _e7037);
                    let _e7577 = (dot((_e7571 * inverseSqrt(max(dot(_e7571, _e7571), 0.0000000001f))), _e7079) + 1f);
                    let _e7578 = (_e7107.x * _e7107.y);
                    let _e7584 = (_e7564 + 3i);
                    let _e7588 = global_3.member[_e7584][1u];
                    let _e7593 = (((_e7578 * _e7137.z) * ((0.25f * (_e7577 * _e7577)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7588).y > 0.5f)));
                    let _e7596 = global_3.member[_e7564];
                    let _e7600 = global_3.member[(_e7564 + 1i)];
                    let _e7604 = global_3.member[(_e7564 + 2i)];
                    let _e7607 = global_3.member[_e7584];
                    let _e7609 = unpack2x16float(_e7596.x);
                    let _e7611 = unpack2x16float(_e7596.y);
                    let _e7613 = unpack2x16float(_e7596.z);
                    let _e7615 = unpack2x16float(_e7596.w);
                    let _e7617 = unpack2x16float(_e7600.x);
                    let _e7619 = unpack2x16float(_e7600.y);
                    let _e7621 = unpack2x16float(_e7600.z);
                    let _e7623 = unpack2x16float(_e7600.w);
                    let _e7625 = unpack2x16float(_e7604.x);
                    let _e7627 = unpack2x16float(_e7604.y);
                    let _e7629 = unpack2x16float(_e7604.z);
                    let _e7631 = unpack2x16float(_e7604.w);
                    let _e7633 = unpack2x16float(_e7607.x);
                    let _e7689 = ((((((((((vec3<f32>(_e7609.x, _e7609.y, _e7611.x) * 0.282095f) + (vec3<f32>(_e7611.y, _e7613.x, _e7613.y) * _e7108)) + (vec3<f32>(_e7615.x, _e7615.y, _e7617.x) * _e7109)) + (vec3<f32>(_e7617.y, _e7619.x, _e7619.y) * _e7110)) + (vec3<f32>(_e7621.x, _e7621.y, _e7623.x) * _e7112)) + (vec3<f32>(_e7623.y, _e7625.x, _e7625.y) * _e7114)) + (vec3<f32>(_e7627.x, _e7627.y, _e7629.x) * _e7118)) + (vec3<f32>(_e7629.y, _e7631.x, _e7631.y) * _e7119)) + (vec3<f32>(_e7633.x, _e7633.y, unpack2x16float(_e7607.y).x) * _e7123)) * _e7593);
                    let _e7696 = min((_e7105 + vec3<i32>(0i, 0i, 1i)), _e7124);
                    let _e7705 = (_e7075 + ((_e7696.x + (_e7101.x * (_e7696.y + (_e7101.y * _e7696.z)))) * 4i));
                    let _e7712 = ((((((vec3<f32>(_e7696) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7064) * _e7038) * 2f) - _e7038) - _e7037);
                    let _e7718 = (dot((_e7712 * inverseSqrt(max(dot(_e7712, _e7712), 0.0000000001f))), _e7079) + 1f);
                    let _e7725 = (_e7705 + 3i);
                    let _e7729 = global_3.member[_e7725][1u];
                    let _e7734 = (((_e7153 * _e7107.z) * ((0.25f * (_e7718 * _e7718)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7729).y > 0.5f)));
                    let _e7737 = global_3.member[_e7705];
                    let _e7741 = global_3.member[(_e7705 + 1i)];
                    let _e7745 = global_3.member[(_e7705 + 2i)];
                    let _e7748 = global_3.member[_e7725];
                    let _e7750 = unpack2x16float(_e7737.x);
                    let _e7752 = unpack2x16float(_e7737.y);
                    let _e7754 = unpack2x16float(_e7737.z);
                    let _e7756 = unpack2x16float(_e7737.w);
                    let _e7758 = unpack2x16float(_e7741.x);
                    let _e7760 = unpack2x16float(_e7741.y);
                    let _e7762 = unpack2x16float(_e7741.z);
                    let _e7764 = unpack2x16float(_e7741.w);
                    let _e7766 = unpack2x16float(_e7745.x);
                    let _e7768 = unpack2x16float(_e7745.y);
                    let _e7770 = unpack2x16float(_e7745.z);
                    let _e7772 = unpack2x16float(_e7745.w);
                    let _e7774 = unpack2x16float(_e7748.x);
                    let _e7830 = ((((((((((vec3<f32>(_e7750.x, _e7750.y, _e7752.x) * 0.282095f) + (vec3<f32>(_e7752.y, _e7754.x, _e7754.y) * _e7108)) + (vec3<f32>(_e7756.x, _e7756.y, _e7758.x) * _e7109)) + (vec3<f32>(_e7758.y, _e7760.x, _e7760.y) * _e7110)) + (vec3<f32>(_e7762.x, _e7762.y, _e7764.x) * _e7112)) + (vec3<f32>(_e7764.y, _e7766.x, _e7766.y) * _e7114)) + (vec3<f32>(_e7768.x, _e7768.y, _e7770.x) * _e7118)) + (vec3<f32>(_e7770.y, _e7772.x, _e7772.y) * _e7119)) + (vec3<f32>(_e7774.x, _e7774.y, unpack2x16float(_e7748.y).x) * _e7123)) * _e7734);
                    let _e7837 = min((_e7105 + vec3<i32>(1i, 0i, 1i)), _e7124);
                    let _e7846 = (_e7075 + ((_e7837.x + (_e7101.x * (_e7837.y + (_e7101.y * _e7837.z)))) * 4i));
                    let _e7853 = ((((((vec3<f32>(_e7837) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7064) * _e7038) * 2f) - _e7038) - _e7037);
                    let _e7859 = (dot((_e7853 * inverseSqrt(max(dot(_e7853, _e7853), 0.0000000001f))), _e7079) + 1f);
                    let _e7865 = (_e7846 + 3i);
                    let _e7869 = global_3.member[_e7865][1u];
                    let _e7874 = (((_e7295 * _e7107.z) * ((0.25f * (_e7859 * _e7859)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7869).y > 0.5f)));
                    let _e7877 = global_3.member[_e7846];
                    let _e7881 = global_3.member[(_e7846 + 1i)];
                    let _e7885 = global_3.member[(_e7846 + 2i)];
                    let _e7888 = global_3.member[_e7865];
                    let _e7890 = unpack2x16float(_e7877.x);
                    let _e7892 = unpack2x16float(_e7877.y);
                    let _e7894 = unpack2x16float(_e7877.z);
                    let _e7896 = unpack2x16float(_e7877.w);
                    let _e7898 = unpack2x16float(_e7881.x);
                    let _e7900 = unpack2x16float(_e7881.y);
                    let _e7902 = unpack2x16float(_e7881.z);
                    let _e7904 = unpack2x16float(_e7881.w);
                    let _e7906 = unpack2x16float(_e7885.x);
                    let _e7908 = unpack2x16float(_e7885.y);
                    let _e7910 = unpack2x16float(_e7885.z);
                    let _e7912 = unpack2x16float(_e7885.w);
                    let _e7914 = unpack2x16float(_e7888.x);
                    let _e7970 = ((((((((((vec3<f32>(_e7890.x, _e7890.y, _e7892.x) * 0.282095f) + (vec3<f32>(_e7892.y, _e7894.x, _e7894.y) * _e7108)) + (vec3<f32>(_e7896.x, _e7896.y, _e7898.x) * _e7109)) + (vec3<f32>(_e7898.y, _e7900.x, _e7900.y) * _e7110)) + (vec3<f32>(_e7902.x, _e7902.y, _e7904.x) * _e7112)) + (vec3<f32>(_e7904.y, _e7906.x, _e7906.y) * _e7114)) + (vec3<f32>(_e7908.x, _e7908.y, _e7910.x) * _e7118)) + (vec3<f32>(_e7910.y, _e7912.x, _e7912.y) * _e7119)) + (vec3<f32>(_e7914.x, _e7914.y, unpack2x16float(_e7888.y).x) * _e7123)) * _e7874);
                    let _e7977 = min((_e7105 + vec3<i32>(0i, 1i, 1i)), _e7124);
                    let _e7986 = (_e7075 + ((_e7977.x + (_e7101.x * (_e7977.y + (_e7101.y * _e7977.z)))) * 4i));
                    let _e7993 = ((((((vec3<f32>(_e7977) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7064) * _e7038) * 2f) - _e7038) - _e7037);
                    let _e7999 = (dot((_e7993 * inverseSqrt(max(dot(_e7993, _e7993), 0.0000000001f))), _e7079) + 1f);
                    let _e8005 = (_e7986 + 3i);
                    let _e8009 = global_3.member[_e8005][1u];
                    let _e8014 = (((_e7437 * _e7107.z) * ((0.25f * (_e7999 * _e7999)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8009).y > 0.5f)));
                    let _e8017 = global_3.member[_e7986];
                    let _e8021 = global_3.member[(_e7986 + 1i)];
                    let _e8025 = global_3.member[(_e7986 + 2i)];
                    let _e8028 = global_3.member[_e8005];
                    let _e8030 = unpack2x16float(_e8017.x);
                    let _e8032 = unpack2x16float(_e8017.y);
                    let _e8034 = unpack2x16float(_e8017.z);
                    let _e8036 = unpack2x16float(_e8017.w);
                    let _e8038 = unpack2x16float(_e8021.x);
                    let _e8040 = unpack2x16float(_e8021.y);
                    let _e8042 = unpack2x16float(_e8021.z);
                    let _e8044 = unpack2x16float(_e8021.w);
                    let _e8046 = unpack2x16float(_e8025.x);
                    let _e8048 = unpack2x16float(_e8025.y);
                    let _e8050 = unpack2x16float(_e8025.z);
                    let _e8052 = unpack2x16float(_e8025.w);
                    let _e8054 = unpack2x16float(_e8028.x);
                    let _e8110 = ((((((((((vec3<f32>(_e8030.x, _e8030.y, _e8032.x) * 0.282095f) + (vec3<f32>(_e8032.y, _e8034.x, _e8034.y) * _e7108)) + (vec3<f32>(_e8036.x, _e8036.y, _e8038.x) * _e7109)) + (vec3<f32>(_e8038.y, _e8040.x, _e8040.y) * _e7110)) + (vec3<f32>(_e8042.x, _e8042.y, _e8044.x) * _e7112)) + (vec3<f32>(_e8044.y, _e8046.x, _e8046.y) * _e7114)) + (vec3<f32>(_e8048.x, _e8048.y, _e8050.x) * _e7118)) + (vec3<f32>(_e8050.y, _e8052.x, _e8052.y) * _e7119)) + (vec3<f32>(_e8054.x, _e8054.y, unpack2x16float(_e8028.y).x) * _e7123)) * _e8014);
                    let _e8117 = min((_e7105 + vec3<i32>(1i, 1i, 1i)), _e7124);
                    let _e8126 = (_e7075 + ((_e8117.x + (_e7101.x * (_e8117.y + (_e7101.y * _e8117.z)))) * 4i));
                    let _e8133 = ((((((vec3<f32>(_e8117) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7064) * _e7038) * 2f) - _e7038) - _e7037);
                    let _e8139 = (dot((_e8133 * inverseSqrt(max(dot(_e8133, _e8133), 0.0000000001f))), _e7079) + 1f);
                    let _e8145 = (_e8126 + 3i);
                    let _e8149 = global_3.member[_e8145][1u];
                    let _e8154 = (((_e7578 * _e7107.z) * ((0.25f * (_e8139 * _e8139)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8149).y > 0.5f)));
                    let _e8157 = global_3.member[_e8126];
                    let _e8161 = global_3.member[(_e8126 + 1i)];
                    let _e8165 = global_3.member[(_e8126 + 2i)];
                    let _e8168 = global_3.member[_e8145];
                    let _e8170 = unpack2x16float(_e8157.x);
                    let _e8172 = unpack2x16float(_e8157.y);
                    let _e8174 = unpack2x16float(_e8157.z);
                    let _e8176 = unpack2x16float(_e8157.w);
                    let _e8178 = unpack2x16float(_e8161.x);
                    let _e8180 = unpack2x16float(_e8161.y);
                    let _e8182 = unpack2x16float(_e8161.z);
                    let _e8184 = unpack2x16float(_e8161.w);
                    let _e8186 = unpack2x16float(_e8165.x);
                    let _e8188 = unpack2x16float(_e8165.y);
                    let _e8190 = unpack2x16float(_e8165.z);
                    let _e8192 = unpack2x16float(_e8165.w);
                    let _e8194 = unpack2x16float(_e8168.x);
                    let _e8250 = ((((((((((vec3<f32>(_e8170.x, _e8170.y, _e8172.x) * 0.282095f) + (vec3<f32>(_e8172.y, _e8174.x, _e8174.y) * _e7108)) + (vec3<f32>(_e8176.x, _e8176.y, _e8178.x) * _e7109)) + (vec3<f32>(_e8178.y, _e8180.x, _e8180.y) * _e7110)) + (vec3<f32>(_e8182.x, _e8182.y, _e8184.x) * _e7112)) + (vec3<f32>(_e8184.y, _e8186.x, _e8186.y) * _e7114)) + (vec3<f32>(_e8188.x, _e8188.y, _e8190.x) * _e7118)) + (vec3<f32>(_e8190.y, _e8192.x, _e8192.y) * _e7119)) + (vec3<f32>(_e8194.x, _e8194.y, unpack2x16float(_e8168.y).x) * _e7123)) * _e8154);
                    let _e8255 = (((((((vec4<f32>(_e7265.x, _e7265.y, _e7265.z, _e7169) + vec4<f32>(_e7406.x, _e7406.y, _e7406.z, _e7310)) + vec4<f32>(_e7548.x, _e7548.y, _e7548.z, _e7452)) + vec4<f32>(_e7689.x, _e7689.y, _e7689.z, _e7593)) + vec4<f32>(_e7830.x, _e7830.y, _e7830.z, _e7734)) + vec4<f32>(_e7970.x, _e7970.y, _e7970.z, _e7874)) + vec4<f32>(_e8110.x, _e8110.y, _e8110.z, _e8014)) + vec4<f32>(_e8250.x, _e8250.y, _e8250.z, _e8154));
                    phi_24518_ = _e7000;
                    if (_e8255.w > 0.00001f) {
                        phi_24518_ = mix(_e7000, ((max(_e8255.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8255.w)) * _e7069.z), vec3(_e7057));
                    }
                    let _e8267 = phi_24518_;
                    phi_24517_ = _e8267;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8269 = phi_24517_;
                    phi_24314_ = _e8269;
                    phi_24313_ = (_e7002 + 1i);
                }
            }
            let _e8578 = local_67;
            phi_24315_ = _e8578;
        }
        let _e8272 = phi_24315_;
        phi_24346_ = (_e8272 * _e1794);
    }
    let _e8275 = phi_24346_;
    let _e8278 = global.member_33[3u];
    phi_24347_ = _e8275;
    if (_e8278 > 0.5f) {
        phi_24347_ = (_e8275 / (vec3<f32>(1f, 1f, 1f) + _e8275));
    }
    let _e8283 = phi_24347_;
    global_33 = vec4<f32>(_e8283.x, _e8283.y, _e8283.z, (((_e460 * _e463) * _e450.w) * _e471));
    let _e8288 = global_35;
    let _e8289 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8289.w <= 0f) {
                phi_24348_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_24348_ = (((_e8289.xy / vec2(_e8289.w)) - (_e8288.xy / vec2(_e8288.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8303 = phi_24348_;
    global_34 = _e8303;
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

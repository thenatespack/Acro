// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 814a983796dfa4cd
// glsl-fnv1a64: 72efd934e73050e1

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

struct type_39 {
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
var<private> global_3: vec4<f32>;
@group(2) @binding(14) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(15) 
var global_6: texture_2d<f32>;
@group(2) @binding(23) 
var global_7: sampler;
@group(2) @binding(2) 
var<uniform> global_8: type_39;
var<private> global_9: vec3<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: vec3<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
@group(2) @binding(11) 
var global_15: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_16: type_45;
var<private> global_17: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_18: type_45;
@group(2) @binding(5) 
var<uniform> global_19: type_45;
@group(2) @binding(6) 
var<uniform> global_20: type_49;
@group(2) @binding(7) 
var<uniform> global_21: type_49;
@group(2) @binding(12) 
var global_22: texture_2d<f32>;
var<private> global_23: vec2<f32>;
@group(2) @binding(9) 
var global_24: texture_2d<f32>;
var<private> global_25: vec4<f32>;
var<private> global_26: vec4<f32>;
var<private> global_27: bool;
var<private> global_28: vec4<f32>;
@group(2) @binding(10) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
@group(2) @binding(13) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
var<private> global_33: vec2<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec4<f32>;

fn function_() {
    var local: array<vec2<f32>, 3>;
    var local_1: array<vec2<f32>, 3>;
    var local_2: array<vec2<f32>, 3>;
    var local_3: array<vec2<f32>, 3>;
    var local_4: array<vec3<f32>, 6>;
    var local_5: array<vec3<f32>, 6>;
    var local_6: array<vec4<i32>, 6>;
    var local_7: array<vec4<i32>, 6>;
    var local_8: array<f32, 9>;
    var local_9: array<vec2<f32>, 3>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec2<f32>, 3>;
    var local_12: array<vec2<f32>, 3>;
    var local_13: array<vec3<f32>, 6>;
    var local_14: array<vec3<f32>, 6>;
    var local_15: array<f32, 9>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec2<f32>, 3>;
    var local_18: array<vec2<f32>, 3>;
    var local_19: array<vec2<f32>, 3>;
    var local_20: array<vec3<f32>, 4>;
    var local_21: array<vec3<f32>, 4>;
    var phi_10811_: vec2<f32>;
    var phi_10812_: vec2<f32>;
    var phi_10813_: vec2<f32>;
    var phi_10814_: vec2<f32>;
    var phi_10815_: vec2<f32>;
    var phi_10816_: vec2<f32>;
    var phi_10817_: vec2<f32>;
    var phi_10818_: vec2<f32>;
    var phi_10819_: vec2<f32>;
    var phi_10820_: vec4<f32>;
    var phi_10821_: vec4<f32>;
    var phi_10822_: vec4<f32>;
    var phi_10993_: vec4<f32>;
    var phi_10971_: vec2<f32>;
    var phi_10944_: vec4<f32>;
    var phi_10924_: vec2<f32>;
    var phi_10899_: vec4<f32>;
    var phi_10880_: vec2<f32>;
    var phi_10861_: vec3<f32>;
    var phi_10841_: vec3<f32>;
    var phi_10823_: vec4<f32>;
    var phi_10826_: vec3<f32>;
    var phi_10824_: f32;
    var local_22: vec3<f32>;
    var phi_11710_: vec2<f32>;
    var phi_11645_: f32;
    var phi_11136_: vec3<f32>;
    var phi_10829_: vec3<f32>;
    var phi_10856_: vec3<f32>;
    var phi_11537_: vec4<f32>;
    var phi_10838_: vec3<f32>;
    var phi_10830_: vec3<f32>;
    var phi_10911_: vec2<f32>;
    var phi_10912_: vec3<f32>;
    var phi_10962_: vec3<f32>;
    var phi_10955_: vec2<f32>;
    var phi_10956_: vec3<f32>;
    var phi_11011_: vec3<f32>;
    var phi_11004_: vec2<f32>;
    var phi_11005_: vec3<f32>;
    var phi_11012_: vec3<f32>;
    var phi_10832_: vec2<f32>;
    var phi_10833_: vec3<f32>;
    var phi_11018_: vec3<f32>;
    var phi_11017_: vec3<f32>;
    var phi_11016_: vec3<f32>;
    var phi_11013_: f32;
    var phi_3284_: bool;
    var phi_11787_: vec3<f32>;
    var phi_11019_: i32;
    var phi_5777_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11021_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_5967_: bool;
    var phi_5974_: bool;
    var phi_5981_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11038_: vec2<f32>;
    var phi_11036_: f32;
    var phi_11035_: f32;
    var phi_11034_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11026_: f32;
    var phi_11023_: i32;
    var phi_11032_: f32;
    var phi_11029_: i32;
    var local_33: f32;
    var phi_11033_: f32;
    var phi_11037_: f32;
    var phi_11039_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11050_: f32;
    var phi_6446_: bool;
    var phi_6453_: bool;
    var phi_6460_: bool;
    var local_38: f32;
    var phi_11068_: vec2<f32>;
    var phi_11066_: f32;
    var phi_11065_: f32;
    var phi_11064_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11056_: f32;
    var phi_11053_: i32;
    var phi_11062_: f32;
    var phi_11059_: i32;
    var local_41: f32;
    var phi_11063_: f32;
    var phi_11067_: f32;
    var phi_11069_: f32;
    var phi_11095_: f32;
    var phi_11092_: vec3<f32>;
    var phi_11094_: f32;
    var phi_11091_: vec3<f32>;
    var phi_11097_: vec3<f32>;
    var phi_11096_: f32;
    var phi_11840_: f32;
    var phi_11768_: vec3<f32>;
    var phi_11395_: vec4<f32>;
    var phi_11481_: vec4<f32>;
    var phi_11482_: vec4<f32>;
    var phi_11483_: vec4<f32>;
    var phi_11484_: f32;
    var phi_11509_: vec4<f32>;
    var phi_11521_: vec4<f32>;
    var phi_11522_: vec4<f32>;
    var phi_11523_: vec4<f32>;
    var phi_11582_: f32;
    var phi_11942_: f32;
    var phi_12121_: vec3<f32>;
    var phi_12120_: i32;
    var local_42: vec3<f32>;
    var phi_12122_: vec3<f32>;
    var phi_12132_: vec3<f32>;
    var phi_12129_: u32;
    var phi_7369_: bool;
    var phi_7376_: bool;
    var phi_7383_: bool;
    var phi_7390_: bool;
    var phi_12332_: vec2<f32>;
    var phi_12330_: f32;
    var phi_12329_: f32;
    var phi_12328_: i32;
    var local_43: f32;
    var local_44: f32;
    var phi_12320_: f32;
    var phi_12317_: i32;
    var phi_12326_: f32;
    var phi_12323_: i32;
    var local_45: f32;
    var phi_12327_: f32;
    var phi_12331_: f32;
    var phi_7462_: bool;
    var phi_12300_: i32;
    var phi_12299_: i32;
    var phi_12297_: f32;
    var phi_12316_: vec2<f32>;
    var phi_12314_: f32;
    var phi_12313_: f32;
    var phi_12312_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_12304_: f32;
    var phi_12301_: i32;
    var phi_12310_: f32;
    var phi_12307_: i32;
    var local_48: f32;
    var phi_12311_: f32;
    var phi_12315_: f32;
    var phi_12333_: f32;
    var phi_12399_: vec3<f32>;
    var phi_12131_: vec3<f32>;
    var phi_11612_: vec4<f32>;
    var phi_11626_: vec4<f32>;
    var phi_11627_: vec4<f32>;
    var phi_11628_: vec4<f32>;
    var phi_11777_: f32;
    var phi_11759_: f32;
    var phi_11825_: vec3<f32>;
    var phi_11824_: vec3<f32>;
    var phi_11829_: f32;
    var phi_11828_: f32;
    var phi_11956_: vec3<f32>;
    var phi_11860_: vec3<f32>;
    var phi_11859_: i32;
    var local_49: vec3<f32>;
    var phi_11863_: i32;
    var phi_11864_: i32;
    var phi_11870_: i32;
    var phi_11871_: i32;
    var phi_11914_: vec3<f32>;
    var phi_11902_: vec2<f32>;
    var phi_11878_: vec3<f32>;
    var phi_3804_: bool;
    var phi_11898_: f32;
    var phi_11897_: vec3<f32>;
    var phi_11896_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_11899_: vec3<f32>;
    var phi_11923_: vec3<f32>;
    var phi_12078_: vec3<f32>;
    var phi_11959_: u32;
    var phi_9404_: bool;
    var phi_9411_: bool;
    var phi_9418_: bool;
    var phi_9425_: bool;
    var phi_11995_: vec2<f32>;
    var phi_11993_: f32;
    var phi_11992_: f32;
    var phi_11991_: i32;
    var local_52: f32;
    var local_53: f32;
    var phi_11983_: f32;
    var phi_11980_: i32;
    var phi_11989_: f32;
    var phi_11986_: i32;
    var local_54: f32;
    var phi_11990_: f32;
    var phi_11994_: f32;
    var phi_9497_: bool;
    var phi_11963_: i32;
    var phi_11962_: i32;
    var phi_11960_: f32;
    var phi_11979_: vec2<f32>;
    var phi_11977_: f32;
    var phi_11976_: f32;
    var phi_11975_: i32;
    var local_55: f32;
    var local_56: f32;
    var phi_11967_: f32;
    var phi_11964_: i32;
    var phi_11973_: f32;
    var phi_11970_: i32;
    var local_57: f32;
    var phi_11974_: f32;
    var phi_11978_: f32;
    var phi_11996_: f32;
    var phi_12076_: vec3<f32>;
    var phi_12133_: vec3<f32>;
    var phi_12130_: vec3<f32>;
    var phi_12176_: f32;
    var phi_12179_: f32;
    var phi_12180_: vec3<f32>;
    var phi_12296_: vec2<f32>;
    var local_58: vec2<f32>;
    var local_59: f32;
    var local_60: f32;
    var local_61: vec3<f32>;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: vec3<f32>;
    var local_66: f32;
    var local_67: f32;
    var local_68: vec3<f32>;

    let _e248 = global_8.member_2;
    let _e250 = global_23;
    let _e254 = global_8.member_2[2u];
    let _e257 = global_8.member_3;
    let _e262 = global_8.member_3[2u];
    let _e264 = vec2<f32>((dot(_e248.xy, _e250) + _e254), (dot(_e257.xy, _e250) + _e262));
    let _e267 = global_8.member_7[0u];
    let _e268 = (_e267 > 0f);
    if _e268 {
        let _e271 = global_8.member_7[1u];
        let _e272 = global_12;
        let _e273 = global_13;
        let _e274 = global_14;
        let _e277 = global_9;
        let _e280 = normalize((transpose(mat3x3<f32>(_e272, _e273, _e274)) * normalize(_e277)));
        let _e283 = max((abs(_e280) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e284 = (_e283 * _e283);
        let _e292 = (_e284 / vec3(max(((_e284.x + _e284.y) + _e284.z), 0.00000001f)));
        let _e293 = global_11;
        let _e294 = (_e293 * _e267);
        let _e295 = dpdx(_e293);
        let _e296 = (_e295 * _e267);
        let _e297 = dpdy(_e293);
        let _e298 = (_e297 * _e267);
        let _e300 = global_8.member_7;
        let _e301 = _e300.zw;
        let _e304 = ((_e271 > 0.5f) && (_e271 < 1.5f));
        if _e304 {
            phi_10811_ = _e294.yz;
        } else {
            phi_10811_ = vec2<f32>(_e294.z, -(_e294.y));
        }
        let _e311 = phi_10811_;
        let _e312 = (_e311 + _e301);
        let _e313 = (_e271 > 1.5f);
        if _e313 {
            phi_10812_ = _e294.zx;
        } else {
            phi_10812_ = _e294.xz;
        }
        let _e317 = phi_10812_;
        let _e318 = (_e317 + _e301);
        if _e304 {
            phi_10813_ = _e294.yx;
        } else {
            phi_10813_ = vec2<f32>(_e294.x, -(_e294.y));
        }
        let _e325 = phi_10813_;
        let _e326 = (_e325 + _e301);
        if _e304 {
            phi_10814_ = _e296.yz;
        } else {
            phi_10814_ = vec2<f32>(_e296.z, -(_e296.y));
        }
        let _e333 = phi_10814_;
        if _e304 {
            phi_10815_ = _e298.yz;
        } else {
            phi_10815_ = vec2<f32>(_e298.z, -(_e298.y));
        }
        let _e340 = phi_10815_;
        let _e345 = vec4<f32>(_e333.x, _e333.y, _e340.x, _e340.y);
        if _e313 {
            phi_10816_ = _e296.zx;
        } else {
            phi_10816_ = _e296.xz;
        }
        let _e349 = phi_10816_;
        if _e313 {
            phi_10817_ = _e298.zx;
        } else {
            phi_10817_ = _e298.xz;
        }
        let _e353 = phi_10817_;
        let _e358 = vec4<f32>(_e349.x, _e349.y, _e353.x, _e353.y);
        if _e304 {
            phi_10818_ = _e296.yx;
        } else {
            phi_10818_ = vec2<f32>(_e296.x, -(_e296.y));
        }
        let _e365 = phi_10818_;
        if _e304 {
            phi_10819_ = _e298.yx;
        } else {
            phi_10819_ = vec2<f32>(_e298.x, -(_e298.y));
        }
        let _e372 = phi_10819_;
        let _e377 = vec4<f32>(_e365.x, _e365.y, _e372.x, _e372.y);
        phi_10820_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e292.x > 0f) {
            let _e382 = textureSampleGrad(global_24, global_5, _e312, _e345.xy, _e345.zw);
            phi_10820_ = (_e382 * _e292.x);
        }
        let _e385 = phi_10820_;
        phi_10821_ = _e385;
        if (_e292.y > 0f) {
            let _e390 = textureSampleGrad(global_24, global_5, _e318, _e358.xy, _e358.zw);
            phi_10821_ = (_e385 + (_e390 * _e292.y));
        }
        let _e394 = phi_10821_;
        phi_10822_ = _e394;
        if (_e292.z > 0f) {
            let _e399 = textureSampleGrad(global_24, global_5, _e326, _e377.xy, _e377.zw);
            phi_10822_ = (_e394 + (_e399 * _e292.z));
        }
        let _e403 = phi_10822_;
        phi_10993_ = _e377;
        phi_10971_ = _e326;
        phi_10944_ = _e358;
        phi_10924_ = _e318;
        phi_10899_ = _e345;
        phi_10880_ = _e312;
        phi_10861_ = _e292;
        phi_10841_ = _e280;
        phi_10823_ = _e403;
    } else {
        let _e404 = textureSample(global_24, global_5, _e264);
        phi_10993_ = vec4<f32>();
        phi_10971_ = vec2<f32>();
        phi_10944_ = vec4<f32>();
        phi_10924_ = vec2<f32>();
        phi_10899_ = vec4<f32>();
        phi_10880_ = vec2<f32>();
        phi_10861_ = vec3<f32>();
        phi_10841_ = vec3<f32>();
        phi_10823_ = _e404;
    }
    let _e406 = phi_10993_;
    let _e408 = phi_10971_;
    let _e410 = phi_10944_;
    let _e412 = phi_10924_;
    let _e414 = phi_10899_;
    let _e416 = phi_10880_;
    let _e418 = phi_10861_;
    let _e420 = phi_10841_;
    let _e422 = phi_10823_;
    let _e423 = global_25;
    let _e424 = _e423.xyz;
    let _e426 = global_8.member;
    let _e429 = _e422.xyz;
    let _e433 = global_8.member[3u];
    let _e438 = global_8.member_6[0u];
    if ((_e433 * _e422.w) < _e438) {
        discard;
    }
    let _e441 = global_25[3u];
    let _e442 = global_26;
    let _e444 = (((_e424 * _e426.xyz) * _e429) * _e442.xyz);
    let _e446 = global_26[3u];
    let _e450 = global_8.member_1[0u];
    phi_10826_ = _e444;
    if (_e450 > 0.5f) {
        let _e452 = global_17;
        let _e455 = floor((_e452.xz * vec2<f32>(0.5f, 0.5f)));
        let _e459 = abs((_e455.x + _e455.y));
        phi_10826_ = (_e444 * select(0.75f, 1f, ((_e459 - (floor((_e459 / 2f)) * 2f)) < 0.5f)));
    }
    let _e468 = phi_10826_;
    let _e471 = global_8.member_3[3u];
    phi_11710_ = vec2<f32>(0f, 0f);
    phi_11645_ = 0f;
    phi_11136_ = _e468;
    if (_e471 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e476 = global_8.member_2[3u];
                let _e478 = vec4<f32>(_e476, _e471, 0f, 0f).xyy;
                let _e480 = floor((_e478 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e482 = (_e478 - (_e480 * 65536f));
                let _e484 = floor((_e482 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e486 = (_e482 - (_e484 * 256f));
                let _e498 = (_e480.y - 128f);
                let _e505 = (floor((_e498 * 0.03125f)) * 0.33333334f);
                let _e509 = global_9;
                let _e510 = normalize(_e509);
                let _e511 = global_10;
                let _e512 = _e511.xyz;
                let _e513 = dot(_e510, _e512);
                let _e519 = ((_e513 / max(length((_e512 - (_e510 * _e513))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e486.x, _e484.x, _e480.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_58 = (vec2<f32>(_e486.y, _e484.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e519) < -2f) {
                    phi_10824_ = 0f;
                    break;
                }
                let _e522 = global_11;
                let _e523 = (_e522 * (4f * exp2(((_e498 - (floor((_e498 / 32f)) * 32f)) * 0.33333334f))));
                let _e524 = floor(_e523);
                let _e525 = (_e523 - _e524);
                let _e529 = ((_e525 * _e525) * (vec3<f32>(3f, 3f, 3f) - (_e525 * 2f)));
                let _e531 = bitcast<vec3<u32>>(vec3<i32>(_e524));
                let _e540 = ((((_e531.x * 1597334677u) ^ (_e531.y * 3812015801u)) ^ (_e531.z * 2798796415u)) * 1597334677u);
                let _e549 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(1f, 0f, 0f))));
                let _e558 = ((((_e549.x * 1597334677u) ^ (_e549.y * 3812015801u)) ^ (_e549.z * 2798796415u)) * 1597334677u);
                let _e569 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(0f, 1f, 0f))));
                let _e578 = ((((_e569.x * 1597334677u) ^ (_e569.y * 3812015801u)) ^ (_e569.z * 2798796415u)) * 1597334677u);
                let _e587 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(1f, 1f, 0f))));
                let _e596 = ((((_e587.x * 1597334677u) ^ (_e587.y * 3812015801u)) ^ (_e587.z * 2798796415u)) * 1597334677u);
                let _e608 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(0f, 0f, 1f))));
                let _e617 = ((((_e608.x * 1597334677u) ^ (_e608.y * 3812015801u)) ^ (_e608.z * 2798796415u)) * 1597334677u);
                let _e626 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(1f, 0f, 1f))));
                let _e635 = ((((_e626.x * 1597334677u) ^ (_e626.y * 3812015801u)) ^ (_e626.z * 2798796415u)) * 1597334677u);
                let _e645 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(0f, 1f, 1f))));
                let _e654 = ((((_e645.x * 1597334677u) ^ (_e645.y * 3812015801u)) ^ (_e645.z * 2798796415u)) * 1597334677u);
                let _e663 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(1f, 1f, 1f))));
                let _e672 = ((((_e663.x * 1597334677u) ^ (_e663.y * 3812015801u)) ^ (_e663.z * 2798796415u)) * 1597334677u);
                let _e685 = ((_e523 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e686 = floor(_e685);
                let _e687 = (_e685 - _e686);
                let _e691 = ((_e687 * _e687) * (vec3<f32>(3f, 3f, 3f) - (_e687 * 2f)));
                let _e693 = bitcast<vec3<u32>>(vec3<i32>(_e686));
                let _e702 = ((((_e693.x * 1597334677u) ^ (_e693.y * 3812015801u)) ^ (_e693.z * 2798796415u)) * 1597334677u);
                let _e711 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 0f, 0f))));
                let _e720 = ((((_e711.x * 1597334677u) ^ (_e711.y * 3812015801u)) ^ (_e711.z * 2798796415u)) * 1597334677u);
                let _e731 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(0f, 1f, 0f))));
                let _e740 = ((((_e731.x * 1597334677u) ^ (_e731.y * 3812015801u)) ^ (_e731.z * 2798796415u)) * 1597334677u);
                let _e749 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 1f, 0f))));
                let _e758 = ((((_e749.x * 1597334677u) ^ (_e749.y * 3812015801u)) ^ (_e749.z * 2798796415u)) * 1597334677u);
                let _e770 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(0f, 0f, 1f))));
                let _e779 = ((((_e770.x * 1597334677u) ^ (_e770.y * 3812015801u)) ^ (_e770.z * 2798796415u)) * 1597334677u);
                let _e788 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 0f, 1f))));
                let _e797 = ((((_e788.x * 1597334677u) ^ (_e788.y * 3812015801u)) ^ (_e788.z * 2798796415u)) * 1597334677u);
                let _e807 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(0f, 1f, 1f))));
                let _e816 = ((((_e807.x * 1597334677u) ^ (_e807.y * 3812015801u)) ^ (_e807.z * 2798796415u)) * 1597334677u);
                let _e825 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 1f, 1f))));
                let _e834 = ((((_e825.x * 1597334677u) ^ (_e825.y * 3812015801u)) ^ (_e825.z * 2798796415u)) * 1597334677u);
                let _e847 = mix(0.45f, 0.05f, _e505);
                phi_10824_ = smoothstep(-(_e847), _e847, ((_e519 + -24.45f) + ((((mix(mix(mix((f32(((_e540 ^ (_e540 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e558 ^ (_e558 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), mix((f32(((_e578 ^ (_e578 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e596 ^ (_e596 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), _e529.y), mix(mix((f32(((_e617 ^ (_e617 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e635 ^ (_e635 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), mix((f32(((_e654 ^ (_e654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e672 ^ (_e672 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), _e529.y), _e529.z) * 0.65f) + (mix(mix(mix((f32(((_e702 ^ (_e702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e720 ^ (_e720 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), mix((f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e758 ^ (_e758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), _e691.y), mix(mix((f32(((_e779 ^ (_e779 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e797 ^ (_e797 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), mix((f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e834 ^ (_e834 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), _e691.y), _e691.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e505))));
                break;
            }
        }
        let _e856 = phi_10824_;
        let _e858 = local_22;
        let _e4087 = local_58;
        phi_11710_ = _e4087;
        phi_11645_ = _e856;
        phi_11136_ = mix(_e468, ((_e424 * _e858) * mix(vec3<f32>(1f, 1f, 1f), (_e429 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e856));
    }
    let _e866 = phi_11710_;
    let _e868 = phi_11645_;
    let _e870 = phi_11136_;
    let _e871 = global_9;
    let _e872 = normalize(_e871);
    let _e875 = global_8.member_6[3u];
    let _e876 = (_e875 < -0.5f);
    phi_11537_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_10838_ = _e420;
    phi_10830_ = _e872;
    if _e876 {
        let _e877 = textureSample(global_22, global_5, _e250);
        let _e878 = global_10;
        let _e879 = _e878.xyz;
        let _e882 = (_e879 - (_e872 * dot(_e872, _e879)));
        phi_10829_ = _e872;
        if (dot(_e882, _e882) > 0.000000000001f) {
            let _e885 = normalize(_e882);
            let _e888 = global_10[3u];
            phi_10829_ = normalize((((_e885 * ((_e877.x * 2f) - 1f)) + ((cross(_e872, _e885) * select(1f, -1f, (_e888 < 0f))) * ((_e877.y * 2f) - 1f))) + (_e872 * ((_e877.z * 2f) - 1f))));
        }
        let _e908 = phi_10829_;
        phi_10856_ = _e420;
        if _e268 {
            let _e909 = global_12;
            let _e910 = global_13;
            let _e911 = global_14;
            phi_10856_ = normalize((transpose(mat3x3<f32>(_e909, _e910, _e911)) * _e908));
        }
        let _e917 = phi_10856_;
        phi_11537_ = _e877;
        phi_10838_ = _e917;
        phi_10830_ = _e908;
    }
    let _e919 = phi_11537_;
    let _e921 = phi_10838_;
    let _e923 = phi_10830_;
    let _e926 = global_8.member_6[1u];
    let _e927 = (_e926 > 0.5f);
    if (_e927 && _e268) {
        let _e931 = global_8.member_7[1u];
        let _e934 = ((_e931 > 0.5f) && (_e931 < 1.5f));
        let _e936 = sign((_e921 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_10962_ = vec3<f32>(0f, 0f, 0f);
        if (_e418.x > 0f) {
            let _e939 = vec3(_e934);
            let _e940 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e939);
            let _e941 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e939);
            let _e943 = vec3<f32>(_e936.x, 0f, 0f);
            let _e946 = textureSampleGrad(global_15, global_5, _e416, _e414.xy, _e414.zw);
            let _e949 = global_8.member_6[2u];
            if (_e949 > 0.5f) {
                if (_e949 > 1.5f) {
                    phi_10911_ = _e946.xw;
                } else {
                    phi_10911_ = _e946.xy;
                }
                let _e955 = phi_10911_;
                let _e957 = ((_e955 * 2f) - vec2<f32>(1f, 1f));
                phi_10912_ = vec3<f32>(_e957.x, _e957.y, sqrt(clamp((1f - dot(_e957, _e957)), 0f, 1f)));
            } else {
                phi_10912_ = ((_e946.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e969 = phi_10912_;
            let _e972 = global_8.member_4[2u];
            let _e974 = (_e969.xy * _e972);
            let _e979 = vec3<f32>(_e974.x, _e969.y, _e969.z);
            let _e989 = (vec3<f32>(dot(_e921, _e940), dot(_e921, _e941), dot(_e921, _e943)) + vec3<f32>(0f, 0f, 1f));
            let _e990 = (vec3<f32>(_e979.x, _e974.y, _e979.z) * vec3<f32>(-1f, -1f, 1f));
            let _e996 = (((_e989 * dot(_e989, _e990)) / vec3(_e989.z)) - _e990);
            phi_10962_ = ((((_e940 * _e996.x) + (_e941 * _e996.y)) + (_e943 * _e996.z)) * _e418.x);
        }
        let _e1007 = phi_10962_;
        phi_11011_ = _e1007;
        if (_e418.y > 0f) {
            let _e1011 = vec3((_e931 > 1.5f));
            let _e1012 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1011);
            let _e1013 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1011);
            let _e1015 = vec3<f32>(0f, _e936.y, 0f);
            let _e1018 = textureSampleGrad(global_15, global_5, _e412, _e410.xy, _e410.zw);
            let _e1021 = global_8.member_6[2u];
            if (_e1021 > 0.5f) {
                if (_e1021 > 1.5f) {
                    phi_10955_ = _e1018.xw;
                } else {
                    phi_10955_ = _e1018.xy;
                }
                let _e1027 = phi_10955_;
                let _e1029 = ((_e1027 * 2f) - vec2<f32>(1f, 1f));
                phi_10956_ = vec3<f32>(_e1029.x, _e1029.y, sqrt(clamp((1f - dot(_e1029, _e1029)), 0f, 1f)));
            } else {
                phi_10956_ = ((_e1018.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1041 = phi_10956_;
            let _e1044 = global_8.member_4[2u];
            let _e1046 = (_e1041.xy * _e1044);
            let _e1051 = vec3<f32>(_e1046.x, _e1041.y, _e1041.z);
            let _e1061 = (vec3<f32>(dot(_e921, _e1012), dot(_e921, _e1013), dot(_e921, _e1015)) + vec3<f32>(0f, 0f, 1f));
            let _e1062 = (vec3<f32>(_e1051.x, _e1046.y, _e1051.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1068 = (((_e1061 * dot(_e1061, _e1062)) / vec3(_e1061.z)) - _e1062);
            phi_11011_ = (_e1007 + ((((_e1012 * _e1068.x) + (_e1013 * _e1068.y)) + (_e1015 * _e1068.z)) * _e418.y));
        }
        let _e1080 = phi_11011_;
        phi_11012_ = _e1080;
        if (_e418.z > 0f) {
            let _e1083 = vec3(_e934);
            let _e1084 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1083);
            let _e1085 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1083);
            let _e1087 = vec3<f32>(0f, 0f, _e936.z);
            let _e1090 = textureSampleGrad(global_15, global_5, _e408, _e406.xy, _e406.zw);
            let _e1093 = global_8.member_6[2u];
            if (_e1093 > 0.5f) {
                if (_e1093 > 1.5f) {
                    phi_11004_ = _e1090.xw;
                } else {
                    phi_11004_ = _e1090.xy;
                }
                let _e1099 = phi_11004_;
                let _e1101 = ((_e1099 * 2f) - vec2<f32>(1f, 1f));
                phi_11005_ = vec3<f32>(_e1101.x, _e1101.y, sqrt(clamp((1f - dot(_e1101, _e1101)), 0f, 1f)));
            } else {
                phi_11005_ = ((_e1090.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1113 = phi_11005_;
            let _e1116 = global_8.member_4[2u];
            let _e1118 = (_e1113.xy * _e1116);
            let _e1123 = vec3<f32>(_e1118.x, _e1113.y, _e1113.z);
            let _e1133 = (vec3<f32>(dot(_e921, _e1084), dot(_e921, _e1085), dot(_e921, _e1087)) + vec3<f32>(0f, 0f, 1f));
            let _e1134 = (vec3<f32>(_e1123.x, _e1118.y, _e1123.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1140 = (((_e1133 * dot(_e1133, _e1134)) / vec3(_e1133.z)) - _e1134);
            phi_11012_ = (_e1080 + ((((_e1084 * _e1140.x) + (_e1085 * _e1140.y)) + (_e1087 * _e1140.z)) * _e418.z));
        }
        let _e1152 = phi_11012_;
        let _e1153 = global_12;
        let _e1154 = global_13;
        let _e1155 = global_14;
        let _e1158 = cross(_e1153, _e1154);
        phi_11016_ = normalize(((mat3x3<f32>(cross(_e1154, _e1155), cross(_e1155, _e1153), _e1158) * _e1152) * select(1f, -1f, (dot(_e1158, _e1155) < 0f))));
    } else {
        phi_11017_ = _e923;
        if _e927 {
            let _e1166 = global_10;
            let _e1167 = _e1166.xyz;
            let _e1170 = (_e1167 - (_e923 * dot(_e923, _e1167)));
            phi_11018_ = _e923;
            if (dot(_e1170, _e1170) > 0.000000000001f) {
                let _e1173 = normalize(_e1170);
                let _e1176 = global_10[3u];
                let _e1180 = textureSample(global_15, global_5, _e264);
                let _e1183 = global_8.member_6[2u];
                if (_e1183 > 0.5f) {
                    if (_e1183 > 1.5f) {
                        phi_10832_ = _e1180.xw;
                    } else {
                        phi_10832_ = _e1180.xy;
                    }
                    let _e1189 = phi_10832_;
                    let _e1191 = ((_e1189 * 2f) - vec2<f32>(1f, 1f));
                    phi_10833_ = vec3<f32>(_e1191.x, _e1191.y, sqrt(clamp((1f - dot(_e1191, _e1191)), 0f, 1f)));
                } else {
                    phi_10833_ = ((_e1180.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1203 = phi_10833_;
                let _e1206 = global_8.member_4[2u];
                let _e1208 = (_e1203.xy * _e1206);
                phi_11018_ = normalize((((_e1173 * _e1208.x) + ((cross(_e923, _e1173) * select(1f, -1f, (_e1176 < 0f))) * _e1208.y)) + (_e923 * _e1203.z)));
            }
            let _e1219 = phi_11018_;
            phi_11017_ = _e1219;
        }
        let _e1221 = phi_11017_;
        phi_11016_ = _e1221;
    }
    let _e1223 = phi_11016_;
    let _e1226 = global_8.member_5[3u];
    let _e1227 = (_e1226 > 0.5f);
    if _e1227 {
        let _e1230 = global_8.member_1[2u];
        phi_11013_ = clamp(_e1230, 0f, 1f);
    } else {
        phi_11013_ = 0f;
    }
    let _e1233 = phi_11013_;
    phi_3284_ = _e1227;
    if _e1227 {
        let _e1234 = global_27;
        phi_3284_ = !(_e1234);
    }
    let _e1237 = phi_3284_;
    phi_11787_ = _e1223;
    if (_e1237 && (_e1233 <= 0f)) {
        phi_11787_ = -(_e1223);
    }
    let _e1242 = phi_11787_;
    let _e1244 = global.member_4;
    let _e1246 = normalize(_e1244.xyz);
    let _e1248 = global.member_6;
    let _e1249 = _e1248.xyz;
    let _e1250 = global_17;
    let _e1251 = (_e1249 - _e1250);
    let _e1252 = normalize(_e1251);
    let _e1254 = normalize((_e1246 + _e1252));
    let _e1255 = global_27;
    let _e1257 = (_e872 * select(-1f, 1f, _e1255));
    let _e1259 = global_28[0u];
    let _e1260 = (_e1259 > 0.5f);
    let _e1263 = global.member_5[3u];
    phi_11840_ = 1f;
    phi_11768_ = _e870;
    if ((_e1263 > 0.5f) && _e1260) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1269 = global.member_21[0u];
                let _e1270 = i32(_e1269);
                let _e1272 = global.member_20;
                let _e1277 = global.member_20[3u];
                let _e1278 = (dot(_e1272.xyz, _e1250) + _e1277);
                phi_11019_ = 0i;
                loop {
                    let _e1280 = phi_11019_;
                    local_23 = _e1280;
                    local_24 = _e1280;
                    local_25 = _e1280;
                    local_26 = _e1280;
                    local_27 = _e1280;
                    local_28 = _e1280;
                    local_29 = _e1280;
                    local_34 = _e1280;
                    local_35 = _e1280;
                    local_36 = _e1280;
                    let _e1282 = (_e1280 < (_e1270 - 1i));
                    phi_5777_ = _e1282;
                    if _e1282 {
                        let _e1285 = global.member_16[_e1280];
                        phi_5777_ = (_e1278 > _e1285);
                    }
                    let _e1288 = phi_5777_;
                    if _e1288 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11019_ = (_e1280 + 1i);
                    }
                }
                let _e1292 = local_23;
                let _e1294 = global.member_16[_e1292];
                if (_e1278 > _e1294) {
                    phi_11097_ = vec3<f32>(1f, 1f, 1f);
                    phi_11096_ = 1f;
                    break;
                }
                let _e1296 = dot(_e1257, _e1246);
                let _e1300 = sqrt(max((1f - (_e1296 * _e1296)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1304 = global.member_25[2u];
                        let _e1305 = (_e1304 <= 0f);
                        local_30 = _e1304;
                        local_37 = _e1305;
                        local_38 = _e1304;
                        if _e1305 {
                            let _e1308 = global.member_22[2u];
                            phi_11021_ = _e1308;
                            break;
                        }
                        let _e1311 = global.member_14[0i];
                        let _e1314 = local_24;
                        let _e1316 = global.member_14[_e1314];
                        let _e1336 = global.member_25[3u];
                        phi_11021_ = max((_e1336 * (length(vec3<f32>(_e1316[0].x, _e1316[1].x, _e1316[2].x)) / length(vec3<f32>(_e1311[0].x, _e1311[1].x, _e1311[2].x)))), min(_e1336, 1f));
                        break;
                    }
                }
                let _e1341 = phi_11021_;
                let _e1344 = local_25;
                let _e1346 = global.member_18[_e1344];
                let _e1351 = (_e1250 + (_e1257 * (_e1346 * (1f + (_e1341 * _e1300)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1355 = local_26;
                        let _e1357 = global.member_14[_e1355];
                        let _e1362 = (_e1357 * vec4<f32>(_e1351.x, _e1351.y, _e1351.z, 1f));
                        let _e1364 = (_e1362.x < 0f);
                        phi_5967_ = _e1364;
                        if !(_e1364) {
                            phi_5967_ = (_e1362.x > 1f);
                        }
                        let _e1368 = phi_5967_;
                        phi_5974_ = _e1368;
                        if !(_e1368) {
                            phi_5974_ = (_e1362.y < 0f);
                        }
                        let _e1373 = phi_5974_;
                        phi_5981_ = _e1373;
                        if !(_e1373) {
                            phi_5981_ = (_e1362.y > 1f);
                        }
                        let _e1378 = phi_5981_;
                        if _e1378 {
                            phi_11039_ = 1f;
                            break;
                        }
                        let _e1380 = local_27;
                        let _e1384 = local_28;
                        let _e1390 = global.member_23;
                        let _e1391 = _e1390.xy;
                        let _e1392 = (vec2<f32>(f32((_e1380 & 1i)), f32((_e1384 >> bitcast<u32>(1i)))) * _e1391);
                        let _e1397 = local_29;
                        let _e1399 = global.member_19[_e1397];
                        let _e1400 = (min(_e1362.z, 1f) - _e1399);
                        let _e1403 = (_e1392 + (_e1362.xy * _e1391));
                        let _e1405 = global.member_22;
                        let _e1406 = _e1405.xy;
                        let _e1407 = (_e1406 * 0.5f);
                        let _e1408 = (_e1392 + _e1407);
                        let _e1410 = ((_e1392 + _e1391) - _e1407);
                        let _e1415 = vec4<f32>(_e1408.x, _e1408.y, _e1410.x, _e1410.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1418 = local_30;
                                let _e1419 = i32(_e1418);
                                if (_e1419 > 0i) {
                                    let _e1422 = global_3;
                                    let _e1428 = (fract((52.982918f * fract(dot(_e1422.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11038_ = vec2<f32>(cos(_e1428), sin(_e1428));
                                    phi_11036_ = 0f;
                                    phi_11035_ = 0f;
                                    phi_11034_ = 0i;
                                    loop {
                                        let _e1435 = phi_11038_;
                                        let _e1437 = phi_11036_;
                                        let _e1439 = phi_11035_;
                                        let _e1441 = phi_11034_;
                                        local_31 = _e1439;
                                        local_32 = _e1437;
                                        if (_e1441 < _e1419) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1445 = ((f32(_e1441) + 0.5f) * (1f / f32(_e1419)));
                                            let _e1449 = (1f - (0.5f * _e1445));
                                            let _e1454 = clamp((_e1403 + ((_e1435 * sqrt(_e1445)) * (_e1406 * _e1341))), _e1415.xy, _e1415.zw);
                                            let _e1459 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1454.x, _e1454.y, _e1400).xy, _e1400);
                                            phi_11038_ = vec2<f32>(((_e1435.x * -0.7373688f) - (_e1435.y * 0.6754903f)), ((_e1435.x * 0.6754903f) + (_e1435.y * -0.7373688f)));
                                            phi_11036_ = (_e1437 + _e1449);
                                            phi_11035_ = (_e1439 + (_e1449 * _e1459));
                                            phi_11034_ = (_e1441 + 1i);
                                        }
                                    }
                                    let _e1474 = local_31;
                                    let _e1476 = local_32;
                                    phi_11037_ = (_e1474 / _e1476);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1481 = global.member_22[2u];
                                        let _e1482 = i32(_e1481);
                                        if (_e1482 <= 0i) {
                                            let _e1486 = clamp(_e1403, _e1415.xy, _e1415.zw);
                                            let _e1491 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1486.x, _e1486.y, _e1400).xy, _e1400);
                                            phi_11033_ = _e1491;
                                            break;
                                        }
                                        let _e1493 = ((_e1403 / _e1406) + vec2<f32>(0.5f, 0.5f));
                                        let _e1494 = floor(_e1493);
                                        let _e1495 = (_e1493 - _e1494);
                                        let _e1497 = (_e1482 == 1i);
                                        if _e1497 {
                                            let _e1498 = (_e1495 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1498);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1498);
                                            let _e1504 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1495) / _e1504) - vec2<f32>(1f, 1f));
                                            let _e1508 = local_18[1i];
                                            local_19[1i] = ((_e1495 / _e1508) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1512 = (_e1495 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1512);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1512);
                                            let _e1520 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1495 * 2f)) / _e1520) - vec2<f32>(2f, 2f));
                                            let _e1525 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1495) / _e1525);
                                            let _e1528 = local_18[2i];
                                            local_19[2i] = ((_e1495 / _e1528) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1533 = select(3i, 2i, _e1497);
                                        phi_11026_ = 0f;
                                        phi_11023_ = 0i;
                                        loop {
                                            let _e1535 = phi_11026_;
                                            let _e1537 = phi_11023_;
                                            local_33 = _e1535;
                                            if (_e1537 < _e1533) {
                                                phi_11032_ = _e1535;
                                                phi_11029_ = 0i;
                                                loop {
                                                    let _e1540 = phi_11032_;
                                                    let _e1542 = phi_11029_;
                                                    local_59 = _e1540;
                                                    if (_e1542 < _e1533) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1546 = local_19[_e1542][0u];
                                                        let _e1549 = local_19[_e1537][1u];
                                                        let _e1555 = clamp((_e1406 * ((_e1494 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1546, _e1549))), _e1415.xy, _e1415.zw);
                                                        let _e1558 = local_18[_e1542][0u];
                                                        let _e1561 = local_18[_e1537][1u];
                                                        let _e1567 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1555.x, _e1555.y, _e1400).xy, _e1400);
                                                        phi_11032_ = (_e1540 + ((_e1558 * _e1561) * _e1567));
                                                        phi_11029_ = (_e1542 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4134 = local_59;
                                                phi_11026_ = _e4134;
                                                phi_11023_ = (_e1537 + 1i);
                                            }
                                        }
                                        let _e1573 = local_33;
                                        phi_11033_ = (_e1573 * select(0.0069444445f, 0.0625f, _e1497));
                                        break;
                                    }
                                }
                                let _e1576 = phi_11033_;
                                phi_11037_ = _e1576;
                                break;
                            }
                        }
                        let _e1578 = phi_11037_;
                        phi_11039_ = _e1578;
                        break;
                    }
                }
                let _e1580 = phi_11039_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1582 = local_34;
                let _e1584 = local_20[_e1582];
                let _e1587 = local_35;
                let _e1589 = global.member_17[_e1587];
                phi_11094_ = _e1580;
                phi_11091_ = _e1584;
                if (_e1278 > _e1589) {
                    let _e1593 = ((_e1278 - _e1589) / (_e1294 - _e1589));
                    let _e1595 = local_36;
                    let _e1596 = (_e1595 + 1i);
                    if (_e1596 < _e1270) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1600 = local_37;
                                if _e1600 {
                                    let _e1603 = global.member_22[2u];
                                    phi_11050_ = _e1603;
                                    break;
                                }
                                let _e1606 = global.member_14[0i];
                                let _e1609 = global.member_14[_e1596];
                                let _e1629 = global.member_25[3u];
                                phi_11050_ = max((_e1629 * (length(vec3<f32>(_e1609[0].x, _e1609[1].x, _e1609[2].x)) / length(vec3<f32>(_e1606[0].x, _e1606[1].x, _e1606[2].x)))), min(_e1629, 1f));
                                break;
                            }
                        }
                        let _e1634 = phi_11050_;
                        let _e1637 = global.member_18[_e1596];
                        let _e1642 = (_e1250 + (_e1257 * (_e1637 * (1f + (_e1634 * _e1300)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1646 = global.member_14[_e1596];
                                let _e1651 = (_e1646 * vec4<f32>(_e1642.x, _e1642.y, _e1642.z, 1f));
                                let _e1653 = (_e1651.x < 0f);
                                phi_6446_ = _e1653;
                                if !(_e1653) {
                                    phi_6446_ = (_e1651.x > 1f);
                                }
                                let _e1657 = phi_6446_;
                                phi_6453_ = _e1657;
                                if !(_e1657) {
                                    phi_6453_ = (_e1651.y < 0f);
                                }
                                let _e1662 = phi_6453_;
                                phi_6460_ = _e1662;
                                if !(_e1662) {
                                    phi_6460_ = (_e1651.y > 1f);
                                }
                                let _e1667 = phi_6460_;
                                if _e1667 {
                                    phi_11069_ = 1f;
                                    break;
                                }
                                let _e1675 = global.member_23;
                                let _e1676 = _e1675.xy;
                                let _e1677 = (vec2<f32>(f32((_e1596 & 1i)), f32((_e1596 >> bitcast<u32>(1i)))) * _e1676);
                                let _e1682 = global.member_19[_e1596];
                                let _e1683 = (min(_e1651.z, 1f) - _e1682);
                                let _e1686 = (_e1677 + (_e1651.xy * _e1676));
                                let _e1688 = global.member_22;
                                let _e1689 = _e1688.xy;
                                let _e1690 = (_e1689 * 0.5f);
                                let _e1691 = (_e1677 + _e1690);
                                let _e1693 = ((_e1677 + _e1676) - _e1690);
                                let _e1698 = vec4<f32>(_e1691.x, _e1691.y, _e1693.x, _e1693.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1701 = local_38;
                                        let _e1702 = i32(_e1701);
                                        if (_e1702 > 0i) {
                                            let _e1705 = global_3;
                                            let _e1711 = (fract((52.982918f * fract(dot(_e1705.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11068_ = vec2<f32>(cos(_e1711), sin(_e1711));
                                            phi_11066_ = 0f;
                                            phi_11065_ = 0f;
                                            phi_11064_ = 0i;
                                            loop {
                                                let _e1718 = phi_11068_;
                                                let _e1720 = phi_11066_;
                                                let _e1722 = phi_11065_;
                                                let _e1724 = phi_11064_;
                                                local_39 = _e1722;
                                                local_40 = _e1720;
                                                if (_e1724 < _e1702) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1728 = ((f32(_e1724) + 0.5f) * (1f / f32(_e1702)));
                                                    let _e1732 = (1f - (0.5f * _e1728));
                                                    let _e1737 = clamp((_e1686 + ((_e1718 * sqrt(_e1728)) * (_e1689 * _e1634))), _e1698.xy, _e1698.zw);
                                                    let _e1742 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1737.x, _e1737.y, _e1683).xy, _e1683);
                                                    phi_11068_ = vec2<f32>(((_e1718.x * -0.7373688f) - (_e1718.y * 0.6754903f)), ((_e1718.x * 0.6754903f) + (_e1718.y * -0.7373688f)));
                                                    phi_11066_ = (_e1720 + _e1732);
                                                    phi_11065_ = (_e1722 + (_e1732 * _e1742));
                                                    phi_11064_ = (_e1724 + 1i);
                                                }
                                            }
                                            let _e1757 = local_39;
                                            let _e1759 = local_40;
                                            phi_11067_ = (_e1757 / _e1759);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1764 = global.member_22[2u];
                                                let _e1765 = i32(_e1764);
                                                if (_e1765 <= 0i) {
                                                    let _e1769 = clamp(_e1686, _e1698.xy, _e1698.zw);
                                                    let _e1774 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1769.x, _e1769.y, _e1683).xy, _e1683);
                                                    phi_11063_ = _e1774;
                                                    break;
                                                }
                                                let _e1776 = ((_e1686 / _e1689) + vec2<f32>(0.5f, 0.5f));
                                                let _e1777 = floor(_e1776);
                                                let _e1778 = (_e1776 - _e1777);
                                                let _e1780 = (_e1765 == 1i);
                                                if _e1780 {
                                                    let _e1781 = (_e1778 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1781);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1781);
                                                    let _e1787 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1778) / _e1787) - vec2<f32>(1f, 1f));
                                                    let _e1791 = local_16[1i];
                                                    local_17[1i] = ((_e1778 / _e1791) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1795 = (_e1778 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1795);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1795);
                                                    let _e1803 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1778 * 2f)) / _e1803) - vec2<f32>(2f, 2f));
                                                    let _e1808 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1778) / _e1808);
                                                    let _e1811 = local_16[2i];
                                                    local_17[2i] = ((_e1778 / _e1811) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1816 = select(3i, 2i, _e1780);
                                                phi_11056_ = 0f;
                                                phi_11053_ = 0i;
                                                loop {
                                                    let _e1818 = phi_11056_;
                                                    let _e1820 = phi_11053_;
                                                    local_41 = _e1818;
                                                    if (_e1820 < _e1816) {
                                                        phi_11062_ = _e1818;
                                                        phi_11059_ = 0i;
                                                        loop {
                                                            let _e1823 = phi_11062_;
                                                            let _e1825 = phi_11059_;
                                                            local_60 = _e1823;
                                                            if (_e1825 < _e1816) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1829 = local_17[_e1825][0u];
                                                                let _e1832 = local_17[_e1820][1u];
                                                                let _e1838 = clamp((_e1689 * ((_e1777 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1829, _e1832))), _e1698.xy, _e1698.zw);
                                                                let _e1841 = local_16[_e1825][0u];
                                                                let _e1844 = local_16[_e1820][1u];
                                                                let _e1850 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1838.x, _e1838.y, _e1683).xy, _e1683);
                                                                phi_11062_ = (_e1823 + ((_e1841 * _e1844) * _e1850));
                                                                phi_11059_ = (_e1825 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4159 = local_60;
                                                        phi_11056_ = _e4159;
                                                        phi_11053_ = (_e1820 + 1i);
                                                    }
                                                }
                                                let _e1856 = local_41;
                                                phi_11063_ = (_e1856 * select(0.0069444445f, 0.0625f, _e1780));
                                                break;
                                            }
                                        }
                                        let _e1859 = phi_11063_;
                                        phi_11067_ = _e1859;
                                        break;
                                    }
                                }
                                let _e1861 = phi_11067_;
                                phi_11069_ = _e1861;
                                break;
                            }
                        }
                        let _e1863 = phi_11069_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1866 = local_21[_e1596];
                        phi_11095_ = mix(_e1580, _e1863, _e1593);
                        phi_11092_ = mix(_e1584, _e1866, vec3(_e1593));
                    } else {
                        phi_11095_ = mix(_e1580, 1f, _e1593);
                        phi_11092_ = _e1584;
                    }
                    let _e1871 = phi_11095_;
                    let _e1873 = phi_11092_;
                    phi_11094_ = _e1871;
                    phi_11091_ = _e1873;
                }
                let _e1875 = phi_11094_;
                let _e1877 = phi_11091_;
                let _e1880 = global.member_22[3u];
                phi_11097_ = select(vec3<f32>(1f, 1f, 1f), _e1877, vec3((_e1880 > 0.5f)));
                phi_11096_ = _e1875;
                break;
            }
        }
        let _e1885 = phi_11097_;
        let _e1887 = phi_11096_;
        phi_11840_ = _e1887;
        phi_11768_ = (_e870 * _e1885);
    }
    let _e1890 = phi_11840_;
    let _e1892 = phi_11768_;
    let _e1894 = global.member_5;
    let _e1898 = global.member_4[3u];
    let _e1899 = (_e1894.xyz * _e1898);
    let _e1900 = (_e875 > 0.5f);
    if _e1900 {
        phi_11484_ = 1f;
    } else {
        let _e1903 = global_8.member_4[3u];
        if _e268 {
            phi_11395_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e418.x > 0f) {
                let _e1908 = textureSampleGrad(global_22, global_5, _e416, _e414.xy, _e414.zw);
                phi_11395_ = (_e1908 * _e418.x);
            }
            let _e1911 = phi_11395_;
            phi_11481_ = _e1911;
            if (_e418.y > 0f) {
                let _e1916 = textureSampleGrad(global_22, global_5, _e412, _e410.xy, _e410.zw);
                phi_11481_ = (_e1911 + (_e1916 * _e418.y));
            }
            let _e1920 = phi_11481_;
            phi_11482_ = _e1920;
            if (_e418.z > 0f) {
                let _e1925 = textureSampleGrad(global_22, global_5, _e408, _e406.xy, _e406.zw);
                phi_11482_ = (_e1920 + (_e1925 * _e418.z));
            }
            let _e1929 = phi_11482_;
            phi_11483_ = _e1929;
        } else {
            let _e1930 = textureSample(global_22, global_5, _e264);
            phi_11483_ = _e1930;
        }
        let _e1932 = phi_11483_;
        phi_11484_ = (1f + (_e1903 * (_e1932.x - 1f)));
    }
    let _e1938 = phi_11484_;
    phi_11582_ = _e1938;
    if _e876 {
        let _e1941 = global_8.member_4[3u];
        if _e268 {
            phi_11509_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e418.x > 0f) {
                let _e1946 = textureSampleGrad(global_29, global_5, _e416, _e414.xy, _e414.zw);
                phi_11509_ = (_e1946 * _e418.x);
            }
            let _e1949 = phi_11509_;
            phi_11521_ = _e1949;
            if (_e418.y > 0f) {
                let _e1954 = textureSampleGrad(global_29, global_5, _e412, _e410.xy, _e410.zw);
                phi_11521_ = (_e1949 + (_e1954 * _e418.y));
            }
            let _e1958 = phi_11521_;
            phi_11522_ = _e1958;
            if (_e418.z > 0f) {
                let _e1963 = textureSampleGrad(global_29, global_5, _e408, _e406.xy, _e406.zw);
                phi_11522_ = (_e1958 + (_e1963 * _e418.z));
            }
            let _e1967 = phi_11522_;
            phi_11523_ = _e1967;
        } else {
            let _e1968 = textureSample(global_29, global_5, _e264);
            phi_11523_ = _e1968;
        }
        let _e1970 = phi_11523_;
        phi_11582_ = ((1f + (_e1941 * (_e1970.x - 1f))) * _e919.w);
    }
    let _e1978 = phi_11582_;
    let _e1980 = global_10[3u];
    let _e1981 = abs(_e1980);
    phi_11942_ = _e1978;
    if (_e1981 > 0f) {
        phi_11942_ = (_e1978 * min(_e1981, 1f));
    }
    let _e1986 = phi_11942_;
    if !(_e1227) {
        let _e1988 = dot(_e1242, _e1246);
        let _e1995 = global_8.member_1[3u];
        let _e1999 = global_8.member_1[2u];
        let _e2006 = global.member_29[0u];
        if (_e2006 > 0.5f) {
            let _e2009 = global.member_29;
            let _e2016 = ((_e2009.z * _e1242.x) - (_e2009.w * _e1242.z));
            let _e2020 = ((_e2009.w * _e1242.x) + (_e2009.z * _e1242.z));
            let _e2024 = (1.092548f * _e2016);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1242.y), (0.488603f * _e2020), (0.488603f * _e2016), (_e2024 * _e1242.y), ((1.092548f * _e1242.y) * _e2020), (0.315392f * (((3f * _e2020) * _e2020) - 1f)), (_e2024 * _e2020), (0.546274f * ((_e2016 * _e2016) - (_e1242.y * _e1242.y))));
            phi_12121_ = vec3<f32>(0f, 0f, 0f);
            phi_12120_ = 0i;
            loop {
                let _e2039 = phi_12121_;
                let _e2041 = phi_12120_;
                local_42 = _e2039;
                if (_e2041 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2045 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2041, 0i)), 0i);
                    let _e2048 = local_15[_e2041];
                    phi_12121_ = (_e2039 + (_e2045.xyz * _e2048));
                    phi_12120_ = (_e2041 + 1i);
                }
            }
            let _e2053 = local_42;
            let _e2057 = global.member_29[1u];
            phi_12122_ = (max(_e2053, vec3<f32>(0f, 0f, 0f)) * _e2057);
        } else {
            let _e2060 = global.member_9;
            let _e2063 = global.member_8;
            let _e2072 = global.member_8[3u];
            phi_12122_ = (mix(_e2060.xyz, _e2063.xyz, vec3(((_e1242.y * 0.5f) + 0.5f))) * _e2072);
        }
        let _e2075 = phi_12122_;
        let _e2081 = ((_e1892 * ((_e2075 * _e1986) + ((_e1899 * max(_e1988, 0f)) * _e1890))) + ((_e1899 * ((pow(max(dot(_e1242, _e1254), 0f), _e1995) * _e1999) * step(0f, _e1988))) * _e1890));
        let _e2084 = global.member_13[3u];
        phi_12131_ = _e2081;
        if (_e2084 > 0.5f) {
            let _e2087 = global.member_11;
            let _e2092 = global.member_11[3u];
            let _e2094 = global_3;
            let _e2095 = _e2094.xy;
            let _e2097 = global.member_12;
            let _e2102 = global.member_13;
            let _e2105 = clamp(floor((_e2095 * _e2097.xy)), vec2<f32>(0f, 0f), (_e2102.xy - vec2<f32>(1f, 1f)));
            let _e2110 = global.member_12[2u];
            let _e2114 = global.member_12[3u];
            let _e2119 = global.member_13[2u];
            let _e2124 = global.member_13[1u];
            let _e2130 = global.member_13[0u];
            let _e2134 = u32(((((clamp(floor(((log2(max((dot(_e2087.xyz, _e1250) + _e2092), 0.000001f)) * _e2110) + _e2114)), 0f, (_e2119 - 1f)) * _e2124) + _e2105.y) * _e2130) + _e2105.x));
            let _e2141 = global_20.member[(_e2134 >> bitcast<u32>(2i))][(_e2134 & 3u)];
            let _e2142 = (_e2141 & 65535u);
            phi_12132_ = _e2081;
            phi_12129_ = _e2142;
            loop {
                let _e2146 = phi_12132_;
                let _e2148 = phi_12129_;
                local_64 = _e2146;
                if (_e2148 < (_e2142 + (_e2141 >> bitcast<u32>(16i)))) {
                    let _e2151 = (_e2148 / 3u);
                    let _e2158 = global_21.member[(_e2151 >> bitcast<u32>(2i))][(_e2151 & 3u)];
                    let _e2164 = ((_e2158 >> bitcast<u32>(((_e2148 - (_e2151 * 3u)) * 10u))) & 1023u);
                    let _e2167 = global_16.member[_e2164];
                    let _e2169 = (_e2167.xyz - _e1250);
                    let _e2170 = dot(_e2169, _e2169);
                    let _e2172 = (_e2170 * _e2167.w);
                    let _e2175 = clamp((1f - (_e2172 * _e2172)), 0f, 1f);
                    let _e2178 = (_e2169 * inverseSqrt(max(_e2170, 0.00000001f)));
                    let _e2181 = global_18.member[_e2164];
                    let _e2184 = global_19.member[_e2164];
                    let _e2192 = clamp(((dot(-(_e2178), _e2184.xyz) * _e2181.w) + _e2184.w), 0f, 1f);
                    let _e2199 = (_e2181.xyz * ((((_e2175 * _e2175) * _e2192) * _e2192) / max(_e2170, 0.0001f)));
                    phi_12399_ = _e2199;
                    if _e1260 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2203 = global.member_21[2u];
                                let _e2204 = u32(_e2203);
                                if (_e2164 < _e2204) {
                                    let _e2208 = global.member_26[_e2164];
                                    let _e2211 = global.member_15[_e2164];
                                    let _e2220 = (_e2208.z * max((_e2211 * vec4<f32>(_e1250.x, _e1250.y, _e1250.z, 1f)).w, 0f));
                                    let _e2223 = global.member_25[0u];
                                    let _e2229 = global.member_25[1u];
                                    let _e2232 = ((_e1250 + (_e1257 * (_e2220 * _e2223))) + (_e2178 * (_e2220 * _e2229)));
                                    let _e2237 = (_e2211 * vec4<f32>(_e2232.x, _e2232.y, _e2232.z, 1f));
                                    if (_e2237.w <= 0f) {
                                        phi_12333_ = 1f;
                                        break;
                                    }
                                    let _e2242 = (_e2237.xyz / vec3(_e2237.w));
                                    let _e2244 = (_e2242.x < 0f);
                                    phi_7369_ = _e2244;
                                    if !(_e2244) {
                                        phi_7369_ = (_e2242.x > 1f);
                                    }
                                    let _e2248 = phi_7369_;
                                    phi_7376_ = _e2248;
                                    if !(_e2248) {
                                        phi_7376_ = (_e2242.y < 0f);
                                    }
                                    let _e2253 = phi_7376_;
                                    phi_7383_ = _e2253;
                                    if !(_e2253) {
                                        phi_7383_ = (_e2242.y > 1f);
                                    }
                                    let _e2258 = phi_7383_;
                                    phi_7390_ = _e2258;
                                    if !(_e2258) {
                                        phi_7390_ = (_e2242.z > 1f);
                                    }
                                    let _e2263 = phi_7390_;
                                    if _e2263 {
                                        phi_12333_ = 1f;
                                        break;
                                    }
                                    let _e2266 = _e2208.xy;
                                    let _e2268 = global.member_23;
                                    let _e2269 = _e2268.zw;
                                    let _e2272 = global.member_25[3u];
                                    let _e2274 = (_e2266 + (_e2242.xy * _e2269));
                                    let _e2276 = global.member_22;
                                    let _e2277 = _e2276.xy;
                                    let _e2278 = (_e2277 * 0.5f);
                                    let _e2279 = (_e2266 + _e2278);
                                    let _e2281 = ((_e2266 + _e2269) - _e2278);
                                    let _e2286 = vec4<f32>(_e2279.x, _e2279.y, _e2281.x, _e2281.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2290 = global.member_25[2u];
                                            let _e2291 = i32(_e2290);
                                            if (_e2291 > 0i) {
                                                let _e2298 = (fract((52.982918f * fract(dot(_e2095, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12332_ = vec2<f32>(cos(_e2298), sin(_e2298));
                                                phi_12330_ = 0f;
                                                phi_12329_ = 0f;
                                                phi_12328_ = 0i;
                                                loop {
                                                    let _e2305 = phi_12332_;
                                                    let _e2307 = phi_12330_;
                                                    let _e2309 = phi_12329_;
                                                    let _e2311 = phi_12328_;
                                                    local_43 = _e2309;
                                                    local_44 = _e2307;
                                                    if (_e2311 < _e2291) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2315 = ((f32(_e2311) + 0.5f) * (1f / f32(_e2291)));
                                                        let _e2319 = (1f - (0.5f * _e2315));
                                                        let _e2324 = clamp((_e2274 + ((_e2305 * sqrt(_e2315)) * (_e2277 * _e2272))), _e2286.xy, _e2286.zw);
                                                        let _e2329 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2324.x, _e2324.y, _e2242.z).xy, _e2242.z);
                                                        phi_12332_ = vec2<f32>(((_e2305.x * -0.7373688f) - (_e2305.y * 0.6754903f)), ((_e2305.x * 0.6754903f) + (_e2305.y * -0.7373688f)));
                                                        phi_12330_ = (_e2307 + _e2319);
                                                        phi_12329_ = (_e2309 + (_e2319 * _e2329));
                                                        phi_12328_ = (_e2311 + 1i);
                                                    }
                                                }
                                                let _e2344 = local_43;
                                                let _e2346 = local_44;
                                                phi_12331_ = (_e2344 / _e2346);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2351 = global.member_22[2u];
                                                    let _e2352 = i32(_e2351);
                                                    if (_e2352 <= 0i) {
                                                        let _e2356 = clamp(_e2274, _e2286.xy, _e2286.zw);
                                                        let _e2361 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2356.x, _e2356.y, _e2242.z).xy, _e2242.z);
                                                        phi_12327_ = _e2361;
                                                        break;
                                                    }
                                                    let _e2363 = ((_e2274 / _e2277) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2364 = floor(_e2363);
                                                    let _e2365 = (_e2363 - _e2364);
                                                    let _e2367 = (_e2352 == 1i);
                                                    if _e2367 {
                                                        let _e2368 = (_e2365 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2368);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2368);
                                                        let _e2374 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2365) / _e2374) - vec2<f32>(1f, 1f));
                                                        let _e2378 = local_11[1i];
                                                        local_12[1i] = ((_e2365 / _e2378) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2382 = (_e2365 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2382);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2382);
                                                        let _e2390 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2365 * 2f)) / _e2390) - vec2<f32>(2f, 2f));
                                                        let _e2395 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2365) / _e2395);
                                                        let _e2398 = local_11[2i];
                                                        local_12[2i] = ((_e2365 / _e2398) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2403 = select(3i, 2i, _e2367);
                                                    phi_12320_ = 0f;
                                                    phi_12317_ = 0i;
                                                    loop {
                                                        let _e2405 = phi_12320_;
                                                        let _e2407 = phi_12317_;
                                                        local_45 = _e2405;
                                                        if (_e2407 < _e2403) {
                                                            phi_12326_ = _e2405;
                                                            phi_12323_ = 0i;
                                                            loop {
                                                                let _e2410 = phi_12326_;
                                                                let _e2412 = phi_12323_;
                                                                local_62 = _e2410;
                                                                if (_e2412 < _e2403) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2416 = local_12[_e2412][0u];
                                                                    let _e2419 = local_12[_e2407][1u];
                                                                    let _e2425 = clamp((_e2277 * ((_e2364 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2416, _e2419))), _e2286.xy, _e2286.zw);
                                                                    let _e2428 = local_11[_e2412][0u];
                                                                    let _e2431 = local_11[_e2407][1u];
                                                                    let _e2437 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2425.x, _e2425.y, _e2242.z).xy, _e2242.z);
                                                                    phi_12326_ = (_e2410 + ((_e2428 * _e2431) * _e2437));
                                                                    phi_12323_ = (_e2412 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4206 = local_62;
                                                            phi_12320_ = _e4206;
                                                            phi_12317_ = (_e2407 + 1i);
                                                        }
                                                    }
                                                    let _e2443 = local_45;
                                                    phi_12327_ = (_e2443 * select(0.0069444445f, 0.0625f, _e2367));
                                                    break;
                                                }
                                            }
                                            let _e2446 = phi_12327_;
                                            phi_12331_ = _e2446;
                                            break;
                                        }
                                    }
                                    let _e2448 = phi_12331_;
                                    phi_12333_ = _e2448;
                                    break;
                                }
                                let _e2449 = (_e2164 - _e2204);
                                let _e2452 = global.member_21[3u];
                                if (_e2449 >= u32(_e2452)) {
                                    phi_12333_ = 1f;
                                    break;
                                }
                                let _e2457 = global.member_27[_e2449];
                                let _e2460 = global.member_28[_e2449];
                                let _e2462 = _e2457.xyz;
                                let _e2465 = (_e2457.w * length((_e1250 - _e2462)));
                                let _e2468 = global.member_25[0u];
                                let _e2474 = global.member_25[1u];
                                let _e2478 = (((_e1250 + (_e1257 * (_e2465 * _e2468))) + (_e2178 * (_e2465 * _e2474))) - _e2462);
                                let _e2479 = abs(_e2478);
                                let _e2482 = (_e2479.x >= _e2479.y);
                                phi_7462_ = _e2482;
                                if _e2482 {
                                    phi_7462_ = (_e2479.x >= _e2479.z);
                                }
                                let _e2486 = phi_7462_;
                                if _e2486 {
                                    phi_12299_ = select(1i, 0i, (_e2478.x > 0f));
                                    phi_12297_ = _e2479.x;
                                } else {
                                    let _e2491 = (_e2479.y >= _e2479.z);
                                    if _e2491 {
                                        phi_12300_ = select(3i, 2i, (_e2478.y > 0f));
                                    } else {
                                        phi_12300_ = select(5i, 4i, (_e2478.z > 0f));
                                    }
                                    let _e2499 = phi_12300_;
                                    phi_12299_ = _e2499;
                                    phi_12297_ = select(_e2479.z, _e2479.y, _e2491);
                                }
                                let _e2502 = phi_12299_;
                                let _e2504 = phi_12297_;
                                if (_e2504 <= 0f) {
                                    phi_12333_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2507 = local_13[_e2502];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2510 = local_14[_e2502];
                                let _e2515 = global.member_24[2u];
                                let _e2518 = (vec2<f32>(dot(_e2478, _e2507), dot(_e2478, _e2510)) / vec2((_e2504 * _e2515)));
                                let _e2522 = (_e2460.z + (_e2460.w / _e2504));
                                if (_e2522 > 1f) {
                                    phi_12333_ = 1f;
                                    break;
                                }
                                let _e2537 = global.member_24;
                                let _e2538 = _e2537.xy;
                                let _e2540 = (_e2460.xy + (vec2<f32>(f32((_e2502 - (i32(floor((f32(_e2502) / f32(3i)))) * 3i))), f32((_e2502 / 3i))) * _e2538));
                                let _e2550 = global.member_25[3u];
                                let _e2552 = (_e2540 + (vec2<f32>((0.5f + (0.5f * _e2518.x)), (0.5f - (0.5f * _e2518.y))) * _e2538));
                                let _e2554 = global.member_22;
                                let _e2555 = _e2554.xy;
                                let _e2556 = (_e2555 * 0.5f);
                                let _e2557 = (_e2540 + _e2556);
                                let _e2559 = ((_e2540 + _e2538) - _e2556);
                                let _e2564 = vec4<f32>(_e2557.x, _e2557.y, _e2559.x, _e2559.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2568 = global.member_25[2u];
                                        let _e2569 = i32(_e2568);
                                        if (_e2569 > 0i) {
                                            let _e2576 = (fract((52.982918f * fract(dot(_e2095, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12316_ = vec2<f32>(cos(_e2576), sin(_e2576));
                                            phi_12314_ = 0f;
                                            phi_12313_ = 0f;
                                            phi_12312_ = 0i;
                                            loop {
                                                let _e2583 = phi_12316_;
                                                let _e2585 = phi_12314_;
                                                let _e2587 = phi_12313_;
                                                let _e2589 = phi_12312_;
                                                local_46 = _e2587;
                                                local_47 = _e2585;
                                                if (_e2589 < _e2569) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2593 = ((f32(_e2589) + 0.5f) * (1f / f32(_e2569)));
                                                    let _e2597 = (1f - (0.5f * _e2593));
                                                    let _e2602 = clamp((_e2552 + ((_e2583 * sqrt(_e2593)) * (_e2555 * _e2550))), _e2564.xy, _e2564.zw);
                                                    let _e2607 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2602.x, _e2602.y, _e2522).xy, _e2522);
                                                    phi_12316_ = vec2<f32>(((_e2583.x * -0.7373688f) - (_e2583.y * 0.6754903f)), ((_e2583.x * 0.6754903f) + (_e2583.y * -0.7373688f)));
                                                    phi_12314_ = (_e2585 + _e2597);
                                                    phi_12313_ = (_e2587 + (_e2597 * _e2607));
                                                    phi_12312_ = (_e2589 + 1i);
                                                }
                                            }
                                            let _e2622 = local_46;
                                            let _e2624 = local_47;
                                            phi_12315_ = (_e2622 / _e2624);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2629 = global.member_22[2u];
                                                let _e2630 = i32(_e2629);
                                                if (_e2630 <= 0i) {
                                                    let _e2634 = clamp(_e2552, _e2564.xy, _e2564.zw);
                                                    let _e2639 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2634.x, _e2634.y, _e2522).xy, _e2522);
                                                    phi_12311_ = _e2639;
                                                    break;
                                                }
                                                let _e2641 = ((_e2552 / _e2555) + vec2<f32>(0.5f, 0.5f));
                                                let _e2642 = floor(_e2641);
                                                let _e2643 = (_e2641 - _e2642);
                                                let _e2645 = (_e2630 == 1i);
                                                if _e2645 {
                                                    let _e2646 = (_e2643 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2646);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2646);
                                                    let _e2652 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2643) / _e2652) - vec2<f32>(1f, 1f));
                                                    let _e2656 = local_9[1i];
                                                    local_10[1i] = ((_e2643 / _e2656) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2660 = (_e2643 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2660);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2660);
                                                    let _e2668 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2643 * 2f)) / _e2668) - vec2<f32>(2f, 2f));
                                                    let _e2673 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2643) / _e2673);
                                                    let _e2676 = local_9[2i];
                                                    local_10[2i] = ((_e2643 / _e2676) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2681 = select(3i, 2i, _e2645);
                                                phi_12304_ = 0f;
                                                phi_12301_ = 0i;
                                                loop {
                                                    let _e2683 = phi_12304_;
                                                    let _e2685 = phi_12301_;
                                                    local_48 = _e2683;
                                                    if (_e2685 < _e2681) {
                                                        phi_12310_ = _e2683;
                                                        phi_12307_ = 0i;
                                                        loop {
                                                            let _e2688 = phi_12310_;
                                                            let _e2690 = phi_12307_;
                                                            local_63 = _e2688;
                                                            if (_e2690 < _e2681) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2694 = local_10[_e2690][0u];
                                                                let _e2697 = local_10[_e2685][1u];
                                                                let _e2703 = clamp((_e2555 * ((_e2642 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2694, _e2697))), _e2564.xy, _e2564.zw);
                                                                let _e2706 = local_9[_e2690][0u];
                                                                let _e2709 = local_9[_e2685][1u];
                                                                let _e2715 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2703.x, _e2703.y, _e2522).xy, _e2522);
                                                                phi_12310_ = (_e2688 + ((_e2706 * _e2709) * _e2715));
                                                                phi_12307_ = (_e2690 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4225 = local_63;
                                                        phi_12304_ = _e4225;
                                                        phi_12301_ = (_e2685 + 1i);
                                                    }
                                                }
                                                let _e2721 = local_48;
                                                phi_12311_ = (_e2721 * select(0.0069444445f, 0.0625f, _e2645));
                                                break;
                                            }
                                        }
                                        let _e2724 = phi_12311_;
                                        phi_12315_ = _e2724;
                                        break;
                                    }
                                }
                                let _e2726 = phi_12315_;
                                phi_12333_ = _e2726;
                                break;
                            }
                        }
                        let _e2728 = phi_12333_;
                        phi_12399_ = (_e2199 * _e2728);
                    }
                    let _e2731 = phi_12399_;
                    let _e2732 = dot(_e1242, _e2178);
                    local_61 = (_e2146 + (((_e1892 * max(_e2732, 0f)) * _e2731) + (_e2731 * ((pow(max(dot(_e1242, normalize((_e2178 + _e1252))), 0f), _e1995) * _e1999) * step(0f, _e2732)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4192 = local_61;
                    phi_12132_ = _e4192;
                    phi_12129_ = (_e2148 + bitcast<u32>(1i));
                }
            }
            let _e4236 = local_64;
            phi_12131_ = _e4236;
        }
        let _e2750 = phi_12131_;
        phi_12130_ = _e2750;
    } else {
        if _e268 {
            phi_11612_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e418.x > 0f) {
                let _e2755 = textureSampleGrad(global_29, global_5, _e416, _e414.xy, _e414.zw);
                phi_11612_ = (_e2755 * _e418.x);
            }
            let _e2758 = phi_11612_;
            phi_11626_ = _e2758;
            if (_e418.y > 0f) {
                let _e2763 = textureSampleGrad(global_29, global_5, _e412, _e410.xy, _e410.zw);
                phi_11626_ = (_e2758 + (_e2763 * _e418.y));
            }
            let _e2767 = phi_11626_;
            phi_11627_ = _e2767;
            if (_e418.z > 0f) {
                let _e2772 = textureSampleGrad(global_29, global_5, _e408, _e406.xy, _e406.zw);
                phi_11627_ = (_e2767 + (_e2772 * _e418.z));
            }
            let _e2776 = phi_11627_;
            phi_11628_ = _e2776;
        } else {
            let _e2777 = textureSample(global_29, global_5, _e264);
            phi_11628_ = _e2777;
        }
        let _e2779 = phi_11628_;
        let _e2782 = global_8.member_4[0u];
        let _e2786 = global_30[1u];
        let _e2788 = clamp(((_e2782 * _e2779.z) * _e2786), 0f, 1f);
        let _e2791 = global_8.member_4[1u];
        let _e2795 = global_30[0u];
        let _e2797 = clamp(((_e2791 * _e2779.y) * _e2795), 0.045f, 1f);
        phi_11777_ = _e2788;
        phi_11759_ = _e2797;
        if (_e868 > 0f) {
            phi_11777_ = mix(_e2788, _e866.y, _e868);
            phi_11759_ = mix(_e2797, max(_e866.x, 0.045f), _e868);
        }
        let _e2805 = phi_11777_;
        let _e2807 = phi_11759_;
        let _e2808 = (_e2807 * _e2807);
        let _e2810 = (_e1892 * (1f - _e2805));
        let _e2812 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1892, vec3(_e2805));
        let _e2813 = (_e1233 > 0f);
        phi_11824_ = _e1242;
        if _e2813 {
            let _e2814 = dpdx(_e1250);
            let _e2815 = dpdy(_e1250);
            let _e2816 = cross(_e2814, _e2815);
            phi_11825_ = _e1242;
            if (dot(_e2816, _e2816) > 0.00000000000000000001f) {
                phi_11825_ = normalize(((normalize(_e2816) * select(1f, -1f, (dot(_e2816, _e1252) < 0f))) + (_e1242 - _e872)));
            }
            let _e2828 = phi_11825_;
            phi_11824_ = _e2828;
        }
        let _e2830 = phi_11824_;
        let _e2832 = max(dot(_e2830, _e1252), 0.0001f);
        let _e2835 = dot(_e2830, _e1246);
        let _e2836 = clamp(_e2835, 0f, 1f);
        let _e2838 = clamp(dot(_e2830, _e1254), 0f, 1f);
        let _e2840 = clamp(dot(_e1252, _e1254), 0f, 1f);
        phi_11829_ = _e2832;
        phi_11828_ = _e2840;
        if _e2813 {
            phi_11829_ = max(_e2832, 0.5f);
            phi_11828_ = max(_e2840, 0.5f);
        }
        let _e2844 = phi_11829_;
        let _e2846 = phi_11828_;
        let _e2849 = (vec3<f32>(1f, 1f, 1f) - _e2812);
        let _e2851 = (_e2812 + (_e2849 * pow((1f - _e2846), 5f)));
        let _e2852 = (_e2808 * _e2808);
        let _e2854 = (_e2852 - 1f);
        let _e2856 = (((_e2838 * _e2838) * _e2854) + 1f);
        let _e2861 = (1f - _e2852);
        let _e2864 = sqrt((((_e2844 * _e2844) * _e2861) + _e2852));
        let _e2883 = ((((((vec3<f32>(1f, 1f, 1f) - _e2851) * _e2810) * clamp(dot(_e1242, _e1246), 0f, 1f)) + (((_e2851 * ((_e2852 / ((3.1415927f * _e2856) * _e2856)) * (0.5f / max(((_e2836 * _e2864) + (_e2844 * sqrt((((_e2836 * _e2836) * _e2861) + _e2852)))), 0.00001f)))) * 3.1415927f) * _e2836)) * _e1899) * _e1890);
        phi_11956_ = _e2883;
        if _e2813 {
            phi_11956_ = (_e2883 + (((((_e2810 * _e1899) * _e1890) * _e1233) * clamp(-(_e2835), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1252), _e1246), 0f, 1f), 3f)))));
        }
        let _e2899 = phi_11956_;
        let _e2902 = global.member_29[0u];
        if (_e2902 > 0.5f) {
            let _e2908 = textureSample(global_6, global_7, (((vec2<f32>(_e2844, _e2807) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2911 = global.member_29;
            let _e2918 = ((_e2911.z * _e1242.x) - (_e2911.w * _e1242.z));
            let _e2922 = ((_e2911.w * _e1242.x) + (_e2911.z * _e1242.z));
            let _e2926 = (1.092548f * _e2918);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1242.y), (0.488603f * _e2922), (0.488603f * _e2918), (_e2926 * _e1242.y), ((1.092548f * _e1242.y) * _e2922), (0.315392f * (((3f * _e2922) * _e2922) - 1f)), (_e2926 * _e2922), (0.546274f * ((_e2918 * _e2918) - (_e1242.y * _e1242.y))));
            phi_11860_ = vec3<f32>(0f, 0f, 0f);
            phi_11859_ = 0i;
            loop {
                let _e2941 = phi_11860_;
                let _e2943 = phi_11859_;
                local_49 = _e2941;
                if (_e2943 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2947 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2943, 0i)), 0i);
                    let _e2950 = local_8[_e2943];
                    phi_11860_ = (_e2941 + (_e2947.xyz * _e2950));
                    phi_11859_ = (_e2943 + 1i);
                }
            }
            let _e2955 = local_49;
            let _e2959 = global.member_29[1u];
            let _e2962 = reflect(-(_e1252), _e2830);
            let _e2979 = vec2<f32>(((atan2(((_e2911.z * _e2962.x) - (_e2911.w * _e2962.z)), -(((_e2911.w * _e2962.x) + (_e2911.z * _e2962.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2962.y, -1f, 1f)) * 0.31830987f));
            let _e2980 = (_e2807 * 5f);
            let _e2982 = min(i32(_e2980), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2984 = local_6[_e2982];
            let _e2988 = ((_e2979 * vec2<f32>(_e2984.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2989 = floor(_e2988);
            let _e2990 = (_e2988 - _e2989);
            let _e2992 = i32(_e2989.x);
            let _e2994 = i32(_e2989.y);
            phi_11863_ = _e2992;
            if (_e2992 < 0i) {
                phi_11863_ = (_e2992 + _e2984.z);
            }
            let _e2999 = phi_11863_;
            phi_11864_ = _e2999;
            if (_e2999 >= _e2984.z) {
                phi_11864_ = (_e2999 - _e2984.z);
            }
            let _e3004 = phi_11864_;
            let _e3005 = (_e3004 + 1i);
            let _e3007 = select(_e3005, 0i, (_e3005 == _e2984.z));
            let _e3011 = min((_e2994 + 1i), (_e2984.w - 1i));
            let _e3012 = max(_e2994, 0i);
            let _e3013 = _e2984.xy;
            let _e3016 = textureLoad(global_4, (_e3013 + vec2<i32>(_e3004, _e3012)), 0i);
            let _e3020 = textureLoad(global_4, (_e3013 + vec2<i32>(_e3007, _e3012)), 0i);
            let _e3024 = textureLoad(global_4, (_e3013 + vec2<i32>(_e3004, _e3011)), 0i);
            let _e3028 = textureLoad(global_4, (_e3013 + vec2<i32>(_e3007, _e3011)), 0i);
            let _e3031 = vec3(_e2990.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3039 = local_7[(_e2982 + 1i)];
            let _e3043 = ((_e2979 * vec2<f32>(_e3039.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3044 = floor(_e3043);
            let _e3045 = (_e3043 - _e3044);
            let _e3047 = i32(_e3044.x);
            let _e3049 = i32(_e3044.y);
            phi_11870_ = _e3047;
            if (_e3047 < 0i) {
                phi_11870_ = (_e3047 + _e3039.z);
            }
            let _e3054 = phi_11870_;
            phi_11871_ = _e3054;
            if (_e3054 >= _e3039.z) {
                phi_11871_ = (_e3054 - _e3039.z);
            }
            let _e3059 = phi_11871_;
            let _e3060 = (_e3059 + 1i);
            let _e3062 = select(_e3060, 0i, (_e3060 == _e3039.z));
            let _e3066 = min((_e3049 + 1i), (_e3039.w - 1i));
            let _e3067 = max(_e3049, 0i);
            let _e3068 = _e3039.xy;
            let _e3071 = textureLoad(global_4, (_e3068 + vec2<i32>(_e3059, _e3067)), 0i);
            let _e3075 = textureLoad(global_4, (_e3068 + vec2<i32>(_e3062, _e3067)), 0i);
            let _e3079 = textureLoad(global_4, (_e3068 + vec2<i32>(_e3059, _e3066)), 0i);
            let _e3083 = textureLoad(global_4, (_e3068 + vec2<i32>(_e3062, _e3066)), 0i);
            let _e3086 = vec3(_e3045.x);
            phi_11914_ = (max(_e2955, vec3<f32>(0f, 0f, 0f)) * _e2959);
            phi_11902_ = _e2908.xy;
            phi_11878_ = (mix(mix(mix(_e3016.xyz, _e3020.xyz, _e3031), mix(_e3024.xyz, _e3028.xyz, _e3031), vec3(_e2990.y)), mix(mix(_e3071.xyz, _e3075.xyz, _e3086), mix(_e3079.xyz, _e3083.xyz, _e3086), vec3(_e3045.y)), vec3((_e2980 - f32(_e2982)))) * _e2959);
        } else {
            let _e3098 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2807) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3111 = global.member_9;
            let _e3112 = _e3111.xyz;
            let _e3114 = global.member_8;
            let _e3115 = _e3114.xyz;
            let _e3123 = global.member_8[3u];
            let _e3124 = (mix(_e3112, _e3115, vec3(((_e1242.y * 0.5f) + 0.5f))) * _e3123);
            phi_11914_ = _e3124;
            phi_11902_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3098.x * _e3098.x), exp2((-9.28f * _e2844))) * _e3098.x) + _e3098.y)) + _e3098.zw);
            phi_11878_ = mix((mix(_e3112, _e3115, vec3(((reflect(-(_e1252), _e2830).y * 0.5f) + 0.5f))) * _e3123), _e3124, vec3(_e2807));
        }
        let _e3136 = phi_11914_;
        let _e3138 = phi_11902_;
        let _e3140 = phi_11878_;
        phi_3804_ = _e1900;
        if _e1900 {
            let _e3143 = global.member_33[2u];
            phi_3804_ = (_e3143 > 0.5f);
        }
        let _e3146 = phi_3804_;
        phi_11923_ = _e3140;
        if _e3146 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3149 = global.member_31;
                    let _e3150 = _e3149.xyz;
                    let _e3153 = global.member_33[0u];
                    let _e3158 = global.member_31[3u];
                    let _e3167 = global.member_32[1u];
                    let _e3173 = global.member_32[0u];
                    let _e3176 = (((_e3173 * (1f - smoothstep((_e3153 * 0.5f), _e3153, abs((dot(_e3150, _e1250) - _e3158))))) * smoothstep(0.5f, 0.9f, dot(_e1257, _e3150))) * (1f - smoothstep((_e3167 * 0.5f), _e3167, _e2807)));
                    if (_e3176 <= 0f) {
                        phi_11899_ = _e3140;
                        break;
                    }
                    let _e3183 = global.member_32[3u];
                    let _e3185 = (_e1250 + ((_e1242 - (_e3150 * dot(_e1242, _e3150))) * _e3183));
                    let _e3187 = global.member_30;
                    let _e3192 = (_e3187 * vec4<f32>(_e3185.x, _e3185.y, _e3185.z, 1f));
                    let _e3204 = global.member_32[2u];
                    phi_11898_ = 0f;
                    phi_11897_ = vec3<f32>(0f, 0f, 0f);
                    phi_11896_ = 0i;
                    loop {
                        let _e3207 = phi_11898_;
                        let _e3209 = phi_11897_;
                        let _e3211 = phi_11896_;
                        local_50 = _e3209;
                        local_51 = _e3207;
                        if (_e3211 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3213 = f32(_e3211);
                            let _e3218 = (_e3213 * 2.3999631f);
                            let _e3222 = global.member_33[1u];
                            let _e3227 = ((((vec2<f32>(_e3192.x, -(_e3192.y)) / vec2(_e3192.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3218) * _e3222), sin(_e3218)) * (sqrt(((_e3213 + 0.5f) * 0.083333336f)) * (_e3204 * _e2807))));
                            let _e3229 = min(_e3227, (vec2<f32>(1f, 1f) - _e3227));
                            let _e3233 = smoothstep(0f, 0.04f, min(_e3229.x, _e3229.y));
                            let _e3235 = textureSampleLevel(global_22, global_5, clamp(_e3227, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3236 = _e3235.xyz;
                            phi_11898_ = (_e3207 + (_e3235.w * _e3233));
                            phi_11897_ = (_e3209 + ((_e3236 / (vec3<f32>(1f, 1f, 1f) - min(_e3236, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3233));
                            phi_11896_ = (_e3211 + 1i);
                        }
                    }
                    let _e3247 = local_50;
                    let _e3250 = local_51;
                    phi_11899_ = mix(_e3140, ((_e3247 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3140 * (1f - (_e3250 * 0.083333336f)))), vec3(_e3176));
                    break;
                }
            }
            let _e3258 = phi_11899_;
            phi_11923_ = _e3258;
        }
        let _e3260 = phi_11923_;
        let _e3265 = ((_e2812 * _e3138.x) + vec3(_e3138.y));
        let _e3272 = (_e2899 + (((((vec3<f32>(1f, 1f, 1f) - _e3265) * _e2810) * _e3136) + (_e3265 * _e3260)) * _e1986));
        let _e3275 = global.member_13[3u];
        phi_12133_ = _e3272;
        if (_e3275 > 0.5f) {
            let _e3278 = global.member_11;
            let _e3283 = global.member_11[3u];
            let _e3285 = global_3;
            let _e3286 = _e3285.xy;
            let _e3288 = global.member_12;
            let _e3293 = global.member_13;
            let _e3296 = clamp(floor((_e3286 * _e3288.xy)), vec2<f32>(0f, 0f), (_e3293.xy - vec2<f32>(1f, 1f)));
            let _e3301 = global.member_12[2u];
            let _e3305 = global.member_12[3u];
            let _e3310 = global.member_13[2u];
            let _e3315 = global.member_13[1u];
            let _e3321 = global.member_13[0u];
            let _e3325 = u32(((((clamp(floor(((log2(max((dot(_e3278.xyz, _e1250) + _e3283), 0.000001f)) * _e3301) + _e3305)), 0f, (_e3310 - 1f)) * _e3315) + _e3296.y) * _e3321) + _e3296.x));
            let _e3332 = global_20.member[(_e3325 >> bitcast<u32>(2i))][(_e3325 & 3u)];
            let _e3333 = (_e3332 & 65535u);
            phi_12078_ = _e3272;
            phi_11959_ = _e3333;
            loop {
                let _e3337 = phi_12078_;
                let _e3339 = phi_11959_;
                local_68 = _e3337;
                if (_e3339 < (_e3333 + (_e3332 >> bitcast<u32>(16i)))) {
                    let _e3342 = (_e3339 / 3u);
                    let _e3349 = global_21.member[(_e3342 >> bitcast<u32>(2i))][(_e3342 & 3u)];
                    let _e3355 = ((_e3349 >> bitcast<u32>(((_e3339 - (_e3342 * 3u)) * 10u))) & 1023u);
                    let _e3358 = global_16.member[_e3355];
                    let _e3360 = (_e3358.xyz - _e1250);
                    let _e3361 = dot(_e3360, _e3360);
                    let _e3363 = (_e3361 * _e3358.w);
                    let _e3366 = clamp((1f - (_e3363 * _e3363)), 0f, 1f);
                    let _e3369 = (_e3360 * inverseSqrt(max(_e3361, 0.00000001f)));
                    let _e3372 = global_18.member[_e3355];
                    let _e3375 = global_19.member[_e3355];
                    let _e3383 = clamp(((dot(-(_e3369), _e3375.xyz) * _e3372.w) + _e3375.w), 0f, 1f);
                    let _e3390 = (_e3372.xyz * ((((_e3366 * _e3366) * _e3383) * _e3383) / max(_e3361, 0.0001f)));
                    phi_12076_ = _e3390;
                    if _e1260 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3394 = global.member_21[2u];
                                let _e3395 = u32(_e3394);
                                if (_e3355 < _e3395) {
                                    let _e3399 = global.member_26[_e3355];
                                    let _e3402 = global.member_15[_e3355];
                                    let _e3411 = (_e3399.z * max((_e3402 * vec4<f32>(_e1250.x, _e1250.y, _e1250.z, 1f)).w, 0f));
                                    let _e3414 = global.member_25[0u];
                                    let _e3420 = global.member_25[1u];
                                    let _e3423 = ((_e1250 + (_e1257 * (_e3411 * _e3414))) + (_e3369 * (_e3411 * _e3420)));
                                    let _e3428 = (_e3402 * vec4<f32>(_e3423.x, _e3423.y, _e3423.z, 1f));
                                    if (_e3428.w <= 0f) {
                                        phi_11996_ = 1f;
                                        break;
                                    }
                                    let _e3433 = (_e3428.xyz / vec3(_e3428.w));
                                    let _e3435 = (_e3433.x < 0f);
                                    phi_9404_ = _e3435;
                                    if !(_e3435) {
                                        phi_9404_ = (_e3433.x > 1f);
                                    }
                                    let _e3439 = phi_9404_;
                                    phi_9411_ = _e3439;
                                    if !(_e3439) {
                                        phi_9411_ = (_e3433.y < 0f);
                                    }
                                    let _e3444 = phi_9411_;
                                    phi_9418_ = _e3444;
                                    if !(_e3444) {
                                        phi_9418_ = (_e3433.y > 1f);
                                    }
                                    let _e3449 = phi_9418_;
                                    phi_9425_ = _e3449;
                                    if !(_e3449) {
                                        phi_9425_ = (_e3433.z > 1f);
                                    }
                                    let _e3454 = phi_9425_;
                                    if _e3454 {
                                        phi_11996_ = 1f;
                                        break;
                                    }
                                    let _e3457 = _e3399.xy;
                                    let _e3459 = global.member_23;
                                    let _e3460 = _e3459.zw;
                                    let _e3463 = global.member_25[3u];
                                    let _e3465 = (_e3457 + (_e3433.xy * _e3460));
                                    let _e3467 = global.member_22;
                                    let _e3468 = _e3467.xy;
                                    let _e3469 = (_e3468 * 0.5f);
                                    let _e3470 = (_e3457 + _e3469);
                                    let _e3472 = ((_e3457 + _e3460) - _e3469);
                                    let _e3477 = vec4<f32>(_e3470.x, _e3470.y, _e3472.x, _e3472.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3481 = global.member_25[2u];
                                            let _e3482 = i32(_e3481);
                                            if (_e3482 > 0i) {
                                                let _e3489 = (fract((52.982918f * fract(dot(_e3286, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_11995_ = vec2<f32>(cos(_e3489), sin(_e3489));
                                                phi_11993_ = 0f;
                                                phi_11992_ = 0f;
                                                phi_11991_ = 0i;
                                                loop {
                                                    let _e3496 = phi_11995_;
                                                    let _e3498 = phi_11993_;
                                                    let _e3500 = phi_11992_;
                                                    let _e3502 = phi_11991_;
                                                    local_52 = _e3500;
                                                    local_53 = _e3498;
                                                    if (_e3502 < _e3482) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3506 = ((f32(_e3502) + 0.5f) * (1f / f32(_e3482)));
                                                        let _e3510 = (1f - (0.5f * _e3506));
                                                        let _e3515 = clamp((_e3465 + ((_e3496 * sqrt(_e3506)) * (_e3468 * _e3463))), _e3477.xy, _e3477.zw);
                                                        let _e3520 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3515.x, _e3515.y, _e3433.z).xy, _e3433.z);
                                                        phi_11995_ = vec2<f32>(((_e3496.x * -0.7373688f) - (_e3496.y * 0.6754903f)), ((_e3496.x * 0.6754903f) + (_e3496.y * -0.7373688f)));
                                                        phi_11993_ = (_e3498 + _e3510);
                                                        phi_11992_ = (_e3500 + (_e3510 * _e3520));
                                                        phi_11991_ = (_e3502 + 1i);
                                                    }
                                                }
                                                let _e3535 = local_52;
                                                let _e3537 = local_53;
                                                phi_11994_ = (_e3535 / _e3537);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3542 = global.member_22[2u];
                                                    let _e3543 = i32(_e3542);
                                                    if (_e3543 <= 0i) {
                                                        let _e3547 = clamp(_e3465, _e3477.xy, _e3477.zw);
                                                        let _e3552 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3547.x, _e3547.y, _e3433.z).xy, _e3433.z);
                                                        phi_11990_ = _e3552;
                                                        break;
                                                    }
                                                    let _e3554 = ((_e3465 / _e3468) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3555 = floor(_e3554);
                                                    let _e3556 = (_e3554 - _e3555);
                                                    let _e3558 = (_e3543 == 1i);
                                                    if _e3558 {
                                                        let _e3559 = (_e3556 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3559);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3559);
                                                        let _e3565 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3556) / _e3565) - vec2<f32>(1f, 1f));
                                                        let _e3569 = local_2[1i];
                                                        local_3[1i] = ((_e3556 / _e3569) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3573 = (_e3556 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3573);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3573);
                                                        let _e3581 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3556 * 2f)) / _e3581) - vec2<f32>(2f, 2f));
                                                        let _e3586 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3556) / _e3586);
                                                        let _e3589 = local_2[2i];
                                                        local_3[2i] = ((_e3556 / _e3589) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3594 = select(3i, 2i, _e3558);
                                                    phi_11983_ = 0f;
                                                    phi_11980_ = 0i;
                                                    loop {
                                                        let _e3596 = phi_11983_;
                                                        let _e3598 = phi_11980_;
                                                        local_54 = _e3596;
                                                        if (_e3598 < _e3594) {
                                                            phi_11989_ = _e3596;
                                                            phi_11986_ = 0i;
                                                            loop {
                                                                let _e3601 = phi_11989_;
                                                                let _e3603 = phi_11986_;
                                                                local_66 = _e3601;
                                                                if (_e3603 < _e3594) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3607 = local_3[_e3603][0u];
                                                                    let _e3610 = local_3[_e3598][1u];
                                                                    let _e3616 = clamp((_e3468 * ((_e3555 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3607, _e3610))), _e3477.xy, _e3477.zw);
                                                                    let _e3619 = local_2[_e3603][0u];
                                                                    let _e3622 = local_2[_e3598][1u];
                                                                    let _e3628 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3616.x, _e3616.y, _e3433.z).xy, _e3433.z);
                                                                    phi_11989_ = (_e3601 + ((_e3619 * _e3622) * _e3628));
                                                                    phi_11986_ = (_e3603 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4282 = local_66;
                                                            phi_11983_ = _e4282;
                                                            phi_11980_ = (_e3598 + 1i);
                                                        }
                                                    }
                                                    let _e3634 = local_54;
                                                    phi_11990_ = (_e3634 * select(0.0069444445f, 0.0625f, _e3558));
                                                    break;
                                                }
                                            }
                                            let _e3637 = phi_11990_;
                                            phi_11994_ = _e3637;
                                            break;
                                        }
                                    }
                                    let _e3639 = phi_11994_;
                                    phi_11996_ = _e3639;
                                    break;
                                }
                                let _e3640 = (_e3355 - _e3395);
                                let _e3643 = global.member_21[3u];
                                if (_e3640 >= u32(_e3643)) {
                                    phi_11996_ = 1f;
                                    break;
                                }
                                let _e3648 = global.member_27[_e3640];
                                let _e3651 = global.member_28[_e3640];
                                let _e3653 = _e3648.xyz;
                                let _e3656 = (_e3648.w * length((_e1250 - _e3653)));
                                let _e3659 = global.member_25[0u];
                                let _e3665 = global.member_25[1u];
                                let _e3669 = (((_e1250 + (_e1257 * (_e3656 * _e3659))) + (_e3369 * (_e3656 * _e3665))) - _e3653);
                                let _e3670 = abs(_e3669);
                                let _e3673 = (_e3670.x >= _e3670.y);
                                phi_9497_ = _e3673;
                                if _e3673 {
                                    phi_9497_ = (_e3670.x >= _e3670.z);
                                }
                                let _e3677 = phi_9497_;
                                if _e3677 {
                                    phi_11962_ = select(1i, 0i, (_e3669.x > 0f));
                                    phi_11960_ = _e3670.x;
                                } else {
                                    let _e3682 = (_e3670.y >= _e3670.z);
                                    if _e3682 {
                                        phi_11963_ = select(3i, 2i, (_e3669.y > 0f));
                                    } else {
                                        phi_11963_ = select(5i, 4i, (_e3669.z > 0f));
                                    }
                                    let _e3690 = phi_11963_;
                                    phi_11962_ = _e3690;
                                    phi_11960_ = select(_e3670.z, _e3670.y, _e3682);
                                }
                                let _e3693 = phi_11962_;
                                let _e3695 = phi_11960_;
                                if (_e3695 <= 0f) {
                                    phi_11996_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3698 = local_4[_e3693];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3701 = local_5[_e3693];
                                let _e3706 = global.member_24[2u];
                                let _e3709 = (vec2<f32>(dot(_e3669, _e3698), dot(_e3669, _e3701)) / vec2((_e3695 * _e3706)));
                                let _e3713 = (_e3651.z + (_e3651.w / _e3695));
                                if (_e3713 > 1f) {
                                    phi_11996_ = 1f;
                                    break;
                                }
                                let _e3728 = global.member_24;
                                let _e3729 = _e3728.xy;
                                let _e3731 = (_e3651.xy + (vec2<f32>(f32((_e3693 - (i32(floor((f32(_e3693) / f32(3i)))) * 3i))), f32((_e3693 / 3i))) * _e3729));
                                let _e3741 = global.member_25[3u];
                                let _e3743 = (_e3731 + (vec2<f32>((0.5f + (0.5f * _e3709.x)), (0.5f - (0.5f * _e3709.y))) * _e3729));
                                let _e3745 = global.member_22;
                                let _e3746 = _e3745.xy;
                                let _e3747 = (_e3746 * 0.5f);
                                let _e3748 = (_e3731 + _e3747);
                                let _e3750 = ((_e3731 + _e3729) - _e3747);
                                let _e3755 = vec4<f32>(_e3748.x, _e3748.y, _e3750.x, _e3750.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3759 = global.member_25[2u];
                                        let _e3760 = i32(_e3759);
                                        if (_e3760 > 0i) {
                                            let _e3767 = (fract((52.982918f * fract(dot(_e3286, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11979_ = vec2<f32>(cos(_e3767), sin(_e3767));
                                            phi_11977_ = 0f;
                                            phi_11976_ = 0f;
                                            phi_11975_ = 0i;
                                            loop {
                                                let _e3774 = phi_11979_;
                                                let _e3776 = phi_11977_;
                                                let _e3778 = phi_11976_;
                                                let _e3780 = phi_11975_;
                                                local_55 = _e3778;
                                                local_56 = _e3776;
                                                if (_e3780 < _e3760) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3784 = ((f32(_e3780) + 0.5f) * (1f / f32(_e3760)));
                                                    let _e3788 = (1f - (0.5f * _e3784));
                                                    let _e3793 = clamp((_e3743 + ((_e3774 * sqrt(_e3784)) * (_e3746 * _e3741))), _e3755.xy, _e3755.zw);
                                                    let _e3798 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3793.x, _e3793.y, _e3713).xy, _e3713);
                                                    phi_11979_ = vec2<f32>(((_e3774.x * -0.7373688f) - (_e3774.y * 0.6754903f)), ((_e3774.x * 0.6754903f) + (_e3774.y * -0.7373688f)));
                                                    phi_11977_ = (_e3776 + _e3788);
                                                    phi_11976_ = (_e3778 + (_e3788 * _e3798));
                                                    phi_11975_ = (_e3780 + 1i);
                                                }
                                            }
                                            let _e3813 = local_55;
                                            let _e3815 = local_56;
                                            phi_11978_ = (_e3813 / _e3815);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3820 = global.member_22[2u];
                                                let _e3821 = i32(_e3820);
                                                if (_e3821 <= 0i) {
                                                    let _e3825 = clamp(_e3743, _e3755.xy, _e3755.zw);
                                                    let _e3830 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3825.x, _e3825.y, _e3713).xy, _e3713);
                                                    phi_11974_ = _e3830;
                                                    break;
                                                }
                                                let _e3832 = ((_e3743 / _e3746) + vec2<f32>(0.5f, 0.5f));
                                                let _e3833 = floor(_e3832);
                                                let _e3834 = (_e3832 - _e3833);
                                                let _e3836 = (_e3821 == 1i);
                                                if _e3836 {
                                                    let _e3837 = (_e3834 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3837);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3837);
                                                    let _e3843 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3834) / _e3843) - vec2<f32>(1f, 1f));
                                                    let _e3847 = local[1i];
                                                    local_1[1i] = ((_e3834 / _e3847) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3851 = (_e3834 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3851);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3851);
                                                    let _e3859 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3834 * 2f)) / _e3859) - vec2<f32>(2f, 2f));
                                                    let _e3864 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3834) / _e3864);
                                                    let _e3867 = local[2i];
                                                    local_1[2i] = ((_e3834 / _e3867) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3872 = select(3i, 2i, _e3836);
                                                phi_11967_ = 0f;
                                                phi_11964_ = 0i;
                                                loop {
                                                    let _e3874 = phi_11967_;
                                                    let _e3876 = phi_11964_;
                                                    local_57 = _e3874;
                                                    if (_e3876 < _e3872) {
                                                        phi_11973_ = _e3874;
                                                        phi_11970_ = 0i;
                                                        loop {
                                                            let _e3879 = phi_11973_;
                                                            let _e3881 = phi_11970_;
                                                            local_67 = _e3879;
                                                            if (_e3881 < _e3872) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3885 = local_1[_e3881][0u];
                                                                let _e3888 = local_1[_e3876][1u];
                                                                let _e3894 = clamp((_e3746 * ((_e3833 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3885, _e3888))), _e3755.xy, _e3755.zw);
                                                                let _e3897 = local[_e3881][0u];
                                                                let _e3900 = local[_e3876][1u];
                                                                let _e3906 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3894.x, _e3894.y, _e3713).xy, _e3713);
                                                                phi_11973_ = (_e3879 + ((_e3897 * _e3900) * _e3906));
                                                                phi_11970_ = (_e3881 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4301 = local_67;
                                                        phi_11967_ = _e4301;
                                                        phi_11964_ = (_e3876 + 1i);
                                                    }
                                                }
                                                let _e3912 = local_57;
                                                phi_11974_ = (_e3912 * select(0.0069444445f, 0.0625f, _e3836));
                                                break;
                                            }
                                        }
                                        let _e3915 = phi_11974_;
                                        phi_11978_ = _e3915;
                                        break;
                                    }
                                }
                                let _e3917 = phi_11978_;
                                phi_11996_ = _e3917;
                                break;
                            }
                        }
                        let _e3919 = phi_11996_;
                        phi_12076_ = (_e3390 * _e3919);
                    }
                    let _e3922 = phi_12076_;
                    let _e3924 = normalize((_e3369 + _e1252));
                    let _e3926 = clamp(dot(_e1242, _e3369), 0f, 1f);
                    let _e3928 = clamp(dot(_e1242, _e3924), 0f, 1f);
                    let _e3934 = (_e2812 + (_e2849 * pow((1f - clamp(dot(_e1252, _e3924), 0f, 1f)), 5f)));
                    let _e3937 = (((_e3928 * _e3928) * _e2854) + 1f);
                    local_65 = (_e3337 + (((((vec3<f32>(1f, 1f, 1f) - _e3934) * _e2810) + ((_e3934 * ((_e2852 / ((3.1415927f * _e3937) * _e3937)) * (0.5f / max(((_e3926 * _e2864) + (_e2844 * sqrt((((_e3926 * _e3926) * _e2861) + _e2852)))), 0.00001f)))) * 3.1415927f)) * _e3926) * _e3922));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4268 = local_65;
                    phi_12078_ = _e4268;
                    phi_11959_ = (_e3339 + bitcast<u32>(1i));
                }
            }
            let _e4312 = local_68;
            phi_12133_ = _e4312;
        }
        let _e3962 = phi_12133_;
        phi_12130_ = _e3962;
    }
    let _e3964 = phi_12130_;
    let _e3967 = global_8.member_1[1u];
    let _e3971 = global_8.member_5;
    let _e3973 = textureSample(global_31, global_5, _e264);
    let _e3976 = global_28;
    let _e3981 = global_30[2u];
    let _e3985 = -(length(_e1251));
    let _e3988 = global.member_7[3u];
    let _e3994 = global.member_9[3u];
    phi_12179_ = (1f - exp((_e3985 * _e3988)));
    if (_e3994 != 0f) {
        let _e3998 = (_e3994 * (_e1250 - _e1249).y);
        if (abs(_e3998) < 0.0001f) {
            phi_12176_ = (1f - (0.5f * _e3998));
        } else {
            phi_12176_ = ((1f - exp(min(-(_e3998), 60f))) / _e3998);
        }
        let _e4009 = phi_12176_;
        let _e4013 = global.member_6[1u];
        let _e4016 = global.member_6[3u];
        phi_12179_ = (1f - exp(((_e3985 * (_e3988 * exp(min((-(_e3994) * (_e4013 - _e4016)), 30f)))) * _e4009)));
    }
    let _e4027 = phi_12179_;
    let _e4029 = global.member_7;
    let _e4032 = mix((mix(_e3964, _e1892, vec3(_e3967)) + (((_e3971.xyz * _e3973.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3976.yzw)) * _e3981)), _e4029.xyz, vec3(_e4027));
    let _e4035 = global.member_33[3u];
    phi_12180_ = _e4032;
    if (_e4035 > 0.5f) {
        phi_12180_ = (_e4032 / (vec3<f32>(1f, 1f, 1f) + _e4032));
    }
    let _e4040 = phi_12180_;
    global_32 = vec4<f32>(_e4040.x, _e4040.y, _e4040.z, (_e441 * _e446));
    let _e4045 = global_34;
    let _e4046 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4046.w <= 0f) {
                phi_12296_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12296_ = (((_e4046.xy / vec2(_e4046.w)) - (_e4045.xy / vec2(_e4045.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4060 = phi_12296_;
    global_33 = _e4060;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @location(9) param_10: vec4<f32>, @builtin(front_facing) param_11: bool, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    global_12 = param_4;
    global_13 = param_5;
    global_14 = param_6;
    global_17 = param_7;
    global_23 = param_8;
    global_25 = param_9;
    global_26 = param_10;
    global_27 = param_11;
    global_28 = param_12;
    global_30 = param_13;
    global_34 = param_14;
    global_35 = param_15;
    function_();
    let _e34 = global_32;
    let _e35 = global_33;
    return FragmentOutput(_e34, _e35);
}

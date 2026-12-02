// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: f881ec5f27f8cadd
// glsl-fnv1a64: 1435de29f742ccf0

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

struct type_36 {
    member: array<u32>,
}

struct type_43 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_49 {
    member: array<vec4<f32>, 1024>,
}

struct type_53 {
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
@group(2) @binding(26) 
var<storage> global_4: type_36;
@group(2) @binding(14) 
var global_5: texture_2d<f32>;
@group(2) @binding(17) 
var global_6: sampler;
@group(2) @binding(15) 
var global_7: texture_2d<f32>;
@group(2) @binding(23) 
var global_8: sampler;
@group(2) @binding(2) 
var<uniform> global_9: type_43;
var<private> global_10: vec3<f32>;
var<private> global_11: vec4<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
@group(2) @binding(11) 
var global_16: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_17: type_49;
var<private> global_18: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_19: type_49;
@group(2) @binding(5) 
var<uniform> global_20: type_49;
@group(2) @binding(6) 
var<uniform> global_21: type_53;
@group(2) @binding(7) 
var<uniform> global_22: type_53;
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
    var phi_11226_: vec2<f32>;
    var phi_11227_: vec2<f32>;
    var phi_11228_: vec2<f32>;
    var phi_11229_: vec2<f32>;
    var phi_11230_: vec2<f32>;
    var phi_11231_: vec2<f32>;
    var phi_11232_: vec2<f32>;
    var phi_11233_: vec2<f32>;
    var phi_11234_: vec2<f32>;
    var phi_11235_: vec4<f32>;
    var phi_11236_: vec4<f32>;
    var phi_11237_: vec4<f32>;
    var phi_11408_: vec4<f32>;
    var phi_11386_: vec2<f32>;
    var phi_11359_: vec4<f32>;
    var phi_11339_: vec2<f32>;
    var phi_11314_: vec4<f32>;
    var phi_11295_: vec2<f32>;
    var phi_11276_: vec3<f32>;
    var phi_11256_: vec3<f32>;
    var phi_11238_: vec4<f32>;
    var phi_11241_: vec3<f32>;
    var phi_11239_: f32;
    var local_22: vec3<f32>;
    var phi_12230_: vec2<f32>;
    var phi_12157_: f32;
    var phi_11577_: vec3<f32>;
    var phi_11244_: vec3<f32>;
    var phi_11271_: vec3<f32>;
    var phi_12041_: vec4<f32>;
    var phi_11253_: vec3<f32>;
    var phi_11245_: vec3<f32>;
    var phi_11326_: vec2<f32>;
    var phi_11327_: vec3<f32>;
    var phi_11377_: vec3<f32>;
    var phi_11370_: vec2<f32>;
    var phi_11371_: vec3<f32>;
    var phi_11426_: vec3<f32>;
    var phi_11419_: vec2<f32>;
    var phi_11420_: vec3<f32>;
    var phi_11427_: vec3<f32>;
    var phi_11247_: vec2<f32>;
    var phi_11248_: vec3<f32>;
    var phi_11433_: vec3<f32>;
    var phi_11432_: vec3<f32>;
    var phi_11431_: vec3<f32>;
    var phi_11428_: f32;
    var phi_3465_: bool;
    var phi_12315_: vec3<f32>;
    var phi_11434_: i32;
    var phi_5976_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11436_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6166_: bool;
    var phi_6173_: bool;
    var phi_6180_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11453_: vec2<f32>;
    var phi_11451_: f32;
    var phi_11450_: f32;
    var phi_11449_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11441_: f32;
    var phi_11438_: i32;
    var phi_11447_: f32;
    var phi_11444_: i32;
    var local_33: f32;
    var phi_11448_: f32;
    var phi_11452_: f32;
    var phi_11454_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11465_: f32;
    var phi_6652_: bool;
    var phi_6659_: bool;
    var phi_6666_: bool;
    var local_38: f32;
    var phi_11483_: vec2<f32>;
    var phi_11481_: f32;
    var phi_11480_: f32;
    var phi_11479_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11471_: f32;
    var phi_11468_: i32;
    var phi_11477_: f32;
    var phi_11474_: i32;
    var local_41: f32;
    var phi_11478_: f32;
    var phi_11482_: f32;
    var phi_11484_: f32;
    var phi_11510_: f32;
    var phi_11507_: vec3<f32>;
    var phi_11509_: f32;
    var phi_11506_: vec3<f32>;
    var phi_11512_: vec3<f32>;
    var phi_11511_: f32;
    var local_42: f32;
    var phi_11542_: f32;
    var phi_11541_: f32;
    var phi_11540_: i32;
    var phi_11552_: f32;
    var phi_11548_: f32;
    var phi_11543_: i32;
    var phi_7149_: bool;
    var phi_7157_: bool;
    var local_43: f32;
    var phi_7194_: bool;
    var phi_12871_: f32;
    var phi_12870_: f32;
    var local_44: f32;
    var local_45: f32;
    var local_46: f32;
    var phi_11557_: f32;
    var phi_12377_: f32;
    var phi_12376_: f32;
    var phi_12296_: vec3<f32>;
    var phi_11883_: vec4<f32>;
    var phi_11985_: vec4<f32>;
    var phi_11986_: vec4<f32>;
    var phi_11987_: vec4<f32>;
    var phi_11988_: f32;
    var phi_12013_: vec4<f32>;
    var phi_12025_: vec4<f32>;
    var phi_12026_: vec4<f32>;
    var phi_12027_: vec4<f32>;
    var phi_12094_: f32;
    var phi_12479_: f32;
    var phi_12658_: vec3<f32>;
    var phi_12657_: i32;
    var local_47: vec3<f32>;
    var phi_12659_: vec3<f32>;
    var phi_12669_: vec3<f32>;
    var phi_12666_: u32;
    var phi_7750_: bool;
    var phi_7757_: bool;
    var phi_7764_: bool;
    var phi_7771_: bool;
    var phi_12754_: vec2<f32>;
    var phi_12752_: f32;
    var phi_12751_: f32;
    var phi_12750_: i32;
    var local_48: f32;
    var local_49: f32;
    var phi_12742_: f32;
    var phi_12739_: i32;
    var phi_12748_: f32;
    var phi_12745_: i32;
    var local_50: f32;
    var phi_12749_: f32;
    var phi_12753_: f32;
    var phi_7843_: bool;
    var phi_12722_: i32;
    var phi_12721_: i32;
    var phi_12719_: f32;
    var phi_12738_: vec2<f32>;
    var phi_12736_: f32;
    var phi_12735_: f32;
    var phi_12734_: i32;
    var local_51: f32;
    var local_52: f32;
    var phi_12726_: f32;
    var phi_12723_: i32;
    var phi_12732_: f32;
    var phi_12729_: i32;
    var local_53: f32;
    var phi_12733_: f32;
    var phi_12737_: f32;
    var phi_12755_: f32;
    var phi_12821_: vec3<f32>;
    var phi_12668_: vec3<f32>;
    var phi_12124_: vec4<f32>;
    var phi_12138_: vec4<f32>;
    var phi_12139_: vec4<f32>;
    var phi_12140_: vec4<f32>;
    var phi_12305_: f32;
    var phi_12287_: f32;
    var phi_12361_: vec3<f32>;
    var phi_12360_: vec3<f32>;
    var phi_12365_: f32;
    var phi_12364_: f32;
    var phi_12493_: vec3<f32>;
    var phi_12397_: vec3<f32>;
    var phi_12396_: i32;
    var local_54: vec3<f32>;
    var phi_12400_: i32;
    var phi_12401_: i32;
    var phi_12407_: i32;
    var phi_12408_: i32;
    var phi_12451_: vec3<f32>;
    var phi_12439_: vec2<f32>;
    var phi_12415_: vec3<f32>;
    var phi_3998_: bool;
    var phi_12435_: f32;
    var phi_12434_: vec3<f32>;
    var phi_12433_: i32;
    var local_55: vec3<f32>;
    var local_56: f32;
    var phi_12436_: vec3<f32>;
    var phi_12460_: vec3<f32>;
    var phi_12615_: vec3<f32>;
    var phi_12496_: u32;
    var phi_9799_: bool;
    var phi_9806_: bool;
    var phi_9813_: bool;
    var phi_9820_: bool;
    var phi_12532_: vec2<f32>;
    var phi_12530_: f32;
    var phi_12529_: f32;
    var phi_12528_: i32;
    var local_57: f32;
    var local_58: f32;
    var phi_12520_: f32;
    var phi_12517_: i32;
    var phi_12526_: f32;
    var phi_12523_: i32;
    var local_59: f32;
    var phi_12527_: f32;
    var phi_12531_: f32;
    var phi_9892_: bool;
    var phi_12500_: i32;
    var phi_12499_: i32;
    var phi_12497_: f32;
    var phi_12516_: vec2<f32>;
    var phi_12514_: f32;
    var phi_12513_: f32;
    var phi_12512_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_12504_: f32;
    var phi_12501_: i32;
    var phi_12510_: f32;
    var phi_12507_: i32;
    var local_62: f32;
    var phi_12511_: f32;
    var phi_12515_: f32;
    var phi_12533_: f32;
    var phi_12613_: vec3<f32>;
    var phi_12670_: vec3<f32>;
    var phi_12667_: vec3<f32>;
    var phi_12713_: f32;
    var phi_12716_: f32;
    var phi_12717_: vec3<f32>;
    var phi_12718_: vec2<f32>;
    var local_63: vec2<f32>;
    var local_64: f32;
    var local_65: f32;
    var local_66: f32;
    var local_67: f32;
    var local_68: vec3<f32>;
    var local_69: f32;
    var local_70: f32;
    var local_71: vec3<f32>;
    var local_72: vec3<f32>;
    var local_73: f32;
    var local_74: f32;
    var local_75: vec3<f32>;

    let _e259 = global_9.member_2;
    let _e261 = global_24;
    let _e265 = global_9.member_2[2u];
    let _e268 = global_9.member_3;
    let _e273 = global_9.member_3[2u];
    let _e275 = vec2<f32>((dot(_e259.xy, _e261) + _e265), (dot(_e268.xy, _e261) + _e273));
    let _e278 = global_9.member_7[0u];
    let _e279 = (_e278 > 0f);
    if _e279 {
        let _e282 = global_9.member_7[1u];
        let _e283 = global_13;
        let _e284 = global_14;
        let _e285 = global_15;
        let _e288 = global_10;
        let _e291 = normalize((transpose(mat3x3<f32>(_e283, _e284, _e285)) * normalize(_e288)));
        let _e294 = max((abs(_e291) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e295 = (_e294 * _e294);
        let _e303 = (_e295 / vec3(max(((_e295.x + _e295.y) + _e295.z), 0.00000001f)));
        let _e304 = global_12;
        let _e305 = (_e304 * _e278);
        let _e306 = dpdx(_e304);
        let _e307 = (_e306 * _e278);
        let _e308 = dpdy(_e304);
        let _e309 = (_e308 * _e278);
        let _e311 = global_9.member_7;
        let _e312 = _e311.zw;
        let _e315 = ((_e282 > 0.5f) && (_e282 < 1.5f));
        if _e315 {
            phi_11226_ = _e305.yz;
        } else {
            phi_11226_ = vec2<f32>(_e305.z, -(_e305.y));
        }
        let _e322 = phi_11226_;
        let _e323 = (_e322 + _e312);
        let _e324 = (_e282 > 1.5f);
        if _e324 {
            phi_11227_ = _e305.zx;
        } else {
            phi_11227_ = _e305.xz;
        }
        let _e328 = phi_11227_;
        let _e329 = (_e328 + _e312);
        if _e315 {
            phi_11228_ = _e305.yx;
        } else {
            phi_11228_ = vec2<f32>(_e305.x, -(_e305.y));
        }
        let _e336 = phi_11228_;
        let _e337 = (_e336 + _e312);
        if _e315 {
            phi_11229_ = _e307.yz;
        } else {
            phi_11229_ = vec2<f32>(_e307.z, -(_e307.y));
        }
        let _e344 = phi_11229_;
        if _e315 {
            phi_11230_ = _e309.yz;
        } else {
            phi_11230_ = vec2<f32>(_e309.z, -(_e309.y));
        }
        let _e351 = phi_11230_;
        let _e356 = vec4<f32>(_e344.x, _e344.y, _e351.x, _e351.y);
        if _e324 {
            phi_11231_ = _e307.zx;
        } else {
            phi_11231_ = _e307.xz;
        }
        let _e360 = phi_11231_;
        if _e324 {
            phi_11232_ = _e309.zx;
        } else {
            phi_11232_ = _e309.xz;
        }
        let _e364 = phi_11232_;
        let _e369 = vec4<f32>(_e360.x, _e360.y, _e364.x, _e364.y);
        if _e315 {
            phi_11233_ = _e307.yx;
        } else {
            phi_11233_ = vec2<f32>(_e307.x, -(_e307.y));
        }
        let _e376 = phi_11233_;
        if _e315 {
            phi_11234_ = _e309.yx;
        } else {
            phi_11234_ = vec2<f32>(_e309.x, -(_e309.y));
        }
        let _e383 = phi_11234_;
        let _e388 = vec4<f32>(_e376.x, _e376.y, _e383.x, _e383.y);
        phi_11235_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e303.x > 0f) {
            let _e393 = textureSampleGrad(global_25, global_6, _e323, _e356.xy, _e356.zw);
            phi_11235_ = (_e393 * _e303.x);
        }
        let _e396 = phi_11235_;
        phi_11236_ = _e396;
        if (_e303.y > 0f) {
            let _e401 = textureSampleGrad(global_25, global_6, _e329, _e369.xy, _e369.zw);
            phi_11236_ = (_e396 + (_e401 * _e303.y));
        }
        let _e405 = phi_11236_;
        phi_11237_ = _e405;
        if (_e303.z > 0f) {
            let _e410 = textureSampleGrad(global_25, global_6, _e337, _e388.xy, _e388.zw);
            phi_11237_ = (_e405 + (_e410 * _e303.z));
        }
        let _e414 = phi_11237_;
        phi_11408_ = _e388;
        phi_11386_ = _e337;
        phi_11359_ = _e369;
        phi_11339_ = _e329;
        phi_11314_ = _e356;
        phi_11295_ = _e323;
        phi_11276_ = _e303;
        phi_11256_ = _e291;
        phi_11238_ = _e414;
    } else {
        let _e415 = textureSample(global_25, global_6, _e275);
        phi_11408_ = vec4<f32>();
        phi_11386_ = vec2<f32>();
        phi_11359_ = vec4<f32>();
        phi_11339_ = vec2<f32>();
        phi_11314_ = vec4<f32>();
        phi_11295_ = vec2<f32>();
        phi_11276_ = vec3<f32>();
        phi_11256_ = vec3<f32>();
        phi_11238_ = _e415;
    }
    let _e417 = phi_11408_;
    let _e419 = phi_11386_;
    let _e421 = phi_11359_;
    let _e423 = phi_11339_;
    let _e425 = phi_11314_;
    let _e427 = phi_11295_;
    let _e429 = phi_11276_;
    let _e431 = phi_11256_;
    let _e433 = phi_11238_;
    let _e434 = global_26;
    let _e435 = _e434.xyz;
    let _e437 = global_9.member;
    let _e440 = _e433.xyz;
    let _e443 = global_26[3u];
    let _e446 = global_9.member[3u];
    let _e450 = global_27;
    let _e452 = (((_e435 * _e437.xyz) * _e440) * _e450.xyz);
    let _e454 = global_27[3u];
    let _e458 = global_9.member_1[0u];
    phi_11241_ = _e452;
    if (_e458 > 0.5f) {
        let _e460 = global_18;
        let _e463 = floor((_e460.xz * vec2<f32>(0.5f, 0.5f)));
        let _e467 = abs((_e463.x + _e463.y));
        phi_11241_ = (_e452 * select(0.75f, 1f, ((_e467 - (floor((_e467 / 2f)) * 2f)) < 0.5f)));
    }
    let _e476 = phi_11241_;
    let _e479 = global_9.member_3[3u];
    phi_12230_ = vec2<f32>(0f, 0f);
    phi_12157_ = 0f;
    phi_11577_ = _e476;
    if (_e479 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e484 = global_9.member_2[3u];
                let _e486 = vec4<f32>(_e484, _e479, 0f, 0f).xyy;
                let _e488 = floor((_e486 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e490 = (_e486 - (_e488 * 65536f));
                let _e492 = floor((_e490 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e494 = (_e490 - (_e492 * 256f));
                let _e506 = (_e488.y - 128f);
                let _e513 = (floor((_e506 * 0.03125f)) * 0.33333334f);
                let _e517 = global_10;
                let _e518 = normalize(_e517);
                let _e519 = global_11;
                let _e520 = _e519.xyz;
                let _e521 = dot(_e518, _e520);
                let _e527 = ((_e521 / max(length((_e520 - (_e518 * _e521))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e494.x, _e492.x, _e488.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_63 = (vec2<f32>(_e494.y, _e492.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e527) < -2f) {
                    phi_11239_ = 0f;
                    break;
                }
                let _e530 = global_12;
                let _e531 = (_e530 * (4f * exp2(((_e506 - (floor((_e506 / 32f)) * 32f)) * 0.33333334f))));
                let _e532 = floor(_e531);
                let _e533 = (_e531 - _e532);
                let _e537 = ((_e533 * _e533) * (vec3<f32>(3f, 3f, 3f) - (_e533 * 2f)));
                let _e539 = bitcast<vec3<u32>>(vec3<i32>(_e532));
                let _e548 = ((((_e539.x * 1597334677u) ^ (_e539.y * 3812015801u)) ^ (_e539.z * 2798796415u)) * 1597334677u);
                let _e557 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(1f, 0f, 0f))));
                let _e566 = ((((_e557.x * 1597334677u) ^ (_e557.y * 3812015801u)) ^ (_e557.z * 2798796415u)) * 1597334677u);
                let _e577 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(0f, 1f, 0f))));
                let _e586 = ((((_e577.x * 1597334677u) ^ (_e577.y * 3812015801u)) ^ (_e577.z * 2798796415u)) * 1597334677u);
                let _e595 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(1f, 1f, 0f))));
                let _e604 = ((((_e595.x * 1597334677u) ^ (_e595.y * 3812015801u)) ^ (_e595.z * 2798796415u)) * 1597334677u);
                let _e616 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(0f, 0f, 1f))));
                let _e625 = ((((_e616.x * 1597334677u) ^ (_e616.y * 3812015801u)) ^ (_e616.z * 2798796415u)) * 1597334677u);
                let _e634 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(1f, 0f, 1f))));
                let _e643 = ((((_e634.x * 1597334677u) ^ (_e634.y * 3812015801u)) ^ (_e634.z * 2798796415u)) * 1597334677u);
                let _e653 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(0f, 1f, 1f))));
                let _e662 = ((((_e653.x * 1597334677u) ^ (_e653.y * 3812015801u)) ^ (_e653.z * 2798796415u)) * 1597334677u);
                let _e671 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(1f, 1f, 1f))));
                let _e680 = ((((_e671.x * 1597334677u) ^ (_e671.y * 3812015801u)) ^ (_e671.z * 2798796415u)) * 1597334677u);
                let _e693 = ((_e531 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e694 = floor(_e693);
                let _e695 = (_e693 - _e694);
                let _e699 = ((_e695 * _e695) * (vec3<f32>(3f, 3f, 3f) - (_e695 * 2f)));
                let _e701 = bitcast<vec3<u32>>(vec3<i32>(_e694));
                let _e710 = ((((_e701.x * 1597334677u) ^ (_e701.y * 3812015801u)) ^ (_e701.z * 2798796415u)) * 1597334677u);
                let _e719 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(1f, 0f, 0f))));
                let _e728 = ((((_e719.x * 1597334677u) ^ (_e719.y * 3812015801u)) ^ (_e719.z * 2798796415u)) * 1597334677u);
                let _e739 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(0f, 1f, 0f))));
                let _e748 = ((((_e739.x * 1597334677u) ^ (_e739.y * 3812015801u)) ^ (_e739.z * 2798796415u)) * 1597334677u);
                let _e757 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(1f, 1f, 0f))));
                let _e766 = ((((_e757.x * 1597334677u) ^ (_e757.y * 3812015801u)) ^ (_e757.z * 2798796415u)) * 1597334677u);
                let _e778 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(0f, 0f, 1f))));
                let _e787 = ((((_e778.x * 1597334677u) ^ (_e778.y * 3812015801u)) ^ (_e778.z * 2798796415u)) * 1597334677u);
                let _e796 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(1f, 0f, 1f))));
                let _e805 = ((((_e796.x * 1597334677u) ^ (_e796.y * 3812015801u)) ^ (_e796.z * 2798796415u)) * 1597334677u);
                let _e815 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(0f, 1f, 1f))));
                let _e824 = ((((_e815.x * 1597334677u) ^ (_e815.y * 3812015801u)) ^ (_e815.z * 2798796415u)) * 1597334677u);
                let _e833 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(1f, 1f, 1f))));
                let _e842 = ((((_e833.x * 1597334677u) ^ (_e833.y * 3812015801u)) ^ (_e833.z * 2798796415u)) * 1597334677u);
                let _e855 = mix(0.45f, 0.05f, _e513);
                phi_11239_ = smoothstep(-(_e855), _e855, ((_e527 + -24.45f) + ((((mix(mix(mix((f32(((_e548 ^ (_e548 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e566 ^ (_e566 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e537.x), mix((f32(((_e586 ^ (_e586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e604 ^ (_e604 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e537.x), _e537.y), mix(mix((f32(((_e625 ^ (_e625 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e643 ^ (_e643 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e537.x), mix((f32(((_e662 ^ (_e662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e680 ^ (_e680 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e537.x), _e537.y), _e537.z) * 0.65f) + (mix(mix(mix((f32(((_e710 ^ (_e710 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e728 ^ (_e728 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e699.x), mix((f32(((_e748 ^ (_e748 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e766 ^ (_e766 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e699.x), _e699.y), mix(mix((f32(((_e787 ^ (_e787 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e805 ^ (_e805 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e699.x), mix((f32(((_e824 ^ (_e824 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e842 ^ (_e842 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e699.x), _e699.y), _e699.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e513))));
                break;
            }
        }
        let _e864 = phi_11239_;
        let _e866 = local_22;
        let _e4240 = local_63;
        phi_12230_ = _e4240;
        phi_12157_ = _e864;
        phi_11577_ = mix(_e476, ((_e435 * _e866) * mix(vec3<f32>(1f, 1f, 1f), (_e440 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e864));
    }
    let _e874 = phi_12230_;
    let _e876 = phi_12157_;
    let _e878 = phi_11577_;
    let _e879 = global_10;
    let _e880 = normalize(_e879);
    let _e883 = global_9.member_6[3u];
    let _e884 = (_e883 < -0.5f);
    phi_12041_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_11253_ = _e431;
    phi_11245_ = _e880;
    if _e884 {
        let _e885 = textureSample(global_23, global_6, _e261);
        let _e886 = global_11;
        let _e887 = _e886.xyz;
        let _e890 = (_e887 - (_e880 * dot(_e880, _e887)));
        phi_11244_ = _e880;
        if (dot(_e890, _e890) > 0.000000000001f) {
            let _e893 = normalize(_e890);
            let _e896 = global_11[3u];
            phi_11244_ = normalize((((_e893 * ((_e885.x * 2f) - 1f)) + ((cross(_e880, _e893) * select(1f, -1f, (_e896 < 0f))) * ((_e885.y * 2f) - 1f))) + (_e880 * ((_e885.z * 2f) - 1f))));
        }
        let _e916 = phi_11244_;
        phi_11271_ = _e431;
        if _e279 {
            let _e917 = global_13;
            let _e918 = global_14;
            let _e919 = global_15;
            phi_11271_ = normalize((transpose(mat3x3<f32>(_e917, _e918, _e919)) * _e916));
        }
        let _e925 = phi_11271_;
        phi_12041_ = _e885;
        phi_11253_ = _e925;
        phi_11245_ = _e916;
    }
    let _e927 = phi_12041_;
    let _e929 = phi_11253_;
    let _e931 = phi_11245_;
    let _e934 = global_9.member_6[1u];
    let _e935 = (_e934 > 0.5f);
    if (_e935 && _e279) {
        let _e939 = global_9.member_7[1u];
        let _e942 = ((_e939 > 0.5f) && (_e939 < 1.5f));
        let _e944 = sign((_e929 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_11377_ = vec3<f32>(0f, 0f, 0f);
        if (_e429.x > 0f) {
            let _e947 = vec3(_e942);
            let _e948 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e947);
            let _e949 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e947);
            let _e951 = vec3<f32>(_e944.x, 0f, 0f);
            let _e954 = textureSampleGrad(global_16, global_6, _e427, _e425.xy, _e425.zw);
            let _e957 = global_9.member_6[2u];
            if (_e957 > 0.5f) {
                if (_e957 > 1.5f) {
                    phi_11326_ = _e954.xw;
                } else {
                    phi_11326_ = _e954.xy;
                }
                let _e963 = phi_11326_;
                let _e965 = ((_e963 * 2f) - vec2<f32>(1f, 1f));
                phi_11327_ = vec3<f32>(_e965.x, _e965.y, sqrt(clamp((1f - dot(_e965, _e965)), 0f, 1f)));
            } else {
                phi_11327_ = ((_e954.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e977 = phi_11327_;
            let _e980 = global_9.member_4[2u];
            let _e982 = (_e977.xy * _e980);
            let _e987 = vec3<f32>(_e982.x, _e977.y, _e977.z);
            let _e997 = (vec3<f32>(dot(_e929, _e948), dot(_e929, _e949), dot(_e929, _e951)) + vec3<f32>(0f, 0f, 1f));
            let _e998 = (vec3<f32>(_e987.x, _e982.y, _e987.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1004 = (((_e997 * dot(_e997, _e998)) / vec3(_e997.z)) - _e998);
            phi_11377_ = ((((_e948 * _e1004.x) + (_e949 * _e1004.y)) + (_e951 * _e1004.z)) * _e429.x);
        }
        let _e1015 = phi_11377_;
        phi_11426_ = _e1015;
        if (_e429.y > 0f) {
            let _e1019 = vec3((_e939 > 1.5f));
            let _e1020 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1019);
            let _e1021 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1019);
            let _e1023 = vec3<f32>(0f, _e944.y, 0f);
            let _e1026 = textureSampleGrad(global_16, global_6, _e423, _e421.xy, _e421.zw);
            let _e1029 = global_9.member_6[2u];
            if (_e1029 > 0.5f) {
                if (_e1029 > 1.5f) {
                    phi_11370_ = _e1026.xw;
                } else {
                    phi_11370_ = _e1026.xy;
                }
                let _e1035 = phi_11370_;
                let _e1037 = ((_e1035 * 2f) - vec2<f32>(1f, 1f));
                phi_11371_ = vec3<f32>(_e1037.x, _e1037.y, sqrt(clamp((1f - dot(_e1037, _e1037)), 0f, 1f)));
            } else {
                phi_11371_ = ((_e1026.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1049 = phi_11371_;
            let _e1052 = global_9.member_4[2u];
            let _e1054 = (_e1049.xy * _e1052);
            let _e1059 = vec3<f32>(_e1054.x, _e1049.y, _e1049.z);
            let _e1069 = (vec3<f32>(dot(_e929, _e1020), dot(_e929, _e1021), dot(_e929, _e1023)) + vec3<f32>(0f, 0f, 1f));
            let _e1070 = (vec3<f32>(_e1059.x, _e1054.y, _e1059.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1076 = (((_e1069 * dot(_e1069, _e1070)) / vec3(_e1069.z)) - _e1070);
            phi_11426_ = (_e1015 + ((((_e1020 * _e1076.x) + (_e1021 * _e1076.y)) + (_e1023 * _e1076.z)) * _e429.y));
        }
        let _e1088 = phi_11426_;
        phi_11427_ = _e1088;
        if (_e429.z > 0f) {
            let _e1091 = vec3(_e942);
            let _e1092 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1091);
            let _e1093 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1091);
            let _e1095 = vec3<f32>(0f, 0f, _e944.z);
            let _e1098 = textureSampleGrad(global_16, global_6, _e419, _e417.xy, _e417.zw);
            let _e1101 = global_9.member_6[2u];
            if (_e1101 > 0.5f) {
                if (_e1101 > 1.5f) {
                    phi_11419_ = _e1098.xw;
                } else {
                    phi_11419_ = _e1098.xy;
                }
                let _e1107 = phi_11419_;
                let _e1109 = ((_e1107 * 2f) - vec2<f32>(1f, 1f));
                phi_11420_ = vec3<f32>(_e1109.x, _e1109.y, sqrt(clamp((1f - dot(_e1109, _e1109)), 0f, 1f)));
            } else {
                phi_11420_ = ((_e1098.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1121 = phi_11420_;
            let _e1124 = global_9.member_4[2u];
            let _e1126 = (_e1121.xy * _e1124);
            let _e1131 = vec3<f32>(_e1126.x, _e1121.y, _e1121.z);
            let _e1141 = (vec3<f32>(dot(_e929, _e1092), dot(_e929, _e1093), dot(_e929, _e1095)) + vec3<f32>(0f, 0f, 1f));
            let _e1142 = (vec3<f32>(_e1131.x, _e1126.y, _e1131.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1148 = (((_e1141 * dot(_e1141, _e1142)) / vec3(_e1141.z)) - _e1142);
            phi_11427_ = (_e1088 + ((((_e1092 * _e1148.x) + (_e1093 * _e1148.y)) + (_e1095 * _e1148.z)) * _e429.z));
        }
        let _e1160 = phi_11427_;
        let _e1161 = global_13;
        let _e1162 = global_14;
        let _e1163 = global_15;
        let _e1166 = cross(_e1161, _e1162);
        phi_11431_ = normalize(((mat3x3<f32>(cross(_e1162, _e1163), cross(_e1163, _e1161), _e1166) * _e1160) * select(1f, -1f, (dot(_e1166, _e1163) < 0f))));
    } else {
        phi_11432_ = _e931;
        if _e935 {
            let _e1174 = global_11;
            let _e1175 = _e1174.xyz;
            let _e1178 = (_e1175 - (_e931 * dot(_e931, _e1175)));
            phi_11433_ = _e931;
            if (dot(_e1178, _e1178) > 0.000000000001f) {
                let _e1181 = normalize(_e1178);
                let _e1184 = global_11[3u];
                let _e1188 = textureSample(global_16, global_6, _e275);
                let _e1191 = global_9.member_6[2u];
                if (_e1191 > 0.5f) {
                    if (_e1191 > 1.5f) {
                        phi_11247_ = _e1188.xw;
                    } else {
                        phi_11247_ = _e1188.xy;
                    }
                    let _e1197 = phi_11247_;
                    let _e1199 = ((_e1197 * 2f) - vec2<f32>(1f, 1f));
                    phi_11248_ = vec3<f32>(_e1199.x, _e1199.y, sqrt(clamp((1f - dot(_e1199, _e1199)), 0f, 1f)));
                } else {
                    phi_11248_ = ((_e1188.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1211 = phi_11248_;
                let _e1214 = global_9.member_4[2u];
                let _e1216 = (_e1211.xy * _e1214);
                phi_11433_ = normalize((((_e1181 * _e1216.x) + ((cross(_e931, _e1181) * select(1f, -1f, (_e1184 < 0f))) * _e1216.y)) + (_e931 * _e1211.z)));
            }
            let _e1227 = phi_11433_;
            phi_11432_ = _e1227;
        }
        let _e1229 = phi_11432_;
        phi_11431_ = _e1229;
    }
    let _e1231 = phi_11431_;
    let _e1234 = global_9.member_5[3u];
    let _e1235 = (_e1234 > 0.5f);
    if _e1235 {
        let _e1238 = global_9.member_1[2u];
        phi_11428_ = clamp(_e1238, 0f, 1f);
    } else {
        phi_11428_ = 0f;
    }
    let _e1241 = phi_11428_;
    phi_3465_ = _e1235;
    if _e1235 {
        let _e1242 = global_28;
        phi_3465_ = !(_e1242);
    }
    let _e1245 = phi_3465_;
    phi_12315_ = _e1231;
    if (_e1245 && (_e1241 <= 0f)) {
        phi_12315_ = -(_e1231);
    }
    let _e1250 = phi_12315_;
    let _e1252 = global.member_4;
    let _e1254 = normalize(_e1252.xyz);
    let _e1256 = global.member_6;
    let _e1257 = _e1256.xyz;
    let _e1258 = global_18;
    let _e1259 = (_e1257 - _e1258);
    let _e1260 = normalize(_e1259);
    let _e1262 = normalize((_e1254 + _e1260));
    let _e1263 = global_28;
    let _e1265 = (_e880 * select(-1f, 1f, _e1263));
    let _e1267 = global_29[0u];
    let _e1268 = (_e1267 > 0.5f);
    let _e1271 = global.member_5[3u];
    phi_12376_ = 1f;
    phi_12296_ = _e878;
    if ((_e1271 > 0.5f) && _e1268) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1277 = global.member_21[0u];
                let _e1278 = i32(_e1277);
                let _e1280 = global.member_20;
                let _e1285 = global.member_20[3u];
                let _e1286 = (dot(_e1280.xyz, _e1258) + _e1285);
                phi_11434_ = 0i;
                local_42 = _e1286;
                local_43 = _e1286;
                loop {
                    let _e1288 = phi_11434_;
                    local_23 = _e1288;
                    local_24 = _e1288;
                    local_25 = _e1288;
                    local_26 = _e1288;
                    local_27 = _e1288;
                    local_28 = _e1288;
                    local_29 = _e1288;
                    local_34 = _e1288;
                    local_35 = _e1288;
                    local_36 = _e1288;
                    let _e1290 = (_e1288 < (_e1278 - 1i));
                    phi_5976_ = _e1290;
                    if _e1290 {
                        let _e1293 = global.member_16[_e1288];
                        phi_5976_ = (_e1286 > _e1293);
                    }
                    let _e1296 = phi_5976_;
                    if _e1296 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11434_ = (_e1288 + 1i);
                    }
                }
                let _e1300 = local_23;
                let _e1302 = global.member_16[_e1300];
                if (_e1286 > _e1302) {
                    phi_11512_ = vec3<f32>(1f, 1f, 1f);
                    phi_11511_ = 1f;
                    break;
                }
                let _e1304 = dot(_e1265, _e1254);
                let _e1308 = sqrt(max((1f - (_e1304 * _e1304)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1312 = global.member_25[2u];
                        let _e1313 = (_e1312 <= 0f);
                        local_30 = _e1312;
                        local_37 = _e1313;
                        local_38 = _e1312;
                        if _e1313 {
                            let _e1316 = global.member_22[2u];
                            phi_11436_ = _e1316;
                            break;
                        }
                        let _e1319 = global.member_14[0i];
                        let _e1322 = local_24;
                        let _e1324 = global.member_14[_e1322];
                        let _e1344 = global.member_25[3u];
                        phi_11436_ = max((_e1344 * (length(vec3<f32>(_e1324[0].x, _e1324[1].x, _e1324[2].x)) / length(vec3<f32>(_e1319[0].x, _e1319[1].x, _e1319[2].x)))), min(_e1344, 1f));
                        break;
                    }
                }
                let _e1349 = phi_11436_;
                let _e1352 = local_25;
                let _e1354 = global.member_18[_e1352];
                let _e1359 = (_e1258 + (_e1265 * (_e1354 * (1f + (_e1349 * _e1308)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1363 = local_26;
                        let _e1365 = global.member_14[_e1363];
                        let _e1370 = (_e1365 * vec4<f32>(_e1359.x, _e1359.y, _e1359.z, 1f));
                        let _e1372 = (_e1370.x < 0f);
                        phi_6166_ = _e1372;
                        if !(_e1372) {
                            phi_6166_ = (_e1370.x > 1f);
                        }
                        let _e1376 = phi_6166_;
                        phi_6173_ = _e1376;
                        if !(_e1376) {
                            phi_6173_ = (_e1370.y < 0f);
                        }
                        let _e1381 = phi_6173_;
                        phi_6180_ = _e1381;
                        if !(_e1381) {
                            phi_6180_ = (_e1370.y > 1f);
                        }
                        let _e1386 = phi_6180_;
                        if _e1386 {
                            phi_11454_ = 1f;
                            break;
                        }
                        let _e1388 = local_27;
                        let _e1392 = local_28;
                        let _e1398 = global.member_23;
                        let _e1399 = _e1398.xy;
                        let _e1400 = (vec2<f32>(f32((_e1388 & 1i)), f32((_e1392 >> bitcast<u32>(1i)))) * _e1399);
                        let _e1405 = local_29;
                        let _e1407 = global.member_19[_e1405];
                        let _e1408 = (min(_e1370.z, 1f) - _e1407);
                        let _e1411 = (_e1400 + (_e1370.xy * _e1399));
                        let _e1413 = global.member_22;
                        let _e1414 = _e1413.xy;
                        let _e1415 = (_e1414 * 0.5f);
                        let _e1416 = (_e1400 + _e1415);
                        let _e1418 = ((_e1400 + _e1399) - _e1415);
                        let _e1423 = vec4<f32>(_e1416.x, _e1416.y, _e1418.x, _e1418.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1426 = local_30;
                                let _e1427 = i32(_e1426);
                                if (_e1427 > 0i) {
                                    let _e1430 = global_3;
                                    let _e1434 = global.member_10[3u];
                                    let _e1442 = (fract((52.982918f * fract(dot((_e1430.xy + vec2((5.588238f * _e1434))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11453_ = vec2<f32>(cos(_e1442), sin(_e1442));
                                    phi_11451_ = 0f;
                                    phi_11450_ = 0f;
                                    phi_11449_ = 0i;
                                    loop {
                                        let _e1449 = phi_11453_;
                                        let _e1451 = phi_11451_;
                                        let _e1453 = phi_11450_;
                                        let _e1455 = phi_11449_;
                                        local_31 = _e1453;
                                        local_32 = _e1451;
                                        if (_e1455 < _e1427) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1459 = ((f32(_e1455) + 0.5f) * (1f / f32(_e1427)));
                                            let _e1463 = (1f - (0.5f * _e1459));
                                            let _e1468 = clamp((_e1411 + ((_e1449 * sqrt(_e1459)) * (_e1414 * _e1349))), _e1423.xy, _e1423.zw);
                                            let _e1473 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1468.x, _e1468.y, _e1408).xy, _e1408);
                                            phi_11453_ = vec2<f32>(((_e1449.x * -0.7373688f) - (_e1449.y * 0.6754903f)), ((_e1449.x * 0.6754903f) + (_e1449.y * -0.7373688f)));
                                            phi_11451_ = (_e1451 + _e1463);
                                            phi_11450_ = (_e1453 + (_e1463 * _e1473));
                                            phi_11449_ = (_e1455 + 1i);
                                        }
                                    }
                                    let _e1488 = local_31;
                                    let _e1490 = local_32;
                                    phi_11452_ = (_e1488 / _e1490);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1495 = global.member_22[2u];
                                        let _e1496 = i32(_e1495);
                                        if (_e1496 <= 0i) {
                                            let _e1500 = clamp(_e1411, _e1423.xy, _e1423.zw);
                                            let _e1505 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1500.x, _e1500.y, _e1408).xy, _e1408);
                                            phi_11448_ = _e1505;
                                            break;
                                        }
                                        let _e1507 = ((_e1411 / _e1414) + vec2<f32>(0.5f, 0.5f));
                                        let _e1508 = floor(_e1507);
                                        let _e1509 = (_e1507 - _e1508);
                                        let _e1511 = (_e1496 == 1i);
                                        if _e1511 {
                                            let _e1512 = (_e1509 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1512);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1512);
                                            let _e1518 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1509) / _e1518) - vec2<f32>(1f, 1f));
                                            let _e1522 = local_18[1i];
                                            local_19[1i] = ((_e1509 / _e1522) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1526 = (_e1509 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1526);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1526);
                                            let _e1534 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1509 * 2f)) / _e1534) - vec2<f32>(2f, 2f));
                                            let _e1539 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1509) / _e1539);
                                            let _e1542 = local_18[2i];
                                            local_19[2i] = ((_e1509 / _e1542) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1547 = select(3i, 2i, _e1511);
                                        phi_11441_ = 0f;
                                        phi_11438_ = 0i;
                                        loop {
                                            let _e1549 = phi_11441_;
                                            let _e1551 = phi_11438_;
                                            local_33 = _e1549;
                                            if (_e1551 < _e1547) {
                                                phi_11447_ = _e1549;
                                                phi_11444_ = 0i;
                                                loop {
                                                    let _e1554 = phi_11447_;
                                                    let _e1556 = phi_11444_;
                                                    local_64 = _e1554;
                                                    if (_e1556 < _e1547) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1560 = local_19[_e1556][0u];
                                                        let _e1563 = local_19[_e1551][1u];
                                                        let _e1569 = clamp((_e1414 * ((_e1508 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1560, _e1563))), _e1423.xy, _e1423.zw);
                                                        let _e1572 = local_18[_e1556][0u];
                                                        let _e1575 = local_18[_e1551][1u];
                                                        let _e1581 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1569.x, _e1569.y, _e1408).xy, _e1408);
                                                        phi_11447_ = (_e1554 + ((_e1572 * _e1575) * _e1581));
                                                        phi_11444_ = (_e1556 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4287 = local_64;
                                                phi_11441_ = _e4287;
                                                phi_11438_ = (_e1551 + 1i);
                                            }
                                        }
                                        let _e1587 = local_33;
                                        phi_11448_ = (_e1587 * select(0.0069444445f, 0.0625f, _e1511));
                                        break;
                                    }
                                }
                                let _e1590 = phi_11448_;
                                phi_11452_ = _e1590;
                                break;
                            }
                        }
                        let _e1592 = phi_11452_;
                        phi_11454_ = _e1592;
                        break;
                    }
                }
                let _e1594 = phi_11454_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1596 = local_34;
                let _e1598 = local_20[_e1596];
                let _e1601 = local_35;
                let _e1603 = global.member_17[_e1601];
                phi_11509_ = _e1594;
                phi_11506_ = _e1598;
                if (_e1286 > _e1603) {
                    let _e1607 = ((_e1286 - _e1603) / (_e1302 - _e1603));
                    let _e1609 = local_36;
                    let _e1610 = (_e1609 + 1i);
                    if (_e1610 < _e1278) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1614 = local_37;
                                if _e1614 {
                                    let _e1617 = global.member_22[2u];
                                    phi_11465_ = _e1617;
                                    break;
                                }
                                let _e1620 = global.member_14[0i];
                                let _e1623 = global.member_14[_e1610];
                                let _e1643 = global.member_25[3u];
                                phi_11465_ = max((_e1643 * (length(vec3<f32>(_e1623[0].x, _e1623[1].x, _e1623[2].x)) / length(vec3<f32>(_e1620[0].x, _e1620[1].x, _e1620[2].x)))), min(_e1643, 1f));
                                break;
                            }
                        }
                        let _e1648 = phi_11465_;
                        let _e1651 = global.member_18[_e1610];
                        let _e1656 = (_e1258 + (_e1265 * (_e1651 * (1f + (_e1648 * _e1308)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1660 = global.member_14[_e1610];
                                let _e1665 = (_e1660 * vec4<f32>(_e1656.x, _e1656.y, _e1656.z, 1f));
                                let _e1667 = (_e1665.x < 0f);
                                phi_6652_ = _e1667;
                                if !(_e1667) {
                                    phi_6652_ = (_e1665.x > 1f);
                                }
                                let _e1671 = phi_6652_;
                                phi_6659_ = _e1671;
                                if !(_e1671) {
                                    phi_6659_ = (_e1665.y < 0f);
                                }
                                let _e1676 = phi_6659_;
                                phi_6666_ = _e1676;
                                if !(_e1676) {
                                    phi_6666_ = (_e1665.y > 1f);
                                }
                                let _e1681 = phi_6666_;
                                if _e1681 {
                                    phi_11484_ = 1f;
                                    break;
                                }
                                let _e1689 = global.member_23;
                                let _e1690 = _e1689.xy;
                                let _e1691 = (vec2<f32>(f32((_e1610 & 1i)), f32((_e1610 >> bitcast<u32>(1i)))) * _e1690);
                                let _e1696 = global.member_19[_e1610];
                                let _e1697 = (min(_e1665.z, 1f) - _e1696);
                                let _e1700 = (_e1691 + (_e1665.xy * _e1690));
                                let _e1702 = global.member_22;
                                let _e1703 = _e1702.xy;
                                let _e1704 = (_e1703 * 0.5f);
                                let _e1705 = (_e1691 + _e1704);
                                let _e1707 = ((_e1691 + _e1690) - _e1704);
                                let _e1712 = vec4<f32>(_e1705.x, _e1705.y, _e1707.x, _e1707.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1715 = local_38;
                                        let _e1716 = i32(_e1715);
                                        if (_e1716 > 0i) {
                                            let _e1719 = global_3;
                                            let _e1723 = global.member_10[3u];
                                            let _e1731 = (fract((52.982918f * fract(dot((_e1719.xy + vec2((5.588238f * _e1723))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11483_ = vec2<f32>(cos(_e1731), sin(_e1731));
                                            phi_11481_ = 0f;
                                            phi_11480_ = 0f;
                                            phi_11479_ = 0i;
                                            loop {
                                                let _e1738 = phi_11483_;
                                                let _e1740 = phi_11481_;
                                                let _e1742 = phi_11480_;
                                                let _e1744 = phi_11479_;
                                                local_39 = _e1742;
                                                local_40 = _e1740;
                                                if (_e1744 < _e1716) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1748 = ((f32(_e1744) + 0.5f) * (1f / f32(_e1716)));
                                                    let _e1752 = (1f - (0.5f * _e1748));
                                                    let _e1757 = clamp((_e1700 + ((_e1738 * sqrt(_e1748)) * (_e1703 * _e1648))), _e1712.xy, _e1712.zw);
                                                    let _e1762 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1757.x, _e1757.y, _e1697).xy, _e1697);
                                                    phi_11483_ = vec2<f32>(((_e1738.x * -0.7373688f) - (_e1738.y * 0.6754903f)), ((_e1738.x * 0.6754903f) + (_e1738.y * -0.7373688f)));
                                                    phi_11481_ = (_e1740 + _e1752);
                                                    phi_11480_ = (_e1742 + (_e1752 * _e1762));
                                                    phi_11479_ = (_e1744 + 1i);
                                                }
                                            }
                                            let _e1777 = local_39;
                                            let _e1779 = local_40;
                                            phi_11482_ = (_e1777 / _e1779);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1784 = global.member_22[2u];
                                                let _e1785 = i32(_e1784);
                                                if (_e1785 <= 0i) {
                                                    let _e1789 = clamp(_e1700, _e1712.xy, _e1712.zw);
                                                    let _e1794 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1789.x, _e1789.y, _e1697).xy, _e1697);
                                                    phi_11478_ = _e1794;
                                                    break;
                                                }
                                                let _e1796 = ((_e1700 / _e1703) + vec2<f32>(0.5f, 0.5f));
                                                let _e1797 = floor(_e1796);
                                                let _e1798 = (_e1796 - _e1797);
                                                let _e1800 = (_e1785 == 1i);
                                                if _e1800 {
                                                    let _e1801 = (_e1798 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1801);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1801);
                                                    let _e1807 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1798) / _e1807) - vec2<f32>(1f, 1f));
                                                    let _e1811 = local_16[1i];
                                                    local_17[1i] = ((_e1798 / _e1811) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1815 = (_e1798 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1815);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1815);
                                                    let _e1823 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1798 * 2f)) / _e1823) - vec2<f32>(2f, 2f));
                                                    let _e1828 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1798) / _e1828);
                                                    let _e1831 = local_16[2i];
                                                    local_17[2i] = ((_e1798 / _e1831) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1836 = select(3i, 2i, _e1800);
                                                phi_11471_ = 0f;
                                                phi_11468_ = 0i;
                                                loop {
                                                    let _e1838 = phi_11471_;
                                                    let _e1840 = phi_11468_;
                                                    local_41 = _e1838;
                                                    if (_e1840 < _e1836) {
                                                        phi_11477_ = _e1838;
                                                        phi_11474_ = 0i;
                                                        loop {
                                                            let _e1843 = phi_11477_;
                                                            let _e1845 = phi_11474_;
                                                            local_65 = _e1843;
                                                            if (_e1845 < _e1836) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1849 = local_17[_e1845][0u];
                                                                let _e1852 = local_17[_e1840][1u];
                                                                let _e1858 = clamp((_e1703 * ((_e1797 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1849, _e1852))), _e1712.xy, _e1712.zw);
                                                                let _e1861 = local_16[_e1845][0u];
                                                                let _e1864 = local_16[_e1840][1u];
                                                                let _e1870 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1858.x, _e1858.y, _e1697).xy, _e1697);
                                                                phi_11477_ = (_e1843 + ((_e1861 * _e1864) * _e1870));
                                                                phi_11474_ = (_e1845 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4312 = local_65;
                                                        phi_11471_ = _e4312;
                                                        phi_11468_ = (_e1840 + 1i);
                                                    }
                                                }
                                                let _e1876 = local_41;
                                                phi_11478_ = (_e1876 * select(0.0069444445f, 0.0625f, _e1800));
                                                break;
                                            }
                                        }
                                        let _e1879 = phi_11478_;
                                        phi_11482_ = _e1879;
                                        break;
                                    }
                                }
                                let _e1881 = phi_11482_;
                                phi_11484_ = _e1881;
                                break;
                            }
                        }
                        let _e1883 = phi_11484_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1886 = local_21[_e1610];
                        phi_11510_ = mix(_e1594, _e1883, _e1607);
                        phi_11507_ = mix(_e1598, _e1886, vec3(_e1607));
                    } else {
                        phi_11510_ = mix(_e1594, 1f, _e1607);
                        phi_11507_ = _e1598;
                    }
                    let _e1891 = phi_11510_;
                    let _e1893 = phi_11507_;
                    phi_11509_ = _e1891;
                    phi_11506_ = _e1893;
                }
                let _e1895 = phi_11509_;
                let _e1897 = phi_11506_;
                let _e1900 = global.member_22[3u];
                phi_11512_ = select(vec3<f32>(1f, 1f, 1f), _e1897, vec3((_e1900 > 0.5f)));
                phi_11511_ = _e1895;
                break;
            }
        }
        let _e1905 = phi_11512_;
        let _e1907 = phi_11511_;
        phi_12377_ = _e1907;
        if (_e1907 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1911 = smoothstep(0f, 0.1f, dot(_e1265, _e1254));
                    let _e1914 = global.member_21[1u];
                    if ((_e1914 < 0.5f) || (_e1911 <= 0f)) {
                        phi_11557_ = 1f;
                        break;
                    }
                    let _e1920 = global.member_24[3u];
                    let _e1921 = i32(_e1920);
                    let _e1922 = global_3;
                    let _e1924 = vec2<i32>(_e1922.xy);
                    let _e1934 = i32(_e1914);
                    let _e1936 = local_42;
                    phi_11542_ = 0f;
                    phi_11541_ = 0f;
                    phi_11540_ = -1i;
                    loop {
                        let _e1940 = phi_11542_;
                        let _e1942 = phi_11541_;
                        let _e1944 = phi_11540_;
                        local_44 = _e1942;
                        local_45 = _e1942;
                        local_46 = _e1940;
                        if (_e1944 <= 1i) {
                            phi_11552_ = _e1942;
                            phi_11548_ = _e1940;
                            phi_11543_ = -1i;
                            loop {
                                let _e1947 = phi_11552_;
                                let _e1949 = phi_11548_;
                                let _e1951 = phi_11543_;
                                local_66 = _e1949;
                                local_67 = _e1947;
                                if (_e1951 <= 1i) {
                                    let _e1954 = ((_e1924 >> bitcast<vec2<u32>>(vec2(_e1921))) + vec2<i32>(_e1951, _e1944));
                                    let _e1956 = (_e1954.x < 0i);
                                    phi_7149_ = _e1956;
                                    if !(_e1956) {
                                        phi_7149_ = (_e1954.y < 0i);
                                    }
                                    let _e1961 = phi_7149_;
                                    phi_7157_ = _e1961;
                                    if !(_e1961) {
                                        phi_7157_ = (_e1954.x >= _e1934);
                                    }
                                    let _e1965 = phi_7157_;
                                    if _e1965 {
                                        phi_12871_ = _e1947;
                                        phi_12870_ = _e1949;
                                        continue;
                                    }
                                    let _e1970 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1924) / vec2(f32((1i << bitcast<u32>(_e1921))))) - vec2<f32>(_e1954)))), vec2<f32>(0f, 0f));
                                    let _e1973 = (_e1970.x * _e1970.y);
                                    let _e1979 = global_4.member[((_e1954.y * _e1934) + _e1954.x)];
                                    let _e1980 = (_e1973 <= 0f);
                                    phi_7194_ = _e1980;
                                    if !(_e1980) {
                                        let _e1985 = local_43;
                                        phi_7194_ = (abs((bitcast<f32>((_e1979 & 4294967040u)) - _e1985)) > ((0.01f * _e1936) + 0.002f));
                                    }
                                    let _e1990 = phi_7194_;
                                    if _e1990 {
                                        phi_12871_ = _e1947;
                                        phi_12870_ = _e1949;
                                        continue;
                                    }
                                    phi_12871_ = (_e1947 + _e1973);
                                    phi_12870_ = (_e1949 + (_e1973 * f32((_e1979 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1997 = phi_12871_;
                                    let _e1999 = phi_12870_;
                                    phi_11552_ = _e1997;
                                    phi_11548_ = _e1999;
                                    phi_11543_ = (_e1951 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4329 = local_66;
                            phi_11542_ = _e4329;
                            let _e4332 = local_67;
                            phi_11541_ = _e4332;
                            phi_11540_ = (_e1944 + 1i);
                        }
                    }
                    let _e2003 = local_44;
                    if (_e2003 <= 0f) {
                        phi_11557_ = 1f;
                        break;
                    }
                    let _e2006 = local_45;
                    let _e2009 = local_46;
                    phi_11557_ = mix(1f, (_e2009 / (255f * _e2006)), _e1911);
                    break;
                }
            }
            let _e2013 = phi_11557_;
            phi_12377_ = (_e1907 * _e2013);
        }
        let _e2016 = phi_12377_;
        phi_12376_ = _e2016;
        phi_12296_ = (_e878 * _e1905);
    }
    let _e2019 = phi_12376_;
    let _e2021 = phi_12296_;
    let _e2023 = global.member_5;
    let _e2027 = global.member_4[3u];
    let _e2028 = (_e2023.xyz * _e2027);
    let _e2029 = (_e883 > 0.5f);
    if _e2029 {
        phi_11988_ = 1f;
    } else {
        let _e2032 = global_9.member_4[3u];
        if _e279 {
            phi_11883_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2037 = textureSampleGrad(global_23, global_6, _e427, _e425.xy, _e425.zw);
                phi_11883_ = (_e2037 * _e429.x);
            }
            let _e2040 = phi_11883_;
            phi_11985_ = _e2040;
            if (_e429.y > 0f) {
                let _e2045 = textureSampleGrad(global_23, global_6, _e423, _e421.xy, _e421.zw);
                phi_11985_ = (_e2040 + (_e2045 * _e429.y));
            }
            let _e2049 = phi_11985_;
            phi_11986_ = _e2049;
            if (_e429.z > 0f) {
                let _e2054 = textureSampleGrad(global_23, global_6, _e419, _e417.xy, _e417.zw);
                phi_11986_ = (_e2049 + (_e2054 * _e429.z));
            }
            let _e2058 = phi_11986_;
            phi_11987_ = _e2058;
        } else {
            let _e2059 = textureSample(global_23, global_6, _e275);
            phi_11987_ = _e2059;
        }
        let _e2061 = phi_11987_;
        phi_11988_ = (1f + (_e2032 * (_e2061.x - 1f)));
    }
    let _e2067 = phi_11988_;
    phi_12094_ = _e2067;
    if _e884 {
        let _e2070 = global_9.member_4[3u];
        if _e279 {
            phi_12013_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2075 = textureSampleGrad(global_30, global_6, _e427, _e425.xy, _e425.zw);
                phi_12013_ = (_e2075 * _e429.x);
            }
            let _e2078 = phi_12013_;
            phi_12025_ = _e2078;
            if (_e429.y > 0f) {
                let _e2083 = textureSampleGrad(global_30, global_6, _e423, _e421.xy, _e421.zw);
                phi_12025_ = (_e2078 + (_e2083 * _e429.y));
            }
            let _e2087 = phi_12025_;
            phi_12026_ = _e2087;
            if (_e429.z > 0f) {
                let _e2092 = textureSampleGrad(global_30, global_6, _e419, _e417.xy, _e417.zw);
                phi_12026_ = (_e2087 + (_e2092 * _e429.z));
            }
            let _e2096 = phi_12026_;
            phi_12027_ = _e2096;
        } else {
            let _e2097 = textureSample(global_30, global_6, _e275);
            phi_12027_ = _e2097;
        }
        let _e2099 = phi_12027_;
        phi_12094_ = ((1f + (_e2070 * (_e2099.x - 1f))) * _e927.w);
    }
    let _e2107 = phi_12094_;
    let _e2109 = global_11[3u];
    let _e2110 = abs(_e2109);
    phi_12479_ = _e2107;
    if (_e2110 > 0f) {
        phi_12479_ = (_e2107 * min(_e2110, 1f));
    }
    let _e2115 = phi_12479_;
    if !(_e1235) {
        let _e2117 = dot(_e1250, _e1254);
        let _e2124 = global_9.member_1[3u];
        let _e2128 = global_9.member_1[2u];
        let _e2135 = global.member_29[0u];
        if (_e2135 > 0.5f) {
            let _e2138 = global.member_29;
            let _e2145 = ((_e2138.z * _e1250.x) - (_e2138.w * _e1250.z));
            let _e2149 = ((_e2138.w * _e1250.x) + (_e2138.z * _e1250.z));
            let _e2153 = (1.092548f * _e2145);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1250.y), (0.488603f * _e2149), (0.488603f * _e2145), (_e2153 * _e1250.y), ((1.092548f * _e1250.y) * _e2149), (0.315392f * (((3f * _e2149) * _e2149) - 1f)), (_e2153 * _e2149), (0.546274f * ((_e2145 * _e2145) - (_e1250.y * _e1250.y))));
            phi_12658_ = vec3<f32>(0f, 0f, 0f);
            phi_12657_ = 0i;
            loop {
                let _e2168 = phi_12658_;
                let _e2170 = phi_12657_;
                local_47 = _e2168;
                if (_e2170 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2174 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2170, 0i)), 0i);
                    let _e2177 = local_15[_e2170];
                    phi_12658_ = (_e2168 + (_e2174.xyz * _e2177));
                    phi_12657_ = (_e2170 + 1i);
                }
            }
            let _e2182 = local_47;
            let _e2186 = global.member_29[1u];
            phi_12659_ = (max(_e2182, vec3<f32>(0f, 0f, 0f)) * _e2186);
        } else {
            let _e2189 = global.member_9;
            let _e2192 = global.member_8;
            let _e2201 = global.member_8[3u];
            phi_12659_ = (mix(_e2189.xyz, _e2192.xyz, vec3(((_e1250.y * 0.5f) + 0.5f))) * _e2201);
        }
        let _e2204 = phi_12659_;
        let _e2210 = ((_e2021 * ((_e2204 * _e2115) + ((_e2028 * max(_e2117, 0f)) * _e2019))) + ((_e2028 * ((pow(max(dot(_e1250, _e1262), 0f), _e2124) * _e2128) * step(0f, _e2117))) * _e2019));
        let _e2213 = global.member_13[3u];
        phi_12668_ = _e2210;
        if (_e2213 > 0.5f) {
            let _e2216 = global.member_11;
            let _e2221 = global.member_11[3u];
            let _e2223 = global_3;
            let _e2224 = _e2223.xy;
            let _e2226 = global.member_12;
            let _e2231 = global.member_13;
            let _e2234 = clamp(floor((_e2224 * _e2226.xy)), vec2<f32>(0f, 0f), (_e2231.xy - vec2<f32>(1f, 1f)));
            let _e2239 = global.member_12[2u];
            let _e2243 = global.member_12[3u];
            let _e2248 = global.member_13[2u];
            let _e2253 = global.member_13[1u];
            let _e2259 = global.member_13[0u];
            let _e2263 = u32(((((clamp(floor(((log2(max((dot(_e2216.xyz, _e1258) + _e2221), 0.000001f)) * _e2239) + _e2243)), 0f, (_e2248 - 1f)) * _e2253) + _e2234.y) * _e2259) + _e2234.x));
            let _e2270 = global_21.member[(_e2263 >> bitcast<u32>(2i))][(_e2263 & 3u)];
            let _e2271 = (_e2270 & 65535u);
            phi_12669_ = _e2210;
            phi_12666_ = _e2271;
            loop {
                let _e2275 = phi_12669_;
                let _e2277 = phi_12666_;
                local_71 = _e2275;
                if (_e2277 < (_e2271 + (_e2270 >> bitcast<u32>(16i)))) {
                    let _e2280 = (_e2277 / 3u);
                    let _e2287 = global_22.member[(_e2280 >> bitcast<u32>(2i))][(_e2280 & 3u)];
                    let _e2293 = ((_e2287 >> bitcast<u32>(((_e2277 - (_e2280 * 3u)) * 10u))) & 1023u);
                    let _e2296 = global_17.member[_e2293];
                    let _e2298 = (_e2296.xyz - _e1258);
                    let _e2299 = dot(_e2298, _e2298);
                    let _e2301 = (_e2299 * _e2296.w);
                    let _e2304 = clamp((1f - (_e2301 * _e2301)), 0f, 1f);
                    let _e2307 = (_e2298 * inverseSqrt(max(_e2299, 0.00000001f)));
                    let _e2310 = global_19.member[_e2293];
                    let _e2313 = global_20.member[_e2293];
                    let _e2321 = clamp(((dot(-(_e2307), _e2313.xyz) * _e2310.w) + _e2313.w), 0f, 1f);
                    let _e2328 = (_e2310.xyz * ((((_e2304 * _e2304) * _e2321) * _e2321) / max(_e2299, 0.0001f)));
                    phi_12821_ = _e2328;
                    if _e1268 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2332 = global.member_21[2u];
                                let _e2333 = u32(_e2332);
                                if (_e2293 < _e2333) {
                                    let _e2337 = global.member_26[_e2293];
                                    let _e2340 = global.member_15[_e2293];
                                    let _e2349 = (_e2337.z * max((_e2340 * vec4<f32>(_e1258.x, _e1258.y, _e1258.z, 1f)).w, 0f));
                                    let _e2352 = global.member_25[0u];
                                    let _e2358 = global.member_25[1u];
                                    let _e2361 = ((_e1258 + (_e1265 * (_e2349 * _e2352))) + (_e2307 * (_e2349 * _e2358)));
                                    let _e2366 = (_e2340 * vec4<f32>(_e2361.x, _e2361.y, _e2361.z, 1f));
                                    if (_e2366.w <= 0f) {
                                        phi_12755_ = 1f;
                                        break;
                                    }
                                    let _e2371 = (_e2366.xyz / vec3(_e2366.w));
                                    let _e2373 = (_e2371.x < 0f);
                                    phi_7750_ = _e2373;
                                    if !(_e2373) {
                                        phi_7750_ = (_e2371.x > 1f);
                                    }
                                    let _e2377 = phi_7750_;
                                    phi_7757_ = _e2377;
                                    if !(_e2377) {
                                        phi_7757_ = (_e2371.y < 0f);
                                    }
                                    let _e2382 = phi_7757_;
                                    phi_7764_ = _e2382;
                                    if !(_e2382) {
                                        phi_7764_ = (_e2371.y > 1f);
                                    }
                                    let _e2387 = phi_7764_;
                                    phi_7771_ = _e2387;
                                    if !(_e2387) {
                                        phi_7771_ = (_e2371.z > 1f);
                                    }
                                    let _e2392 = phi_7771_;
                                    if _e2392 {
                                        phi_12755_ = 1f;
                                        break;
                                    }
                                    let _e2395 = _e2337.xy;
                                    let _e2397 = global.member_23;
                                    let _e2398 = _e2397.zw;
                                    let _e2401 = global.member_25[3u];
                                    let _e2403 = (_e2395 + (_e2371.xy * _e2398));
                                    let _e2405 = global.member_22;
                                    let _e2406 = _e2405.xy;
                                    let _e2407 = (_e2406 * 0.5f);
                                    let _e2408 = (_e2395 + _e2407);
                                    let _e2410 = ((_e2395 + _e2398) - _e2407);
                                    let _e2415 = vec4<f32>(_e2408.x, _e2408.y, _e2410.x, _e2410.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2419 = global.member_25[2u];
                                            let _e2420 = i32(_e2419);
                                            if (_e2420 > 0i) {
                                                let _e2425 = global.member_10[3u];
                                                let _e2433 = (fract((52.982918f * fract(dot((_e2224 + vec2((5.588238f * _e2425))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12754_ = vec2<f32>(cos(_e2433), sin(_e2433));
                                                phi_12752_ = 0f;
                                                phi_12751_ = 0f;
                                                phi_12750_ = 0i;
                                                loop {
                                                    let _e2440 = phi_12754_;
                                                    let _e2442 = phi_12752_;
                                                    let _e2444 = phi_12751_;
                                                    let _e2446 = phi_12750_;
                                                    local_48 = _e2444;
                                                    local_49 = _e2442;
                                                    if (_e2446 < _e2420) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2450 = ((f32(_e2446) + 0.5f) * (1f / f32(_e2420)));
                                                        let _e2454 = (1f - (0.5f * _e2450));
                                                        let _e2459 = clamp((_e2403 + ((_e2440 * sqrt(_e2450)) * (_e2406 * _e2401))), _e2415.xy, _e2415.zw);
                                                        let _e2464 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2459.x, _e2459.y, _e2371.z).xy, _e2371.z);
                                                        phi_12754_ = vec2<f32>(((_e2440.x * -0.7373688f) - (_e2440.y * 0.6754903f)), ((_e2440.x * 0.6754903f) + (_e2440.y * -0.7373688f)));
                                                        phi_12752_ = (_e2442 + _e2454);
                                                        phi_12751_ = (_e2444 + (_e2454 * _e2464));
                                                        phi_12750_ = (_e2446 + 1i);
                                                    }
                                                }
                                                let _e2479 = local_48;
                                                let _e2481 = local_49;
                                                phi_12753_ = (_e2479 / _e2481);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2486 = global.member_22[2u];
                                                    let _e2487 = i32(_e2486);
                                                    if (_e2487 <= 0i) {
                                                        let _e2491 = clamp(_e2403, _e2415.xy, _e2415.zw);
                                                        let _e2496 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2491.x, _e2491.y, _e2371.z).xy, _e2371.z);
                                                        phi_12749_ = _e2496;
                                                        break;
                                                    }
                                                    let _e2498 = ((_e2403 / _e2406) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2499 = floor(_e2498);
                                                    let _e2500 = (_e2498 - _e2499);
                                                    let _e2502 = (_e2487 == 1i);
                                                    if _e2502 {
                                                        let _e2503 = (_e2500 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2503);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2503);
                                                        let _e2509 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2500) / _e2509) - vec2<f32>(1f, 1f));
                                                        let _e2513 = local_11[1i];
                                                        local_12[1i] = ((_e2500 / _e2513) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2517 = (_e2500 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2517);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2517);
                                                        let _e2525 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2500 * 2f)) / _e2525) - vec2<f32>(2f, 2f));
                                                        let _e2530 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2500) / _e2530);
                                                        let _e2533 = local_11[2i];
                                                        local_12[2i] = ((_e2500 / _e2533) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2538 = select(3i, 2i, _e2502);
                                                    phi_12742_ = 0f;
                                                    phi_12739_ = 0i;
                                                    loop {
                                                        let _e2540 = phi_12742_;
                                                        let _e2542 = phi_12739_;
                                                        local_50 = _e2540;
                                                        if (_e2542 < _e2538) {
                                                            phi_12748_ = _e2540;
                                                            phi_12745_ = 0i;
                                                            loop {
                                                                let _e2545 = phi_12748_;
                                                                let _e2547 = phi_12745_;
                                                                local_69 = _e2545;
                                                                if (_e2547 < _e2538) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2551 = local_12[_e2547][0u];
                                                                    let _e2554 = local_12[_e2542][1u];
                                                                    let _e2560 = clamp((_e2406 * ((_e2499 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2551, _e2554))), _e2415.xy, _e2415.zw);
                                                                    let _e2563 = local_11[_e2547][0u];
                                                                    let _e2566 = local_11[_e2542][1u];
                                                                    let _e2572 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2560.x, _e2560.y, _e2371.z).xy, _e2371.z);
                                                                    phi_12748_ = (_e2545 + ((_e2563 * _e2566) * _e2572));
                                                                    phi_12745_ = (_e2547 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4381 = local_69;
                                                            phi_12742_ = _e4381;
                                                            phi_12739_ = (_e2542 + 1i);
                                                        }
                                                    }
                                                    let _e2578 = local_50;
                                                    phi_12749_ = (_e2578 * select(0.0069444445f, 0.0625f, _e2502));
                                                    break;
                                                }
                                            }
                                            let _e2581 = phi_12749_;
                                            phi_12753_ = _e2581;
                                            break;
                                        }
                                    }
                                    let _e2583 = phi_12753_;
                                    phi_12755_ = _e2583;
                                    break;
                                }
                                let _e2584 = (_e2293 - _e2333);
                                let _e2587 = global.member_21[3u];
                                if (_e2584 >= u32(_e2587)) {
                                    phi_12755_ = 1f;
                                    break;
                                }
                                let _e2592 = global.member_27[_e2584];
                                let _e2595 = global.member_28[_e2584];
                                let _e2597 = _e2592.xyz;
                                let _e2600 = (_e2592.w * length((_e1258 - _e2597)));
                                let _e2603 = global.member_25[0u];
                                let _e2609 = global.member_25[1u];
                                let _e2613 = (((_e1258 + (_e1265 * (_e2600 * _e2603))) + (_e2307 * (_e2600 * _e2609))) - _e2597);
                                let _e2614 = abs(_e2613);
                                let _e2617 = (_e2614.x >= _e2614.y);
                                phi_7843_ = _e2617;
                                if _e2617 {
                                    phi_7843_ = (_e2614.x >= _e2614.z);
                                }
                                let _e2621 = phi_7843_;
                                if _e2621 {
                                    phi_12721_ = select(1i, 0i, (_e2613.x > 0f));
                                    phi_12719_ = _e2614.x;
                                } else {
                                    let _e2626 = (_e2614.y >= _e2614.z);
                                    if _e2626 {
                                        phi_12722_ = select(3i, 2i, (_e2613.y > 0f));
                                    } else {
                                        phi_12722_ = select(5i, 4i, (_e2613.z > 0f));
                                    }
                                    let _e2634 = phi_12722_;
                                    phi_12721_ = _e2634;
                                    phi_12719_ = select(_e2614.z, _e2614.y, _e2626);
                                }
                                let _e2637 = phi_12721_;
                                let _e2639 = phi_12719_;
                                if (_e2639 <= 0f) {
                                    phi_12755_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2642 = local_13[_e2637];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2645 = local_14[_e2637];
                                let _e2650 = global.member_24[2u];
                                let _e2653 = (vec2<f32>(dot(_e2613, _e2642), dot(_e2613, _e2645)) / vec2((_e2639 * _e2650)));
                                let _e2657 = (_e2595.z + (_e2595.w / _e2639));
                                if (_e2657 > 1f) {
                                    phi_12755_ = 1f;
                                    break;
                                }
                                let _e2672 = global.member_24;
                                let _e2673 = _e2672.xy;
                                let _e2675 = (_e2595.xy + (vec2<f32>(f32((_e2637 - (i32(floor((f32(_e2637) / f32(3i)))) * 3i))), f32((_e2637 / 3i))) * _e2673));
                                let _e2685 = global.member_25[3u];
                                let _e2687 = (_e2675 + (vec2<f32>((0.5f + (0.5f * _e2653.x)), (0.5f - (0.5f * _e2653.y))) * _e2673));
                                let _e2689 = global.member_22;
                                let _e2690 = _e2689.xy;
                                let _e2691 = (_e2690 * 0.5f);
                                let _e2692 = (_e2675 + _e2691);
                                let _e2694 = ((_e2675 + _e2673) - _e2691);
                                let _e2699 = vec4<f32>(_e2692.x, _e2692.y, _e2694.x, _e2694.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2703 = global.member_25[2u];
                                        let _e2704 = i32(_e2703);
                                        if (_e2704 > 0i) {
                                            let _e2709 = global.member_10[3u];
                                            let _e2717 = (fract((52.982918f * fract(dot((_e2224 + vec2((5.588238f * _e2709))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12738_ = vec2<f32>(cos(_e2717), sin(_e2717));
                                            phi_12736_ = 0f;
                                            phi_12735_ = 0f;
                                            phi_12734_ = 0i;
                                            loop {
                                                let _e2724 = phi_12738_;
                                                let _e2726 = phi_12736_;
                                                let _e2728 = phi_12735_;
                                                let _e2730 = phi_12734_;
                                                local_51 = _e2728;
                                                local_52 = _e2726;
                                                if (_e2730 < _e2704) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2734 = ((f32(_e2730) + 0.5f) * (1f / f32(_e2704)));
                                                    let _e2738 = (1f - (0.5f * _e2734));
                                                    let _e2743 = clamp((_e2687 + ((_e2724 * sqrt(_e2734)) * (_e2690 * _e2685))), _e2699.xy, _e2699.zw);
                                                    let _e2748 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2743.x, _e2743.y, _e2657).xy, _e2657);
                                                    phi_12738_ = vec2<f32>(((_e2724.x * -0.7373688f) - (_e2724.y * 0.6754903f)), ((_e2724.x * 0.6754903f) + (_e2724.y * -0.7373688f)));
                                                    phi_12736_ = (_e2726 + _e2738);
                                                    phi_12735_ = (_e2728 + (_e2738 * _e2748));
                                                    phi_12734_ = (_e2730 + 1i);
                                                }
                                            }
                                            let _e2763 = local_51;
                                            let _e2765 = local_52;
                                            phi_12737_ = (_e2763 / _e2765);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2770 = global.member_22[2u];
                                                let _e2771 = i32(_e2770);
                                                if (_e2771 <= 0i) {
                                                    let _e2775 = clamp(_e2687, _e2699.xy, _e2699.zw);
                                                    let _e2780 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2775.x, _e2775.y, _e2657).xy, _e2657);
                                                    phi_12733_ = _e2780;
                                                    break;
                                                }
                                                let _e2782 = ((_e2687 / _e2690) + vec2<f32>(0.5f, 0.5f));
                                                let _e2783 = floor(_e2782);
                                                let _e2784 = (_e2782 - _e2783);
                                                let _e2786 = (_e2771 == 1i);
                                                if _e2786 {
                                                    let _e2787 = (_e2784 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2787);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2787);
                                                    let _e2793 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2784) / _e2793) - vec2<f32>(1f, 1f));
                                                    let _e2797 = local_9[1i];
                                                    local_10[1i] = ((_e2784 / _e2797) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2801 = (_e2784 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2801);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2801);
                                                    let _e2809 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2784 * 2f)) / _e2809) - vec2<f32>(2f, 2f));
                                                    let _e2814 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2784) / _e2814);
                                                    let _e2817 = local_9[2i];
                                                    local_10[2i] = ((_e2784 / _e2817) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2822 = select(3i, 2i, _e2786);
                                                phi_12726_ = 0f;
                                                phi_12723_ = 0i;
                                                loop {
                                                    let _e2824 = phi_12726_;
                                                    let _e2826 = phi_12723_;
                                                    local_53 = _e2824;
                                                    if (_e2826 < _e2822) {
                                                        phi_12732_ = _e2824;
                                                        phi_12729_ = 0i;
                                                        loop {
                                                            let _e2829 = phi_12732_;
                                                            let _e2831 = phi_12729_;
                                                            local_70 = _e2829;
                                                            if (_e2831 < _e2822) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2835 = local_10[_e2831][0u];
                                                                let _e2838 = local_10[_e2826][1u];
                                                                let _e2844 = clamp((_e2690 * ((_e2783 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2835, _e2838))), _e2699.xy, _e2699.zw);
                                                                let _e2847 = local_9[_e2831][0u];
                                                                let _e2850 = local_9[_e2826][1u];
                                                                let _e2856 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2844.x, _e2844.y, _e2657).xy, _e2657);
                                                                phi_12732_ = (_e2829 + ((_e2847 * _e2850) * _e2856));
                                                                phi_12729_ = (_e2831 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4400 = local_70;
                                                        phi_12726_ = _e4400;
                                                        phi_12723_ = (_e2826 + 1i);
                                                    }
                                                }
                                                let _e2862 = local_53;
                                                phi_12733_ = (_e2862 * select(0.0069444445f, 0.0625f, _e2786));
                                                break;
                                            }
                                        }
                                        let _e2865 = phi_12733_;
                                        phi_12737_ = _e2865;
                                        break;
                                    }
                                }
                                let _e2867 = phi_12737_;
                                phi_12755_ = _e2867;
                                break;
                            }
                        }
                        let _e2869 = phi_12755_;
                        phi_12821_ = (_e2328 * _e2869);
                    }
                    let _e2872 = phi_12821_;
                    let _e2873 = dot(_e1250, _e2307);
                    local_68 = (_e2275 + (((_e2021 * max(_e2873, 0f)) * _e2872) + (_e2872 * ((pow(max(dot(_e1250, normalize((_e2307 + _e1260))), 0f), _e2124) * _e2128) * step(0f, _e2873)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4367 = local_68;
                    phi_12669_ = _e4367;
                    phi_12666_ = (_e2277 + bitcast<u32>(1i));
                }
            }
            let _e4411 = local_71;
            phi_12668_ = _e4411;
        }
        let _e2891 = phi_12668_;
        phi_12667_ = _e2891;
    } else {
        if _e279 {
            phi_12124_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2896 = textureSampleGrad(global_30, global_6, _e427, _e425.xy, _e425.zw);
                phi_12124_ = (_e2896 * _e429.x);
            }
            let _e2899 = phi_12124_;
            phi_12138_ = _e2899;
            if (_e429.y > 0f) {
                let _e2904 = textureSampleGrad(global_30, global_6, _e423, _e421.xy, _e421.zw);
                phi_12138_ = (_e2899 + (_e2904 * _e429.y));
            }
            let _e2908 = phi_12138_;
            phi_12139_ = _e2908;
            if (_e429.z > 0f) {
                let _e2913 = textureSampleGrad(global_30, global_6, _e419, _e417.xy, _e417.zw);
                phi_12139_ = (_e2908 + (_e2913 * _e429.z));
            }
            let _e2917 = phi_12139_;
            phi_12140_ = _e2917;
        } else {
            let _e2918 = textureSample(global_30, global_6, _e275);
            phi_12140_ = _e2918;
        }
        let _e2920 = phi_12140_;
        let _e2923 = global_9.member_4[0u];
        let _e2927 = global_31[1u];
        let _e2929 = clamp(((_e2923 * _e2920.z) * _e2927), 0f, 1f);
        let _e2932 = global_9.member_4[1u];
        let _e2936 = global_31[0u];
        let _e2938 = clamp(((_e2932 * _e2920.y) * _e2936), 0.045f, 1f);
        phi_12305_ = _e2929;
        phi_12287_ = _e2938;
        if (_e876 > 0f) {
            phi_12305_ = mix(_e2929, _e874.y, _e876);
            phi_12287_ = mix(_e2938, max(_e874.x, 0.045f), _e876);
        }
        let _e2946 = phi_12305_;
        let _e2948 = phi_12287_;
        let _e2949 = (_e2948 * _e2948);
        let _e2951 = (_e2021 * (1f - _e2946));
        let _e2953 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2021, vec3(_e2946));
        let _e2954 = (_e1241 > 0f);
        phi_12360_ = _e1250;
        if _e2954 {
            let _e2955 = dpdx(_e1258);
            let _e2956 = dpdy(_e1258);
            let _e2957 = cross(_e2955, _e2956);
            phi_12361_ = _e1250;
            if (dot(_e2957, _e2957) > 0.00000000000000000001f) {
                phi_12361_ = normalize(((normalize(_e2957) * select(1f, -1f, (dot(_e2957, _e1260) < 0f))) + (_e1250 - _e880)));
            }
            let _e2969 = phi_12361_;
            phi_12360_ = _e2969;
        }
        let _e2971 = phi_12360_;
        let _e2973 = max(dot(_e2971, _e1260), 0.0001f);
        let _e2976 = dot(_e2971, _e1254);
        let _e2977 = clamp(_e2976, 0f, 1f);
        let _e2979 = clamp(dot(_e2971, _e1262), 0f, 1f);
        let _e2981 = clamp(dot(_e1260, _e1262), 0f, 1f);
        phi_12365_ = _e2973;
        phi_12364_ = _e2981;
        if _e2954 {
            phi_12365_ = max(_e2973, 0.5f);
            phi_12364_ = max(_e2981, 0.5f);
        }
        let _e2985 = phi_12365_;
        let _e2987 = phi_12364_;
        let _e2990 = (vec3<f32>(1f, 1f, 1f) - _e2953);
        let _e2992 = (_e2953 + (_e2990 * pow((1f - _e2987), 5f)));
        let _e2993 = (_e2949 * _e2949);
        let _e2995 = (_e2993 - 1f);
        let _e2997 = (((_e2979 * _e2979) * _e2995) + 1f);
        let _e3002 = (1f - _e2993);
        let _e3005 = sqrt((((_e2985 * _e2985) * _e3002) + _e2993));
        let _e3024 = ((((((vec3<f32>(1f, 1f, 1f) - _e2992) * _e2951) * clamp(dot(_e1250, _e1254), 0f, 1f)) + (((_e2992 * ((_e2993 / ((3.1415927f * _e2997) * _e2997)) * (0.5f / max(((_e2977 * _e3005) + (_e2985 * sqrt((((_e2977 * _e2977) * _e3002) + _e2993)))), 0.00001f)))) * 3.1415927f) * _e2977)) * _e2028) * _e2019);
        phi_12493_ = _e3024;
        if _e2954 {
            phi_12493_ = (_e3024 + (((((_e2951 * _e2028) * _e2019) * _e1241) * clamp(-(_e2976), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1260), _e1254), 0f, 1f), 3f)))));
        }
        let _e3040 = phi_12493_;
        let _e3043 = global.member_29[0u];
        if (_e3043 > 0.5f) {
            let _e3049 = textureSample(global_7, global_8, (((vec2<f32>(_e2985, _e2948) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3052 = global.member_29;
            let _e3059 = ((_e3052.z * _e1250.x) - (_e3052.w * _e1250.z));
            let _e3063 = ((_e3052.w * _e1250.x) + (_e3052.z * _e1250.z));
            let _e3067 = (1.092548f * _e3059);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1250.y), (0.488603f * _e3063), (0.488603f * _e3059), (_e3067 * _e1250.y), ((1.092548f * _e1250.y) * _e3063), (0.315392f * (((3f * _e3063) * _e3063) - 1f)), (_e3067 * _e3063), (0.546274f * ((_e3059 * _e3059) - (_e1250.y * _e1250.y))));
            phi_12397_ = vec3<f32>(0f, 0f, 0f);
            phi_12396_ = 0i;
            loop {
                let _e3082 = phi_12397_;
                let _e3084 = phi_12396_;
                local_54 = _e3082;
                if (_e3084 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3088 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e3084, 0i)), 0i);
                    let _e3091 = local_8[_e3084];
                    phi_12397_ = (_e3082 + (_e3088.xyz * _e3091));
                    phi_12396_ = (_e3084 + 1i);
                }
            }
            let _e3096 = local_54;
            let _e3100 = global.member_29[1u];
            let _e3103 = reflect(-(_e1260), _e2971);
            let _e3120 = vec2<f32>(((atan2(((_e3052.z * _e3103.x) - (_e3052.w * _e3103.z)), -(((_e3052.w * _e3103.x) + (_e3052.z * _e3103.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3103.y, -1f, 1f)) * 0.31830987f));
            let _e3121 = (_e2948 * 5f);
            let _e3123 = min(i32(_e3121), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3125 = local_6[_e3123];
            let _e3129 = ((_e3120 * vec2<f32>(_e3125.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3130 = floor(_e3129);
            let _e3131 = (_e3129 - _e3130);
            let _e3133 = i32(_e3130.x);
            let _e3135 = i32(_e3130.y);
            phi_12400_ = _e3133;
            if (_e3133 < 0i) {
                phi_12400_ = (_e3133 + _e3125.z);
            }
            let _e3140 = phi_12400_;
            phi_12401_ = _e3140;
            if (_e3140 >= _e3125.z) {
                phi_12401_ = (_e3140 - _e3125.z);
            }
            let _e3145 = phi_12401_;
            let _e3146 = (_e3145 + 1i);
            let _e3148 = select(_e3146, 0i, (_e3146 == _e3125.z));
            let _e3152 = min((_e3135 + 1i), (_e3125.w - 1i));
            let _e3153 = max(_e3135, 0i);
            let _e3154 = _e3125.xy;
            let _e3157 = textureLoad(global_5, (_e3154 + vec2<i32>(_e3145, _e3153)), 0i);
            let _e3161 = textureLoad(global_5, (_e3154 + vec2<i32>(_e3148, _e3153)), 0i);
            let _e3165 = textureLoad(global_5, (_e3154 + vec2<i32>(_e3145, _e3152)), 0i);
            let _e3169 = textureLoad(global_5, (_e3154 + vec2<i32>(_e3148, _e3152)), 0i);
            let _e3172 = vec3(_e3131.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3180 = local_7[(_e3123 + 1i)];
            let _e3184 = ((_e3120 * vec2<f32>(_e3180.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3185 = floor(_e3184);
            let _e3186 = (_e3184 - _e3185);
            let _e3188 = i32(_e3185.x);
            let _e3190 = i32(_e3185.y);
            phi_12407_ = _e3188;
            if (_e3188 < 0i) {
                phi_12407_ = (_e3188 + _e3180.z);
            }
            let _e3195 = phi_12407_;
            phi_12408_ = _e3195;
            if (_e3195 >= _e3180.z) {
                phi_12408_ = (_e3195 - _e3180.z);
            }
            let _e3200 = phi_12408_;
            let _e3201 = (_e3200 + 1i);
            let _e3203 = select(_e3201, 0i, (_e3201 == _e3180.z));
            let _e3207 = min((_e3190 + 1i), (_e3180.w - 1i));
            let _e3208 = max(_e3190, 0i);
            let _e3209 = _e3180.xy;
            let _e3212 = textureLoad(global_5, (_e3209 + vec2<i32>(_e3200, _e3208)), 0i);
            let _e3216 = textureLoad(global_5, (_e3209 + vec2<i32>(_e3203, _e3208)), 0i);
            let _e3220 = textureLoad(global_5, (_e3209 + vec2<i32>(_e3200, _e3207)), 0i);
            let _e3224 = textureLoad(global_5, (_e3209 + vec2<i32>(_e3203, _e3207)), 0i);
            let _e3227 = vec3(_e3186.x);
            phi_12451_ = (max(_e3096, vec3<f32>(0f, 0f, 0f)) * _e3100);
            phi_12439_ = _e3049.xy;
            phi_12415_ = (mix(mix(mix(_e3157.xyz, _e3161.xyz, _e3172), mix(_e3165.xyz, _e3169.xyz, _e3172), vec3(_e3131.y)), mix(mix(_e3212.xyz, _e3216.xyz, _e3227), mix(_e3220.xyz, _e3224.xyz, _e3227), vec3(_e3186.y)), vec3((_e3121 - f32(_e3123)))) * _e3100);
        } else {
            let _e3239 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2948) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3252 = global.member_9;
            let _e3253 = _e3252.xyz;
            let _e3255 = global.member_8;
            let _e3256 = _e3255.xyz;
            let _e3264 = global.member_8[3u];
            let _e3265 = (mix(_e3253, _e3256, vec3(((_e1250.y * 0.5f) + 0.5f))) * _e3264);
            phi_12451_ = _e3265;
            phi_12439_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3239.x * _e3239.x), exp2((-9.28f * _e2985))) * _e3239.x) + _e3239.y)) + _e3239.zw);
            phi_12415_ = mix((mix(_e3253, _e3256, vec3(((reflect(-(_e1260), _e2971).y * 0.5f) + 0.5f))) * _e3264), _e3265, vec3(_e2948));
        }
        let _e3277 = phi_12451_;
        let _e3279 = phi_12439_;
        let _e3281 = phi_12415_;
        phi_3998_ = _e2029;
        if _e2029 {
            let _e3284 = global.member_33[2u];
            phi_3998_ = (_e3284 > 0.5f);
        }
        let _e3287 = phi_3998_;
        phi_12460_ = _e3281;
        if _e3287 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3290 = global.member_31;
                    let _e3291 = _e3290.xyz;
                    let _e3294 = global.member_33[0u];
                    let _e3299 = global.member_31[3u];
                    let _e3308 = global.member_32[1u];
                    let _e3314 = global.member_32[0u];
                    let _e3317 = (((_e3314 * (1f - smoothstep((_e3294 * 0.5f), _e3294, abs((dot(_e3291, _e1258) - _e3299))))) * smoothstep(0.5f, 0.9f, dot(_e1265, _e3291))) * (1f - smoothstep((_e3308 * 0.5f), _e3308, _e2948)));
                    if (_e3317 <= 0f) {
                        phi_12436_ = _e3281;
                        break;
                    }
                    let _e3324 = global.member_32[3u];
                    let _e3326 = (_e1258 + ((_e1250 - (_e3291 * dot(_e1250, _e3291))) * _e3324));
                    let _e3328 = global.member_30;
                    let _e3333 = (_e3328 * vec4<f32>(_e3326.x, _e3326.y, _e3326.z, 1f));
                    let _e3345 = global.member_32[2u];
                    phi_12435_ = 0f;
                    phi_12434_ = vec3<f32>(0f, 0f, 0f);
                    phi_12433_ = 0i;
                    loop {
                        let _e3348 = phi_12435_;
                        let _e3350 = phi_12434_;
                        let _e3352 = phi_12433_;
                        local_55 = _e3350;
                        local_56 = _e3348;
                        if (_e3352 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3354 = f32(_e3352);
                            let _e3359 = (_e3354 * 2.3999631f);
                            let _e3363 = global.member_33[1u];
                            let _e3368 = ((((vec2<f32>(_e3333.x, -(_e3333.y)) / vec2(_e3333.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3359) * _e3363), sin(_e3359)) * (sqrt(((_e3354 + 0.5f) * 0.083333336f)) * (_e3345 * _e2948))));
                            let _e3370 = min(_e3368, (vec2<f32>(1f, 1f) - _e3368));
                            let _e3374 = smoothstep(0f, 0.04f, min(_e3370.x, _e3370.y));
                            let _e3376 = textureSampleLevel(global_23, global_6, clamp(_e3368, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3377 = _e3376.xyz;
                            phi_12435_ = (_e3348 + (_e3376.w * _e3374));
                            phi_12434_ = (_e3350 + ((_e3377 / (vec3<f32>(1f, 1f, 1f) - min(_e3377, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3374));
                            phi_12433_ = (_e3352 + 1i);
                        }
                    }
                    let _e3388 = local_55;
                    let _e3391 = local_56;
                    phi_12436_ = mix(_e3281, ((_e3388 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3281 * (1f - (_e3391 * 0.083333336f)))), vec3(_e3317));
                    break;
                }
            }
            let _e3399 = phi_12436_;
            phi_12460_ = _e3399;
        }
        let _e3401 = phi_12460_;
        let _e3406 = ((_e2953 * _e3279.x) + vec3(_e3279.y));
        let _e3413 = (_e3040 + (((((vec3<f32>(1f, 1f, 1f) - _e3406) * _e2951) * _e3277) + (_e3406 * _e3401)) * _e2115));
        let _e3416 = global.member_13[3u];
        phi_12670_ = _e3413;
        if (_e3416 > 0.5f) {
            let _e3419 = global.member_11;
            let _e3424 = global.member_11[3u];
            let _e3426 = global_3;
            let _e3427 = _e3426.xy;
            let _e3429 = global.member_12;
            let _e3434 = global.member_13;
            let _e3437 = clamp(floor((_e3427 * _e3429.xy)), vec2<f32>(0f, 0f), (_e3434.xy - vec2<f32>(1f, 1f)));
            let _e3442 = global.member_12[2u];
            let _e3446 = global.member_12[3u];
            let _e3451 = global.member_13[2u];
            let _e3456 = global.member_13[1u];
            let _e3462 = global.member_13[0u];
            let _e3466 = u32(((((clamp(floor(((log2(max((dot(_e3419.xyz, _e1258) + _e3424), 0.000001f)) * _e3442) + _e3446)), 0f, (_e3451 - 1f)) * _e3456) + _e3437.y) * _e3462) + _e3437.x));
            let _e3473 = global_21.member[(_e3466 >> bitcast<u32>(2i))][(_e3466 & 3u)];
            let _e3474 = (_e3473 & 65535u);
            phi_12615_ = _e3413;
            phi_12496_ = _e3474;
            loop {
                let _e3478 = phi_12615_;
                let _e3480 = phi_12496_;
                local_75 = _e3478;
                if (_e3480 < (_e3474 + (_e3473 >> bitcast<u32>(16i)))) {
                    let _e3483 = (_e3480 / 3u);
                    let _e3490 = global_22.member[(_e3483 >> bitcast<u32>(2i))][(_e3483 & 3u)];
                    let _e3496 = ((_e3490 >> bitcast<u32>(((_e3480 - (_e3483 * 3u)) * 10u))) & 1023u);
                    let _e3499 = global_17.member[_e3496];
                    let _e3501 = (_e3499.xyz - _e1258);
                    let _e3502 = dot(_e3501, _e3501);
                    let _e3504 = (_e3502 * _e3499.w);
                    let _e3507 = clamp((1f - (_e3504 * _e3504)), 0f, 1f);
                    let _e3510 = (_e3501 * inverseSqrt(max(_e3502, 0.00000001f)));
                    let _e3513 = global_19.member[_e3496];
                    let _e3516 = global_20.member[_e3496];
                    let _e3524 = clamp(((dot(-(_e3510), _e3516.xyz) * _e3513.w) + _e3516.w), 0f, 1f);
                    let _e3531 = (_e3513.xyz * ((((_e3507 * _e3507) * _e3524) * _e3524) / max(_e3502, 0.0001f)));
                    phi_12613_ = _e3531;
                    if _e1268 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3535 = global.member_21[2u];
                                let _e3536 = u32(_e3535);
                                if (_e3496 < _e3536) {
                                    let _e3540 = global.member_26[_e3496];
                                    let _e3543 = global.member_15[_e3496];
                                    let _e3552 = (_e3540.z * max((_e3543 * vec4<f32>(_e1258.x, _e1258.y, _e1258.z, 1f)).w, 0f));
                                    let _e3555 = global.member_25[0u];
                                    let _e3561 = global.member_25[1u];
                                    let _e3564 = ((_e1258 + (_e1265 * (_e3552 * _e3555))) + (_e3510 * (_e3552 * _e3561)));
                                    let _e3569 = (_e3543 * vec4<f32>(_e3564.x, _e3564.y, _e3564.z, 1f));
                                    if (_e3569.w <= 0f) {
                                        phi_12533_ = 1f;
                                        break;
                                    }
                                    let _e3574 = (_e3569.xyz / vec3(_e3569.w));
                                    let _e3576 = (_e3574.x < 0f);
                                    phi_9799_ = _e3576;
                                    if !(_e3576) {
                                        phi_9799_ = (_e3574.x > 1f);
                                    }
                                    let _e3580 = phi_9799_;
                                    phi_9806_ = _e3580;
                                    if !(_e3580) {
                                        phi_9806_ = (_e3574.y < 0f);
                                    }
                                    let _e3585 = phi_9806_;
                                    phi_9813_ = _e3585;
                                    if !(_e3585) {
                                        phi_9813_ = (_e3574.y > 1f);
                                    }
                                    let _e3590 = phi_9813_;
                                    phi_9820_ = _e3590;
                                    if !(_e3590) {
                                        phi_9820_ = (_e3574.z > 1f);
                                    }
                                    let _e3595 = phi_9820_;
                                    if _e3595 {
                                        phi_12533_ = 1f;
                                        break;
                                    }
                                    let _e3598 = _e3540.xy;
                                    let _e3600 = global.member_23;
                                    let _e3601 = _e3600.zw;
                                    let _e3604 = global.member_25[3u];
                                    let _e3606 = (_e3598 + (_e3574.xy * _e3601));
                                    let _e3608 = global.member_22;
                                    let _e3609 = _e3608.xy;
                                    let _e3610 = (_e3609 * 0.5f);
                                    let _e3611 = (_e3598 + _e3610);
                                    let _e3613 = ((_e3598 + _e3601) - _e3610);
                                    let _e3618 = vec4<f32>(_e3611.x, _e3611.y, _e3613.x, _e3613.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3622 = global.member_25[2u];
                                            let _e3623 = i32(_e3622);
                                            if (_e3623 > 0i) {
                                                let _e3628 = global.member_10[3u];
                                                let _e3636 = (fract((52.982918f * fract(dot((_e3427 + vec2((5.588238f * _e3628))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12532_ = vec2<f32>(cos(_e3636), sin(_e3636));
                                                phi_12530_ = 0f;
                                                phi_12529_ = 0f;
                                                phi_12528_ = 0i;
                                                loop {
                                                    let _e3643 = phi_12532_;
                                                    let _e3645 = phi_12530_;
                                                    let _e3647 = phi_12529_;
                                                    let _e3649 = phi_12528_;
                                                    local_57 = _e3647;
                                                    local_58 = _e3645;
                                                    if (_e3649 < _e3623) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3653 = ((f32(_e3649) + 0.5f) * (1f / f32(_e3623)));
                                                        let _e3657 = (1f - (0.5f * _e3653));
                                                        let _e3662 = clamp((_e3606 + ((_e3643 * sqrt(_e3653)) * (_e3609 * _e3604))), _e3618.xy, _e3618.zw);
                                                        let _e3667 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3662.x, _e3662.y, _e3574.z).xy, _e3574.z);
                                                        phi_12532_ = vec2<f32>(((_e3643.x * -0.7373688f) - (_e3643.y * 0.6754903f)), ((_e3643.x * 0.6754903f) + (_e3643.y * -0.7373688f)));
                                                        phi_12530_ = (_e3645 + _e3657);
                                                        phi_12529_ = (_e3647 + (_e3657 * _e3667));
                                                        phi_12528_ = (_e3649 + 1i);
                                                    }
                                                }
                                                let _e3682 = local_57;
                                                let _e3684 = local_58;
                                                phi_12531_ = (_e3682 / _e3684);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3689 = global.member_22[2u];
                                                    let _e3690 = i32(_e3689);
                                                    if (_e3690 <= 0i) {
                                                        let _e3694 = clamp(_e3606, _e3618.xy, _e3618.zw);
                                                        let _e3699 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3694.x, _e3694.y, _e3574.z).xy, _e3574.z);
                                                        phi_12527_ = _e3699;
                                                        break;
                                                    }
                                                    let _e3701 = ((_e3606 / _e3609) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3702 = floor(_e3701);
                                                    let _e3703 = (_e3701 - _e3702);
                                                    let _e3705 = (_e3690 == 1i);
                                                    if _e3705 {
                                                        let _e3706 = (_e3703 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3706);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3706);
                                                        let _e3712 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3703) / _e3712) - vec2<f32>(1f, 1f));
                                                        let _e3716 = local_2[1i];
                                                        local_3[1i] = ((_e3703 / _e3716) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3720 = (_e3703 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3720);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3720);
                                                        let _e3728 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3703 * 2f)) / _e3728) - vec2<f32>(2f, 2f));
                                                        let _e3733 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3703) / _e3733);
                                                        let _e3736 = local_2[2i];
                                                        local_3[2i] = ((_e3703 / _e3736) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3741 = select(3i, 2i, _e3705);
                                                    phi_12520_ = 0f;
                                                    phi_12517_ = 0i;
                                                    loop {
                                                        let _e3743 = phi_12520_;
                                                        let _e3745 = phi_12517_;
                                                        local_59 = _e3743;
                                                        if (_e3745 < _e3741) {
                                                            phi_12526_ = _e3743;
                                                            phi_12523_ = 0i;
                                                            loop {
                                                                let _e3748 = phi_12526_;
                                                                let _e3750 = phi_12523_;
                                                                local_73 = _e3748;
                                                                if (_e3750 < _e3741) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3754 = local_3[_e3750][0u];
                                                                    let _e3757 = local_3[_e3745][1u];
                                                                    let _e3763 = clamp((_e3609 * ((_e3702 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3754, _e3757))), _e3618.xy, _e3618.zw);
                                                                    let _e3766 = local_2[_e3750][0u];
                                                                    let _e3769 = local_2[_e3745][1u];
                                                                    let _e3775 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3763.x, _e3763.y, _e3574.z).xy, _e3574.z);
                                                                    phi_12526_ = (_e3748 + ((_e3766 * _e3769) * _e3775));
                                                                    phi_12523_ = (_e3750 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4457 = local_73;
                                                            phi_12520_ = _e4457;
                                                            phi_12517_ = (_e3745 + 1i);
                                                        }
                                                    }
                                                    let _e3781 = local_59;
                                                    phi_12527_ = (_e3781 * select(0.0069444445f, 0.0625f, _e3705));
                                                    break;
                                                }
                                            }
                                            let _e3784 = phi_12527_;
                                            phi_12531_ = _e3784;
                                            break;
                                        }
                                    }
                                    let _e3786 = phi_12531_;
                                    phi_12533_ = _e3786;
                                    break;
                                }
                                let _e3787 = (_e3496 - _e3536);
                                let _e3790 = global.member_21[3u];
                                if (_e3787 >= u32(_e3790)) {
                                    phi_12533_ = 1f;
                                    break;
                                }
                                let _e3795 = global.member_27[_e3787];
                                let _e3798 = global.member_28[_e3787];
                                let _e3800 = _e3795.xyz;
                                let _e3803 = (_e3795.w * length((_e1258 - _e3800)));
                                let _e3806 = global.member_25[0u];
                                let _e3812 = global.member_25[1u];
                                let _e3816 = (((_e1258 + (_e1265 * (_e3803 * _e3806))) + (_e3510 * (_e3803 * _e3812))) - _e3800);
                                let _e3817 = abs(_e3816);
                                let _e3820 = (_e3817.x >= _e3817.y);
                                phi_9892_ = _e3820;
                                if _e3820 {
                                    phi_9892_ = (_e3817.x >= _e3817.z);
                                }
                                let _e3824 = phi_9892_;
                                if _e3824 {
                                    phi_12499_ = select(1i, 0i, (_e3816.x > 0f));
                                    phi_12497_ = _e3817.x;
                                } else {
                                    let _e3829 = (_e3817.y >= _e3817.z);
                                    if _e3829 {
                                        phi_12500_ = select(3i, 2i, (_e3816.y > 0f));
                                    } else {
                                        phi_12500_ = select(5i, 4i, (_e3816.z > 0f));
                                    }
                                    let _e3837 = phi_12500_;
                                    phi_12499_ = _e3837;
                                    phi_12497_ = select(_e3817.z, _e3817.y, _e3829);
                                }
                                let _e3840 = phi_12499_;
                                let _e3842 = phi_12497_;
                                if (_e3842 <= 0f) {
                                    phi_12533_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3845 = local_4[_e3840];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3848 = local_5[_e3840];
                                let _e3853 = global.member_24[2u];
                                let _e3856 = (vec2<f32>(dot(_e3816, _e3845), dot(_e3816, _e3848)) / vec2((_e3842 * _e3853)));
                                let _e3860 = (_e3798.z + (_e3798.w / _e3842));
                                if (_e3860 > 1f) {
                                    phi_12533_ = 1f;
                                    break;
                                }
                                let _e3875 = global.member_24;
                                let _e3876 = _e3875.xy;
                                let _e3878 = (_e3798.xy + (vec2<f32>(f32((_e3840 - (i32(floor((f32(_e3840) / f32(3i)))) * 3i))), f32((_e3840 / 3i))) * _e3876));
                                let _e3888 = global.member_25[3u];
                                let _e3890 = (_e3878 + (vec2<f32>((0.5f + (0.5f * _e3856.x)), (0.5f - (0.5f * _e3856.y))) * _e3876));
                                let _e3892 = global.member_22;
                                let _e3893 = _e3892.xy;
                                let _e3894 = (_e3893 * 0.5f);
                                let _e3895 = (_e3878 + _e3894);
                                let _e3897 = ((_e3878 + _e3876) - _e3894);
                                let _e3902 = vec4<f32>(_e3895.x, _e3895.y, _e3897.x, _e3897.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3906 = global.member_25[2u];
                                        let _e3907 = i32(_e3906);
                                        if (_e3907 > 0i) {
                                            let _e3912 = global.member_10[3u];
                                            let _e3920 = (fract((52.982918f * fract(dot((_e3427 + vec2((5.588238f * _e3912))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12516_ = vec2<f32>(cos(_e3920), sin(_e3920));
                                            phi_12514_ = 0f;
                                            phi_12513_ = 0f;
                                            phi_12512_ = 0i;
                                            loop {
                                                let _e3927 = phi_12516_;
                                                let _e3929 = phi_12514_;
                                                let _e3931 = phi_12513_;
                                                let _e3933 = phi_12512_;
                                                local_60 = _e3931;
                                                local_61 = _e3929;
                                                if (_e3933 < _e3907) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3937 = ((f32(_e3933) + 0.5f) * (1f / f32(_e3907)));
                                                    let _e3941 = (1f - (0.5f * _e3937));
                                                    let _e3946 = clamp((_e3890 + ((_e3927 * sqrt(_e3937)) * (_e3893 * _e3888))), _e3902.xy, _e3902.zw);
                                                    let _e3951 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3946.x, _e3946.y, _e3860).xy, _e3860);
                                                    phi_12516_ = vec2<f32>(((_e3927.x * -0.7373688f) - (_e3927.y * 0.6754903f)), ((_e3927.x * 0.6754903f) + (_e3927.y * -0.7373688f)));
                                                    phi_12514_ = (_e3929 + _e3941);
                                                    phi_12513_ = (_e3931 + (_e3941 * _e3951));
                                                    phi_12512_ = (_e3933 + 1i);
                                                }
                                            }
                                            let _e3966 = local_60;
                                            let _e3968 = local_61;
                                            phi_12515_ = (_e3966 / _e3968);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3973 = global.member_22[2u];
                                                let _e3974 = i32(_e3973);
                                                if (_e3974 <= 0i) {
                                                    let _e3978 = clamp(_e3890, _e3902.xy, _e3902.zw);
                                                    let _e3983 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3978.x, _e3978.y, _e3860).xy, _e3860);
                                                    phi_12511_ = _e3983;
                                                    break;
                                                }
                                                let _e3985 = ((_e3890 / _e3893) + vec2<f32>(0.5f, 0.5f));
                                                let _e3986 = floor(_e3985);
                                                let _e3987 = (_e3985 - _e3986);
                                                let _e3989 = (_e3974 == 1i);
                                                if _e3989 {
                                                    let _e3990 = (_e3987 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3990);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3990);
                                                    let _e3996 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3987) / _e3996) - vec2<f32>(1f, 1f));
                                                    let _e4000 = local[1i];
                                                    local_1[1i] = ((_e3987 / _e4000) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4004 = (_e3987 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4004);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4004);
                                                    let _e4012 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3987 * 2f)) / _e4012) - vec2<f32>(2f, 2f));
                                                    let _e4017 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3987) / _e4017);
                                                    let _e4020 = local[2i];
                                                    local_1[2i] = ((_e3987 / _e4020) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4025 = select(3i, 2i, _e3989);
                                                phi_12504_ = 0f;
                                                phi_12501_ = 0i;
                                                loop {
                                                    let _e4027 = phi_12504_;
                                                    let _e4029 = phi_12501_;
                                                    local_62 = _e4027;
                                                    if (_e4029 < _e4025) {
                                                        phi_12510_ = _e4027;
                                                        phi_12507_ = 0i;
                                                        loop {
                                                            let _e4032 = phi_12510_;
                                                            let _e4034 = phi_12507_;
                                                            local_74 = _e4032;
                                                            if (_e4034 < _e4025) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4038 = local_1[_e4034][0u];
                                                                let _e4041 = local_1[_e4029][1u];
                                                                let _e4047 = clamp((_e3893 * ((_e3986 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4038, _e4041))), _e3902.xy, _e3902.zw);
                                                                let _e4050 = local[_e4034][0u];
                                                                let _e4053 = local[_e4029][1u];
                                                                let _e4059 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4047.x, _e4047.y, _e3860).xy, _e3860);
                                                                phi_12510_ = (_e4032 + ((_e4050 * _e4053) * _e4059));
                                                                phi_12507_ = (_e4034 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4476 = local_74;
                                                        phi_12504_ = _e4476;
                                                        phi_12501_ = (_e4029 + 1i);
                                                    }
                                                }
                                                let _e4065 = local_62;
                                                phi_12511_ = (_e4065 * select(0.0069444445f, 0.0625f, _e3989));
                                                break;
                                            }
                                        }
                                        let _e4068 = phi_12511_;
                                        phi_12515_ = _e4068;
                                        break;
                                    }
                                }
                                let _e4070 = phi_12515_;
                                phi_12533_ = _e4070;
                                break;
                            }
                        }
                        let _e4072 = phi_12533_;
                        phi_12613_ = (_e3531 * _e4072);
                    }
                    let _e4075 = phi_12613_;
                    let _e4077 = normalize((_e3510 + _e1260));
                    let _e4079 = clamp(dot(_e1250, _e3510), 0f, 1f);
                    let _e4081 = clamp(dot(_e1250, _e4077), 0f, 1f);
                    let _e4087 = (_e2953 + (_e2990 * pow((1f - clamp(dot(_e1260, _e4077), 0f, 1f)), 5f)));
                    let _e4090 = (((_e4081 * _e4081) * _e2995) + 1f);
                    local_72 = (_e3478 + (((((vec3<f32>(1f, 1f, 1f) - _e4087) * _e2951) + ((_e4087 * ((_e2993 / ((3.1415927f * _e4090) * _e4090)) * (0.5f / max(((_e4079 * _e3005) + (_e2985 * sqrt((((_e4079 * _e4079) * _e3002) + _e2993)))), 0.00001f)))) * 3.1415927f)) * _e4079) * _e4075));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4443 = local_72;
                    phi_12615_ = _e4443;
                    phi_12496_ = (_e3480 + bitcast<u32>(1i));
                }
            }
            let _e4487 = local_75;
            phi_12670_ = _e4487;
        }
        let _e4115 = phi_12670_;
        phi_12667_ = _e4115;
    }
    let _e4117 = phi_12667_;
    let _e4120 = global_9.member_1[1u];
    let _e4124 = global_9.member_5;
    let _e4126 = textureSample(global_32, global_6, _e275);
    let _e4129 = global_29;
    let _e4134 = global_31[2u];
    let _e4138 = -(length(_e1259));
    let _e4141 = global.member_7[3u];
    let _e4147 = global.member_9[3u];
    phi_12716_ = (1f - exp((_e4138 * _e4141)));
    if (_e4147 != 0f) {
        let _e4151 = (_e4147 * (_e1258 - _e1257).y);
        if (abs(_e4151) < 0.0001f) {
            phi_12713_ = (1f - (0.5f * _e4151));
        } else {
            phi_12713_ = ((1f - exp(min(-(_e4151), 60f))) / _e4151);
        }
        let _e4162 = phi_12713_;
        let _e4166 = global.member_6[1u];
        let _e4169 = global.member_6[3u];
        phi_12716_ = (1f - exp(((_e4138 * (_e4141 * exp(min((-(_e4147) * (_e4166 - _e4169)), 30f)))) * _e4162)));
    }
    let _e4180 = phi_12716_;
    let _e4182 = global.member_7;
    let _e4185 = mix((mix(_e4117, _e2021, vec3(_e4120)) + (((_e4124.xyz * _e4126.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4129.yzw)) * _e4134)), _e4182.xyz, vec3(_e4180));
    let _e4188 = global.member_33[3u];
    phi_12717_ = _e4185;
    if (_e4188 > 0.5f) {
        phi_12717_ = (_e4185 / (vec3<f32>(1f, 1f, 1f) + _e4185));
    }
    let _e4193 = phi_12717_;
    global_33 = vec4<f32>(_e4193.x, _e4193.y, _e4193.z, (((_e443 * _e446) * _e433.w) * _e454));
    let _e4198 = global_35;
    let _e4199 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4199.w <= 0f) {
                phi_12718_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12718_ = (((_e4199.xy / vec2(_e4199.w)) - (_e4198.xy / vec2(_e4198.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4213 = phi_12718_;
    global_34 = _e4213;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @location(9) param_10: vec4<f32>, @builtin(front_facing) param_11: bool, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    global_13 = param_4;
    global_14 = param_5;
    global_15 = param_6;
    global_18 = param_7;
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

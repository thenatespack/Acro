// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 0f93ae446a41e03b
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
    var phi_22448_: vec2<f32>;
    var phi_22449_: vec2<f32>;
    var phi_22450_: vec2<f32>;
    var phi_22451_: vec2<f32>;
    var phi_22452_: vec2<f32>;
    var phi_22453_: vec2<f32>;
    var phi_22454_: vec2<f32>;
    var phi_22455_: vec2<f32>;
    var phi_22456_: vec2<f32>;
    var phi_22457_: vec4<f32>;
    var phi_22458_: vec4<f32>;
    var phi_22459_: vec4<f32>;
    var phi_22605_: vec4<f32>;
    var phi_22586_: vec2<f32>;
    var phi_22562_: vec4<f32>;
    var phi_22545_: vec2<f32>;
    var phi_22523_: vec4<f32>;
    var phi_22507_: vec2<f32>;
    var phi_22491_: vec3<f32>;
    var phi_22474_: vec3<f32>;
    var phi_22460_: vec4<f32>;
    var phi_22463_: vec3<f32>;
    var phi_22461_: f32;
    var local_28: vec3<f32>;
    var phi_23127_: vec2<f32>;
    var phi_23076_: f32;
    var phi_22717_: vec3<f32>;
    var phi_22533_: vec2<f32>;
    var phi_22534_: vec3<f32>;
    var phi_22578_: vec3<f32>;
    var phi_22571_: vec2<f32>;
    var phi_22572_: vec3<f32>;
    var phi_22621_: vec3<f32>;
    var phi_22614_: vec2<f32>;
    var phi_22615_: vec3<f32>;
    var phi_22622_: vec3<f32>;
    var phi_22466_: vec2<f32>;
    var phi_22467_: vec3<f32>;
    var phi_22628_: vec3<f32>;
    var phi_22627_: vec3<f32>;
    var phi_22626_: vec3<f32>;
    var phi_22623_: f32;
    var phi_4214_: bool;
    var phi_23186_: vec3<f32>;
    var phi_22629_: i32;
    var phi_6837_: bool;
    var local_29: i32;
    var local_30: i32;
    var local_31: i32;
    var phi_6950_: bool;
    var phi_6957_: bool;
    var phi_6964_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var phi_22634_: f32;
    var phi_22631_: i32;
    var phi_22640_: f32;
    var phi_22637_: i32;
    var local_35: f32;
    var phi_22641_: f32;
    var phi_22642_: f32;
    var local_36: i32;
    var local_37: i32;
    var local_38: i32;
    var phi_7237_: bool;
    var phi_7244_: bool;
    var phi_7251_: bool;
    var phi_22654_: f32;
    var phi_22651_: i32;
    var phi_22660_: f32;
    var phi_22657_: i32;
    var local_39: f32;
    var phi_22661_: f32;
    var phi_22662_: f32;
    var phi_22683_: f32;
    var phi_22680_: vec3<f32>;
    var phi_22682_: f32;
    var phi_22679_: vec3<f32>;
    var phi_22685_: vec3<f32>;
    var phi_22684_: f32;
    var phi_23228_: f32;
    var phi_23172_: vec3<f32>;
    var phi_22938_: vec4<f32>;
    var phi_23012_: vec4<f32>;
    var phi_23013_: vec4<f32>;
    var phi_23014_: vec4<f32>;
    var phi_23015_: f32;
    var phi_23326_: f32;
    var phi_23853_: vec3<f32>;
    var phi_23852_: i32;
    var local_40: vec3<f32>;
    var phi_23854_: vec3<f32>;
    var phi_23864_: vec3<f32>;
    var phi_23863_: i32;
    var local_41: vec3<f32>;
    var phi_23865_: vec3<f32>;
    var phi_23871_: vec3<f32>;
    var phi_23870_: i32;
    var phi_24132_: f32;
    var phi_24170_: vec3<f32>;
    var phi_24169_: vec3<f32>;
    var local_42: vec3<f32>;
    var phi_23881_: vec3<f32>;
    var phi_23882_: vec3<f32>;
    var phi_23878_: u32;
    var phi_10863_: bool;
    var phi_10870_: bool;
    var phi_10877_: bool;
    var phi_10884_: bool;
    var phi_24038_: f32;
    var phi_24035_: i32;
    var phi_24044_: f32;
    var phi_24041_: i32;
    var local_43: f32;
    var phi_24045_: f32;
    var phi_10954_: bool;
    var phi_24023_: i32;
    var phi_24022_: i32;
    var phi_24020_: f32;
    var phi_24027_: f32;
    var phi_24024_: i32;
    var phi_24033_: f32;
    var phi_24030_: i32;
    var local_44: f32;
    var phi_24034_: f32;
    var phi_24046_: f32;
    var phi_24097_: vec3<f32>;
    var phi_23880_: vec3<f32>;
    var phi_23045_: vec4<f32>;
    var phi_23059_: vec4<f32>;
    var phi_23060_: vec4<f32>;
    var phi_23061_: vec4<f32>;
    var phi_23177_: f32;
    var phi_23164_: f32;
    var phi_23214_: vec3<f32>;
    var phi_23213_: vec3<f32>;
    var phi_23218_: f32;
    var phi_23217_: f32;
    var phi_23340_: vec3<f32>;
    var phi_23244_: vec3<f32>;
    var phi_23243_: i32;
    var local_45: vec3<f32>;
    var phi_23247_: i32;
    var phi_23248_: i32;
    var phi_23254_: i32;
    var phi_23255_: i32;
    var phi_23298_: vec3<f32>;
    var phi_23286_: vec2<f32>;
    var phi_23262_: vec3<f32>;
    var phi_4746_: bool;
    var phi_23282_: f32;
    var phi_23281_: vec3<f32>;
    var phi_23280_: i32;
    var local_46: vec3<f32>;
    var local_47: f32;
    var phi_23283_: vec3<f32>;
    var phi_23307_: vec3<f32>;
    var phi_23347_: vec3<f32>;
    var phi_23346_: i32;
    var phi_23847_: f32;
    var phi_24140_: vec3<f32>;
    var phi_24139_: vec3<f32>;
    var phi_23348_: vec3<f32>;
    var phi_23371_: i32;
    var phi_23372_: i32;
    var phi_23378_: i32;
    var phi_23379_: i32;
    var phi_23385_: vec3<f32>;
    var phi_23467_: vec3<f32>;
    var phi_23401_: f32;
    var phi_23400_: i32;
    var phi_23402_: f32;
    var phi_23403_: vec3<f32>;
    var phi_23404_: vec3<f32>;
    var phi_23405_: i32;
    var phi_23406_: i32;
    var phi_23412_: vec2<u32>;
    var phi_23414_: vec2<u32>;
    var phi_23417_: vec2<u32>;
    var phi_23418_: vec2<u32>;
    var phi_23419_: i32;
    var phi_23420_: i32;
    var phi_23426_: vec2<u32>;
    var phi_23428_: vec2<u32>;
    var phi_23431_: vec2<u32>;
    var phi_23432_: vec2<u32>;
    var phi_24154_: vec3<f32>;
    var phi_24153_: f32;
    var local_48: f32;
    var local_49: vec3<f32>;
    var phi_4864_: bool;
    var phi_23542_: f32;
    var phi_23541_: vec3<f32>;
    var phi_23540_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_23543_: vec3<f32>;
    var phi_23577_: vec3<f32>;
    var phi_23576_: vec3<f32>;
    var phi_23813_: vec3<f32>;
    var phi_23812_: vec3<f32>;
    var phi_23678_: u32;
    var phi_16901_: bool;
    var phi_16908_: bool;
    var phi_16915_: bool;
    var phi_16922_: bool;
    var phi_23697_: f32;
    var phi_23694_: i32;
    var phi_23703_: f32;
    var phi_23700_: i32;
    var local_52: f32;
    var phi_23704_: f32;
    var phi_16992_: bool;
    var phi_23682_: i32;
    var phi_23681_: i32;
    var phi_23679_: f32;
    var phi_23686_: f32;
    var phi_23683_: i32;
    var phi_23692_: f32;
    var phi_23689_: i32;
    var local_53: f32;
    var phi_23693_: f32;
    var phi_23705_: f32;
    var phi_23810_: vec3<f32>;
    var phi_23883_: vec3<f32>;
    var phi_23879_: vec3<f32>;
    var phi_23962_: f32;
    var phi_23965_: f32;
    var phi_23975_: vec3<f32>;
    var phi_23974_: i32;
    var local_54: vec3<f32>;
    var phi_23976_: vec3<f32>;
    var phi_23980_: vec3<f32>;
    var phi_23979_: i32;
    var phi_24015_: f32;
    var phi_24184_: vec3<f32>;
    var phi_24183_: vec3<f32>;
    var phi_23981_: vec3<f32>;
    var phi_24012_: vec3<f32>;
    var phi_24013_: vec3<f32>;
    var phi_24014_: vec2<f32>;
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

    let _e275 = global_8.member_2;
    let _e277 = global_24;
    let _e281 = global_8.member_2[2u];
    let _e284 = global_8.member_3;
    let _e289 = global_8.member_3[2u];
    let _e291 = vec2<f32>((dot(_e275.xy, _e277) + _e281), (dot(_e284.xy, _e277) + _e289));
    let _e294 = global_8.member_7[0u];
    let _e295 = (_e294 > 0f);
    if _e295 {
        let _e298 = global_8.member_7[1u];
        let _e299 = global_12;
        let _e300 = global_13;
        let _e301 = global_14;
        let _e304 = global_9;
        let _e307 = normalize((transpose(mat3x3<f32>(_e299, _e300, _e301)) * normalize(_e304)));
        let _e310 = max((abs(_e307) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e311 = (_e310 * _e310);
        let _e319 = (_e311 / vec3(max(((_e311.x + _e311.y) + _e311.z), 0.00000001f)));
        let _e320 = global_11;
        let _e321 = (_e320 * _e294);
        let _e322 = dpdx(_e320);
        let _e323 = (_e322 * _e294);
        let _e324 = dpdy(_e320);
        let _e325 = (_e324 * _e294);
        let _e327 = global_8.member_7;
        let _e328 = _e327.zw;
        let _e331 = ((_e298 > 0.5f) && (_e298 < 1.5f));
        if _e331 {
            phi_22448_ = _e321.yz;
        } else {
            phi_22448_ = vec2<f32>(_e321.z, -(_e321.y));
        }
        let _e338 = phi_22448_;
        let _e339 = (_e338 + _e328);
        let _e340 = (_e298 > 1.5f);
        if _e340 {
            phi_22449_ = _e321.zx;
        } else {
            phi_22449_ = _e321.xz;
        }
        let _e344 = phi_22449_;
        let _e345 = (_e344 + _e328);
        if _e331 {
            phi_22450_ = _e321.yx;
        } else {
            phi_22450_ = vec2<f32>(_e321.x, -(_e321.y));
        }
        let _e352 = phi_22450_;
        let _e353 = (_e352 + _e328);
        if _e331 {
            phi_22451_ = _e323.yz;
        } else {
            phi_22451_ = vec2<f32>(_e323.z, -(_e323.y));
        }
        let _e360 = phi_22451_;
        if _e331 {
            phi_22452_ = _e325.yz;
        } else {
            phi_22452_ = vec2<f32>(_e325.z, -(_e325.y));
        }
        let _e367 = phi_22452_;
        let _e372 = vec4<f32>(_e360.x, _e360.y, _e367.x, _e367.y);
        if _e340 {
            phi_22453_ = _e323.zx;
        } else {
            phi_22453_ = _e323.xz;
        }
        let _e376 = phi_22453_;
        if _e340 {
            phi_22454_ = _e325.zx;
        } else {
            phi_22454_ = _e325.xz;
        }
        let _e380 = phi_22454_;
        let _e385 = vec4<f32>(_e376.x, _e376.y, _e380.x, _e380.y);
        if _e331 {
            phi_22455_ = _e323.yx;
        } else {
            phi_22455_ = vec2<f32>(_e323.x, -(_e323.y));
        }
        let _e392 = phi_22455_;
        if _e331 {
            phi_22456_ = _e325.yx;
        } else {
            phi_22456_ = vec2<f32>(_e325.x, -(_e325.y));
        }
        let _e399 = phi_22456_;
        let _e404 = vec4<f32>(_e392.x, _e392.y, _e399.x, _e399.y);
        phi_22457_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e319.x > 0f) {
            let _e409 = textureSampleGrad(global_25, global_5, _e339, _e372.xy, _e372.zw);
            phi_22457_ = (_e409 * _e319.x);
        }
        let _e412 = phi_22457_;
        phi_22458_ = _e412;
        if (_e319.y > 0f) {
            let _e417 = textureSampleGrad(global_25, global_5, _e345, _e385.xy, _e385.zw);
            phi_22458_ = (_e412 + (_e417 * _e319.y));
        }
        let _e421 = phi_22458_;
        phi_22459_ = _e421;
        if (_e319.z > 0f) {
            let _e426 = textureSampleGrad(global_25, global_5, _e353, _e404.xy, _e404.zw);
            phi_22459_ = (_e421 + (_e426 * _e319.z));
        }
        let _e430 = phi_22459_;
        phi_22605_ = _e404;
        phi_22586_ = _e353;
        phi_22562_ = _e385;
        phi_22545_ = _e345;
        phi_22523_ = _e372;
        phi_22507_ = _e339;
        phi_22491_ = _e319;
        phi_22474_ = _e307;
        phi_22460_ = _e430;
    } else {
        let _e431 = textureSample(global_25, global_5, _e291);
        phi_22605_ = vec4<f32>();
        phi_22586_ = vec2<f32>();
        phi_22562_ = vec4<f32>();
        phi_22545_ = vec2<f32>();
        phi_22523_ = vec4<f32>();
        phi_22507_ = vec2<f32>();
        phi_22491_ = vec3<f32>();
        phi_22474_ = vec3<f32>();
        phi_22460_ = _e431;
    }
    let _e433 = phi_22605_;
    let _e435 = phi_22586_;
    let _e437 = phi_22562_;
    let _e439 = phi_22545_;
    let _e441 = phi_22523_;
    let _e443 = phi_22507_;
    let _e445 = phi_22491_;
    let _e447 = phi_22474_;
    let _e449 = phi_22460_;
    let _e450 = global_26;
    let _e451 = _e450.xyz;
    let _e453 = global_8.member;
    let _e456 = _e449.xyz;
    let _e459 = global_26[3u];
    let _e462 = global_8.member[3u];
    let _e466 = global_27;
    let _e468 = (((_e451 * _e453.xyz) * _e456) * _e466.xyz);
    let _e470 = global_27[3u];
    let _e474 = global_8.member_1[0u];
    phi_22463_ = _e468;
    if (_e474 > 0.5f) {
        let _e476 = global_17;
        let _e479 = floor((_e476.xz * vec2<f32>(0.5f, 0.5f)));
        let _e483 = abs((_e479.x + _e479.y));
        phi_22463_ = (_e468 * select(0.75f, 1f, ((_e483 - (floor((_e483 / 2f)) * 2f)) < 0.5f)));
    }
    let _e492 = phi_22463_;
    let _e495 = global_8.member_3[3u];
    phi_23127_ = vec2<f32>(0f, 0f);
    phi_23076_ = 0f;
    phi_22717_ = _e492;
    if (_e495 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e500 = global_8.member_2[3u];
                let _e502 = vec4<f32>(_e500, _e495, 0f, 0f).xyy;
                let _e504 = floor((_e502 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e506 = (_e502 - (_e504 * 65536f));
                let _e508 = floor((_e506 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e510 = (_e506 - (_e508 * 256f));
                let _e522 = (_e504.y - 128f);
                let _e529 = (floor((_e522 * 0.03125f)) * 0.33333334f);
                let _e533 = global_9;
                let _e534 = normalize(_e533);
                let _e535 = global_10;
                let _e536 = _e535.xyz;
                let _e537 = dot(_e534, _e536);
                let _e543 = ((_e537 / max(length((_e536 - (_e534 * _e537))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e510.x, _e508.x, _e504.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_55 = (vec2<f32>(_e510.y, _e508.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e543) < -2f) {
                    phi_22461_ = 0f;
                    break;
                }
                let _e546 = global_11;
                let _e547 = (_e546 * (4f * exp2(((_e522 - (floor((_e522 / 32f)) * 32f)) * 0.33333334f))));
                let _e548 = floor(_e547);
                let _e549 = (_e547 - _e548);
                let _e553 = ((_e549 * _e549) * (vec3<f32>(3f, 3f, 3f) - (_e549 * 2f)));
                let _e555 = bitcast<vec3<u32>>(vec3<i32>(_e548));
                let _e564 = ((((_e555.x * 1597334677u) ^ (_e555.y * 3812015801u)) ^ (_e555.z * 2798796415u)) * 1597334677u);
                let _e573 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(1f, 0f, 0f))));
                let _e582 = ((((_e573.x * 1597334677u) ^ (_e573.y * 3812015801u)) ^ (_e573.z * 2798796415u)) * 1597334677u);
                let _e593 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(0f, 1f, 0f))));
                let _e602 = ((((_e593.x * 1597334677u) ^ (_e593.y * 3812015801u)) ^ (_e593.z * 2798796415u)) * 1597334677u);
                let _e611 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(1f, 1f, 0f))));
                let _e620 = ((((_e611.x * 1597334677u) ^ (_e611.y * 3812015801u)) ^ (_e611.z * 2798796415u)) * 1597334677u);
                let _e632 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(0f, 0f, 1f))));
                let _e641 = ((((_e632.x * 1597334677u) ^ (_e632.y * 3812015801u)) ^ (_e632.z * 2798796415u)) * 1597334677u);
                let _e650 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(1f, 0f, 1f))));
                let _e659 = ((((_e650.x * 1597334677u) ^ (_e650.y * 3812015801u)) ^ (_e650.z * 2798796415u)) * 1597334677u);
                let _e669 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(0f, 1f, 1f))));
                let _e678 = ((((_e669.x * 1597334677u) ^ (_e669.y * 3812015801u)) ^ (_e669.z * 2798796415u)) * 1597334677u);
                let _e687 = bitcast<vec3<u32>>(vec3<i32>((_e548 + vec3<f32>(1f, 1f, 1f))));
                let _e696 = ((((_e687.x * 1597334677u) ^ (_e687.y * 3812015801u)) ^ (_e687.z * 2798796415u)) * 1597334677u);
                let _e709 = ((_e547 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e710 = floor(_e709);
                let _e711 = (_e709 - _e710);
                let _e715 = ((_e711 * _e711) * (vec3<f32>(3f, 3f, 3f) - (_e711 * 2f)));
                let _e717 = bitcast<vec3<u32>>(vec3<i32>(_e710));
                let _e726 = ((((_e717.x * 1597334677u) ^ (_e717.y * 3812015801u)) ^ (_e717.z * 2798796415u)) * 1597334677u);
                let _e735 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(1f, 0f, 0f))));
                let _e744 = ((((_e735.x * 1597334677u) ^ (_e735.y * 3812015801u)) ^ (_e735.z * 2798796415u)) * 1597334677u);
                let _e755 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(0f, 1f, 0f))));
                let _e764 = ((((_e755.x * 1597334677u) ^ (_e755.y * 3812015801u)) ^ (_e755.z * 2798796415u)) * 1597334677u);
                let _e773 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(1f, 1f, 0f))));
                let _e782 = ((((_e773.x * 1597334677u) ^ (_e773.y * 3812015801u)) ^ (_e773.z * 2798796415u)) * 1597334677u);
                let _e794 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(0f, 0f, 1f))));
                let _e803 = ((((_e794.x * 1597334677u) ^ (_e794.y * 3812015801u)) ^ (_e794.z * 2798796415u)) * 1597334677u);
                let _e812 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(1f, 0f, 1f))));
                let _e821 = ((((_e812.x * 1597334677u) ^ (_e812.y * 3812015801u)) ^ (_e812.z * 2798796415u)) * 1597334677u);
                let _e831 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(0f, 1f, 1f))));
                let _e840 = ((((_e831.x * 1597334677u) ^ (_e831.y * 3812015801u)) ^ (_e831.z * 2798796415u)) * 1597334677u);
                let _e849 = bitcast<vec3<u32>>(vec3<i32>((_e710 + vec3<f32>(1f, 1f, 1f))));
                let _e858 = ((((_e849.x * 1597334677u) ^ (_e849.y * 3812015801u)) ^ (_e849.z * 2798796415u)) * 1597334677u);
                let _e871 = mix(0.45f, 0.05f, _e529);
                phi_22461_ = smoothstep(-(_e871), _e871, ((_e543 + -24.45f) + ((((mix(mix(mix((f32(((_e564 ^ (_e564 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e582 ^ (_e582 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e553.x), mix((f32(((_e602 ^ (_e602 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e620 ^ (_e620 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e553.x), _e553.y), mix(mix((f32(((_e641 ^ (_e641 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e659 ^ (_e659 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e553.x), mix((f32(((_e678 ^ (_e678 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e696 ^ (_e696 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e553.x), _e553.y), _e553.z) * 0.65f) + (mix(mix(mix((f32(((_e726 ^ (_e726 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e744 ^ (_e744 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e715.x), mix((f32(((_e764 ^ (_e764 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e782 ^ (_e782 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e715.x), _e715.y), mix(mix((f32(((_e803 ^ (_e803 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e821 ^ (_e821 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e715.x), mix((f32(((_e840 ^ (_e840 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e858 ^ (_e858 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e715.x), _e715.y), _e715.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e529))));
                break;
            }
        }
        let _e880 = phi_22461_;
        let _e882 = local_28;
        let _e8241 = local_55;
        phi_23127_ = _e8241;
        phi_23076_ = _e880;
        phi_22717_ = mix(_e492, ((_e451 * _e882) * mix(vec3<f32>(1f, 1f, 1f), (_e456 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e880));
    }
    let _e890 = phi_23127_;
    let _e892 = phi_23076_;
    let _e894 = phi_22717_;
    let _e895 = global_9;
    let _e896 = normalize(_e895);
    let _e899 = global_8.member_6[1u];
    let _e900 = (_e899 > 0.5f);
    if (_e900 && _e295) {
        let _e904 = global_8.member_7[1u];
        let _e907 = ((_e904 > 0.5f) && (_e904 < 1.5f));
        let _e909 = sign((_e447 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_22578_ = vec3<f32>(0f, 0f, 0f);
        if (_e445.x > 0f) {
            let _e912 = vec3(_e907);
            let _e913 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e912);
            let _e914 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e912);
            let _e916 = vec3<f32>(_e909.x, 0f, 0f);
            let _e919 = textureSampleGrad(global_15, global_5, _e443, _e441.xy, _e441.zw);
            let _e922 = global_8.member_6[2u];
            if (_e922 > 0.5f) {
                if (_e922 > 1.5f) {
                    phi_22533_ = _e919.xw;
                } else {
                    phi_22533_ = _e919.xy;
                }
                let _e928 = phi_22533_;
                let _e930 = ((_e928 * 2f) - vec2<f32>(1f, 1f));
                phi_22534_ = vec3<f32>(_e930.x, _e930.y, sqrt(clamp((1f - dot(_e930, _e930)), 0f, 1f)));
            } else {
                phi_22534_ = ((_e919.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e942 = phi_22534_;
            let _e945 = global_8.member_4[2u];
            let _e947 = (_e942.xy * _e945);
            let _e952 = vec3<f32>(_e947.x, _e942.y, _e942.z);
            let _e962 = (vec3<f32>(dot(_e447, _e913), dot(_e447, _e914), dot(_e447, _e916)) + vec3<f32>(0f, 0f, 1f));
            let _e963 = (vec3<f32>(_e952.x, _e947.y, _e952.z) * vec3<f32>(-1f, -1f, 1f));
            let _e969 = (((_e962 * dot(_e962, _e963)) / vec3(_e962.z)) - _e963);
            phi_22578_ = ((((_e913 * _e969.x) + (_e914 * _e969.y)) + (_e916 * _e969.z)) * _e445.x);
        }
        let _e980 = phi_22578_;
        phi_22621_ = _e980;
        if (_e445.y > 0f) {
            let _e984 = vec3((_e904 > 1.5f));
            let _e985 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e984);
            let _e986 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e984);
            let _e988 = vec3<f32>(0f, _e909.y, 0f);
            let _e991 = textureSampleGrad(global_15, global_5, _e439, _e437.xy, _e437.zw);
            let _e994 = global_8.member_6[2u];
            if (_e994 > 0.5f) {
                if (_e994 > 1.5f) {
                    phi_22571_ = _e991.xw;
                } else {
                    phi_22571_ = _e991.xy;
                }
                let _e1000 = phi_22571_;
                let _e1002 = ((_e1000 * 2f) - vec2<f32>(1f, 1f));
                phi_22572_ = vec3<f32>(_e1002.x, _e1002.y, sqrt(clamp((1f - dot(_e1002, _e1002)), 0f, 1f)));
            } else {
                phi_22572_ = ((_e991.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1014 = phi_22572_;
            let _e1017 = global_8.member_4[2u];
            let _e1019 = (_e1014.xy * _e1017);
            let _e1024 = vec3<f32>(_e1019.x, _e1014.y, _e1014.z);
            let _e1034 = (vec3<f32>(dot(_e447, _e985), dot(_e447, _e986), dot(_e447, _e988)) + vec3<f32>(0f, 0f, 1f));
            let _e1035 = (vec3<f32>(_e1024.x, _e1019.y, _e1024.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1041 = (((_e1034 * dot(_e1034, _e1035)) / vec3(_e1034.z)) - _e1035);
            phi_22621_ = (_e980 + ((((_e985 * _e1041.x) + (_e986 * _e1041.y)) + (_e988 * _e1041.z)) * _e445.y));
        }
        let _e1053 = phi_22621_;
        phi_22622_ = _e1053;
        if (_e445.z > 0f) {
            let _e1056 = vec3(_e907);
            let _e1057 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1056);
            let _e1058 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1056);
            let _e1060 = vec3<f32>(0f, 0f, _e909.z);
            let _e1063 = textureSampleGrad(global_15, global_5, _e435, _e433.xy, _e433.zw);
            let _e1066 = global_8.member_6[2u];
            if (_e1066 > 0.5f) {
                if (_e1066 > 1.5f) {
                    phi_22614_ = _e1063.xw;
                } else {
                    phi_22614_ = _e1063.xy;
                }
                let _e1072 = phi_22614_;
                let _e1074 = ((_e1072 * 2f) - vec2<f32>(1f, 1f));
                phi_22615_ = vec3<f32>(_e1074.x, _e1074.y, sqrt(clamp((1f - dot(_e1074, _e1074)), 0f, 1f)));
            } else {
                phi_22615_ = ((_e1063.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1086 = phi_22615_;
            let _e1089 = global_8.member_4[2u];
            let _e1091 = (_e1086.xy * _e1089);
            let _e1096 = vec3<f32>(_e1091.x, _e1086.y, _e1086.z);
            let _e1106 = (vec3<f32>(dot(_e447, _e1057), dot(_e447, _e1058), dot(_e447, _e1060)) + vec3<f32>(0f, 0f, 1f));
            let _e1107 = (vec3<f32>(_e1096.x, _e1091.y, _e1096.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1113 = (((_e1106 * dot(_e1106, _e1107)) / vec3(_e1106.z)) - _e1107);
            phi_22622_ = (_e1053 + ((((_e1057 * _e1113.x) + (_e1058 * _e1113.y)) + (_e1060 * _e1113.z)) * _e445.z));
        }
        let _e1125 = phi_22622_;
        let _e1126 = global_12;
        let _e1127 = global_13;
        let _e1128 = global_14;
        let _e1131 = cross(_e1126, _e1127);
        phi_22626_ = normalize(((mat3x3<f32>(cross(_e1127, _e1128), cross(_e1128, _e1126), _e1131) * _e1125) * select(1f, -1f, (dot(_e1131, _e1128) < 0f))));
    } else {
        phi_22627_ = _e896;
        if _e900 {
            let _e1139 = global_10;
            let _e1140 = _e1139.xyz;
            let _e1143 = (_e1140 - (_e896 * dot(_e896, _e1140)));
            phi_22628_ = _e896;
            if (dot(_e1143, _e1143) > 0.000000000001f) {
                let _e1146 = normalize(_e1143);
                let _e1149 = global_10[3u];
                let _e1153 = textureSample(global_15, global_5, _e291);
                let _e1156 = global_8.member_6[2u];
                if (_e1156 > 0.5f) {
                    if (_e1156 > 1.5f) {
                        phi_22466_ = _e1153.xw;
                    } else {
                        phi_22466_ = _e1153.xy;
                    }
                    let _e1162 = phi_22466_;
                    let _e1164 = ((_e1162 * 2f) - vec2<f32>(1f, 1f));
                    phi_22467_ = vec3<f32>(_e1164.x, _e1164.y, sqrt(clamp((1f - dot(_e1164, _e1164)), 0f, 1f)));
                } else {
                    phi_22467_ = ((_e1153.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1176 = phi_22467_;
                let _e1179 = global_8.member_4[2u];
                let _e1181 = (_e1176.xy * _e1179);
                phi_22628_ = normalize((((_e1146 * _e1181.x) + ((cross(_e896, _e1146) * select(1f, -1f, (_e1149 < 0f))) * _e1181.y)) + (_e896 * _e1176.z)));
            }
            let _e1192 = phi_22628_;
            phi_22627_ = _e1192;
        }
        let _e1194 = phi_22627_;
        phi_22626_ = _e1194;
    }
    let _e1196 = phi_22626_;
    let _e1199 = global_8.member_5[3u];
    let _e1200 = (_e1199 > 0.5f);
    if _e1200 {
        let _e1203 = global_8.member_1[2u];
        phi_22623_ = clamp(_e1203, 0f, 1f);
    } else {
        phi_22623_ = 0f;
    }
    let _e1206 = phi_22623_;
    phi_4214_ = _e1200;
    if _e1200 {
        let _e1207 = global_28;
        phi_4214_ = !(_e1207);
    }
    let _e1210 = phi_4214_;
    phi_23186_ = _e1196;
    if (_e1210 && (_e1206 <= 0f)) {
        phi_23186_ = -(_e1196);
    }
    let _e1215 = phi_23186_;
    let _e1217 = global.member_4;
    let _e1219 = normalize(_e1217.xyz);
    let _e1221 = global.member_6;
    let _e1222 = _e1221.xyz;
    let _e1223 = global_17;
    let _e1224 = (_e1222 - _e1223);
    let _e1225 = normalize(_e1224);
    let _e1227 = normalize((_e1219 + _e1225));
    let _e1228 = global_28;
    let _e1230 = (_e896 * select(-1f, 1f, _e1228));
    let _e1232 = global_29[0u];
    let _e1233 = (_e1232 > 0.5f);
    let _e1236 = global.member_5[3u];
    phi_23228_ = 1f;
    phi_23172_ = _e894;
    if ((_e1236 > 0.5f) && _e1233) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1242 = global.member_21[0u];
                let _e1243 = i32(_e1242);
                let _e1245 = global.member_20;
                let _e1250 = global.member_20[3u];
                let _e1251 = (dot(_e1245.xyz, _e1223) + _e1250);
                phi_22629_ = 0i;
                loop {
                    let _e1253 = phi_22629_;
                    local_29 = _e1253;
                    local_30 = _e1253;
                    local_31 = _e1253;
                    local_32 = _e1253;
                    local_33 = _e1253;
                    local_34 = _e1253;
                    local_36 = _e1253;
                    local_37 = _e1253;
                    local_38 = _e1253;
                    let _e1255 = (_e1253 < (_e1243 - 1i));
                    phi_6837_ = _e1255;
                    if _e1255 {
                        let _e1258 = global.member_16[_e1253];
                        phi_6837_ = (_e1251 > _e1258);
                    }
                    let _e1261 = phi_6837_;
                    if _e1261 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_22629_ = (_e1253 + 1i);
                    }
                }
                let _e1265 = local_29;
                let _e1267 = global.member_16[_e1265];
                if (_e1251 > _e1267) {
                    phi_22685_ = vec3<f32>(1f, 1f, 1f);
                    phi_22684_ = 1f;
                    break;
                }
                let _e1271 = local_30;
                let _e1273 = global.member_18[_e1271];
                let _e1275 = (_e1223 + (_e1230 * _e1273));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1279 = local_31;
                        let _e1281 = global.member_14[_e1279];
                        let _e1286 = (_e1281 * vec4<f32>(_e1275.x, _e1275.y, _e1275.z, 1f));
                        let _e1288 = (_e1286.x < 0f);
                        phi_6950_ = _e1288;
                        if !(_e1288) {
                            phi_6950_ = (_e1286.x > 1f);
                        }
                        let _e1292 = phi_6950_;
                        phi_6957_ = _e1292;
                        if !(_e1292) {
                            phi_6957_ = (_e1286.y < 0f);
                        }
                        let _e1297 = phi_6957_;
                        phi_6964_ = _e1297;
                        if !(_e1297) {
                            phi_6964_ = (_e1286.y > 1f);
                        }
                        let _e1302 = phi_6964_;
                        if _e1302 {
                            phi_22642_ = 1f;
                            break;
                        }
                        let _e1304 = local_32;
                        let _e1308 = local_33;
                        let _e1314 = global.member_23;
                        let _e1315 = _e1314.xy;
                        let _e1316 = (vec2<f32>(f32((_e1304 & 1i)), f32((_e1308 >> bitcast<u32>(1i)))) * _e1315);
                        let _e1321 = local_34;
                        let _e1323 = global.member_19[_e1321];
                        let _e1324 = (min(_e1286.z, 1f) - _e1323);
                        let _e1327 = global.member_22;
                        let _e1328 = _e1327.xy;
                        let _e1329 = (_e1328 * 0.5f);
                        let _e1331 = (_e1316 + (_e1286.xy * _e1315));
                        let _e1332 = (_e1316 + _e1329);
                        let _e1334 = ((_e1316 + _e1315) - _e1329);
                        let _e1339 = vec4<f32>(_e1332.x, _e1332.y, _e1334.x, _e1334.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1343 = global.member_22[2u];
                                let _e1344 = i32(_e1343);
                                if (_e1344 <= 0i) {
                                    let _e1348 = clamp(_e1331, _e1339.xy, _e1339.zw);
                                    let _e1353 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1348.x, _e1348.y, _e1324).xy, _e1324);
                                    phi_22641_ = _e1353;
                                    break;
                                }
                                let _e1355 = ((_e1331 / _e1328) + vec2<f32>(0.5f, 0.5f));
                                let _e1356 = floor(_e1355);
                                let _e1357 = (_e1355 - _e1356);
                                let _e1359 = (_e1344 == 1i);
                                if _e1359 {
                                    let _e1360 = (_e1357 * 2f);
                                    local_24[0i] = (vec2<f32>(3f, 3f) - _e1360);
                                    local_24[1i] = (vec2<f32>(1f, 1f) + _e1360);
                                    let _e1366 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(2f, 2f) - _e1357) / _e1366) - vec2<f32>(1f, 1f));
                                    let _e1370 = local_24[1i];
                                    local_25[1i] = ((_e1357 / _e1370) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1374 = (_e1357 * 3f);
                                    local_24[0i] = (vec2<f32>(4f, 4f) - _e1374);
                                    local_24[1i] = vec2<f32>(7f, 7f);
                                    local_24[2i] = (vec2<f32>(1f, 1f) + _e1374);
                                    let _e1382 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1357 * 2f)) / _e1382) - vec2<f32>(2f, 2f));
                                    let _e1387 = local_24[1i];
                                    local_25[1i] = ((vec2<f32>(3f, 3f) + _e1357) / _e1387);
                                    let _e1390 = local_24[2i];
                                    local_25[2i] = ((_e1357 / _e1390) + vec2<f32>(2f, 2f));
                                }
                                let _e1395 = select(3i, 2i, _e1359);
                                phi_22634_ = 0f;
                                phi_22631_ = 0i;
                                loop {
                                    let _e1397 = phi_22634_;
                                    let _e1399 = phi_22631_;
                                    local_35 = _e1397;
                                    if (_e1399 < _e1395) {
                                        phi_22640_ = _e1397;
                                        phi_22637_ = 0i;
                                        loop {
                                            let _e1402 = phi_22640_;
                                            let _e1404 = phi_22637_;
                                            local_56 = _e1402;
                                            if (_e1404 < _e1395) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1408 = local_25[_e1404][0u];
                                                let _e1411 = local_25[_e1399][1u];
                                                let _e1417 = clamp((_e1328 * ((_e1356 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1408, _e1411))), _e1339.xy, _e1339.zw);
                                                let _e1420 = local_24[_e1404][0u];
                                                let _e1423 = local_24[_e1399][1u];
                                                let _e1429 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1417.x, _e1417.y, _e1324).xy, _e1324);
                                                phi_22640_ = (_e1402 + ((_e1420 * _e1423) * _e1429));
                                                phi_22637_ = (_e1404 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e8274 = local_56;
                                        phi_22634_ = _e8274;
                                        phi_22631_ = (_e1399 + 1i);
                                    }
                                }
                                let _e1435 = local_35;
                                phi_22641_ = (_e1435 * select(0.0069444445f, 0.0625f, _e1359));
                                break;
                            }
                        }
                        let _e1438 = phi_22641_;
                        phi_22642_ = _e1438;
                        break;
                    }
                }
                let _e1440 = phi_22642_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1442 = local_36;
                let _e1444 = local_26[_e1442];
                let _e1447 = local_37;
                let _e1449 = global.member_17[_e1447];
                phi_22682_ = _e1440;
                phi_22679_ = _e1444;
                if (_e1251 > _e1449) {
                    let _e1453 = ((_e1251 - _e1449) / (_e1267 - _e1449));
                    let _e1455 = local_38;
                    let _e1456 = (_e1455 + 1i);
                    if (_e1456 < _e1243) {
                        let _e1460 = global.member_18[_e1456];
                        let _e1462 = (_e1223 + (_e1230 * _e1460));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1466 = global.member_14[_e1456];
                                let _e1471 = (_e1466 * vec4<f32>(_e1462.x, _e1462.y, _e1462.z, 1f));
                                let _e1473 = (_e1471.x < 0f);
                                phi_7237_ = _e1473;
                                if !(_e1473) {
                                    phi_7237_ = (_e1471.x > 1f);
                                }
                                let _e1477 = phi_7237_;
                                phi_7244_ = _e1477;
                                if !(_e1477) {
                                    phi_7244_ = (_e1471.y < 0f);
                                }
                                let _e1482 = phi_7244_;
                                phi_7251_ = _e1482;
                                if !(_e1482) {
                                    phi_7251_ = (_e1471.y > 1f);
                                }
                                let _e1487 = phi_7251_;
                                if _e1487 {
                                    phi_22662_ = 1f;
                                    break;
                                }
                                let _e1495 = global.member_23;
                                let _e1496 = _e1495.xy;
                                let _e1497 = (vec2<f32>(f32((_e1456 & 1i)), f32((_e1456 >> bitcast<u32>(1i)))) * _e1496);
                                let _e1502 = global.member_19[_e1456];
                                let _e1503 = (min(_e1471.z, 1f) - _e1502);
                                let _e1506 = global.member_22;
                                let _e1507 = _e1506.xy;
                                let _e1508 = (_e1507 * 0.5f);
                                let _e1510 = (_e1497 + (_e1471.xy * _e1496));
                                let _e1511 = (_e1497 + _e1508);
                                let _e1513 = ((_e1497 + _e1496) - _e1508);
                                let _e1518 = vec4<f32>(_e1511.x, _e1511.y, _e1513.x, _e1513.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1522 = global.member_22[2u];
                                        let _e1523 = i32(_e1522);
                                        if (_e1523 <= 0i) {
                                            let _e1527 = clamp(_e1510, _e1518.xy, _e1518.zw);
                                            let _e1532 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1527.x, _e1527.y, _e1503).xy, _e1503);
                                            phi_22661_ = _e1532;
                                            break;
                                        }
                                        let _e1534 = ((_e1510 / _e1507) + vec2<f32>(0.5f, 0.5f));
                                        let _e1535 = floor(_e1534);
                                        let _e1536 = (_e1534 - _e1535);
                                        let _e1538 = (_e1523 == 1i);
                                        if _e1538 {
                                            let _e1539 = (_e1536 * 2f);
                                            local_22[0i] = (vec2<f32>(3f, 3f) - _e1539);
                                            local_22[1i] = (vec2<f32>(1f, 1f) + _e1539);
                                            let _e1545 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(2f, 2f) - _e1536) / _e1545) - vec2<f32>(1f, 1f));
                                            let _e1549 = local_22[1i];
                                            local_23[1i] = ((_e1536 / _e1549) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1553 = (_e1536 * 3f);
                                            local_22[0i] = (vec2<f32>(4f, 4f) - _e1553);
                                            local_22[1i] = vec2<f32>(7f, 7f);
                                            local_22[2i] = (vec2<f32>(1f, 1f) + _e1553);
                                            let _e1561 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1536 * 2f)) / _e1561) - vec2<f32>(2f, 2f));
                                            let _e1566 = local_22[1i];
                                            local_23[1i] = ((vec2<f32>(3f, 3f) + _e1536) / _e1566);
                                            let _e1569 = local_22[2i];
                                            local_23[2i] = ((_e1536 / _e1569) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1574 = select(3i, 2i, _e1538);
                                        phi_22654_ = 0f;
                                        phi_22651_ = 0i;
                                        loop {
                                            let _e1576 = phi_22654_;
                                            let _e1578 = phi_22651_;
                                            local_39 = _e1576;
                                            if (_e1578 < _e1574) {
                                                phi_22660_ = _e1576;
                                                phi_22657_ = 0i;
                                                loop {
                                                    let _e1581 = phi_22660_;
                                                    let _e1583 = phi_22657_;
                                                    local_57 = _e1581;
                                                    if (_e1583 < _e1574) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1587 = local_23[_e1583][0u];
                                                        let _e1590 = local_23[_e1578][1u];
                                                        let _e1596 = clamp((_e1507 * ((_e1535 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1587, _e1590))), _e1518.xy, _e1518.zw);
                                                        let _e1599 = local_22[_e1583][0u];
                                                        let _e1602 = local_22[_e1578][1u];
                                                        let _e1608 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1596.x, _e1596.y, _e1503).xy, _e1503);
                                                        phi_22660_ = (_e1581 + ((_e1599 * _e1602) * _e1608));
                                                        phi_22657_ = (_e1583 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8289 = local_57;
                                                phi_22654_ = _e8289;
                                                phi_22651_ = (_e1578 + 1i);
                                            }
                                        }
                                        let _e1614 = local_39;
                                        phi_22661_ = (_e1614 * select(0.0069444445f, 0.0625f, _e1538));
                                        break;
                                    }
                                }
                                let _e1617 = phi_22661_;
                                phi_22662_ = _e1617;
                                break;
                            }
                        }
                        let _e1619 = phi_22662_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1622 = local_27[_e1456];
                        phi_22683_ = mix(_e1440, _e1619, _e1453);
                        phi_22680_ = mix(_e1444, _e1622, vec3(_e1453));
                    } else {
                        phi_22683_ = mix(_e1440, 1f, _e1453);
                        phi_22680_ = _e1444;
                    }
                    let _e1627 = phi_22683_;
                    let _e1629 = phi_22680_;
                    phi_22682_ = _e1627;
                    phi_22679_ = _e1629;
                }
                let _e1631 = phi_22682_;
                let _e1633 = phi_22679_;
                let _e1636 = global.member_22[3u];
                phi_22685_ = select(vec3<f32>(1f, 1f, 1f), _e1633, vec3((_e1636 > 0.5f)));
                phi_22684_ = _e1631;
                break;
            }
        }
        let _e1641 = phi_22685_;
        let _e1643 = phi_22684_;
        phi_23228_ = _e1643;
        phi_23172_ = (_e894 * _e1641);
    }
    let _e1646 = phi_23228_;
    let _e1648 = phi_23172_;
    let _e1650 = global.member_5;
    let _e1654 = global.member_4[3u];
    let _e1655 = (_e1650.xyz * _e1654);
    let _e1658 = global_8.member_6[3u];
    let _e1659 = (_e1658 > 0.5f);
    if _e1659 {
        phi_23015_ = 1f;
    } else {
        let _e1662 = global_8.member_4[3u];
        if _e295 {
            phi_22938_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e445.x > 0f) {
                let _e1667 = textureSampleGrad(global_23, global_5, _e443, _e441.xy, _e441.zw);
                phi_22938_ = (_e1667 * _e445.x);
            }
            let _e1670 = phi_22938_;
            phi_23012_ = _e1670;
            if (_e445.y > 0f) {
                let _e1675 = textureSampleGrad(global_23, global_5, _e439, _e437.xy, _e437.zw);
                phi_23012_ = (_e1670 + (_e1675 * _e445.y));
            }
            let _e1679 = phi_23012_;
            phi_23013_ = _e1679;
            if (_e445.z > 0f) {
                let _e1684 = textureSampleGrad(global_23, global_5, _e435, _e433.xy, _e433.zw);
                phi_23013_ = (_e1679 + (_e1684 * _e445.z));
            }
            let _e1688 = phi_23013_;
            phi_23014_ = _e1688;
        } else {
            let _e1689 = textureSample(global_23, global_5, _e291);
            phi_23014_ = _e1689;
        }
        let _e1691 = phi_23014_;
        phi_23015_ = (1f + (_e1662 * (_e1691.x - 1f)));
    }
    let _e1697 = phi_23015_;
    let _e1699 = global_10[3u];
    let _e1700 = abs(_e1699);
    phi_23326_ = _e1697;
    if (_e1700 > 0f) {
        phi_23326_ = (_e1697 * min(_e1700, 1f));
    }
    let _e1705 = phi_23326_;
    if !(_e1200) {
        let _e1707 = dot(_e1215, _e1219);
        let _e1714 = global_8.member_1[3u];
        let _e1718 = global_8.member_1[2u];
        let _e1725 = global.member_29[0u];
        let _e1726 = (_e1725 > 0.5f);
        if _e1726 {
            let _e1728 = global.member_29;
            let _e1735 = ((_e1728.z * _e1215.x) - (_e1728.w * _e1215.z));
            let _e1739 = ((_e1728.w * _e1215.x) + (_e1728.z * _e1215.z));
            let _e1743 = (1.092548f * _e1735);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1215.y), (0.488603f * _e1739), (0.488603f * _e1735), (_e1743 * _e1215.y), ((1.092548f * _e1215.y) * _e1739), (0.315392f * (((3f * _e1739) * _e1739) - 1f)), (_e1743 * _e1739), (0.546274f * ((_e1735 * _e1735) - (_e1215.y * _e1215.y))));
            phi_23853_ = vec3<f32>(0f, 0f, 0f);
            phi_23852_ = 0i;
            loop {
                let _e1758 = phi_23853_;
                let _e1760 = phi_23852_;
                local_40 = _e1758;
                if (_e1760 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1764 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1760, 0i)), 0i);
                    let _e1767 = local_21[_e1760];
                    phi_23853_ = (_e1758 + (_e1764.xyz * _e1767));
                    phi_23852_ = (_e1760 + 1i);
                }
            }
            let _e1772 = local_40;
            let _e1776 = global.member_29[1u];
            phi_23854_ = (max(_e1772, vec3<f32>(0f, 0f, 0f)) * _e1776);
        } else {
            let _e1779 = global.member_9;
            let _e1782 = global.member_8;
            let _e1791 = global.member_8[3u];
            phi_23854_ = (mix(_e1779.xyz, _e1782.xyz, vec3(((_e1215.y * 0.5f) + 0.5f))) * _e1791);
        }
        let _e1794 = phi_23854_;
        let _e1800 = ((_e1648 * ((_e1794 * _e1705) + ((_e1655 * max(_e1707, 0f)) * _e1646))) + ((_e1655 * ((pow(max(dot(_e1215, _e1227), 0f), _e1714) * _e1718) * step(0f, _e1707))) * _e1646));
        let _e1803 = global.member_34[1u];
        phi_23881_ = _e1800;
        if (_e1803 > 0.5f) {
            if _e1726 {
                let _e1806 = global.member_29;
                let _e1813 = ((_e1806.z * _e1215.x) - (_e1806.w * _e1215.z));
                let _e1817 = ((_e1806.w * _e1215.x) + (_e1806.z * _e1215.z));
                let _e1821 = (1.092548f * _e1813);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1215.y), (0.488603f * _e1817), (0.488603f * _e1813), (_e1821 * _e1215.y), ((1.092548f * _e1215.y) * _e1817), (0.315392f * (((3f * _e1817) * _e1817) - 1f)), (_e1821 * _e1817), (0.546274f * ((_e1813 * _e1813) - (_e1215.y * _e1215.y))));
                phi_23864_ = vec3<f32>(0f, 0f, 0f);
                phi_23863_ = 0i;
                loop {
                    let _e1836 = phi_23864_;
                    let _e1838 = phi_23863_;
                    local_41 = _e1836;
                    if (_e1838 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1842 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1838, 0i)), 0i);
                        let _e1845 = local_20[_e1838];
                        phi_23864_ = (_e1836 + (_e1842.xyz * _e1845));
                        phi_23863_ = (_e1838 + 1i);
                    }
                }
                let _e1850 = local_41;
                let _e1854 = global.member_29[1u];
                phi_23865_ = (max(_e1850, vec3<f32>(0f, 0f, 0f)) * _e1854);
            } else {
                let _e1857 = global.member_9;
                let _e1860 = global.member_8;
                let _e1869 = global.member_8[3u];
                phi_23865_ = (mix(_e1857.xyz, _e1860.xyz, vec3(((_e1215.y * 0.5f) + 0.5f))) * _e1869);
            }
            let _e1872 = phi_23865_;
            let _e1876 = global.member_34[0u];
            phi_23871_ = _e1872;
            phi_23870_ = 0i;
            loop {
                let _e1879 = phi_23871_;
                let _e1881 = phi_23870_;
                local_42 = _e1879;
                if (_e1881 < i32(_e1803)) {
                    let _e1884 = (8i * (i32(_e1876) + _e1881));
                    let _e1888 = global_3.member[(_e1884 + 3i)];
                    let _e1889 = bitcast<vec4<f32>>(_e1888);
                    let _e1892 = global_3.member[_e1884];
                    let _e1893 = bitcast<vec4<f32>>(_e1892);
                    let _e1897 = global_3.member[(_e1884 + 1i)];
                    let _e1898 = bitcast<vec4<f32>>(_e1897);
                    let _e1902 = global_3.member[(_e1884 + 2i)];
                    let _e1903 = bitcast<vec4<f32>>(_e1902);
                    let _e1904 = _e1893.xyz;
                    let _e1908 = _e1898.xyz;
                    let _e1912 = _e1903.xyz;
                    let _e1916 = vec3<f32>((dot(_e1904, _e1223) + _e1893.w), (dot(_e1908, _e1223) + _e1898.w), (dot(_e1912, _e1223) + _e1903.w));
                    let _e1917 = _e1889.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e1921 = (_e1917 - abs(_e1916));
                            let _e1926 = min(_e1921.x, min(_e1921.y, _e1921.z));
                            if (_e1926 <= 0f) {
                                phi_24132_ = 0f;
                                break;
                            }
                            if (_e1889.w <= 0f) {
                                phi_24132_ = 1f;
                                break;
                            }
                            let _e1930 = min((_e1926 / _e1889.w), 1f);
                            phi_24132_ = ((_e1930 * _e1930) * (3f - (2f * _e1930)));
                            break;
                        }
                    }
                    let _e1936 = phi_24132_;
                    if (_e1936 <= 0f) {
                        phi_24169_ = _e1879;
                        continue;
                    }
                    let _e1941 = global_3.member[(_e1884 + 4i)];
                    let _e1943 = bitcast<vec4<f32>>(_e1941).xyz;
                    let _e1947 = global_3.member[(_e1884 + 5i)];
                    let _e1948 = bitcast<vec4<f32>>(_e1947);
                    let _e1953 = global_3.member[(_e1884 + 6i)][0u];
                    let _e1954 = bitcast<i32>(_e1953);
                    let _e1955 = dot(_e1904, _e1215);
                    let _e1956 = dot(_e1908, _e1215);
                    let _e1957 = dot(_e1912, _e1215);
                    let _e1958 = vec3<f32>(_e1955, _e1956, _e1957);
                    let _e1964 = ((_e1223 + (_e1215 * _e1948.x)) + (_e1225 * _e1948.y));
                    let _e1979 = clamp(((((vec3<f32>((dot(_e1904, _e1964) + _e1893.w), (dot(_e1908, _e1964) + _e1898.w), (dot(_e1912, _e1964) + _e1903.w)) + _e1917) / max((_e1917 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e1943) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e1943 - vec3<f32>(1f, 1f, 1f)));
                    let _e1980 = vec3<i32>(_e1943);
                    let _e1984 = min(vec3<i32>(_e1979), max((_e1980 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e1986 = (_e1979 - vec3<f32>(_e1984));
                    let _e1987 = (0.488603f * _e1956);
                    let _e1988 = (0.488603f * _e1957);
                    let _e1989 = (0.488603f * _e1955);
                    let _e1990 = (1.092548f * _e1955);
                    let _e1991 = (_e1990 * _e1956);
                    let _e1993 = ((1.092548f * _e1956) * _e1957);
                    let _e1997 = (0.315392f * (((3f * _e1957) * _e1957) - 1f));
                    let _e1998 = (_e1990 * _e1957);
                    let _e2002 = (0.546274f * ((_e1955 * _e1955) - (_e1956 * _e1956)));
                    let _e2003 = (_e1980 - vec3<i32>(1i, 1i, 1i));
                    let _e2004 = min(_e1984, _e2003);
                    let _e2015 = (_e1954 + ((_e2004.x + (_e1980.x * (_e2004.y + (_e1980.y * _e2004.z)))) * 4i));
                    let _e2016 = (vec3<f32>(1f, 1f, 1f) - _e1986);
                    let _e2023 = ((((((vec3<f32>(_e2004) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1943) * _e1917) * 2f) - _e1917) - _e1916);
                    let _e2029 = (dot((_e2023 * inverseSqrt(max(dot(_e2023, _e2023), 0.0000000001f))), _e1958) + 1f);
                    let _e2032 = (_e2016.x * _e2016.y);
                    let _e2039 = (_e2015 + 3i);
                    let _e2043 = global_3.member[_e2039][1u];
                    let _e2048 = (((_e2032 * _e2016.z) * ((0.25f * (_e2029 * _e2029)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2043).y > 0.5f)));
                    let _e2051 = global_3.member[_e2015];
                    let _e2055 = global_3.member[(_e2015 + 1i)];
                    let _e2059 = global_3.member[(_e2015 + 2i)];
                    let _e2062 = global_3.member[_e2039];
                    let _e2064 = unpack2x16float(_e2051.x);
                    let _e2066 = unpack2x16float(_e2051.y);
                    let _e2068 = unpack2x16float(_e2051.z);
                    let _e2070 = unpack2x16float(_e2051.w);
                    let _e2072 = unpack2x16float(_e2055.x);
                    let _e2074 = unpack2x16float(_e2055.y);
                    let _e2076 = unpack2x16float(_e2055.z);
                    let _e2078 = unpack2x16float(_e2055.w);
                    let _e2080 = unpack2x16float(_e2059.x);
                    let _e2082 = unpack2x16float(_e2059.y);
                    let _e2084 = unpack2x16float(_e2059.z);
                    let _e2086 = unpack2x16float(_e2059.w);
                    let _e2088 = unpack2x16float(_e2062.x);
                    let _e2144 = ((((((((((vec3<f32>(_e2064.x, _e2064.y, _e2066.x) * 0.282095f) + (vec3<f32>(_e2066.y, _e2068.x, _e2068.y) * _e1987)) + (vec3<f32>(_e2070.x, _e2070.y, _e2072.x) * _e1988)) + (vec3<f32>(_e2072.y, _e2074.x, _e2074.y) * _e1989)) + (vec3<f32>(_e2076.x, _e2076.y, _e2078.x) * _e1991)) + (vec3<f32>(_e2078.y, _e2080.x, _e2080.y) * _e1993)) + (vec3<f32>(_e2082.x, _e2082.y, _e2084.x) * _e1997)) + (vec3<f32>(_e2084.y, _e2086.x, _e2086.y) * _e1998)) + (vec3<f32>(_e2088.x, _e2088.y, unpack2x16float(_e2062.y).x) * _e2002)) * _e2048);
                    let _e2150 = min((_e1984 + vec3<i32>(1i, 0i, 0i)), _e2003);
                    let _e2159 = (_e1954 + ((_e2150.x + (_e1980.x * (_e2150.y + (_e1980.y * _e2150.z)))) * 4i));
                    let _e2166 = ((((((vec3<f32>(_e2150) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1943) * _e1917) * 2f) - _e1917) - _e1916);
                    let _e2172 = (dot((_e2166 * inverseSqrt(max(dot(_e2166, _e2166), 0.0000000001f))), _e1958) + 1f);
                    let _e2174 = (_e1986.x * _e2016.y);
                    let _e2180 = (_e2159 + 3i);
                    let _e2184 = global_3.member[_e2180][1u];
                    let _e2189 = (((_e2174 * _e2016.z) * ((0.25f * (_e2172 * _e2172)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2184).y > 0.5f)));
                    let _e2192 = global_3.member[_e2159];
                    let _e2196 = global_3.member[(_e2159 + 1i)];
                    let _e2200 = global_3.member[(_e2159 + 2i)];
                    let _e2203 = global_3.member[_e2180];
                    let _e2205 = unpack2x16float(_e2192.x);
                    let _e2207 = unpack2x16float(_e2192.y);
                    let _e2209 = unpack2x16float(_e2192.z);
                    let _e2211 = unpack2x16float(_e2192.w);
                    let _e2213 = unpack2x16float(_e2196.x);
                    let _e2215 = unpack2x16float(_e2196.y);
                    let _e2217 = unpack2x16float(_e2196.z);
                    let _e2219 = unpack2x16float(_e2196.w);
                    let _e2221 = unpack2x16float(_e2200.x);
                    let _e2223 = unpack2x16float(_e2200.y);
                    let _e2225 = unpack2x16float(_e2200.z);
                    let _e2227 = unpack2x16float(_e2200.w);
                    let _e2229 = unpack2x16float(_e2203.x);
                    let _e2285 = ((((((((((vec3<f32>(_e2205.x, _e2205.y, _e2207.x) * 0.282095f) + (vec3<f32>(_e2207.y, _e2209.x, _e2209.y) * _e1987)) + (vec3<f32>(_e2211.x, _e2211.y, _e2213.x) * _e1988)) + (vec3<f32>(_e2213.y, _e2215.x, _e2215.y) * _e1989)) + (vec3<f32>(_e2217.x, _e2217.y, _e2219.x) * _e1991)) + (vec3<f32>(_e2219.y, _e2221.x, _e2221.y) * _e1993)) + (vec3<f32>(_e2223.x, _e2223.y, _e2225.x) * _e1997)) + (vec3<f32>(_e2225.y, _e2227.x, _e2227.y) * _e1998)) + (vec3<f32>(_e2229.x, _e2229.y, unpack2x16float(_e2203.y).x) * _e2002)) * _e2189);
                    let _e2292 = min((_e1984 + vec3<i32>(0i, 1i, 0i)), _e2003);
                    let _e2301 = (_e1954 + ((_e2292.x + (_e1980.x * (_e2292.y + (_e1980.y * _e2292.z)))) * 4i));
                    let _e2308 = ((((((vec3<f32>(_e2292) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1943) * _e1917) * 2f) - _e1917) - _e1916);
                    let _e2314 = (dot((_e2308 * inverseSqrt(max(dot(_e2308, _e2308), 0.0000000001f))), _e1958) + 1f);
                    let _e2316 = (_e2016.x * _e1986.y);
                    let _e2322 = (_e2301 + 3i);
                    let _e2326 = global_3.member[_e2322][1u];
                    let _e2331 = (((_e2316 * _e2016.z) * ((0.25f * (_e2314 * _e2314)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2326).y > 0.5f)));
                    let _e2334 = global_3.member[_e2301];
                    let _e2338 = global_3.member[(_e2301 + 1i)];
                    let _e2342 = global_3.member[(_e2301 + 2i)];
                    let _e2345 = global_3.member[_e2322];
                    let _e2347 = unpack2x16float(_e2334.x);
                    let _e2349 = unpack2x16float(_e2334.y);
                    let _e2351 = unpack2x16float(_e2334.z);
                    let _e2353 = unpack2x16float(_e2334.w);
                    let _e2355 = unpack2x16float(_e2338.x);
                    let _e2357 = unpack2x16float(_e2338.y);
                    let _e2359 = unpack2x16float(_e2338.z);
                    let _e2361 = unpack2x16float(_e2338.w);
                    let _e2363 = unpack2x16float(_e2342.x);
                    let _e2365 = unpack2x16float(_e2342.y);
                    let _e2367 = unpack2x16float(_e2342.z);
                    let _e2369 = unpack2x16float(_e2342.w);
                    let _e2371 = unpack2x16float(_e2345.x);
                    let _e2427 = ((((((((((vec3<f32>(_e2347.x, _e2347.y, _e2349.x) * 0.282095f) + (vec3<f32>(_e2349.y, _e2351.x, _e2351.y) * _e1987)) + (vec3<f32>(_e2353.x, _e2353.y, _e2355.x) * _e1988)) + (vec3<f32>(_e2355.y, _e2357.x, _e2357.y) * _e1989)) + (vec3<f32>(_e2359.x, _e2359.y, _e2361.x) * _e1991)) + (vec3<f32>(_e2361.y, _e2363.x, _e2363.y) * _e1993)) + (vec3<f32>(_e2365.x, _e2365.y, _e2367.x) * _e1997)) + (vec3<f32>(_e2367.y, _e2369.x, _e2369.y) * _e1998)) + (vec3<f32>(_e2371.x, _e2371.y, unpack2x16float(_e2345.y).x) * _e2002)) * _e2331);
                    let _e2434 = min((_e1984 + vec3<i32>(1i, 1i, 0i)), _e2003);
                    let _e2443 = (_e1954 + ((_e2434.x + (_e1980.x * (_e2434.y + (_e1980.y * _e2434.z)))) * 4i));
                    let _e2450 = ((((((vec3<f32>(_e2434) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1943) * _e1917) * 2f) - _e1917) - _e1916);
                    let _e2456 = (dot((_e2450 * inverseSqrt(max(dot(_e2450, _e2450), 0.0000000001f))), _e1958) + 1f);
                    let _e2457 = (_e1986.x * _e1986.y);
                    let _e2463 = (_e2443 + 3i);
                    let _e2467 = global_3.member[_e2463][1u];
                    let _e2472 = (((_e2457 * _e2016.z) * ((0.25f * (_e2456 * _e2456)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2467).y > 0.5f)));
                    let _e2475 = global_3.member[_e2443];
                    let _e2479 = global_3.member[(_e2443 + 1i)];
                    let _e2483 = global_3.member[(_e2443 + 2i)];
                    let _e2486 = global_3.member[_e2463];
                    let _e2488 = unpack2x16float(_e2475.x);
                    let _e2490 = unpack2x16float(_e2475.y);
                    let _e2492 = unpack2x16float(_e2475.z);
                    let _e2494 = unpack2x16float(_e2475.w);
                    let _e2496 = unpack2x16float(_e2479.x);
                    let _e2498 = unpack2x16float(_e2479.y);
                    let _e2500 = unpack2x16float(_e2479.z);
                    let _e2502 = unpack2x16float(_e2479.w);
                    let _e2504 = unpack2x16float(_e2483.x);
                    let _e2506 = unpack2x16float(_e2483.y);
                    let _e2508 = unpack2x16float(_e2483.z);
                    let _e2510 = unpack2x16float(_e2483.w);
                    let _e2512 = unpack2x16float(_e2486.x);
                    let _e2568 = ((((((((((vec3<f32>(_e2488.x, _e2488.y, _e2490.x) * 0.282095f) + (vec3<f32>(_e2490.y, _e2492.x, _e2492.y) * _e1987)) + (vec3<f32>(_e2494.x, _e2494.y, _e2496.x) * _e1988)) + (vec3<f32>(_e2496.y, _e2498.x, _e2498.y) * _e1989)) + (vec3<f32>(_e2500.x, _e2500.y, _e2502.x) * _e1991)) + (vec3<f32>(_e2502.y, _e2504.x, _e2504.y) * _e1993)) + (vec3<f32>(_e2506.x, _e2506.y, _e2508.x) * _e1997)) + (vec3<f32>(_e2508.y, _e2510.x, _e2510.y) * _e1998)) + (vec3<f32>(_e2512.x, _e2512.y, unpack2x16float(_e2486.y).x) * _e2002)) * _e2472);
                    let _e2575 = min((_e1984 + vec3<i32>(0i, 0i, 1i)), _e2003);
                    let _e2584 = (_e1954 + ((_e2575.x + (_e1980.x * (_e2575.y + (_e1980.y * _e2575.z)))) * 4i));
                    let _e2591 = ((((((vec3<f32>(_e2575) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1943) * _e1917) * 2f) - _e1917) - _e1916);
                    let _e2597 = (dot((_e2591 * inverseSqrt(max(dot(_e2591, _e2591), 0.0000000001f))), _e1958) + 1f);
                    let _e2604 = (_e2584 + 3i);
                    let _e2608 = global_3.member[_e2604][1u];
                    let _e2613 = (((_e2032 * _e1986.z) * ((0.25f * (_e2597 * _e2597)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2608).y > 0.5f)));
                    let _e2616 = global_3.member[_e2584];
                    let _e2620 = global_3.member[(_e2584 + 1i)];
                    let _e2624 = global_3.member[(_e2584 + 2i)];
                    let _e2627 = global_3.member[_e2604];
                    let _e2629 = unpack2x16float(_e2616.x);
                    let _e2631 = unpack2x16float(_e2616.y);
                    let _e2633 = unpack2x16float(_e2616.z);
                    let _e2635 = unpack2x16float(_e2616.w);
                    let _e2637 = unpack2x16float(_e2620.x);
                    let _e2639 = unpack2x16float(_e2620.y);
                    let _e2641 = unpack2x16float(_e2620.z);
                    let _e2643 = unpack2x16float(_e2620.w);
                    let _e2645 = unpack2x16float(_e2624.x);
                    let _e2647 = unpack2x16float(_e2624.y);
                    let _e2649 = unpack2x16float(_e2624.z);
                    let _e2651 = unpack2x16float(_e2624.w);
                    let _e2653 = unpack2x16float(_e2627.x);
                    let _e2709 = ((((((((((vec3<f32>(_e2629.x, _e2629.y, _e2631.x) * 0.282095f) + (vec3<f32>(_e2631.y, _e2633.x, _e2633.y) * _e1987)) + (vec3<f32>(_e2635.x, _e2635.y, _e2637.x) * _e1988)) + (vec3<f32>(_e2637.y, _e2639.x, _e2639.y) * _e1989)) + (vec3<f32>(_e2641.x, _e2641.y, _e2643.x) * _e1991)) + (vec3<f32>(_e2643.y, _e2645.x, _e2645.y) * _e1993)) + (vec3<f32>(_e2647.x, _e2647.y, _e2649.x) * _e1997)) + (vec3<f32>(_e2649.y, _e2651.x, _e2651.y) * _e1998)) + (vec3<f32>(_e2653.x, _e2653.y, unpack2x16float(_e2627.y).x) * _e2002)) * _e2613);
                    let _e2716 = min((_e1984 + vec3<i32>(1i, 0i, 1i)), _e2003);
                    let _e2725 = (_e1954 + ((_e2716.x + (_e1980.x * (_e2716.y + (_e1980.y * _e2716.z)))) * 4i));
                    let _e2732 = ((((((vec3<f32>(_e2716) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1943) * _e1917) * 2f) - _e1917) - _e1916);
                    let _e2738 = (dot((_e2732 * inverseSqrt(max(dot(_e2732, _e2732), 0.0000000001f))), _e1958) + 1f);
                    let _e2744 = (_e2725 + 3i);
                    let _e2748 = global_3.member[_e2744][1u];
                    let _e2753 = (((_e2174 * _e1986.z) * ((0.25f * (_e2738 * _e2738)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2748).y > 0.5f)));
                    let _e2756 = global_3.member[_e2725];
                    let _e2760 = global_3.member[(_e2725 + 1i)];
                    let _e2764 = global_3.member[(_e2725 + 2i)];
                    let _e2767 = global_3.member[_e2744];
                    let _e2769 = unpack2x16float(_e2756.x);
                    let _e2771 = unpack2x16float(_e2756.y);
                    let _e2773 = unpack2x16float(_e2756.z);
                    let _e2775 = unpack2x16float(_e2756.w);
                    let _e2777 = unpack2x16float(_e2760.x);
                    let _e2779 = unpack2x16float(_e2760.y);
                    let _e2781 = unpack2x16float(_e2760.z);
                    let _e2783 = unpack2x16float(_e2760.w);
                    let _e2785 = unpack2x16float(_e2764.x);
                    let _e2787 = unpack2x16float(_e2764.y);
                    let _e2789 = unpack2x16float(_e2764.z);
                    let _e2791 = unpack2x16float(_e2764.w);
                    let _e2793 = unpack2x16float(_e2767.x);
                    let _e2849 = ((((((((((vec3<f32>(_e2769.x, _e2769.y, _e2771.x) * 0.282095f) + (vec3<f32>(_e2771.y, _e2773.x, _e2773.y) * _e1987)) + (vec3<f32>(_e2775.x, _e2775.y, _e2777.x) * _e1988)) + (vec3<f32>(_e2777.y, _e2779.x, _e2779.y) * _e1989)) + (vec3<f32>(_e2781.x, _e2781.y, _e2783.x) * _e1991)) + (vec3<f32>(_e2783.y, _e2785.x, _e2785.y) * _e1993)) + (vec3<f32>(_e2787.x, _e2787.y, _e2789.x) * _e1997)) + (vec3<f32>(_e2789.y, _e2791.x, _e2791.y) * _e1998)) + (vec3<f32>(_e2793.x, _e2793.y, unpack2x16float(_e2767.y).x) * _e2002)) * _e2753);
                    let _e2856 = min((_e1984 + vec3<i32>(0i, 1i, 1i)), _e2003);
                    let _e2865 = (_e1954 + ((_e2856.x + (_e1980.x * (_e2856.y + (_e1980.y * _e2856.z)))) * 4i));
                    let _e2872 = ((((((vec3<f32>(_e2856) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1943) * _e1917) * 2f) - _e1917) - _e1916);
                    let _e2878 = (dot((_e2872 * inverseSqrt(max(dot(_e2872, _e2872), 0.0000000001f))), _e1958) + 1f);
                    let _e2884 = (_e2865 + 3i);
                    let _e2888 = global_3.member[_e2884][1u];
                    let _e2893 = (((_e2316 * _e1986.z) * ((0.25f * (_e2878 * _e2878)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2888).y > 0.5f)));
                    let _e2896 = global_3.member[_e2865];
                    let _e2900 = global_3.member[(_e2865 + 1i)];
                    let _e2904 = global_3.member[(_e2865 + 2i)];
                    let _e2907 = global_3.member[_e2884];
                    let _e2909 = unpack2x16float(_e2896.x);
                    let _e2911 = unpack2x16float(_e2896.y);
                    let _e2913 = unpack2x16float(_e2896.z);
                    let _e2915 = unpack2x16float(_e2896.w);
                    let _e2917 = unpack2x16float(_e2900.x);
                    let _e2919 = unpack2x16float(_e2900.y);
                    let _e2921 = unpack2x16float(_e2900.z);
                    let _e2923 = unpack2x16float(_e2900.w);
                    let _e2925 = unpack2x16float(_e2904.x);
                    let _e2927 = unpack2x16float(_e2904.y);
                    let _e2929 = unpack2x16float(_e2904.z);
                    let _e2931 = unpack2x16float(_e2904.w);
                    let _e2933 = unpack2x16float(_e2907.x);
                    let _e2989 = ((((((((((vec3<f32>(_e2909.x, _e2909.y, _e2911.x) * 0.282095f) + (vec3<f32>(_e2911.y, _e2913.x, _e2913.y) * _e1987)) + (vec3<f32>(_e2915.x, _e2915.y, _e2917.x) * _e1988)) + (vec3<f32>(_e2917.y, _e2919.x, _e2919.y) * _e1989)) + (vec3<f32>(_e2921.x, _e2921.y, _e2923.x) * _e1991)) + (vec3<f32>(_e2923.y, _e2925.x, _e2925.y) * _e1993)) + (vec3<f32>(_e2927.x, _e2927.y, _e2929.x) * _e1997)) + (vec3<f32>(_e2929.y, _e2931.x, _e2931.y) * _e1998)) + (vec3<f32>(_e2933.x, _e2933.y, unpack2x16float(_e2907.y).x) * _e2002)) * _e2893);
                    let _e2996 = min((_e1984 + vec3<i32>(1i, 1i, 1i)), _e2003);
                    let _e3005 = (_e1954 + ((_e2996.x + (_e1980.x * (_e2996.y + (_e1980.y * _e2996.z)))) * 4i));
                    let _e3012 = ((((((vec3<f32>(_e2996) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1943) * _e1917) * 2f) - _e1917) - _e1916);
                    let _e3018 = (dot((_e3012 * inverseSqrt(max(dot(_e3012, _e3012), 0.0000000001f))), _e1958) + 1f);
                    let _e3024 = (_e3005 + 3i);
                    let _e3028 = global_3.member[_e3024][1u];
                    let _e3033 = (((_e2457 * _e1986.z) * ((0.25f * (_e3018 * _e3018)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3028).y > 0.5f)));
                    let _e3036 = global_3.member[_e3005];
                    let _e3040 = global_3.member[(_e3005 + 1i)];
                    let _e3044 = global_3.member[(_e3005 + 2i)];
                    let _e3047 = global_3.member[_e3024];
                    let _e3049 = unpack2x16float(_e3036.x);
                    let _e3051 = unpack2x16float(_e3036.y);
                    let _e3053 = unpack2x16float(_e3036.z);
                    let _e3055 = unpack2x16float(_e3036.w);
                    let _e3057 = unpack2x16float(_e3040.x);
                    let _e3059 = unpack2x16float(_e3040.y);
                    let _e3061 = unpack2x16float(_e3040.z);
                    let _e3063 = unpack2x16float(_e3040.w);
                    let _e3065 = unpack2x16float(_e3044.x);
                    let _e3067 = unpack2x16float(_e3044.y);
                    let _e3069 = unpack2x16float(_e3044.z);
                    let _e3071 = unpack2x16float(_e3044.w);
                    let _e3073 = unpack2x16float(_e3047.x);
                    let _e3129 = ((((((((((vec3<f32>(_e3049.x, _e3049.y, _e3051.x) * 0.282095f) + (vec3<f32>(_e3051.y, _e3053.x, _e3053.y) * _e1987)) + (vec3<f32>(_e3055.x, _e3055.y, _e3057.x) * _e1988)) + (vec3<f32>(_e3057.y, _e3059.x, _e3059.y) * _e1989)) + (vec3<f32>(_e3061.x, _e3061.y, _e3063.x) * _e1991)) + (vec3<f32>(_e3063.y, _e3065.x, _e3065.y) * _e1993)) + (vec3<f32>(_e3067.x, _e3067.y, _e3069.x) * _e1997)) + (vec3<f32>(_e3069.y, _e3071.x, _e3071.y) * _e1998)) + (vec3<f32>(_e3073.x, _e3073.y, unpack2x16float(_e3047.y).x) * _e2002)) * _e3033);
                    let _e3134 = (((((((vec4<f32>(_e2144.x, _e2144.y, _e2144.z, _e2048) + vec4<f32>(_e2285.x, _e2285.y, _e2285.z, _e2189)) + vec4<f32>(_e2427.x, _e2427.y, _e2427.z, _e2331)) + vec4<f32>(_e2568.x, _e2568.y, _e2568.z, _e2472)) + vec4<f32>(_e2709.x, _e2709.y, _e2709.z, _e2613)) + vec4<f32>(_e2849.x, _e2849.y, _e2849.z, _e2753)) + vec4<f32>(_e2989.x, _e2989.y, _e2989.z, _e2893)) + vec4<f32>(_e3129.x, _e3129.y, _e3129.z, _e3033));
                    phi_24170_ = _e1879;
                    if (_e3134.w > 0.00001f) {
                        phi_24170_ = mix(_e1879, ((max(_e3134.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3134.w)) * _e1948.z), vec3(_e1936));
                    }
                    let _e3146 = phi_24170_;
                    phi_24169_ = _e3146;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3148 = phi_24169_;
                    phi_23871_ = _e3148;
                    phi_23870_ = (_e1881 + 1i);
                }
            }
            let _e3151 = local_42;
            phi_23881_ = (_e1800 + ((_e1648 * (_e3151 - _e1872)) * _e1705));
        }
        let _e3157 = phi_23881_;
        let _e3160 = global.member_13[3u];
        phi_23880_ = _e3157;
        if (_e3160 > 0.5f) {
            let _e3163 = global.member_11;
            let _e3168 = global.member_11[3u];
            let _e3170 = global_20;
            let _e3173 = global.member_12;
            let _e3178 = global.member_13;
            let _e3181 = clamp(floor((_e3170.xy * _e3173.xy)), vec2<f32>(0f, 0f), (_e3178.xy - vec2<f32>(1f, 1f)));
            let _e3186 = global.member_12[2u];
            let _e3190 = global.member_12[3u];
            let _e3195 = global.member_13[2u];
            let _e3200 = global.member_13[1u];
            let _e3206 = global.member_13[0u];
            let _e3210 = u32(((((clamp(floor(((log2(max((dot(_e3163.xyz, _e1223) + _e3168), 0.000001f)) * _e3186) + _e3190)), 0f, (_e3195 - 1f)) * _e3200) + _e3181.y) * _e3206) + _e3181.x));
            let _e3217 = global_21.member[(_e3210 >> bitcast<u32>(2i))][(_e3210 & 3u)];
            let _e3218 = (_e3217 & 65535u);
            phi_23882_ = _e3157;
            phi_23878_ = _e3218;
            loop {
                let _e3222 = phi_23882_;
                let _e3224 = phi_23878_;
                local_61 = _e3222;
                if (_e3224 < (_e3218 + (_e3217 >> bitcast<u32>(16i)))) {
                    let _e3227 = (_e3224 / 3u);
                    let _e3234 = global_22.member[(_e3227 >> bitcast<u32>(2i))][(_e3227 & 3u)];
                    let _e3240 = ((_e3234 >> bitcast<u32>(((_e3224 - (_e3227 * 3u)) * 10u))) & 1023u);
                    let _e3243 = global_16.member[_e3240];
                    let _e3245 = (_e3243.xyz - _e1223);
                    let _e3246 = dot(_e3245, _e3245);
                    let _e3248 = (_e3246 * _e3243.w);
                    let _e3251 = clamp((1f - (_e3248 * _e3248)), 0f, 1f);
                    let _e3254 = (_e3245 * inverseSqrt(max(_e3246, 0.00000001f)));
                    let _e3257 = global_18.member[_e3240];
                    let _e3260 = global_19.member[_e3240];
                    let _e3268 = clamp(((dot(-(_e3254), _e3260.xyz) * _e3257.w) + _e3260.w), 0f, 1f);
                    let _e3275 = (_e3257.xyz * ((((_e3251 * _e3251) * _e3268) * _e3268) / max(_e3246, 0.0001f)));
                    phi_24097_ = _e3275;
                    if _e1233 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3279 = global.member_21[2u];
                                let _e3280 = u32(_e3279);
                                if (_e3240 < _e3280) {
                                    let _e3284 = global.member_26[_e3240];
                                    let _e3287 = global.member_15[_e3240];
                                    let _e3296 = (_e3284.z * max((_e3287 * vec4<f32>(_e1223.x, _e1223.y, _e1223.z, 1f)).w, 0f));
                                    let _e3299 = global.member_25[0u];
                                    let _e3305 = global.member_25[1u];
                                    let _e3308 = ((_e1223 + (_e1230 * (_e3296 * _e3299))) + (_e3254 * (_e3296 * _e3305)));
                                    let _e3313 = (_e3287 * vec4<f32>(_e3308.x, _e3308.y, _e3308.z, 1f));
                                    if (_e3313.w <= 0f) {
                                        phi_24046_ = 1f;
                                        break;
                                    }
                                    let _e3318 = (_e3313.xyz / vec3(_e3313.w));
                                    let _e3320 = (_e3318.x < 0f);
                                    phi_10863_ = _e3320;
                                    if !(_e3320) {
                                        phi_10863_ = (_e3318.x > 1f);
                                    }
                                    let _e3324 = phi_10863_;
                                    phi_10870_ = _e3324;
                                    if !(_e3324) {
                                        phi_10870_ = (_e3318.y < 0f);
                                    }
                                    let _e3329 = phi_10870_;
                                    phi_10877_ = _e3329;
                                    if !(_e3329) {
                                        phi_10877_ = (_e3318.y > 1f);
                                    }
                                    let _e3334 = phi_10877_;
                                    phi_10884_ = _e3334;
                                    if !(_e3334) {
                                        phi_10884_ = (_e3318.z > 1f);
                                    }
                                    let _e3339 = phi_10884_;
                                    if _e3339 {
                                        phi_24046_ = 1f;
                                        break;
                                    }
                                    let _e3342 = _e3284.xy;
                                    let _e3344 = global.member_23;
                                    let _e3345 = _e3344.zw;
                                    let _e3347 = global.member_22;
                                    let _e3348 = _e3347.xy;
                                    let _e3349 = (_e3348 * 0.5f);
                                    let _e3351 = (_e3342 + (_e3318.xy * _e3345));
                                    let _e3352 = (_e3342 + _e3349);
                                    let _e3354 = ((_e3342 + _e3345) - _e3349);
                                    let _e3359 = vec4<f32>(_e3352.x, _e3352.y, _e3354.x, _e3354.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3363 = global.member_22[2u];
                                            let _e3364 = i32(_e3363);
                                            if (_e3364 <= 0i) {
                                                let _e3368 = clamp(_e3351, _e3359.xy, _e3359.zw);
                                                let _e3373 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3368.x, _e3368.y, _e3318.z).xy, _e3318.z);
                                                phi_24045_ = _e3373;
                                                break;
                                            }
                                            let _e3375 = ((_e3351 / _e3348) + vec2<f32>(0.5f, 0.5f));
                                            let _e3376 = floor(_e3375);
                                            let _e3377 = (_e3375 - _e3376);
                                            let _e3379 = (_e3364 == 1i);
                                            if _e3379 {
                                                let _e3380 = (_e3377 * 2f);
                                                local_16[0i] = (vec2<f32>(3f, 3f) - _e3380);
                                                local_16[1i] = (vec2<f32>(1f, 1f) + _e3380);
                                                let _e3386 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(2f, 2f) - _e3377) / _e3386) - vec2<f32>(1f, 1f));
                                                let _e3390 = local_16[1i];
                                                local_17[1i] = ((_e3377 / _e3390) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3394 = (_e3377 * 3f);
                                                local_16[0i] = (vec2<f32>(4f, 4f) - _e3394);
                                                local_16[1i] = vec2<f32>(7f, 7f);
                                                local_16[2i] = (vec2<f32>(1f, 1f) + _e3394);
                                                let _e3402 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3377 * 2f)) / _e3402) - vec2<f32>(2f, 2f));
                                                let _e3407 = local_16[1i];
                                                local_17[1i] = ((vec2<f32>(3f, 3f) + _e3377) / _e3407);
                                                let _e3410 = local_16[2i];
                                                local_17[2i] = ((_e3377 / _e3410) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3415 = select(3i, 2i, _e3379);
                                            phi_24038_ = 0f;
                                            phi_24035_ = 0i;
                                            loop {
                                                let _e3417 = phi_24038_;
                                                let _e3419 = phi_24035_;
                                                local_43 = _e3417;
                                                if (_e3419 < _e3415) {
                                                    phi_24044_ = _e3417;
                                                    phi_24041_ = 0i;
                                                    loop {
                                                        let _e3422 = phi_24044_;
                                                        let _e3424 = phi_24041_;
                                                        local_59 = _e3422;
                                                        if (_e3424 < _e3415) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3428 = local_17[_e3424][0u];
                                                            let _e3431 = local_17[_e3419][1u];
                                                            let _e3437 = clamp((_e3348 * ((_e3376 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3428, _e3431))), _e3359.xy, _e3359.zw);
                                                            let _e3440 = local_16[_e3424][0u];
                                                            let _e3443 = local_16[_e3419][1u];
                                                            let _e3449 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3437.x, _e3437.y, _e3318.z).xy, _e3318.z);
                                                            phi_24044_ = (_e3422 + ((_e3440 * _e3443) * _e3449));
                                                            phi_24041_ = (_e3424 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8335 = local_59;
                                                    phi_24038_ = _e8335;
                                                    phi_24035_ = (_e3419 + 1i);
                                                }
                                            }
                                            let _e3455 = local_43;
                                            phi_24045_ = (_e3455 * select(0.0069444445f, 0.0625f, _e3379));
                                            break;
                                        }
                                    }
                                    let _e3458 = phi_24045_;
                                    phi_24046_ = _e3458;
                                    break;
                                }
                                let _e3459 = (_e3240 - _e3280);
                                let _e3462 = global.member_21[3u];
                                if (_e3459 >= u32(_e3462)) {
                                    phi_24046_ = 1f;
                                    break;
                                }
                                let _e3467 = global.member_27[_e3459];
                                let _e3470 = global.member_28[_e3459];
                                let _e3472 = _e3467.xyz;
                                let _e3475 = (_e3467.w * length((_e1223 - _e3472)));
                                let _e3478 = global.member_25[0u];
                                let _e3484 = global.member_25[1u];
                                let _e3488 = (((_e1223 + (_e1230 * (_e3475 * _e3478))) + (_e3254 * (_e3475 * _e3484))) - _e3472);
                                let _e3489 = abs(_e3488);
                                let _e3492 = (_e3489.x >= _e3489.y);
                                phi_10954_ = _e3492;
                                if _e3492 {
                                    phi_10954_ = (_e3489.x >= _e3489.z);
                                }
                                let _e3496 = phi_10954_;
                                if _e3496 {
                                    phi_24022_ = select(1i, 0i, (_e3488.x > 0f));
                                    phi_24020_ = _e3489.x;
                                } else {
                                    let _e3501 = (_e3489.y >= _e3489.z);
                                    if _e3501 {
                                        phi_24023_ = select(3i, 2i, (_e3488.y > 0f));
                                    } else {
                                        phi_24023_ = select(5i, 4i, (_e3488.z > 0f));
                                    }
                                    let _e3509 = phi_24023_;
                                    phi_24022_ = _e3509;
                                    phi_24020_ = select(_e3489.z, _e3489.y, _e3501);
                                }
                                let _e3512 = phi_24022_;
                                let _e3514 = phi_24020_;
                                if (_e3514 <= 0f) {
                                    phi_24046_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3517 = local_18[_e3512];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3520 = local_19[_e3512];
                                let _e3525 = global.member_24[2u];
                                let _e3528 = (vec2<f32>(dot(_e3488, _e3517), dot(_e3488, _e3520)) / vec2((_e3514 * _e3525)));
                                let _e3532 = (_e3470.z + (_e3470.w / _e3514));
                                if (_e3532 > 1f) {
                                    phi_24046_ = 1f;
                                    break;
                                }
                                let _e3547 = global.member_24;
                                let _e3548 = _e3547.xy;
                                let _e3550 = (_e3470.xy + (vec2<f32>(f32((_e3512 - (i32(floor((f32(_e3512) / f32(3i)))) * 3i))), f32((_e3512 / 3i))) * _e3548));
                                let _e3559 = global.member_22;
                                let _e3560 = _e3559.xy;
                                let _e3561 = (_e3560 * 0.5f);
                                let _e3563 = (_e3550 + (vec2<f32>((0.5f + (0.5f * _e3528.x)), (0.5f - (0.5f * _e3528.y))) * _e3548));
                                let _e3564 = (_e3550 + _e3561);
                                let _e3566 = ((_e3550 + _e3548) - _e3561);
                                let _e3571 = vec4<f32>(_e3564.x, _e3564.y, _e3566.x, _e3566.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3575 = global.member_22[2u];
                                        let _e3576 = i32(_e3575);
                                        if (_e3576 <= 0i) {
                                            let _e3580 = clamp(_e3563, _e3571.xy, _e3571.zw);
                                            let _e3585 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3580.x, _e3580.y, _e3532).xy, _e3532);
                                            phi_24034_ = _e3585;
                                            break;
                                        }
                                        let _e3587 = ((_e3563 / _e3560) + vec2<f32>(0.5f, 0.5f));
                                        let _e3588 = floor(_e3587);
                                        let _e3589 = (_e3587 - _e3588);
                                        let _e3591 = (_e3576 == 1i);
                                        if _e3591 {
                                            let _e3592 = (_e3589 * 2f);
                                            local_14[0i] = (vec2<f32>(3f, 3f) - _e3592);
                                            local_14[1i] = (vec2<f32>(1f, 1f) + _e3592);
                                            let _e3598 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(2f, 2f) - _e3589) / _e3598) - vec2<f32>(1f, 1f));
                                            let _e3602 = local_14[1i];
                                            local_15[1i] = ((_e3589 / _e3602) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3606 = (_e3589 * 3f);
                                            local_14[0i] = (vec2<f32>(4f, 4f) - _e3606);
                                            local_14[1i] = vec2<f32>(7f, 7f);
                                            local_14[2i] = (vec2<f32>(1f, 1f) + _e3606);
                                            let _e3614 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(3f, 3f) - (_e3589 * 2f)) / _e3614) - vec2<f32>(2f, 2f));
                                            let _e3619 = local_14[1i];
                                            local_15[1i] = ((vec2<f32>(3f, 3f) + _e3589) / _e3619);
                                            let _e3622 = local_14[2i];
                                            local_15[2i] = ((_e3589 / _e3622) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3627 = select(3i, 2i, _e3591);
                                        phi_24027_ = 0f;
                                        phi_24024_ = 0i;
                                        loop {
                                            let _e3629 = phi_24027_;
                                            let _e3631 = phi_24024_;
                                            local_44 = _e3629;
                                            if (_e3631 < _e3627) {
                                                phi_24033_ = _e3629;
                                                phi_24030_ = 0i;
                                                loop {
                                                    let _e3634 = phi_24033_;
                                                    let _e3636 = phi_24030_;
                                                    local_60 = _e3634;
                                                    if (_e3636 < _e3627) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3640 = local_15[_e3636][0u];
                                                        let _e3643 = local_15[_e3631][1u];
                                                        let _e3649 = clamp((_e3560 * ((_e3588 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3640, _e3643))), _e3571.xy, _e3571.zw);
                                                        let _e3652 = local_14[_e3636][0u];
                                                        let _e3655 = local_14[_e3631][1u];
                                                        let _e3661 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3649.x, _e3649.y, _e3532).xy, _e3532);
                                                        phi_24033_ = (_e3634 + ((_e3652 * _e3655) * _e3661));
                                                        phi_24030_ = (_e3636 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8347 = local_60;
                                                phi_24027_ = _e8347;
                                                phi_24024_ = (_e3631 + 1i);
                                            }
                                        }
                                        let _e3667 = local_44;
                                        phi_24034_ = (_e3667 * select(0.0069444445f, 0.0625f, _e3591));
                                        break;
                                    }
                                }
                                let _e3670 = phi_24034_;
                                phi_24046_ = _e3670;
                                break;
                            }
                        }
                        let _e3672 = phi_24046_;
                        phi_24097_ = (_e3275 * _e3672);
                    }
                    let _e3675 = phi_24097_;
                    let _e3676 = dot(_e1215, _e3254);
                    local_58 = (_e3222 + (((_e1648 * max(_e3676, 0f)) * _e3675) + (_e3675 * ((pow(max(dot(_e1215, normalize((_e3254 + _e1225))), 0f), _e1714) * _e1718) * step(0f, _e3676)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8327 = local_58;
                    phi_23882_ = _e8327;
                    phi_23878_ = (_e3224 + bitcast<u32>(1i));
                }
            }
            let _e8357 = local_61;
            phi_23880_ = _e8357;
        }
        let _e3694 = phi_23880_;
        phi_23879_ = _e3694;
    } else {
        if _e295 {
            phi_23045_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e445.x > 0f) {
                let _e3699 = textureSampleGrad(global_30, global_5, _e443, _e441.xy, _e441.zw);
                phi_23045_ = (_e3699 * _e445.x);
            }
            let _e3702 = phi_23045_;
            phi_23059_ = _e3702;
            if (_e445.y > 0f) {
                let _e3707 = textureSampleGrad(global_30, global_5, _e439, _e437.xy, _e437.zw);
                phi_23059_ = (_e3702 + (_e3707 * _e445.y));
            }
            let _e3711 = phi_23059_;
            phi_23060_ = _e3711;
            if (_e445.z > 0f) {
                let _e3716 = textureSampleGrad(global_30, global_5, _e435, _e433.xy, _e433.zw);
                phi_23060_ = (_e3711 + (_e3716 * _e445.z));
            }
            let _e3720 = phi_23060_;
            phi_23061_ = _e3720;
        } else {
            let _e3721 = textureSample(global_30, global_5, _e291);
            phi_23061_ = _e3721;
        }
        let _e3723 = phi_23061_;
        let _e3726 = global_8.member_4[0u];
        let _e3730 = global_31[1u];
        let _e3732 = clamp(((_e3726 * _e3723.z) * _e3730), 0f, 1f);
        let _e3735 = global_8.member_4[1u];
        let _e3739 = global_31[0u];
        let _e3741 = clamp(((_e3735 * _e3723.y) * _e3739), 0.045f, 1f);
        phi_23177_ = _e3732;
        phi_23164_ = _e3741;
        if (_e892 > 0f) {
            phi_23177_ = mix(_e3732, _e890.y, _e892);
            phi_23164_ = mix(_e3741, max(_e890.x, 0.045f), _e892);
        }
        let _e3749 = phi_23177_;
        let _e3751 = phi_23164_;
        let _e3752 = (_e3751 * _e3751);
        let _e3754 = (_e1648 * (1f - _e3749));
        let _e3756 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1648, vec3(_e3749));
        let _e3757 = (_e1206 > 0f);
        phi_23213_ = _e1215;
        if _e3757 {
            let _e3758 = dpdx(_e1223);
            let _e3759 = dpdy(_e1223);
            let _e3760 = cross(_e3758, _e3759);
            phi_23214_ = _e1215;
            if (dot(_e3760, _e3760) > 0.00000000000000000001f) {
                phi_23214_ = normalize(((normalize(_e3760) * select(1f, -1f, (dot(_e3760, _e1225) < 0f))) + (_e1215 - _e896)));
            }
            let _e3772 = phi_23214_;
            phi_23213_ = _e3772;
        }
        let _e3774 = phi_23213_;
        let _e3776 = max(dot(_e3774, _e1225), 0.0001f);
        let _e3779 = dot(_e3774, _e1219);
        let _e3780 = clamp(_e3779, 0f, 1f);
        let _e3782 = clamp(dot(_e3774, _e1227), 0f, 1f);
        let _e3784 = clamp(dot(_e1225, _e1227), 0f, 1f);
        phi_23218_ = _e3776;
        phi_23217_ = _e3784;
        if _e3757 {
            phi_23218_ = max(_e3776, 0.5f);
            phi_23217_ = max(_e3784, 0.5f);
        }
        let _e3788 = phi_23218_;
        let _e3790 = phi_23217_;
        let _e3793 = (vec3<f32>(1f, 1f, 1f) - _e3756);
        let _e3795 = (_e3756 + (_e3793 * pow((1f - _e3790), 5f)));
        let _e3796 = (_e3752 * _e3752);
        let _e3798 = (_e3796 - 1f);
        let _e3800 = (((_e3782 * _e3782) * _e3798) + 1f);
        let _e3805 = (1f - _e3796);
        let _e3808 = sqrt((((_e3788 * _e3788) * _e3805) + _e3796));
        let _e3827 = ((((((vec3<f32>(1f, 1f, 1f) - _e3795) * _e3754) * clamp(dot(_e1215, _e1219), 0f, 1f)) + (((_e3795 * ((_e3796 / ((3.1415927f * _e3800) * _e3800)) * (0.5f / max(((_e3780 * _e3808) + (_e3788 * sqrt((((_e3780 * _e3780) * _e3805) + _e3796)))), 0.00001f)))) * 3.1415927f) * _e3780)) * _e1655) * _e1646);
        phi_23340_ = _e3827;
        if _e3757 {
            phi_23340_ = (_e3827 + (((((_e3754 * _e1655) * _e1646) * _e1206) * clamp(-(_e3779), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1225), _e1219), 0f, 1f), 3f)))));
        }
        let _e3843 = phi_23340_;
        let _e3846 = global.member_29[0u];
        let _e3847 = (_e3846 > 0.5f);
        if _e3847 {
            let _e3852 = textureSample(global_6, global_7, (((vec2<f32>(_e3788, _e3751) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3855 = global.member_29;
            let _e3862 = ((_e3855.z * _e1215.x) - (_e3855.w * _e1215.z));
            let _e3866 = ((_e3855.w * _e1215.x) + (_e3855.z * _e1215.z));
            let _e3870 = (1.092548f * _e3862);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1215.y), (0.488603f * _e3866), (0.488603f * _e3862), (_e3870 * _e1215.y), ((1.092548f * _e1215.y) * _e3866), (0.315392f * (((3f * _e3866) * _e3866) - 1f)), (_e3870 * _e3866), (0.546274f * ((_e3862 * _e3862) - (_e1215.y * _e1215.y))));
            phi_23244_ = vec3<f32>(0f, 0f, 0f);
            phi_23243_ = 0i;
            loop {
                let _e3885 = phi_23244_;
                let _e3887 = phi_23243_;
                local_45 = _e3885;
                if (_e3887 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3891 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e3887, 0i)), 0i);
                    let _e3894 = local_13[_e3887];
                    phi_23244_ = (_e3885 + (_e3891.xyz * _e3894));
                    phi_23243_ = (_e3887 + 1i);
                }
            }
            let _e3899 = local_45;
            let _e3903 = global.member_29[1u];
            let _e3906 = reflect(-(_e1225), _e3774);
            let _e3923 = vec2<f32>(((atan2(((_e3855.z * _e3906.x) - (_e3855.w * _e3906.z)), -(((_e3855.w * _e3906.x) + (_e3855.z * _e3906.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3906.y, -1f, 1f)) * 0.31830987f));
            let _e3924 = (_e3751 * 5f);
            let _e3926 = min(i32(_e3924), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3928 = local_11[_e3926];
            let _e3932 = ((_e3923 * vec2<f32>(_e3928.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3933 = floor(_e3932);
            let _e3934 = (_e3932 - _e3933);
            let _e3936 = i32(_e3933.x);
            let _e3938 = i32(_e3933.y);
            phi_23247_ = _e3936;
            if (_e3936 < 0i) {
                phi_23247_ = (_e3936 + _e3928.z);
            }
            let _e3943 = phi_23247_;
            phi_23248_ = _e3943;
            if (_e3943 >= _e3928.z) {
                phi_23248_ = (_e3943 - _e3928.z);
            }
            let _e3948 = phi_23248_;
            let _e3949 = (_e3948 + 1i);
            let _e3951 = select(_e3949, 0i, (_e3949 == _e3928.z));
            let _e3955 = min((_e3938 + 1i), (_e3928.w - 1i));
            let _e3956 = max(_e3938, 0i);
            let _e3957 = _e3928.xy;
            let _e3960 = textureLoad(global_4, (_e3957 + vec2<i32>(_e3948, _e3956)), 0i);
            let _e3964 = textureLoad(global_4, (_e3957 + vec2<i32>(_e3951, _e3956)), 0i);
            let _e3968 = textureLoad(global_4, (_e3957 + vec2<i32>(_e3948, _e3955)), 0i);
            let _e3972 = textureLoad(global_4, (_e3957 + vec2<i32>(_e3951, _e3955)), 0i);
            let _e3975 = vec3(_e3934.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3983 = local_12[(_e3926 + 1i)];
            let _e3987 = ((_e3923 * vec2<f32>(_e3983.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3988 = floor(_e3987);
            let _e3989 = (_e3987 - _e3988);
            let _e3991 = i32(_e3988.x);
            let _e3993 = i32(_e3988.y);
            phi_23254_ = _e3991;
            if (_e3991 < 0i) {
                phi_23254_ = (_e3991 + _e3983.z);
            }
            let _e3998 = phi_23254_;
            phi_23255_ = _e3998;
            if (_e3998 >= _e3983.z) {
                phi_23255_ = (_e3998 - _e3983.z);
            }
            let _e4003 = phi_23255_;
            let _e4004 = (_e4003 + 1i);
            let _e4006 = select(_e4004, 0i, (_e4004 == _e3983.z));
            let _e4010 = min((_e3993 + 1i), (_e3983.w - 1i));
            let _e4011 = max(_e3993, 0i);
            let _e4012 = _e3983.xy;
            let _e4015 = textureLoad(global_4, (_e4012 + vec2<i32>(_e4003, _e4011)), 0i);
            let _e4019 = textureLoad(global_4, (_e4012 + vec2<i32>(_e4006, _e4011)), 0i);
            let _e4023 = textureLoad(global_4, (_e4012 + vec2<i32>(_e4003, _e4010)), 0i);
            let _e4027 = textureLoad(global_4, (_e4012 + vec2<i32>(_e4006, _e4010)), 0i);
            let _e4030 = vec3(_e3989.x);
            phi_23298_ = (max(_e3899, vec3<f32>(0f, 0f, 0f)) * _e3903);
            phi_23286_ = _e3852.xy;
            phi_23262_ = (mix(mix(mix(_e3960.xyz, _e3964.xyz, _e3975), mix(_e3968.xyz, _e3972.xyz, _e3975), vec3(_e3934.y)), mix(mix(_e4015.xyz, _e4019.xyz, _e4030), mix(_e4023.xyz, _e4027.xyz, _e4030), vec3(_e3989.y)), vec3((_e3924 - f32(_e3926)))) * _e3903);
        } else {
            let _e4042 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3751) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4055 = global.member_9;
            let _e4056 = _e4055.xyz;
            let _e4058 = global.member_8;
            let _e4059 = _e4058.xyz;
            let _e4067 = global.member_8[3u];
            let _e4068 = (mix(_e4056, _e4059, vec3(((_e1215.y * 0.5f) + 0.5f))) * _e4067);
            phi_23298_ = _e4068;
            phi_23286_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4042.x * _e4042.x), exp2((-9.28f * _e3788))) * _e4042.x) + _e4042.y)) + _e4042.zw);
            phi_23262_ = mix((mix(_e4056, _e4059, vec3(((reflect(-(_e1225), _e3774).y * 0.5f) + 0.5f))) * _e4067), _e4068, vec3(_e3751));
        }
        let _e4080 = phi_23298_;
        let _e4082 = phi_23286_;
        let _e4084 = phi_23262_;
        phi_4746_ = _e1659;
        if _e1659 {
            let _e4087 = global.member_33[2u];
            phi_4746_ = (_e4087 > 0.5f);
        }
        let _e4090 = phi_4746_;
        phi_23307_ = _e4084;
        if _e4090 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4093 = global.member_31;
                    let _e4094 = _e4093.xyz;
                    let _e4097 = global.member_33[0u];
                    let _e4102 = global.member_31[3u];
                    let _e4111 = global.member_32[1u];
                    let _e4117 = global.member_32[0u];
                    let _e4120 = (((_e4117 * (1f - smoothstep((_e4097 * 0.5f), _e4097, abs((dot(_e4094, _e1223) - _e4102))))) * smoothstep(0.5f, 0.9f, dot(_e1230, _e4094))) * (1f - smoothstep((_e4111 * 0.5f), _e4111, _e3751)));
                    if (_e4120 <= 0f) {
                        phi_23283_ = _e4084;
                        break;
                    }
                    let _e4127 = global.member_32[3u];
                    let _e4129 = (_e1223 + ((_e1215 - (_e4094 * dot(_e1215, _e4094))) * _e4127));
                    let _e4131 = global.member_30;
                    let _e4136 = (_e4131 * vec4<f32>(_e4129.x, _e4129.y, _e4129.z, 1f));
                    let _e4148 = global.member_32[2u];
                    phi_23282_ = 0f;
                    phi_23281_ = vec3<f32>(0f, 0f, 0f);
                    phi_23280_ = 0i;
                    loop {
                        let _e4151 = phi_23282_;
                        let _e4153 = phi_23281_;
                        let _e4155 = phi_23280_;
                        local_46 = _e4153;
                        local_47 = _e4151;
                        if (_e4155 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4157 = f32(_e4155);
                            let _e4162 = (_e4157 * 2.3999631f);
                            let _e4166 = global.member_33[1u];
                            let _e4171 = ((((vec2<f32>(_e4136.x, -(_e4136.y)) / vec2(_e4136.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4162) * _e4166), sin(_e4162)) * (sqrt(((_e4157 + 0.5f) * 0.083333336f)) * (_e4148 * _e3751))));
                            let _e4173 = min(_e4171, (vec2<f32>(1f, 1f) - _e4171));
                            let _e4177 = smoothstep(0f, 0.04f, min(_e4173.x, _e4173.y));
                            let _e4179 = textureSampleLevel(global_23, global_5, clamp(_e4171, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4180 = _e4179.xyz;
                            phi_23282_ = (_e4151 + (_e4179.w * _e4177));
                            phi_23281_ = (_e4153 + ((_e4180 / (vec3<f32>(1f, 1f, 1f) - min(_e4180, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4177));
                            phi_23280_ = (_e4155 + 1i);
                        }
                    }
                    let _e4191 = local_46;
                    let _e4194 = local_47;
                    phi_23283_ = mix(_e4084, ((_e4191 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4084 * (1f - (_e4194 * 0.083333336f)))), vec3(_e4120));
                    break;
                }
            }
            let _e4202 = phi_23283_;
            phi_23307_ = _e4202;
        }
        let _e4204 = phi_23307_;
        let _e4209 = ((_e3756 * _e4082.x) + vec3(_e4082.y));
        let _e4211 = ((vec3<f32>(1f, 1f, 1f) - _e4209) * _e3754);
        let _e4216 = (_e3843 + (((_e4211 * _e4080) + (_e4209 * _e4204)) * _e1705));
        let _e4219 = global.member_34[0u];
        let _e4222 = global.member_34[1u];
        phi_23813_ = _e4216;
        if ((_e4219 + _e4222) > 0.5f) {
            if (_e4222 > 0.5f) {
                phi_23347_ = _e4080;
                phi_23346_ = 0i;
                loop {
                    let _e4229 = phi_23347_;
                    let _e4231 = phi_23346_;
                    local_62 = _e4229;
                    if (_e4231 < i32(_e4222)) {
                        let _e4234 = (8i * (i32(_e4219) + _e4231));
                        let _e4238 = global_3.member[(_e4234 + 3i)];
                        let _e4239 = bitcast<vec4<f32>>(_e4238);
                        let _e4242 = global_3.member[_e4234];
                        let _e4243 = bitcast<vec4<f32>>(_e4242);
                        let _e4247 = global_3.member[(_e4234 + 1i)];
                        let _e4248 = bitcast<vec4<f32>>(_e4247);
                        let _e4252 = global_3.member[(_e4234 + 2i)];
                        let _e4253 = bitcast<vec4<f32>>(_e4252);
                        let _e4254 = _e4243.xyz;
                        let _e4258 = _e4248.xyz;
                        let _e4262 = _e4253.xyz;
                        let _e4266 = vec3<f32>((dot(_e4254, _e1223) + _e4243.w), (dot(_e4258, _e1223) + _e4248.w), (dot(_e4262, _e1223) + _e4253.w));
                        let _e4267 = _e4239.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4271 = (_e4267 - abs(_e4266));
                                let _e4276 = min(_e4271.x, min(_e4271.y, _e4271.z));
                                if (_e4276 <= 0f) {
                                    phi_23847_ = 0f;
                                    break;
                                }
                                if (_e4239.w <= 0f) {
                                    phi_23847_ = 1f;
                                    break;
                                }
                                let _e4280 = min((_e4276 / _e4239.w), 1f);
                                phi_23847_ = ((_e4280 * _e4280) * (3f - (2f * _e4280)));
                                break;
                            }
                        }
                        let _e4286 = phi_23847_;
                        if (_e4286 <= 0f) {
                            phi_24139_ = _e4229;
                            continue;
                        }
                        let _e4291 = global_3.member[(_e4234 + 4i)];
                        let _e4293 = bitcast<vec4<f32>>(_e4291).xyz;
                        let _e4297 = global_3.member[(_e4234 + 5i)];
                        let _e4298 = bitcast<vec4<f32>>(_e4297);
                        let _e4303 = global_3.member[(_e4234 + 6i)][0u];
                        let _e4304 = bitcast<i32>(_e4303);
                        let _e4305 = dot(_e4254, _e1215);
                        let _e4306 = dot(_e4258, _e1215);
                        let _e4307 = dot(_e4262, _e1215);
                        let _e4308 = vec3<f32>(_e4305, _e4306, _e4307);
                        let _e4314 = ((_e1223 + (_e1215 * _e4298.x)) + (_e1225 * _e4298.y));
                        let _e4329 = clamp(((((vec3<f32>((dot(_e4254, _e4314) + _e4243.w), (dot(_e4258, _e4314) + _e4248.w), (dot(_e4262, _e4314) + _e4253.w)) + _e4267) / max((_e4267 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4293) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4293 - vec3<f32>(1f, 1f, 1f)));
                        let _e4330 = vec3<i32>(_e4293);
                        let _e4334 = min(vec3<i32>(_e4329), max((_e4330 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4336 = (_e4329 - vec3<f32>(_e4334));
                        let _e4337 = (0.488603f * _e4306);
                        let _e4338 = (0.488603f * _e4307);
                        let _e4339 = (0.488603f * _e4305);
                        let _e4340 = (1.092548f * _e4305);
                        let _e4341 = (_e4340 * _e4306);
                        let _e4343 = ((1.092548f * _e4306) * _e4307);
                        let _e4347 = (0.315392f * (((3f * _e4307) * _e4307) - 1f));
                        let _e4348 = (_e4340 * _e4307);
                        let _e4352 = (0.546274f * ((_e4305 * _e4305) - (_e4306 * _e4306)));
                        let _e4353 = (_e4330 - vec3<i32>(1i, 1i, 1i));
                        let _e4354 = min(_e4334, _e4353);
                        let _e4365 = (_e4304 + ((_e4354.x + (_e4330.x * (_e4354.y + (_e4330.y * _e4354.z)))) * 4i));
                        let _e4366 = (vec3<f32>(1f, 1f, 1f) - _e4336);
                        let _e4373 = ((((((vec3<f32>(_e4354) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4293) * _e4267) * 2f) - _e4267) - _e4266);
                        let _e4379 = (dot((_e4373 * inverseSqrt(max(dot(_e4373, _e4373), 0.0000000001f))), _e4308) + 1f);
                        let _e4382 = (_e4366.x * _e4366.y);
                        let _e4389 = (_e4365 + 3i);
                        let _e4393 = global_3.member[_e4389][1u];
                        let _e4398 = (((_e4382 * _e4366.z) * ((0.25f * (_e4379 * _e4379)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4393).y > 0.5f)));
                        let _e4401 = global_3.member[_e4365];
                        let _e4405 = global_3.member[(_e4365 + 1i)];
                        let _e4409 = global_3.member[(_e4365 + 2i)];
                        let _e4412 = global_3.member[_e4389];
                        let _e4414 = unpack2x16float(_e4401.x);
                        let _e4416 = unpack2x16float(_e4401.y);
                        let _e4418 = unpack2x16float(_e4401.z);
                        let _e4420 = unpack2x16float(_e4401.w);
                        let _e4422 = unpack2x16float(_e4405.x);
                        let _e4424 = unpack2x16float(_e4405.y);
                        let _e4426 = unpack2x16float(_e4405.z);
                        let _e4428 = unpack2x16float(_e4405.w);
                        let _e4430 = unpack2x16float(_e4409.x);
                        let _e4432 = unpack2x16float(_e4409.y);
                        let _e4434 = unpack2x16float(_e4409.z);
                        let _e4436 = unpack2x16float(_e4409.w);
                        let _e4438 = unpack2x16float(_e4412.x);
                        let _e4494 = ((((((((((vec3<f32>(_e4414.x, _e4414.y, _e4416.x) * 0.282095f) + (vec3<f32>(_e4416.y, _e4418.x, _e4418.y) * _e4337)) + (vec3<f32>(_e4420.x, _e4420.y, _e4422.x) * _e4338)) + (vec3<f32>(_e4422.y, _e4424.x, _e4424.y) * _e4339)) + (vec3<f32>(_e4426.x, _e4426.y, _e4428.x) * _e4341)) + (vec3<f32>(_e4428.y, _e4430.x, _e4430.y) * _e4343)) + (vec3<f32>(_e4432.x, _e4432.y, _e4434.x) * _e4347)) + (vec3<f32>(_e4434.y, _e4436.x, _e4436.y) * _e4348)) + (vec3<f32>(_e4438.x, _e4438.y, unpack2x16float(_e4412.y).x) * _e4352)) * _e4398);
                        let _e4500 = min((_e4334 + vec3<i32>(1i, 0i, 0i)), _e4353);
                        let _e4509 = (_e4304 + ((_e4500.x + (_e4330.x * (_e4500.y + (_e4330.y * _e4500.z)))) * 4i));
                        let _e4516 = ((((((vec3<f32>(_e4500) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4293) * _e4267) * 2f) - _e4267) - _e4266);
                        let _e4522 = (dot((_e4516 * inverseSqrt(max(dot(_e4516, _e4516), 0.0000000001f))), _e4308) + 1f);
                        let _e4524 = (_e4336.x * _e4366.y);
                        let _e4530 = (_e4509 + 3i);
                        let _e4534 = global_3.member[_e4530][1u];
                        let _e4539 = (((_e4524 * _e4366.z) * ((0.25f * (_e4522 * _e4522)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4534).y > 0.5f)));
                        let _e4542 = global_3.member[_e4509];
                        let _e4546 = global_3.member[(_e4509 + 1i)];
                        let _e4550 = global_3.member[(_e4509 + 2i)];
                        let _e4553 = global_3.member[_e4530];
                        let _e4555 = unpack2x16float(_e4542.x);
                        let _e4557 = unpack2x16float(_e4542.y);
                        let _e4559 = unpack2x16float(_e4542.z);
                        let _e4561 = unpack2x16float(_e4542.w);
                        let _e4563 = unpack2x16float(_e4546.x);
                        let _e4565 = unpack2x16float(_e4546.y);
                        let _e4567 = unpack2x16float(_e4546.z);
                        let _e4569 = unpack2x16float(_e4546.w);
                        let _e4571 = unpack2x16float(_e4550.x);
                        let _e4573 = unpack2x16float(_e4550.y);
                        let _e4575 = unpack2x16float(_e4550.z);
                        let _e4577 = unpack2x16float(_e4550.w);
                        let _e4579 = unpack2x16float(_e4553.x);
                        let _e4635 = ((((((((((vec3<f32>(_e4555.x, _e4555.y, _e4557.x) * 0.282095f) + (vec3<f32>(_e4557.y, _e4559.x, _e4559.y) * _e4337)) + (vec3<f32>(_e4561.x, _e4561.y, _e4563.x) * _e4338)) + (vec3<f32>(_e4563.y, _e4565.x, _e4565.y) * _e4339)) + (vec3<f32>(_e4567.x, _e4567.y, _e4569.x) * _e4341)) + (vec3<f32>(_e4569.y, _e4571.x, _e4571.y) * _e4343)) + (vec3<f32>(_e4573.x, _e4573.y, _e4575.x) * _e4347)) + (vec3<f32>(_e4575.y, _e4577.x, _e4577.y) * _e4348)) + (vec3<f32>(_e4579.x, _e4579.y, unpack2x16float(_e4553.y).x) * _e4352)) * _e4539);
                        let _e4642 = min((_e4334 + vec3<i32>(0i, 1i, 0i)), _e4353);
                        let _e4651 = (_e4304 + ((_e4642.x + (_e4330.x * (_e4642.y + (_e4330.y * _e4642.z)))) * 4i));
                        let _e4658 = ((((((vec3<f32>(_e4642) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4293) * _e4267) * 2f) - _e4267) - _e4266);
                        let _e4664 = (dot((_e4658 * inverseSqrt(max(dot(_e4658, _e4658), 0.0000000001f))), _e4308) + 1f);
                        let _e4666 = (_e4366.x * _e4336.y);
                        let _e4672 = (_e4651 + 3i);
                        let _e4676 = global_3.member[_e4672][1u];
                        let _e4681 = (((_e4666 * _e4366.z) * ((0.25f * (_e4664 * _e4664)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4676).y > 0.5f)));
                        let _e4684 = global_3.member[_e4651];
                        let _e4688 = global_3.member[(_e4651 + 1i)];
                        let _e4692 = global_3.member[(_e4651 + 2i)];
                        let _e4695 = global_3.member[_e4672];
                        let _e4697 = unpack2x16float(_e4684.x);
                        let _e4699 = unpack2x16float(_e4684.y);
                        let _e4701 = unpack2x16float(_e4684.z);
                        let _e4703 = unpack2x16float(_e4684.w);
                        let _e4705 = unpack2x16float(_e4688.x);
                        let _e4707 = unpack2x16float(_e4688.y);
                        let _e4709 = unpack2x16float(_e4688.z);
                        let _e4711 = unpack2x16float(_e4688.w);
                        let _e4713 = unpack2x16float(_e4692.x);
                        let _e4715 = unpack2x16float(_e4692.y);
                        let _e4717 = unpack2x16float(_e4692.z);
                        let _e4719 = unpack2x16float(_e4692.w);
                        let _e4721 = unpack2x16float(_e4695.x);
                        let _e4777 = ((((((((((vec3<f32>(_e4697.x, _e4697.y, _e4699.x) * 0.282095f) + (vec3<f32>(_e4699.y, _e4701.x, _e4701.y) * _e4337)) + (vec3<f32>(_e4703.x, _e4703.y, _e4705.x) * _e4338)) + (vec3<f32>(_e4705.y, _e4707.x, _e4707.y) * _e4339)) + (vec3<f32>(_e4709.x, _e4709.y, _e4711.x) * _e4341)) + (vec3<f32>(_e4711.y, _e4713.x, _e4713.y) * _e4343)) + (vec3<f32>(_e4715.x, _e4715.y, _e4717.x) * _e4347)) + (vec3<f32>(_e4717.y, _e4719.x, _e4719.y) * _e4348)) + (vec3<f32>(_e4721.x, _e4721.y, unpack2x16float(_e4695.y).x) * _e4352)) * _e4681);
                        let _e4784 = min((_e4334 + vec3<i32>(1i, 1i, 0i)), _e4353);
                        let _e4793 = (_e4304 + ((_e4784.x + (_e4330.x * (_e4784.y + (_e4330.y * _e4784.z)))) * 4i));
                        let _e4800 = ((((((vec3<f32>(_e4784) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4293) * _e4267) * 2f) - _e4267) - _e4266);
                        let _e4806 = (dot((_e4800 * inverseSqrt(max(dot(_e4800, _e4800), 0.0000000001f))), _e4308) + 1f);
                        let _e4807 = (_e4336.x * _e4336.y);
                        let _e4813 = (_e4793 + 3i);
                        let _e4817 = global_3.member[_e4813][1u];
                        let _e4822 = (((_e4807 * _e4366.z) * ((0.25f * (_e4806 * _e4806)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4817).y > 0.5f)));
                        let _e4825 = global_3.member[_e4793];
                        let _e4829 = global_3.member[(_e4793 + 1i)];
                        let _e4833 = global_3.member[(_e4793 + 2i)];
                        let _e4836 = global_3.member[_e4813];
                        let _e4838 = unpack2x16float(_e4825.x);
                        let _e4840 = unpack2x16float(_e4825.y);
                        let _e4842 = unpack2x16float(_e4825.z);
                        let _e4844 = unpack2x16float(_e4825.w);
                        let _e4846 = unpack2x16float(_e4829.x);
                        let _e4848 = unpack2x16float(_e4829.y);
                        let _e4850 = unpack2x16float(_e4829.z);
                        let _e4852 = unpack2x16float(_e4829.w);
                        let _e4854 = unpack2x16float(_e4833.x);
                        let _e4856 = unpack2x16float(_e4833.y);
                        let _e4858 = unpack2x16float(_e4833.z);
                        let _e4860 = unpack2x16float(_e4833.w);
                        let _e4862 = unpack2x16float(_e4836.x);
                        let _e4918 = ((((((((((vec3<f32>(_e4838.x, _e4838.y, _e4840.x) * 0.282095f) + (vec3<f32>(_e4840.y, _e4842.x, _e4842.y) * _e4337)) + (vec3<f32>(_e4844.x, _e4844.y, _e4846.x) * _e4338)) + (vec3<f32>(_e4846.y, _e4848.x, _e4848.y) * _e4339)) + (vec3<f32>(_e4850.x, _e4850.y, _e4852.x) * _e4341)) + (vec3<f32>(_e4852.y, _e4854.x, _e4854.y) * _e4343)) + (vec3<f32>(_e4856.x, _e4856.y, _e4858.x) * _e4347)) + (vec3<f32>(_e4858.y, _e4860.x, _e4860.y) * _e4348)) + (vec3<f32>(_e4862.x, _e4862.y, unpack2x16float(_e4836.y).x) * _e4352)) * _e4822);
                        let _e4925 = min((_e4334 + vec3<i32>(0i, 0i, 1i)), _e4353);
                        let _e4934 = (_e4304 + ((_e4925.x + (_e4330.x * (_e4925.y + (_e4330.y * _e4925.z)))) * 4i));
                        let _e4941 = ((((((vec3<f32>(_e4925) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4293) * _e4267) * 2f) - _e4267) - _e4266);
                        let _e4947 = (dot((_e4941 * inverseSqrt(max(dot(_e4941, _e4941), 0.0000000001f))), _e4308) + 1f);
                        let _e4954 = (_e4934 + 3i);
                        let _e4958 = global_3.member[_e4954][1u];
                        let _e4963 = (((_e4382 * _e4336.z) * ((0.25f * (_e4947 * _e4947)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4958).y > 0.5f)));
                        let _e4966 = global_3.member[_e4934];
                        let _e4970 = global_3.member[(_e4934 + 1i)];
                        let _e4974 = global_3.member[(_e4934 + 2i)];
                        let _e4977 = global_3.member[_e4954];
                        let _e4979 = unpack2x16float(_e4966.x);
                        let _e4981 = unpack2x16float(_e4966.y);
                        let _e4983 = unpack2x16float(_e4966.z);
                        let _e4985 = unpack2x16float(_e4966.w);
                        let _e4987 = unpack2x16float(_e4970.x);
                        let _e4989 = unpack2x16float(_e4970.y);
                        let _e4991 = unpack2x16float(_e4970.z);
                        let _e4993 = unpack2x16float(_e4970.w);
                        let _e4995 = unpack2x16float(_e4974.x);
                        let _e4997 = unpack2x16float(_e4974.y);
                        let _e4999 = unpack2x16float(_e4974.z);
                        let _e5001 = unpack2x16float(_e4974.w);
                        let _e5003 = unpack2x16float(_e4977.x);
                        let _e5059 = ((((((((((vec3<f32>(_e4979.x, _e4979.y, _e4981.x) * 0.282095f) + (vec3<f32>(_e4981.y, _e4983.x, _e4983.y) * _e4337)) + (vec3<f32>(_e4985.x, _e4985.y, _e4987.x) * _e4338)) + (vec3<f32>(_e4987.y, _e4989.x, _e4989.y) * _e4339)) + (vec3<f32>(_e4991.x, _e4991.y, _e4993.x) * _e4341)) + (vec3<f32>(_e4993.y, _e4995.x, _e4995.y) * _e4343)) + (vec3<f32>(_e4997.x, _e4997.y, _e4999.x) * _e4347)) + (vec3<f32>(_e4999.y, _e5001.x, _e5001.y) * _e4348)) + (vec3<f32>(_e5003.x, _e5003.y, unpack2x16float(_e4977.y).x) * _e4352)) * _e4963);
                        let _e5066 = min((_e4334 + vec3<i32>(1i, 0i, 1i)), _e4353);
                        let _e5075 = (_e4304 + ((_e5066.x + (_e4330.x * (_e5066.y + (_e4330.y * _e5066.z)))) * 4i));
                        let _e5082 = ((((((vec3<f32>(_e5066) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4293) * _e4267) * 2f) - _e4267) - _e4266);
                        let _e5088 = (dot((_e5082 * inverseSqrt(max(dot(_e5082, _e5082), 0.0000000001f))), _e4308) + 1f);
                        let _e5094 = (_e5075 + 3i);
                        let _e5098 = global_3.member[_e5094][1u];
                        let _e5103 = (((_e4524 * _e4336.z) * ((0.25f * (_e5088 * _e5088)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5098).y > 0.5f)));
                        let _e5106 = global_3.member[_e5075];
                        let _e5110 = global_3.member[(_e5075 + 1i)];
                        let _e5114 = global_3.member[(_e5075 + 2i)];
                        let _e5117 = global_3.member[_e5094];
                        let _e5119 = unpack2x16float(_e5106.x);
                        let _e5121 = unpack2x16float(_e5106.y);
                        let _e5123 = unpack2x16float(_e5106.z);
                        let _e5125 = unpack2x16float(_e5106.w);
                        let _e5127 = unpack2x16float(_e5110.x);
                        let _e5129 = unpack2x16float(_e5110.y);
                        let _e5131 = unpack2x16float(_e5110.z);
                        let _e5133 = unpack2x16float(_e5110.w);
                        let _e5135 = unpack2x16float(_e5114.x);
                        let _e5137 = unpack2x16float(_e5114.y);
                        let _e5139 = unpack2x16float(_e5114.z);
                        let _e5141 = unpack2x16float(_e5114.w);
                        let _e5143 = unpack2x16float(_e5117.x);
                        let _e5199 = ((((((((((vec3<f32>(_e5119.x, _e5119.y, _e5121.x) * 0.282095f) + (vec3<f32>(_e5121.y, _e5123.x, _e5123.y) * _e4337)) + (vec3<f32>(_e5125.x, _e5125.y, _e5127.x) * _e4338)) + (vec3<f32>(_e5127.y, _e5129.x, _e5129.y) * _e4339)) + (vec3<f32>(_e5131.x, _e5131.y, _e5133.x) * _e4341)) + (vec3<f32>(_e5133.y, _e5135.x, _e5135.y) * _e4343)) + (vec3<f32>(_e5137.x, _e5137.y, _e5139.x) * _e4347)) + (vec3<f32>(_e5139.y, _e5141.x, _e5141.y) * _e4348)) + (vec3<f32>(_e5143.x, _e5143.y, unpack2x16float(_e5117.y).x) * _e4352)) * _e5103);
                        let _e5206 = min((_e4334 + vec3<i32>(0i, 1i, 1i)), _e4353);
                        let _e5215 = (_e4304 + ((_e5206.x + (_e4330.x * (_e5206.y + (_e4330.y * _e5206.z)))) * 4i));
                        let _e5222 = ((((((vec3<f32>(_e5206) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4293) * _e4267) * 2f) - _e4267) - _e4266);
                        let _e5228 = (dot((_e5222 * inverseSqrt(max(dot(_e5222, _e5222), 0.0000000001f))), _e4308) + 1f);
                        let _e5234 = (_e5215 + 3i);
                        let _e5238 = global_3.member[_e5234][1u];
                        let _e5243 = (((_e4666 * _e4336.z) * ((0.25f * (_e5228 * _e5228)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5238).y > 0.5f)));
                        let _e5246 = global_3.member[_e5215];
                        let _e5250 = global_3.member[(_e5215 + 1i)];
                        let _e5254 = global_3.member[(_e5215 + 2i)];
                        let _e5257 = global_3.member[_e5234];
                        let _e5259 = unpack2x16float(_e5246.x);
                        let _e5261 = unpack2x16float(_e5246.y);
                        let _e5263 = unpack2x16float(_e5246.z);
                        let _e5265 = unpack2x16float(_e5246.w);
                        let _e5267 = unpack2x16float(_e5250.x);
                        let _e5269 = unpack2x16float(_e5250.y);
                        let _e5271 = unpack2x16float(_e5250.z);
                        let _e5273 = unpack2x16float(_e5250.w);
                        let _e5275 = unpack2x16float(_e5254.x);
                        let _e5277 = unpack2x16float(_e5254.y);
                        let _e5279 = unpack2x16float(_e5254.z);
                        let _e5281 = unpack2x16float(_e5254.w);
                        let _e5283 = unpack2x16float(_e5257.x);
                        let _e5339 = ((((((((((vec3<f32>(_e5259.x, _e5259.y, _e5261.x) * 0.282095f) + (vec3<f32>(_e5261.y, _e5263.x, _e5263.y) * _e4337)) + (vec3<f32>(_e5265.x, _e5265.y, _e5267.x) * _e4338)) + (vec3<f32>(_e5267.y, _e5269.x, _e5269.y) * _e4339)) + (vec3<f32>(_e5271.x, _e5271.y, _e5273.x) * _e4341)) + (vec3<f32>(_e5273.y, _e5275.x, _e5275.y) * _e4343)) + (vec3<f32>(_e5277.x, _e5277.y, _e5279.x) * _e4347)) + (vec3<f32>(_e5279.y, _e5281.x, _e5281.y) * _e4348)) + (vec3<f32>(_e5283.x, _e5283.y, unpack2x16float(_e5257.y).x) * _e4352)) * _e5243);
                        let _e5346 = min((_e4334 + vec3<i32>(1i, 1i, 1i)), _e4353);
                        let _e5355 = (_e4304 + ((_e5346.x + (_e4330.x * (_e5346.y + (_e4330.y * _e5346.z)))) * 4i));
                        let _e5362 = ((((((vec3<f32>(_e5346) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4293) * _e4267) * 2f) - _e4267) - _e4266);
                        let _e5368 = (dot((_e5362 * inverseSqrt(max(dot(_e5362, _e5362), 0.0000000001f))), _e4308) + 1f);
                        let _e5374 = (_e5355 + 3i);
                        let _e5378 = global_3.member[_e5374][1u];
                        let _e5383 = (((_e4807 * _e4336.z) * ((0.25f * (_e5368 * _e5368)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5378).y > 0.5f)));
                        let _e5386 = global_3.member[_e5355];
                        let _e5390 = global_3.member[(_e5355 + 1i)];
                        let _e5394 = global_3.member[(_e5355 + 2i)];
                        let _e5397 = global_3.member[_e5374];
                        let _e5399 = unpack2x16float(_e5386.x);
                        let _e5401 = unpack2x16float(_e5386.y);
                        let _e5403 = unpack2x16float(_e5386.z);
                        let _e5405 = unpack2x16float(_e5386.w);
                        let _e5407 = unpack2x16float(_e5390.x);
                        let _e5409 = unpack2x16float(_e5390.y);
                        let _e5411 = unpack2x16float(_e5390.z);
                        let _e5413 = unpack2x16float(_e5390.w);
                        let _e5415 = unpack2x16float(_e5394.x);
                        let _e5417 = unpack2x16float(_e5394.y);
                        let _e5419 = unpack2x16float(_e5394.z);
                        let _e5421 = unpack2x16float(_e5394.w);
                        let _e5423 = unpack2x16float(_e5397.x);
                        let _e5479 = ((((((((((vec3<f32>(_e5399.x, _e5399.y, _e5401.x) * 0.282095f) + (vec3<f32>(_e5401.y, _e5403.x, _e5403.y) * _e4337)) + (vec3<f32>(_e5405.x, _e5405.y, _e5407.x) * _e4338)) + (vec3<f32>(_e5407.y, _e5409.x, _e5409.y) * _e4339)) + (vec3<f32>(_e5411.x, _e5411.y, _e5413.x) * _e4341)) + (vec3<f32>(_e5413.y, _e5415.x, _e5415.y) * _e4343)) + (vec3<f32>(_e5417.x, _e5417.y, _e5419.x) * _e4347)) + (vec3<f32>(_e5419.y, _e5421.x, _e5421.y) * _e4348)) + (vec3<f32>(_e5423.x, _e5423.y, unpack2x16float(_e5397.y).x) * _e4352)) * _e5383);
                        let _e5484 = (((((((vec4<f32>(_e4494.x, _e4494.y, _e4494.z, _e4398) + vec4<f32>(_e4635.x, _e4635.y, _e4635.z, _e4539)) + vec4<f32>(_e4777.x, _e4777.y, _e4777.z, _e4681)) + vec4<f32>(_e4918.x, _e4918.y, _e4918.z, _e4822)) + vec4<f32>(_e5059.x, _e5059.y, _e5059.z, _e4963)) + vec4<f32>(_e5199.x, _e5199.y, _e5199.z, _e5103)) + vec4<f32>(_e5339.x, _e5339.y, _e5339.z, _e5243)) + vec4<f32>(_e5479.x, _e5479.y, _e5479.z, _e5383));
                        phi_24140_ = _e4229;
                        if (_e5484.w > 0.00001f) {
                            phi_24140_ = mix(_e4229, ((max(_e5484.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5484.w)) * _e4298.z), vec3(_e4286));
                        }
                        let _e5496 = phi_24140_;
                        phi_24139_ = _e5496;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5498 = phi_24139_;
                        phi_23347_ = _e5498;
                        phi_23346_ = (_e4231 + 1i);
                    }
                }
                let _e8394 = local_62;
                phi_23348_ = _e8394;
            } else {
                phi_23348_ = _e4080;
            }
            let _e5501 = phi_23348_;
            phi_23576_ = _e4204;
            if (_e4219 > 0.5f) {
                if _e3847 {
                    let _e5504 = reflect(-(_e1225), _e3774);
                    let _e5506 = global.member_29;
                    let _e5525 = vec2<f32>(((atan2(((_e5506.z * _e5504.x) - (_e5506.w * _e5504.z)), -(((_e5506.w * _e5504.x) + (_e5506.z * _e5504.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5504.y, -1f, 1f)) * 0.31830987f));
                    let _e5526 = (_e3751 * 5f);
                    let _e5528 = min(i32(_e5526), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5530 = local_9[_e5528];
                    let _e5534 = ((_e5525 * vec2<f32>(_e5530.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5535 = floor(_e5534);
                    let _e5536 = (_e5534 - _e5535);
                    let _e5538 = i32(_e5535.x);
                    let _e5540 = i32(_e5535.y);
                    phi_23371_ = _e5538;
                    if (_e5538 < 0i) {
                        phi_23371_ = (_e5538 + _e5530.z);
                    }
                    let _e5545 = phi_23371_;
                    phi_23372_ = _e5545;
                    if (_e5545 >= _e5530.z) {
                        phi_23372_ = (_e5545 - _e5530.z);
                    }
                    let _e5550 = phi_23372_;
                    let _e5551 = (_e5550 + 1i);
                    let _e5553 = select(_e5551, 0i, (_e5551 == _e5530.z));
                    let _e5557 = min((_e5540 + 1i), (_e5530.w - 1i));
                    let _e5558 = max(_e5540, 0i);
                    let _e5559 = _e5530.xy;
                    let _e5562 = textureLoad(global_4, (_e5559 + vec2<i32>(_e5550, _e5558)), 0i);
                    let _e5566 = textureLoad(global_4, (_e5559 + vec2<i32>(_e5553, _e5558)), 0i);
                    let _e5570 = textureLoad(global_4, (_e5559 + vec2<i32>(_e5550, _e5557)), 0i);
                    let _e5574 = textureLoad(global_4, (_e5559 + vec2<i32>(_e5553, _e5557)), 0i);
                    let _e5577 = vec3(_e5536.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5585 = local_10[(_e5528 + 1i)];
                    let _e5589 = ((_e5525 * vec2<f32>(_e5585.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5590 = floor(_e5589);
                    let _e5591 = (_e5589 - _e5590);
                    let _e5593 = i32(_e5590.x);
                    let _e5595 = i32(_e5590.y);
                    phi_23378_ = _e5593;
                    if (_e5593 < 0i) {
                        phi_23378_ = (_e5593 + _e5585.z);
                    }
                    let _e5600 = phi_23378_;
                    phi_23379_ = _e5600;
                    if (_e5600 >= _e5585.z) {
                        phi_23379_ = (_e5600 - _e5585.z);
                    }
                    let _e5605 = phi_23379_;
                    let _e5606 = (_e5605 + 1i);
                    let _e5608 = select(_e5606, 0i, (_e5606 == _e5585.z));
                    let _e5612 = min((_e5595 + 1i), (_e5585.w - 1i));
                    let _e5613 = max(_e5595, 0i);
                    let _e5614 = _e5585.xy;
                    let _e5617 = textureLoad(global_4, (_e5614 + vec2<i32>(_e5605, _e5613)), 0i);
                    let _e5621 = textureLoad(global_4, (_e5614 + vec2<i32>(_e5608, _e5613)), 0i);
                    let _e5625 = textureLoad(global_4, (_e5614 + vec2<i32>(_e5605, _e5612)), 0i);
                    let _e5629 = textureLoad(global_4, (_e5614 + vec2<i32>(_e5608, _e5612)), 0i);
                    let _e5632 = vec3(_e5591.x);
                    let _e5644 = global.member_29[1u];
                    phi_23385_ = (mix(mix(mix(_e5562.xyz, _e5566.xyz, _e5577), mix(_e5570.xyz, _e5574.xyz, _e5577), vec3(_e5536.y)), mix(mix(_e5617.xyz, _e5621.xyz, _e5632), mix(_e5625.xyz, _e5629.xyz, _e5632), vec3(_e5591.y)), vec3((_e5526 - f32(_e5528)))) * _e5644);
                } else {
                    let _e5649 = global.member_9;
                    let _e5652 = global.member_8;
                    let _e5661 = global.member_8[3u];
                    phi_23385_ = mix((mix(_e5649.xyz, _e5652.xyz, vec3(((reflect(-(_e1225), _e3774).y * 0.5f) + 0.5f))) * _e5661), _e4080, vec3(_e3751));
                }
                let _e5666 = phi_23385_;
                let _e5668 = reflect(-(_e1225), _e3774);
                phi_23467_ = vec3<f32>(0f, 0f, 0f);
                phi_23401_ = 0f;
                phi_23400_ = 0i;
                loop {
                    let _e5671 = phi_23467_;
                    let _e5673 = phi_23401_;
                    let _e5675 = phi_23400_;
                    local_48 = _e5673;
                    local_49 = _e5671;
                    if (_e5675 < i32(_e4219)) {
                        if (_e5673 > 0.999f) {
                            break;
                        }
                        let _e5678 = (_e5675 * 8i);
                        let _e5681 = global_3.member[_e5678];
                        let _e5682 = bitcast<vec4<f32>>(_e5681);
                        let _e5686 = global_3.member[(_e5678 + 1i)];
                        let _e5687 = bitcast<vec4<f32>>(_e5686);
                        let _e5691 = global_3.member[(_e5678 + 2i)];
                        let _e5692 = bitcast<vec4<f32>>(_e5691);
                        let _e5693 = _e5682.xyz;
                        let _e5697 = _e5687.xyz;
                        let _e5701 = _e5692.xyz;
                        let _e5705 = vec3<f32>((dot(_e5693, _e1223) + _e5682.w), (dot(_e5697, _e1223) + _e5687.w), (dot(_e5701, _e1223) + _e5692.w));
                        let _e5709 = global_3.member[(_e5678 + 3i)];
                        let _e5710 = bitcast<vec4<f32>>(_e5709);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5715 = (_e5710.xyz - abs(_e5705));
                                let _e5720 = min(_e5715.x, min(_e5715.y, _e5715.z));
                                if (_e5720 <= 0f) {
                                    phi_23402_ = 0f;
                                    break;
                                }
                                if (_e5710.w <= 0f) {
                                    phi_23402_ = 1f;
                                    break;
                                }
                                let _e5724 = min((_e5720 / _e5710.w), 1f);
                                phi_23402_ = ((_e5724 * _e5724) * (3f - (2f * _e5724)));
                                break;
                            }
                        }
                        let _e5730 = phi_23402_;
                        if (_e5730 <= 0f) {
                            phi_24154_ = _e5671;
                            phi_24153_ = _e5673;
                            continue;
                        }
                        let _e5735 = global_3.member[(_e5678 + 4i)];
                        let _e5736 = bitcast<vec4<f32>>(_e5735);
                        let _e5740 = global_3.member[(_e5678 + 5i)];
                        let _e5741 = bitcast<vec4<f32>>(_e5740);
                        let _e5745 = vec3<f32>(dot(_e5693, _e5668), dot(_e5697, _e5668), dot(_e5701, _e5668));
                        if (_e5736.w > 0.5f) {
                            let _e5748 = _e5736.xyz;
                            let _e5750 = -(_e5748);
                            let _e5751 = clamp(_e5705, _e5750, _e5748);
                            let _e5755 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e5745));
                            let _e5759 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e5750, _e5748, step(vec3<f32>(0f, 0f, 0f), _e5745)) - _e5751) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e5745, _e5755)), _e5755);
                            let _e5768 = ((_e5751 + (_e5745 * max(min(_e5759.x, min(_e5759.y, _e5759.z)), 0f))) - _e5741.xyz);
                            if (dot(_e5768, _e5768) > 0.000000000001f) {
                                phi_23403_ = normalize(_e5768);
                            } else {
                                phi_23403_ = _e5745;
                            }
                            let _e5773 = phi_23403_;
                            phi_23404_ = _e5773;
                        } else {
                            phi_23404_ = _e5745;
                        }
                        let _e5775 = phi_23404_;
                        let _e5780 = global_3.member[(_e5678 + 6i)][0u];
                        let _e5781 = bitcast<i32>(_e5780);
                        let _e5792 = vec2<f32>(((atan2(_e5775.x, -(_e5775.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e5775.y, -1f, 1f)) * 0.31830987f));
                        let _e5793 = (_e3751 * 5f);
                        let _e5795 = min(i32(_e5793), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5797 = local_8[_e5795];
                        let _e5799 = (_e5781 + _e5797.x);
                        let _e5803 = ((_e5792 * vec2<f32>(_e5797.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5804 = floor(_e5803);
                        let _e5805 = (_e5803 - _e5804);
                        let _e5807 = i32(_e5804.x);
                        let _e5809 = i32(_e5804.y);
                        phi_23405_ = _e5807;
                        if (_e5807 < 0i) {
                            phi_23405_ = (_e5807 + _e5797.y);
                        }
                        let _e5814 = phi_23405_;
                        phi_23406_ = _e5814;
                        if (_e5814 >= _e5797.y) {
                            phi_23406_ = (_e5814 - _e5797.y);
                        }
                        let _e5819 = phi_23406_;
                        let _e5820 = (_e5819 + 1i);
                        let _e5822 = select(_e5820, 0i, (_e5820 == _e5797.y));
                        let _e5829 = (_e5799 + (max(_e5809, 0i) * _e5797.y));
                        let _e5830 = (_e5829 + _e5819);
                        let _e5835 = global_3.member[(_e5830 >> bitcast<u32>(1i))];
                        if ((_e5830 & 1i) == 0i) {
                            phi_23412_ = _e5835.xy;
                        } else {
                            phi_23412_ = _e5835.zw;
                        }
                        let _e5841 = phi_23412_;
                        let _e5843 = unpack2x16float(_e5841.x);
                        let _e5850 = (_e5829 + _e5822);
                        let _e5855 = global_3.member[(_e5850 >> bitcast<u32>(1i))];
                        if ((_e5850 & 1i) == 0i) {
                            phi_23414_ = _e5855.xy;
                        } else {
                            phi_23414_ = _e5855.zw;
                        }
                        let _e5861 = phi_23414_;
                        let _e5863 = unpack2x16float(_e5861.x);
                        let _e5871 = (_e5799 + (min((_e5809 + 1i), (_e5797.z - 1i)) * _e5797.y));
                        let _e5872 = (_e5871 + _e5819);
                        let _e5877 = global_3.member[(_e5872 >> bitcast<u32>(1i))];
                        if ((_e5872 & 1i) == 0i) {
                            phi_23417_ = _e5877.xy;
                        } else {
                            phi_23417_ = _e5877.zw;
                        }
                        let _e5883 = phi_23417_;
                        let _e5885 = unpack2x16float(_e5883.x);
                        let _e5892 = (_e5871 + _e5822);
                        let _e5897 = global_3.member[(_e5892 >> bitcast<u32>(1i))];
                        if ((_e5892 & 1i) == 0i) {
                            phi_23418_ = _e5897.xy;
                        } else {
                            phi_23418_ = _e5897.zw;
                        }
                        let _e5903 = phi_23418_;
                        let _e5905 = unpack2x16float(_e5903.x);
                        let _e5913 = vec3(_e5805.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5921 = local_7[(_e5795 + 1i)];
                        let _e5923 = (_e5781 + _e5921.x);
                        let _e5927 = ((_e5792 * vec2<f32>(_e5921.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5928 = floor(_e5927);
                        let _e5929 = (_e5927 - _e5928);
                        let _e5931 = i32(_e5928.x);
                        let _e5933 = i32(_e5928.y);
                        phi_23419_ = _e5931;
                        if (_e5931 < 0i) {
                            phi_23419_ = (_e5931 + _e5921.y);
                        }
                        let _e5938 = phi_23419_;
                        phi_23420_ = _e5938;
                        if (_e5938 >= _e5921.y) {
                            phi_23420_ = (_e5938 - _e5921.y);
                        }
                        let _e5943 = phi_23420_;
                        let _e5944 = (_e5943 + 1i);
                        let _e5946 = select(_e5944, 0i, (_e5944 == _e5921.y));
                        let _e5953 = (_e5923 + (max(_e5933, 0i) * _e5921.y));
                        let _e5954 = (_e5953 + _e5943);
                        let _e5959 = global_3.member[(_e5954 >> bitcast<u32>(1i))];
                        if ((_e5954 & 1i) == 0i) {
                            phi_23426_ = _e5959.xy;
                        } else {
                            phi_23426_ = _e5959.zw;
                        }
                        let _e5965 = phi_23426_;
                        let _e5967 = unpack2x16float(_e5965.x);
                        let _e5974 = (_e5953 + _e5946);
                        let _e5979 = global_3.member[(_e5974 >> bitcast<u32>(1i))];
                        if ((_e5974 & 1i) == 0i) {
                            phi_23428_ = _e5979.xy;
                        } else {
                            phi_23428_ = _e5979.zw;
                        }
                        let _e5985 = phi_23428_;
                        let _e5987 = unpack2x16float(_e5985.x);
                        let _e5995 = (_e5923 + (min((_e5933 + 1i), (_e5921.z - 1i)) * _e5921.y));
                        let _e5996 = (_e5995 + _e5943);
                        let _e6001 = global_3.member[(_e5996 >> bitcast<u32>(1i))];
                        if ((_e5996 & 1i) == 0i) {
                            phi_23431_ = _e6001.xy;
                        } else {
                            phi_23431_ = _e6001.zw;
                        }
                        let _e6007 = phi_23431_;
                        let _e6009 = unpack2x16float(_e6007.x);
                        let _e6016 = (_e5995 + _e5946);
                        let _e6021 = global_3.member[(_e6016 >> bitcast<u32>(1i))];
                        if ((_e6016 & 1i) == 0i) {
                            phi_23432_ = _e6021.xy;
                        } else {
                            phi_23432_ = _e6021.zw;
                        }
                        let _e6027 = phi_23432_;
                        let _e6029 = unpack2x16float(_e6027.x);
                        let _e6037 = vec3(_e5929.x);
                        let _e6050 = (_e5730 * (1f - _e5673));
                        phi_24154_ = (_e5671 + ((mix(mix(mix(vec3<f32>(_e5843.x, _e5843.y, unpack2x16float(_e5841.y).x), vec3<f32>(_e5863.x, _e5863.y, unpack2x16float(_e5861.y).x), _e5913), mix(vec3<f32>(_e5885.x, _e5885.y, unpack2x16float(_e5883.y).x), vec3<f32>(_e5905.x, _e5905.y, unpack2x16float(_e5903.y).x), _e5913), vec3(_e5805.y)), mix(mix(vec3<f32>(_e5967.x, _e5967.y, unpack2x16float(_e5965.y).x), vec3<f32>(_e5987.x, _e5987.y, unpack2x16float(_e5985.y).x), _e6037), mix(vec3<f32>(_e6009.x, _e6009.y, unpack2x16float(_e6007.y).x), vec3<f32>(_e6029.x, _e6029.y, unpack2x16float(_e6027.y).x), _e6037), vec3(_e5929.y)), vec3((_e5793 - f32(_e5795)))) * _e5741.w) * _e6050));
                        phi_24153_ = (_e5673 + _e6050);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6055 = phi_24154_;
                        let _e6057 = phi_24153_;
                        phi_23467_ = _e6055;
                        phi_23401_ = _e6057;
                        phi_23400_ = (_e5675 + 1i);
                    }
                }
                let _e6060 = local_48;
                let _e6064 = local_49;
                let _e6065 = (_e6064 + (_e5666 * (1f - _e6060)));
                phi_4864_ = _e1659;
                if _e1659 {
                    let _e6068 = global.member_33[2u];
                    phi_4864_ = (_e6068 > 0.5f);
                }
                let _e6071 = phi_4864_;
                phi_23577_ = _e6065;
                if _e6071 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6074 = global.member_31;
                            let _e6075 = _e6074.xyz;
                            let _e6078 = global.member_33[0u];
                            let _e6083 = global.member_31[3u];
                            let _e6092 = global.member_32[1u];
                            let _e6098 = global.member_32[0u];
                            let _e6101 = (((_e6098 * (1f - smoothstep((_e6078 * 0.5f), _e6078, abs((dot(_e6075, _e1223) - _e6083))))) * smoothstep(0.5f, 0.9f, dot(_e1230, _e6075))) * (1f - smoothstep((_e6092 * 0.5f), _e6092, _e3751)));
                            if (_e6101 <= 0f) {
                                phi_23543_ = _e6065;
                                break;
                            }
                            let _e6108 = global.member_32[3u];
                            let _e6110 = (_e1223 + ((_e1215 - (_e6075 * dot(_e1215, _e6075))) * _e6108));
                            let _e6112 = global.member_30;
                            let _e6117 = (_e6112 * vec4<f32>(_e6110.x, _e6110.y, _e6110.z, 1f));
                            let _e6129 = global.member_32[2u];
                            phi_23542_ = 0f;
                            phi_23541_ = vec3<f32>(0f, 0f, 0f);
                            phi_23540_ = 0i;
                            loop {
                                let _e6132 = phi_23542_;
                                let _e6134 = phi_23541_;
                                let _e6136 = phi_23540_;
                                local_50 = _e6134;
                                local_51 = _e6132;
                                if (_e6136 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6138 = f32(_e6136);
                                    let _e6143 = (_e6138 * 2.3999631f);
                                    let _e6147 = global.member_33[1u];
                                    let _e6152 = ((((vec2<f32>(_e6117.x, -(_e6117.y)) / vec2(_e6117.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6143) * _e6147), sin(_e6143)) * (sqrt(((_e6138 + 0.5f) * 0.083333336f)) * (_e6129 * _e3751))));
                                    let _e6154 = min(_e6152, (vec2<f32>(1f, 1f) - _e6152));
                                    let _e6158 = smoothstep(0f, 0.04f, min(_e6154.x, _e6154.y));
                                    let _e6160 = textureSampleLevel(global_23, global_5, clamp(_e6152, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6161 = _e6160.xyz;
                                    phi_23542_ = (_e6132 + (_e6160.w * _e6158));
                                    phi_23541_ = (_e6134 + ((_e6161 / (vec3<f32>(1f, 1f, 1f) - min(_e6161, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6158));
                                    phi_23540_ = (_e6136 + 1i);
                                }
                            }
                            let _e6172 = local_50;
                            let _e6175 = local_51;
                            phi_23543_ = mix(_e6065, ((_e6172 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6065 * (1f - (_e6175 * 0.083333336f)))), vec3(_e6101));
                            break;
                        }
                    }
                    let _e6183 = phi_23543_;
                    phi_23577_ = _e6183;
                }
                let _e6185 = phi_23577_;
                phi_23576_ = _e6185;
            }
            let _e6187 = phi_23576_;
            phi_23813_ = (_e4216 + (((_e4211 * (_e5501 - _e4080)) + (_e4209 * (_e6187 - _e4204))) * _e1705));
        }
        let _e6196 = phi_23813_;
        let _e6199 = global.member_13[3u];
        phi_23883_ = _e6196;
        if (_e6199 > 0.5f) {
            let _e6202 = global.member_11;
            let _e6207 = global.member_11[3u];
            let _e6209 = global_20;
            let _e6212 = global.member_12;
            let _e6217 = global.member_13;
            let _e6220 = clamp(floor((_e6209.xy * _e6212.xy)), vec2<f32>(0f, 0f), (_e6217.xy - vec2<f32>(1f, 1f)));
            let _e6225 = global.member_12[2u];
            let _e6229 = global.member_12[3u];
            let _e6234 = global.member_13[2u];
            let _e6239 = global.member_13[1u];
            let _e6245 = global.member_13[0u];
            let _e6249 = u32(((((clamp(floor(((log2(max((dot(_e6202.xyz, _e1223) + _e6207), 0.000001f)) * _e6225) + _e6229)), 0f, (_e6234 - 1f)) * _e6239) + _e6220.y) * _e6245) + _e6220.x));
            let _e6256 = global_21.member[(_e6249 >> bitcast<u32>(2i))][(_e6249 & 3u)];
            let _e6257 = (_e6256 & 65535u);
            phi_23812_ = _e6196;
            phi_23678_ = _e6257;
            loop {
                let _e6261 = phi_23812_;
                let _e6263 = phi_23678_;
                local_66 = _e6261;
                if (_e6263 < (_e6257 + (_e6256 >> bitcast<u32>(16i)))) {
                    let _e6266 = (_e6263 / 3u);
                    let _e6273 = global_22.member[(_e6266 >> bitcast<u32>(2i))][(_e6266 & 3u)];
                    let _e6279 = ((_e6273 >> bitcast<u32>(((_e6263 - (_e6266 * 3u)) * 10u))) & 1023u);
                    let _e6282 = global_16.member[_e6279];
                    let _e6284 = (_e6282.xyz - _e1223);
                    let _e6285 = dot(_e6284, _e6284);
                    let _e6287 = (_e6285 * _e6282.w);
                    let _e6290 = clamp((1f - (_e6287 * _e6287)), 0f, 1f);
                    let _e6293 = (_e6284 * inverseSqrt(max(_e6285, 0.00000001f)));
                    let _e6296 = global_18.member[_e6279];
                    let _e6299 = global_19.member[_e6279];
                    let _e6307 = clamp(((dot(-(_e6293), _e6299.xyz) * _e6296.w) + _e6299.w), 0f, 1f);
                    let _e6314 = (_e6296.xyz * ((((_e6290 * _e6290) * _e6307) * _e6307) / max(_e6285, 0.0001f)));
                    phi_23810_ = _e6314;
                    if _e1233 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6318 = global.member_21[2u];
                                let _e6319 = u32(_e6318);
                                if (_e6279 < _e6319) {
                                    let _e6323 = global.member_26[_e6279];
                                    let _e6326 = global.member_15[_e6279];
                                    let _e6335 = (_e6323.z * max((_e6326 * vec4<f32>(_e1223.x, _e1223.y, _e1223.z, 1f)).w, 0f));
                                    let _e6338 = global.member_25[0u];
                                    let _e6344 = global.member_25[1u];
                                    let _e6347 = ((_e1223 + (_e1230 * (_e6335 * _e6338))) + (_e6293 * (_e6335 * _e6344)));
                                    let _e6352 = (_e6326 * vec4<f32>(_e6347.x, _e6347.y, _e6347.z, 1f));
                                    if (_e6352.w <= 0f) {
                                        phi_23705_ = 1f;
                                        break;
                                    }
                                    let _e6357 = (_e6352.xyz / vec3(_e6352.w));
                                    let _e6359 = (_e6357.x < 0f);
                                    phi_16901_ = _e6359;
                                    if !(_e6359) {
                                        phi_16901_ = (_e6357.x > 1f);
                                    }
                                    let _e6363 = phi_16901_;
                                    phi_16908_ = _e6363;
                                    if !(_e6363) {
                                        phi_16908_ = (_e6357.y < 0f);
                                    }
                                    let _e6368 = phi_16908_;
                                    phi_16915_ = _e6368;
                                    if !(_e6368) {
                                        phi_16915_ = (_e6357.y > 1f);
                                    }
                                    let _e6373 = phi_16915_;
                                    phi_16922_ = _e6373;
                                    if !(_e6373) {
                                        phi_16922_ = (_e6357.z > 1f);
                                    }
                                    let _e6378 = phi_16922_;
                                    if _e6378 {
                                        phi_23705_ = 1f;
                                        break;
                                    }
                                    let _e6381 = _e6323.xy;
                                    let _e6383 = global.member_23;
                                    let _e6384 = _e6383.zw;
                                    let _e6386 = global.member_22;
                                    let _e6387 = _e6386.xy;
                                    let _e6388 = (_e6387 * 0.5f);
                                    let _e6390 = (_e6381 + (_e6357.xy * _e6384));
                                    let _e6391 = (_e6381 + _e6388);
                                    let _e6393 = ((_e6381 + _e6384) - _e6388);
                                    let _e6398 = vec4<f32>(_e6391.x, _e6391.y, _e6393.x, _e6393.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6402 = global.member_22[2u];
                                            let _e6403 = i32(_e6402);
                                            if (_e6403 <= 0i) {
                                                let _e6407 = clamp(_e6390, _e6398.xy, _e6398.zw);
                                                let _e6412 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6407.x, _e6407.y, _e6357.z).xy, _e6357.z);
                                                phi_23704_ = _e6412;
                                                break;
                                            }
                                            let _e6414 = ((_e6390 / _e6387) + vec2<f32>(0.5f, 0.5f));
                                            let _e6415 = floor(_e6414);
                                            let _e6416 = (_e6414 - _e6415);
                                            let _e6418 = (_e6403 == 1i);
                                            if _e6418 {
                                                let _e6419 = (_e6416 * 2f);
                                                local_3[0i] = (vec2<f32>(3f, 3f) - _e6419);
                                                local_3[1i] = (vec2<f32>(1f, 1f) + _e6419);
                                                let _e6425 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(2f, 2f) - _e6416) / _e6425) - vec2<f32>(1f, 1f));
                                                let _e6429 = local_3[1i];
                                                local_4[1i] = ((_e6416 / _e6429) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e6433 = (_e6416 * 3f);
                                                local_3[0i] = (vec2<f32>(4f, 4f) - _e6433);
                                                local_3[1i] = vec2<f32>(7f, 7f);
                                                local_3[2i] = (vec2<f32>(1f, 1f) + _e6433);
                                                let _e6441 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6416 * 2f)) / _e6441) - vec2<f32>(2f, 2f));
                                                let _e6446 = local_3[1i];
                                                local_4[1i] = ((vec2<f32>(3f, 3f) + _e6416) / _e6446);
                                                let _e6449 = local_3[2i];
                                                local_4[2i] = ((_e6416 / _e6449) + vec2<f32>(2f, 2f));
                                            }
                                            let _e6454 = select(3i, 2i, _e6418);
                                            phi_23697_ = 0f;
                                            phi_23694_ = 0i;
                                            loop {
                                                let _e6456 = phi_23697_;
                                                let _e6458 = phi_23694_;
                                                local_52 = _e6456;
                                                if (_e6458 < _e6454) {
                                                    phi_23703_ = _e6456;
                                                    phi_23700_ = 0i;
                                                    loop {
                                                        let _e6461 = phi_23703_;
                                                        let _e6463 = phi_23700_;
                                                        local_64 = _e6461;
                                                        if (_e6463 < _e6454) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6467 = local_4[_e6463][0u];
                                                            let _e6470 = local_4[_e6458][1u];
                                                            let _e6476 = clamp((_e6387 * ((_e6415 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6467, _e6470))), _e6398.xy, _e6398.zw);
                                                            let _e6479 = local_3[_e6463][0u];
                                                            let _e6482 = local_3[_e6458][1u];
                                                            let _e6488 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6476.x, _e6476.y, _e6357.z).xy, _e6357.z);
                                                            phi_23703_ = (_e6461 + ((_e6479 * _e6482) * _e6488));
                                                            phi_23700_ = (_e6463 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8442 = local_64;
                                                    phi_23697_ = _e8442;
                                                    phi_23694_ = (_e6458 + 1i);
                                                }
                                            }
                                            let _e6494 = local_52;
                                            phi_23704_ = (_e6494 * select(0.0069444445f, 0.0625f, _e6418));
                                            break;
                                        }
                                    }
                                    let _e6497 = phi_23704_;
                                    phi_23705_ = _e6497;
                                    break;
                                }
                                let _e6498 = (_e6279 - _e6319);
                                let _e6501 = global.member_21[3u];
                                if (_e6498 >= u32(_e6501)) {
                                    phi_23705_ = 1f;
                                    break;
                                }
                                let _e6506 = global.member_27[_e6498];
                                let _e6509 = global.member_28[_e6498];
                                let _e6511 = _e6506.xyz;
                                let _e6514 = (_e6506.w * length((_e1223 - _e6511)));
                                let _e6517 = global.member_25[0u];
                                let _e6523 = global.member_25[1u];
                                let _e6527 = (((_e1223 + (_e1230 * (_e6514 * _e6517))) + (_e6293 * (_e6514 * _e6523))) - _e6511);
                                let _e6528 = abs(_e6527);
                                let _e6531 = (_e6528.x >= _e6528.y);
                                phi_16992_ = _e6531;
                                if _e6531 {
                                    phi_16992_ = (_e6528.x >= _e6528.z);
                                }
                                let _e6535 = phi_16992_;
                                if _e6535 {
                                    phi_23681_ = select(1i, 0i, (_e6527.x > 0f));
                                    phi_23679_ = _e6528.x;
                                } else {
                                    let _e6540 = (_e6528.y >= _e6528.z);
                                    if _e6540 {
                                        phi_23682_ = select(3i, 2i, (_e6527.y > 0f));
                                    } else {
                                        phi_23682_ = select(5i, 4i, (_e6527.z > 0f));
                                    }
                                    let _e6548 = phi_23682_;
                                    phi_23681_ = _e6548;
                                    phi_23679_ = select(_e6528.z, _e6528.y, _e6540);
                                }
                                let _e6551 = phi_23681_;
                                let _e6553 = phi_23679_;
                                if (_e6553 <= 0f) {
                                    phi_23705_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e6556 = local_5[_e6551];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e6559 = local_6[_e6551];
                                let _e6564 = global.member_24[2u];
                                let _e6567 = (vec2<f32>(dot(_e6527, _e6556), dot(_e6527, _e6559)) / vec2((_e6553 * _e6564)));
                                let _e6571 = (_e6509.z + (_e6509.w / _e6553));
                                if (_e6571 > 1f) {
                                    phi_23705_ = 1f;
                                    break;
                                }
                                let _e6586 = global.member_24;
                                let _e6587 = _e6586.xy;
                                let _e6589 = (_e6509.xy + (vec2<f32>(f32((_e6551 - (i32(floor((f32(_e6551) / f32(3i)))) * 3i))), f32((_e6551 / 3i))) * _e6587));
                                let _e6598 = global.member_22;
                                let _e6599 = _e6598.xy;
                                let _e6600 = (_e6599 * 0.5f);
                                let _e6602 = (_e6589 + (vec2<f32>((0.5f + (0.5f * _e6567.x)), (0.5f - (0.5f * _e6567.y))) * _e6587));
                                let _e6603 = (_e6589 + _e6600);
                                let _e6605 = ((_e6589 + _e6587) - _e6600);
                                let _e6610 = vec4<f32>(_e6603.x, _e6603.y, _e6605.x, _e6605.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e6614 = global.member_22[2u];
                                        let _e6615 = i32(_e6614);
                                        if (_e6615 <= 0i) {
                                            let _e6619 = clamp(_e6602, _e6610.xy, _e6610.zw);
                                            let _e6624 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6619.x, _e6619.y, _e6571).xy, _e6571);
                                            phi_23693_ = _e6624;
                                            break;
                                        }
                                        let _e6626 = ((_e6602 / _e6599) + vec2<f32>(0.5f, 0.5f));
                                        let _e6627 = floor(_e6626);
                                        let _e6628 = (_e6626 - _e6627);
                                        let _e6630 = (_e6615 == 1i);
                                        if _e6630 {
                                            let _e6631 = (_e6628 * 2f);
                                            local_1[0i] = (vec2<f32>(3f, 3f) - _e6631);
                                            local_1[1i] = (vec2<f32>(1f, 1f) + _e6631);
                                            let _e6637 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(2f, 2f) - _e6628) / _e6637) - vec2<f32>(1f, 1f));
                                            let _e6641 = local_1[1i];
                                            local_2[1i] = ((_e6628 / _e6641) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e6645 = (_e6628 * 3f);
                                            local_1[0i] = (vec2<f32>(4f, 4f) - _e6645);
                                            local_1[1i] = vec2<f32>(7f, 7f);
                                            local_1[2i] = (vec2<f32>(1f, 1f) + _e6645);
                                            let _e6653 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(3f, 3f) - (_e6628 * 2f)) / _e6653) - vec2<f32>(2f, 2f));
                                            let _e6658 = local_1[1i];
                                            local_2[1i] = ((vec2<f32>(3f, 3f) + _e6628) / _e6658);
                                            let _e6661 = local_1[2i];
                                            local_2[2i] = ((_e6628 / _e6661) + vec2<f32>(2f, 2f));
                                        }
                                        let _e6666 = select(3i, 2i, _e6630);
                                        phi_23686_ = 0f;
                                        phi_23683_ = 0i;
                                        loop {
                                            let _e6668 = phi_23686_;
                                            let _e6670 = phi_23683_;
                                            local_53 = _e6668;
                                            if (_e6670 < _e6666) {
                                                phi_23692_ = _e6668;
                                                phi_23689_ = 0i;
                                                loop {
                                                    let _e6673 = phi_23692_;
                                                    let _e6675 = phi_23689_;
                                                    local_65 = _e6673;
                                                    if (_e6675 < _e6666) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6679 = local_2[_e6675][0u];
                                                        let _e6682 = local_2[_e6670][1u];
                                                        let _e6688 = clamp((_e6599 * ((_e6627 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6679, _e6682))), _e6610.xy, _e6610.zw);
                                                        let _e6691 = local_1[_e6675][0u];
                                                        let _e6694 = local_1[_e6670][1u];
                                                        let _e6700 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6688.x, _e6688.y, _e6571).xy, _e6571);
                                                        phi_23692_ = (_e6673 + ((_e6691 * _e6694) * _e6700));
                                                        phi_23689_ = (_e6675 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8454 = local_65;
                                                phi_23686_ = _e8454;
                                                phi_23683_ = (_e6670 + 1i);
                                            }
                                        }
                                        let _e6706 = local_53;
                                        phi_23693_ = (_e6706 * select(0.0069444445f, 0.0625f, _e6630));
                                        break;
                                    }
                                }
                                let _e6709 = phi_23693_;
                                phi_23705_ = _e6709;
                                break;
                            }
                        }
                        let _e6711 = phi_23705_;
                        phi_23810_ = (_e6314 * _e6711);
                    }
                    let _e6714 = phi_23810_;
                    let _e6716 = normalize((_e6293 + _e1225));
                    let _e6718 = clamp(dot(_e1215, _e6293), 0f, 1f);
                    let _e6720 = clamp(dot(_e1215, _e6716), 0f, 1f);
                    let _e6726 = (_e3756 + (_e3793 * pow((1f - clamp(dot(_e1225, _e6716), 0f, 1f)), 5f)));
                    let _e6729 = (((_e6720 * _e6720) * _e3798) + 1f);
                    local_63 = (_e6261 + (((((vec3<f32>(1f, 1f, 1f) - _e6726) * _e3754) + ((_e6726 * ((_e3796 / ((3.1415927f * _e6729) * _e6729)) * (0.5f / max(((_e6718 * _e3808) + (_e3788 * sqrt((((_e6718 * _e6718) * _e3805) + _e3796)))), 0.00001f)))) * 3.1415927f)) * _e6718) * _e6714));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8434 = local_63;
                    phi_23812_ = _e8434;
                    phi_23678_ = (_e6263 + bitcast<u32>(1i));
                }
            }
            let _e8464 = local_66;
            phi_23883_ = _e8464;
        }
        let _e6754 = phi_23883_;
        phi_23879_ = _e6754;
    }
    let _e6756 = phi_23879_;
    let _e6759 = global_8.member_1[1u];
    let _e6763 = global_8.member_5;
    let _e6765 = textureSample(global_32, global_5, _e291);
    let _e6768 = global_29;
    let _e6773 = global_31[2u];
    let _e6777 = -(length(_e1224));
    let _e6780 = global.member_7[3u];
    let _e6786 = global.member_9[3u];
    phi_23965_ = (1f - exp((_e6777 * _e6780)));
    if (_e6786 != 0f) {
        let _e6790 = (_e6786 * (_e1223 - _e1222).y);
        if (abs(_e6790) < 0.0001f) {
            phi_23962_ = (1f - (0.5f * _e6790));
        } else {
            phi_23962_ = ((1f - exp(min(-(_e6790), 60f))) / _e6790);
        }
        let _e6801 = phi_23962_;
        let _e6805 = global.member_6[1u];
        let _e6808 = global.member_6[3u];
        phi_23965_ = (1f - exp(((_e6777 * (_e6780 * exp(min((-(_e6786) * (_e6805 - _e6808)), 30f)))) * _e6801)));
    }
    let _e6819 = phi_23965_;
    let _e6821 = global.member_7;
    let _e6827 = global.member_34[2u];
    phi_24012_ = mix((mix(_e6756, _e1648, vec3(_e6759)) + (((_e6763.xyz * _e6765.xyz) * (vec3<f32>(1f, 1f, 1f) + _e6768.yzw)) * _e6773)), _e6821.xyz, vec3(_e6819));
    if (_e6827 > 0.5f) {
        let _e6831 = global.member_29[0u];
        if (_e6831 > 0.5f) {
            let _e6834 = global.member_29;
            let _e6841 = ((_e6834.z * _e1215.x) - (_e6834.w * _e1215.z));
            let _e6845 = ((_e6834.w * _e1215.x) + (_e6834.z * _e1215.z));
            let _e6849 = (1.092548f * _e6841);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1215.y), (0.488603f * _e6845), (0.488603f * _e6841), (_e6849 * _e1215.y), ((1.092548f * _e1215.y) * _e6845), (0.315392f * (((3f * _e6845) * _e6845) - 1f)), (_e6849 * _e6845), (0.546274f * ((_e6841 * _e6841) - (_e1215.y * _e1215.y))));
            phi_23975_ = vec3<f32>(0f, 0f, 0f);
            phi_23974_ = 0i;
            loop {
                let _e6864 = phi_23975_;
                let _e6866 = phi_23974_;
                local_54 = _e6864;
                if (_e6866 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e6870 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e6866, 0i)), 0i);
                    let _e6873 = local[_e6866];
                    phi_23975_ = (_e6864 + (_e6870.xyz * _e6873));
                    phi_23974_ = (_e6866 + 1i);
                }
            }
            let _e6878 = local_54;
            let _e6882 = global.member_29[1u];
            phi_23976_ = (max(_e6878, vec3<f32>(0f, 0f, 0f)) * _e6882);
        } else {
            let _e6885 = global.member_9;
            let _e6888 = global.member_8;
            let _e6897 = global.member_8[3u];
            phi_23976_ = (mix(_e6885.xyz, _e6888.xyz, vec3(((_e1215.y * 0.5f) + 0.5f))) * _e6897);
        }
        let _e6900 = phi_23976_;
        let _e6903 = global.member_34[1u];
        phi_23981_ = _e6900;
        if (_e6903 > 0.5f) {
            let _e6908 = global.member_34[0u];
            phi_23980_ = _e6900;
            phi_23979_ = 0i;
            loop {
                let _e6911 = phi_23980_;
                let _e6913 = phi_23979_;
                local_67 = _e6911;
                if (_e6913 < i32(_e6903)) {
                    let _e6916 = (8i * (i32(_e6908) + _e6913));
                    let _e6920 = global_3.member[(_e6916 + 3i)];
                    let _e6921 = bitcast<vec4<f32>>(_e6920);
                    let _e6924 = global_3.member[_e6916];
                    let _e6925 = bitcast<vec4<f32>>(_e6924);
                    let _e6929 = global_3.member[(_e6916 + 1i)];
                    let _e6930 = bitcast<vec4<f32>>(_e6929);
                    let _e6934 = global_3.member[(_e6916 + 2i)];
                    let _e6935 = bitcast<vec4<f32>>(_e6934);
                    let _e6936 = _e6925.xyz;
                    let _e6940 = _e6930.xyz;
                    let _e6944 = _e6935.xyz;
                    let _e6948 = vec3<f32>((dot(_e6936, _e1223) + _e6925.w), (dot(_e6940, _e1223) + _e6930.w), (dot(_e6944, _e1223) + _e6935.w));
                    let _e6949 = _e6921.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6953 = (_e6949 - abs(_e6948));
                            let _e6958 = min(_e6953.x, min(_e6953.y, _e6953.z));
                            if (_e6958 <= 0f) {
                                phi_24015_ = 0f;
                                break;
                            }
                            if (_e6921.w <= 0f) {
                                phi_24015_ = 1f;
                                break;
                            }
                            let _e6962 = min((_e6958 / _e6921.w), 1f);
                            phi_24015_ = ((_e6962 * _e6962) * (3f - (2f * _e6962)));
                            break;
                        }
                    }
                    let _e6968 = phi_24015_;
                    if (_e6968 <= 0f) {
                        phi_24183_ = _e6911;
                        continue;
                    }
                    let _e6973 = global_3.member[(_e6916 + 4i)];
                    let _e6975 = bitcast<vec4<f32>>(_e6973).xyz;
                    let _e6979 = global_3.member[(_e6916 + 5i)];
                    let _e6980 = bitcast<vec4<f32>>(_e6979);
                    let _e6985 = global_3.member[(_e6916 + 6i)][0u];
                    let _e6986 = bitcast<i32>(_e6985);
                    let _e6987 = dot(_e6936, _e1215);
                    let _e6988 = dot(_e6940, _e1215);
                    let _e6989 = dot(_e6944, _e1215);
                    let _e6990 = vec3<f32>(_e6987, _e6988, _e6989);
                    let _e6996 = ((_e1223 + (_e1215 * _e6980.x)) + (_e1225 * _e6980.y));
                    let _e7011 = clamp(((((vec3<f32>((dot(_e6936, _e6996) + _e6925.w), (dot(_e6940, _e6996) + _e6930.w), (dot(_e6944, _e6996) + _e6935.w)) + _e6949) / max((_e6949 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6975) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6975 - vec3<f32>(1f, 1f, 1f)));
                    let _e7012 = vec3<i32>(_e6975);
                    let _e7016 = min(vec3<i32>(_e7011), max((_e7012 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7018 = (_e7011 - vec3<f32>(_e7016));
                    let _e7019 = (0.488603f * _e6988);
                    let _e7020 = (0.488603f * _e6989);
                    let _e7021 = (0.488603f * _e6987);
                    let _e7022 = (1.092548f * _e6987);
                    let _e7023 = (_e7022 * _e6988);
                    let _e7025 = ((1.092548f * _e6988) * _e6989);
                    let _e7029 = (0.315392f * (((3f * _e6989) * _e6989) - 1f));
                    let _e7030 = (_e7022 * _e6989);
                    let _e7034 = (0.546274f * ((_e6987 * _e6987) - (_e6988 * _e6988)));
                    let _e7035 = (_e7012 - vec3<i32>(1i, 1i, 1i));
                    let _e7036 = min(_e7016, _e7035);
                    let _e7047 = (_e6986 + ((_e7036.x + (_e7012.x * (_e7036.y + (_e7012.y * _e7036.z)))) * 4i));
                    let _e7048 = (vec3<f32>(1f, 1f, 1f) - _e7018);
                    let _e7055 = ((((((vec3<f32>(_e7036) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6975) * _e6949) * 2f) - _e6949) - _e6948);
                    let _e7061 = (dot((_e7055 * inverseSqrt(max(dot(_e7055, _e7055), 0.0000000001f))), _e6990) + 1f);
                    let _e7064 = (_e7048.x * _e7048.y);
                    let _e7071 = (_e7047 + 3i);
                    let _e7075 = global_3.member[_e7071][1u];
                    let _e7080 = (((_e7064 * _e7048.z) * ((0.25f * (_e7061 * _e7061)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7075).y > 0.5f)));
                    let _e7083 = global_3.member[_e7047];
                    let _e7087 = global_3.member[(_e7047 + 1i)];
                    let _e7091 = global_3.member[(_e7047 + 2i)];
                    let _e7094 = global_3.member[_e7071];
                    let _e7096 = unpack2x16float(_e7083.x);
                    let _e7098 = unpack2x16float(_e7083.y);
                    let _e7100 = unpack2x16float(_e7083.z);
                    let _e7102 = unpack2x16float(_e7083.w);
                    let _e7104 = unpack2x16float(_e7087.x);
                    let _e7106 = unpack2x16float(_e7087.y);
                    let _e7108 = unpack2x16float(_e7087.z);
                    let _e7110 = unpack2x16float(_e7087.w);
                    let _e7112 = unpack2x16float(_e7091.x);
                    let _e7114 = unpack2x16float(_e7091.y);
                    let _e7116 = unpack2x16float(_e7091.z);
                    let _e7118 = unpack2x16float(_e7091.w);
                    let _e7120 = unpack2x16float(_e7094.x);
                    let _e7176 = ((((((((((vec3<f32>(_e7096.x, _e7096.y, _e7098.x) * 0.282095f) + (vec3<f32>(_e7098.y, _e7100.x, _e7100.y) * _e7019)) + (vec3<f32>(_e7102.x, _e7102.y, _e7104.x) * _e7020)) + (vec3<f32>(_e7104.y, _e7106.x, _e7106.y) * _e7021)) + (vec3<f32>(_e7108.x, _e7108.y, _e7110.x) * _e7023)) + (vec3<f32>(_e7110.y, _e7112.x, _e7112.y) * _e7025)) + (vec3<f32>(_e7114.x, _e7114.y, _e7116.x) * _e7029)) + (vec3<f32>(_e7116.y, _e7118.x, _e7118.y) * _e7030)) + (vec3<f32>(_e7120.x, _e7120.y, unpack2x16float(_e7094.y).x) * _e7034)) * _e7080);
                    let _e7182 = min((_e7016 + vec3<i32>(1i, 0i, 0i)), _e7035);
                    let _e7191 = (_e6986 + ((_e7182.x + (_e7012.x * (_e7182.y + (_e7012.y * _e7182.z)))) * 4i));
                    let _e7198 = ((((((vec3<f32>(_e7182) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6975) * _e6949) * 2f) - _e6949) - _e6948);
                    let _e7204 = (dot((_e7198 * inverseSqrt(max(dot(_e7198, _e7198), 0.0000000001f))), _e6990) + 1f);
                    let _e7206 = (_e7018.x * _e7048.y);
                    let _e7212 = (_e7191 + 3i);
                    let _e7216 = global_3.member[_e7212][1u];
                    let _e7221 = (((_e7206 * _e7048.z) * ((0.25f * (_e7204 * _e7204)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7216).y > 0.5f)));
                    let _e7224 = global_3.member[_e7191];
                    let _e7228 = global_3.member[(_e7191 + 1i)];
                    let _e7232 = global_3.member[(_e7191 + 2i)];
                    let _e7235 = global_3.member[_e7212];
                    let _e7237 = unpack2x16float(_e7224.x);
                    let _e7239 = unpack2x16float(_e7224.y);
                    let _e7241 = unpack2x16float(_e7224.z);
                    let _e7243 = unpack2x16float(_e7224.w);
                    let _e7245 = unpack2x16float(_e7228.x);
                    let _e7247 = unpack2x16float(_e7228.y);
                    let _e7249 = unpack2x16float(_e7228.z);
                    let _e7251 = unpack2x16float(_e7228.w);
                    let _e7253 = unpack2x16float(_e7232.x);
                    let _e7255 = unpack2x16float(_e7232.y);
                    let _e7257 = unpack2x16float(_e7232.z);
                    let _e7259 = unpack2x16float(_e7232.w);
                    let _e7261 = unpack2x16float(_e7235.x);
                    let _e7317 = ((((((((((vec3<f32>(_e7237.x, _e7237.y, _e7239.x) * 0.282095f) + (vec3<f32>(_e7239.y, _e7241.x, _e7241.y) * _e7019)) + (vec3<f32>(_e7243.x, _e7243.y, _e7245.x) * _e7020)) + (vec3<f32>(_e7245.y, _e7247.x, _e7247.y) * _e7021)) + (vec3<f32>(_e7249.x, _e7249.y, _e7251.x) * _e7023)) + (vec3<f32>(_e7251.y, _e7253.x, _e7253.y) * _e7025)) + (vec3<f32>(_e7255.x, _e7255.y, _e7257.x) * _e7029)) + (vec3<f32>(_e7257.y, _e7259.x, _e7259.y) * _e7030)) + (vec3<f32>(_e7261.x, _e7261.y, unpack2x16float(_e7235.y).x) * _e7034)) * _e7221);
                    let _e7324 = min((_e7016 + vec3<i32>(0i, 1i, 0i)), _e7035);
                    let _e7333 = (_e6986 + ((_e7324.x + (_e7012.x * (_e7324.y + (_e7012.y * _e7324.z)))) * 4i));
                    let _e7340 = ((((((vec3<f32>(_e7324) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6975) * _e6949) * 2f) - _e6949) - _e6948);
                    let _e7346 = (dot((_e7340 * inverseSqrt(max(dot(_e7340, _e7340), 0.0000000001f))), _e6990) + 1f);
                    let _e7348 = (_e7048.x * _e7018.y);
                    let _e7354 = (_e7333 + 3i);
                    let _e7358 = global_3.member[_e7354][1u];
                    let _e7363 = (((_e7348 * _e7048.z) * ((0.25f * (_e7346 * _e7346)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7358).y > 0.5f)));
                    let _e7366 = global_3.member[_e7333];
                    let _e7370 = global_3.member[(_e7333 + 1i)];
                    let _e7374 = global_3.member[(_e7333 + 2i)];
                    let _e7377 = global_3.member[_e7354];
                    let _e7379 = unpack2x16float(_e7366.x);
                    let _e7381 = unpack2x16float(_e7366.y);
                    let _e7383 = unpack2x16float(_e7366.z);
                    let _e7385 = unpack2x16float(_e7366.w);
                    let _e7387 = unpack2x16float(_e7370.x);
                    let _e7389 = unpack2x16float(_e7370.y);
                    let _e7391 = unpack2x16float(_e7370.z);
                    let _e7393 = unpack2x16float(_e7370.w);
                    let _e7395 = unpack2x16float(_e7374.x);
                    let _e7397 = unpack2x16float(_e7374.y);
                    let _e7399 = unpack2x16float(_e7374.z);
                    let _e7401 = unpack2x16float(_e7374.w);
                    let _e7403 = unpack2x16float(_e7377.x);
                    let _e7459 = ((((((((((vec3<f32>(_e7379.x, _e7379.y, _e7381.x) * 0.282095f) + (vec3<f32>(_e7381.y, _e7383.x, _e7383.y) * _e7019)) + (vec3<f32>(_e7385.x, _e7385.y, _e7387.x) * _e7020)) + (vec3<f32>(_e7387.y, _e7389.x, _e7389.y) * _e7021)) + (vec3<f32>(_e7391.x, _e7391.y, _e7393.x) * _e7023)) + (vec3<f32>(_e7393.y, _e7395.x, _e7395.y) * _e7025)) + (vec3<f32>(_e7397.x, _e7397.y, _e7399.x) * _e7029)) + (vec3<f32>(_e7399.y, _e7401.x, _e7401.y) * _e7030)) + (vec3<f32>(_e7403.x, _e7403.y, unpack2x16float(_e7377.y).x) * _e7034)) * _e7363);
                    let _e7466 = min((_e7016 + vec3<i32>(1i, 1i, 0i)), _e7035);
                    let _e7475 = (_e6986 + ((_e7466.x + (_e7012.x * (_e7466.y + (_e7012.y * _e7466.z)))) * 4i));
                    let _e7482 = ((((((vec3<f32>(_e7466) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6975) * _e6949) * 2f) - _e6949) - _e6948);
                    let _e7488 = (dot((_e7482 * inverseSqrt(max(dot(_e7482, _e7482), 0.0000000001f))), _e6990) + 1f);
                    let _e7489 = (_e7018.x * _e7018.y);
                    let _e7495 = (_e7475 + 3i);
                    let _e7499 = global_3.member[_e7495][1u];
                    let _e7504 = (((_e7489 * _e7048.z) * ((0.25f * (_e7488 * _e7488)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7499).y > 0.5f)));
                    let _e7507 = global_3.member[_e7475];
                    let _e7511 = global_3.member[(_e7475 + 1i)];
                    let _e7515 = global_3.member[(_e7475 + 2i)];
                    let _e7518 = global_3.member[_e7495];
                    let _e7520 = unpack2x16float(_e7507.x);
                    let _e7522 = unpack2x16float(_e7507.y);
                    let _e7524 = unpack2x16float(_e7507.z);
                    let _e7526 = unpack2x16float(_e7507.w);
                    let _e7528 = unpack2x16float(_e7511.x);
                    let _e7530 = unpack2x16float(_e7511.y);
                    let _e7532 = unpack2x16float(_e7511.z);
                    let _e7534 = unpack2x16float(_e7511.w);
                    let _e7536 = unpack2x16float(_e7515.x);
                    let _e7538 = unpack2x16float(_e7515.y);
                    let _e7540 = unpack2x16float(_e7515.z);
                    let _e7542 = unpack2x16float(_e7515.w);
                    let _e7544 = unpack2x16float(_e7518.x);
                    let _e7600 = ((((((((((vec3<f32>(_e7520.x, _e7520.y, _e7522.x) * 0.282095f) + (vec3<f32>(_e7522.y, _e7524.x, _e7524.y) * _e7019)) + (vec3<f32>(_e7526.x, _e7526.y, _e7528.x) * _e7020)) + (vec3<f32>(_e7528.y, _e7530.x, _e7530.y) * _e7021)) + (vec3<f32>(_e7532.x, _e7532.y, _e7534.x) * _e7023)) + (vec3<f32>(_e7534.y, _e7536.x, _e7536.y) * _e7025)) + (vec3<f32>(_e7538.x, _e7538.y, _e7540.x) * _e7029)) + (vec3<f32>(_e7540.y, _e7542.x, _e7542.y) * _e7030)) + (vec3<f32>(_e7544.x, _e7544.y, unpack2x16float(_e7518.y).x) * _e7034)) * _e7504);
                    let _e7607 = min((_e7016 + vec3<i32>(0i, 0i, 1i)), _e7035);
                    let _e7616 = (_e6986 + ((_e7607.x + (_e7012.x * (_e7607.y + (_e7012.y * _e7607.z)))) * 4i));
                    let _e7623 = ((((((vec3<f32>(_e7607) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6975) * _e6949) * 2f) - _e6949) - _e6948);
                    let _e7629 = (dot((_e7623 * inverseSqrt(max(dot(_e7623, _e7623), 0.0000000001f))), _e6990) + 1f);
                    let _e7636 = (_e7616 + 3i);
                    let _e7640 = global_3.member[_e7636][1u];
                    let _e7645 = (((_e7064 * _e7018.z) * ((0.25f * (_e7629 * _e7629)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7640).y > 0.5f)));
                    let _e7648 = global_3.member[_e7616];
                    let _e7652 = global_3.member[(_e7616 + 1i)];
                    let _e7656 = global_3.member[(_e7616 + 2i)];
                    let _e7659 = global_3.member[_e7636];
                    let _e7661 = unpack2x16float(_e7648.x);
                    let _e7663 = unpack2x16float(_e7648.y);
                    let _e7665 = unpack2x16float(_e7648.z);
                    let _e7667 = unpack2x16float(_e7648.w);
                    let _e7669 = unpack2x16float(_e7652.x);
                    let _e7671 = unpack2x16float(_e7652.y);
                    let _e7673 = unpack2x16float(_e7652.z);
                    let _e7675 = unpack2x16float(_e7652.w);
                    let _e7677 = unpack2x16float(_e7656.x);
                    let _e7679 = unpack2x16float(_e7656.y);
                    let _e7681 = unpack2x16float(_e7656.z);
                    let _e7683 = unpack2x16float(_e7656.w);
                    let _e7685 = unpack2x16float(_e7659.x);
                    let _e7741 = ((((((((((vec3<f32>(_e7661.x, _e7661.y, _e7663.x) * 0.282095f) + (vec3<f32>(_e7663.y, _e7665.x, _e7665.y) * _e7019)) + (vec3<f32>(_e7667.x, _e7667.y, _e7669.x) * _e7020)) + (vec3<f32>(_e7669.y, _e7671.x, _e7671.y) * _e7021)) + (vec3<f32>(_e7673.x, _e7673.y, _e7675.x) * _e7023)) + (vec3<f32>(_e7675.y, _e7677.x, _e7677.y) * _e7025)) + (vec3<f32>(_e7679.x, _e7679.y, _e7681.x) * _e7029)) + (vec3<f32>(_e7681.y, _e7683.x, _e7683.y) * _e7030)) + (vec3<f32>(_e7685.x, _e7685.y, unpack2x16float(_e7659.y).x) * _e7034)) * _e7645);
                    let _e7748 = min((_e7016 + vec3<i32>(1i, 0i, 1i)), _e7035);
                    let _e7757 = (_e6986 + ((_e7748.x + (_e7012.x * (_e7748.y + (_e7012.y * _e7748.z)))) * 4i));
                    let _e7764 = ((((((vec3<f32>(_e7748) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6975) * _e6949) * 2f) - _e6949) - _e6948);
                    let _e7770 = (dot((_e7764 * inverseSqrt(max(dot(_e7764, _e7764), 0.0000000001f))), _e6990) + 1f);
                    let _e7776 = (_e7757 + 3i);
                    let _e7780 = global_3.member[_e7776][1u];
                    let _e7785 = (((_e7206 * _e7018.z) * ((0.25f * (_e7770 * _e7770)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7780).y > 0.5f)));
                    let _e7788 = global_3.member[_e7757];
                    let _e7792 = global_3.member[(_e7757 + 1i)];
                    let _e7796 = global_3.member[(_e7757 + 2i)];
                    let _e7799 = global_3.member[_e7776];
                    let _e7801 = unpack2x16float(_e7788.x);
                    let _e7803 = unpack2x16float(_e7788.y);
                    let _e7805 = unpack2x16float(_e7788.z);
                    let _e7807 = unpack2x16float(_e7788.w);
                    let _e7809 = unpack2x16float(_e7792.x);
                    let _e7811 = unpack2x16float(_e7792.y);
                    let _e7813 = unpack2x16float(_e7792.z);
                    let _e7815 = unpack2x16float(_e7792.w);
                    let _e7817 = unpack2x16float(_e7796.x);
                    let _e7819 = unpack2x16float(_e7796.y);
                    let _e7821 = unpack2x16float(_e7796.z);
                    let _e7823 = unpack2x16float(_e7796.w);
                    let _e7825 = unpack2x16float(_e7799.x);
                    let _e7881 = ((((((((((vec3<f32>(_e7801.x, _e7801.y, _e7803.x) * 0.282095f) + (vec3<f32>(_e7803.y, _e7805.x, _e7805.y) * _e7019)) + (vec3<f32>(_e7807.x, _e7807.y, _e7809.x) * _e7020)) + (vec3<f32>(_e7809.y, _e7811.x, _e7811.y) * _e7021)) + (vec3<f32>(_e7813.x, _e7813.y, _e7815.x) * _e7023)) + (vec3<f32>(_e7815.y, _e7817.x, _e7817.y) * _e7025)) + (vec3<f32>(_e7819.x, _e7819.y, _e7821.x) * _e7029)) + (vec3<f32>(_e7821.y, _e7823.x, _e7823.y) * _e7030)) + (vec3<f32>(_e7825.x, _e7825.y, unpack2x16float(_e7799.y).x) * _e7034)) * _e7785);
                    let _e7888 = min((_e7016 + vec3<i32>(0i, 1i, 1i)), _e7035);
                    let _e7897 = (_e6986 + ((_e7888.x + (_e7012.x * (_e7888.y + (_e7012.y * _e7888.z)))) * 4i));
                    let _e7904 = ((((((vec3<f32>(_e7888) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6975) * _e6949) * 2f) - _e6949) - _e6948);
                    let _e7910 = (dot((_e7904 * inverseSqrt(max(dot(_e7904, _e7904), 0.0000000001f))), _e6990) + 1f);
                    let _e7916 = (_e7897 + 3i);
                    let _e7920 = global_3.member[_e7916][1u];
                    let _e7925 = (((_e7348 * _e7018.z) * ((0.25f * (_e7910 * _e7910)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7920).y > 0.5f)));
                    let _e7928 = global_3.member[_e7897];
                    let _e7932 = global_3.member[(_e7897 + 1i)];
                    let _e7936 = global_3.member[(_e7897 + 2i)];
                    let _e7939 = global_3.member[_e7916];
                    let _e7941 = unpack2x16float(_e7928.x);
                    let _e7943 = unpack2x16float(_e7928.y);
                    let _e7945 = unpack2x16float(_e7928.z);
                    let _e7947 = unpack2x16float(_e7928.w);
                    let _e7949 = unpack2x16float(_e7932.x);
                    let _e7951 = unpack2x16float(_e7932.y);
                    let _e7953 = unpack2x16float(_e7932.z);
                    let _e7955 = unpack2x16float(_e7932.w);
                    let _e7957 = unpack2x16float(_e7936.x);
                    let _e7959 = unpack2x16float(_e7936.y);
                    let _e7961 = unpack2x16float(_e7936.z);
                    let _e7963 = unpack2x16float(_e7936.w);
                    let _e7965 = unpack2x16float(_e7939.x);
                    let _e8021 = ((((((((((vec3<f32>(_e7941.x, _e7941.y, _e7943.x) * 0.282095f) + (vec3<f32>(_e7943.y, _e7945.x, _e7945.y) * _e7019)) + (vec3<f32>(_e7947.x, _e7947.y, _e7949.x) * _e7020)) + (vec3<f32>(_e7949.y, _e7951.x, _e7951.y) * _e7021)) + (vec3<f32>(_e7953.x, _e7953.y, _e7955.x) * _e7023)) + (vec3<f32>(_e7955.y, _e7957.x, _e7957.y) * _e7025)) + (vec3<f32>(_e7959.x, _e7959.y, _e7961.x) * _e7029)) + (vec3<f32>(_e7961.y, _e7963.x, _e7963.y) * _e7030)) + (vec3<f32>(_e7965.x, _e7965.y, unpack2x16float(_e7939.y).x) * _e7034)) * _e7925);
                    let _e8028 = min((_e7016 + vec3<i32>(1i, 1i, 1i)), _e7035);
                    let _e8037 = (_e6986 + ((_e8028.x + (_e7012.x * (_e8028.y + (_e7012.y * _e8028.z)))) * 4i));
                    let _e8044 = ((((((vec3<f32>(_e8028) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6975) * _e6949) * 2f) - _e6949) - _e6948);
                    let _e8050 = (dot((_e8044 * inverseSqrt(max(dot(_e8044, _e8044), 0.0000000001f))), _e6990) + 1f);
                    let _e8056 = (_e8037 + 3i);
                    let _e8060 = global_3.member[_e8056][1u];
                    let _e8065 = (((_e7489 * _e7018.z) * ((0.25f * (_e8050 * _e8050)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8060).y > 0.5f)));
                    let _e8068 = global_3.member[_e8037];
                    let _e8072 = global_3.member[(_e8037 + 1i)];
                    let _e8076 = global_3.member[(_e8037 + 2i)];
                    let _e8079 = global_3.member[_e8056];
                    let _e8081 = unpack2x16float(_e8068.x);
                    let _e8083 = unpack2x16float(_e8068.y);
                    let _e8085 = unpack2x16float(_e8068.z);
                    let _e8087 = unpack2x16float(_e8068.w);
                    let _e8089 = unpack2x16float(_e8072.x);
                    let _e8091 = unpack2x16float(_e8072.y);
                    let _e8093 = unpack2x16float(_e8072.z);
                    let _e8095 = unpack2x16float(_e8072.w);
                    let _e8097 = unpack2x16float(_e8076.x);
                    let _e8099 = unpack2x16float(_e8076.y);
                    let _e8101 = unpack2x16float(_e8076.z);
                    let _e8103 = unpack2x16float(_e8076.w);
                    let _e8105 = unpack2x16float(_e8079.x);
                    let _e8161 = ((((((((((vec3<f32>(_e8081.x, _e8081.y, _e8083.x) * 0.282095f) + (vec3<f32>(_e8083.y, _e8085.x, _e8085.y) * _e7019)) + (vec3<f32>(_e8087.x, _e8087.y, _e8089.x) * _e7020)) + (vec3<f32>(_e8089.y, _e8091.x, _e8091.y) * _e7021)) + (vec3<f32>(_e8093.x, _e8093.y, _e8095.x) * _e7023)) + (vec3<f32>(_e8095.y, _e8097.x, _e8097.y) * _e7025)) + (vec3<f32>(_e8099.x, _e8099.y, _e8101.x) * _e7029)) + (vec3<f32>(_e8101.y, _e8103.x, _e8103.y) * _e7030)) + (vec3<f32>(_e8105.x, _e8105.y, unpack2x16float(_e8079.y).x) * _e7034)) * _e8065);
                    let _e8166 = (((((((vec4<f32>(_e7176.x, _e7176.y, _e7176.z, _e7080) + vec4<f32>(_e7317.x, _e7317.y, _e7317.z, _e7221)) + vec4<f32>(_e7459.x, _e7459.y, _e7459.z, _e7363)) + vec4<f32>(_e7600.x, _e7600.y, _e7600.z, _e7504)) + vec4<f32>(_e7741.x, _e7741.y, _e7741.z, _e7645)) + vec4<f32>(_e7881.x, _e7881.y, _e7881.z, _e7785)) + vec4<f32>(_e8021.x, _e8021.y, _e8021.z, _e7925)) + vec4<f32>(_e8161.x, _e8161.y, _e8161.z, _e8065));
                    phi_24184_ = _e6911;
                    if (_e8166.w > 0.00001f) {
                        phi_24184_ = mix(_e6911, ((max(_e8166.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8166.w)) * _e6980.z), vec3(_e6968));
                    }
                    let _e8178 = phi_24184_;
                    phi_24183_ = _e8178;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8180 = phi_24183_;
                    phi_23980_ = _e8180;
                    phi_23979_ = (_e6913 + 1i);
                }
            }
            let _e8479 = local_67;
            phi_23981_ = _e8479;
        }
        let _e8183 = phi_23981_;
        phi_24012_ = (_e8183 * _e1705);
    }
    let _e8186 = phi_24012_;
    let _e8189 = global.member_33[3u];
    phi_24013_ = _e8186;
    if (_e8189 > 0.5f) {
        phi_24013_ = (_e8186 / (vec3<f32>(1f, 1f, 1f) + _e8186));
    }
    let _e8194 = phi_24013_;
    global_33 = vec4<f32>(_e8194.x, _e8194.y, _e8194.z, (((_e459 * _e462) * _e449.w) * _e470));
    let _e8199 = global_35;
    let _e8200 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8200.w <= 0f) {
                phi_24014_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_24014_ = (((_e8200.xy / vec2(_e8200.w)) - (_e8199.xy / vec2(_e8199.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8214 = phi_24014_;
    global_34 = _e8214;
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

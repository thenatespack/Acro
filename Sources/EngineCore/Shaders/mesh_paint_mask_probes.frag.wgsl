// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 4225fe7ff86df1e7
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
    var phi_22462_: vec2<f32>;
    var phi_22463_: vec2<f32>;
    var phi_22464_: vec2<f32>;
    var phi_22465_: vec2<f32>;
    var phi_22466_: vec2<f32>;
    var phi_22467_: vec2<f32>;
    var phi_22468_: vec2<f32>;
    var phi_22469_: vec2<f32>;
    var phi_22470_: vec2<f32>;
    var phi_22471_: vec4<f32>;
    var phi_22472_: vec4<f32>;
    var phi_22473_: vec4<f32>;
    var phi_22619_: vec4<f32>;
    var phi_22600_: vec2<f32>;
    var phi_22576_: vec4<f32>;
    var phi_22559_: vec2<f32>;
    var phi_22537_: vec4<f32>;
    var phi_22521_: vec2<f32>;
    var phi_22505_: vec3<f32>;
    var phi_22488_: vec3<f32>;
    var phi_22474_: vec4<f32>;
    var phi_22477_: vec3<f32>;
    var phi_22475_: f32;
    var local_28: vec3<f32>;
    var phi_23141_: vec2<f32>;
    var phi_23090_: f32;
    var phi_22731_: vec3<f32>;
    var phi_22547_: vec2<f32>;
    var phi_22548_: vec3<f32>;
    var phi_22592_: vec3<f32>;
    var phi_22585_: vec2<f32>;
    var phi_22586_: vec3<f32>;
    var phi_22635_: vec3<f32>;
    var phi_22628_: vec2<f32>;
    var phi_22629_: vec3<f32>;
    var phi_22636_: vec3<f32>;
    var phi_22480_: vec2<f32>;
    var phi_22481_: vec3<f32>;
    var phi_22642_: vec3<f32>;
    var phi_22641_: vec3<f32>;
    var phi_22640_: vec3<f32>;
    var phi_22637_: f32;
    var phi_4227_: bool;
    var phi_23200_: vec3<f32>;
    var phi_22643_: i32;
    var phi_6850_: bool;
    var local_29: i32;
    var local_30: i32;
    var local_31: i32;
    var phi_6963_: bool;
    var phi_6970_: bool;
    var phi_6977_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var phi_22648_: f32;
    var phi_22645_: i32;
    var phi_22654_: f32;
    var phi_22651_: i32;
    var local_35: f32;
    var phi_22655_: f32;
    var phi_22656_: f32;
    var local_36: i32;
    var local_37: i32;
    var local_38: i32;
    var phi_7250_: bool;
    var phi_7257_: bool;
    var phi_7264_: bool;
    var phi_22668_: f32;
    var phi_22665_: i32;
    var phi_22674_: f32;
    var phi_22671_: i32;
    var local_39: f32;
    var phi_22675_: f32;
    var phi_22676_: f32;
    var phi_22697_: f32;
    var phi_22694_: vec3<f32>;
    var phi_22696_: f32;
    var phi_22693_: vec3<f32>;
    var phi_22699_: vec3<f32>;
    var phi_22698_: f32;
    var phi_23242_: f32;
    var phi_23186_: vec3<f32>;
    var phi_22952_: vec4<f32>;
    var phi_23026_: vec4<f32>;
    var phi_23027_: vec4<f32>;
    var phi_23028_: vec4<f32>;
    var phi_23029_: f32;
    var phi_23340_: f32;
    var phi_23867_: vec3<f32>;
    var phi_23866_: i32;
    var local_40: vec3<f32>;
    var phi_23868_: vec3<f32>;
    var phi_23878_: vec3<f32>;
    var phi_23877_: i32;
    var local_41: vec3<f32>;
    var phi_23879_: vec3<f32>;
    var phi_23885_: vec3<f32>;
    var phi_23884_: i32;
    var phi_24290_: f32;
    var phi_24328_: vec3<f32>;
    var phi_24327_: vec3<f32>;
    var local_42: vec3<f32>;
    var phi_23895_: vec3<f32>;
    var phi_23896_: vec3<f32>;
    var phi_23892_: u32;
    var phi_10876_: bool;
    var phi_10883_: bool;
    var phi_10890_: bool;
    var phi_10897_: bool;
    var phi_24196_: f32;
    var phi_24193_: i32;
    var phi_24202_: f32;
    var phi_24199_: i32;
    var local_43: f32;
    var phi_24203_: f32;
    var phi_10967_: bool;
    var phi_24181_: i32;
    var phi_24180_: i32;
    var phi_24178_: f32;
    var phi_24185_: f32;
    var phi_24182_: i32;
    var phi_24191_: f32;
    var phi_24188_: i32;
    var local_44: f32;
    var phi_24192_: f32;
    var phi_24204_: f32;
    var phi_24255_: vec3<f32>;
    var phi_23894_: vec3<f32>;
    var phi_23059_: vec4<f32>;
    var phi_23073_: vec4<f32>;
    var phi_23074_: vec4<f32>;
    var phi_23075_: vec4<f32>;
    var phi_23191_: f32;
    var phi_23178_: f32;
    var phi_23228_: vec3<f32>;
    var phi_23227_: vec3<f32>;
    var phi_23232_: f32;
    var phi_23231_: f32;
    var phi_23354_: vec3<f32>;
    var phi_23258_: vec3<f32>;
    var phi_23257_: i32;
    var local_45: vec3<f32>;
    var phi_23261_: i32;
    var phi_23262_: i32;
    var phi_23268_: i32;
    var phi_23269_: i32;
    var phi_23312_: vec3<f32>;
    var phi_23300_: vec2<f32>;
    var phi_23276_: vec3<f32>;
    var phi_4759_: bool;
    var phi_23296_: f32;
    var phi_23295_: vec3<f32>;
    var phi_23294_: i32;
    var local_46: vec3<f32>;
    var local_47: f32;
    var phi_23297_: vec3<f32>;
    var phi_23321_: vec3<f32>;
    var phi_23361_: vec3<f32>;
    var phi_23360_: i32;
    var phi_23861_: f32;
    var phi_24298_: vec3<f32>;
    var phi_24297_: vec3<f32>;
    var phi_23362_: vec3<f32>;
    var phi_23385_: i32;
    var phi_23386_: i32;
    var phi_23392_: i32;
    var phi_23393_: i32;
    var phi_23399_: vec3<f32>;
    var phi_23481_: vec3<f32>;
    var phi_23415_: f32;
    var phi_23414_: i32;
    var phi_23416_: f32;
    var phi_23417_: vec3<f32>;
    var phi_23418_: vec3<f32>;
    var phi_23419_: i32;
    var phi_23420_: i32;
    var phi_23426_: vec2<u32>;
    var phi_23428_: vec2<u32>;
    var phi_23431_: vec2<u32>;
    var phi_23432_: vec2<u32>;
    var phi_23433_: i32;
    var phi_23434_: i32;
    var phi_23440_: vec2<u32>;
    var phi_23442_: vec2<u32>;
    var phi_23445_: vec2<u32>;
    var phi_23446_: vec2<u32>;
    var phi_24312_: vec3<f32>;
    var phi_24311_: f32;
    var local_48: f32;
    var local_49: vec3<f32>;
    var phi_4877_: bool;
    var phi_23556_: f32;
    var phi_23555_: vec3<f32>;
    var phi_23554_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_23557_: vec3<f32>;
    var phi_23591_: vec3<f32>;
    var phi_23590_: vec3<f32>;
    var phi_23827_: vec3<f32>;
    var phi_23826_: vec3<f32>;
    var phi_23692_: u32;
    var phi_16914_: bool;
    var phi_16921_: bool;
    var phi_16928_: bool;
    var phi_16935_: bool;
    var phi_23711_: f32;
    var phi_23708_: i32;
    var phi_23717_: f32;
    var phi_23714_: i32;
    var local_52: f32;
    var phi_23718_: f32;
    var phi_17005_: bool;
    var phi_23696_: i32;
    var phi_23695_: i32;
    var phi_23693_: f32;
    var phi_23700_: f32;
    var phi_23697_: i32;
    var phi_23706_: f32;
    var phi_23703_: i32;
    var local_53: f32;
    var phi_23707_: f32;
    var phi_23719_: f32;
    var phi_23824_: vec3<f32>;
    var phi_23897_: vec3<f32>;
    var phi_23893_: vec3<f32>;
    var phi_23976_: f32;
    var phi_23979_: f32;
    var phi_23989_: vec3<f32>;
    var phi_23988_: i32;
    var local_54: vec3<f32>;
    var phi_23990_: vec3<f32>;
    var phi_23994_: vec3<f32>;
    var phi_23993_: i32;
    var phi_24173_: f32;
    var phi_24342_: vec3<f32>;
    var phi_24341_: vec3<f32>;
    var phi_23995_: vec3<f32>;
    var phi_24026_: vec3<f32>;
    var phi_24027_: vec3<f32>;
    var phi_24172_: vec2<f32>;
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
            phi_22462_ = _e321.yz;
        } else {
            phi_22462_ = vec2<f32>(_e321.z, -(_e321.y));
        }
        let _e338 = phi_22462_;
        let _e339 = (_e338 + _e328);
        let _e340 = (_e298 > 1.5f);
        if _e340 {
            phi_22463_ = _e321.zx;
        } else {
            phi_22463_ = _e321.xz;
        }
        let _e344 = phi_22463_;
        let _e345 = (_e344 + _e328);
        if _e331 {
            phi_22464_ = _e321.yx;
        } else {
            phi_22464_ = vec2<f32>(_e321.x, -(_e321.y));
        }
        let _e352 = phi_22464_;
        let _e353 = (_e352 + _e328);
        if _e331 {
            phi_22465_ = _e323.yz;
        } else {
            phi_22465_ = vec2<f32>(_e323.z, -(_e323.y));
        }
        let _e360 = phi_22465_;
        if _e331 {
            phi_22466_ = _e325.yz;
        } else {
            phi_22466_ = vec2<f32>(_e325.z, -(_e325.y));
        }
        let _e367 = phi_22466_;
        let _e372 = vec4<f32>(_e360.x, _e360.y, _e367.x, _e367.y);
        if _e340 {
            phi_22467_ = _e323.zx;
        } else {
            phi_22467_ = _e323.xz;
        }
        let _e376 = phi_22467_;
        if _e340 {
            phi_22468_ = _e325.zx;
        } else {
            phi_22468_ = _e325.xz;
        }
        let _e380 = phi_22468_;
        let _e385 = vec4<f32>(_e376.x, _e376.y, _e380.x, _e380.y);
        if _e331 {
            phi_22469_ = _e323.yx;
        } else {
            phi_22469_ = vec2<f32>(_e323.x, -(_e323.y));
        }
        let _e392 = phi_22469_;
        if _e331 {
            phi_22470_ = _e325.yx;
        } else {
            phi_22470_ = vec2<f32>(_e325.x, -(_e325.y));
        }
        let _e399 = phi_22470_;
        let _e404 = vec4<f32>(_e392.x, _e392.y, _e399.x, _e399.y);
        phi_22471_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e319.x > 0f) {
            let _e409 = textureSampleGrad(global_25, global_5, _e339, _e372.xy, _e372.zw);
            phi_22471_ = (_e409 * _e319.x);
        }
        let _e412 = phi_22471_;
        phi_22472_ = _e412;
        if (_e319.y > 0f) {
            let _e417 = textureSampleGrad(global_25, global_5, _e345, _e385.xy, _e385.zw);
            phi_22472_ = (_e412 + (_e417 * _e319.y));
        }
        let _e421 = phi_22472_;
        phi_22473_ = _e421;
        if (_e319.z > 0f) {
            let _e426 = textureSampleGrad(global_25, global_5, _e353, _e404.xy, _e404.zw);
            phi_22473_ = (_e421 + (_e426 * _e319.z));
        }
        let _e430 = phi_22473_;
        phi_22619_ = _e404;
        phi_22600_ = _e353;
        phi_22576_ = _e385;
        phi_22559_ = _e345;
        phi_22537_ = _e372;
        phi_22521_ = _e339;
        phi_22505_ = _e319;
        phi_22488_ = _e307;
        phi_22474_ = _e430;
    } else {
        let _e431 = textureSample(global_25, global_5, _e291);
        phi_22619_ = vec4<f32>();
        phi_22600_ = vec2<f32>();
        phi_22576_ = vec4<f32>();
        phi_22559_ = vec2<f32>();
        phi_22537_ = vec4<f32>();
        phi_22521_ = vec2<f32>();
        phi_22505_ = vec3<f32>();
        phi_22488_ = vec3<f32>();
        phi_22474_ = _e431;
    }
    let _e433 = phi_22619_;
    let _e435 = phi_22600_;
    let _e437 = phi_22576_;
    let _e439 = phi_22559_;
    let _e441 = phi_22537_;
    let _e443 = phi_22521_;
    let _e445 = phi_22505_;
    let _e447 = phi_22488_;
    let _e449 = phi_22474_;
    let _e450 = global_26;
    let _e451 = _e450.xyz;
    let _e453 = global_8.member;
    let _e456 = _e449.xyz;
    let _e460 = global_8.member[3u];
    let _e465 = global_8.member_6[0u];
    if ((_e460 * _e449.w) < _e465) {
        discard;
    }
    let _e468 = global_26[3u];
    let _e469 = global_27;
    let _e471 = (((_e451 * _e453.xyz) * _e456) * _e469.xyz);
    let _e473 = global_27[3u];
    let _e477 = global_8.member_1[0u];
    phi_22477_ = _e471;
    if (_e477 > 0.5f) {
        let _e479 = global_17;
        let _e482 = floor((_e479.xz * vec2<f32>(0.5f, 0.5f)));
        let _e486 = abs((_e482.x + _e482.y));
        phi_22477_ = (_e471 * select(0.75f, 1f, ((_e486 - (floor((_e486 / 2f)) * 2f)) < 0.5f)));
    }
    let _e495 = phi_22477_;
    let _e498 = global_8.member_3[3u];
    phi_23141_ = vec2<f32>(0f, 0f);
    phi_23090_ = 0f;
    phi_22731_ = _e495;
    if (_e498 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e503 = global_8.member_2[3u];
                let _e505 = vec4<f32>(_e503, _e498, 0f, 0f).xyy;
                let _e507 = floor((_e505 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e509 = (_e505 - (_e507 * 65536f));
                let _e511 = floor((_e509 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e513 = (_e509 - (_e511 * 256f));
                let _e525 = (_e507.y - 128f);
                let _e532 = (floor((_e525 * 0.03125f)) * 0.33333334f);
                let _e536 = global_9;
                let _e537 = normalize(_e536);
                let _e538 = global_10;
                let _e539 = _e538.xyz;
                let _e540 = dot(_e537, _e539);
                let _e546 = ((_e540 / max(length((_e539 - (_e537 * _e540))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e513.x, _e511.x, _e507.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_55 = (vec2<f32>(_e513.y, _e511.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e546) < -2f) {
                    phi_22475_ = 0f;
                    break;
                }
                let _e549 = global_11;
                let _e550 = (_e549 * (4f * exp2(((_e525 - (floor((_e525 / 32f)) * 32f)) * 0.33333334f))));
                let _e551 = floor(_e550);
                let _e552 = (_e550 - _e551);
                let _e556 = ((_e552 * _e552) * (vec3<f32>(3f, 3f, 3f) - (_e552 * 2f)));
                let _e558 = bitcast<vec3<u32>>(vec3<i32>(_e551));
                let _e567 = ((((_e558.x * 1597334677u) ^ (_e558.y * 3812015801u)) ^ (_e558.z * 2798796415u)) * 1597334677u);
                let _e576 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(1f, 0f, 0f))));
                let _e585 = ((((_e576.x * 1597334677u) ^ (_e576.y * 3812015801u)) ^ (_e576.z * 2798796415u)) * 1597334677u);
                let _e596 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(0f, 1f, 0f))));
                let _e605 = ((((_e596.x * 1597334677u) ^ (_e596.y * 3812015801u)) ^ (_e596.z * 2798796415u)) * 1597334677u);
                let _e614 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(1f, 1f, 0f))));
                let _e623 = ((((_e614.x * 1597334677u) ^ (_e614.y * 3812015801u)) ^ (_e614.z * 2798796415u)) * 1597334677u);
                let _e635 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(0f, 0f, 1f))));
                let _e644 = ((((_e635.x * 1597334677u) ^ (_e635.y * 3812015801u)) ^ (_e635.z * 2798796415u)) * 1597334677u);
                let _e653 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(1f, 0f, 1f))));
                let _e662 = ((((_e653.x * 1597334677u) ^ (_e653.y * 3812015801u)) ^ (_e653.z * 2798796415u)) * 1597334677u);
                let _e672 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(0f, 1f, 1f))));
                let _e681 = ((((_e672.x * 1597334677u) ^ (_e672.y * 3812015801u)) ^ (_e672.z * 2798796415u)) * 1597334677u);
                let _e690 = bitcast<vec3<u32>>(vec3<i32>((_e551 + vec3<f32>(1f, 1f, 1f))));
                let _e699 = ((((_e690.x * 1597334677u) ^ (_e690.y * 3812015801u)) ^ (_e690.z * 2798796415u)) * 1597334677u);
                let _e712 = ((_e550 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e713 = floor(_e712);
                let _e714 = (_e712 - _e713);
                let _e718 = ((_e714 * _e714) * (vec3<f32>(3f, 3f, 3f) - (_e714 * 2f)));
                let _e720 = bitcast<vec3<u32>>(vec3<i32>(_e713));
                let _e729 = ((((_e720.x * 1597334677u) ^ (_e720.y * 3812015801u)) ^ (_e720.z * 2798796415u)) * 1597334677u);
                let _e738 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(1f, 0f, 0f))));
                let _e747 = ((((_e738.x * 1597334677u) ^ (_e738.y * 3812015801u)) ^ (_e738.z * 2798796415u)) * 1597334677u);
                let _e758 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(0f, 1f, 0f))));
                let _e767 = ((((_e758.x * 1597334677u) ^ (_e758.y * 3812015801u)) ^ (_e758.z * 2798796415u)) * 1597334677u);
                let _e776 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(1f, 1f, 0f))));
                let _e785 = ((((_e776.x * 1597334677u) ^ (_e776.y * 3812015801u)) ^ (_e776.z * 2798796415u)) * 1597334677u);
                let _e797 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(0f, 0f, 1f))));
                let _e806 = ((((_e797.x * 1597334677u) ^ (_e797.y * 3812015801u)) ^ (_e797.z * 2798796415u)) * 1597334677u);
                let _e815 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(1f, 0f, 1f))));
                let _e824 = ((((_e815.x * 1597334677u) ^ (_e815.y * 3812015801u)) ^ (_e815.z * 2798796415u)) * 1597334677u);
                let _e834 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(0f, 1f, 1f))));
                let _e843 = ((((_e834.x * 1597334677u) ^ (_e834.y * 3812015801u)) ^ (_e834.z * 2798796415u)) * 1597334677u);
                let _e852 = bitcast<vec3<u32>>(vec3<i32>((_e713 + vec3<f32>(1f, 1f, 1f))));
                let _e861 = ((((_e852.x * 1597334677u) ^ (_e852.y * 3812015801u)) ^ (_e852.z * 2798796415u)) * 1597334677u);
                let _e874 = mix(0.45f, 0.05f, _e532);
                phi_22475_ = smoothstep(-(_e874), _e874, ((_e546 + -24.45f) + ((((mix(mix(mix((f32(((_e567 ^ (_e567 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e585 ^ (_e585 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e556.x), mix((f32(((_e605 ^ (_e605 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e623 ^ (_e623 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e556.x), _e556.y), mix(mix((f32(((_e644 ^ (_e644 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e662 ^ (_e662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e556.x), mix((f32(((_e681 ^ (_e681 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e699 ^ (_e699 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e556.x), _e556.y), _e556.z) * 0.65f) + (mix(mix(mix((f32(((_e729 ^ (_e729 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e747 ^ (_e747 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e718.x), mix((f32(((_e767 ^ (_e767 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e785 ^ (_e785 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e718.x), _e718.y), mix(mix((f32(((_e806 ^ (_e806 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e824 ^ (_e824 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e718.x), mix((f32(((_e843 ^ (_e843 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e861 ^ (_e861 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e718.x), _e718.y), _e718.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e532))));
                break;
            }
        }
        let _e883 = phi_22475_;
        let _e885 = local_28;
        let _e8244 = local_55;
        phi_23141_ = _e8244;
        phi_23090_ = _e883;
        phi_22731_ = mix(_e495, ((_e451 * _e885) * mix(vec3<f32>(1f, 1f, 1f), (_e456 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e883));
    }
    let _e893 = phi_23141_;
    let _e895 = phi_23090_;
    let _e897 = phi_22731_;
    let _e898 = global_9;
    let _e899 = normalize(_e898);
    let _e902 = global_8.member_6[1u];
    let _e903 = (_e902 > 0.5f);
    if (_e903 && _e295) {
        let _e907 = global_8.member_7[1u];
        let _e910 = ((_e907 > 0.5f) && (_e907 < 1.5f));
        let _e912 = sign((_e447 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_22592_ = vec3<f32>(0f, 0f, 0f);
        if (_e445.x > 0f) {
            let _e915 = vec3(_e910);
            let _e916 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e915);
            let _e917 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e915);
            let _e919 = vec3<f32>(_e912.x, 0f, 0f);
            let _e922 = textureSampleGrad(global_15, global_5, _e443, _e441.xy, _e441.zw);
            let _e925 = global_8.member_6[2u];
            if (_e925 > 0.5f) {
                if (_e925 > 1.5f) {
                    phi_22547_ = _e922.xw;
                } else {
                    phi_22547_ = _e922.xy;
                }
                let _e931 = phi_22547_;
                let _e933 = ((_e931 * 2f) - vec2<f32>(1f, 1f));
                phi_22548_ = vec3<f32>(_e933.x, _e933.y, sqrt(clamp((1f - dot(_e933, _e933)), 0f, 1f)));
            } else {
                phi_22548_ = ((_e922.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e945 = phi_22548_;
            let _e948 = global_8.member_4[2u];
            let _e950 = (_e945.xy * _e948);
            let _e955 = vec3<f32>(_e950.x, _e945.y, _e945.z);
            let _e965 = (vec3<f32>(dot(_e447, _e916), dot(_e447, _e917), dot(_e447, _e919)) + vec3<f32>(0f, 0f, 1f));
            let _e966 = (vec3<f32>(_e955.x, _e950.y, _e955.z) * vec3<f32>(-1f, -1f, 1f));
            let _e972 = (((_e965 * dot(_e965, _e966)) / vec3(_e965.z)) - _e966);
            phi_22592_ = ((((_e916 * _e972.x) + (_e917 * _e972.y)) + (_e919 * _e972.z)) * _e445.x);
        }
        let _e983 = phi_22592_;
        phi_22635_ = _e983;
        if (_e445.y > 0f) {
            let _e987 = vec3((_e907 > 1.5f));
            let _e988 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e987);
            let _e989 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e987);
            let _e991 = vec3<f32>(0f, _e912.y, 0f);
            let _e994 = textureSampleGrad(global_15, global_5, _e439, _e437.xy, _e437.zw);
            let _e997 = global_8.member_6[2u];
            if (_e997 > 0.5f) {
                if (_e997 > 1.5f) {
                    phi_22585_ = _e994.xw;
                } else {
                    phi_22585_ = _e994.xy;
                }
                let _e1003 = phi_22585_;
                let _e1005 = ((_e1003 * 2f) - vec2<f32>(1f, 1f));
                phi_22586_ = vec3<f32>(_e1005.x, _e1005.y, sqrt(clamp((1f - dot(_e1005, _e1005)), 0f, 1f)));
            } else {
                phi_22586_ = ((_e994.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1017 = phi_22586_;
            let _e1020 = global_8.member_4[2u];
            let _e1022 = (_e1017.xy * _e1020);
            let _e1027 = vec3<f32>(_e1022.x, _e1017.y, _e1017.z);
            let _e1037 = (vec3<f32>(dot(_e447, _e988), dot(_e447, _e989), dot(_e447, _e991)) + vec3<f32>(0f, 0f, 1f));
            let _e1038 = (vec3<f32>(_e1027.x, _e1022.y, _e1027.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1044 = (((_e1037 * dot(_e1037, _e1038)) / vec3(_e1037.z)) - _e1038);
            phi_22635_ = (_e983 + ((((_e988 * _e1044.x) + (_e989 * _e1044.y)) + (_e991 * _e1044.z)) * _e445.y));
        }
        let _e1056 = phi_22635_;
        phi_22636_ = _e1056;
        if (_e445.z > 0f) {
            let _e1059 = vec3(_e910);
            let _e1060 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1059);
            let _e1061 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1059);
            let _e1063 = vec3<f32>(0f, 0f, _e912.z);
            let _e1066 = textureSampleGrad(global_15, global_5, _e435, _e433.xy, _e433.zw);
            let _e1069 = global_8.member_6[2u];
            if (_e1069 > 0.5f) {
                if (_e1069 > 1.5f) {
                    phi_22628_ = _e1066.xw;
                } else {
                    phi_22628_ = _e1066.xy;
                }
                let _e1075 = phi_22628_;
                let _e1077 = ((_e1075 * 2f) - vec2<f32>(1f, 1f));
                phi_22629_ = vec3<f32>(_e1077.x, _e1077.y, sqrt(clamp((1f - dot(_e1077, _e1077)), 0f, 1f)));
            } else {
                phi_22629_ = ((_e1066.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1089 = phi_22629_;
            let _e1092 = global_8.member_4[2u];
            let _e1094 = (_e1089.xy * _e1092);
            let _e1099 = vec3<f32>(_e1094.x, _e1089.y, _e1089.z);
            let _e1109 = (vec3<f32>(dot(_e447, _e1060), dot(_e447, _e1061), dot(_e447, _e1063)) + vec3<f32>(0f, 0f, 1f));
            let _e1110 = (vec3<f32>(_e1099.x, _e1094.y, _e1099.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1116 = (((_e1109 * dot(_e1109, _e1110)) / vec3(_e1109.z)) - _e1110);
            phi_22636_ = (_e1056 + ((((_e1060 * _e1116.x) + (_e1061 * _e1116.y)) + (_e1063 * _e1116.z)) * _e445.z));
        }
        let _e1128 = phi_22636_;
        let _e1129 = global_12;
        let _e1130 = global_13;
        let _e1131 = global_14;
        let _e1134 = cross(_e1129, _e1130);
        phi_22640_ = normalize(((mat3x3<f32>(cross(_e1130, _e1131), cross(_e1131, _e1129), _e1134) * _e1128) * select(1f, -1f, (dot(_e1134, _e1131) < 0f))));
    } else {
        phi_22641_ = _e899;
        if _e903 {
            let _e1142 = global_10;
            let _e1143 = _e1142.xyz;
            let _e1146 = (_e1143 - (_e899 * dot(_e899, _e1143)));
            phi_22642_ = _e899;
            if (dot(_e1146, _e1146) > 0.000000000001f) {
                let _e1149 = normalize(_e1146);
                let _e1152 = global_10[3u];
                let _e1156 = textureSample(global_15, global_5, _e291);
                let _e1159 = global_8.member_6[2u];
                if (_e1159 > 0.5f) {
                    if (_e1159 > 1.5f) {
                        phi_22480_ = _e1156.xw;
                    } else {
                        phi_22480_ = _e1156.xy;
                    }
                    let _e1165 = phi_22480_;
                    let _e1167 = ((_e1165 * 2f) - vec2<f32>(1f, 1f));
                    phi_22481_ = vec3<f32>(_e1167.x, _e1167.y, sqrt(clamp((1f - dot(_e1167, _e1167)), 0f, 1f)));
                } else {
                    phi_22481_ = ((_e1156.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1179 = phi_22481_;
                let _e1182 = global_8.member_4[2u];
                let _e1184 = (_e1179.xy * _e1182);
                phi_22642_ = normalize((((_e1149 * _e1184.x) + ((cross(_e899, _e1149) * select(1f, -1f, (_e1152 < 0f))) * _e1184.y)) + (_e899 * _e1179.z)));
            }
            let _e1195 = phi_22642_;
            phi_22641_ = _e1195;
        }
        let _e1197 = phi_22641_;
        phi_22640_ = _e1197;
    }
    let _e1199 = phi_22640_;
    let _e1202 = global_8.member_5[3u];
    let _e1203 = (_e1202 > 0.5f);
    if _e1203 {
        let _e1206 = global_8.member_1[2u];
        phi_22637_ = clamp(_e1206, 0f, 1f);
    } else {
        phi_22637_ = 0f;
    }
    let _e1209 = phi_22637_;
    phi_4227_ = _e1203;
    if _e1203 {
        let _e1210 = global_28;
        phi_4227_ = !(_e1210);
    }
    let _e1213 = phi_4227_;
    phi_23200_ = _e1199;
    if (_e1213 && (_e1209 <= 0f)) {
        phi_23200_ = -(_e1199);
    }
    let _e1218 = phi_23200_;
    let _e1220 = global.member_4;
    let _e1222 = normalize(_e1220.xyz);
    let _e1224 = global.member_6;
    let _e1225 = _e1224.xyz;
    let _e1226 = global_17;
    let _e1227 = (_e1225 - _e1226);
    let _e1228 = normalize(_e1227);
    let _e1230 = normalize((_e1222 + _e1228));
    let _e1231 = global_28;
    let _e1233 = (_e899 * select(-1f, 1f, _e1231));
    let _e1235 = global_29[0u];
    let _e1236 = (_e1235 > 0.5f);
    let _e1239 = global.member_5[3u];
    phi_23242_ = 1f;
    phi_23186_ = _e897;
    if ((_e1239 > 0.5f) && _e1236) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1245 = global.member_21[0u];
                let _e1246 = i32(_e1245);
                let _e1248 = global.member_20;
                let _e1253 = global.member_20[3u];
                let _e1254 = (dot(_e1248.xyz, _e1226) + _e1253);
                phi_22643_ = 0i;
                loop {
                    let _e1256 = phi_22643_;
                    local_29 = _e1256;
                    local_30 = _e1256;
                    local_31 = _e1256;
                    local_32 = _e1256;
                    local_33 = _e1256;
                    local_34 = _e1256;
                    local_36 = _e1256;
                    local_37 = _e1256;
                    local_38 = _e1256;
                    let _e1258 = (_e1256 < (_e1246 - 1i));
                    phi_6850_ = _e1258;
                    if _e1258 {
                        let _e1261 = global.member_16[_e1256];
                        phi_6850_ = (_e1254 > _e1261);
                    }
                    let _e1264 = phi_6850_;
                    if _e1264 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_22643_ = (_e1256 + 1i);
                    }
                }
                let _e1268 = local_29;
                let _e1270 = global.member_16[_e1268];
                if (_e1254 > _e1270) {
                    phi_22699_ = vec3<f32>(1f, 1f, 1f);
                    phi_22698_ = 1f;
                    break;
                }
                let _e1274 = local_30;
                let _e1276 = global.member_18[_e1274];
                let _e1278 = (_e1226 + (_e1233 * _e1276));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1282 = local_31;
                        let _e1284 = global.member_14[_e1282];
                        let _e1289 = (_e1284 * vec4<f32>(_e1278.x, _e1278.y, _e1278.z, 1f));
                        let _e1291 = (_e1289.x < 0f);
                        phi_6963_ = _e1291;
                        if !(_e1291) {
                            phi_6963_ = (_e1289.x > 1f);
                        }
                        let _e1295 = phi_6963_;
                        phi_6970_ = _e1295;
                        if !(_e1295) {
                            phi_6970_ = (_e1289.y < 0f);
                        }
                        let _e1300 = phi_6970_;
                        phi_6977_ = _e1300;
                        if !(_e1300) {
                            phi_6977_ = (_e1289.y > 1f);
                        }
                        let _e1305 = phi_6977_;
                        if _e1305 {
                            phi_22656_ = 1f;
                            break;
                        }
                        let _e1307 = local_32;
                        let _e1311 = local_33;
                        let _e1317 = global.member_23;
                        let _e1318 = _e1317.xy;
                        let _e1319 = (vec2<f32>(f32((_e1307 & 1i)), f32((_e1311 >> bitcast<u32>(1i)))) * _e1318);
                        let _e1324 = local_34;
                        let _e1326 = global.member_19[_e1324];
                        let _e1327 = (min(_e1289.z, 1f) - _e1326);
                        let _e1330 = global.member_22;
                        let _e1331 = _e1330.xy;
                        let _e1332 = (_e1331 * 0.5f);
                        let _e1334 = (_e1319 + (_e1289.xy * _e1318));
                        let _e1335 = (_e1319 + _e1332);
                        let _e1337 = ((_e1319 + _e1318) - _e1332);
                        let _e1342 = vec4<f32>(_e1335.x, _e1335.y, _e1337.x, _e1337.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1346 = global.member_22[2u];
                                let _e1347 = i32(_e1346);
                                if (_e1347 <= 0i) {
                                    let _e1351 = clamp(_e1334, _e1342.xy, _e1342.zw);
                                    let _e1356 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1351.x, _e1351.y, _e1327).xy, _e1327);
                                    phi_22655_ = _e1356;
                                    break;
                                }
                                let _e1358 = ((_e1334 / _e1331) + vec2<f32>(0.5f, 0.5f));
                                let _e1359 = floor(_e1358);
                                let _e1360 = (_e1358 - _e1359);
                                let _e1362 = (_e1347 == 1i);
                                if _e1362 {
                                    let _e1363 = (_e1360 * 2f);
                                    local_24[0i] = (vec2<f32>(3f, 3f) - _e1363);
                                    local_24[1i] = (vec2<f32>(1f, 1f) + _e1363);
                                    let _e1369 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(2f, 2f) - _e1360) / _e1369) - vec2<f32>(1f, 1f));
                                    let _e1373 = local_24[1i];
                                    local_25[1i] = ((_e1360 / _e1373) + vec2<f32>(1f, 1f));
                                } else {
                                    let _e1377 = (_e1360 * 3f);
                                    local_24[0i] = (vec2<f32>(4f, 4f) - _e1377);
                                    local_24[1i] = vec2<f32>(7f, 7f);
                                    local_24[2i] = (vec2<f32>(1f, 1f) + _e1377);
                                    let _e1385 = local_24[0i];
                                    local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1360 * 2f)) / _e1385) - vec2<f32>(2f, 2f));
                                    let _e1390 = local_24[1i];
                                    local_25[1i] = ((vec2<f32>(3f, 3f) + _e1360) / _e1390);
                                    let _e1393 = local_24[2i];
                                    local_25[2i] = ((_e1360 / _e1393) + vec2<f32>(2f, 2f));
                                }
                                let _e1398 = select(3i, 2i, _e1362);
                                phi_22648_ = 0f;
                                phi_22645_ = 0i;
                                loop {
                                    let _e1400 = phi_22648_;
                                    let _e1402 = phi_22645_;
                                    local_35 = _e1400;
                                    if (_e1402 < _e1398) {
                                        phi_22654_ = _e1400;
                                        phi_22651_ = 0i;
                                        loop {
                                            let _e1405 = phi_22654_;
                                            let _e1407 = phi_22651_;
                                            local_56 = _e1405;
                                            if (_e1407 < _e1398) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1411 = local_25[_e1407][0u];
                                                let _e1414 = local_25[_e1402][1u];
                                                let _e1420 = clamp((_e1331 * ((_e1359 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1411, _e1414))), _e1342.xy, _e1342.zw);
                                                let _e1423 = local_24[_e1407][0u];
                                                let _e1426 = local_24[_e1402][1u];
                                                let _e1432 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1420.x, _e1420.y, _e1327).xy, _e1327);
                                                phi_22654_ = (_e1405 + ((_e1423 * _e1426) * _e1432));
                                                phi_22651_ = (_e1407 + 1i);
                                            }
                                        }
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e8277 = local_56;
                                        phi_22648_ = _e8277;
                                        phi_22645_ = (_e1402 + 1i);
                                    }
                                }
                                let _e1438 = local_35;
                                phi_22655_ = (_e1438 * select(0.0069444445f, 0.0625f, _e1362));
                                break;
                            }
                        }
                        let _e1441 = phi_22655_;
                        phi_22656_ = _e1441;
                        break;
                    }
                }
                let _e1443 = phi_22656_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1445 = local_36;
                let _e1447 = local_26[_e1445];
                let _e1450 = local_37;
                let _e1452 = global.member_17[_e1450];
                phi_22696_ = _e1443;
                phi_22693_ = _e1447;
                if (_e1254 > _e1452) {
                    let _e1456 = ((_e1254 - _e1452) / (_e1270 - _e1452));
                    let _e1458 = local_38;
                    let _e1459 = (_e1458 + 1i);
                    if (_e1459 < _e1246) {
                        let _e1463 = global.member_18[_e1459];
                        let _e1465 = (_e1226 + (_e1233 * _e1463));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1469 = global.member_14[_e1459];
                                let _e1474 = (_e1469 * vec4<f32>(_e1465.x, _e1465.y, _e1465.z, 1f));
                                let _e1476 = (_e1474.x < 0f);
                                phi_7250_ = _e1476;
                                if !(_e1476) {
                                    phi_7250_ = (_e1474.x > 1f);
                                }
                                let _e1480 = phi_7250_;
                                phi_7257_ = _e1480;
                                if !(_e1480) {
                                    phi_7257_ = (_e1474.y < 0f);
                                }
                                let _e1485 = phi_7257_;
                                phi_7264_ = _e1485;
                                if !(_e1485) {
                                    phi_7264_ = (_e1474.y > 1f);
                                }
                                let _e1490 = phi_7264_;
                                if _e1490 {
                                    phi_22676_ = 1f;
                                    break;
                                }
                                let _e1498 = global.member_23;
                                let _e1499 = _e1498.xy;
                                let _e1500 = (vec2<f32>(f32((_e1459 & 1i)), f32((_e1459 >> bitcast<u32>(1i)))) * _e1499);
                                let _e1505 = global.member_19[_e1459];
                                let _e1506 = (min(_e1474.z, 1f) - _e1505);
                                let _e1509 = global.member_22;
                                let _e1510 = _e1509.xy;
                                let _e1511 = (_e1510 * 0.5f);
                                let _e1513 = (_e1500 + (_e1474.xy * _e1499));
                                let _e1514 = (_e1500 + _e1511);
                                let _e1516 = ((_e1500 + _e1499) - _e1511);
                                let _e1521 = vec4<f32>(_e1514.x, _e1514.y, _e1516.x, _e1516.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1525 = global.member_22[2u];
                                        let _e1526 = i32(_e1525);
                                        if (_e1526 <= 0i) {
                                            let _e1530 = clamp(_e1513, _e1521.xy, _e1521.zw);
                                            let _e1535 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1530.x, _e1530.y, _e1506).xy, _e1506);
                                            phi_22675_ = _e1535;
                                            break;
                                        }
                                        let _e1537 = ((_e1513 / _e1510) + vec2<f32>(0.5f, 0.5f));
                                        let _e1538 = floor(_e1537);
                                        let _e1539 = (_e1537 - _e1538);
                                        let _e1541 = (_e1526 == 1i);
                                        if _e1541 {
                                            let _e1542 = (_e1539 * 2f);
                                            local_22[0i] = (vec2<f32>(3f, 3f) - _e1542);
                                            local_22[1i] = (vec2<f32>(1f, 1f) + _e1542);
                                            let _e1548 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(2f, 2f) - _e1539) / _e1548) - vec2<f32>(1f, 1f));
                                            let _e1552 = local_22[1i];
                                            local_23[1i] = ((_e1539 / _e1552) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1556 = (_e1539 * 3f);
                                            local_22[0i] = (vec2<f32>(4f, 4f) - _e1556);
                                            local_22[1i] = vec2<f32>(7f, 7f);
                                            local_22[2i] = (vec2<f32>(1f, 1f) + _e1556);
                                            let _e1564 = local_22[0i];
                                            local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1539 * 2f)) / _e1564) - vec2<f32>(2f, 2f));
                                            let _e1569 = local_22[1i];
                                            local_23[1i] = ((vec2<f32>(3f, 3f) + _e1539) / _e1569);
                                            let _e1572 = local_22[2i];
                                            local_23[2i] = ((_e1539 / _e1572) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1577 = select(3i, 2i, _e1541);
                                        phi_22668_ = 0f;
                                        phi_22665_ = 0i;
                                        loop {
                                            let _e1579 = phi_22668_;
                                            let _e1581 = phi_22665_;
                                            local_39 = _e1579;
                                            if (_e1581 < _e1577) {
                                                phi_22674_ = _e1579;
                                                phi_22671_ = 0i;
                                                loop {
                                                    let _e1584 = phi_22674_;
                                                    let _e1586 = phi_22671_;
                                                    local_57 = _e1584;
                                                    if (_e1586 < _e1577) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1590 = local_23[_e1586][0u];
                                                        let _e1593 = local_23[_e1581][1u];
                                                        let _e1599 = clamp((_e1510 * ((_e1538 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1590, _e1593))), _e1521.xy, _e1521.zw);
                                                        let _e1602 = local_22[_e1586][0u];
                                                        let _e1605 = local_22[_e1581][1u];
                                                        let _e1611 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1599.x, _e1599.y, _e1506).xy, _e1506);
                                                        phi_22674_ = (_e1584 + ((_e1602 * _e1605) * _e1611));
                                                        phi_22671_ = (_e1586 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8292 = local_57;
                                                phi_22668_ = _e8292;
                                                phi_22665_ = (_e1581 + 1i);
                                            }
                                        }
                                        let _e1617 = local_39;
                                        phi_22675_ = (_e1617 * select(0.0069444445f, 0.0625f, _e1541));
                                        break;
                                    }
                                }
                                let _e1620 = phi_22675_;
                                phi_22676_ = _e1620;
                                break;
                            }
                        }
                        let _e1622 = phi_22676_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1625 = local_27[_e1459];
                        phi_22697_ = mix(_e1443, _e1622, _e1456);
                        phi_22694_ = mix(_e1447, _e1625, vec3(_e1456));
                    } else {
                        phi_22697_ = mix(_e1443, 1f, _e1456);
                        phi_22694_ = _e1447;
                    }
                    let _e1630 = phi_22697_;
                    let _e1632 = phi_22694_;
                    phi_22696_ = _e1630;
                    phi_22693_ = _e1632;
                }
                let _e1634 = phi_22696_;
                let _e1636 = phi_22693_;
                let _e1639 = global.member_22[3u];
                phi_22699_ = select(vec3<f32>(1f, 1f, 1f), _e1636, vec3((_e1639 > 0.5f)));
                phi_22698_ = _e1634;
                break;
            }
        }
        let _e1644 = phi_22699_;
        let _e1646 = phi_22698_;
        phi_23242_ = _e1646;
        phi_23186_ = (_e897 * _e1644);
    }
    let _e1649 = phi_23242_;
    let _e1651 = phi_23186_;
    let _e1653 = global.member_5;
    let _e1657 = global.member_4[3u];
    let _e1658 = (_e1653.xyz * _e1657);
    let _e1661 = global_8.member_6[3u];
    let _e1662 = (_e1661 > 0.5f);
    if _e1662 {
        phi_23029_ = 1f;
    } else {
        let _e1665 = global_8.member_4[3u];
        if _e295 {
            phi_22952_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e445.x > 0f) {
                let _e1670 = textureSampleGrad(global_23, global_5, _e443, _e441.xy, _e441.zw);
                phi_22952_ = (_e1670 * _e445.x);
            }
            let _e1673 = phi_22952_;
            phi_23026_ = _e1673;
            if (_e445.y > 0f) {
                let _e1678 = textureSampleGrad(global_23, global_5, _e439, _e437.xy, _e437.zw);
                phi_23026_ = (_e1673 + (_e1678 * _e445.y));
            }
            let _e1682 = phi_23026_;
            phi_23027_ = _e1682;
            if (_e445.z > 0f) {
                let _e1687 = textureSampleGrad(global_23, global_5, _e435, _e433.xy, _e433.zw);
                phi_23027_ = (_e1682 + (_e1687 * _e445.z));
            }
            let _e1691 = phi_23027_;
            phi_23028_ = _e1691;
        } else {
            let _e1692 = textureSample(global_23, global_5, _e291);
            phi_23028_ = _e1692;
        }
        let _e1694 = phi_23028_;
        phi_23029_ = (1f + (_e1665 * (_e1694.x - 1f)));
    }
    let _e1700 = phi_23029_;
    let _e1702 = global_10[3u];
    let _e1703 = abs(_e1702);
    phi_23340_ = _e1700;
    if (_e1703 > 0f) {
        phi_23340_ = (_e1700 * min(_e1703, 1f));
    }
    let _e1708 = phi_23340_;
    if !(_e1203) {
        let _e1710 = dot(_e1218, _e1222);
        let _e1717 = global_8.member_1[3u];
        let _e1721 = global_8.member_1[2u];
        let _e1728 = global.member_29[0u];
        let _e1729 = (_e1728 > 0.5f);
        if _e1729 {
            let _e1731 = global.member_29;
            let _e1738 = ((_e1731.z * _e1218.x) - (_e1731.w * _e1218.z));
            let _e1742 = ((_e1731.w * _e1218.x) + (_e1731.z * _e1218.z));
            let _e1746 = (1.092548f * _e1738);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1218.y), (0.488603f * _e1742), (0.488603f * _e1738), (_e1746 * _e1218.y), ((1.092548f * _e1218.y) * _e1742), (0.315392f * (((3f * _e1742) * _e1742) - 1f)), (_e1746 * _e1742), (0.546274f * ((_e1738 * _e1738) - (_e1218.y * _e1218.y))));
            phi_23867_ = vec3<f32>(0f, 0f, 0f);
            phi_23866_ = 0i;
            loop {
                let _e1761 = phi_23867_;
                let _e1763 = phi_23866_;
                local_40 = _e1761;
                if (_e1763 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1767 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1763, 0i)), 0i);
                    let _e1770 = local_21[_e1763];
                    phi_23867_ = (_e1761 + (_e1767.xyz * _e1770));
                    phi_23866_ = (_e1763 + 1i);
                }
            }
            let _e1775 = local_40;
            let _e1779 = global.member_29[1u];
            phi_23868_ = (max(_e1775, vec3<f32>(0f, 0f, 0f)) * _e1779);
        } else {
            let _e1782 = global.member_9;
            let _e1785 = global.member_8;
            let _e1794 = global.member_8[3u];
            phi_23868_ = (mix(_e1782.xyz, _e1785.xyz, vec3(((_e1218.y * 0.5f) + 0.5f))) * _e1794);
        }
        let _e1797 = phi_23868_;
        let _e1803 = ((_e1651 * ((_e1797 * _e1708) + ((_e1658 * max(_e1710, 0f)) * _e1649))) + ((_e1658 * ((pow(max(dot(_e1218, _e1230), 0f), _e1717) * _e1721) * step(0f, _e1710))) * _e1649));
        let _e1806 = global.member_34[1u];
        phi_23895_ = _e1803;
        if (_e1806 > 0.5f) {
            if _e1729 {
                let _e1809 = global.member_29;
                let _e1816 = ((_e1809.z * _e1218.x) - (_e1809.w * _e1218.z));
                let _e1820 = ((_e1809.w * _e1218.x) + (_e1809.z * _e1218.z));
                let _e1824 = (1.092548f * _e1816);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1218.y), (0.488603f * _e1820), (0.488603f * _e1816), (_e1824 * _e1218.y), ((1.092548f * _e1218.y) * _e1820), (0.315392f * (((3f * _e1820) * _e1820) - 1f)), (_e1824 * _e1820), (0.546274f * ((_e1816 * _e1816) - (_e1218.y * _e1218.y))));
                phi_23878_ = vec3<f32>(0f, 0f, 0f);
                phi_23877_ = 0i;
                loop {
                    let _e1839 = phi_23878_;
                    let _e1841 = phi_23877_;
                    local_41 = _e1839;
                    if (_e1841 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1845 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1841, 0i)), 0i);
                        let _e1848 = local_20[_e1841];
                        phi_23878_ = (_e1839 + (_e1845.xyz * _e1848));
                        phi_23877_ = (_e1841 + 1i);
                    }
                }
                let _e1853 = local_41;
                let _e1857 = global.member_29[1u];
                phi_23879_ = (max(_e1853, vec3<f32>(0f, 0f, 0f)) * _e1857);
            } else {
                let _e1860 = global.member_9;
                let _e1863 = global.member_8;
                let _e1872 = global.member_8[3u];
                phi_23879_ = (mix(_e1860.xyz, _e1863.xyz, vec3(((_e1218.y * 0.5f) + 0.5f))) * _e1872);
            }
            let _e1875 = phi_23879_;
            let _e1879 = global.member_34[0u];
            phi_23885_ = _e1875;
            phi_23884_ = 0i;
            loop {
                let _e1882 = phi_23885_;
                let _e1884 = phi_23884_;
                local_42 = _e1882;
                if (_e1884 < i32(_e1806)) {
                    let _e1887 = (8i * (i32(_e1879) + _e1884));
                    let _e1891 = global_3.member[(_e1887 + 3i)];
                    let _e1892 = bitcast<vec4<f32>>(_e1891);
                    let _e1895 = global_3.member[_e1887];
                    let _e1896 = bitcast<vec4<f32>>(_e1895);
                    let _e1900 = global_3.member[(_e1887 + 1i)];
                    let _e1901 = bitcast<vec4<f32>>(_e1900);
                    let _e1905 = global_3.member[(_e1887 + 2i)];
                    let _e1906 = bitcast<vec4<f32>>(_e1905);
                    let _e1907 = _e1896.xyz;
                    let _e1911 = _e1901.xyz;
                    let _e1915 = _e1906.xyz;
                    let _e1919 = vec3<f32>((dot(_e1907, _e1226) + _e1896.w), (dot(_e1911, _e1226) + _e1901.w), (dot(_e1915, _e1226) + _e1906.w));
                    let _e1920 = _e1892.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e1924 = (_e1920 - abs(_e1919));
                            let _e1929 = min(_e1924.x, min(_e1924.y, _e1924.z));
                            if (_e1929 <= 0f) {
                                phi_24290_ = 0f;
                                break;
                            }
                            if (_e1892.w <= 0f) {
                                phi_24290_ = 1f;
                                break;
                            }
                            let _e1933 = min((_e1929 / _e1892.w), 1f);
                            phi_24290_ = ((_e1933 * _e1933) * (3f - (2f * _e1933)));
                            break;
                        }
                    }
                    let _e1939 = phi_24290_;
                    if (_e1939 <= 0f) {
                        phi_24327_ = _e1882;
                        continue;
                    }
                    let _e1944 = global_3.member[(_e1887 + 4i)];
                    let _e1946 = bitcast<vec4<f32>>(_e1944).xyz;
                    let _e1950 = global_3.member[(_e1887 + 5i)];
                    let _e1951 = bitcast<vec4<f32>>(_e1950);
                    let _e1956 = global_3.member[(_e1887 + 6i)][0u];
                    let _e1957 = bitcast<i32>(_e1956);
                    let _e1958 = dot(_e1907, _e1218);
                    let _e1959 = dot(_e1911, _e1218);
                    let _e1960 = dot(_e1915, _e1218);
                    let _e1961 = vec3<f32>(_e1958, _e1959, _e1960);
                    let _e1967 = ((_e1226 + (_e1218 * _e1951.x)) + (_e1228 * _e1951.y));
                    let _e1982 = clamp(((((vec3<f32>((dot(_e1907, _e1967) + _e1896.w), (dot(_e1911, _e1967) + _e1901.w), (dot(_e1915, _e1967) + _e1906.w)) + _e1920) / max((_e1920 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e1946) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e1946 - vec3<f32>(1f, 1f, 1f)));
                    let _e1983 = vec3<i32>(_e1946);
                    let _e1987 = min(vec3<i32>(_e1982), max((_e1983 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e1989 = (_e1982 - vec3<f32>(_e1987));
                    let _e1990 = (0.488603f * _e1959);
                    let _e1991 = (0.488603f * _e1960);
                    let _e1992 = (0.488603f * _e1958);
                    let _e1993 = (1.092548f * _e1958);
                    let _e1994 = (_e1993 * _e1959);
                    let _e1996 = ((1.092548f * _e1959) * _e1960);
                    let _e2000 = (0.315392f * (((3f * _e1960) * _e1960) - 1f));
                    let _e2001 = (_e1993 * _e1960);
                    let _e2005 = (0.546274f * ((_e1958 * _e1958) - (_e1959 * _e1959)));
                    let _e2006 = (_e1983 - vec3<i32>(1i, 1i, 1i));
                    let _e2007 = min(_e1987, _e2006);
                    let _e2018 = (_e1957 + ((_e2007.x + (_e1983.x * (_e2007.y + (_e1983.y * _e2007.z)))) * 4i));
                    let _e2019 = (vec3<f32>(1f, 1f, 1f) - _e1989);
                    let _e2026 = ((((((vec3<f32>(_e2007) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1946) * _e1920) * 2f) - _e1920) - _e1919);
                    let _e2032 = (dot((_e2026 * inverseSqrt(max(dot(_e2026, _e2026), 0.0000000001f))), _e1961) + 1f);
                    let _e2035 = (_e2019.x * _e2019.y);
                    let _e2042 = (_e2018 + 3i);
                    let _e2046 = global_3.member[_e2042][1u];
                    let _e2051 = (((_e2035 * _e2019.z) * ((0.25f * (_e2032 * _e2032)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2046).y > 0.5f)));
                    let _e2054 = global_3.member[_e2018];
                    let _e2058 = global_3.member[(_e2018 + 1i)];
                    let _e2062 = global_3.member[(_e2018 + 2i)];
                    let _e2065 = global_3.member[_e2042];
                    let _e2067 = unpack2x16float(_e2054.x);
                    let _e2069 = unpack2x16float(_e2054.y);
                    let _e2071 = unpack2x16float(_e2054.z);
                    let _e2073 = unpack2x16float(_e2054.w);
                    let _e2075 = unpack2x16float(_e2058.x);
                    let _e2077 = unpack2x16float(_e2058.y);
                    let _e2079 = unpack2x16float(_e2058.z);
                    let _e2081 = unpack2x16float(_e2058.w);
                    let _e2083 = unpack2x16float(_e2062.x);
                    let _e2085 = unpack2x16float(_e2062.y);
                    let _e2087 = unpack2x16float(_e2062.z);
                    let _e2089 = unpack2x16float(_e2062.w);
                    let _e2091 = unpack2x16float(_e2065.x);
                    let _e2147 = ((((((((((vec3<f32>(_e2067.x, _e2067.y, _e2069.x) * 0.282095f) + (vec3<f32>(_e2069.y, _e2071.x, _e2071.y) * _e1990)) + (vec3<f32>(_e2073.x, _e2073.y, _e2075.x) * _e1991)) + (vec3<f32>(_e2075.y, _e2077.x, _e2077.y) * _e1992)) + (vec3<f32>(_e2079.x, _e2079.y, _e2081.x) * _e1994)) + (vec3<f32>(_e2081.y, _e2083.x, _e2083.y) * _e1996)) + (vec3<f32>(_e2085.x, _e2085.y, _e2087.x) * _e2000)) + (vec3<f32>(_e2087.y, _e2089.x, _e2089.y) * _e2001)) + (vec3<f32>(_e2091.x, _e2091.y, unpack2x16float(_e2065.y).x) * _e2005)) * _e2051);
                    let _e2153 = min((_e1987 + vec3<i32>(1i, 0i, 0i)), _e2006);
                    let _e2162 = (_e1957 + ((_e2153.x + (_e1983.x * (_e2153.y + (_e1983.y * _e2153.z)))) * 4i));
                    let _e2169 = ((((((vec3<f32>(_e2153) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1946) * _e1920) * 2f) - _e1920) - _e1919);
                    let _e2175 = (dot((_e2169 * inverseSqrt(max(dot(_e2169, _e2169), 0.0000000001f))), _e1961) + 1f);
                    let _e2177 = (_e1989.x * _e2019.y);
                    let _e2183 = (_e2162 + 3i);
                    let _e2187 = global_3.member[_e2183][1u];
                    let _e2192 = (((_e2177 * _e2019.z) * ((0.25f * (_e2175 * _e2175)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2187).y > 0.5f)));
                    let _e2195 = global_3.member[_e2162];
                    let _e2199 = global_3.member[(_e2162 + 1i)];
                    let _e2203 = global_3.member[(_e2162 + 2i)];
                    let _e2206 = global_3.member[_e2183];
                    let _e2208 = unpack2x16float(_e2195.x);
                    let _e2210 = unpack2x16float(_e2195.y);
                    let _e2212 = unpack2x16float(_e2195.z);
                    let _e2214 = unpack2x16float(_e2195.w);
                    let _e2216 = unpack2x16float(_e2199.x);
                    let _e2218 = unpack2x16float(_e2199.y);
                    let _e2220 = unpack2x16float(_e2199.z);
                    let _e2222 = unpack2x16float(_e2199.w);
                    let _e2224 = unpack2x16float(_e2203.x);
                    let _e2226 = unpack2x16float(_e2203.y);
                    let _e2228 = unpack2x16float(_e2203.z);
                    let _e2230 = unpack2x16float(_e2203.w);
                    let _e2232 = unpack2x16float(_e2206.x);
                    let _e2288 = ((((((((((vec3<f32>(_e2208.x, _e2208.y, _e2210.x) * 0.282095f) + (vec3<f32>(_e2210.y, _e2212.x, _e2212.y) * _e1990)) + (vec3<f32>(_e2214.x, _e2214.y, _e2216.x) * _e1991)) + (vec3<f32>(_e2216.y, _e2218.x, _e2218.y) * _e1992)) + (vec3<f32>(_e2220.x, _e2220.y, _e2222.x) * _e1994)) + (vec3<f32>(_e2222.y, _e2224.x, _e2224.y) * _e1996)) + (vec3<f32>(_e2226.x, _e2226.y, _e2228.x) * _e2000)) + (vec3<f32>(_e2228.y, _e2230.x, _e2230.y) * _e2001)) + (vec3<f32>(_e2232.x, _e2232.y, unpack2x16float(_e2206.y).x) * _e2005)) * _e2192);
                    let _e2295 = min((_e1987 + vec3<i32>(0i, 1i, 0i)), _e2006);
                    let _e2304 = (_e1957 + ((_e2295.x + (_e1983.x * (_e2295.y + (_e1983.y * _e2295.z)))) * 4i));
                    let _e2311 = ((((((vec3<f32>(_e2295) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1946) * _e1920) * 2f) - _e1920) - _e1919);
                    let _e2317 = (dot((_e2311 * inverseSqrt(max(dot(_e2311, _e2311), 0.0000000001f))), _e1961) + 1f);
                    let _e2319 = (_e2019.x * _e1989.y);
                    let _e2325 = (_e2304 + 3i);
                    let _e2329 = global_3.member[_e2325][1u];
                    let _e2334 = (((_e2319 * _e2019.z) * ((0.25f * (_e2317 * _e2317)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2329).y > 0.5f)));
                    let _e2337 = global_3.member[_e2304];
                    let _e2341 = global_3.member[(_e2304 + 1i)];
                    let _e2345 = global_3.member[(_e2304 + 2i)];
                    let _e2348 = global_3.member[_e2325];
                    let _e2350 = unpack2x16float(_e2337.x);
                    let _e2352 = unpack2x16float(_e2337.y);
                    let _e2354 = unpack2x16float(_e2337.z);
                    let _e2356 = unpack2x16float(_e2337.w);
                    let _e2358 = unpack2x16float(_e2341.x);
                    let _e2360 = unpack2x16float(_e2341.y);
                    let _e2362 = unpack2x16float(_e2341.z);
                    let _e2364 = unpack2x16float(_e2341.w);
                    let _e2366 = unpack2x16float(_e2345.x);
                    let _e2368 = unpack2x16float(_e2345.y);
                    let _e2370 = unpack2x16float(_e2345.z);
                    let _e2372 = unpack2x16float(_e2345.w);
                    let _e2374 = unpack2x16float(_e2348.x);
                    let _e2430 = ((((((((((vec3<f32>(_e2350.x, _e2350.y, _e2352.x) * 0.282095f) + (vec3<f32>(_e2352.y, _e2354.x, _e2354.y) * _e1990)) + (vec3<f32>(_e2356.x, _e2356.y, _e2358.x) * _e1991)) + (vec3<f32>(_e2358.y, _e2360.x, _e2360.y) * _e1992)) + (vec3<f32>(_e2362.x, _e2362.y, _e2364.x) * _e1994)) + (vec3<f32>(_e2364.y, _e2366.x, _e2366.y) * _e1996)) + (vec3<f32>(_e2368.x, _e2368.y, _e2370.x) * _e2000)) + (vec3<f32>(_e2370.y, _e2372.x, _e2372.y) * _e2001)) + (vec3<f32>(_e2374.x, _e2374.y, unpack2x16float(_e2348.y).x) * _e2005)) * _e2334);
                    let _e2437 = min((_e1987 + vec3<i32>(1i, 1i, 0i)), _e2006);
                    let _e2446 = (_e1957 + ((_e2437.x + (_e1983.x * (_e2437.y + (_e1983.y * _e2437.z)))) * 4i));
                    let _e2453 = ((((((vec3<f32>(_e2437) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1946) * _e1920) * 2f) - _e1920) - _e1919);
                    let _e2459 = (dot((_e2453 * inverseSqrt(max(dot(_e2453, _e2453), 0.0000000001f))), _e1961) + 1f);
                    let _e2460 = (_e1989.x * _e1989.y);
                    let _e2466 = (_e2446 + 3i);
                    let _e2470 = global_3.member[_e2466][1u];
                    let _e2475 = (((_e2460 * _e2019.z) * ((0.25f * (_e2459 * _e2459)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2470).y > 0.5f)));
                    let _e2478 = global_3.member[_e2446];
                    let _e2482 = global_3.member[(_e2446 + 1i)];
                    let _e2486 = global_3.member[(_e2446 + 2i)];
                    let _e2489 = global_3.member[_e2466];
                    let _e2491 = unpack2x16float(_e2478.x);
                    let _e2493 = unpack2x16float(_e2478.y);
                    let _e2495 = unpack2x16float(_e2478.z);
                    let _e2497 = unpack2x16float(_e2478.w);
                    let _e2499 = unpack2x16float(_e2482.x);
                    let _e2501 = unpack2x16float(_e2482.y);
                    let _e2503 = unpack2x16float(_e2482.z);
                    let _e2505 = unpack2x16float(_e2482.w);
                    let _e2507 = unpack2x16float(_e2486.x);
                    let _e2509 = unpack2x16float(_e2486.y);
                    let _e2511 = unpack2x16float(_e2486.z);
                    let _e2513 = unpack2x16float(_e2486.w);
                    let _e2515 = unpack2x16float(_e2489.x);
                    let _e2571 = ((((((((((vec3<f32>(_e2491.x, _e2491.y, _e2493.x) * 0.282095f) + (vec3<f32>(_e2493.y, _e2495.x, _e2495.y) * _e1990)) + (vec3<f32>(_e2497.x, _e2497.y, _e2499.x) * _e1991)) + (vec3<f32>(_e2499.y, _e2501.x, _e2501.y) * _e1992)) + (vec3<f32>(_e2503.x, _e2503.y, _e2505.x) * _e1994)) + (vec3<f32>(_e2505.y, _e2507.x, _e2507.y) * _e1996)) + (vec3<f32>(_e2509.x, _e2509.y, _e2511.x) * _e2000)) + (vec3<f32>(_e2511.y, _e2513.x, _e2513.y) * _e2001)) + (vec3<f32>(_e2515.x, _e2515.y, unpack2x16float(_e2489.y).x) * _e2005)) * _e2475);
                    let _e2578 = min((_e1987 + vec3<i32>(0i, 0i, 1i)), _e2006);
                    let _e2587 = (_e1957 + ((_e2578.x + (_e1983.x * (_e2578.y + (_e1983.y * _e2578.z)))) * 4i));
                    let _e2594 = ((((((vec3<f32>(_e2578) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1946) * _e1920) * 2f) - _e1920) - _e1919);
                    let _e2600 = (dot((_e2594 * inverseSqrt(max(dot(_e2594, _e2594), 0.0000000001f))), _e1961) + 1f);
                    let _e2607 = (_e2587 + 3i);
                    let _e2611 = global_3.member[_e2607][1u];
                    let _e2616 = (((_e2035 * _e1989.z) * ((0.25f * (_e2600 * _e2600)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2611).y > 0.5f)));
                    let _e2619 = global_3.member[_e2587];
                    let _e2623 = global_3.member[(_e2587 + 1i)];
                    let _e2627 = global_3.member[(_e2587 + 2i)];
                    let _e2630 = global_3.member[_e2607];
                    let _e2632 = unpack2x16float(_e2619.x);
                    let _e2634 = unpack2x16float(_e2619.y);
                    let _e2636 = unpack2x16float(_e2619.z);
                    let _e2638 = unpack2x16float(_e2619.w);
                    let _e2640 = unpack2x16float(_e2623.x);
                    let _e2642 = unpack2x16float(_e2623.y);
                    let _e2644 = unpack2x16float(_e2623.z);
                    let _e2646 = unpack2x16float(_e2623.w);
                    let _e2648 = unpack2x16float(_e2627.x);
                    let _e2650 = unpack2x16float(_e2627.y);
                    let _e2652 = unpack2x16float(_e2627.z);
                    let _e2654 = unpack2x16float(_e2627.w);
                    let _e2656 = unpack2x16float(_e2630.x);
                    let _e2712 = ((((((((((vec3<f32>(_e2632.x, _e2632.y, _e2634.x) * 0.282095f) + (vec3<f32>(_e2634.y, _e2636.x, _e2636.y) * _e1990)) + (vec3<f32>(_e2638.x, _e2638.y, _e2640.x) * _e1991)) + (vec3<f32>(_e2640.y, _e2642.x, _e2642.y) * _e1992)) + (vec3<f32>(_e2644.x, _e2644.y, _e2646.x) * _e1994)) + (vec3<f32>(_e2646.y, _e2648.x, _e2648.y) * _e1996)) + (vec3<f32>(_e2650.x, _e2650.y, _e2652.x) * _e2000)) + (vec3<f32>(_e2652.y, _e2654.x, _e2654.y) * _e2001)) + (vec3<f32>(_e2656.x, _e2656.y, unpack2x16float(_e2630.y).x) * _e2005)) * _e2616);
                    let _e2719 = min((_e1987 + vec3<i32>(1i, 0i, 1i)), _e2006);
                    let _e2728 = (_e1957 + ((_e2719.x + (_e1983.x * (_e2719.y + (_e1983.y * _e2719.z)))) * 4i));
                    let _e2735 = ((((((vec3<f32>(_e2719) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1946) * _e1920) * 2f) - _e1920) - _e1919);
                    let _e2741 = (dot((_e2735 * inverseSqrt(max(dot(_e2735, _e2735), 0.0000000001f))), _e1961) + 1f);
                    let _e2747 = (_e2728 + 3i);
                    let _e2751 = global_3.member[_e2747][1u];
                    let _e2756 = (((_e2177 * _e1989.z) * ((0.25f * (_e2741 * _e2741)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2751).y > 0.5f)));
                    let _e2759 = global_3.member[_e2728];
                    let _e2763 = global_3.member[(_e2728 + 1i)];
                    let _e2767 = global_3.member[(_e2728 + 2i)];
                    let _e2770 = global_3.member[_e2747];
                    let _e2772 = unpack2x16float(_e2759.x);
                    let _e2774 = unpack2x16float(_e2759.y);
                    let _e2776 = unpack2x16float(_e2759.z);
                    let _e2778 = unpack2x16float(_e2759.w);
                    let _e2780 = unpack2x16float(_e2763.x);
                    let _e2782 = unpack2x16float(_e2763.y);
                    let _e2784 = unpack2x16float(_e2763.z);
                    let _e2786 = unpack2x16float(_e2763.w);
                    let _e2788 = unpack2x16float(_e2767.x);
                    let _e2790 = unpack2x16float(_e2767.y);
                    let _e2792 = unpack2x16float(_e2767.z);
                    let _e2794 = unpack2x16float(_e2767.w);
                    let _e2796 = unpack2x16float(_e2770.x);
                    let _e2852 = ((((((((((vec3<f32>(_e2772.x, _e2772.y, _e2774.x) * 0.282095f) + (vec3<f32>(_e2774.y, _e2776.x, _e2776.y) * _e1990)) + (vec3<f32>(_e2778.x, _e2778.y, _e2780.x) * _e1991)) + (vec3<f32>(_e2780.y, _e2782.x, _e2782.y) * _e1992)) + (vec3<f32>(_e2784.x, _e2784.y, _e2786.x) * _e1994)) + (vec3<f32>(_e2786.y, _e2788.x, _e2788.y) * _e1996)) + (vec3<f32>(_e2790.x, _e2790.y, _e2792.x) * _e2000)) + (vec3<f32>(_e2792.y, _e2794.x, _e2794.y) * _e2001)) + (vec3<f32>(_e2796.x, _e2796.y, unpack2x16float(_e2770.y).x) * _e2005)) * _e2756);
                    let _e2859 = min((_e1987 + vec3<i32>(0i, 1i, 1i)), _e2006);
                    let _e2868 = (_e1957 + ((_e2859.x + (_e1983.x * (_e2859.y + (_e1983.y * _e2859.z)))) * 4i));
                    let _e2875 = ((((((vec3<f32>(_e2859) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1946) * _e1920) * 2f) - _e1920) - _e1919);
                    let _e2881 = (dot((_e2875 * inverseSqrt(max(dot(_e2875, _e2875), 0.0000000001f))), _e1961) + 1f);
                    let _e2887 = (_e2868 + 3i);
                    let _e2891 = global_3.member[_e2887][1u];
                    let _e2896 = (((_e2319 * _e1989.z) * ((0.25f * (_e2881 * _e2881)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2891).y > 0.5f)));
                    let _e2899 = global_3.member[_e2868];
                    let _e2903 = global_3.member[(_e2868 + 1i)];
                    let _e2907 = global_3.member[(_e2868 + 2i)];
                    let _e2910 = global_3.member[_e2887];
                    let _e2912 = unpack2x16float(_e2899.x);
                    let _e2914 = unpack2x16float(_e2899.y);
                    let _e2916 = unpack2x16float(_e2899.z);
                    let _e2918 = unpack2x16float(_e2899.w);
                    let _e2920 = unpack2x16float(_e2903.x);
                    let _e2922 = unpack2x16float(_e2903.y);
                    let _e2924 = unpack2x16float(_e2903.z);
                    let _e2926 = unpack2x16float(_e2903.w);
                    let _e2928 = unpack2x16float(_e2907.x);
                    let _e2930 = unpack2x16float(_e2907.y);
                    let _e2932 = unpack2x16float(_e2907.z);
                    let _e2934 = unpack2x16float(_e2907.w);
                    let _e2936 = unpack2x16float(_e2910.x);
                    let _e2992 = ((((((((((vec3<f32>(_e2912.x, _e2912.y, _e2914.x) * 0.282095f) + (vec3<f32>(_e2914.y, _e2916.x, _e2916.y) * _e1990)) + (vec3<f32>(_e2918.x, _e2918.y, _e2920.x) * _e1991)) + (vec3<f32>(_e2920.y, _e2922.x, _e2922.y) * _e1992)) + (vec3<f32>(_e2924.x, _e2924.y, _e2926.x) * _e1994)) + (vec3<f32>(_e2926.y, _e2928.x, _e2928.y) * _e1996)) + (vec3<f32>(_e2930.x, _e2930.y, _e2932.x) * _e2000)) + (vec3<f32>(_e2932.y, _e2934.x, _e2934.y) * _e2001)) + (vec3<f32>(_e2936.x, _e2936.y, unpack2x16float(_e2910.y).x) * _e2005)) * _e2896);
                    let _e2999 = min((_e1987 + vec3<i32>(1i, 1i, 1i)), _e2006);
                    let _e3008 = (_e1957 + ((_e2999.x + (_e1983.x * (_e2999.y + (_e1983.y * _e2999.z)))) * 4i));
                    let _e3015 = ((((((vec3<f32>(_e2999) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e1946) * _e1920) * 2f) - _e1920) - _e1919);
                    let _e3021 = (dot((_e3015 * inverseSqrt(max(dot(_e3015, _e3015), 0.0000000001f))), _e1961) + 1f);
                    let _e3027 = (_e3008 + 3i);
                    let _e3031 = global_3.member[_e3027][1u];
                    let _e3036 = (((_e2460 * _e1989.z) * ((0.25f * (_e3021 * _e3021)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3031).y > 0.5f)));
                    let _e3039 = global_3.member[_e3008];
                    let _e3043 = global_3.member[(_e3008 + 1i)];
                    let _e3047 = global_3.member[(_e3008 + 2i)];
                    let _e3050 = global_3.member[_e3027];
                    let _e3052 = unpack2x16float(_e3039.x);
                    let _e3054 = unpack2x16float(_e3039.y);
                    let _e3056 = unpack2x16float(_e3039.z);
                    let _e3058 = unpack2x16float(_e3039.w);
                    let _e3060 = unpack2x16float(_e3043.x);
                    let _e3062 = unpack2x16float(_e3043.y);
                    let _e3064 = unpack2x16float(_e3043.z);
                    let _e3066 = unpack2x16float(_e3043.w);
                    let _e3068 = unpack2x16float(_e3047.x);
                    let _e3070 = unpack2x16float(_e3047.y);
                    let _e3072 = unpack2x16float(_e3047.z);
                    let _e3074 = unpack2x16float(_e3047.w);
                    let _e3076 = unpack2x16float(_e3050.x);
                    let _e3132 = ((((((((((vec3<f32>(_e3052.x, _e3052.y, _e3054.x) * 0.282095f) + (vec3<f32>(_e3054.y, _e3056.x, _e3056.y) * _e1990)) + (vec3<f32>(_e3058.x, _e3058.y, _e3060.x) * _e1991)) + (vec3<f32>(_e3060.y, _e3062.x, _e3062.y) * _e1992)) + (vec3<f32>(_e3064.x, _e3064.y, _e3066.x) * _e1994)) + (vec3<f32>(_e3066.y, _e3068.x, _e3068.y) * _e1996)) + (vec3<f32>(_e3070.x, _e3070.y, _e3072.x) * _e2000)) + (vec3<f32>(_e3072.y, _e3074.x, _e3074.y) * _e2001)) + (vec3<f32>(_e3076.x, _e3076.y, unpack2x16float(_e3050.y).x) * _e2005)) * _e3036);
                    let _e3137 = (((((((vec4<f32>(_e2147.x, _e2147.y, _e2147.z, _e2051) + vec4<f32>(_e2288.x, _e2288.y, _e2288.z, _e2192)) + vec4<f32>(_e2430.x, _e2430.y, _e2430.z, _e2334)) + vec4<f32>(_e2571.x, _e2571.y, _e2571.z, _e2475)) + vec4<f32>(_e2712.x, _e2712.y, _e2712.z, _e2616)) + vec4<f32>(_e2852.x, _e2852.y, _e2852.z, _e2756)) + vec4<f32>(_e2992.x, _e2992.y, _e2992.z, _e2896)) + vec4<f32>(_e3132.x, _e3132.y, _e3132.z, _e3036));
                    phi_24328_ = _e1882;
                    if (_e3137.w > 0.00001f) {
                        phi_24328_ = mix(_e1882, ((max(_e3137.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3137.w)) * _e1951.z), vec3(_e1939));
                    }
                    let _e3149 = phi_24328_;
                    phi_24327_ = _e3149;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3151 = phi_24327_;
                    phi_23885_ = _e3151;
                    phi_23884_ = (_e1884 + 1i);
                }
            }
            let _e3154 = local_42;
            phi_23895_ = (_e1803 + ((_e1651 * (_e3154 - _e1875)) * _e1708));
        }
        let _e3160 = phi_23895_;
        let _e3163 = global.member_13[3u];
        phi_23894_ = _e3160;
        if (_e3163 > 0.5f) {
            let _e3166 = global.member_11;
            let _e3171 = global.member_11[3u];
            let _e3173 = global_20;
            let _e3176 = global.member_12;
            let _e3181 = global.member_13;
            let _e3184 = clamp(floor((_e3173.xy * _e3176.xy)), vec2<f32>(0f, 0f), (_e3181.xy - vec2<f32>(1f, 1f)));
            let _e3189 = global.member_12[2u];
            let _e3193 = global.member_12[3u];
            let _e3198 = global.member_13[2u];
            let _e3203 = global.member_13[1u];
            let _e3209 = global.member_13[0u];
            let _e3213 = u32(((((clamp(floor(((log2(max((dot(_e3166.xyz, _e1226) + _e3171), 0.000001f)) * _e3189) + _e3193)), 0f, (_e3198 - 1f)) * _e3203) + _e3184.y) * _e3209) + _e3184.x));
            let _e3220 = global_21.member[(_e3213 >> bitcast<u32>(2i))][(_e3213 & 3u)];
            let _e3221 = (_e3220 & 65535u);
            phi_23896_ = _e3160;
            phi_23892_ = _e3221;
            loop {
                let _e3225 = phi_23896_;
                let _e3227 = phi_23892_;
                local_61 = _e3225;
                if (_e3227 < (_e3221 + (_e3220 >> bitcast<u32>(16i)))) {
                    let _e3230 = (_e3227 / 3u);
                    let _e3237 = global_22.member[(_e3230 >> bitcast<u32>(2i))][(_e3230 & 3u)];
                    let _e3243 = ((_e3237 >> bitcast<u32>(((_e3227 - (_e3230 * 3u)) * 10u))) & 1023u);
                    let _e3246 = global_16.member[_e3243];
                    let _e3248 = (_e3246.xyz - _e1226);
                    let _e3249 = dot(_e3248, _e3248);
                    let _e3251 = (_e3249 * _e3246.w);
                    let _e3254 = clamp((1f - (_e3251 * _e3251)), 0f, 1f);
                    let _e3257 = (_e3248 * inverseSqrt(max(_e3249, 0.00000001f)));
                    let _e3260 = global_18.member[_e3243];
                    let _e3263 = global_19.member[_e3243];
                    let _e3271 = clamp(((dot(-(_e3257), _e3263.xyz) * _e3260.w) + _e3263.w), 0f, 1f);
                    let _e3278 = (_e3260.xyz * ((((_e3254 * _e3254) * _e3271) * _e3271) / max(_e3249, 0.0001f)));
                    phi_24255_ = _e3278;
                    if _e1236 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3282 = global.member_21[2u];
                                let _e3283 = u32(_e3282);
                                if (_e3243 < _e3283) {
                                    let _e3287 = global.member_26[_e3243];
                                    let _e3290 = global.member_15[_e3243];
                                    let _e3299 = (_e3287.z * max((_e3290 * vec4<f32>(_e1226.x, _e1226.y, _e1226.z, 1f)).w, 0f));
                                    let _e3302 = global.member_25[0u];
                                    let _e3308 = global.member_25[1u];
                                    let _e3311 = ((_e1226 + (_e1233 * (_e3299 * _e3302))) + (_e3257 * (_e3299 * _e3308)));
                                    let _e3316 = (_e3290 * vec4<f32>(_e3311.x, _e3311.y, _e3311.z, 1f));
                                    if (_e3316.w <= 0f) {
                                        phi_24204_ = 1f;
                                        break;
                                    }
                                    let _e3321 = (_e3316.xyz / vec3(_e3316.w));
                                    let _e3323 = (_e3321.x < 0f);
                                    phi_10876_ = _e3323;
                                    if !(_e3323) {
                                        phi_10876_ = (_e3321.x > 1f);
                                    }
                                    let _e3327 = phi_10876_;
                                    phi_10883_ = _e3327;
                                    if !(_e3327) {
                                        phi_10883_ = (_e3321.y < 0f);
                                    }
                                    let _e3332 = phi_10883_;
                                    phi_10890_ = _e3332;
                                    if !(_e3332) {
                                        phi_10890_ = (_e3321.y > 1f);
                                    }
                                    let _e3337 = phi_10890_;
                                    phi_10897_ = _e3337;
                                    if !(_e3337) {
                                        phi_10897_ = (_e3321.z > 1f);
                                    }
                                    let _e3342 = phi_10897_;
                                    if _e3342 {
                                        phi_24204_ = 1f;
                                        break;
                                    }
                                    let _e3345 = _e3287.xy;
                                    let _e3347 = global.member_23;
                                    let _e3348 = _e3347.zw;
                                    let _e3350 = global.member_22;
                                    let _e3351 = _e3350.xy;
                                    let _e3352 = (_e3351 * 0.5f);
                                    let _e3354 = (_e3345 + (_e3321.xy * _e3348));
                                    let _e3355 = (_e3345 + _e3352);
                                    let _e3357 = ((_e3345 + _e3348) - _e3352);
                                    let _e3362 = vec4<f32>(_e3355.x, _e3355.y, _e3357.x, _e3357.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3366 = global.member_22[2u];
                                            let _e3367 = i32(_e3366);
                                            if (_e3367 <= 0i) {
                                                let _e3371 = clamp(_e3354, _e3362.xy, _e3362.zw);
                                                let _e3376 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3371.x, _e3371.y, _e3321.z).xy, _e3321.z);
                                                phi_24203_ = _e3376;
                                                break;
                                            }
                                            let _e3378 = ((_e3354 / _e3351) + vec2<f32>(0.5f, 0.5f));
                                            let _e3379 = floor(_e3378);
                                            let _e3380 = (_e3378 - _e3379);
                                            let _e3382 = (_e3367 == 1i);
                                            if _e3382 {
                                                let _e3383 = (_e3380 * 2f);
                                                local_16[0i] = (vec2<f32>(3f, 3f) - _e3383);
                                                local_16[1i] = (vec2<f32>(1f, 1f) + _e3383);
                                                let _e3389 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(2f, 2f) - _e3380) / _e3389) - vec2<f32>(1f, 1f));
                                                let _e3393 = local_16[1i];
                                                local_17[1i] = ((_e3380 / _e3393) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e3397 = (_e3380 * 3f);
                                                local_16[0i] = (vec2<f32>(4f, 4f) - _e3397);
                                                local_16[1i] = vec2<f32>(7f, 7f);
                                                local_16[2i] = (vec2<f32>(1f, 1f) + _e3397);
                                                let _e3405 = local_16[0i];
                                                local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3380 * 2f)) / _e3405) - vec2<f32>(2f, 2f));
                                                let _e3410 = local_16[1i];
                                                local_17[1i] = ((vec2<f32>(3f, 3f) + _e3380) / _e3410);
                                                let _e3413 = local_16[2i];
                                                local_17[2i] = ((_e3380 / _e3413) + vec2<f32>(2f, 2f));
                                            }
                                            let _e3418 = select(3i, 2i, _e3382);
                                            phi_24196_ = 0f;
                                            phi_24193_ = 0i;
                                            loop {
                                                let _e3420 = phi_24196_;
                                                let _e3422 = phi_24193_;
                                                local_43 = _e3420;
                                                if (_e3422 < _e3418) {
                                                    phi_24202_ = _e3420;
                                                    phi_24199_ = 0i;
                                                    loop {
                                                        let _e3425 = phi_24202_;
                                                        let _e3427 = phi_24199_;
                                                        local_59 = _e3425;
                                                        if (_e3427 < _e3418) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3431 = local_17[_e3427][0u];
                                                            let _e3434 = local_17[_e3422][1u];
                                                            let _e3440 = clamp((_e3351 * ((_e3379 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3431, _e3434))), _e3362.xy, _e3362.zw);
                                                            let _e3443 = local_16[_e3427][0u];
                                                            let _e3446 = local_16[_e3422][1u];
                                                            let _e3452 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3440.x, _e3440.y, _e3321.z).xy, _e3321.z);
                                                            phi_24202_ = (_e3425 + ((_e3443 * _e3446) * _e3452));
                                                            phi_24199_ = (_e3427 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8338 = local_59;
                                                    phi_24196_ = _e8338;
                                                    phi_24193_ = (_e3422 + 1i);
                                                }
                                            }
                                            let _e3458 = local_43;
                                            phi_24203_ = (_e3458 * select(0.0069444445f, 0.0625f, _e3382));
                                            break;
                                        }
                                    }
                                    let _e3461 = phi_24203_;
                                    phi_24204_ = _e3461;
                                    break;
                                }
                                let _e3462 = (_e3243 - _e3283);
                                let _e3465 = global.member_21[3u];
                                if (_e3462 >= u32(_e3465)) {
                                    phi_24204_ = 1f;
                                    break;
                                }
                                let _e3470 = global.member_27[_e3462];
                                let _e3473 = global.member_28[_e3462];
                                let _e3475 = _e3470.xyz;
                                let _e3478 = (_e3470.w * length((_e1226 - _e3475)));
                                let _e3481 = global.member_25[0u];
                                let _e3487 = global.member_25[1u];
                                let _e3491 = (((_e1226 + (_e1233 * (_e3478 * _e3481))) + (_e3257 * (_e3478 * _e3487))) - _e3475);
                                let _e3492 = abs(_e3491);
                                let _e3495 = (_e3492.x >= _e3492.y);
                                phi_10967_ = _e3495;
                                if _e3495 {
                                    phi_10967_ = (_e3492.x >= _e3492.z);
                                }
                                let _e3499 = phi_10967_;
                                if _e3499 {
                                    phi_24180_ = select(1i, 0i, (_e3491.x > 0f));
                                    phi_24178_ = _e3492.x;
                                } else {
                                    let _e3504 = (_e3492.y >= _e3492.z);
                                    if _e3504 {
                                        phi_24181_ = select(3i, 2i, (_e3491.y > 0f));
                                    } else {
                                        phi_24181_ = select(5i, 4i, (_e3491.z > 0f));
                                    }
                                    let _e3512 = phi_24181_;
                                    phi_24180_ = _e3512;
                                    phi_24178_ = select(_e3492.z, _e3492.y, _e3504);
                                }
                                let _e3515 = phi_24180_;
                                let _e3517 = phi_24178_;
                                if (_e3517 <= 0f) {
                                    phi_24204_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3520 = local_18[_e3515];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3523 = local_19[_e3515];
                                let _e3528 = global.member_24[2u];
                                let _e3531 = (vec2<f32>(dot(_e3491, _e3520), dot(_e3491, _e3523)) / vec2((_e3517 * _e3528)));
                                let _e3535 = (_e3473.z + (_e3473.w / _e3517));
                                if (_e3535 > 1f) {
                                    phi_24204_ = 1f;
                                    break;
                                }
                                let _e3550 = global.member_24;
                                let _e3551 = _e3550.xy;
                                let _e3553 = (_e3473.xy + (vec2<f32>(f32((_e3515 - (i32(floor((f32(_e3515) / f32(3i)))) * 3i))), f32((_e3515 / 3i))) * _e3551));
                                let _e3562 = global.member_22;
                                let _e3563 = _e3562.xy;
                                let _e3564 = (_e3563 * 0.5f);
                                let _e3566 = (_e3553 + (vec2<f32>((0.5f + (0.5f * _e3531.x)), (0.5f - (0.5f * _e3531.y))) * _e3551));
                                let _e3567 = (_e3553 + _e3564);
                                let _e3569 = ((_e3553 + _e3551) - _e3564);
                                let _e3574 = vec4<f32>(_e3567.x, _e3567.y, _e3569.x, _e3569.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3578 = global.member_22[2u];
                                        let _e3579 = i32(_e3578);
                                        if (_e3579 <= 0i) {
                                            let _e3583 = clamp(_e3566, _e3574.xy, _e3574.zw);
                                            let _e3588 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3583.x, _e3583.y, _e3535).xy, _e3535);
                                            phi_24192_ = _e3588;
                                            break;
                                        }
                                        let _e3590 = ((_e3566 / _e3563) + vec2<f32>(0.5f, 0.5f));
                                        let _e3591 = floor(_e3590);
                                        let _e3592 = (_e3590 - _e3591);
                                        let _e3594 = (_e3579 == 1i);
                                        if _e3594 {
                                            let _e3595 = (_e3592 * 2f);
                                            local_14[0i] = (vec2<f32>(3f, 3f) - _e3595);
                                            local_14[1i] = (vec2<f32>(1f, 1f) + _e3595);
                                            let _e3601 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(2f, 2f) - _e3592) / _e3601) - vec2<f32>(1f, 1f));
                                            let _e3605 = local_14[1i];
                                            local_15[1i] = ((_e3592 / _e3605) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e3609 = (_e3592 * 3f);
                                            local_14[0i] = (vec2<f32>(4f, 4f) - _e3609);
                                            local_14[1i] = vec2<f32>(7f, 7f);
                                            local_14[2i] = (vec2<f32>(1f, 1f) + _e3609);
                                            let _e3617 = local_14[0i];
                                            local_15[0i] = (((vec2<f32>(3f, 3f) - (_e3592 * 2f)) / _e3617) - vec2<f32>(2f, 2f));
                                            let _e3622 = local_14[1i];
                                            local_15[1i] = ((vec2<f32>(3f, 3f) + _e3592) / _e3622);
                                            let _e3625 = local_14[2i];
                                            local_15[2i] = ((_e3592 / _e3625) + vec2<f32>(2f, 2f));
                                        }
                                        let _e3630 = select(3i, 2i, _e3594);
                                        phi_24185_ = 0f;
                                        phi_24182_ = 0i;
                                        loop {
                                            let _e3632 = phi_24185_;
                                            let _e3634 = phi_24182_;
                                            local_44 = _e3632;
                                            if (_e3634 < _e3630) {
                                                phi_24191_ = _e3632;
                                                phi_24188_ = 0i;
                                                loop {
                                                    let _e3637 = phi_24191_;
                                                    let _e3639 = phi_24188_;
                                                    local_60 = _e3637;
                                                    if (_e3639 < _e3630) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3643 = local_15[_e3639][0u];
                                                        let _e3646 = local_15[_e3634][1u];
                                                        let _e3652 = clamp((_e3563 * ((_e3591 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3643, _e3646))), _e3574.xy, _e3574.zw);
                                                        let _e3655 = local_14[_e3639][0u];
                                                        let _e3658 = local_14[_e3634][1u];
                                                        let _e3664 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3652.x, _e3652.y, _e3535).xy, _e3535);
                                                        phi_24191_ = (_e3637 + ((_e3655 * _e3658) * _e3664));
                                                        phi_24188_ = (_e3639 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8350 = local_60;
                                                phi_24185_ = _e8350;
                                                phi_24182_ = (_e3634 + 1i);
                                            }
                                        }
                                        let _e3670 = local_44;
                                        phi_24192_ = (_e3670 * select(0.0069444445f, 0.0625f, _e3594));
                                        break;
                                    }
                                }
                                let _e3673 = phi_24192_;
                                phi_24204_ = _e3673;
                                break;
                            }
                        }
                        let _e3675 = phi_24204_;
                        phi_24255_ = (_e3278 * _e3675);
                    }
                    let _e3678 = phi_24255_;
                    let _e3679 = dot(_e1218, _e3257);
                    local_58 = (_e3225 + (((_e1651 * max(_e3679, 0f)) * _e3678) + (_e3678 * ((pow(max(dot(_e1218, normalize((_e3257 + _e1228))), 0f), _e1717) * _e1721) * step(0f, _e3679)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8330 = local_58;
                    phi_23896_ = _e8330;
                    phi_23892_ = (_e3227 + bitcast<u32>(1i));
                }
            }
            let _e8360 = local_61;
            phi_23894_ = _e8360;
        }
        let _e3697 = phi_23894_;
        phi_23893_ = _e3697;
    } else {
        if _e295 {
            phi_23059_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e445.x > 0f) {
                let _e3702 = textureSampleGrad(global_30, global_5, _e443, _e441.xy, _e441.zw);
                phi_23059_ = (_e3702 * _e445.x);
            }
            let _e3705 = phi_23059_;
            phi_23073_ = _e3705;
            if (_e445.y > 0f) {
                let _e3710 = textureSampleGrad(global_30, global_5, _e439, _e437.xy, _e437.zw);
                phi_23073_ = (_e3705 + (_e3710 * _e445.y));
            }
            let _e3714 = phi_23073_;
            phi_23074_ = _e3714;
            if (_e445.z > 0f) {
                let _e3719 = textureSampleGrad(global_30, global_5, _e435, _e433.xy, _e433.zw);
                phi_23074_ = (_e3714 + (_e3719 * _e445.z));
            }
            let _e3723 = phi_23074_;
            phi_23075_ = _e3723;
        } else {
            let _e3724 = textureSample(global_30, global_5, _e291);
            phi_23075_ = _e3724;
        }
        let _e3726 = phi_23075_;
        let _e3729 = global_8.member_4[0u];
        let _e3733 = global_31[1u];
        let _e3735 = clamp(((_e3729 * _e3726.z) * _e3733), 0f, 1f);
        let _e3738 = global_8.member_4[1u];
        let _e3742 = global_31[0u];
        let _e3744 = clamp(((_e3738 * _e3726.y) * _e3742), 0.045f, 1f);
        phi_23191_ = _e3735;
        phi_23178_ = _e3744;
        if (_e895 > 0f) {
            phi_23191_ = mix(_e3735, _e893.y, _e895);
            phi_23178_ = mix(_e3744, max(_e893.x, 0.045f), _e895);
        }
        let _e3752 = phi_23191_;
        let _e3754 = phi_23178_;
        let _e3755 = (_e3754 * _e3754);
        let _e3757 = (_e1651 * (1f - _e3752));
        let _e3759 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1651, vec3(_e3752));
        let _e3760 = (_e1209 > 0f);
        phi_23227_ = _e1218;
        if _e3760 {
            let _e3761 = dpdx(_e1226);
            let _e3762 = dpdy(_e1226);
            let _e3763 = cross(_e3761, _e3762);
            phi_23228_ = _e1218;
            if (dot(_e3763, _e3763) > 0.00000000000000000001f) {
                phi_23228_ = normalize(((normalize(_e3763) * select(1f, -1f, (dot(_e3763, _e1228) < 0f))) + (_e1218 - _e899)));
            }
            let _e3775 = phi_23228_;
            phi_23227_ = _e3775;
        }
        let _e3777 = phi_23227_;
        let _e3779 = max(dot(_e3777, _e1228), 0.0001f);
        let _e3782 = dot(_e3777, _e1222);
        let _e3783 = clamp(_e3782, 0f, 1f);
        let _e3785 = clamp(dot(_e3777, _e1230), 0f, 1f);
        let _e3787 = clamp(dot(_e1228, _e1230), 0f, 1f);
        phi_23232_ = _e3779;
        phi_23231_ = _e3787;
        if _e3760 {
            phi_23232_ = max(_e3779, 0.5f);
            phi_23231_ = max(_e3787, 0.5f);
        }
        let _e3791 = phi_23232_;
        let _e3793 = phi_23231_;
        let _e3796 = (vec3<f32>(1f, 1f, 1f) - _e3759);
        let _e3798 = (_e3759 + (_e3796 * pow((1f - _e3793), 5f)));
        let _e3799 = (_e3755 * _e3755);
        let _e3801 = (_e3799 - 1f);
        let _e3803 = (((_e3785 * _e3785) * _e3801) + 1f);
        let _e3808 = (1f - _e3799);
        let _e3811 = sqrt((((_e3791 * _e3791) * _e3808) + _e3799));
        let _e3830 = ((((((vec3<f32>(1f, 1f, 1f) - _e3798) * _e3757) * clamp(dot(_e1218, _e1222), 0f, 1f)) + (((_e3798 * ((_e3799 / ((3.1415927f * _e3803) * _e3803)) * (0.5f / max(((_e3783 * _e3811) + (_e3791 * sqrt((((_e3783 * _e3783) * _e3808) + _e3799)))), 0.00001f)))) * 3.1415927f) * _e3783)) * _e1658) * _e1649);
        phi_23354_ = _e3830;
        if _e3760 {
            phi_23354_ = (_e3830 + (((((_e3757 * _e1658) * _e1649) * _e1209) * clamp(-(_e3782), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1228), _e1222), 0f, 1f), 3f)))));
        }
        let _e3846 = phi_23354_;
        let _e3849 = global.member_29[0u];
        let _e3850 = (_e3849 > 0.5f);
        if _e3850 {
            let _e3855 = textureSample(global_6, global_7, (((vec2<f32>(_e3791, _e3754) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3858 = global.member_29;
            let _e3865 = ((_e3858.z * _e1218.x) - (_e3858.w * _e1218.z));
            let _e3869 = ((_e3858.w * _e1218.x) + (_e3858.z * _e1218.z));
            let _e3873 = (1.092548f * _e3865);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1218.y), (0.488603f * _e3869), (0.488603f * _e3865), (_e3873 * _e1218.y), ((1.092548f * _e1218.y) * _e3869), (0.315392f * (((3f * _e3869) * _e3869) - 1f)), (_e3873 * _e3869), (0.546274f * ((_e3865 * _e3865) - (_e1218.y * _e1218.y))));
            phi_23258_ = vec3<f32>(0f, 0f, 0f);
            phi_23257_ = 0i;
            loop {
                let _e3888 = phi_23258_;
                let _e3890 = phi_23257_;
                local_45 = _e3888;
                if (_e3890 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3894 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e3890, 0i)), 0i);
                    let _e3897 = local_13[_e3890];
                    phi_23258_ = (_e3888 + (_e3894.xyz * _e3897));
                    phi_23257_ = (_e3890 + 1i);
                }
            }
            let _e3902 = local_45;
            let _e3906 = global.member_29[1u];
            let _e3909 = reflect(-(_e1228), _e3777);
            let _e3926 = vec2<f32>(((atan2(((_e3858.z * _e3909.x) - (_e3858.w * _e3909.z)), -(((_e3858.w * _e3909.x) + (_e3858.z * _e3909.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3909.y, -1f, 1f)) * 0.31830987f));
            let _e3927 = (_e3754 * 5f);
            let _e3929 = min(i32(_e3927), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3931 = local_11[_e3929];
            let _e3935 = ((_e3926 * vec2<f32>(_e3931.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3936 = floor(_e3935);
            let _e3937 = (_e3935 - _e3936);
            let _e3939 = i32(_e3936.x);
            let _e3941 = i32(_e3936.y);
            phi_23261_ = _e3939;
            if (_e3939 < 0i) {
                phi_23261_ = (_e3939 + _e3931.z);
            }
            let _e3946 = phi_23261_;
            phi_23262_ = _e3946;
            if (_e3946 >= _e3931.z) {
                phi_23262_ = (_e3946 - _e3931.z);
            }
            let _e3951 = phi_23262_;
            let _e3952 = (_e3951 + 1i);
            let _e3954 = select(_e3952, 0i, (_e3952 == _e3931.z));
            let _e3958 = min((_e3941 + 1i), (_e3931.w - 1i));
            let _e3959 = max(_e3941, 0i);
            let _e3960 = _e3931.xy;
            let _e3963 = textureLoad(global_4, (_e3960 + vec2<i32>(_e3951, _e3959)), 0i);
            let _e3967 = textureLoad(global_4, (_e3960 + vec2<i32>(_e3954, _e3959)), 0i);
            let _e3971 = textureLoad(global_4, (_e3960 + vec2<i32>(_e3951, _e3958)), 0i);
            let _e3975 = textureLoad(global_4, (_e3960 + vec2<i32>(_e3954, _e3958)), 0i);
            let _e3978 = vec3(_e3937.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3986 = local_12[(_e3929 + 1i)];
            let _e3990 = ((_e3926 * vec2<f32>(_e3986.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3991 = floor(_e3990);
            let _e3992 = (_e3990 - _e3991);
            let _e3994 = i32(_e3991.x);
            let _e3996 = i32(_e3991.y);
            phi_23268_ = _e3994;
            if (_e3994 < 0i) {
                phi_23268_ = (_e3994 + _e3986.z);
            }
            let _e4001 = phi_23268_;
            phi_23269_ = _e4001;
            if (_e4001 >= _e3986.z) {
                phi_23269_ = (_e4001 - _e3986.z);
            }
            let _e4006 = phi_23269_;
            let _e4007 = (_e4006 + 1i);
            let _e4009 = select(_e4007, 0i, (_e4007 == _e3986.z));
            let _e4013 = min((_e3996 + 1i), (_e3986.w - 1i));
            let _e4014 = max(_e3996, 0i);
            let _e4015 = _e3986.xy;
            let _e4018 = textureLoad(global_4, (_e4015 + vec2<i32>(_e4006, _e4014)), 0i);
            let _e4022 = textureLoad(global_4, (_e4015 + vec2<i32>(_e4009, _e4014)), 0i);
            let _e4026 = textureLoad(global_4, (_e4015 + vec2<i32>(_e4006, _e4013)), 0i);
            let _e4030 = textureLoad(global_4, (_e4015 + vec2<i32>(_e4009, _e4013)), 0i);
            let _e4033 = vec3(_e3992.x);
            phi_23312_ = (max(_e3902, vec3<f32>(0f, 0f, 0f)) * _e3906);
            phi_23300_ = _e3855.xy;
            phi_23276_ = (mix(mix(mix(_e3963.xyz, _e3967.xyz, _e3978), mix(_e3971.xyz, _e3975.xyz, _e3978), vec3(_e3937.y)), mix(mix(_e4018.xyz, _e4022.xyz, _e4033), mix(_e4026.xyz, _e4030.xyz, _e4033), vec3(_e3992.y)), vec3((_e3927 - f32(_e3929)))) * _e3906);
        } else {
            let _e4045 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3754) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4058 = global.member_9;
            let _e4059 = _e4058.xyz;
            let _e4061 = global.member_8;
            let _e4062 = _e4061.xyz;
            let _e4070 = global.member_8[3u];
            let _e4071 = (mix(_e4059, _e4062, vec3(((_e1218.y * 0.5f) + 0.5f))) * _e4070);
            phi_23312_ = _e4071;
            phi_23300_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4045.x * _e4045.x), exp2((-9.28f * _e3791))) * _e4045.x) + _e4045.y)) + _e4045.zw);
            phi_23276_ = mix((mix(_e4059, _e4062, vec3(((reflect(-(_e1228), _e3777).y * 0.5f) + 0.5f))) * _e4070), _e4071, vec3(_e3754));
        }
        let _e4083 = phi_23312_;
        let _e4085 = phi_23300_;
        let _e4087 = phi_23276_;
        phi_4759_ = _e1662;
        if _e1662 {
            let _e4090 = global.member_33[2u];
            phi_4759_ = (_e4090 > 0.5f);
        }
        let _e4093 = phi_4759_;
        phi_23321_ = _e4087;
        if _e4093 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4096 = global.member_31;
                    let _e4097 = _e4096.xyz;
                    let _e4100 = global.member_33[0u];
                    let _e4105 = global.member_31[3u];
                    let _e4114 = global.member_32[1u];
                    let _e4120 = global.member_32[0u];
                    let _e4123 = (((_e4120 * (1f - smoothstep((_e4100 * 0.5f), _e4100, abs((dot(_e4097, _e1226) - _e4105))))) * smoothstep(0.5f, 0.9f, dot(_e1233, _e4097))) * (1f - smoothstep((_e4114 * 0.5f), _e4114, _e3754)));
                    if (_e4123 <= 0f) {
                        phi_23297_ = _e4087;
                        break;
                    }
                    let _e4130 = global.member_32[3u];
                    let _e4132 = (_e1226 + ((_e1218 - (_e4097 * dot(_e1218, _e4097))) * _e4130));
                    let _e4134 = global.member_30;
                    let _e4139 = (_e4134 * vec4<f32>(_e4132.x, _e4132.y, _e4132.z, 1f));
                    let _e4151 = global.member_32[2u];
                    phi_23296_ = 0f;
                    phi_23295_ = vec3<f32>(0f, 0f, 0f);
                    phi_23294_ = 0i;
                    loop {
                        let _e4154 = phi_23296_;
                        let _e4156 = phi_23295_;
                        let _e4158 = phi_23294_;
                        local_46 = _e4156;
                        local_47 = _e4154;
                        if (_e4158 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4160 = f32(_e4158);
                            let _e4165 = (_e4160 * 2.3999631f);
                            let _e4169 = global.member_33[1u];
                            let _e4174 = ((((vec2<f32>(_e4139.x, -(_e4139.y)) / vec2(_e4139.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4165) * _e4169), sin(_e4165)) * (sqrt(((_e4160 + 0.5f) * 0.083333336f)) * (_e4151 * _e3754))));
                            let _e4176 = min(_e4174, (vec2<f32>(1f, 1f) - _e4174));
                            let _e4180 = smoothstep(0f, 0.04f, min(_e4176.x, _e4176.y));
                            let _e4182 = textureSampleLevel(global_23, global_5, clamp(_e4174, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4183 = _e4182.xyz;
                            phi_23296_ = (_e4154 + (_e4182.w * _e4180));
                            phi_23295_ = (_e4156 + ((_e4183 / (vec3<f32>(1f, 1f, 1f) - min(_e4183, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4180));
                            phi_23294_ = (_e4158 + 1i);
                        }
                    }
                    let _e4194 = local_46;
                    let _e4197 = local_47;
                    phi_23297_ = mix(_e4087, ((_e4194 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4087 * (1f - (_e4197 * 0.083333336f)))), vec3(_e4123));
                    break;
                }
            }
            let _e4205 = phi_23297_;
            phi_23321_ = _e4205;
        }
        let _e4207 = phi_23321_;
        let _e4212 = ((_e3759 * _e4085.x) + vec3(_e4085.y));
        let _e4214 = ((vec3<f32>(1f, 1f, 1f) - _e4212) * _e3757);
        let _e4219 = (_e3846 + (((_e4214 * _e4083) + (_e4212 * _e4207)) * _e1708));
        let _e4222 = global.member_34[0u];
        let _e4225 = global.member_34[1u];
        phi_23827_ = _e4219;
        if ((_e4222 + _e4225) > 0.5f) {
            if (_e4225 > 0.5f) {
                phi_23361_ = _e4083;
                phi_23360_ = 0i;
                loop {
                    let _e4232 = phi_23361_;
                    let _e4234 = phi_23360_;
                    local_62 = _e4232;
                    if (_e4234 < i32(_e4225)) {
                        let _e4237 = (8i * (i32(_e4222) + _e4234));
                        let _e4241 = global_3.member[(_e4237 + 3i)];
                        let _e4242 = bitcast<vec4<f32>>(_e4241);
                        let _e4245 = global_3.member[_e4237];
                        let _e4246 = bitcast<vec4<f32>>(_e4245);
                        let _e4250 = global_3.member[(_e4237 + 1i)];
                        let _e4251 = bitcast<vec4<f32>>(_e4250);
                        let _e4255 = global_3.member[(_e4237 + 2i)];
                        let _e4256 = bitcast<vec4<f32>>(_e4255);
                        let _e4257 = _e4246.xyz;
                        let _e4261 = _e4251.xyz;
                        let _e4265 = _e4256.xyz;
                        let _e4269 = vec3<f32>((dot(_e4257, _e1226) + _e4246.w), (dot(_e4261, _e1226) + _e4251.w), (dot(_e4265, _e1226) + _e4256.w));
                        let _e4270 = _e4242.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4274 = (_e4270 - abs(_e4269));
                                let _e4279 = min(_e4274.x, min(_e4274.y, _e4274.z));
                                if (_e4279 <= 0f) {
                                    phi_23861_ = 0f;
                                    break;
                                }
                                if (_e4242.w <= 0f) {
                                    phi_23861_ = 1f;
                                    break;
                                }
                                let _e4283 = min((_e4279 / _e4242.w), 1f);
                                phi_23861_ = ((_e4283 * _e4283) * (3f - (2f * _e4283)));
                                break;
                            }
                        }
                        let _e4289 = phi_23861_;
                        if (_e4289 <= 0f) {
                            phi_24297_ = _e4232;
                            continue;
                        }
                        let _e4294 = global_3.member[(_e4237 + 4i)];
                        let _e4296 = bitcast<vec4<f32>>(_e4294).xyz;
                        let _e4300 = global_3.member[(_e4237 + 5i)];
                        let _e4301 = bitcast<vec4<f32>>(_e4300);
                        let _e4306 = global_3.member[(_e4237 + 6i)][0u];
                        let _e4307 = bitcast<i32>(_e4306);
                        let _e4308 = dot(_e4257, _e1218);
                        let _e4309 = dot(_e4261, _e1218);
                        let _e4310 = dot(_e4265, _e1218);
                        let _e4311 = vec3<f32>(_e4308, _e4309, _e4310);
                        let _e4317 = ((_e1226 + (_e1218 * _e4301.x)) + (_e1228 * _e4301.y));
                        let _e4332 = clamp(((((vec3<f32>((dot(_e4257, _e4317) + _e4246.w), (dot(_e4261, _e4317) + _e4251.w), (dot(_e4265, _e4317) + _e4256.w)) + _e4270) / max((_e4270 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4296) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4296 - vec3<f32>(1f, 1f, 1f)));
                        let _e4333 = vec3<i32>(_e4296);
                        let _e4337 = min(vec3<i32>(_e4332), max((_e4333 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4339 = (_e4332 - vec3<f32>(_e4337));
                        let _e4340 = (0.488603f * _e4309);
                        let _e4341 = (0.488603f * _e4310);
                        let _e4342 = (0.488603f * _e4308);
                        let _e4343 = (1.092548f * _e4308);
                        let _e4344 = (_e4343 * _e4309);
                        let _e4346 = ((1.092548f * _e4309) * _e4310);
                        let _e4350 = (0.315392f * (((3f * _e4310) * _e4310) - 1f));
                        let _e4351 = (_e4343 * _e4310);
                        let _e4355 = (0.546274f * ((_e4308 * _e4308) - (_e4309 * _e4309)));
                        let _e4356 = (_e4333 - vec3<i32>(1i, 1i, 1i));
                        let _e4357 = min(_e4337, _e4356);
                        let _e4368 = (_e4307 + ((_e4357.x + (_e4333.x * (_e4357.y + (_e4333.y * _e4357.z)))) * 4i));
                        let _e4369 = (vec3<f32>(1f, 1f, 1f) - _e4339);
                        let _e4376 = ((((((vec3<f32>(_e4357) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4296) * _e4270) * 2f) - _e4270) - _e4269);
                        let _e4382 = (dot((_e4376 * inverseSqrt(max(dot(_e4376, _e4376), 0.0000000001f))), _e4311) + 1f);
                        let _e4385 = (_e4369.x * _e4369.y);
                        let _e4392 = (_e4368 + 3i);
                        let _e4396 = global_3.member[_e4392][1u];
                        let _e4401 = (((_e4385 * _e4369.z) * ((0.25f * (_e4382 * _e4382)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4396).y > 0.5f)));
                        let _e4404 = global_3.member[_e4368];
                        let _e4408 = global_3.member[(_e4368 + 1i)];
                        let _e4412 = global_3.member[(_e4368 + 2i)];
                        let _e4415 = global_3.member[_e4392];
                        let _e4417 = unpack2x16float(_e4404.x);
                        let _e4419 = unpack2x16float(_e4404.y);
                        let _e4421 = unpack2x16float(_e4404.z);
                        let _e4423 = unpack2x16float(_e4404.w);
                        let _e4425 = unpack2x16float(_e4408.x);
                        let _e4427 = unpack2x16float(_e4408.y);
                        let _e4429 = unpack2x16float(_e4408.z);
                        let _e4431 = unpack2x16float(_e4408.w);
                        let _e4433 = unpack2x16float(_e4412.x);
                        let _e4435 = unpack2x16float(_e4412.y);
                        let _e4437 = unpack2x16float(_e4412.z);
                        let _e4439 = unpack2x16float(_e4412.w);
                        let _e4441 = unpack2x16float(_e4415.x);
                        let _e4497 = ((((((((((vec3<f32>(_e4417.x, _e4417.y, _e4419.x) * 0.282095f) + (vec3<f32>(_e4419.y, _e4421.x, _e4421.y) * _e4340)) + (vec3<f32>(_e4423.x, _e4423.y, _e4425.x) * _e4341)) + (vec3<f32>(_e4425.y, _e4427.x, _e4427.y) * _e4342)) + (vec3<f32>(_e4429.x, _e4429.y, _e4431.x) * _e4344)) + (vec3<f32>(_e4431.y, _e4433.x, _e4433.y) * _e4346)) + (vec3<f32>(_e4435.x, _e4435.y, _e4437.x) * _e4350)) + (vec3<f32>(_e4437.y, _e4439.x, _e4439.y) * _e4351)) + (vec3<f32>(_e4441.x, _e4441.y, unpack2x16float(_e4415.y).x) * _e4355)) * _e4401);
                        let _e4503 = min((_e4337 + vec3<i32>(1i, 0i, 0i)), _e4356);
                        let _e4512 = (_e4307 + ((_e4503.x + (_e4333.x * (_e4503.y + (_e4333.y * _e4503.z)))) * 4i));
                        let _e4519 = ((((((vec3<f32>(_e4503) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4296) * _e4270) * 2f) - _e4270) - _e4269);
                        let _e4525 = (dot((_e4519 * inverseSqrt(max(dot(_e4519, _e4519), 0.0000000001f))), _e4311) + 1f);
                        let _e4527 = (_e4339.x * _e4369.y);
                        let _e4533 = (_e4512 + 3i);
                        let _e4537 = global_3.member[_e4533][1u];
                        let _e4542 = (((_e4527 * _e4369.z) * ((0.25f * (_e4525 * _e4525)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4537).y > 0.5f)));
                        let _e4545 = global_3.member[_e4512];
                        let _e4549 = global_3.member[(_e4512 + 1i)];
                        let _e4553 = global_3.member[(_e4512 + 2i)];
                        let _e4556 = global_3.member[_e4533];
                        let _e4558 = unpack2x16float(_e4545.x);
                        let _e4560 = unpack2x16float(_e4545.y);
                        let _e4562 = unpack2x16float(_e4545.z);
                        let _e4564 = unpack2x16float(_e4545.w);
                        let _e4566 = unpack2x16float(_e4549.x);
                        let _e4568 = unpack2x16float(_e4549.y);
                        let _e4570 = unpack2x16float(_e4549.z);
                        let _e4572 = unpack2x16float(_e4549.w);
                        let _e4574 = unpack2x16float(_e4553.x);
                        let _e4576 = unpack2x16float(_e4553.y);
                        let _e4578 = unpack2x16float(_e4553.z);
                        let _e4580 = unpack2x16float(_e4553.w);
                        let _e4582 = unpack2x16float(_e4556.x);
                        let _e4638 = ((((((((((vec3<f32>(_e4558.x, _e4558.y, _e4560.x) * 0.282095f) + (vec3<f32>(_e4560.y, _e4562.x, _e4562.y) * _e4340)) + (vec3<f32>(_e4564.x, _e4564.y, _e4566.x) * _e4341)) + (vec3<f32>(_e4566.y, _e4568.x, _e4568.y) * _e4342)) + (vec3<f32>(_e4570.x, _e4570.y, _e4572.x) * _e4344)) + (vec3<f32>(_e4572.y, _e4574.x, _e4574.y) * _e4346)) + (vec3<f32>(_e4576.x, _e4576.y, _e4578.x) * _e4350)) + (vec3<f32>(_e4578.y, _e4580.x, _e4580.y) * _e4351)) + (vec3<f32>(_e4582.x, _e4582.y, unpack2x16float(_e4556.y).x) * _e4355)) * _e4542);
                        let _e4645 = min((_e4337 + vec3<i32>(0i, 1i, 0i)), _e4356);
                        let _e4654 = (_e4307 + ((_e4645.x + (_e4333.x * (_e4645.y + (_e4333.y * _e4645.z)))) * 4i));
                        let _e4661 = ((((((vec3<f32>(_e4645) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4296) * _e4270) * 2f) - _e4270) - _e4269);
                        let _e4667 = (dot((_e4661 * inverseSqrt(max(dot(_e4661, _e4661), 0.0000000001f))), _e4311) + 1f);
                        let _e4669 = (_e4369.x * _e4339.y);
                        let _e4675 = (_e4654 + 3i);
                        let _e4679 = global_3.member[_e4675][1u];
                        let _e4684 = (((_e4669 * _e4369.z) * ((0.25f * (_e4667 * _e4667)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4679).y > 0.5f)));
                        let _e4687 = global_3.member[_e4654];
                        let _e4691 = global_3.member[(_e4654 + 1i)];
                        let _e4695 = global_3.member[(_e4654 + 2i)];
                        let _e4698 = global_3.member[_e4675];
                        let _e4700 = unpack2x16float(_e4687.x);
                        let _e4702 = unpack2x16float(_e4687.y);
                        let _e4704 = unpack2x16float(_e4687.z);
                        let _e4706 = unpack2x16float(_e4687.w);
                        let _e4708 = unpack2x16float(_e4691.x);
                        let _e4710 = unpack2x16float(_e4691.y);
                        let _e4712 = unpack2x16float(_e4691.z);
                        let _e4714 = unpack2x16float(_e4691.w);
                        let _e4716 = unpack2x16float(_e4695.x);
                        let _e4718 = unpack2x16float(_e4695.y);
                        let _e4720 = unpack2x16float(_e4695.z);
                        let _e4722 = unpack2x16float(_e4695.w);
                        let _e4724 = unpack2x16float(_e4698.x);
                        let _e4780 = ((((((((((vec3<f32>(_e4700.x, _e4700.y, _e4702.x) * 0.282095f) + (vec3<f32>(_e4702.y, _e4704.x, _e4704.y) * _e4340)) + (vec3<f32>(_e4706.x, _e4706.y, _e4708.x) * _e4341)) + (vec3<f32>(_e4708.y, _e4710.x, _e4710.y) * _e4342)) + (vec3<f32>(_e4712.x, _e4712.y, _e4714.x) * _e4344)) + (vec3<f32>(_e4714.y, _e4716.x, _e4716.y) * _e4346)) + (vec3<f32>(_e4718.x, _e4718.y, _e4720.x) * _e4350)) + (vec3<f32>(_e4720.y, _e4722.x, _e4722.y) * _e4351)) + (vec3<f32>(_e4724.x, _e4724.y, unpack2x16float(_e4698.y).x) * _e4355)) * _e4684);
                        let _e4787 = min((_e4337 + vec3<i32>(1i, 1i, 0i)), _e4356);
                        let _e4796 = (_e4307 + ((_e4787.x + (_e4333.x * (_e4787.y + (_e4333.y * _e4787.z)))) * 4i));
                        let _e4803 = ((((((vec3<f32>(_e4787) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4296) * _e4270) * 2f) - _e4270) - _e4269);
                        let _e4809 = (dot((_e4803 * inverseSqrt(max(dot(_e4803, _e4803), 0.0000000001f))), _e4311) + 1f);
                        let _e4810 = (_e4339.x * _e4339.y);
                        let _e4816 = (_e4796 + 3i);
                        let _e4820 = global_3.member[_e4816][1u];
                        let _e4825 = (((_e4810 * _e4369.z) * ((0.25f * (_e4809 * _e4809)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4820).y > 0.5f)));
                        let _e4828 = global_3.member[_e4796];
                        let _e4832 = global_3.member[(_e4796 + 1i)];
                        let _e4836 = global_3.member[(_e4796 + 2i)];
                        let _e4839 = global_3.member[_e4816];
                        let _e4841 = unpack2x16float(_e4828.x);
                        let _e4843 = unpack2x16float(_e4828.y);
                        let _e4845 = unpack2x16float(_e4828.z);
                        let _e4847 = unpack2x16float(_e4828.w);
                        let _e4849 = unpack2x16float(_e4832.x);
                        let _e4851 = unpack2x16float(_e4832.y);
                        let _e4853 = unpack2x16float(_e4832.z);
                        let _e4855 = unpack2x16float(_e4832.w);
                        let _e4857 = unpack2x16float(_e4836.x);
                        let _e4859 = unpack2x16float(_e4836.y);
                        let _e4861 = unpack2x16float(_e4836.z);
                        let _e4863 = unpack2x16float(_e4836.w);
                        let _e4865 = unpack2x16float(_e4839.x);
                        let _e4921 = ((((((((((vec3<f32>(_e4841.x, _e4841.y, _e4843.x) * 0.282095f) + (vec3<f32>(_e4843.y, _e4845.x, _e4845.y) * _e4340)) + (vec3<f32>(_e4847.x, _e4847.y, _e4849.x) * _e4341)) + (vec3<f32>(_e4849.y, _e4851.x, _e4851.y) * _e4342)) + (vec3<f32>(_e4853.x, _e4853.y, _e4855.x) * _e4344)) + (vec3<f32>(_e4855.y, _e4857.x, _e4857.y) * _e4346)) + (vec3<f32>(_e4859.x, _e4859.y, _e4861.x) * _e4350)) + (vec3<f32>(_e4861.y, _e4863.x, _e4863.y) * _e4351)) + (vec3<f32>(_e4865.x, _e4865.y, unpack2x16float(_e4839.y).x) * _e4355)) * _e4825);
                        let _e4928 = min((_e4337 + vec3<i32>(0i, 0i, 1i)), _e4356);
                        let _e4937 = (_e4307 + ((_e4928.x + (_e4333.x * (_e4928.y + (_e4333.y * _e4928.z)))) * 4i));
                        let _e4944 = ((((((vec3<f32>(_e4928) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4296) * _e4270) * 2f) - _e4270) - _e4269);
                        let _e4950 = (dot((_e4944 * inverseSqrt(max(dot(_e4944, _e4944), 0.0000000001f))), _e4311) + 1f);
                        let _e4957 = (_e4937 + 3i);
                        let _e4961 = global_3.member[_e4957][1u];
                        let _e4966 = (((_e4385 * _e4339.z) * ((0.25f * (_e4950 * _e4950)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4961).y > 0.5f)));
                        let _e4969 = global_3.member[_e4937];
                        let _e4973 = global_3.member[(_e4937 + 1i)];
                        let _e4977 = global_3.member[(_e4937 + 2i)];
                        let _e4980 = global_3.member[_e4957];
                        let _e4982 = unpack2x16float(_e4969.x);
                        let _e4984 = unpack2x16float(_e4969.y);
                        let _e4986 = unpack2x16float(_e4969.z);
                        let _e4988 = unpack2x16float(_e4969.w);
                        let _e4990 = unpack2x16float(_e4973.x);
                        let _e4992 = unpack2x16float(_e4973.y);
                        let _e4994 = unpack2x16float(_e4973.z);
                        let _e4996 = unpack2x16float(_e4973.w);
                        let _e4998 = unpack2x16float(_e4977.x);
                        let _e5000 = unpack2x16float(_e4977.y);
                        let _e5002 = unpack2x16float(_e4977.z);
                        let _e5004 = unpack2x16float(_e4977.w);
                        let _e5006 = unpack2x16float(_e4980.x);
                        let _e5062 = ((((((((((vec3<f32>(_e4982.x, _e4982.y, _e4984.x) * 0.282095f) + (vec3<f32>(_e4984.y, _e4986.x, _e4986.y) * _e4340)) + (vec3<f32>(_e4988.x, _e4988.y, _e4990.x) * _e4341)) + (vec3<f32>(_e4990.y, _e4992.x, _e4992.y) * _e4342)) + (vec3<f32>(_e4994.x, _e4994.y, _e4996.x) * _e4344)) + (vec3<f32>(_e4996.y, _e4998.x, _e4998.y) * _e4346)) + (vec3<f32>(_e5000.x, _e5000.y, _e5002.x) * _e4350)) + (vec3<f32>(_e5002.y, _e5004.x, _e5004.y) * _e4351)) + (vec3<f32>(_e5006.x, _e5006.y, unpack2x16float(_e4980.y).x) * _e4355)) * _e4966);
                        let _e5069 = min((_e4337 + vec3<i32>(1i, 0i, 1i)), _e4356);
                        let _e5078 = (_e4307 + ((_e5069.x + (_e4333.x * (_e5069.y + (_e4333.y * _e5069.z)))) * 4i));
                        let _e5085 = ((((((vec3<f32>(_e5069) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4296) * _e4270) * 2f) - _e4270) - _e4269);
                        let _e5091 = (dot((_e5085 * inverseSqrt(max(dot(_e5085, _e5085), 0.0000000001f))), _e4311) + 1f);
                        let _e5097 = (_e5078 + 3i);
                        let _e5101 = global_3.member[_e5097][1u];
                        let _e5106 = (((_e4527 * _e4339.z) * ((0.25f * (_e5091 * _e5091)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5101).y > 0.5f)));
                        let _e5109 = global_3.member[_e5078];
                        let _e5113 = global_3.member[(_e5078 + 1i)];
                        let _e5117 = global_3.member[(_e5078 + 2i)];
                        let _e5120 = global_3.member[_e5097];
                        let _e5122 = unpack2x16float(_e5109.x);
                        let _e5124 = unpack2x16float(_e5109.y);
                        let _e5126 = unpack2x16float(_e5109.z);
                        let _e5128 = unpack2x16float(_e5109.w);
                        let _e5130 = unpack2x16float(_e5113.x);
                        let _e5132 = unpack2x16float(_e5113.y);
                        let _e5134 = unpack2x16float(_e5113.z);
                        let _e5136 = unpack2x16float(_e5113.w);
                        let _e5138 = unpack2x16float(_e5117.x);
                        let _e5140 = unpack2x16float(_e5117.y);
                        let _e5142 = unpack2x16float(_e5117.z);
                        let _e5144 = unpack2x16float(_e5117.w);
                        let _e5146 = unpack2x16float(_e5120.x);
                        let _e5202 = ((((((((((vec3<f32>(_e5122.x, _e5122.y, _e5124.x) * 0.282095f) + (vec3<f32>(_e5124.y, _e5126.x, _e5126.y) * _e4340)) + (vec3<f32>(_e5128.x, _e5128.y, _e5130.x) * _e4341)) + (vec3<f32>(_e5130.y, _e5132.x, _e5132.y) * _e4342)) + (vec3<f32>(_e5134.x, _e5134.y, _e5136.x) * _e4344)) + (vec3<f32>(_e5136.y, _e5138.x, _e5138.y) * _e4346)) + (vec3<f32>(_e5140.x, _e5140.y, _e5142.x) * _e4350)) + (vec3<f32>(_e5142.y, _e5144.x, _e5144.y) * _e4351)) + (vec3<f32>(_e5146.x, _e5146.y, unpack2x16float(_e5120.y).x) * _e4355)) * _e5106);
                        let _e5209 = min((_e4337 + vec3<i32>(0i, 1i, 1i)), _e4356);
                        let _e5218 = (_e4307 + ((_e5209.x + (_e4333.x * (_e5209.y + (_e4333.y * _e5209.z)))) * 4i));
                        let _e5225 = ((((((vec3<f32>(_e5209) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4296) * _e4270) * 2f) - _e4270) - _e4269);
                        let _e5231 = (dot((_e5225 * inverseSqrt(max(dot(_e5225, _e5225), 0.0000000001f))), _e4311) + 1f);
                        let _e5237 = (_e5218 + 3i);
                        let _e5241 = global_3.member[_e5237][1u];
                        let _e5246 = (((_e4669 * _e4339.z) * ((0.25f * (_e5231 * _e5231)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5241).y > 0.5f)));
                        let _e5249 = global_3.member[_e5218];
                        let _e5253 = global_3.member[(_e5218 + 1i)];
                        let _e5257 = global_3.member[(_e5218 + 2i)];
                        let _e5260 = global_3.member[_e5237];
                        let _e5262 = unpack2x16float(_e5249.x);
                        let _e5264 = unpack2x16float(_e5249.y);
                        let _e5266 = unpack2x16float(_e5249.z);
                        let _e5268 = unpack2x16float(_e5249.w);
                        let _e5270 = unpack2x16float(_e5253.x);
                        let _e5272 = unpack2x16float(_e5253.y);
                        let _e5274 = unpack2x16float(_e5253.z);
                        let _e5276 = unpack2x16float(_e5253.w);
                        let _e5278 = unpack2x16float(_e5257.x);
                        let _e5280 = unpack2x16float(_e5257.y);
                        let _e5282 = unpack2x16float(_e5257.z);
                        let _e5284 = unpack2x16float(_e5257.w);
                        let _e5286 = unpack2x16float(_e5260.x);
                        let _e5342 = ((((((((((vec3<f32>(_e5262.x, _e5262.y, _e5264.x) * 0.282095f) + (vec3<f32>(_e5264.y, _e5266.x, _e5266.y) * _e4340)) + (vec3<f32>(_e5268.x, _e5268.y, _e5270.x) * _e4341)) + (vec3<f32>(_e5270.y, _e5272.x, _e5272.y) * _e4342)) + (vec3<f32>(_e5274.x, _e5274.y, _e5276.x) * _e4344)) + (vec3<f32>(_e5276.y, _e5278.x, _e5278.y) * _e4346)) + (vec3<f32>(_e5280.x, _e5280.y, _e5282.x) * _e4350)) + (vec3<f32>(_e5282.y, _e5284.x, _e5284.y) * _e4351)) + (vec3<f32>(_e5286.x, _e5286.y, unpack2x16float(_e5260.y).x) * _e4355)) * _e5246);
                        let _e5349 = min((_e4337 + vec3<i32>(1i, 1i, 1i)), _e4356);
                        let _e5358 = (_e4307 + ((_e5349.x + (_e4333.x * (_e5349.y + (_e4333.y * _e5349.z)))) * 4i));
                        let _e5365 = ((((((vec3<f32>(_e5349) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4296) * _e4270) * 2f) - _e4270) - _e4269);
                        let _e5371 = (dot((_e5365 * inverseSqrt(max(dot(_e5365, _e5365), 0.0000000001f))), _e4311) + 1f);
                        let _e5377 = (_e5358 + 3i);
                        let _e5381 = global_3.member[_e5377][1u];
                        let _e5386 = (((_e4810 * _e4339.z) * ((0.25f * (_e5371 * _e5371)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5381).y > 0.5f)));
                        let _e5389 = global_3.member[_e5358];
                        let _e5393 = global_3.member[(_e5358 + 1i)];
                        let _e5397 = global_3.member[(_e5358 + 2i)];
                        let _e5400 = global_3.member[_e5377];
                        let _e5402 = unpack2x16float(_e5389.x);
                        let _e5404 = unpack2x16float(_e5389.y);
                        let _e5406 = unpack2x16float(_e5389.z);
                        let _e5408 = unpack2x16float(_e5389.w);
                        let _e5410 = unpack2x16float(_e5393.x);
                        let _e5412 = unpack2x16float(_e5393.y);
                        let _e5414 = unpack2x16float(_e5393.z);
                        let _e5416 = unpack2x16float(_e5393.w);
                        let _e5418 = unpack2x16float(_e5397.x);
                        let _e5420 = unpack2x16float(_e5397.y);
                        let _e5422 = unpack2x16float(_e5397.z);
                        let _e5424 = unpack2x16float(_e5397.w);
                        let _e5426 = unpack2x16float(_e5400.x);
                        let _e5482 = ((((((((((vec3<f32>(_e5402.x, _e5402.y, _e5404.x) * 0.282095f) + (vec3<f32>(_e5404.y, _e5406.x, _e5406.y) * _e4340)) + (vec3<f32>(_e5408.x, _e5408.y, _e5410.x) * _e4341)) + (vec3<f32>(_e5410.y, _e5412.x, _e5412.y) * _e4342)) + (vec3<f32>(_e5414.x, _e5414.y, _e5416.x) * _e4344)) + (vec3<f32>(_e5416.y, _e5418.x, _e5418.y) * _e4346)) + (vec3<f32>(_e5420.x, _e5420.y, _e5422.x) * _e4350)) + (vec3<f32>(_e5422.y, _e5424.x, _e5424.y) * _e4351)) + (vec3<f32>(_e5426.x, _e5426.y, unpack2x16float(_e5400.y).x) * _e4355)) * _e5386);
                        let _e5487 = (((((((vec4<f32>(_e4497.x, _e4497.y, _e4497.z, _e4401) + vec4<f32>(_e4638.x, _e4638.y, _e4638.z, _e4542)) + vec4<f32>(_e4780.x, _e4780.y, _e4780.z, _e4684)) + vec4<f32>(_e4921.x, _e4921.y, _e4921.z, _e4825)) + vec4<f32>(_e5062.x, _e5062.y, _e5062.z, _e4966)) + vec4<f32>(_e5202.x, _e5202.y, _e5202.z, _e5106)) + vec4<f32>(_e5342.x, _e5342.y, _e5342.z, _e5246)) + vec4<f32>(_e5482.x, _e5482.y, _e5482.z, _e5386));
                        phi_24298_ = _e4232;
                        if (_e5487.w > 0.00001f) {
                            phi_24298_ = mix(_e4232, ((max(_e5487.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e5487.w)) * _e4301.z), vec3(_e4289));
                        }
                        let _e5499 = phi_24298_;
                        phi_24297_ = _e5499;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5501 = phi_24297_;
                        phi_23361_ = _e5501;
                        phi_23360_ = (_e4234 + 1i);
                    }
                }
                let _e8397 = local_62;
                phi_23362_ = _e8397;
            } else {
                phi_23362_ = _e4083;
            }
            let _e5504 = phi_23362_;
            phi_23590_ = _e4207;
            if (_e4222 > 0.5f) {
                if _e3850 {
                    let _e5507 = reflect(-(_e1228), _e3777);
                    let _e5509 = global.member_29;
                    let _e5528 = vec2<f32>(((atan2(((_e5509.z * _e5507.x) - (_e5509.w * _e5507.z)), -(((_e5509.w * _e5507.x) + (_e5509.z * _e5507.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5507.y, -1f, 1f)) * 0.31830987f));
                    let _e5529 = (_e3754 * 5f);
                    let _e5531 = min(i32(_e5529), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5533 = local_9[_e5531];
                    let _e5537 = ((_e5528 * vec2<f32>(_e5533.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5538 = floor(_e5537);
                    let _e5539 = (_e5537 - _e5538);
                    let _e5541 = i32(_e5538.x);
                    let _e5543 = i32(_e5538.y);
                    phi_23385_ = _e5541;
                    if (_e5541 < 0i) {
                        phi_23385_ = (_e5541 + _e5533.z);
                    }
                    let _e5548 = phi_23385_;
                    phi_23386_ = _e5548;
                    if (_e5548 >= _e5533.z) {
                        phi_23386_ = (_e5548 - _e5533.z);
                    }
                    let _e5553 = phi_23386_;
                    let _e5554 = (_e5553 + 1i);
                    let _e5556 = select(_e5554, 0i, (_e5554 == _e5533.z));
                    let _e5560 = min((_e5543 + 1i), (_e5533.w - 1i));
                    let _e5561 = max(_e5543, 0i);
                    let _e5562 = _e5533.xy;
                    let _e5565 = textureLoad(global_4, (_e5562 + vec2<i32>(_e5553, _e5561)), 0i);
                    let _e5569 = textureLoad(global_4, (_e5562 + vec2<i32>(_e5556, _e5561)), 0i);
                    let _e5573 = textureLoad(global_4, (_e5562 + vec2<i32>(_e5553, _e5560)), 0i);
                    let _e5577 = textureLoad(global_4, (_e5562 + vec2<i32>(_e5556, _e5560)), 0i);
                    let _e5580 = vec3(_e5539.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e5588 = local_10[(_e5531 + 1i)];
                    let _e5592 = ((_e5528 * vec2<f32>(_e5588.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e5593 = floor(_e5592);
                    let _e5594 = (_e5592 - _e5593);
                    let _e5596 = i32(_e5593.x);
                    let _e5598 = i32(_e5593.y);
                    phi_23392_ = _e5596;
                    if (_e5596 < 0i) {
                        phi_23392_ = (_e5596 + _e5588.z);
                    }
                    let _e5603 = phi_23392_;
                    phi_23393_ = _e5603;
                    if (_e5603 >= _e5588.z) {
                        phi_23393_ = (_e5603 - _e5588.z);
                    }
                    let _e5608 = phi_23393_;
                    let _e5609 = (_e5608 + 1i);
                    let _e5611 = select(_e5609, 0i, (_e5609 == _e5588.z));
                    let _e5615 = min((_e5598 + 1i), (_e5588.w - 1i));
                    let _e5616 = max(_e5598, 0i);
                    let _e5617 = _e5588.xy;
                    let _e5620 = textureLoad(global_4, (_e5617 + vec2<i32>(_e5608, _e5616)), 0i);
                    let _e5624 = textureLoad(global_4, (_e5617 + vec2<i32>(_e5611, _e5616)), 0i);
                    let _e5628 = textureLoad(global_4, (_e5617 + vec2<i32>(_e5608, _e5615)), 0i);
                    let _e5632 = textureLoad(global_4, (_e5617 + vec2<i32>(_e5611, _e5615)), 0i);
                    let _e5635 = vec3(_e5594.x);
                    let _e5647 = global.member_29[1u];
                    phi_23399_ = (mix(mix(mix(_e5565.xyz, _e5569.xyz, _e5580), mix(_e5573.xyz, _e5577.xyz, _e5580), vec3(_e5539.y)), mix(mix(_e5620.xyz, _e5624.xyz, _e5635), mix(_e5628.xyz, _e5632.xyz, _e5635), vec3(_e5594.y)), vec3((_e5529 - f32(_e5531)))) * _e5647);
                } else {
                    let _e5652 = global.member_9;
                    let _e5655 = global.member_8;
                    let _e5664 = global.member_8[3u];
                    phi_23399_ = mix((mix(_e5652.xyz, _e5655.xyz, vec3(((reflect(-(_e1228), _e3777).y * 0.5f) + 0.5f))) * _e5664), _e4083, vec3(_e3754));
                }
                let _e5669 = phi_23399_;
                let _e5671 = reflect(-(_e1228), _e3777);
                phi_23481_ = vec3<f32>(0f, 0f, 0f);
                phi_23415_ = 0f;
                phi_23414_ = 0i;
                loop {
                    let _e5674 = phi_23481_;
                    let _e5676 = phi_23415_;
                    let _e5678 = phi_23414_;
                    local_48 = _e5676;
                    local_49 = _e5674;
                    if (_e5678 < i32(_e4222)) {
                        if (_e5676 > 0.999f) {
                            break;
                        }
                        let _e5681 = (_e5678 * 8i);
                        let _e5684 = global_3.member[_e5681];
                        let _e5685 = bitcast<vec4<f32>>(_e5684);
                        let _e5689 = global_3.member[(_e5681 + 1i)];
                        let _e5690 = bitcast<vec4<f32>>(_e5689);
                        let _e5694 = global_3.member[(_e5681 + 2i)];
                        let _e5695 = bitcast<vec4<f32>>(_e5694);
                        let _e5696 = _e5685.xyz;
                        let _e5700 = _e5690.xyz;
                        let _e5704 = _e5695.xyz;
                        let _e5708 = vec3<f32>((dot(_e5696, _e1226) + _e5685.w), (dot(_e5700, _e1226) + _e5690.w), (dot(_e5704, _e1226) + _e5695.w));
                        let _e5712 = global_3.member[(_e5681 + 3i)];
                        let _e5713 = bitcast<vec4<f32>>(_e5712);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5718 = (_e5713.xyz - abs(_e5708));
                                let _e5723 = min(_e5718.x, min(_e5718.y, _e5718.z));
                                if (_e5723 <= 0f) {
                                    phi_23416_ = 0f;
                                    break;
                                }
                                if (_e5713.w <= 0f) {
                                    phi_23416_ = 1f;
                                    break;
                                }
                                let _e5727 = min((_e5723 / _e5713.w), 1f);
                                phi_23416_ = ((_e5727 * _e5727) * (3f - (2f * _e5727)));
                                break;
                            }
                        }
                        let _e5733 = phi_23416_;
                        if (_e5733 <= 0f) {
                            phi_24312_ = _e5674;
                            phi_24311_ = _e5676;
                            continue;
                        }
                        let _e5738 = global_3.member[(_e5681 + 4i)];
                        let _e5739 = bitcast<vec4<f32>>(_e5738);
                        let _e5743 = global_3.member[(_e5681 + 5i)];
                        let _e5744 = bitcast<vec4<f32>>(_e5743);
                        let _e5748 = vec3<f32>(dot(_e5696, _e5671), dot(_e5700, _e5671), dot(_e5704, _e5671));
                        if (_e5739.w > 0.5f) {
                            let _e5751 = _e5739.xyz;
                            let _e5753 = -(_e5751);
                            let _e5754 = clamp(_e5708, _e5753, _e5751);
                            let _e5758 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e5748));
                            let _e5762 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e5753, _e5751, step(vec3<f32>(0f, 0f, 0f), _e5748)) - _e5754) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e5748, _e5758)), _e5758);
                            let _e5771 = ((_e5754 + (_e5748 * max(min(_e5762.x, min(_e5762.y, _e5762.z)), 0f))) - _e5744.xyz);
                            if (dot(_e5771, _e5771) > 0.000000000001f) {
                                phi_23417_ = normalize(_e5771);
                            } else {
                                phi_23417_ = _e5748;
                            }
                            let _e5776 = phi_23417_;
                            phi_23418_ = _e5776;
                        } else {
                            phi_23418_ = _e5748;
                        }
                        let _e5778 = phi_23418_;
                        let _e5783 = global_3.member[(_e5681 + 6i)][0u];
                        let _e5784 = bitcast<i32>(_e5783);
                        let _e5795 = vec2<f32>(((atan2(_e5778.x, -(_e5778.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e5778.y, -1f, 1f)) * 0.31830987f));
                        let _e5796 = (_e3754 * 5f);
                        let _e5798 = min(i32(_e5796), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5800 = local_8[_e5798];
                        let _e5802 = (_e5784 + _e5800.x);
                        let _e5806 = ((_e5795 * vec2<f32>(_e5800.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5807 = floor(_e5806);
                        let _e5808 = (_e5806 - _e5807);
                        let _e5810 = i32(_e5807.x);
                        let _e5812 = i32(_e5807.y);
                        phi_23419_ = _e5810;
                        if (_e5810 < 0i) {
                            phi_23419_ = (_e5810 + _e5800.y);
                        }
                        let _e5817 = phi_23419_;
                        phi_23420_ = _e5817;
                        if (_e5817 >= _e5800.y) {
                            phi_23420_ = (_e5817 - _e5800.y);
                        }
                        let _e5822 = phi_23420_;
                        let _e5823 = (_e5822 + 1i);
                        let _e5825 = select(_e5823, 0i, (_e5823 == _e5800.y));
                        let _e5832 = (_e5802 + (max(_e5812, 0i) * _e5800.y));
                        let _e5833 = (_e5832 + _e5822);
                        let _e5838 = global_3.member[(_e5833 >> bitcast<u32>(1i))];
                        if ((_e5833 & 1i) == 0i) {
                            phi_23426_ = _e5838.xy;
                        } else {
                            phi_23426_ = _e5838.zw;
                        }
                        let _e5844 = phi_23426_;
                        let _e5846 = unpack2x16float(_e5844.x);
                        let _e5853 = (_e5832 + _e5825);
                        let _e5858 = global_3.member[(_e5853 >> bitcast<u32>(1i))];
                        if ((_e5853 & 1i) == 0i) {
                            phi_23428_ = _e5858.xy;
                        } else {
                            phi_23428_ = _e5858.zw;
                        }
                        let _e5864 = phi_23428_;
                        let _e5866 = unpack2x16float(_e5864.x);
                        let _e5874 = (_e5802 + (min((_e5812 + 1i), (_e5800.z - 1i)) * _e5800.y));
                        let _e5875 = (_e5874 + _e5822);
                        let _e5880 = global_3.member[(_e5875 >> bitcast<u32>(1i))];
                        if ((_e5875 & 1i) == 0i) {
                            phi_23431_ = _e5880.xy;
                        } else {
                            phi_23431_ = _e5880.zw;
                        }
                        let _e5886 = phi_23431_;
                        let _e5888 = unpack2x16float(_e5886.x);
                        let _e5895 = (_e5874 + _e5825);
                        let _e5900 = global_3.member[(_e5895 >> bitcast<u32>(1i))];
                        if ((_e5895 & 1i) == 0i) {
                            phi_23432_ = _e5900.xy;
                        } else {
                            phi_23432_ = _e5900.zw;
                        }
                        let _e5906 = phi_23432_;
                        let _e5908 = unpack2x16float(_e5906.x);
                        let _e5916 = vec3(_e5808.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e5924 = local_7[(_e5798 + 1i)];
                        let _e5926 = (_e5784 + _e5924.x);
                        let _e5930 = ((_e5795 * vec2<f32>(_e5924.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e5931 = floor(_e5930);
                        let _e5932 = (_e5930 - _e5931);
                        let _e5934 = i32(_e5931.x);
                        let _e5936 = i32(_e5931.y);
                        phi_23433_ = _e5934;
                        if (_e5934 < 0i) {
                            phi_23433_ = (_e5934 + _e5924.y);
                        }
                        let _e5941 = phi_23433_;
                        phi_23434_ = _e5941;
                        if (_e5941 >= _e5924.y) {
                            phi_23434_ = (_e5941 - _e5924.y);
                        }
                        let _e5946 = phi_23434_;
                        let _e5947 = (_e5946 + 1i);
                        let _e5949 = select(_e5947, 0i, (_e5947 == _e5924.y));
                        let _e5956 = (_e5926 + (max(_e5936, 0i) * _e5924.y));
                        let _e5957 = (_e5956 + _e5946);
                        let _e5962 = global_3.member[(_e5957 >> bitcast<u32>(1i))];
                        if ((_e5957 & 1i) == 0i) {
                            phi_23440_ = _e5962.xy;
                        } else {
                            phi_23440_ = _e5962.zw;
                        }
                        let _e5968 = phi_23440_;
                        let _e5970 = unpack2x16float(_e5968.x);
                        let _e5977 = (_e5956 + _e5949);
                        let _e5982 = global_3.member[(_e5977 >> bitcast<u32>(1i))];
                        if ((_e5977 & 1i) == 0i) {
                            phi_23442_ = _e5982.xy;
                        } else {
                            phi_23442_ = _e5982.zw;
                        }
                        let _e5988 = phi_23442_;
                        let _e5990 = unpack2x16float(_e5988.x);
                        let _e5998 = (_e5926 + (min((_e5936 + 1i), (_e5924.z - 1i)) * _e5924.y));
                        let _e5999 = (_e5998 + _e5946);
                        let _e6004 = global_3.member[(_e5999 >> bitcast<u32>(1i))];
                        if ((_e5999 & 1i) == 0i) {
                            phi_23445_ = _e6004.xy;
                        } else {
                            phi_23445_ = _e6004.zw;
                        }
                        let _e6010 = phi_23445_;
                        let _e6012 = unpack2x16float(_e6010.x);
                        let _e6019 = (_e5998 + _e5949);
                        let _e6024 = global_3.member[(_e6019 >> bitcast<u32>(1i))];
                        if ((_e6019 & 1i) == 0i) {
                            phi_23446_ = _e6024.xy;
                        } else {
                            phi_23446_ = _e6024.zw;
                        }
                        let _e6030 = phi_23446_;
                        let _e6032 = unpack2x16float(_e6030.x);
                        let _e6040 = vec3(_e5932.x);
                        let _e6053 = (_e5733 * (1f - _e5676));
                        phi_24312_ = (_e5674 + ((mix(mix(mix(vec3<f32>(_e5846.x, _e5846.y, unpack2x16float(_e5844.y).x), vec3<f32>(_e5866.x, _e5866.y, unpack2x16float(_e5864.y).x), _e5916), mix(vec3<f32>(_e5888.x, _e5888.y, unpack2x16float(_e5886.y).x), vec3<f32>(_e5908.x, _e5908.y, unpack2x16float(_e5906.y).x), _e5916), vec3(_e5808.y)), mix(mix(vec3<f32>(_e5970.x, _e5970.y, unpack2x16float(_e5968.y).x), vec3<f32>(_e5990.x, _e5990.y, unpack2x16float(_e5988.y).x), _e6040), mix(vec3<f32>(_e6012.x, _e6012.y, unpack2x16float(_e6010.y).x), vec3<f32>(_e6032.x, _e6032.y, unpack2x16float(_e6030.y).x), _e6040), vec3(_e5932.y)), vec3((_e5796 - f32(_e5798)))) * _e5744.w) * _e6053));
                        phi_24311_ = (_e5676 + _e6053);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6058 = phi_24312_;
                        let _e6060 = phi_24311_;
                        phi_23481_ = _e6058;
                        phi_23415_ = _e6060;
                        phi_23414_ = (_e5678 + 1i);
                    }
                }
                let _e6063 = local_48;
                let _e6067 = local_49;
                let _e6068 = (_e6067 + (_e5669 * (1f - _e6063)));
                phi_4877_ = _e1662;
                if _e1662 {
                    let _e6071 = global.member_33[2u];
                    phi_4877_ = (_e6071 > 0.5f);
                }
                let _e6074 = phi_4877_;
                phi_23591_ = _e6068;
                if _e6074 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6077 = global.member_31;
                            let _e6078 = _e6077.xyz;
                            let _e6081 = global.member_33[0u];
                            let _e6086 = global.member_31[3u];
                            let _e6095 = global.member_32[1u];
                            let _e6101 = global.member_32[0u];
                            let _e6104 = (((_e6101 * (1f - smoothstep((_e6081 * 0.5f), _e6081, abs((dot(_e6078, _e1226) - _e6086))))) * smoothstep(0.5f, 0.9f, dot(_e1233, _e6078))) * (1f - smoothstep((_e6095 * 0.5f), _e6095, _e3754)));
                            if (_e6104 <= 0f) {
                                phi_23557_ = _e6068;
                                break;
                            }
                            let _e6111 = global.member_32[3u];
                            let _e6113 = (_e1226 + ((_e1218 - (_e6078 * dot(_e1218, _e6078))) * _e6111));
                            let _e6115 = global.member_30;
                            let _e6120 = (_e6115 * vec4<f32>(_e6113.x, _e6113.y, _e6113.z, 1f));
                            let _e6132 = global.member_32[2u];
                            phi_23556_ = 0f;
                            phi_23555_ = vec3<f32>(0f, 0f, 0f);
                            phi_23554_ = 0i;
                            loop {
                                let _e6135 = phi_23556_;
                                let _e6137 = phi_23555_;
                                let _e6139 = phi_23554_;
                                local_50 = _e6137;
                                local_51 = _e6135;
                                if (_e6139 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6141 = f32(_e6139);
                                    let _e6146 = (_e6141 * 2.3999631f);
                                    let _e6150 = global.member_33[1u];
                                    let _e6155 = ((((vec2<f32>(_e6120.x, -(_e6120.y)) / vec2(_e6120.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6146) * _e6150), sin(_e6146)) * (sqrt(((_e6141 + 0.5f) * 0.083333336f)) * (_e6132 * _e3754))));
                                    let _e6157 = min(_e6155, (vec2<f32>(1f, 1f) - _e6155));
                                    let _e6161 = smoothstep(0f, 0.04f, min(_e6157.x, _e6157.y));
                                    let _e6163 = textureSampleLevel(global_23, global_5, clamp(_e6155, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6164 = _e6163.xyz;
                                    phi_23556_ = (_e6135 + (_e6163.w * _e6161));
                                    phi_23555_ = (_e6137 + ((_e6164 / (vec3<f32>(1f, 1f, 1f) - min(_e6164, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6161));
                                    phi_23554_ = (_e6139 + 1i);
                                }
                            }
                            let _e6175 = local_50;
                            let _e6178 = local_51;
                            phi_23557_ = mix(_e6068, ((_e6175 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6068 * (1f - (_e6178 * 0.083333336f)))), vec3(_e6104));
                            break;
                        }
                    }
                    let _e6186 = phi_23557_;
                    phi_23591_ = _e6186;
                }
                let _e6188 = phi_23591_;
                phi_23590_ = _e6188;
            }
            let _e6190 = phi_23590_;
            phi_23827_ = (_e4219 + (((_e4214 * (_e5504 - _e4083)) + (_e4212 * (_e6190 - _e4207))) * _e1708));
        }
        let _e6199 = phi_23827_;
        let _e6202 = global.member_13[3u];
        phi_23897_ = _e6199;
        if (_e6202 > 0.5f) {
            let _e6205 = global.member_11;
            let _e6210 = global.member_11[3u];
            let _e6212 = global_20;
            let _e6215 = global.member_12;
            let _e6220 = global.member_13;
            let _e6223 = clamp(floor((_e6212.xy * _e6215.xy)), vec2<f32>(0f, 0f), (_e6220.xy - vec2<f32>(1f, 1f)));
            let _e6228 = global.member_12[2u];
            let _e6232 = global.member_12[3u];
            let _e6237 = global.member_13[2u];
            let _e6242 = global.member_13[1u];
            let _e6248 = global.member_13[0u];
            let _e6252 = u32(((((clamp(floor(((log2(max((dot(_e6205.xyz, _e1226) + _e6210), 0.000001f)) * _e6228) + _e6232)), 0f, (_e6237 - 1f)) * _e6242) + _e6223.y) * _e6248) + _e6223.x));
            let _e6259 = global_21.member[(_e6252 >> bitcast<u32>(2i))][(_e6252 & 3u)];
            let _e6260 = (_e6259 & 65535u);
            phi_23826_ = _e6199;
            phi_23692_ = _e6260;
            loop {
                let _e6264 = phi_23826_;
                let _e6266 = phi_23692_;
                local_66 = _e6264;
                if (_e6266 < (_e6260 + (_e6259 >> bitcast<u32>(16i)))) {
                    let _e6269 = (_e6266 / 3u);
                    let _e6276 = global_22.member[(_e6269 >> bitcast<u32>(2i))][(_e6269 & 3u)];
                    let _e6282 = ((_e6276 >> bitcast<u32>(((_e6266 - (_e6269 * 3u)) * 10u))) & 1023u);
                    let _e6285 = global_16.member[_e6282];
                    let _e6287 = (_e6285.xyz - _e1226);
                    let _e6288 = dot(_e6287, _e6287);
                    let _e6290 = (_e6288 * _e6285.w);
                    let _e6293 = clamp((1f - (_e6290 * _e6290)), 0f, 1f);
                    let _e6296 = (_e6287 * inverseSqrt(max(_e6288, 0.00000001f)));
                    let _e6299 = global_18.member[_e6282];
                    let _e6302 = global_19.member[_e6282];
                    let _e6310 = clamp(((dot(-(_e6296), _e6302.xyz) * _e6299.w) + _e6302.w), 0f, 1f);
                    let _e6317 = (_e6299.xyz * ((((_e6293 * _e6293) * _e6310) * _e6310) / max(_e6288, 0.0001f)));
                    phi_23824_ = _e6317;
                    if _e1236 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6321 = global.member_21[2u];
                                let _e6322 = u32(_e6321);
                                if (_e6282 < _e6322) {
                                    let _e6326 = global.member_26[_e6282];
                                    let _e6329 = global.member_15[_e6282];
                                    let _e6338 = (_e6326.z * max((_e6329 * vec4<f32>(_e1226.x, _e1226.y, _e1226.z, 1f)).w, 0f));
                                    let _e6341 = global.member_25[0u];
                                    let _e6347 = global.member_25[1u];
                                    let _e6350 = ((_e1226 + (_e1233 * (_e6338 * _e6341))) + (_e6296 * (_e6338 * _e6347)));
                                    let _e6355 = (_e6329 * vec4<f32>(_e6350.x, _e6350.y, _e6350.z, 1f));
                                    if (_e6355.w <= 0f) {
                                        phi_23719_ = 1f;
                                        break;
                                    }
                                    let _e6360 = (_e6355.xyz / vec3(_e6355.w));
                                    let _e6362 = (_e6360.x < 0f);
                                    phi_16914_ = _e6362;
                                    if !(_e6362) {
                                        phi_16914_ = (_e6360.x > 1f);
                                    }
                                    let _e6366 = phi_16914_;
                                    phi_16921_ = _e6366;
                                    if !(_e6366) {
                                        phi_16921_ = (_e6360.y < 0f);
                                    }
                                    let _e6371 = phi_16921_;
                                    phi_16928_ = _e6371;
                                    if !(_e6371) {
                                        phi_16928_ = (_e6360.y > 1f);
                                    }
                                    let _e6376 = phi_16928_;
                                    phi_16935_ = _e6376;
                                    if !(_e6376) {
                                        phi_16935_ = (_e6360.z > 1f);
                                    }
                                    let _e6381 = phi_16935_;
                                    if _e6381 {
                                        phi_23719_ = 1f;
                                        break;
                                    }
                                    let _e6384 = _e6326.xy;
                                    let _e6386 = global.member_23;
                                    let _e6387 = _e6386.zw;
                                    let _e6389 = global.member_22;
                                    let _e6390 = _e6389.xy;
                                    let _e6391 = (_e6390 * 0.5f);
                                    let _e6393 = (_e6384 + (_e6360.xy * _e6387));
                                    let _e6394 = (_e6384 + _e6391);
                                    let _e6396 = ((_e6384 + _e6387) - _e6391);
                                    let _e6401 = vec4<f32>(_e6394.x, _e6394.y, _e6396.x, _e6396.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6405 = global.member_22[2u];
                                            let _e6406 = i32(_e6405);
                                            if (_e6406 <= 0i) {
                                                let _e6410 = clamp(_e6393, _e6401.xy, _e6401.zw);
                                                let _e6415 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6410.x, _e6410.y, _e6360.z).xy, _e6360.z);
                                                phi_23718_ = _e6415;
                                                break;
                                            }
                                            let _e6417 = ((_e6393 / _e6390) + vec2<f32>(0.5f, 0.5f));
                                            let _e6418 = floor(_e6417);
                                            let _e6419 = (_e6417 - _e6418);
                                            let _e6421 = (_e6406 == 1i);
                                            if _e6421 {
                                                let _e6422 = (_e6419 * 2f);
                                                local_3[0i] = (vec2<f32>(3f, 3f) - _e6422);
                                                local_3[1i] = (vec2<f32>(1f, 1f) + _e6422);
                                                let _e6428 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(2f, 2f) - _e6419) / _e6428) - vec2<f32>(1f, 1f));
                                                let _e6432 = local_3[1i];
                                                local_4[1i] = ((_e6419 / _e6432) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e6436 = (_e6419 * 3f);
                                                local_3[0i] = (vec2<f32>(4f, 4f) - _e6436);
                                                local_3[1i] = vec2<f32>(7f, 7f);
                                                local_3[2i] = (vec2<f32>(1f, 1f) + _e6436);
                                                let _e6444 = local_3[0i];
                                                local_4[0i] = (((vec2<f32>(3f, 3f) - (_e6419 * 2f)) / _e6444) - vec2<f32>(2f, 2f));
                                                let _e6449 = local_3[1i];
                                                local_4[1i] = ((vec2<f32>(3f, 3f) + _e6419) / _e6449);
                                                let _e6452 = local_3[2i];
                                                local_4[2i] = ((_e6419 / _e6452) + vec2<f32>(2f, 2f));
                                            }
                                            let _e6457 = select(3i, 2i, _e6421);
                                            phi_23711_ = 0f;
                                            phi_23708_ = 0i;
                                            loop {
                                                let _e6459 = phi_23711_;
                                                let _e6461 = phi_23708_;
                                                local_52 = _e6459;
                                                if (_e6461 < _e6457) {
                                                    phi_23717_ = _e6459;
                                                    phi_23714_ = 0i;
                                                    loop {
                                                        let _e6464 = phi_23717_;
                                                        let _e6466 = phi_23714_;
                                                        local_64 = _e6464;
                                                        if (_e6466 < _e6457) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6470 = local_4[_e6466][0u];
                                                            let _e6473 = local_4[_e6461][1u];
                                                            let _e6479 = clamp((_e6390 * ((_e6418 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6470, _e6473))), _e6401.xy, _e6401.zw);
                                                            let _e6482 = local_3[_e6466][0u];
                                                            let _e6485 = local_3[_e6461][1u];
                                                            let _e6491 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6479.x, _e6479.y, _e6360.z).xy, _e6360.z);
                                                            phi_23717_ = (_e6464 + ((_e6482 * _e6485) * _e6491));
                                                            phi_23714_ = (_e6466 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8445 = local_64;
                                                    phi_23711_ = _e8445;
                                                    phi_23708_ = (_e6461 + 1i);
                                                }
                                            }
                                            let _e6497 = local_52;
                                            phi_23718_ = (_e6497 * select(0.0069444445f, 0.0625f, _e6421));
                                            break;
                                        }
                                    }
                                    let _e6500 = phi_23718_;
                                    phi_23719_ = _e6500;
                                    break;
                                }
                                let _e6501 = (_e6282 - _e6322);
                                let _e6504 = global.member_21[3u];
                                if (_e6501 >= u32(_e6504)) {
                                    phi_23719_ = 1f;
                                    break;
                                }
                                let _e6509 = global.member_27[_e6501];
                                let _e6512 = global.member_28[_e6501];
                                let _e6514 = _e6509.xyz;
                                let _e6517 = (_e6509.w * length((_e1226 - _e6514)));
                                let _e6520 = global.member_25[0u];
                                let _e6526 = global.member_25[1u];
                                let _e6530 = (((_e1226 + (_e1233 * (_e6517 * _e6520))) + (_e6296 * (_e6517 * _e6526))) - _e6514);
                                let _e6531 = abs(_e6530);
                                let _e6534 = (_e6531.x >= _e6531.y);
                                phi_17005_ = _e6534;
                                if _e6534 {
                                    phi_17005_ = (_e6531.x >= _e6531.z);
                                }
                                let _e6538 = phi_17005_;
                                if _e6538 {
                                    phi_23695_ = select(1i, 0i, (_e6530.x > 0f));
                                    phi_23693_ = _e6531.x;
                                } else {
                                    let _e6543 = (_e6531.y >= _e6531.z);
                                    if _e6543 {
                                        phi_23696_ = select(3i, 2i, (_e6530.y > 0f));
                                    } else {
                                        phi_23696_ = select(5i, 4i, (_e6530.z > 0f));
                                    }
                                    let _e6551 = phi_23696_;
                                    phi_23695_ = _e6551;
                                    phi_23693_ = select(_e6531.z, _e6531.y, _e6543);
                                }
                                let _e6554 = phi_23695_;
                                let _e6556 = phi_23693_;
                                if (_e6556 <= 0f) {
                                    phi_23719_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e6559 = local_5[_e6554];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e6562 = local_6[_e6554];
                                let _e6567 = global.member_24[2u];
                                let _e6570 = (vec2<f32>(dot(_e6530, _e6559), dot(_e6530, _e6562)) / vec2((_e6556 * _e6567)));
                                let _e6574 = (_e6512.z + (_e6512.w / _e6556));
                                if (_e6574 > 1f) {
                                    phi_23719_ = 1f;
                                    break;
                                }
                                let _e6589 = global.member_24;
                                let _e6590 = _e6589.xy;
                                let _e6592 = (_e6512.xy + (vec2<f32>(f32((_e6554 - (i32(floor((f32(_e6554) / f32(3i)))) * 3i))), f32((_e6554 / 3i))) * _e6590));
                                let _e6601 = global.member_22;
                                let _e6602 = _e6601.xy;
                                let _e6603 = (_e6602 * 0.5f);
                                let _e6605 = (_e6592 + (vec2<f32>((0.5f + (0.5f * _e6570.x)), (0.5f - (0.5f * _e6570.y))) * _e6590));
                                let _e6606 = (_e6592 + _e6603);
                                let _e6608 = ((_e6592 + _e6590) - _e6603);
                                let _e6613 = vec4<f32>(_e6606.x, _e6606.y, _e6608.x, _e6608.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e6617 = global.member_22[2u];
                                        let _e6618 = i32(_e6617);
                                        if (_e6618 <= 0i) {
                                            let _e6622 = clamp(_e6605, _e6613.xy, _e6613.zw);
                                            let _e6627 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6622.x, _e6622.y, _e6574).xy, _e6574);
                                            phi_23707_ = _e6627;
                                            break;
                                        }
                                        let _e6629 = ((_e6605 / _e6602) + vec2<f32>(0.5f, 0.5f));
                                        let _e6630 = floor(_e6629);
                                        let _e6631 = (_e6629 - _e6630);
                                        let _e6633 = (_e6618 == 1i);
                                        if _e6633 {
                                            let _e6634 = (_e6631 * 2f);
                                            local_1[0i] = (vec2<f32>(3f, 3f) - _e6634);
                                            local_1[1i] = (vec2<f32>(1f, 1f) + _e6634);
                                            let _e6640 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(2f, 2f) - _e6631) / _e6640) - vec2<f32>(1f, 1f));
                                            let _e6644 = local_1[1i];
                                            local_2[1i] = ((_e6631 / _e6644) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e6648 = (_e6631 * 3f);
                                            local_1[0i] = (vec2<f32>(4f, 4f) - _e6648);
                                            local_1[1i] = vec2<f32>(7f, 7f);
                                            local_1[2i] = (vec2<f32>(1f, 1f) + _e6648);
                                            let _e6656 = local_1[0i];
                                            local_2[0i] = (((vec2<f32>(3f, 3f) - (_e6631 * 2f)) / _e6656) - vec2<f32>(2f, 2f));
                                            let _e6661 = local_1[1i];
                                            local_2[1i] = ((vec2<f32>(3f, 3f) + _e6631) / _e6661);
                                            let _e6664 = local_1[2i];
                                            local_2[2i] = ((_e6631 / _e6664) + vec2<f32>(2f, 2f));
                                        }
                                        let _e6669 = select(3i, 2i, _e6633);
                                        phi_23700_ = 0f;
                                        phi_23697_ = 0i;
                                        loop {
                                            let _e6671 = phi_23700_;
                                            let _e6673 = phi_23697_;
                                            local_53 = _e6671;
                                            if (_e6673 < _e6669) {
                                                phi_23706_ = _e6671;
                                                phi_23703_ = 0i;
                                                loop {
                                                    let _e6676 = phi_23706_;
                                                    let _e6678 = phi_23703_;
                                                    local_65 = _e6676;
                                                    if (_e6678 < _e6669) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6682 = local_2[_e6678][0u];
                                                        let _e6685 = local_2[_e6673][1u];
                                                        let _e6691 = clamp((_e6602 * ((_e6630 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6682, _e6685))), _e6613.xy, _e6613.zw);
                                                        let _e6694 = local_1[_e6678][0u];
                                                        let _e6697 = local_1[_e6673][1u];
                                                        let _e6703 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6691.x, _e6691.y, _e6574).xy, _e6574);
                                                        phi_23706_ = (_e6676 + ((_e6694 * _e6697) * _e6703));
                                                        phi_23703_ = (_e6678 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8457 = local_65;
                                                phi_23700_ = _e8457;
                                                phi_23697_ = (_e6673 + 1i);
                                            }
                                        }
                                        let _e6709 = local_53;
                                        phi_23707_ = (_e6709 * select(0.0069444445f, 0.0625f, _e6633));
                                        break;
                                    }
                                }
                                let _e6712 = phi_23707_;
                                phi_23719_ = _e6712;
                                break;
                            }
                        }
                        let _e6714 = phi_23719_;
                        phi_23824_ = (_e6317 * _e6714);
                    }
                    let _e6717 = phi_23824_;
                    let _e6719 = normalize((_e6296 + _e1228));
                    let _e6721 = clamp(dot(_e1218, _e6296), 0f, 1f);
                    let _e6723 = clamp(dot(_e1218, _e6719), 0f, 1f);
                    let _e6729 = (_e3759 + (_e3796 * pow((1f - clamp(dot(_e1228, _e6719), 0f, 1f)), 5f)));
                    let _e6732 = (((_e6723 * _e6723) * _e3801) + 1f);
                    local_63 = (_e6264 + (((((vec3<f32>(1f, 1f, 1f) - _e6729) * _e3757) + ((_e6729 * ((_e3799 / ((3.1415927f * _e6732) * _e6732)) * (0.5f / max(((_e6721 * _e3811) + (_e3791 * sqrt((((_e6721 * _e6721) * _e3808) + _e3799)))), 0.00001f)))) * 3.1415927f)) * _e6721) * _e6717));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8437 = local_63;
                    phi_23826_ = _e8437;
                    phi_23692_ = (_e6266 + bitcast<u32>(1i));
                }
            }
            let _e8467 = local_66;
            phi_23897_ = _e8467;
        }
        let _e6757 = phi_23897_;
        phi_23893_ = _e6757;
    }
    let _e6759 = phi_23893_;
    let _e6762 = global_8.member_1[1u];
    let _e6766 = global_8.member_5;
    let _e6768 = textureSample(global_32, global_5, _e291);
    let _e6771 = global_29;
    let _e6776 = global_31[2u];
    let _e6780 = -(length(_e1227));
    let _e6783 = global.member_7[3u];
    let _e6789 = global.member_9[3u];
    phi_23979_ = (1f - exp((_e6780 * _e6783)));
    if (_e6789 != 0f) {
        let _e6793 = (_e6789 * (_e1226 - _e1225).y);
        if (abs(_e6793) < 0.0001f) {
            phi_23976_ = (1f - (0.5f * _e6793));
        } else {
            phi_23976_ = ((1f - exp(min(-(_e6793), 60f))) / _e6793);
        }
        let _e6804 = phi_23976_;
        let _e6808 = global.member_6[1u];
        let _e6811 = global.member_6[3u];
        phi_23979_ = (1f - exp(((_e6780 * (_e6783 * exp(min((-(_e6789) * (_e6808 - _e6811)), 30f)))) * _e6804)));
    }
    let _e6822 = phi_23979_;
    let _e6824 = global.member_7;
    let _e6830 = global.member_34[2u];
    phi_24026_ = mix((mix(_e6759, _e1651, vec3(_e6762)) + (((_e6766.xyz * _e6768.xyz) * (vec3<f32>(1f, 1f, 1f) + _e6771.yzw)) * _e6776)), _e6824.xyz, vec3(_e6822));
    if (_e6830 > 0.5f) {
        let _e6834 = global.member_29[0u];
        if (_e6834 > 0.5f) {
            let _e6837 = global.member_29;
            let _e6844 = ((_e6837.z * _e1218.x) - (_e6837.w * _e1218.z));
            let _e6848 = ((_e6837.w * _e1218.x) + (_e6837.z * _e1218.z));
            let _e6852 = (1.092548f * _e6844);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1218.y), (0.488603f * _e6848), (0.488603f * _e6844), (_e6852 * _e1218.y), ((1.092548f * _e1218.y) * _e6848), (0.315392f * (((3f * _e6848) * _e6848) - 1f)), (_e6852 * _e6848), (0.546274f * ((_e6844 * _e6844) - (_e1218.y * _e1218.y))));
            phi_23989_ = vec3<f32>(0f, 0f, 0f);
            phi_23988_ = 0i;
            loop {
                let _e6867 = phi_23989_;
                let _e6869 = phi_23988_;
                local_54 = _e6867;
                if (_e6869 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e6873 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e6869, 0i)), 0i);
                    let _e6876 = local[_e6869];
                    phi_23989_ = (_e6867 + (_e6873.xyz * _e6876));
                    phi_23988_ = (_e6869 + 1i);
                }
            }
            let _e6881 = local_54;
            let _e6885 = global.member_29[1u];
            phi_23990_ = (max(_e6881, vec3<f32>(0f, 0f, 0f)) * _e6885);
        } else {
            let _e6888 = global.member_9;
            let _e6891 = global.member_8;
            let _e6900 = global.member_8[3u];
            phi_23990_ = (mix(_e6888.xyz, _e6891.xyz, vec3(((_e1218.y * 0.5f) + 0.5f))) * _e6900);
        }
        let _e6903 = phi_23990_;
        let _e6906 = global.member_34[1u];
        phi_23995_ = _e6903;
        if (_e6906 > 0.5f) {
            let _e6911 = global.member_34[0u];
            phi_23994_ = _e6903;
            phi_23993_ = 0i;
            loop {
                let _e6914 = phi_23994_;
                let _e6916 = phi_23993_;
                local_67 = _e6914;
                if (_e6916 < i32(_e6906)) {
                    let _e6919 = (8i * (i32(_e6911) + _e6916));
                    let _e6923 = global_3.member[(_e6919 + 3i)];
                    let _e6924 = bitcast<vec4<f32>>(_e6923);
                    let _e6927 = global_3.member[_e6919];
                    let _e6928 = bitcast<vec4<f32>>(_e6927);
                    let _e6932 = global_3.member[(_e6919 + 1i)];
                    let _e6933 = bitcast<vec4<f32>>(_e6932);
                    let _e6937 = global_3.member[(_e6919 + 2i)];
                    let _e6938 = bitcast<vec4<f32>>(_e6937);
                    let _e6939 = _e6928.xyz;
                    let _e6943 = _e6933.xyz;
                    let _e6947 = _e6938.xyz;
                    let _e6951 = vec3<f32>((dot(_e6939, _e1226) + _e6928.w), (dot(_e6943, _e1226) + _e6933.w), (dot(_e6947, _e1226) + _e6938.w));
                    let _e6952 = _e6924.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6956 = (_e6952 - abs(_e6951));
                            let _e6961 = min(_e6956.x, min(_e6956.y, _e6956.z));
                            if (_e6961 <= 0f) {
                                phi_24173_ = 0f;
                                break;
                            }
                            if (_e6924.w <= 0f) {
                                phi_24173_ = 1f;
                                break;
                            }
                            let _e6965 = min((_e6961 / _e6924.w), 1f);
                            phi_24173_ = ((_e6965 * _e6965) * (3f - (2f * _e6965)));
                            break;
                        }
                    }
                    let _e6971 = phi_24173_;
                    if (_e6971 <= 0f) {
                        phi_24341_ = _e6914;
                        continue;
                    }
                    let _e6976 = global_3.member[(_e6919 + 4i)];
                    let _e6978 = bitcast<vec4<f32>>(_e6976).xyz;
                    let _e6982 = global_3.member[(_e6919 + 5i)];
                    let _e6983 = bitcast<vec4<f32>>(_e6982);
                    let _e6988 = global_3.member[(_e6919 + 6i)][0u];
                    let _e6989 = bitcast<i32>(_e6988);
                    let _e6990 = dot(_e6939, _e1218);
                    let _e6991 = dot(_e6943, _e1218);
                    let _e6992 = dot(_e6947, _e1218);
                    let _e6993 = vec3<f32>(_e6990, _e6991, _e6992);
                    let _e6999 = ((_e1226 + (_e1218 * _e6983.x)) + (_e1228 * _e6983.y));
                    let _e7014 = clamp(((((vec3<f32>((dot(_e6939, _e6999) + _e6928.w), (dot(_e6943, _e6999) + _e6933.w), (dot(_e6947, _e6999) + _e6938.w)) + _e6952) / max((_e6952 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6978) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6978 - vec3<f32>(1f, 1f, 1f)));
                    let _e7015 = vec3<i32>(_e6978);
                    let _e7019 = min(vec3<i32>(_e7014), max((_e7015 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7021 = (_e7014 - vec3<f32>(_e7019));
                    let _e7022 = (0.488603f * _e6991);
                    let _e7023 = (0.488603f * _e6992);
                    let _e7024 = (0.488603f * _e6990);
                    let _e7025 = (1.092548f * _e6990);
                    let _e7026 = (_e7025 * _e6991);
                    let _e7028 = ((1.092548f * _e6991) * _e6992);
                    let _e7032 = (0.315392f * (((3f * _e6992) * _e6992) - 1f));
                    let _e7033 = (_e7025 * _e6992);
                    let _e7037 = (0.546274f * ((_e6990 * _e6990) - (_e6991 * _e6991)));
                    let _e7038 = (_e7015 - vec3<i32>(1i, 1i, 1i));
                    let _e7039 = min(_e7019, _e7038);
                    let _e7050 = (_e6989 + ((_e7039.x + (_e7015.x * (_e7039.y + (_e7015.y * _e7039.z)))) * 4i));
                    let _e7051 = (vec3<f32>(1f, 1f, 1f) - _e7021);
                    let _e7058 = ((((((vec3<f32>(_e7039) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6978) * _e6952) * 2f) - _e6952) - _e6951);
                    let _e7064 = (dot((_e7058 * inverseSqrt(max(dot(_e7058, _e7058), 0.0000000001f))), _e6993) + 1f);
                    let _e7067 = (_e7051.x * _e7051.y);
                    let _e7074 = (_e7050 + 3i);
                    let _e7078 = global_3.member[_e7074][1u];
                    let _e7083 = (((_e7067 * _e7051.z) * ((0.25f * (_e7064 * _e7064)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7078).y > 0.5f)));
                    let _e7086 = global_3.member[_e7050];
                    let _e7090 = global_3.member[(_e7050 + 1i)];
                    let _e7094 = global_3.member[(_e7050 + 2i)];
                    let _e7097 = global_3.member[_e7074];
                    let _e7099 = unpack2x16float(_e7086.x);
                    let _e7101 = unpack2x16float(_e7086.y);
                    let _e7103 = unpack2x16float(_e7086.z);
                    let _e7105 = unpack2x16float(_e7086.w);
                    let _e7107 = unpack2x16float(_e7090.x);
                    let _e7109 = unpack2x16float(_e7090.y);
                    let _e7111 = unpack2x16float(_e7090.z);
                    let _e7113 = unpack2x16float(_e7090.w);
                    let _e7115 = unpack2x16float(_e7094.x);
                    let _e7117 = unpack2x16float(_e7094.y);
                    let _e7119 = unpack2x16float(_e7094.z);
                    let _e7121 = unpack2x16float(_e7094.w);
                    let _e7123 = unpack2x16float(_e7097.x);
                    let _e7179 = ((((((((((vec3<f32>(_e7099.x, _e7099.y, _e7101.x) * 0.282095f) + (vec3<f32>(_e7101.y, _e7103.x, _e7103.y) * _e7022)) + (vec3<f32>(_e7105.x, _e7105.y, _e7107.x) * _e7023)) + (vec3<f32>(_e7107.y, _e7109.x, _e7109.y) * _e7024)) + (vec3<f32>(_e7111.x, _e7111.y, _e7113.x) * _e7026)) + (vec3<f32>(_e7113.y, _e7115.x, _e7115.y) * _e7028)) + (vec3<f32>(_e7117.x, _e7117.y, _e7119.x) * _e7032)) + (vec3<f32>(_e7119.y, _e7121.x, _e7121.y) * _e7033)) + (vec3<f32>(_e7123.x, _e7123.y, unpack2x16float(_e7097.y).x) * _e7037)) * _e7083);
                    let _e7185 = min((_e7019 + vec3<i32>(1i, 0i, 0i)), _e7038);
                    let _e7194 = (_e6989 + ((_e7185.x + (_e7015.x * (_e7185.y + (_e7015.y * _e7185.z)))) * 4i));
                    let _e7201 = ((((((vec3<f32>(_e7185) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6978) * _e6952) * 2f) - _e6952) - _e6951);
                    let _e7207 = (dot((_e7201 * inverseSqrt(max(dot(_e7201, _e7201), 0.0000000001f))), _e6993) + 1f);
                    let _e7209 = (_e7021.x * _e7051.y);
                    let _e7215 = (_e7194 + 3i);
                    let _e7219 = global_3.member[_e7215][1u];
                    let _e7224 = (((_e7209 * _e7051.z) * ((0.25f * (_e7207 * _e7207)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7219).y > 0.5f)));
                    let _e7227 = global_3.member[_e7194];
                    let _e7231 = global_3.member[(_e7194 + 1i)];
                    let _e7235 = global_3.member[(_e7194 + 2i)];
                    let _e7238 = global_3.member[_e7215];
                    let _e7240 = unpack2x16float(_e7227.x);
                    let _e7242 = unpack2x16float(_e7227.y);
                    let _e7244 = unpack2x16float(_e7227.z);
                    let _e7246 = unpack2x16float(_e7227.w);
                    let _e7248 = unpack2x16float(_e7231.x);
                    let _e7250 = unpack2x16float(_e7231.y);
                    let _e7252 = unpack2x16float(_e7231.z);
                    let _e7254 = unpack2x16float(_e7231.w);
                    let _e7256 = unpack2x16float(_e7235.x);
                    let _e7258 = unpack2x16float(_e7235.y);
                    let _e7260 = unpack2x16float(_e7235.z);
                    let _e7262 = unpack2x16float(_e7235.w);
                    let _e7264 = unpack2x16float(_e7238.x);
                    let _e7320 = ((((((((((vec3<f32>(_e7240.x, _e7240.y, _e7242.x) * 0.282095f) + (vec3<f32>(_e7242.y, _e7244.x, _e7244.y) * _e7022)) + (vec3<f32>(_e7246.x, _e7246.y, _e7248.x) * _e7023)) + (vec3<f32>(_e7248.y, _e7250.x, _e7250.y) * _e7024)) + (vec3<f32>(_e7252.x, _e7252.y, _e7254.x) * _e7026)) + (vec3<f32>(_e7254.y, _e7256.x, _e7256.y) * _e7028)) + (vec3<f32>(_e7258.x, _e7258.y, _e7260.x) * _e7032)) + (vec3<f32>(_e7260.y, _e7262.x, _e7262.y) * _e7033)) + (vec3<f32>(_e7264.x, _e7264.y, unpack2x16float(_e7238.y).x) * _e7037)) * _e7224);
                    let _e7327 = min((_e7019 + vec3<i32>(0i, 1i, 0i)), _e7038);
                    let _e7336 = (_e6989 + ((_e7327.x + (_e7015.x * (_e7327.y + (_e7015.y * _e7327.z)))) * 4i));
                    let _e7343 = ((((((vec3<f32>(_e7327) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6978) * _e6952) * 2f) - _e6952) - _e6951);
                    let _e7349 = (dot((_e7343 * inverseSqrt(max(dot(_e7343, _e7343), 0.0000000001f))), _e6993) + 1f);
                    let _e7351 = (_e7051.x * _e7021.y);
                    let _e7357 = (_e7336 + 3i);
                    let _e7361 = global_3.member[_e7357][1u];
                    let _e7366 = (((_e7351 * _e7051.z) * ((0.25f * (_e7349 * _e7349)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7361).y > 0.5f)));
                    let _e7369 = global_3.member[_e7336];
                    let _e7373 = global_3.member[(_e7336 + 1i)];
                    let _e7377 = global_3.member[(_e7336 + 2i)];
                    let _e7380 = global_3.member[_e7357];
                    let _e7382 = unpack2x16float(_e7369.x);
                    let _e7384 = unpack2x16float(_e7369.y);
                    let _e7386 = unpack2x16float(_e7369.z);
                    let _e7388 = unpack2x16float(_e7369.w);
                    let _e7390 = unpack2x16float(_e7373.x);
                    let _e7392 = unpack2x16float(_e7373.y);
                    let _e7394 = unpack2x16float(_e7373.z);
                    let _e7396 = unpack2x16float(_e7373.w);
                    let _e7398 = unpack2x16float(_e7377.x);
                    let _e7400 = unpack2x16float(_e7377.y);
                    let _e7402 = unpack2x16float(_e7377.z);
                    let _e7404 = unpack2x16float(_e7377.w);
                    let _e7406 = unpack2x16float(_e7380.x);
                    let _e7462 = ((((((((((vec3<f32>(_e7382.x, _e7382.y, _e7384.x) * 0.282095f) + (vec3<f32>(_e7384.y, _e7386.x, _e7386.y) * _e7022)) + (vec3<f32>(_e7388.x, _e7388.y, _e7390.x) * _e7023)) + (vec3<f32>(_e7390.y, _e7392.x, _e7392.y) * _e7024)) + (vec3<f32>(_e7394.x, _e7394.y, _e7396.x) * _e7026)) + (vec3<f32>(_e7396.y, _e7398.x, _e7398.y) * _e7028)) + (vec3<f32>(_e7400.x, _e7400.y, _e7402.x) * _e7032)) + (vec3<f32>(_e7402.y, _e7404.x, _e7404.y) * _e7033)) + (vec3<f32>(_e7406.x, _e7406.y, unpack2x16float(_e7380.y).x) * _e7037)) * _e7366);
                    let _e7469 = min((_e7019 + vec3<i32>(1i, 1i, 0i)), _e7038);
                    let _e7478 = (_e6989 + ((_e7469.x + (_e7015.x * (_e7469.y + (_e7015.y * _e7469.z)))) * 4i));
                    let _e7485 = ((((((vec3<f32>(_e7469) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6978) * _e6952) * 2f) - _e6952) - _e6951);
                    let _e7491 = (dot((_e7485 * inverseSqrt(max(dot(_e7485, _e7485), 0.0000000001f))), _e6993) + 1f);
                    let _e7492 = (_e7021.x * _e7021.y);
                    let _e7498 = (_e7478 + 3i);
                    let _e7502 = global_3.member[_e7498][1u];
                    let _e7507 = (((_e7492 * _e7051.z) * ((0.25f * (_e7491 * _e7491)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7502).y > 0.5f)));
                    let _e7510 = global_3.member[_e7478];
                    let _e7514 = global_3.member[(_e7478 + 1i)];
                    let _e7518 = global_3.member[(_e7478 + 2i)];
                    let _e7521 = global_3.member[_e7498];
                    let _e7523 = unpack2x16float(_e7510.x);
                    let _e7525 = unpack2x16float(_e7510.y);
                    let _e7527 = unpack2x16float(_e7510.z);
                    let _e7529 = unpack2x16float(_e7510.w);
                    let _e7531 = unpack2x16float(_e7514.x);
                    let _e7533 = unpack2x16float(_e7514.y);
                    let _e7535 = unpack2x16float(_e7514.z);
                    let _e7537 = unpack2x16float(_e7514.w);
                    let _e7539 = unpack2x16float(_e7518.x);
                    let _e7541 = unpack2x16float(_e7518.y);
                    let _e7543 = unpack2x16float(_e7518.z);
                    let _e7545 = unpack2x16float(_e7518.w);
                    let _e7547 = unpack2x16float(_e7521.x);
                    let _e7603 = ((((((((((vec3<f32>(_e7523.x, _e7523.y, _e7525.x) * 0.282095f) + (vec3<f32>(_e7525.y, _e7527.x, _e7527.y) * _e7022)) + (vec3<f32>(_e7529.x, _e7529.y, _e7531.x) * _e7023)) + (vec3<f32>(_e7531.y, _e7533.x, _e7533.y) * _e7024)) + (vec3<f32>(_e7535.x, _e7535.y, _e7537.x) * _e7026)) + (vec3<f32>(_e7537.y, _e7539.x, _e7539.y) * _e7028)) + (vec3<f32>(_e7541.x, _e7541.y, _e7543.x) * _e7032)) + (vec3<f32>(_e7543.y, _e7545.x, _e7545.y) * _e7033)) + (vec3<f32>(_e7547.x, _e7547.y, unpack2x16float(_e7521.y).x) * _e7037)) * _e7507);
                    let _e7610 = min((_e7019 + vec3<i32>(0i, 0i, 1i)), _e7038);
                    let _e7619 = (_e6989 + ((_e7610.x + (_e7015.x * (_e7610.y + (_e7015.y * _e7610.z)))) * 4i));
                    let _e7626 = ((((((vec3<f32>(_e7610) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6978) * _e6952) * 2f) - _e6952) - _e6951);
                    let _e7632 = (dot((_e7626 * inverseSqrt(max(dot(_e7626, _e7626), 0.0000000001f))), _e6993) + 1f);
                    let _e7639 = (_e7619 + 3i);
                    let _e7643 = global_3.member[_e7639][1u];
                    let _e7648 = (((_e7067 * _e7021.z) * ((0.25f * (_e7632 * _e7632)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7643).y > 0.5f)));
                    let _e7651 = global_3.member[_e7619];
                    let _e7655 = global_3.member[(_e7619 + 1i)];
                    let _e7659 = global_3.member[(_e7619 + 2i)];
                    let _e7662 = global_3.member[_e7639];
                    let _e7664 = unpack2x16float(_e7651.x);
                    let _e7666 = unpack2x16float(_e7651.y);
                    let _e7668 = unpack2x16float(_e7651.z);
                    let _e7670 = unpack2x16float(_e7651.w);
                    let _e7672 = unpack2x16float(_e7655.x);
                    let _e7674 = unpack2x16float(_e7655.y);
                    let _e7676 = unpack2x16float(_e7655.z);
                    let _e7678 = unpack2x16float(_e7655.w);
                    let _e7680 = unpack2x16float(_e7659.x);
                    let _e7682 = unpack2x16float(_e7659.y);
                    let _e7684 = unpack2x16float(_e7659.z);
                    let _e7686 = unpack2x16float(_e7659.w);
                    let _e7688 = unpack2x16float(_e7662.x);
                    let _e7744 = ((((((((((vec3<f32>(_e7664.x, _e7664.y, _e7666.x) * 0.282095f) + (vec3<f32>(_e7666.y, _e7668.x, _e7668.y) * _e7022)) + (vec3<f32>(_e7670.x, _e7670.y, _e7672.x) * _e7023)) + (vec3<f32>(_e7672.y, _e7674.x, _e7674.y) * _e7024)) + (vec3<f32>(_e7676.x, _e7676.y, _e7678.x) * _e7026)) + (vec3<f32>(_e7678.y, _e7680.x, _e7680.y) * _e7028)) + (vec3<f32>(_e7682.x, _e7682.y, _e7684.x) * _e7032)) + (vec3<f32>(_e7684.y, _e7686.x, _e7686.y) * _e7033)) + (vec3<f32>(_e7688.x, _e7688.y, unpack2x16float(_e7662.y).x) * _e7037)) * _e7648);
                    let _e7751 = min((_e7019 + vec3<i32>(1i, 0i, 1i)), _e7038);
                    let _e7760 = (_e6989 + ((_e7751.x + (_e7015.x * (_e7751.y + (_e7015.y * _e7751.z)))) * 4i));
                    let _e7767 = ((((((vec3<f32>(_e7751) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6978) * _e6952) * 2f) - _e6952) - _e6951);
                    let _e7773 = (dot((_e7767 * inverseSqrt(max(dot(_e7767, _e7767), 0.0000000001f))), _e6993) + 1f);
                    let _e7779 = (_e7760 + 3i);
                    let _e7783 = global_3.member[_e7779][1u];
                    let _e7788 = (((_e7209 * _e7021.z) * ((0.25f * (_e7773 * _e7773)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7783).y > 0.5f)));
                    let _e7791 = global_3.member[_e7760];
                    let _e7795 = global_3.member[(_e7760 + 1i)];
                    let _e7799 = global_3.member[(_e7760 + 2i)];
                    let _e7802 = global_3.member[_e7779];
                    let _e7804 = unpack2x16float(_e7791.x);
                    let _e7806 = unpack2x16float(_e7791.y);
                    let _e7808 = unpack2x16float(_e7791.z);
                    let _e7810 = unpack2x16float(_e7791.w);
                    let _e7812 = unpack2x16float(_e7795.x);
                    let _e7814 = unpack2x16float(_e7795.y);
                    let _e7816 = unpack2x16float(_e7795.z);
                    let _e7818 = unpack2x16float(_e7795.w);
                    let _e7820 = unpack2x16float(_e7799.x);
                    let _e7822 = unpack2x16float(_e7799.y);
                    let _e7824 = unpack2x16float(_e7799.z);
                    let _e7826 = unpack2x16float(_e7799.w);
                    let _e7828 = unpack2x16float(_e7802.x);
                    let _e7884 = ((((((((((vec3<f32>(_e7804.x, _e7804.y, _e7806.x) * 0.282095f) + (vec3<f32>(_e7806.y, _e7808.x, _e7808.y) * _e7022)) + (vec3<f32>(_e7810.x, _e7810.y, _e7812.x) * _e7023)) + (vec3<f32>(_e7812.y, _e7814.x, _e7814.y) * _e7024)) + (vec3<f32>(_e7816.x, _e7816.y, _e7818.x) * _e7026)) + (vec3<f32>(_e7818.y, _e7820.x, _e7820.y) * _e7028)) + (vec3<f32>(_e7822.x, _e7822.y, _e7824.x) * _e7032)) + (vec3<f32>(_e7824.y, _e7826.x, _e7826.y) * _e7033)) + (vec3<f32>(_e7828.x, _e7828.y, unpack2x16float(_e7802.y).x) * _e7037)) * _e7788);
                    let _e7891 = min((_e7019 + vec3<i32>(0i, 1i, 1i)), _e7038);
                    let _e7900 = (_e6989 + ((_e7891.x + (_e7015.x * (_e7891.y + (_e7015.y * _e7891.z)))) * 4i));
                    let _e7907 = ((((((vec3<f32>(_e7891) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6978) * _e6952) * 2f) - _e6952) - _e6951);
                    let _e7913 = (dot((_e7907 * inverseSqrt(max(dot(_e7907, _e7907), 0.0000000001f))), _e6993) + 1f);
                    let _e7919 = (_e7900 + 3i);
                    let _e7923 = global_3.member[_e7919][1u];
                    let _e7928 = (((_e7351 * _e7021.z) * ((0.25f * (_e7913 * _e7913)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7923).y > 0.5f)));
                    let _e7931 = global_3.member[_e7900];
                    let _e7935 = global_3.member[(_e7900 + 1i)];
                    let _e7939 = global_3.member[(_e7900 + 2i)];
                    let _e7942 = global_3.member[_e7919];
                    let _e7944 = unpack2x16float(_e7931.x);
                    let _e7946 = unpack2x16float(_e7931.y);
                    let _e7948 = unpack2x16float(_e7931.z);
                    let _e7950 = unpack2x16float(_e7931.w);
                    let _e7952 = unpack2x16float(_e7935.x);
                    let _e7954 = unpack2x16float(_e7935.y);
                    let _e7956 = unpack2x16float(_e7935.z);
                    let _e7958 = unpack2x16float(_e7935.w);
                    let _e7960 = unpack2x16float(_e7939.x);
                    let _e7962 = unpack2x16float(_e7939.y);
                    let _e7964 = unpack2x16float(_e7939.z);
                    let _e7966 = unpack2x16float(_e7939.w);
                    let _e7968 = unpack2x16float(_e7942.x);
                    let _e8024 = ((((((((((vec3<f32>(_e7944.x, _e7944.y, _e7946.x) * 0.282095f) + (vec3<f32>(_e7946.y, _e7948.x, _e7948.y) * _e7022)) + (vec3<f32>(_e7950.x, _e7950.y, _e7952.x) * _e7023)) + (vec3<f32>(_e7952.y, _e7954.x, _e7954.y) * _e7024)) + (vec3<f32>(_e7956.x, _e7956.y, _e7958.x) * _e7026)) + (vec3<f32>(_e7958.y, _e7960.x, _e7960.y) * _e7028)) + (vec3<f32>(_e7962.x, _e7962.y, _e7964.x) * _e7032)) + (vec3<f32>(_e7964.y, _e7966.x, _e7966.y) * _e7033)) + (vec3<f32>(_e7968.x, _e7968.y, unpack2x16float(_e7942.y).x) * _e7037)) * _e7928);
                    let _e8031 = min((_e7019 + vec3<i32>(1i, 1i, 1i)), _e7038);
                    let _e8040 = (_e6989 + ((_e8031.x + (_e7015.x * (_e8031.y + (_e7015.y * _e8031.z)))) * 4i));
                    let _e8047 = ((((((vec3<f32>(_e8031) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6978) * _e6952) * 2f) - _e6952) - _e6951);
                    let _e8053 = (dot((_e8047 * inverseSqrt(max(dot(_e8047, _e8047), 0.0000000001f))), _e6993) + 1f);
                    let _e8059 = (_e8040 + 3i);
                    let _e8063 = global_3.member[_e8059][1u];
                    let _e8068 = (((_e7492 * _e7021.z) * ((0.25f * (_e8053 * _e8053)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8063).y > 0.5f)));
                    let _e8071 = global_3.member[_e8040];
                    let _e8075 = global_3.member[(_e8040 + 1i)];
                    let _e8079 = global_3.member[(_e8040 + 2i)];
                    let _e8082 = global_3.member[_e8059];
                    let _e8084 = unpack2x16float(_e8071.x);
                    let _e8086 = unpack2x16float(_e8071.y);
                    let _e8088 = unpack2x16float(_e8071.z);
                    let _e8090 = unpack2x16float(_e8071.w);
                    let _e8092 = unpack2x16float(_e8075.x);
                    let _e8094 = unpack2x16float(_e8075.y);
                    let _e8096 = unpack2x16float(_e8075.z);
                    let _e8098 = unpack2x16float(_e8075.w);
                    let _e8100 = unpack2x16float(_e8079.x);
                    let _e8102 = unpack2x16float(_e8079.y);
                    let _e8104 = unpack2x16float(_e8079.z);
                    let _e8106 = unpack2x16float(_e8079.w);
                    let _e8108 = unpack2x16float(_e8082.x);
                    let _e8164 = ((((((((((vec3<f32>(_e8084.x, _e8084.y, _e8086.x) * 0.282095f) + (vec3<f32>(_e8086.y, _e8088.x, _e8088.y) * _e7022)) + (vec3<f32>(_e8090.x, _e8090.y, _e8092.x) * _e7023)) + (vec3<f32>(_e8092.y, _e8094.x, _e8094.y) * _e7024)) + (vec3<f32>(_e8096.x, _e8096.y, _e8098.x) * _e7026)) + (vec3<f32>(_e8098.y, _e8100.x, _e8100.y) * _e7028)) + (vec3<f32>(_e8102.x, _e8102.y, _e8104.x) * _e7032)) + (vec3<f32>(_e8104.y, _e8106.x, _e8106.y) * _e7033)) + (vec3<f32>(_e8108.x, _e8108.y, unpack2x16float(_e8082.y).x) * _e7037)) * _e8068);
                    let _e8169 = (((((((vec4<f32>(_e7179.x, _e7179.y, _e7179.z, _e7083) + vec4<f32>(_e7320.x, _e7320.y, _e7320.z, _e7224)) + vec4<f32>(_e7462.x, _e7462.y, _e7462.z, _e7366)) + vec4<f32>(_e7603.x, _e7603.y, _e7603.z, _e7507)) + vec4<f32>(_e7744.x, _e7744.y, _e7744.z, _e7648)) + vec4<f32>(_e7884.x, _e7884.y, _e7884.z, _e7788)) + vec4<f32>(_e8024.x, _e8024.y, _e8024.z, _e7928)) + vec4<f32>(_e8164.x, _e8164.y, _e8164.z, _e8068));
                    phi_24342_ = _e6914;
                    if (_e8169.w > 0.00001f) {
                        phi_24342_ = mix(_e6914, ((max(_e8169.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8169.w)) * _e6983.z), vec3(_e6971));
                    }
                    let _e8181 = phi_24342_;
                    phi_24341_ = _e8181;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8183 = phi_24341_;
                    phi_23994_ = _e8183;
                    phi_23993_ = (_e6916 + 1i);
                }
            }
            let _e8482 = local_67;
            phi_23995_ = _e8482;
        }
        let _e8186 = phi_23995_;
        phi_24026_ = (_e8186 * _e1708);
    }
    let _e8189 = phi_24026_;
    let _e8192 = global.member_33[3u];
    phi_24027_ = _e8189;
    if (_e8192 > 0.5f) {
        phi_24027_ = (_e8189 / (vec3<f32>(1f, 1f, 1f) + _e8189));
    }
    let _e8197 = phi_24027_;
    global_33 = vec4<f32>(_e8197.x, _e8197.y, _e8197.z, (_e468 * _e473));
    let _e8202 = global_35;
    let _e8203 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8203.w <= 0f) {
                phi_24172_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_24172_ = (((_e8203.xy / vec2(_e8203.w)) - (_e8202.xy / vec2(_e8202.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8217 = phi_24172_;
    global_34 = _e8217;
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

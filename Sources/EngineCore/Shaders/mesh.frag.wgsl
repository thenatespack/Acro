// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: bc7ed7ae85131fa9
// glsl-fnv1a64: 508e69670ad04374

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
var<private> global_27: bool;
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
    var phi_11207_: vec2<f32>;
    var phi_11208_: vec2<f32>;
    var phi_11209_: vec2<f32>;
    var phi_11210_: vec2<f32>;
    var phi_11211_: vec2<f32>;
    var phi_11212_: vec2<f32>;
    var phi_11213_: vec2<f32>;
    var phi_11214_: vec2<f32>;
    var phi_11215_: vec2<f32>;
    var phi_11216_: vec4<f32>;
    var phi_11217_: vec4<f32>;
    var phi_11218_: vec4<f32>;
    var phi_11389_: vec4<f32>;
    var phi_11367_: vec2<f32>;
    var phi_11340_: vec4<f32>;
    var phi_11320_: vec2<f32>;
    var phi_11295_: vec4<f32>;
    var phi_11276_: vec2<f32>;
    var phi_11257_: vec3<f32>;
    var phi_11237_: vec3<f32>;
    var phi_11219_: vec4<f32>;
    var phi_11222_: vec3<f32>;
    var phi_11220_: f32;
    var local_22: vec3<f32>;
    var phi_12211_: vec2<f32>;
    var phi_12138_: f32;
    var phi_11558_: vec3<f32>;
    var phi_11225_: vec3<f32>;
    var phi_11252_: vec3<f32>;
    var phi_12022_: vec4<f32>;
    var phi_11234_: vec3<f32>;
    var phi_11226_: vec3<f32>;
    var phi_11307_: vec2<f32>;
    var phi_11308_: vec3<f32>;
    var phi_11358_: vec3<f32>;
    var phi_11351_: vec2<f32>;
    var phi_11352_: vec3<f32>;
    var phi_11407_: vec3<f32>;
    var phi_11400_: vec2<f32>;
    var phi_11401_: vec3<f32>;
    var phi_11408_: vec3<f32>;
    var phi_11228_: vec2<f32>;
    var phi_11229_: vec3<f32>;
    var phi_11414_: vec3<f32>;
    var phi_11413_: vec3<f32>;
    var phi_11412_: vec3<f32>;
    var phi_11409_: f32;
    var phi_3456_: bool;
    var phi_12296_: vec3<f32>;
    var phi_11415_: i32;
    var phi_5957_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11417_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6147_: bool;
    var phi_6154_: bool;
    var phi_6161_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11434_: vec2<f32>;
    var phi_11432_: f32;
    var phi_11431_: f32;
    var phi_11430_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11422_: f32;
    var phi_11419_: i32;
    var phi_11428_: f32;
    var phi_11425_: i32;
    var local_33: f32;
    var phi_11429_: f32;
    var phi_11433_: f32;
    var phi_11435_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11446_: f32;
    var phi_6633_: bool;
    var phi_6640_: bool;
    var phi_6647_: bool;
    var local_38: f32;
    var phi_11464_: vec2<f32>;
    var phi_11462_: f32;
    var phi_11461_: f32;
    var phi_11460_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11452_: f32;
    var phi_11449_: i32;
    var phi_11458_: f32;
    var phi_11455_: i32;
    var local_41: f32;
    var phi_11459_: f32;
    var phi_11463_: f32;
    var phi_11465_: f32;
    var phi_11491_: f32;
    var phi_11488_: vec3<f32>;
    var phi_11490_: f32;
    var phi_11487_: vec3<f32>;
    var phi_11493_: vec3<f32>;
    var phi_11492_: f32;
    var local_42: f32;
    var phi_11523_: f32;
    var phi_11522_: f32;
    var phi_11521_: i32;
    var phi_11533_: f32;
    var phi_11529_: f32;
    var phi_11524_: i32;
    var phi_7130_: bool;
    var phi_7138_: bool;
    var local_43: f32;
    var phi_7175_: bool;
    var phi_12852_: f32;
    var phi_12851_: f32;
    var local_44: f32;
    var local_45: f32;
    var local_46: f32;
    var phi_11538_: f32;
    var phi_12358_: f32;
    var phi_12357_: f32;
    var phi_12277_: vec3<f32>;
    var phi_11864_: vec4<f32>;
    var phi_11966_: vec4<f32>;
    var phi_11967_: vec4<f32>;
    var phi_11968_: vec4<f32>;
    var phi_11969_: f32;
    var phi_11994_: vec4<f32>;
    var phi_12006_: vec4<f32>;
    var phi_12007_: vec4<f32>;
    var phi_12008_: vec4<f32>;
    var phi_12075_: f32;
    var phi_12460_: f32;
    var phi_12639_: vec3<f32>;
    var phi_12638_: i32;
    var local_47: vec3<f32>;
    var phi_12640_: vec3<f32>;
    var phi_12650_: vec3<f32>;
    var phi_12647_: u32;
    var phi_7731_: bool;
    var phi_7738_: bool;
    var phi_7745_: bool;
    var phi_7752_: bool;
    var phi_12735_: vec2<f32>;
    var phi_12733_: f32;
    var phi_12732_: f32;
    var phi_12731_: i32;
    var local_48: f32;
    var local_49: f32;
    var phi_12723_: f32;
    var phi_12720_: i32;
    var phi_12729_: f32;
    var phi_12726_: i32;
    var local_50: f32;
    var phi_12730_: f32;
    var phi_12734_: f32;
    var phi_7824_: bool;
    var phi_12703_: i32;
    var phi_12702_: i32;
    var phi_12700_: f32;
    var phi_12719_: vec2<f32>;
    var phi_12717_: f32;
    var phi_12716_: f32;
    var phi_12715_: i32;
    var local_51: f32;
    var local_52: f32;
    var phi_12707_: f32;
    var phi_12704_: i32;
    var phi_12713_: f32;
    var phi_12710_: i32;
    var local_53: f32;
    var phi_12714_: f32;
    var phi_12718_: f32;
    var phi_12736_: f32;
    var phi_12802_: vec3<f32>;
    var phi_12649_: vec3<f32>;
    var phi_12105_: vec4<f32>;
    var phi_12119_: vec4<f32>;
    var phi_12120_: vec4<f32>;
    var phi_12121_: vec4<f32>;
    var phi_12286_: f32;
    var phi_12268_: f32;
    var phi_12342_: vec3<f32>;
    var phi_12341_: vec3<f32>;
    var phi_12346_: f32;
    var phi_12345_: f32;
    var phi_12474_: vec3<f32>;
    var phi_12378_: vec3<f32>;
    var phi_12377_: i32;
    var local_54: vec3<f32>;
    var phi_12381_: i32;
    var phi_12382_: i32;
    var phi_12388_: i32;
    var phi_12389_: i32;
    var phi_12432_: vec3<f32>;
    var phi_12420_: vec2<f32>;
    var phi_12396_: vec3<f32>;
    var phi_3982_: bool;
    var phi_12416_: f32;
    var phi_12415_: vec3<f32>;
    var phi_12414_: i32;
    var local_55: vec3<f32>;
    var local_56: f32;
    var phi_12417_: vec3<f32>;
    var phi_12441_: vec3<f32>;
    var phi_12596_: vec3<f32>;
    var phi_12477_: u32;
    var phi_9780_: bool;
    var phi_9787_: bool;
    var phi_9794_: bool;
    var phi_9801_: bool;
    var phi_12513_: vec2<f32>;
    var phi_12511_: f32;
    var phi_12510_: f32;
    var phi_12509_: i32;
    var local_57: f32;
    var local_58: f32;
    var phi_12501_: f32;
    var phi_12498_: i32;
    var phi_12507_: f32;
    var phi_12504_: i32;
    var local_59: f32;
    var phi_12508_: f32;
    var phi_12512_: f32;
    var phi_9873_: bool;
    var phi_12481_: i32;
    var phi_12480_: i32;
    var phi_12478_: f32;
    var phi_12497_: vec2<f32>;
    var phi_12495_: f32;
    var phi_12494_: f32;
    var phi_12493_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_12485_: f32;
    var phi_12482_: i32;
    var phi_12491_: f32;
    var phi_12488_: i32;
    var local_62: f32;
    var phi_12492_: f32;
    var phi_12496_: f32;
    var phi_12514_: f32;
    var phi_12594_: vec3<f32>;
    var phi_12651_: vec3<f32>;
    var phi_12648_: vec3<f32>;
    var phi_12694_: f32;
    var phi_12697_: f32;
    var phi_12698_: vec3<f32>;
    var phi_12699_: vec2<f32>;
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

    let _e257 = global_9.member_2;
    let _e259 = global_24;
    let _e263 = global_9.member_2[2u];
    let _e266 = global_9.member_3;
    let _e271 = global_9.member_3[2u];
    let _e273 = vec2<f32>((dot(_e257.xy, _e259) + _e263), (dot(_e266.xy, _e259) + _e271));
    let _e276 = global_9.member_7[0u];
    let _e277 = (_e276 > 0f);
    if _e277 {
        let _e280 = global_9.member_7[1u];
        let _e281 = global_13;
        let _e282 = global_14;
        let _e283 = global_15;
        let _e286 = global_10;
        let _e289 = normalize((transpose(mat3x3<f32>(_e281, _e282, _e283)) * normalize(_e286)));
        let _e292 = max((abs(_e289) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e293 = (_e292 * _e292);
        let _e301 = (_e293 / vec3(max(((_e293.x + _e293.y) + _e293.z), 0.00000001f)));
        let _e302 = global_12;
        let _e303 = (_e302 * _e276);
        let _e304 = dpdx(_e302);
        let _e305 = (_e304 * _e276);
        let _e306 = dpdy(_e302);
        let _e307 = (_e306 * _e276);
        let _e309 = global_9.member_7;
        let _e310 = _e309.zw;
        let _e313 = ((_e280 > 0.5f) && (_e280 < 1.5f));
        if _e313 {
            phi_11207_ = _e303.yz;
        } else {
            phi_11207_ = vec2<f32>(_e303.z, -(_e303.y));
        }
        let _e320 = phi_11207_;
        let _e321 = (_e320 + _e310);
        let _e322 = (_e280 > 1.5f);
        if _e322 {
            phi_11208_ = _e303.zx;
        } else {
            phi_11208_ = _e303.xz;
        }
        let _e326 = phi_11208_;
        let _e327 = (_e326 + _e310);
        if _e313 {
            phi_11209_ = _e303.yx;
        } else {
            phi_11209_ = vec2<f32>(_e303.x, -(_e303.y));
        }
        let _e334 = phi_11209_;
        let _e335 = (_e334 + _e310);
        if _e313 {
            phi_11210_ = _e305.yz;
        } else {
            phi_11210_ = vec2<f32>(_e305.z, -(_e305.y));
        }
        let _e342 = phi_11210_;
        if _e313 {
            phi_11211_ = _e307.yz;
        } else {
            phi_11211_ = vec2<f32>(_e307.z, -(_e307.y));
        }
        let _e349 = phi_11211_;
        let _e354 = vec4<f32>(_e342.x, _e342.y, _e349.x, _e349.y);
        if _e322 {
            phi_11212_ = _e305.zx;
        } else {
            phi_11212_ = _e305.xz;
        }
        let _e358 = phi_11212_;
        if _e322 {
            phi_11213_ = _e307.zx;
        } else {
            phi_11213_ = _e307.xz;
        }
        let _e362 = phi_11213_;
        let _e367 = vec4<f32>(_e358.x, _e358.y, _e362.x, _e362.y);
        if _e313 {
            phi_11214_ = _e305.yx;
        } else {
            phi_11214_ = vec2<f32>(_e305.x, -(_e305.y));
        }
        let _e374 = phi_11214_;
        if _e313 {
            phi_11215_ = _e307.yx;
        } else {
            phi_11215_ = vec2<f32>(_e307.x, -(_e307.y));
        }
        let _e381 = phi_11215_;
        let _e386 = vec4<f32>(_e374.x, _e374.y, _e381.x, _e381.y);
        phi_11216_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e301.x > 0f) {
            let _e391 = textureSampleGrad(global_25, global_6, _e321, _e354.xy, _e354.zw);
            phi_11216_ = (_e391 * _e301.x);
        }
        let _e394 = phi_11216_;
        phi_11217_ = _e394;
        if (_e301.y > 0f) {
            let _e399 = textureSampleGrad(global_25, global_6, _e327, _e367.xy, _e367.zw);
            phi_11217_ = (_e394 + (_e399 * _e301.y));
        }
        let _e403 = phi_11217_;
        phi_11218_ = _e403;
        if (_e301.z > 0f) {
            let _e408 = textureSampleGrad(global_25, global_6, _e335, _e386.xy, _e386.zw);
            phi_11218_ = (_e403 + (_e408 * _e301.z));
        }
        let _e412 = phi_11218_;
        phi_11389_ = _e386;
        phi_11367_ = _e335;
        phi_11340_ = _e367;
        phi_11320_ = _e327;
        phi_11295_ = _e354;
        phi_11276_ = _e321;
        phi_11257_ = _e301;
        phi_11237_ = _e289;
        phi_11219_ = _e412;
    } else {
        let _e413 = textureSample(global_25, global_6, _e273);
        phi_11389_ = vec4<f32>();
        phi_11367_ = vec2<f32>();
        phi_11340_ = vec4<f32>();
        phi_11320_ = vec2<f32>();
        phi_11295_ = vec4<f32>();
        phi_11276_ = vec2<f32>();
        phi_11257_ = vec3<f32>();
        phi_11237_ = vec3<f32>();
        phi_11219_ = _e413;
    }
    let _e415 = phi_11389_;
    let _e417 = phi_11367_;
    let _e419 = phi_11340_;
    let _e421 = phi_11320_;
    let _e423 = phi_11295_;
    let _e425 = phi_11276_;
    let _e427 = phi_11257_;
    let _e429 = phi_11237_;
    let _e431 = phi_11219_;
    let _e432 = global_26;
    let _e433 = _e432.xyz;
    let _e435 = global_9.member;
    let _e438 = _e431.xyz;
    let _e439 = ((_e433 * _e435.xyz) * _e438);
    let _e441 = global_26[3u];
    let _e444 = global_9.member[3u];
    let _e450 = global_9.member_1[0u];
    phi_11222_ = _e439;
    if (_e450 > 0.5f) {
        let _e452 = global_18;
        let _e455 = floor((_e452.xz * vec2<f32>(0.5f, 0.5f)));
        let _e459 = abs((_e455.x + _e455.y));
        phi_11222_ = (_e439 * select(0.75f, 1f, ((_e459 - (floor((_e459 / 2f)) * 2f)) < 0.5f)));
    }
    let _e468 = phi_11222_;
    let _e471 = global_9.member_3[3u];
    phi_12211_ = vec2<f32>(0f, 0f);
    phi_12138_ = 0f;
    phi_11558_ = _e468;
    if (_e471 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e476 = global_9.member_2[3u];
                let _e478 = vec4<f32>(_e476, _e471, 0f, 0f).xyy;
                let _e480 = floor((_e478 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e482 = (_e478 - (_e480 * 65536f));
                let _e484 = floor((_e482 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e486 = (_e482 - (_e484 * 256f));
                let _e498 = (_e480.y - 128f);
                let _e505 = (floor((_e498 * 0.03125f)) * 0.33333334f);
                let _e509 = global_10;
                let _e510 = normalize(_e509);
                let _e511 = global_11;
                let _e512 = _e511.xyz;
                let _e513 = dot(_e510, _e512);
                let _e519 = ((_e513 / max(length((_e512 - (_e510 * _e513))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e486.x, _e484.x, _e480.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_63 = (vec2<f32>(_e486.y, _e484.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e519) < -2f) {
                    phi_11220_ = 0f;
                    break;
                }
                let _e522 = global_12;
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
                phi_11220_ = smoothstep(-(_e847), _e847, ((_e519 + -24.45f) + ((((mix(mix(mix((f32(((_e540 ^ (_e540 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e558 ^ (_e558 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), mix((f32(((_e578 ^ (_e578 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e596 ^ (_e596 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), _e529.y), mix(mix((f32(((_e617 ^ (_e617 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e635 ^ (_e635 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), mix((f32(((_e654 ^ (_e654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e672 ^ (_e672 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), _e529.y), _e529.z) * 0.65f) + (mix(mix(mix((f32(((_e702 ^ (_e702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e720 ^ (_e720 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), mix((f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e758 ^ (_e758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), _e691.y), mix(mix((f32(((_e779 ^ (_e779 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e797 ^ (_e797 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), mix((f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e834 ^ (_e834 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), _e691.y), _e691.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e505))));
                break;
            }
        }
        let _e856 = phi_11220_;
        let _e858 = local_22;
        let _e4223 = local_63;
        phi_12211_ = _e4223;
        phi_12138_ = _e856;
        phi_11558_ = mix(_e468, ((_e433 * _e858) * mix(vec3<f32>(1f, 1f, 1f), (_e438 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e856));
    }
    let _e866 = phi_12211_;
    let _e868 = phi_12138_;
    let _e870 = phi_11558_;
    let _e871 = global_10;
    let _e872 = normalize(_e871);
    let _e875 = global_9.member_6[3u];
    let _e876 = (_e875 < -0.5f);
    phi_12022_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_11234_ = _e429;
    phi_11226_ = _e872;
    if _e876 {
        let _e877 = textureSample(global_23, global_6, _e259);
        let _e878 = global_11;
        let _e879 = _e878.xyz;
        let _e882 = (_e879 - (_e872 * dot(_e872, _e879)));
        phi_11225_ = _e872;
        if (dot(_e882, _e882) > 0.000000000001f) {
            let _e885 = normalize(_e882);
            let _e888 = global_11[3u];
            phi_11225_ = normalize((((_e885 * ((_e877.x * 2f) - 1f)) + ((cross(_e872, _e885) * select(1f, -1f, (_e888 < 0f))) * ((_e877.y * 2f) - 1f))) + (_e872 * ((_e877.z * 2f) - 1f))));
        }
        let _e908 = phi_11225_;
        phi_11252_ = _e429;
        if _e277 {
            let _e909 = global_13;
            let _e910 = global_14;
            let _e911 = global_15;
            phi_11252_ = normalize((transpose(mat3x3<f32>(_e909, _e910, _e911)) * _e908));
        }
        let _e917 = phi_11252_;
        phi_12022_ = _e877;
        phi_11234_ = _e917;
        phi_11226_ = _e908;
    }
    let _e919 = phi_12022_;
    let _e921 = phi_11234_;
    let _e923 = phi_11226_;
    let _e926 = global_9.member_6[1u];
    let _e927 = (_e926 > 0.5f);
    if (_e927 && _e277) {
        let _e931 = global_9.member_7[1u];
        let _e934 = ((_e931 > 0.5f) && (_e931 < 1.5f));
        let _e936 = sign((_e921 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_11358_ = vec3<f32>(0f, 0f, 0f);
        if (_e427.x > 0f) {
            let _e939 = vec3(_e934);
            let _e940 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e939);
            let _e941 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e939);
            let _e943 = vec3<f32>(_e936.x, 0f, 0f);
            let _e946 = textureSampleGrad(global_16, global_6, _e425, _e423.xy, _e423.zw);
            let _e949 = global_9.member_6[2u];
            if (_e949 > 0.5f) {
                if (_e949 > 1.5f) {
                    phi_11307_ = _e946.xw;
                } else {
                    phi_11307_ = _e946.xy;
                }
                let _e955 = phi_11307_;
                let _e957 = ((_e955 * 2f) - vec2<f32>(1f, 1f));
                phi_11308_ = vec3<f32>(_e957.x, _e957.y, sqrt(clamp((1f - dot(_e957, _e957)), 0f, 1f)));
            } else {
                phi_11308_ = ((_e946.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e969 = phi_11308_;
            let _e972 = global_9.member_4[2u];
            let _e974 = (_e969.xy * _e972);
            let _e979 = vec3<f32>(_e974.x, _e969.y, _e969.z);
            let _e989 = (vec3<f32>(dot(_e921, _e940), dot(_e921, _e941), dot(_e921, _e943)) + vec3<f32>(0f, 0f, 1f));
            let _e990 = (vec3<f32>(_e979.x, _e974.y, _e979.z) * vec3<f32>(-1f, -1f, 1f));
            let _e996 = (((_e989 * dot(_e989, _e990)) / vec3(_e989.z)) - _e990);
            phi_11358_ = ((((_e940 * _e996.x) + (_e941 * _e996.y)) + (_e943 * _e996.z)) * _e427.x);
        }
        let _e1007 = phi_11358_;
        phi_11407_ = _e1007;
        if (_e427.y > 0f) {
            let _e1011 = vec3((_e931 > 1.5f));
            let _e1012 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1011);
            let _e1013 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1011);
            let _e1015 = vec3<f32>(0f, _e936.y, 0f);
            let _e1018 = textureSampleGrad(global_16, global_6, _e421, _e419.xy, _e419.zw);
            let _e1021 = global_9.member_6[2u];
            if (_e1021 > 0.5f) {
                if (_e1021 > 1.5f) {
                    phi_11351_ = _e1018.xw;
                } else {
                    phi_11351_ = _e1018.xy;
                }
                let _e1027 = phi_11351_;
                let _e1029 = ((_e1027 * 2f) - vec2<f32>(1f, 1f));
                phi_11352_ = vec3<f32>(_e1029.x, _e1029.y, sqrt(clamp((1f - dot(_e1029, _e1029)), 0f, 1f)));
            } else {
                phi_11352_ = ((_e1018.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1041 = phi_11352_;
            let _e1044 = global_9.member_4[2u];
            let _e1046 = (_e1041.xy * _e1044);
            let _e1051 = vec3<f32>(_e1046.x, _e1041.y, _e1041.z);
            let _e1061 = (vec3<f32>(dot(_e921, _e1012), dot(_e921, _e1013), dot(_e921, _e1015)) + vec3<f32>(0f, 0f, 1f));
            let _e1062 = (vec3<f32>(_e1051.x, _e1046.y, _e1051.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1068 = (((_e1061 * dot(_e1061, _e1062)) / vec3(_e1061.z)) - _e1062);
            phi_11407_ = (_e1007 + ((((_e1012 * _e1068.x) + (_e1013 * _e1068.y)) + (_e1015 * _e1068.z)) * _e427.y));
        }
        let _e1080 = phi_11407_;
        phi_11408_ = _e1080;
        if (_e427.z > 0f) {
            let _e1083 = vec3(_e934);
            let _e1084 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1083);
            let _e1085 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1083);
            let _e1087 = vec3<f32>(0f, 0f, _e936.z);
            let _e1090 = textureSampleGrad(global_16, global_6, _e417, _e415.xy, _e415.zw);
            let _e1093 = global_9.member_6[2u];
            if (_e1093 > 0.5f) {
                if (_e1093 > 1.5f) {
                    phi_11400_ = _e1090.xw;
                } else {
                    phi_11400_ = _e1090.xy;
                }
                let _e1099 = phi_11400_;
                let _e1101 = ((_e1099 * 2f) - vec2<f32>(1f, 1f));
                phi_11401_ = vec3<f32>(_e1101.x, _e1101.y, sqrt(clamp((1f - dot(_e1101, _e1101)), 0f, 1f)));
            } else {
                phi_11401_ = ((_e1090.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1113 = phi_11401_;
            let _e1116 = global_9.member_4[2u];
            let _e1118 = (_e1113.xy * _e1116);
            let _e1123 = vec3<f32>(_e1118.x, _e1113.y, _e1113.z);
            let _e1133 = (vec3<f32>(dot(_e921, _e1084), dot(_e921, _e1085), dot(_e921, _e1087)) + vec3<f32>(0f, 0f, 1f));
            let _e1134 = (vec3<f32>(_e1123.x, _e1118.y, _e1123.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1140 = (((_e1133 * dot(_e1133, _e1134)) / vec3(_e1133.z)) - _e1134);
            phi_11408_ = (_e1080 + ((((_e1084 * _e1140.x) + (_e1085 * _e1140.y)) + (_e1087 * _e1140.z)) * _e427.z));
        }
        let _e1152 = phi_11408_;
        let _e1153 = global_13;
        let _e1154 = global_14;
        let _e1155 = global_15;
        let _e1158 = cross(_e1153, _e1154);
        phi_11412_ = normalize(((mat3x3<f32>(cross(_e1154, _e1155), cross(_e1155, _e1153), _e1158) * _e1152) * select(1f, -1f, (dot(_e1158, _e1155) < 0f))));
    } else {
        phi_11413_ = _e923;
        if _e927 {
            let _e1166 = global_11;
            let _e1167 = _e1166.xyz;
            let _e1170 = (_e1167 - (_e923 * dot(_e923, _e1167)));
            phi_11414_ = _e923;
            if (dot(_e1170, _e1170) > 0.000000000001f) {
                let _e1173 = normalize(_e1170);
                let _e1176 = global_11[3u];
                let _e1180 = textureSample(global_16, global_6, _e273);
                let _e1183 = global_9.member_6[2u];
                if (_e1183 > 0.5f) {
                    if (_e1183 > 1.5f) {
                        phi_11228_ = _e1180.xw;
                    } else {
                        phi_11228_ = _e1180.xy;
                    }
                    let _e1189 = phi_11228_;
                    let _e1191 = ((_e1189 * 2f) - vec2<f32>(1f, 1f));
                    phi_11229_ = vec3<f32>(_e1191.x, _e1191.y, sqrt(clamp((1f - dot(_e1191, _e1191)), 0f, 1f)));
                } else {
                    phi_11229_ = ((_e1180.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1203 = phi_11229_;
                let _e1206 = global_9.member_4[2u];
                let _e1208 = (_e1203.xy * _e1206);
                phi_11414_ = normalize((((_e1173 * _e1208.x) + ((cross(_e923, _e1173) * select(1f, -1f, (_e1176 < 0f))) * _e1208.y)) + (_e923 * _e1203.z)));
            }
            let _e1219 = phi_11414_;
            phi_11413_ = _e1219;
        }
        let _e1221 = phi_11413_;
        phi_11412_ = _e1221;
    }
    let _e1223 = phi_11412_;
    let _e1226 = global_9.member_5[3u];
    let _e1227 = (_e1226 > 0.5f);
    if _e1227 {
        let _e1230 = global_9.member_1[2u];
        phi_11409_ = clamp(_e1230, 0f, 1f);
    } else {
        phi_11409_ = 0f;
    }
    let _e1233 = phi_11409_;
    phi_3456_ = _e1227;
    if _e1227 {
        let _e1234 = global_27;
        phi_3456_ = !(_e1234);
    }
    let _e1237 = phi_3456_;
    phi_12296_ = _e1223;
    if (_e1237 && (_e1233 <= 0f)) {
        phi_12296_ = -(_e1223);
    }
    let _e1242 = phi_12296_;
    let _e1244 = global.member_4;
    let _e1246 = normalize(_e1244.xyz);
    let _e1248 = global.member_6;
    let _e1249 = _e1248.xyz;
    let _e1250 = global_18;
    let _e1251 = (_e1249 - _e1250);
    let _e1252 = normalize(_e1251);
    let _e1254 = normalize((_e1246 + _e1252));
    let _e1255 = global_27;
    let _e1257 = (_e872 * select(-1f, 1f, _e1255));
    let _e1259 = global_28[0u];
    let _e1260 = (_e1259 > 0.5f);
    let _e1263 = global.member_5[3u];
    phi_12357_ = 1f;
    phi_12277_ = _e870;
    if ((_e1263 > 0.5f) && _e1260) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1269 = global.member_21[0u];
                let _e1270 = i32(_e1269);
                let _e1272 = global.member_20;
                let _e1277 = global.member_20[3u];
                let _e1278 = (dot(_e1272.xyz, _e1250) + _e1277);
                phi_11415_ = 0i;
                local_42 = _e1278;
                local_43 = _e1278;
                loop {
                    let _e1280 = phi_11415_;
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
                    phi_5957_ = _e1282;
                    if _e1282 {
                        let _e1285 = global.member_16[_e1280];
                        phi_5957_ = (_e1278 > _e1285);
                    }
                    let _e1288 = phi_5957_;
                    if _e1288 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11415_ = (_e1280 + 1i);
                    }
                }
                let _e1292 = local_23;
                let _e1294 = global.member_16[_e1292];
                if (_e1278 > _e1294) {
                    phi_11493_ = vec3<f32>(1f, 1f, 1f);
                    phi_11492_ = 1f;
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
                            phi_11417_ = _e1308;
                            break;
                        }
                        let _e1311 = global.member_14[0i];
                        let _e1314 = local_24;
                        let _e1316 = global.member_14[_e1314];
                        let _e1336 = global.member_25[3u];
                        phi_11417_ = max((_e1336 * (length(vec3<f32>(_e1316[0].x, _e1316[1].x, _e1316[2].x)) / length(vec3<f32>(_e1311[0].x, _e1311[1].x, _e1311[2].x)))), min(_e1336, 1f));
                        break;
                    }
                }
                let _e1341 = phi_11417_;
                let _e1344 = local_25;
                let _e1346 = global.member_18[_e1344];
                let _e1351 = (_e1250 + (_e1257 * (_e1346 * (1f + (_e1341 * _e1300)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1355 = local_26;
                        let _e1357 = global.member_14[_e1355];
                        let _e1362 = (_e1357 * vec4<f32>(_e1351.x, _e1351.y, _e1351.z, 1f));
                        let _e1364 = (_e1362.x < 0f);
                        phi_6147_ = _e1364;
                        if !(_e1364) {
                            phi_6147_ = (_e1362.x > 1f);
                        }
                        let _e1368 = phi_6147_;
                        phi_6154_ = _e1368;
                        if !(_e1368) {
                            phi_6154_ = (_e1362.y < 0f);
                        }
                        let _e1373 = phi_6154_;
                        phi_6161_ = _e1373;
                        if !(_e1373) {
                            phi_6161_ = (_e1362.y > 1f);
                        }
                        let _e1378 = phi_6161_;
                        if _e1378 {
                            phi_11435_ = 1f;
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
                                    let _e1426 = global.member_10[3u];
                                    let _e1434 = (fract((52.982918f * fract(dot((_e1422.xy + vec2((5.588238f * _e1426))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11434_ = vec2<f32>(cos(_e1434), sin(_e1434));
                                    phi_11432_ = 0f;
                                    phi_11431_ = 0f;
                                    phi_11430_ = 0i;
                                    loop {
                                        let _e1441 = phi_11434_;
                                        let _e1443 = phi_11432_;
                                        let _e1445 = phi_11431_;
                                        let _e1447 = phi_11430_;
                                        local_31 = _e1445;
                                        local_32 = _e1443;
                                        if (_e1447 < _e1419) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1451 = ((f32(_e1447) + 0.5f) * (1f / f32(_e1419)));
                                            let _e1455 = (1f - (0.5f * _e1451));
                                            let _e1460 = clamp((_e1403 + ((_e1441 * sqrt(_e1451)) * (_e1406 * _e1341))), _e1415.xy, _e1415.zw);
                                            let _e1465 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1460.x, _e1460.y, _e1400).xy, _e1400);
                                            phi_11434_ = vec2<f32>(((_e1441.x * -0.7373688f) - (_e1441.y * 0.6754903f)), ((_e1441.x * 0.6754903f) + (_e1441.y * -0.7373688f)));
                                            phi_11432_ = (_e1443 + _e1455);
                                            phi_11431_ = (_e1445 + (_e1455 * _e1465));
                                            phi_11430_ = (_e1447 + 1i);
                                        }
                                    }
                                    let _e1480 = local_31;
                                    let _e1482 = local_32;
                                    phi_11433_ = (_e1480 / _e1482);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1487 = global.member_22[2u];
                                        let _e1488 = i32(_e1487);
                                        if (_e1488 <= 0i) {
                                            let _e1492 = clamp(_e1403, _e1415.xy, _e1415.zw);
                                            let _e1497 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1492.x, _e1492.y, _e1400).xy, _e1400);
                                            phi_11429_ = _e1497;
                                            break;
                                        }
                                        let _e1499 = ((_e1403 / _e1406) + vec2<f32>(0.5f, 0.5f));
                                        let _e1500 = floor(_e1499);
                                        let _e1501 = (_e1499 - _e1500);
                                        let _e1503 = (_e1488 == 1i);
                                        if _e1503 {
                                            let _e1504 = (_e1501 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1504);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1504);
                                            let _e1510 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1501) / _e1510) - vec2<f32>(1f, 1f));
                                            let _e1514 = local_18[1i];
                                            local_19[1i] = ((_e1501 / _e1514) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1518 = (_e1501 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1518);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1518);
                                            let _e1526 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1501 * 2f)) / _e1526) - vec2<f32>(2f, 2f));
                                            let _e1531 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1501) / _e1531);
                                            let _e1534 = local_18[2i];
                                            local_19[2i] = ((_e1501 / _e1534) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1539 = select(3i, 2i, _e1503);
                                        phi_11422_ = 0f;
                                        phi_11419_ = 0i;
                                        loop {
                                            let _e1541 = phi_11422_;
                                            let _e1543 = phi_11419_;
                                            local_33 = _e1541;
                                            if (_e1543 < _e1539) {
                                                phi_11428_ = _e1541;
                                                phi_11425_ = 0i;
                                                loop {
                                                    let _e1546 = phi_11428_;
                                                    let _e1548 = phi_11425_;
                                                    local_64 = _e1546;
                                                    if (_e1548 < _e1539) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1552 = local_19[_e1548][0u];
                                                        let _e1555 = local_19[_e1543][1u];
                                                        let _e1561 = clamp((_e1406 * ((_e1500 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1552, _e1555))), _e1415.xy, _e1415.zw);
                                                        let _e1564 = local_18[_e1548][0u];
                                                        let _e1567 = local_18[_e1543][1u];
                                                        let _e1573 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1561.x, _e1561.y, _e1400).xy, _e1400);
                                                        phi_11428_ = (_e1546 + ((_e1564 * _e1567) * _e1573));
                                                        phi_11425_ = (_e1548 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4270 = local_64;
                                                phi_11422_ = _e4270;
                                                phi_11419_ = (_e1543 + 1i);
                                            }
                                        }
                                        let _e1579 = local_33;
                                        phi_11429_ = (_e1579 * select(0.0069444445f, 0.0625f, _e1503));
                                        break;
                                    }
                                }
                                let _e1582 = phi_11429_;
                                phi_11433_ = _e1582;
                                break;
                            }
                        }
                        let _e1584 = phi_11433_;
                        phi_11435_ = _e1584;
                        break;
                    }
                }
                let _e1586 = phi_11435_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1588 = local_34;
                let _e1590 = local_20[_e1588];
                let _e1593 = local_35;
                let _e1595 = global.member_17[_e1593];
                phi_11490_ = _e1586;
                phi_11487_ = _e1590;
                if (_e1278 > _e1595) {
                    let _e1599 = ((_e1278 - _e1595) / (_e1294 - _e1595));
                    let _e1601 = local_36;
                    let _e1602 = (_e1601 + 1i);
                    if (_e1602 < _e1270) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1606 = local_37;
                                if _e1606 {
                                    let _e1609 = global.member_22[2u];
                                    phi_11446_ = _e1609;
                                    break;
                                }
                                let _e1612 = global.member_14[0i];
                                let _e1615 = global.member_14[_e1602];
                                let _e1635 = global.member_25[3u];
                                phi_11446_ = max((_e1635 * (length(vec3<f32>(_e1615[0].x, _e1615[1].x, _e1615[2].x)) / length(vec3<f32>(_e1612[0].x, _e1612[1].x, _e1612[2].x)))), min(_e1635, 1f));
                                break;
                            }
                        }
                        let _e1640 = phi_11446_;
                        let _e1643 = global.member_18[_e1602];
                        let _e1648 = (_e1250 + (_e1257 * (_e1643 * (1f + (_e1640 * _e1300)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1652 = global.member_14[_e1602];
                                let _e1657 = (_e1652 * vec4<f32>(_e1648.x, _e1648.y, _e1648.z, 1f));
                                let _e1659 = (_e1657.x < 0f);
                                phi_6633_ = _e1659;
                                if !(_e1659) {
                                    phi_6633_ = (_e1657.x > 1f);
                                }
                                let _e1663 = phi_6633_;
                                phi_6640_ = _e1663;
                                if !(_e1663) {
                                    phi_6640_ = (_e1657.y < 0f);
                                }
                                let _e1668 = phi_6640_;
                                phi_6647_ = _e1668;
                                if !(_e1668) {
                                    phi_6647_ = (_e1657.y > 1f);
                                }
                                let _e1673 = phi_6647_;
                                if _e1673 {
                                    phi_11465_ = 1f;
                                    break;
                                }
                                let _e1681 = global.member_23;
                                let _e1682 = _e1681.xy;
                                let _e1683 = (vec2<f32>(f32((_e1602 & 1i)), f32((_e1602 >> bitcast<u32>(1i)))) * _e1682);
                                let _e1688 = global.member_19[_e1602];
                                let _e1689 = (min(_e1657.z, 1f) - _e1688);
                                let _e1692 = (_e1683 + (_e1657.xy * _e1682));
                                let _e1694 = global.member_22;
                                let _e1695 = _e1694.xy;
                                let _e1696 = (_e1695 * 0.5f);
                                let _e1697 = (_e1683 + _e1696);
                                let _e1699 = ((_e1683 + _e1682) - _e1696);
                                let _e1704 = vec4<f32>(_e1697.x, _e1697.y, _e1699.x, _e1699.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1707 = local_38;
                                        let _e1708 = i32(_e1707);
                                        if (_e1708 > 0i) {
                                            let _e1711 = global_3;
                                            let _e1715 = global.member_10[3u];
                                            let _e1723 = (fract((52.982918f * fract(dot((_e1711.xy + vec2((5.588238f * _e1715))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11464_ = vec2<f32>(cos(_e1723), sin(_e1723));
                                            phi_11462_ = 0f;
                                            phi_11461_ = 0f;
                                            phi_11460_ = 0i;
                                            loop {
                                                let _e1730 = phi_11464_;
                                                let _e1732 = phi_11462_;
                                                let _e1734 = phi_11461_;
                                                let _e1736 = phi_11460_;
                                                local_39 = _e1734;
                                                local_40 = _e1732;
                                                if (_e1736 < _e1708) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1740 = ((f32(_e1736) + 0.5f) * (1f / f32(_e1708)));
                                                    let _e1744 = (1f - (0.5f * _e1740));
                                                    let _e1749 = clamp((_e1692 + ((_e1730 * sqrt(_e1740)) * (_e1695 * _e1640))), _e1704.xy, _e1704.zw);
                                                    let _e1754 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1749.x, _e1749.y, _e1689).xy, _e1689);
                                                    phi_11464_ = vec2<f32>(((_e1730.x * -0.7373688f) - (_e1730.y * 0.6754903f)), ((_e1730.x * 0.6754903f) + (_e1730.y * -0.7373688f)));
                                                    phi_11462_ = (_e1732 + _e1744);
                                                    phi_11461_ = (_e1734 + (_e1744 * _e1754));
                                                    phi_11460_ = (_e1736 + 1i);
                                                }
                                            }
                                            let _e1769 = local_39;
                                            let _e1771 = local_40;
                                            phi_11463_ = (_e1769 / _e1771);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1776 = global.member_22[2u];
                                                let _e1777 = i32(_e1776);
                                                if (_e1777 <= 0i) {
                                                    let _e1781 = clamp(_e1692, _e1704.xy, _e1704.zw);
                                                    let _e1786 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1781.x, _e1781.y, _e1689).xy, _e1689);
                                                    phi_11459_ = _e1786;
                                                    break;
                                                }
                                                let _e1788 = ((_e1692 / _e1695) + vec2<f32>(0.5f, 0.5f));
                                                let _e1789 = floor(_e1788);
                                                let _e1790 = (_e1788 - _e1789);
                                                let _e1792 = (_e1777 == 1i);
                                                if _e1792 {
                                                    let _e1793 = (_e1790 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1793);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1793);
                                                    let _e1799 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1790) / _e1799) - vec2<f32>(1f, 1f));
                                                    let _e1803 = local_16[1i];
                                                    local_17[1i] = ((_e1790 / _e1803) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1807 = (_e1790 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1807);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1807);
                                                    let _e1815 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1790 * 2f)) / _e1815) - vec2<f32>(2f, 2f));
                                                    let _e1820 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1790) / _e1820);
                                                    let _e1823 = local_16[2i];
                                                    local_17[2i] = ((_e1790 / _e1823) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1828 = select(3i, 2i, _e1792);
                                                phi_11452_ = 0f;
                                                phi_11449_ = 0i;
                                                loop {
                                                    let _e1830 = phi_11452_;
                                                    let _e1832 = phi_11449_;
                                                    local_41 = _e1830;
                                                    if (_e1832 < _e1828) {
                                                        phi_11458_ = _e1830;
                                                        phi_11455_ = 0i;
                                                        loop {
                                                            let _e1835 = phi_11458_;
                                                            let _e1837 = phi_11455_;
                                                            local_65 = _e1835;
                                                            if (_e1837 < _e1828) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1841 = local_17[_e1837][0u];
                                                                let _e1844 = local_17[_e1832][1u];
                                                                let _e1850 = clamp((_e1695 * ((_e1789 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1841, _e1844))), _e1704.xy, _e1704.zw);
                                                                let _e1853 = local_16[_e1837][0u];
                                                                let _e1856 = local_16[_e1832][1u];
                                                                let _e1862 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1850.x, _e1850.y, _e1689).xy, _e1689);
                                                                phi_11458_ = (_e1835 + ((_e1853 * _e1856) * _e1862));
                                                                phi_11455_ = (_e1837 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4295 = local_65;
                                                        phi_11452_ = _e4295;
                                                        phi_11449_ = (_e1832 + 1i);
                                                    }
                                                }
                                                let _e1868 = local_41;
                                                phi_11459_ = (_e1868 * select(0.0069444445f, 0.0625f, _e1792));
                                                break;
                                            }
                                        }
                                        let _e1871 = phi_11459_;
                                        phi_11463_ = _e1871;
                                        break;
                                    }
                                }
                                let _e1873 = phi_11463_;
                                phi_11465_ = _e1873;
                                break;
                            }
                        }
                        let _e1875 = phi_11465_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1878 = local_21[_e1602];
                        phi_11491_ = mix(_e1586, _e1875, _e1599);
                        phi_11488_ = mix(_e1590, _e1878, vec3(_e1599));
                    } else {
                        phi_11491_ = mix(_e1586, 1f, _e1599);
                        phi_11488_ = _e1590;
                    }
                    let _e1883 = phi_11491_;
                    let _e1885 = phi_11488_;
                    phi_11490_ = _e1883;
                    phi_11487_ = _e1885;
                }
                let _e1887 = phi_11490_;
                let _e1889 = phi_11487_;
                let _e1892 = global.member_22[3u];
                phi_11493_ = select(vec3<f32>(1f, 1f, 1f), _e1889, vec3((_e1892 > 0.5f)));
                phi_11492_ = _e1887;
                break;
            }
        }
        let _e1897 = phi_11493_;
        let _e1899 = phi_11492_;
        phi_12358_ = _e1899;
        if (_e1899 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1903 = smoothstep(0f, 0.1f, dot(_e1257, _e1246));
                    let _e1906 = global.member_21[1u];
                    if ((_e1906 < 0.5f) || (_e1903 <= 0f)) {
                        phi_11538_ = 1f;
                        break;
                    }
                    let _e1912 = global.member_24[3u];
                    let _e1913 = i32(_e1912);
                    let _e1914 = global_3;
                    let _e1916 = vec2<i32>(_e1914.xy);
                    let _e1926 = i32(_e1906);
                    let _e1928 = local_42;
                    phi_11523_ = 0f;
                    phi_11522_ = 0f;
                    phi_11521_ = -1i;
                    loop {
                        let _e1932 = phi_11523_;
                        let _e1934 = phi_11522_;
                        let _e1936 = phi_11521_;
                        local_44 = _e1934;
                        local_45 = _e1934;
                        local_46 = _e1932;
                        if (_e1936 <= 1i) {
                            phi_11533_ = _e1934;
                            phi_11529_ = _e1932;
                            phi_11524_ = -1i;
                            loop {
                                let _e1939 = phi_11533_;
                                let _e1941 = phi_11529_;
                                let _e1943 = phi_11524_;
                                local_66 = _e1941;
                                local_67 = _e1939;
                                if (_e1943 <= 1i) {
                                    let _e1946 = ((_e1916 >> bitcast<vec2<u32>>(vec2(_e1913))) + vec2<i32>(_e1943, _e1936));
                                    let _e1948 = (_e1946.x < 0i);
                                    phi_7130_ = _e1948;
                                    if !(_e1948) {
                                        phi_7130_ = (_e1946.y < 0i);
                                    }
                                    let _e1953 = phi_7130_;
                                    phi_7138_ = _e1953;
                                    if !(_e1953) {
                                        phi_7138_ = (_e1946.x >= _e1926);
                                    }
                                    let _e1957 = phi_7138_;
                                    if _e1957 {
                                        phi_12852_ = _e1939;
                                        phi_12851_ = _e1941;
                                        continue;
                                    }
                                    let _e1962 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1916) / vec2(f32((1i << bitcast<u32>(_e1913))))) - vec2<f32>(_e1946)))), vec2<f32>(0f, 0f));
                                    let _e1965 = (_e1962.x * _e1962.y);
                                    let _e1971 = global_4.member[((_e1946.y * _e1926) + _e1946.x)];
                                    let _e1972 = (_e1965 <= 0f);
                                    phi_7175_ = _e1972;
                                    if !(_e1972) {
                                        let _e1977 = local_43;
                                        phi_7175_ = (abs((bitcast<f32>((_e1971 & 4294967040u)) - _e1977)) > ((0.01f * _e1928) + 0.002f));
                                    }
                                    let _e1982 = phi_7175_;
                                    if _e1982 {
                                        phi_12852_ = _e1939;
                                        phi_12851_ = _e1941;
                                        continue;
                                    }
                                    phi_12852_ = (_e1939 + _e1965);
                                    phi_12851_ = (_e1941 + (_e1965 * f32((_e1971 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1989 = phi_12852_;
                                    let _e1991 = phi_12851_;
                                    phi_11533_ = _e1989;
                                    phi_11529_ = _e1991;
                                    phi_11524_ = (_e1943 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4312 = local_66;
                            phi_11523_ = _e4312;
                            let _e4315 = local_67;
                            phi_11522_ = _e4315;
                            phi_11521_ = (_e1936 + 1i);
                        }
                    }
                    let _e1995 = local_44;
                    if (_e1995 <= 0f) {
                        phi_11538_ = 1f;
                        break;
                    }
                    let _e1998 = local_45;
                    let _e2001 = local_46;
                    phi_11538_ = mix(1f, (_e2001 / (255f * _e1998)), _e1903);
                    break;
                }
            }
            let _e2005 = phi_11538_;
            phi_12358_ = (_e1899 * _e2005);
        }
        let _e2008 = phi_12358_;
        phi_12357_ = _e2008;
        phi_12277_ = (_e870 * _e1897);
    }
    let _e2011 = phi_12357_;
    let _e2013 = phi_12277_;
    let _e2015 = global.member_5;
    let _e2019 = global.member_4[3u];
    let _e2020 = (_e2015.xyz * _e2019);
    let _e2021 = (_e875 > 0.5f);
    if _e2021 {
        phi_11969_ = 1f;
    } else {
        let _e2024 = global_9.member_4[3u];
        if _e277 {
            phi_11864_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2029 = textureSampleGrad(global_23, global_6, _e425, _e423.xy, _e423.zw);
                phi_11864_ = (_e2029 * _e427.x);
            }
            let _e2032 = phi_11864_;
            phi_11966_ = _e2032;
            if (_e427.y > 0f) {
                let _e2037 = textureSampleGrad(global_23, global_6, _e421, _e419.xy, _e419.zw);
                phi_11966_ = (_e2032 + (_e2037 * _e427.y));
            }
            let _e2041 = phi_11966_;
            phi_11967_ = _e2041;
            if (_e427.z > 0f) {
                let _e2046 = textureSampleGrad(global_23, global_6, _e417, _e415.xy, _e415.zw);
                phi_11967_ = (_e2041 + (_e2046 * _e427.z));
            }
            let _e2050 = phi_11967_;
            phi_11968_ = _e2050;
        } else {
            let _e2051 = textureSample(global_23, global_6, _e273);
            phi_11968_ = _e2051;
        }
        let _e2053 = phi_11968_;
        phi_11969_ = (1f + (_e2024 * (_e2053.x - 1f)));
    }
    let _e2059 = phi_11969_;
    phi_12075_ = _e2059;
    if _e876 {
        let _e2062 = global_9.member_4[3u];
        if _e277 {
            phi_11994_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2067 = textureSampleGrad(global_29, global_6, _e425, _e423.xy, _e423.zw);
                phi_11994_ = (_e2067 * _e427.x);
            }
            let _e2070 = phi_11994_;
            phi_12006_ = _e2070;
            if (_e427.y > 0f) {
                let _e2075 = textureSampleGrad(global_29, global_6, _e421, _e419.xy, _e419.zw);
                phi_12006_ = (_e2070 + (_e2075 * _e427.y));
            }
            let _e2079 = phi_12006_;
            phi_12007_ = _e2079;
            if (_e427.z > 0f) {
                let _e2084 = textureSampleGrad(global_29, global_6, _e417, _e415.xy, _e415.zw);
                phi_12007_ = (_e2079 + (_e2084 * _e427.z));
            }
            let _e2088 = phi_12007_;
            phi_12008_ = _e2088;
        } else {
            let _e2089 = textureSample(global_29, global_6, _e273);
            phi_12008_ = _e2089;
        }
        let _e2091 = phi_12008_;
        phi_12075_ = ((1f + (_e2062 * (_e2091.x - 1f))) * _e919.w);
    }
    let _e2099 = phi_12075_;
    let _e2101 = global_11[3u];
    let _e2102 = abs(_e2101);
    phi_12460_ = _e2099;
    if (_e2102 > 0f) {
        phi_12460_ = (_e2099 * min(_e2102, 1f));
    }
    let _e2107 = phi_12460_;
    if !(_e1227) {
        let _e2109 = dot(_e1242, _e1246);
        let _e2116 = global_9.member_1[3u];
        let _e2120 = global_9.member_1[2u];
        let _e2127 = global.member_29[0u];
        if (_e2127 > 0.5f) {
            let _e2130 = global.member_29;
            let _e2137 = ((_e2130.z * _e1242.x) - (_e2130.w * _e1242.z));
            let _e2141 = ((_e2130.w * _e1242.x) + (_e2130.z * _e1242.z));
            let _e2145 = (1.092548f * _e2137);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1242.y), (0.488603f * _e2141), (0.488603f * _e2137), (_e2145 * _e1242.y), ((1.092548f * _e1242.y) * _e2141), (0.315392f * (((3f * _e2141) * _e2141) - 1f)), (_e2145 * _e2141), (0.546274f * ((_e2137 * _e2137) - (_e1242.y * _e1242.y))));
            phi_12639_ = vec3<f32>(0f, 0f, 0f);
            phi_12638_ = 0i;
            loop {
                let _e2160 = phi_12639_;
                let _e2162 = phi_12638_;
                local_47 = _e2160;
                if (_e2162 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2166 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2162, 0i)), 0i);
                    let _e2169 = local_15[_e2162];
                    phi_12639_ = (_e2160 + (_e2166.xyz * _e2169));
                    phi_12638_ = (_e2162 + 1i);
                }
            }
            let _e2174 = local_47;
            let _e2178 = global.member_29[1u];
            phi_12640_ = (max(_e2174, vec3<f32>(0f, 0f, 0f)) * _e2178);
        } else {
            let _e2181 = global.member_9;
            let _e2184 = global.member_8;
            let _e2193 = global.member_8[3u];
            phi_12640_ = (mix(_e2181.xyz, _e2184.xyz, vec3(((_e1242.y * 0.5f) + 0.5f))) * _e2193);
        }
        let _e2196 = phi_12640_;
        let _e2202 = ((_e2013 * ((_e2196 * _e2107) + ((_e2020 * max(_e2109, 0f)) * _e2011))) + ((_e2020 * ((pow(max(dot(_e1242, _e1254), 0f), _e2116) * _e2120) * step(0f, _e2109))) * _e2011));
        let _e2205 = global.member_13[3u];
        phi_12649_ = _e2202;
        if (_e2205 > 0.5f) {
            let _e2208 = global.member_11;
            let _e2213 = global.member_11[3u];
            let _e2215 = global_3;
            let _e2216 = _e2215.xy;
            let _e2218 = global.member_12;
            let _e2223 = global.member_13;
            let _e2226 = clamp(floor((_e2216 * _e2218.xy)), vec2<f32>(0f, 0f), (_e2223.xy - vec2<f32>(1f, 1f)));
            let _e2231 = global.member_12[2u];
            let _e2235 = global.member_12[3u];
            let _e2240 = global.member_13[2u];
            let _e2245 = global.member_13[1u];
            let _e2251 = global.member_13[0u];
            let _e2255 = u32(((((clamp(floor(((log2(max((dot(_e2208.xyz, _e1250) + _e2213), 0.000001f)) * _e2231) + _e2235)), 0f, (_e2240 - 1f)) * _e2245) + _e2226.y) * _e2251) + _e2226.x));
            let _e2262 = global_21.member[(_e2255 >> bitcast<u32>(2i))][(_e2255 & 3u)];
            let _e2263 = (_e2262 & 65535u);
            phi_12650_ = _e2202;
            phi_12647_ = _e2263;
            loop {
                let _e2267 = phi_12650_;
                let _e2269 = phi_12647_;
                local_71 = _e2267;
                if (_e2269 < (_e2263 + (_e2262 >> bitcast<u32>(16i)))) {
                    let _e2272 = (_e2269 / 3u);
                    let _e2279 = global_22.member[(_e2272 >> bitcast<u32>(2i))][(_e2272 & 3u)];
                    let _e2285 = ((_e2279 >> bitcast<u32>(((_e2269 - (_e2272 * 3u)) * 10u))) & 1023u);
                    let _e2288 = global_17.member[_e2285];
                    let _e2290 = (_e2288.xyz - _e1250);
                    let _e2291 = dot(_e2290, _e2290);
                    let _e2293 = (_e2291 * _e2288.w);
                    let _e2296 = clamp((1f - (_e2293 * _e2293)), 0f, 1f);
                    let _e2299 = (_e2290 * inverseSqrt(max(_e2291, 0.00000001f)));
                    let _e2302 = global_19.member[_e2285];
                    let _e2305 = global_20.member[_e2285];
                    let _e2313 = clamp(((dot(-(_e2299), _e2305.xyz) * _e2302.w) + _e2305.w), 0f, 1f);
                    let _e2320 = (_e2302.xyz * ((((_e2296 * _e2296) * _e2313) * _e2313) / max(_e2291, 0.0001f)));
                    phi_12802_ = _e2320;
                    if _e1260 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2324 = global.member_21[2u];
                                let _e2325 = u32(_e2324);
                                if (_e2285 < _e2325) {
                                    let _e2329 = global.member_26[_e2285];
                                    let _e2332 = global.member_15[_e2285];
                                    let _e2341 = (_e2329.z * max((_e2332 * vec4<f32>(_e1250.x, _e1250.y, _e1250.z, 1f)).w, 0f));
                                    let _e2344 = global.member_25[0u];
                                    let _e2350 = global.member_25[1u];
                                    let _e2353 = ((_e1250 + (_e1257 * (_e2341 * _e2344))) + (_e2299 * (_e2341 * _e2350)));
                                    let _e2358 = (_e2332 * vec4<f32>(_e2353.x, _e2353.y, _e2353.z, 1f));
                                    if (_e2358.w <= 0f) {
                                        phi_12736_ = 1f;
                                        break;
                                    }
                                    let _e2363 = (_e2358.xyz / vec3(_e2358.w));
                                    let _e2365 = (_e2363.x < 0f);
                                    phi_7731_ = _e2365;
                                    if !(_e2365) {
                                        phi_7731_ = (_e2363.x > 1f);
                                    }
                                    let _e2369 = phi_7731_;
                                    phi_7738_ = _e2369;
                                    if !(_e2369) {
                                        phi_7738_ = (_e2363.y < 0f);
                                    }
                                    let _e2374 = phi_7738_;
                                    phi_7745_ = _e2374;
                                    if !(_e2374) {
                                        phi_7745_ = (_e2363.y > 1f);
                                    }
                                    let _e2379 = phi_7745_;
                                    phi_7752_ = _e2379;
                                    if !(_e2379) {
                                        phi_7752_ = (_e2363.z > 1f);
                                    }
                                    let _e2384 = phi_7752_;
                                    if _e2384 {
                                        phi_12736_ = 1f;
                                        break;
                                    }
                                    let _e2387 = _e2329.xy;
                                    let _e2389 = global.member_23;
                                    let _e2390 = _e2389.zw;
                                    let _e2393 = global.member_25[3u];
                                    let _e2395 = (_e2387 + (_e2363.xy * _e2390));
                                    let _e2397 = global.member_22;
                                    let _e2398 = _e2397.xy;
                                    let _e2399 = (_e2398 * 0.5f);
                                    let _e2400 = (_e2387 + _e2399);
                                    let _e2402 = ((_e2387 + _e2390) - _e2399);
                                    let _e2407 = vec4<f32>(_e2400.x, _e2400.y, _e2402.x, _e2402.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2411 = global.member_25[2u];
                                            let _e2412 = i32(_e2411);
                                            if (_e2412 > 0i) {
                                                let _e2417 = global.member_10[3u];
                                                let _e2425 = (fract((52.982918f * fract(dot((_e2216 + vec2((5.588238f * _e2417))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12735_ = vec2<f32>(cos(_e2425), sin(_e2425));
                                                phi_12733_ = 0f;
                                                phi_12732_ = 0f;
                                                phi_12731_ = 0i;
                                                loop {
                                                    let _e2432 = phi_12735_;
                                                    let _e2434 = phi_12733_;
                                                    let _e2436 = phi_12732_;
                                                    let _e2438 = phi_12731_;
                                                    local_48 = _e2436;
                                                    local_49 = _e2434;
                                                    if (_e2438 < _e2412) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2442 = ((f32(_e2438) + 0.5f) * (1f / f32(_e2412)));
                                                        let _e2446 = (1f - (0.5f * _e2442));
                                                        let _e2451 = clamp((_e2395 + ((_e2432 * sqrt(_e2442)) * (_e2398 * _e2393))), _e2407.xy, _e2407.zw);
                                                        let _e2456 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2451.x, _e2451.y, _e2363.z).xy, _e2363.z);
                                                        phi_12735_ = vec2<f32>(((_e2432.x * -0.7373688f) - (_e2432.y * 0.6754903f)), ((_e2432.x * 0.6754903f) + (_e2432.y * -0.7373688f)));
                                                        phi_12733_ = (_e2434 + _e2446);
                                                        phi_12732_ = (_e2436 + (_e2446 * _e2456));
                                                        phi_12731_ = (_e2438 + 1i);
                                                    }
                                                }
                                                let _e2471 = local_48;
                                                let _e2473 = local_49;
                                                phi_12734_ = (_e2471 / _e2473);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2478 = global.member_22[2u];
                                                    let _e2479 = i32(_e2478);
                                                    if (_e2479 <= 0i) {
                                                        let _e2483 = clamp(_e2395, _e2407.xy, _e2407.zw);
                                                        let _e2488 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2483.x, _e2483.y, _e2363.z).xy, _e2363.z);
                                                        phi_12730_ = _e2488;
                                                        break;
                                                    }
                                                    let _e2490 = ((_e2395 / _e2398) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2491 = floor(_e2490);
                                                    let _e2492 = (_e2490 - _e2491);
                                                    let _e2494 = (_e2479 == 1i);
                                                    if _e2494 {
                                                        let _e2495 = (_e2492 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2495);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2495);
                                                        let _e2501 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2492) / _e2501) - vec2<f32>(1f, 1f));
                                                        let _e2505 = local_11[1i];
                                                        local_12[1i] = ((_e2492 / _e2505) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2509 = (_e2492 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2509);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2509);
                                                        let _e2517 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2492 * 2f)) / _e2517) - vec2<f32>(2f, 2f));
                                                        let _e2522 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2492) / _e2522);
                                                        let _e2525 = local_11[2i];
                                                        local_12[2i] = ((_e2492 / _e2525) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2530 = select(3i, 2i, _e2494);
                                                    phi_12723_ = 0f;
                                                    phi_12720_ = 0i;
                                                    loop {
                                                        let _e2532 = phi_12723_;
                                                        let _e2534 = phi_12720_;
                                                        local_50 = _e2532;
                                                        if (_e2534 < _e2530) {
                                                            phi_12729_ = _e2532;
                                                            phi_12726_ = 0i;
                                                            loop {
                                                                let _e2537 = phi_12729_;
                                                                let _e2539 = phi_12726_;
                                                                local_69 = _e2537;
                                                                if (_e2539 < _e2530) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2543 = local_12[_e2539][0u];
                                                                    let _e2546 = local_12[_e2534][1u];
                                                                    let _e2552 = clamp((_e2398 * ((_e2491 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2543, _e2546))), _e2407.xy, _e2407.zw);
                                                                    let _e2555 = local_11[_e2539][0u];
                                                                    let _e2558 = local_11[_e2534][1u];
                                                                    let _e2564 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2552.x, _e2552.y, _e2363.z).xy, _e2363.z);
                                                                    phi_12729_ = (_e2537 + ((_e2555 * _e2558) * _e2564));
                                                                    phi_12726_ = (_e2539 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4364 = local_69;
                                                            phi_12723_ = _e4364;
                                                            phi_12720_ = (_e2534 + 1i);
                                                        }
                                                    }
                                                    let _e2570 = local_50;
                                                    phi_12730_ = (_e2570 * select(0.0069444445f, 0.0625f, _e2494));
                                                    break;
                                                }
                                            }
                                            let _e2573 = phi_12730_;
                                            phi_12734_ = _e2573;
                                            break;
                                        }
                                    }
                                    let _e2575 = phi_12734_;
                                    phi_12736_ = _e2575;
                                    break;
                                }
                                let _e2576 = (_e2285 - _e2325);
                                let _e2579 = global.member_21[3u];
                                if (_e2576 >= u32(_e2579)) {
                                    phi_12736_ = 1f;
                                    break;
                                }
                                let _e2584 = global.member_27[_e2576];
                                let _e2587 = global.member_28[_e2576];
                                let _e2589 = _e2584.xyz;
                                let _e2592 = (_e2584.w * length((_e1250 - _e2589)));
                                let _e2595 = global.member_25[0u];
                                let _e2601 = global.member_25[1u];
                                let _e2605 = (((_e1250 + (_e1257 * (_e2592 * _e2595))) + (_e2299 * (_e2592 * _e2601))) - _e2589);
                                let _e2606 = abs(_e2605);
                                let _e2609 = (_e2606.x >= _e2606.y);
                                phi_7824_ = _e2609;
                                if _e2609 {
                                    phi_7824_ = (_e2606.x >= _e2606.z);
                                }
                                let _e2613 = phi_7824_;
                                if _e2613 {
                                    phi_12702_ = select(1i, 0i, (_e2605.x > 0f));
                                    phi_12700_ = _e2606.x;
                                } else {
                                    let _e2618 = (_e2606.y >= _e2606.z);
                                    if _e2618 {
                                        phi_12703_ = select(3i, 2i, (_e2605.y > 0f));
                                    } else {
                                        phi_12703_ = select(5i, 4i, (_e2605.z > 0f));
                                    }
                                    let _e2626 = phi_12703_;
                                    phi_12702_ = _e2626;
                                    phi_12700_ = select(_e2606.z, _e2606.y, _e2618);
                                }
                                let _e2629 = phi_12702_;
                                let _e2631 = phi_12700_;
                                if (_e2631 <= 0f) {
                                    phi_12736_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2634 = local_13[_e2629];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2637 = local_14[_e2629];
                                let _e2642 = global.member_24[2u];
                                let _e2645 = (vec2<f32>(dot(_e2605, _e2634), dot(_e2605, _e2637)) / vec2((_e2631 * _e2642)));
                                let _e2649 = (_e2587.z + (_e2587.w / _e2631));
                                if (_e2649 > 1f) {
                                    phi_12736_ = 1f;
                                    break;
                                }
                                let _e2664 = global.member_24;
                                let _e2665 = _e2664.xy;
                                let _e2667 = (_e2587.xy + (vec2<f32>(f32((_e2629 - (i32(floor((f32(_e2629) / f32(3i)))) * 3i))), f32((_e2629 / 3i))) * _e2665));
                                let _e2677 = global.member_25[3u];
                                let _e2679 = (_e2667 + (vec2<f32>((0.5f + (0.5f * _e2645.x)), (0.5f - (0.5f * _e2645.y))) * _e2665));
                                let _e2681 = global.member_22;
                                let _e2682 = _e2681.xy;
                                let _e2683 = (_e2682 * 0.5f);
                                let _e2684 = (_e2667 + _e2683);
                                let _e2686 = ((_e2667 + _e2665) - _e2683);
                                let _e2691 = vec4<f32>(_e2684.x, _e2684.y, _e2686.x, _e2686.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2695 = global.member_25[2u];
                                        let _e2696 = i32(_e2695);
                                        if (_e2696 > 0i) {
                                            let _e2701 = global.member_10[3u];
                                            let _e2709 = (fract((52.982918f * fract(dot((_e2216 + vec2((5.588238f * _e2701))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12719_ = vec2<f32>(cos(_e2709), sin(_e2709));
                                            phi_12717_ = 0f;
                                            phi_12716_ = 0f;
                                            phi_12715_ = 0i;
                                            loop {
                                                let _e2716 = phi_12719_;
                                                let _e2718 = phi_12717_;
                                                let _e2720 = phi_12716_;
                                                let _e2722 = phi_12715_;
                                                local_51 = _e2720;
                                                local_52 = _e2718;
                                                if (_e2722 < _e2696) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2726 = ((f32(_e2722) + 0.5f) * (1f / f32(_e2696)));
                                                    let _e2730 = (1f - (0.5f * _e2726));
                                                    let _e2735 = clamp((_e2679 + ((_e2716 * sqrt(_e2726)) * (_e2682 * _e2677))), _e2691.xy, _e2691.zw);
                                                    let _e2740 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2735.x, _e2735.y, _e2649).xy, _e2649);
                                                    phi_12719_ = vec2<f32>(((_e2716.x * -0.7373688f) - (_e2716.y * 0.6754903f)), ((_e2716.x * 0.6754903f) + (_e2716.y * -0.7373688f)));
                                                    phi_12717_ = (_e2718 + _e2730);
                                                    phi_12716_ = (_e2720 + (_e2730 * _e2740));
                                                    phi_12715_ = (_e2722 + 1i);
                                                }
                                            }
                                            let _e2755 = local_51;
                                            let _e2757 = local_52;
                                            phi_12718_ = (_e2755 / _e2757);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2762 = global.member_22[2u];
                                                let _e2763 = i32(_e2762);
                                                if (_e2763 <= 0i) {
                                                    let _e2767 = clamp(_e2679, _e2691.xy, _e2691.zw);
                                                    let _e2772 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2767.x, _e2767.y, _e2649).xy, _e2649);
                                                    phi_12714_ = _e2772;
                                                    break;
                                                }
                                                let _e2774 = ((_e2679 / _e2682) + vec2<f32>(0.5f, 0.5f));
                                                let _e2775 = floor(_e2774);
                                                let _e2776 = (_e2774 - _e2775);
                                                let _e2778 = (_e2763 == 1i);
                                                if _e2778 {
                                                    let _e2779 = (_e2776 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2779);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2779);
                                                    let _e2785 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2776) / _e2785) - vec2<f32>(1f, 1f));
                                                    let _e2789 = local_9[1i];
                                                    local_10[1i] = ((_e2776 / _e2789) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2793 = (_e2776 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2793);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2793);
                                                    let _e2801 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2776 * 2f)) / _e2801) - vec2<f32>(2f, 2f));
                                                    let _e2806 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2776) / _e2806);
                                                    let _e2809 = local_9[2i];
                                                    local_10[2i] = ((_e2776 / _e2809) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2814 = select(3i, 2i, _e2778);
                                                phi_12707_ = 0f;
                                                phi_12704_ = 0i;
                                                loop {
                                                    let _e2816 = phi_12707_;
                                                    let _e2818 = phi_12704_;
                                                    local_53 = _e2816;
                                                    if (_e2818 < _e2814) {
                                                        phi_12713_ = _e2816;
                                                        phi_12710_ = 0i;
                                                        loop {
                                                            let _e2821 = phi_12713_;
                                                            let _e2823 = phi_12710_;
                                                            local_70 = _e2821;
                                                            if (_e2823 < _e2814) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2827 = local_10[_e2823][0u];
                                                                let _e2830 = local_10[_e2818][1u];
                                                                let _e2836 = clamp((_e2682 * ((_e2775 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2827, _e2830))), _e2691.xy, _e2691.zw);
                                                                let _e2839 = local_9[_e2823][0u];
                                                                let _e2842 = local_9[_e2818][1u];
                                                                let _e2848 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2836.x, _e2836.y, _e2649).xy, _e2649);
                                                                phi_12713_ = (_e2821 + ((_e2839 * _e2842) * _e2848));
                                                                phi_12710_ = (_e2823 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4383 = local_70;
                                                        phi_12707_ = _e4383;
                                                        phi_12704_ = (_e2818 + 1i);
                                                    }
                                                }
                                                let _e2854 = local_53;
                                                phi_12714_ = (_e2854 * select(0.0069444445f, 0.0625f, _e2778));
                                                break;
                                            }
                                        }
                                        let _e2857 = phi_12714_;
                                        phi_12718_ = _e2857;
                                        break;
                                    }
                                }
                                let _e2859 = phi_12718_;
                                phi_12736_ = _e2859;
                                break;
                            }
                        }
                        let _e2861 = phi_12736_;
                        phi_12802_ = (_e2320 * _e2861);
                    }
                    let _e2864 = phi_12802_;
                    let _e2865 = dot(_e1242, _e2299);
                    local_68 = (_e2267 + (((_e2013 * max(_e2865, 0f)) * _e2864) + (_e2864 * ((pow(max(dot(_e1242, normalize((_e2299 + _e1252))), 0f), _e2116) * _e2120) * step(0f, _e2865)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4350 = local_68;
                    phi_12650_ = _e4350;
                    phi_12647_ = (_e2269 + bitcast<u32>(1i));
                }
            }
            let _e4394 = local_71;
            phi_12649_ = _e4394;
        }
        let _e2883 = phi_12649_;
        phi_12648_ = _e2883;
    } else {
        if _e277 {
            phi_12105_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2888 = textureSampleGrad(global_29, global_6, _e425, _e423.xy, _e423.zw);
                phi_12105_ = (_e2888 * _e427.x);
            }
            let _e2891 = phi_12105_;
            phi_12119_ = _e2891;
            if (_e427.y > 0f) {
                let _e2896 = textureSampleGrad(global_29, global_6, _e421, _e419.xy, _e419.zw);
                phi_12119_ = (_e2891 + (_e2896 * _e427.y));
            }
            let _e2900 = phi_12119_;
            phi_12120_ = _e2900;
            if (_e427.z > 0f) {
                let _e2905 = textureSampleGrad(global_29, global_6, _e417, _e415.xy, _e415.zw);
                phi_12120_ = (_e2900 + (_e2905 * _e427.z));
            }
            let _e2909 = phi_12120_;
            phi_12121_ = _e2909;
        } else {
            let _e2910 = textureSample(global_29, global_6, _e273);
            phi_12121_ = _e2910;
        }
        let _e2912 = phi_12121_;
        let _e2915 = global_9.member_4[0u];
        let _e2918 = clamp((_e2915 * _e2912.z), 0f, 1f);
        let _e2921 = global_9.member_4[1u];
        let _e2924 = clamp((_e2921 * _e2912.y), 0.045f, 1f);
        phi_12286_ = _e2918;
        phi_12268_ = _e2924;
        if (_e868 > 0f) {
            phi_12286_ = mix(_e2918, _e866.y, _e868);
            phi_12268_ = mix(_e2924, max(_e866.x, 0.045f), _e868);
        }
        let _e2932 = phi_12286_;
        let _e2934 = phi_12268_;
        let _e2935 = (_e2934 * _e2934);
        let _e2937 = (_e2013 * (1f - _e2932));
        let _e2939 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2013, vec3(_e2932));
        let _e2940 = (_e1233 > 0f);
        phi_12341_ = _e1242;
        if _e2940 {
            let _e2941 = dpdx(_e1250);
            let _e2942 = dpdy(_e1250);
            let _e2943 = cross(_e2941, _e2942);
            phi_12342_ = _e1242;
            if (dot(_e2943, _e2943) > 0.00000000000000000001f) {
                phi_12342_ = normalize(((normalize(_e2943) * select(1f, -1f, (dot(_e2943, _e1252) < 0f))) + (_e1242 - _e872)));
            }
            let _e2955 = phi_12342_;
            phi_12341_ = _e2955;
        }
        let _e2957 = phi_12341_;
        let _e2959 = max(dot(_e2957, _e1252), 0.0001f);
        let _e2962 = dot(_e2957, _e1246);
        let _e2963 = clamp(_e2962, 0f, 1f);
        let _e2965 = clamp(dot(_e2957, _e1254), 0f, 1f);
        let _e2967 = clamp(dot(_e1252, _e1254), 0f, 1f);
        phi_12346_ = _e2959;
        phi_12345_ = _e2967;
        if _e2940 {
            phi_12346_ = max(_e2959, 0.5f);
            phi_12345_ = max(_e2967, 0.5f);
        }
        let _e2971 = phi_12346_;
        let _e2973 = phi_12345_;
        let _e2976 = (vec3<f32>(1f, 1f, 1f) - _e2939);
        let _e2978 = (_e2939 + (_e2976 * pow((1f - _e2973), 5f)));
        let _e2979 = (_e2935 * _e2935);
        let _e2981 = (_e2979 - 1f);
        let _e2983 = (((_e2965 * _e2965) * _e2981) + 1f);
        let _e2988 = (1f - _e2979);
        let _e2991 = sqrt((((_e2971 * _e2971) * _e2988) + _e2979));
        let _e3010 = ((((((vec3<f32>(1f, 1f, 1f) - _e2978) * _e2937) * clamp(dot(_e1242, _e1246), 0f, 1f)) + (((_e2978 * ((_e2979 / ((3.1415927f * _e2983) * _e2983)) * (0.5f / max(((_e2963 * _e2991) + (_e2971 * sqrt((((_e2963 * _e2963) * _e2988) + _e2979)))), 0.00001f)))) * 3.1415927f) * _e2963)) * _e2020) * _e2011);
        phi_12474_ = _e3010;
        if _e2940 {
            phi_12474_ = (_e3010 + (((((_e2937 * _e2020) * _e2011) * _e1233) * clamp(-(_e2962), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1252), _e1246), 0f, 1f), 3f)))));
        }
        let _e3026 = phi_12474_;
        let _e3029 = global.member_29[0u];
        if (_e3029 > 0.5f) {
            let _e3035 = textureSample(global_7, global_8, (((vec2<f32>(_e2971, _e2934) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3038 = global.member_29;
            let _e3045 = ((_e3038.z * _e1242.x) - (_e3038.w * _e1242.z));
            let _e3049 = ((_e3038.w * _e1242.x) + (_e3038.z * _e1242.z));
            let _e3053 = (1.092548f * _e3045);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1242.y), (0.488603f * _e3049), (0.488603f * _e3045), (_e3053 * _e1242.y), ((1.092548f * _e1242.y) * _e3049), (0.315392f * (((3f * _e3049) * _e3049) - 1f)), (_e3053 * _e3049), (0.546274f * ((_e3045 * _e3045) - (_e1242.y * _e1242.y))));
            phi_12378_ = vec3<f32>(0f, 0f, 0f);
            phi_12377_ = 0i;
            loop {
                let _e3068 = phi_12378_;
                let _e3070 = phi_12377_;
                local_54 = _e3068;
                if (_e3070 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3074 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e3070, 0i)), 0i);
                    let _e3077 = local_8[_e3070];
                    phi_12378_ = (_e3068 + (_e3074.xyz * _e3077));
                    phi_12377_ = (_e3070 + 1i);
                }
            }
            let _e3082 = local_54;
            let _e3086 = global.member_29[1u];
            let _e3089 = reflect(-(_e1252), _e2957);
            let _e3106 = vec2<f32>(((atan2(((_e3038.z * _e3089.x) - (_e3038.w * _e3089.z)), -(((_e3038.w * _e3089.x) + (_e3038.z * _e3089.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3089.y, -1f, 1f)) * 0.31830987f));
            let _e3107 = (_e2934 * 5f);
            let _e3109 = min(i32(_e3107), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3111 = local_6[_e3109];
            let _e3115 = ((_e3106 * vec2<f32>(_e3111.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3116 = floor(_e3115);
            let _e3117 = (_e3115 - _e3116);
            let _e3119 = i32(_e3116.x);
            let _e3121 = i32(_e3116.y);
            phi_12381_ = _e3119;
            if (_e3119 < 0i) {
                phi_12381_ = (_e3119 + _e3111.z);
            }
            let _e3126 = phi_12381_;
            phi_12382_ = _e3126;
            if (_e3126 >= _e3111.z) {
                phi_12382_ = (_e3126 - _e3111.z);
            }
            let _e3131 = phi_12382_;
            let _e3132 = (_e3131 + 1i);
            let _e3134 = select(_e3132, 0i, (_e3132 == _e3111.z));
            let _e3138 = min((_e3121 + 1i), (_e3111.w - 1i));
            let _e3139 = max(_e3121, 0i);
            let _e3140 = _e3111.xy;
            let _e3143 = textureLoad(global_5, (_e3140 + vec2<i32>(_e3131, _e3139)), 0i);
            let _e3147 = textureLoad(global_5, (_e3140 + vec2<i32>(_e3134, _e3139)), 0i);
            let _e3151 = textureLoad(global_5, (_e3140 + vec2<i32>(_e3131, _e3138)), 0i);
            let _e3155 = textureLoad(global_5, (_e3140 + vec2<i32>(_e3134, _e3138)), 0i);
            let _e3158 = vec3(_e3117.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3166 = local_7[(_e3109 + 1i)];
            let _e3170 = ((_e3106 * vec2<f32>(_e3166.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3171 = floor(_e3170);
            let _e3172 = (_e3170 - _e3171);
            let _e3174 = i32(_e3171.x);
            let _e3176 = i32(_e3171.y);
            phi_12388_ = _e3174;
            if (_e3174 < 0i) {
                phi_12388_ = (_e3174 + _e3166.z);
            }
            let _e3181 = phi_12388_;
            phi_12389_ = _e3181;
            if (_e3181 >= _e3166.z) {
                phi_12389_ = (_e3181 - _e3166.z);
            }
            let _e3186 = phi_12389_;
            let _e3187 = (_e3186 + 1i);
            let _e3189 = select(_e3187, 0i, (_e3187 == _e3166.z));
            let _e3193 = min((_e3176 + 1i), (_e3166.w - 1i));
            let _e3194 = max(_e3176, 0i);
            let _e3195 = _e3166.xy;
            let _e3198 = textureLoad(global_5, (_e3195 + vec2<i32>(_e3186, _e3194)), 0i);
            let _e3202 = textureLoad(global_5, (_e3195 + vec2<i32>(_e3189, _e3194)), 0i);
            let _e3206 = textureLoad(global_5, (_e3195 + vec2<i32>(_e3186, _e3193)), 0i);
            let _e3210 = textureLoad(global_5, (_e3195 + vec2<i32>(_e3189, _e3193)), 0i);
            let _e3213 = vec3(_e3172.x);
            phi_12432_ = (max(_e3082, vec3<f32>(0f, 0f, 0f)) * _e3086);
            phi_12420_ = _e3035.xy;
            phi_12396_ = (mix(mix(mix(_e3143.xyz, _e3147.xyz, _e3158), mix(_e3151.xyz, _e3155.xyz, _e3158), vec3(_e3117.y)), mix(mix(_e3198.xyz, _e3202.xyz, _e3213), mix(_e3206.xyz, _e3210.xyz, _e3213), vec3(_e3172.y)), vec3((_e3107 - f32(_e3109)))) * _e3086);
        } else {
            let _e3225 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2934) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3238 = global.member_9;
            let _e3239 = _e3238.xyz;
            let _e3241 = global.member_8;
            let _e3242 = _e3241.xyz;
            let _e3250 = global.member_8[3u];
            let _e3251 = (mix(_e3239, _e3242, vec3(((_e1242.y * 0.5f) + 0.5f))) * _e3250);
            phi_12432_ = _e3251;
            phi_12420_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3225.x * _e3225.x), exp2((-9.28f * _e2971))) * _e3225.x) + _e3225.y)) + _e3225.zw);
            phi_12396_ = mix((mix(_e3239, _e3242, vec3(((reflect(-(_e1252), _e2957).y * 0.5f) + 0.5f))) * _e3250), _e3251, vec3(_e2934));
        }
        let _e3263 = phi_12432_;
        let _e3265 = phi_12420_;
        let _e3267 = phi_12396_;
        phi_3982_ = _e2021;
        if _e2021 {
            let _e3270 = global.member_33[2u];
            phi_3982_ = (_e3270 > 0.5f);
        }
        let _e3273 = phi_3982_;
        phi_12441_ = _e3267;
        if _e3273 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3276 = global.member_31;
                    let _e3277 = _e3276.xyz;
                    let _e3280 = global.member_33[0u];
                    let _e3285 = global.member_31[3u];
                    let _e3294 = global.member_32[1u];
                    let _e3300 = global.member_32[0u];
                    let _e3303 = (((_e3300 * (1f - smoothstep((_e3280 * 0.5f), _e3280, abs((dot(_e3277, _e1250) - _e3285))))) * smoothstep(0.5f, 0.9f, dot(_e1257, _e3277))) * (1f - smoothstep((_e3294 * 0.5f), _e3294, _e2934)));
                    if (_e3303 <= 0f) {
                        phi_12417_ = _e3267;
                        break;
                    }
                    let _e3310 = global.member_32[3u];
                    let _e3312 = (_e1250 + ((_e1242 - (_e3277 * dot(_e1242, _e3277))) * _e3310));
                    let _e3314 = global.member_30;
                    let _e3319 = (_e3314 * vec4<f32>(_e3312.x, _e3312.y, _e3312.z, 1f));
                    let _e3331 = global.member_32[2u];
                    phi_12416_ = 0f;
                    phi_12415_ = vec3<f32>(0f, 0f, 0f);
                    phi_12414_ = 0i;
                    loop {
                        let _e3334 = phi_12416_;
                        let _e3336 = phi_12415_;
                        let _e3338 = phi_12414_;
                        local_55 = _e3336;
                        local_56 = _e3334;
                        if (_e3338 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3340 = f32(_e3338);
                            let _e3345 = (_e3340 * 2.3999631f);
                            let _e3349 = global.member_33[1u];
                            let _e3354 = ((((vec2<f32>(_e3319.x, -(_e3319.y)) / vec2(_e3319.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3345) * _e3349), sin(_e3345)) * (sqrt(((_e3340 + 0.5f) * 0.083333336f)) * (_e3331 * _e2934))));
                            let _e3356 = min(_e3354, (vec2<f32>(1f, 1f) - _e3354));
                            let _e3360 = smoothstep(0f, 0.04f, min(_e3356.x, _e3356.y));
                            let _e3362 = textureSampleLevel(global_23, global_6, clamp(_e3354, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3363 = _e3362.xyz;
                            phi_12416_ = (_e3334 + (_e3362.w * _e3360));
                            phi_12415_ = (_e3336 + ((_e3363 / (vec3<f32>(1f, 1f, 1f) - min(_e3363, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3360));
                            phi_12414_ = (_e3338 + 1i);
                        }
                    }
                    let _e3374 = local_55;
                    let _e3377 = local_56;
                    phi_12417_ = mix(_e3267, ((_e3374 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3267 * (1f - (_e3377 * 0.083333336f)))), vec3(_e3303));
                    break;
                }
            }
            let _e3385 = phi_12417_;
            phi_12441_ = _e3385;
        }
        let _e3387 = phi_12441_;
        let _e3392 = ((_e2939 * _e3265.x) + vec3(_e3265.y));
        let _e3399 = (_e3026 + (((((vec3<f32>(1f, 1f, 1f) - _e3392) * _e2937) * _e3263) + (_e3392 * _e3387)) * _e2107));
        let _e3402 = global.member_13[3u];
        phi_12651_ = _e3399;
        if (_e3402 > 0.5f) {
            let _e3405 = global.member_11;
            let _e3410 = global.member_11[3u];
            let _e3412 = global_3;
            let _e3413 = _e3412.xy;
            let _e3415 = global.member_12;
            let _e3420 = global.member_13;
            let _e3423 = clamp(floor((_e3413 * _e3415.xy)), vec2<f32>(0f, 0f), (_e3420.xy - vec2<f32>(1f, 1f)));
            let _e3428 = global.member_12[2u];
            let _e3432 = global.member_12[3u];
            let _e3437 = global.member_13[2u];
            let _e3442 = global.member_13[1u];
            let _e3448 = global.member_13[0u];
            let _e3452 = u32(((((clamp(floor(((log2(max((dot(_e3405.xyz, _e1250) + _e3410), 0.000001f)) * _e3428) + _e3432)), 0f, (_e3437 - 1f)) * _e3442) + _e3423.y) * _e3448) + _e3423.x));
            let _e3459 = global_21.member[(_e3452 >> bitcast<u32>(2i))][(_e3452 & 3u)];
            let _e3460 = (_e3459 & 65535u);
            phi_12596_ = _e3399;
            phi_12477_ = _e3460;
            loop {
                let _e3464 = phi_12596_;
                let _e3466 = phi_12477_;
                local_75 = _e3464;
                if (_e3466 < (_e3460 + (_e3459 >> bitcast<u32>(16i)))) {
                    let _e3469 = (_e3466 / 3u);
                    let _e3476 = global_22.member[(_e3469 >> bitcast<u32>(2i))][(_e3469 & 3u)];
                    let _e3482 = ((_e3476 >> bitcast<u32>(((_e3466 - (_e3469 * 3u)) * 10u))) & 1023u);
                    let _e3485 = global_17.member[_e3482];
                    let _e3487 = (_e3485.xyz - _e1250);
                    let _e3488 = dot(_e3487, _e3487);
                    let _e3490 = (_e3488 * _e3485.w);
                    let _e3493 = clamp((1f - (_e3490 * _e3490)), 0f, 1f);
                    let _e3496 = (_e3487 * inverseSqrt(max(_e3488, 0.00000001f)));
                    let _e3499 = global_19.member[_e3482];
                    let _e3502 = global_20.member[_e3482];
                    let _e3510 = clamp(((dot(-(_e3496), _e3502.xyz) * _e3499.w) + _e3502.w), 0f, 1f);
                    let _e3517 = (_e3499.xyz * ((((_e3493 * _e3493) * _e3510) * _e3510) / max(_e3488, 0.0001f)));
                    phi_12594_ = _e3517;
                    if _e1260 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3521 = global.member_21[2u];
                                let _e3522 = u32(_e3521);
                                if (_e3482 < _e3522) {
                                    let _e3526 = global.member_26[_e3482];
                                    let _e3529 = global.member_15[_e3482];
                                    let _e3538 = (_e3526.z * max((_e3529 * vec4<f32>(_e1250.x, _e1250.y, _e1250.z, 1f)).w, 0f));
                                    let _e3541 = global.member_25[0u];
                                    let _e3547 = global.member_25[1u];
                                    let _e3550 = ((_e1250 + (_e1257 * (_e3538 * _e3541))) + (_e3496 * (_e3538 * _e3547)));
                                    let _e3555 = (_e3529 * vec4<f32>(_e3550.x, _e3550.y, _e3550.z, 1f));
                                    if (_e3555.w <= 0f) {
                                        phi_12514_ = 1f;
                                        break;
                                    }
                                    let _e3560 = (_e3555.xyz / vec3(_e3555.w));
                                    let _e3562 = (_e3560.x < 0f);
                                    phi_9780_ = _e3562;
                                    if !(_e3562) {
                                        phi_9780_ = (_e3560.x > 1f);
                                    }
                                    let _e3566 = phi_9780_;
                                    phi_9787_ = _e3566;
                                    if !(_e3566) {
                                        phi_9787_ = (_e3560.y < 0f);
                                    }
                                    let _e3571 = phi_9787_;
                                    phi_9794_ = _e3571;
                                    if !(_e3571) {
                                        phi_9794_ = (_e3560.y > 1f);
                                    }
                                    let _e3576 = phi_9794_;
                                    phi_9801_ = _e3576;
                                    if !(_e3576) {
                                        phi_9801_ = (_e3560.z > 1f);
                                    }
                                    let _e3581 = phi_9801_;
                                    if _e3581 {
                                        phi_12514_ = 1f;
                                        break;
                                    }
                                    let _e3584 = _e3526.xy;
                                    let _e3586 = global.member_23;
                                    let _e3587 = _e3586.zw;
                                    let _e3590 = global.member_25[3u];
                                    let _e3592 = (_e3584 + (_e3560.xy * _e3587));
                                    let _e3594 = global.member_22;
                                    let _e3595 = _e3594.xy;
                                    let _e3596 = (_e3595 * 0.5f);
                                    let _e3597 = (_e3584 + _e3596);
                                    let _e3599 = ((_e3584 + _e3587) - _e3596);
                                    let _e3604 = vec4<f32>(_e3597.x, _e3597.y, _e3599.x, _e3599.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3608 = global.member_25[2u];
                                            let _e3609 = i32(_e3608);
                                            if (_e3609 > 0i) {
                                                let _e3614 = global.member_10[3u];
                                                let _e3622 = (fract((52.982918f * fract(dot((_e3413 + vec2((5.588238f * _e3614))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12513_ = vec2<f32>(cos(_e3622), sin(_e3622));
                                                phi_12511_ = 0f;
                                                phi_12510_ = 0f;
                                                phi_12509_ = 0i;
                                                loop {
                                                    let _e3629 = phi_12513_;
                                                    let _e3631 = phi_12511_;
                                                    let _e3633 = phi_12510_;
                                                    let _e3635 = phi_12509_;
                                                    local_57 = _e3633;
                                                    local_58 = _e3631;
                                                    if (_e3635 < _e3609) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3639 = ((f32(_e3635) + 0.5f) * (1f / f32(_e3609)));
                                                        let _e3643 = (1f - (0.5f * _e3639));
                                                        let _e3648 = clamp((_e3592 + ((_e3629 * sqrt(_e3639)) * (_e3595 * _e3590))), _e3604.xy, _e3604.zw);
                                                        let _e3653 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3648.x, _e3648.y, _e3560.z).xy, _e3560.z);
                                                        phi_12513_ = vec2<f32>(((_e3629.x * -0.7373688f) - (_e3629.y * 0.6754903f)), ((_e3629.x * 0.6754903f) + (_e3629.y * -0.7373688f)));
                                                        phi_12511_ = (_e3631 + _e3643);
                                                        phi_12510_ = (_e3633 + (_e3643 * _e3653));
                                                        phi_12509_ = (_e3635 + 1i);
                                                    }
                                                }
                                                let _e3668 = local_57;
                                                let _e3670 = local_58;
                                                phi_12512_ = (_e3668 / _e3670);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3675 = global.member_22[2u];
                                                    let _e3676 = i32(_e3675);
                                                    if (_e3676 <= 0i) {
                                                        let _e3680 = clamp(_e3592, _e3604.xy, _e3604.zw);
                                                        let _e3685 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3680.x, _e3680.y, _e3560.z).xy, _e3560.z);
                                                        phi_12508_ = _e3685;
                                                        break;
                                                    }
                                                    let _e3687 = ((_e3592 / _e3595) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3688 = floor(_e3687);
                                                    let _e3689 = (_e3687 - _e3688);
                                                    let _e3691 = (_e3676 == 1i);
                                                    if _e3691 {
                                                        let _e3692 = (_e3689 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3692);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3692);
                                                        let _e3698 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3689) / _e3698) - vec2<f32>(1f, 1f));
                                                        let _e3702 = local_2[1i];
                                                        local_3[1i] = ((_e3689 / _e3702) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3706 = (_e3689 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3706);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3706);
                                                        let _e3714 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3689 * 2f)) / _e3714) - vec2<f32>(2f, 2f));
                                                        let _e3719 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3689) / _e3719);
                                                        let _e3722 = local_2[2i];
                                                        local_3[2i] = ((_e3689 / _e3722) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3727 = select(3i, 2i, _e3691);
                                                    phi_12501_ = 0f;
                                                    phi_12498_ = 0i;
                                                    loop {
                                                        let _e3729 = phi_12501_;
                                                        let _e3731 = phi_12498_;
                                                        local_59 = _e3729;
                                                        if (_e3731 < _e3727) {
                                                            phi_12507_ = _e3729;
                                                            phi_12504_ = 0i;
                                                            loop {
                                                                let _e3734 = phi_12507_;
                                                                let _e3736 = phi_12504_;
                                                                local_73 = _e3734;
                                                                if (_e3736 < _e3727) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3740 = local_3[_e3736][0u];
                                                                    let _e3743 = local_3[_e3731][1u];
                                                                    let _e3749 = clamp((_e3595 * ((_e3688 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3740, _e3743))), _e3604.xy, _e3604.zw);
                                                                    let _e3752 = local_2[_e3736][0u];
                                                                    let _e3755 = local_2[_e3731][1u];
                                                                    let _e3761 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3749.x, _e3749.y, _e3560.z).xy, _e3560.z);
                                                                    phi_12507_ = (_e3734 + ((_e3752 * _e3755) * _e3761));
                                                                    phi_12504_ = (_e3736 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4440 = local_73;
                                                            phi_12501_ = _e4440;
                                                            phi_12498_ = (_e3731 + 1i);
                                                        }
                                                    }
                                                    let _e3767 = local_59;
                                                    phi_12508_ = (_e3767 * select(0.0069444445f, 0.0625f, _e3691));
                                                    break;
                                                }
                                            }
                                            let _e3770 = phi_12508_;
                                            phi_12512_ = _e3770;
                                            break;
                                        }
                                    }
                                    let _e3772 = phi_12512_;
                                    phi_12514_ = _e3772;
                                    break;
                                }
                                let _e3773 = (_e3482 - _e3522);
                                let _e3776 = global.member_21[3u];
                                if (_e3773 >= u32(_e3776)) {
                                    phi_12514_ = 1f;
                                    break;
                                }
                                let _e3781 = global.member_27[_e3773];
                                let _e3784 = global.member_28[_e3773];
                                let _e3786 = _e3781.xyz;
                                let _e3789 = (_e3781.w * length((_e1250 - _e3786)));
                                let _e3792 = global.member_25[0u];
                                let _e3798 = global.member_25[1u];
                                let _e3802 = (((_e1250 + (_e1257 * (_e3789 * _e3792))) + (_e3496 * (_e3789 * _e3798))) - _e3786);
                                let _e3803 = abs(_e3802);
                                let _e3806 = (_e3803.x >= _e3803.y);
                                phi_9873_ = _e3806;
                                if _e3806 {
                                    phi_9873_ = (_e3803.x >= _e3803.z);
                                }
                                let _e3810 = phi_9873_;
                                if _e3810 {
                                    phi_12480_ = select(1i, 0i, (_e3802.x > 0f));
                                    phi_12478_ = _e3803.x;
                                } else {
                                    let _e3815 = (_e3803.y >= _e3803.z);
                                    if _e3815 {
                                        phi_12481_ = select(3i, 2i, (_e3802.y > 0f));
                                    } else {
                                        phi_12481_ = select(5i, 4i, (_e3802.z > 0f));
                                    }
                                    let _e3823 = phi_12481_;
                                    phi_12480_ = _e3823;
                                    phi_12478_ = select(_e3803.z, _e3803.y, _e3815);
                                }
                                let _e3826 = phi_12480_;
                                let _e3828 = phi_12478_;
                                if (_e3828 <= 0f) {
                                    phi_12514_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3831 = local_4[_e3826];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3834 = local_5[_e3826];
                                let _e3839 = global.member_24[2u];
                                let _e3842 = (vec2<f32>(dot(_e3802, _e3831), dot(_e3802, _e3834)) / vec2((_e3828 * _e3839)));
                                let _e3846 = (_e3784.z + (_e3784.w / _e3828));
                                if (_e3846 > 1f) {
                                    phi_12514_ = 1f;
                                    break;
                                }
                                let _e3861 = global.member_24;
                                let _e3862 = _e3861.xy;
                                let _e3864 = (_e3784.xy + (vec2<f32>(f32((_e3826 - (i32(floor((f32(_e3826) / f32(3i)))) * 3i))), f32((_e3826 / 3i))) * _e3862));
                                let _e3874 = global.member_25[3u];
                                let _e3876 = (_e3864 + (vec2<f32>((0.5f + (0.5f * _e3842.x)), (0.5f - (0.5f * _e3842.y))) * _e3862));
                                let _e3878 = global.member_22;
                                let _e3879 = _e3878.xy;
                                let _e3880 = (_e3879 * 0.5f);
                                let _e3881 = (_e3864 + _e3880);
                                let _e3883 = ((_e3864 + _e3862) - _e3880);
                                let _e3888 = vec4<f32>(_e3881.x, _e3881.y, _e3883.x, _e3883.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3892 = global.member_25[2u];
                                        let _e3893 = i32(_e3892);
                                        if (_e3893 > 0i) {
                                            let _e3898 = global.member_10[3u];
                                            let _e3906 = (fract((52.982918f * fract(dot((_e3413 + vec2((5.588238f * _e3898))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12497_ = vec2<f32>(cos(_e3906), sin(_e3906));
                                            phi_12495_ = 0f;
                                            phi_12494_ = 0f;
                                            phi_12493_ = 0i;
                                            loop {
                                                let _e3913 = phi_12497_;
                                                let _e3915 = phi_12495_;
                                                let _e3917 = phi_12494_;
                                                let _e3919 = phi_12493_;
                                                local_60 = _e3917;
                                                local_61 = _e3915;
                                                if (_e3919 < _e3893) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3923 = ((f32(_e3919) + 0.5f) * (1f / f32(_e3893)));
                                                    let _e3927 = (1f - (0.5f * _e3923));
                                                    let _e3932 = clamp((_e3876 + ((_e3913 * sqrt(_e3923)) * (_e3879 * _e3874))), _e3888.xy, _e3888.zw);
                                                    let _e3937 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3932.x, _e3932.y, _e3846).xy, _e3846);
                                                    phi_12497_ = vec2<f32>(((_e3913.x * -0.7373688f) - (_e3913.y * 0.6754903f)), ((_e3913.x * 0.6754903f) + (_e3913.y * -0.7373688f)));
                                                    phi_12495_ = (_e3915 + _e3927);
                                                    phi_12494_ = (_e3917 + (_e3927 * _e3937));
                                                    phi_12493_ = (_e3919 + 1i);
                                                }
                                            }
                                            let _e3952 = local_60;
                                            let _e3954 = local_61;
                                            phi_12496_ = (_e3952 / _e3954);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3959 = global.member_22[2u];
                                                let _e3960 = i32(_e3959);
                                                if (_e3960 <= 0i) {
                                                    let _e3964 = clamp(_e3876, _e3888.xy, _e3888.zw);
                                                    let _e3969 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3964.x, _e3964.y, _e3846).xy, _e3846);
                                                    phi_12492_ = _e3969;
                                                    break;
                                                }
                                                let _e3971 = ((_e3876 / _e3879) + vec2<f32>(0.5f, 0.5f));
                                                let _e3972 = floor(_e3971);
                                                let _e3973 = (_e3971 - _e3972);
                                                let _e3975 = (_e3960 == 1i);
                                                if _e3975 {
                                                    let _e3976 = (_e3973 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3976);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3976);
                                                    let _e3982 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3973) / _e3982) - vec2<f32>(1f, 1f));
                                                    let _e3986 = local[1i];
                                                    local_1[1i] = ((_e3973 / _e3986) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3990 = (_e3973 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3990);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3990);
                                                    let _e3998 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3973 * 2f)) / _e3998) - vec2<f32>(2f, 2f));
                                                    let _e4003 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3973) / _e4003);
                                                    let _e4006 = local[2i];
                                                    local_1[2i] = ((_e3973 / _e4006) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4011 = select(3i, 2i, _e3975);
                                                phi_12485_ = 0f;
                                                phi_12482_ = 0i;
                                                loop {
                                                    let _e4013 = phi_12485_;
                                                    let _e4015 = phi_12482_;
                                                    local_62 = _e4013;
                                                    if (_e4015 < _e4011) {
                                                        phi_12491_ = _e4013;
                                                        phi_12488_ = 0i;
                                                        loop {
                                                            let _e4018 = phi_12491_;
                                                            let _e4020 = phi_12488_;
                                                            local_74 = _e4018;
                                                            if (_e4020 < _e4011) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4024 = local_1[_e4020][0u];
                                                                let _e4027 = local_1[_e4015][1u];
                                                                let _e4033 = clamp((_e3879 * ((_e3972 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4024, _e4027))), _e3888.xy, _e3888.zw);
                                                                let _e4036 = local[_e4020][0u];
                                                                let _e4039 = local[_e4015][1u];
                                                                let _e4045 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4033.x, _e4033.y, _e3846).xy, _e3846);
                                                                phi_12491_ = (_e4018 + ((_e4036 * _e4039) * _e4045));
                                                                phi_12488_ = (_e4020 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4459 = local_74;
                                                        phi_12485_ = _e4459;
                                                        phi_12482_ = (_e4015 + 1i);
                                                    }
                                                }
                                                let _e4051 = local_62;
                                                phi_12492_ = (_e4051 * select(0.0069444445f, 0.0625f, _e3975));
                                                break;
                                            }
                                        }
                                        let _e4054 = phi_12492_;
                                        phi_12496_ = _e4054;
                                        break;
                                    }
                                }
                                let _e4056 = phi_12496_;
                                phi_12514_ = _e4056;
                                break;
                            }
                        }
                        let _e4058 = phi_12514_;
                        phi_12594_ = (_e3517 * _e4058);
                    }
                    let _e4061 = phi_12594_;
                    let _e4063 = normalize((_e3496 + _e1252));
                    let _e4065 = clamp(dot(_e1242, _e3496), 0f, 1f);
                    let _e4067 = clamp(dot(_e1242, _e4063), 0f, 1f);
                    let _e4073 = (_e2939 + (_e2976 * pow((1f - clamp(dot(_e1252, _e4063), 0f, 1f)), 5f)));
                    let _e4076 = (((_e4067 * _e4067) * _e2981) + 1f);
                    local_72 = (_e3464 + (((((vec3<f32>(1f, 1f, 1f) - _e4073) * _e2937) + ((_e4073 * ((_e2979 / ((3.1415927f * _e4076) * _e4076)) * (0.5f / max(((_e4065 * _e2991) + (_e2971 * sqrt((((_e4065 * _e4065) * _e2988) + _e2979)))), 0.00001f)))) * 3.1415927f)) * _e4065) * _e4061));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4426 = local_72;
                    phi_12596_ = _e4426;
                    phi_12477_ = (_e3466 + bitcast<u32>(1i));
                }
            }
            let _e4470 = local_75;
            phi_12651_ = _e4470;
        }
        let _e4101 = phi_12651_;
        phi_12648_ = _e4101;
    }
    let _e4103 = phi_12648_;
    let _e4106 = global_9.member_1[1u];
    let _e4110 = global_9.member_5;
    let _e4112 = textureSample(global_30, global_6, _e273);
    let _e4115 = global_28;
    let _e4121 = -(length(_e1251));
    let _e4124 = global.member_7[3u];
    let _e4130 = global.member_9[3u];
    phi_12697_ = (1f - exp((_e4121 * _e4124)));
    if (_e4130 != 0f) {
        let _e4134 = (_e4130 * (_e1250 - _e1249).y);
        if (abs(_e4134) < 0.0001f) {
            phi_12694_ = (1f - (0.5f * _e4134));
        } else {
            phi_12694_ = ((1f - exp(min(-(_e4134), 60f))) / _e4134);
        }
        let _e4145 = phi_12694_;
        let _e4149 = global.member_6[1u];
        let _e4152 = global.member_6[3u];
        phi_12697_ = (1f - exp(((_e4121 * (_e4124 * exp(min((-(_e4130) * (_e4149 - _e4152)), 30f)))) * _e4145)));
    }
    let _e4163 = phi_12697_;
    let _e4165 = global.member_7;
    let _e4168 = mix((mix(_e4103, _e2013, vec3(_e4106)) + ((_e4110.xyz * _e4112.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4115.yzw))), _e4165.xyz, vec3(_e4163));
    let _e4171 = global.member_33[3u];
    phi_12698_ = _e4168;
    if (_e4171 > 0.5f) {
        phi_12698_ = (_e4168 / (vec3<f32>(1f, 1f, 1f) + _e4168));
    }
    let _e4176 = phi_12698_;
    global_31 = vec4<f32>(_e4176.x, _e4176.y, _e4176.z, ((_e441 * _e444) * _e431.w));
    let _e4181 = global_33;
    let _e4182 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4182.w <= 0f) {
                phi_12699_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12699_ = (((_e4182.xy / vec2(_e4182.w)) - (_e4181.xy / vec2(_e4181.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4196 = phi_12699_;
    global_32 = _e4196;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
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
    global_33 = param_12;
    global_34 = param_13;
    function_();
    let _e30 = global_31;
    let _e31 = global_32;
    return FragmentOutput(_e30, _e31);
}

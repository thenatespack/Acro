// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 4107dd8319ea1891
// glsl-fnv1a64: 627f5b11fb0fb02b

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
    var phi_11221_: vec2<f32>;
    var phi_11222_: vec2<f32>;
    var phi_11223_: vec2<f32>;
    var phi_11224_: vec2<f32>;
    var phi_11225_: vec2<f32>;
    var phi_11226_: vec2<f32>;
    var phi_11227_: vec2<f32>;
    var phi_11228_: vec2<f32>;
    var phi_11229_: vec2<f32>;
    var phi_11230_: vec4<f32>;
    var phi_11231_: vec4<f32>;
    var phi_11232_: vec4<f32>;
    var phi_11403_: vec4<f32>;
    var phi_11381_: vec2<f32>;
    var phi_11354_: vec4<f32>;
    var phi_11334_: vec2<f32>;
    var phi_11309_: vec4<f32>;
    var phi_11290_: vec2<f32>;
    var phi_11271_: vec3<f32>;
    var phi_11251_: vec3<f32>;
    var phi_11233_: vec4<f32>;
    var phi_11236_: vec3<f32>;
    var phi_11234_: f32;
    var local_22: vec3<f32>;
    var phi_12225_: vec2<f32>;
    var phi_12152_: f32;
    var phi_11572_: vec3<f32>;
    var phi_11239_: vec3<f32>;
    var phi_11266_: vec3<f32>;
    var phi_12036_: vec4<f32>;
    var phi_11248_: vec3<f32>;
    var phi_11240_: vec3<f32>;
    var phi_11321_: vec2<f32>;
    var phi_11322_: vec3<f32>;
    var phi_11372_: vec3<f32>;
    var phi_11365_: vec2<f32>;
    var phi_11366_: vec3<f32>;
    var phi_11421_: vec3<f32>;
    var phi_11414_: vec2<f32>;
    var phi_11415_: vec3<f32>;
    var phi_11422_: vec3<f32>;
    var phi_11242_: vec2<f32>;
    var phi_11243_: vec3<f32>;
    var phi_11428_: vec3<f32>;
    var phi_11427_: vec3<f32>;
    var phi_11426_: vec3<f32>;
    var phi_11423_: f32;
    var phi_3469_: bool;
    var phi_12310_: vec3<f32>;
    var phi_11429_: i32;
    var phi_5970_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11431_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6160_: bool;
    var phi_6167_: bool;
    var phi_6174_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11448_: vec2<f32>;
    var phi_11446_: f32;
    var phi_11445_: f32;
    var phi_11444_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11436_: f32;
    var phi_11433_: i32;
    var phi_11442_: f32;
    var phi_11439_: i32;
    var local_33: f32;
    var phi_11443_: f32;
    var phi_11447_: f32;
    var phi_11449_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11460_: f32;
    var phi_6646_: bool;
    var phi_6653_: bool;
    var phi_6660_: bool;
    var local_38: f32;
    var phi_11478_: vec2<f32>;
    var phi_11476_: f32;
    var phi_11475_: f32;
    var phi_11474_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11466_: f32;
    var phi_11463_: i32;
    var phi_11472_: f32;
    var phi_11469_: i32;
    var local_41: f32;
    var phi_11473_: f32;
    var phi_11477_: f32;
    var phi_11479_: f32;
    var phi_11505_: f32;
    var phi_11502_: vec3<f32>;
    var phi_11504_: f32;
    var phi_11501_: vec3<f32>;
    var phi_11507_: vec3<f32>;
    var phi_11506_: f32;
    var local_42: f32;
    var phi_11537_: f32;
    var phi_11536_: f32;
    var phi_11535_: i32;
    var phi_11547_: f32;
    var phi_11543_: f32;
    var phi_11538_: i32;
    var phi_7143_: bool;
    var phi_7151_: bool;
    var local_43: f32;
    var phi_7188_: bool;
    var phi_12989_: f32;
    var phi_12988_: f32;
    var local_44: f32;
    var local_45: f32;
    var local_46: f32;
    var phi_11552_: f32;
    var phi_12372_: f32;
    var phi_12371_: f32;
    var phi_12291_: vec3<f32>;
    var phi_11878_: vec4<f32>;
    var phi_11980_: vec4<f32>;
    var phi_11981_: vec4<f32>;
    var phi_11982_: vec4<f32>;
    var phi_11983_: f32;
    var phi_12008_: vec4<f32>;
    var phi_12020_: vec4<f32>;
    var phi_12021_: vec4<f32>;
    var phi_12022_: vec4<f32>;
    var phi_12089_: f32;
    var phi_12474_: f32;
    var phi_12653_: vec3<f32>;
    var phi_12652_: i32;
    var local_47: vec3<f32>;
    var phi_12654_: vec3<f32>;
    var phi_12664_: vec3<f32>;
    var phi_12661_: u32;
    var phi_7744_: bool;
    var phi_7751_: bool;
    var phi_7758_: bool;
    var phi_7765_: bool;
    var phi_12872_: vec2<f32>;
    var phi_12870_: f32;
    var phi_12869_: f32;
    var phi_12868_: i32;
    var local_48: f32;
    var local_49: f32;
    var phi_12860_: f32;
    var phi_12857_: i32;
    var phi_12866_: f32;
    var phi_12863_: i32;
    var local_50: f32;
    var phi_12867_: f32;
    var phi_12871_: f32;
    var phi_7837_: bool;
    var phi_12840_: i32;
    var phi_12839_: i32;
    var phi_12837_: f32;
    var phi_12856_: vec2<f32>;
    var phi_12854_: f32;
    var phi_12853_: f32;
    var phi_12852_: i32;
    var local_51: f32;
    var local_52: f32;
    var phi_12844_: f32;
    var phi_12841_: i32;
    var phi_12850_: f32;
    var phi_12847_: i32;
    var local_53: f32;
    var phi_12851_: f32;
    var phi_12855_: f32;
    var phi_12873_: f32;
    var phi_12939_: vec3<f32>;
    var phi_12663_: vec3<f32>;
    var phi_12119_: vec4<f32>;
    var phi_12133_: vec4<f32>;
    var phi_12134_: vec4<f32>;
    var phi_12135_: vec4<f32>;
    var phi_12300_: f32;
    var phi_12282_: f32;
    var phi_12356_: vec3<f32>;
    var phi_12355_: vec3<f32>;
    var phi_12360_: f32;
    var phi_12359_: f32;
    var phi_12488_: vec3<f32>;
    var phi_12392_: vec3<f32>;
    var phi_12391_: i32;
    var local_54: vec3<f32>;
    var phi_12395_: i32;
    var phi_12396_: i32;
    var phi_12402_: i32;
    var phi_12403_: i32;
    var phi_12446_: vec3<f32>;
    var phi_12434_: vec2<f32>;
    var phi_12410_: vec3<f32>;
    var phi_3995_: bool;
    var phi_12430_: f32;
    var phi_12429_: vec3<f32>;
    var phi_12428_: i32;
    var local_55: vec3<f32>;
    var local_56: f32;
    var phi_12431_: vec3<f32>;
    var phi_12455_: vec3<f32>;
    var phi_12610_: vec3<f32>;
    var phi_12491_: u32;
    var phi_9793_: bool;
    var phi_9800_: bool;
    var phi_9807_: bool;
    var phi_9814_: bool;
    var phi_12527_: vec2<f32>;
    var phi_12525_: f32;
    var phi_12524_: f32;
    var phi_12523_: i32;
    var local_57: f32;
    var local_58: f32;
    var phi_12515_: f32;
    var phi_12512_: i32;
    var phi_12521_: f32;
    var phi_12518_: i32;
    var local_59: f32;
    var phi_12522_: f32;
    var phi_12526_: f32;
    var phi_9886_: bool;
    var phi_12495_: i32;
    var phi_12494_: i32;
    var phi_12492_: f32;
    var phi_12511_: vec2<f32>;
    var phi_12509_: f32;
    var phi_12508_: f32;
    var phi_12507_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_12499_: f32;
    var phi_12496_: i32;
    var phi_12505_: f32;
    var phi_12502_: i32;
    var local_62: f32;
    var phi_12506_: f32;
    var phi_12510_: f32;
    var phi_12528_: f32;
    var phi_12608_: vec3<f32>;
    var phi_12665_: vec3<f32>;
    var phi_12662_: vec3<f32>;
    var phi_12708_: f32;
    var phi_12711_: f32;
    var phi_12712_: vec3<f32>;
    var phi_12836_: vec2<f32>;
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
            phi_11221_ = _e303.yz;
        } else {
            phi_11221_ = vec2<f32>(_e303.z, -(_e303.y));
        }
        let _e320 = phi_11221_;
        let _e321 = (_e320 + _e310);
        let _e322 = (_e280 > 1.5f);
        if _e322 {
            phi_11222_ = _e303.zx;
        } else {
            phi_11222_ = _e303.xz;
        }
        let _e326 = phi_11222_;
        let _e327 = (_e326 + _e310);
        if _e313 {
            phi_11223_ = _e303.yx;
        } else {
            phi_11223_ = vec2<f32>(_e303.x, -(_e303.y));
        }
        let _e334 = phi_11223_;
        let _e335 = (_e334 + _e310);
        if _e313 {
            phi_11224_ = _e305.yz;
        } else {
            phi_11224_ = vec2<f32>(_e305.z, -(_e305.y));
        }
        let _e342 = phi_11224_;
        if _e313 {
            phi_11225_ = _e307.yz;
        } else {
            phi_11225_ = vec2<f32>(_e307.z, -(_e307.y));
        }
        let _e349 = phi_11225_;
        let _e354 = vec4<f32>(_e342.x, _e342.y, _e349.x, _e349.y);
        if _e322 {
            phi_11226_ = _e305.zx;
        } else {
            phi_11226_ = _e305.xz;
        }
        let _e358 = phi_11226_;
        if _e322 {
            phi_11227_ = _e307.zx;
        } else {
            phi_11227_ = _e307.xz;
        }
        let _e362 = phi_11227_;
        let _e367 = vec4<f32>(_e358.x, _e358.y, _e362.x, _e362.y);
        if _e313 {
            phi_11228_ = _e305.yx;
        } else {
            phi_11228_ = vec2<f32>(_e305.x, -(_e305.y));
        }
        let _e374 = phi_11228_;
        if _e313 {
            phi_11229_ = _e307.yx;
        } else {
            phi_11229_ = vec2<f32>(_e307.x, -(_e307.y));
        }
        let _e381 = phi_11229_;
        let _e386 = vec4<f32>(_e374.x, _e374.y, _e381.x, _e381.y);
        phi_11230_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e301.x > 0f) {
            let _e391 = textureSampleGrad(global_25, global_6, _e321, _e354.xy, _e354.zw);
            phi_11230_ = (_e391 * _e301.x);
        }
        let _e394 = phi_11230_;
        phi_11231_ = _e394;
        if (_e301.y > 0f) {
            let _e399 = textureSampleGrad(global_25, global_6, _e327, _e367.xy, _e367.zw);
            phi_11231_ = (_e394 + (_e399 * _e301.y));
        }
        let _e403 = phi_11231_;
        phi_11232_ = _e403;
        if (_e301.z > 0f) {
            let _e408 = textureSampleGrad(global_25, global_6, _e335, _e386.xy, _e386.zw);
            phi_11232_ = (_e403 + (_e408 * _e301.z));
        }
        let _e412 = phi_11232_;
        phi_11403_ = _e386;
        phi_11381_ = _e335;
        phi_11354_ = _e367;
        phi_11334_ = _e327;
        phi_11309_ = _e354;
        phi_11290_ = _e321;
        phi_11271_ = _e301;
        phi_11251_ = _e289;
        phi_11233_ = _e412;
    } else {
        let _e413 = textureSample(global_25, global_6, _e273);
        phi_11403_ = vec4<f32>();
        phi_11381_ = vec2<f32>();
        phi_11354_ = vec4<f32>();
        phi_11334_ = vec2<f32>();
        phi_11309_ = vec4<f32>();
        phi_11290_ = vec2<f32>();
        phi_11271_ = vec3<f32>();
        phi_11251_ = vec3<f32>();
        phi_11233_ = _e413;
    }
    let _e415 = phi_11403_;
    let _e417 = phi_11381_;
    let _e419 = phi_11354_;
    let _e421 = phi_11334_;
    let _e423 = phi_11309_;
    let _e425 = phi_11290_;
    let _e427 = phi_11271_;
    let _e429 = phi_11251_;
    let _e431 = phi_11233_;
    let _e432 = global_26;
    let _e433 = _e432.xyz;
    let _e435 = global_9.member;
    let _e438 = _e431.xyz;
    let _e439 = ((_e433 * _e435.xyz) * _e438);
    let _e442 = global_9.member[3u];
    let _e447 = global_9.member_6[0u];
    if ((_e442 * _e431.w) < _e447) {
        discard;
    }
    let _e450 = global_26[3u];
    let _e453 = global_9.member_1[0u];
    phi_11236_ = _e439;
    if (_e453 > 0.5f) {
        let _e455 = global_18;
        let _e458 = floor((_e455.xz * vec2<f32>(0.5f, 0.5f)));
        let _e462 = abs((_e458.x + _e458.y));
        phi_11236_ = (_e439 * select(0.75f, 1f, ((_e462 - (floor((_e462 / 2f)) * 2f)) < 0.5f)));
    }
    let _e471 = phi_11236_;
    let _e474 = global_9.member_3[3u];
    phi_12225_ = vec2<f32>(0f, 0f);
    phi_12152_ = 0f;
    phi_11572_ = _e471;
    if (_e474 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e479 = global_9.member_2[3u];
                let _e481 = vec4<f32>(_e479, _e474, 0f, 0f).xyy;
                let _e483 = floor((_e481 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e485 = (_e481 - (_e483 * 65536f));
                let _e487 = floor((_e485 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e489 = (_e485 - (_e487 * 256f));
                let _e501 = (_e483.y - 128f);
                let _e508 = (floor((_e501 * 0.03125f)) * 0.33333334f);
                let _e512 = global_10;
                let _e513 = normalize(_e512);
                let _e514 = global_11;
                let _e515 = _e514.xyz;
                let _e516 = dot(_e513, _e515);
                let _e522 = ((_e516 / max(length((_e515 - (_e513 * _e516))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e489.x, _e487.x, _e483.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_63 = (vec2<f32>(_e489.y, _e487.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e522) < -2f) {
                    phi_11234_ = 0f;
                    break;
                }
                let _e525 = global_12;
                let _e526 = (_e525 * (4f * exp2(((_e501 - (floor((_e501 / 32f)) * 32f)) * 0.33333334f))));
                let _e527 = floor(_e526);
                let _e528 = (_e526 - _e527);
                let _e532 = ((_e528 * _e528) * (vec3<f32>(3f, 3f, 3f) - (_e528 * 2f)));
                let _e534 = bitcast<vec3<u32>>(vec3<i32>(_e527));
                let _e543 = ((((_e534.x * 1597334677u) ^ (_e534.y * 3812015801u)) ^ (_e534.z * 2798796415u)) * 1597334677u);
                let _e552 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(1f, 0f, 0f))));
                let _e561 = ((((_e552.x * 1597334677u) ^ (_e552.y * 3812015801u)) ^ (_e552.z * 2798796415u)) * 1597334677u);
                let _e572 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(0f, 1f, 0f))));
                let _e581 = ((((_e572.x * 1597334677u) ^ (_e572.y * 3812015801u)) ^ (_e572.z * 2798796415u)) * 1597334677u);
                let _e590 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(1f, 1f, 0f))));
                let _e599 = ((((_e590.x * 1597334677u) ^ (_e590.y * 3812015801u)) ^ (_e590.z * 2798796415u)) * 1597334677u);
                let _e611 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(0f, 0f, 1f))));
                let _e620 = ((((_e611.x * 1597334677u) ^ (_e611.y * 3812015801u)) ^ (_e611.z * 2798796415u)) * 1597334677u);
                let _e629 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(1f, 0f, 1f))));
                let _e638 = ((((_e629.x * 1597334677u) ^ (_e629.y * 3812015801u)) ^ (_e629.z * 2798796415u)) * 1597334677u);
                let _e648 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(0f, 1f, 1f))));
                let _e657 = ((((_e648.x * 1597334677u) ^ (_e648.y * 3812015801u)) ^ (_e648.z * 2798796415u)) * 1597334677u);
                let _e666 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(1f, 1f, 1f))));
                let _e675 = ((((_e666.x * 1597334677u) ^ (_e666.y * 3812015801u)) ^ (_e666.z * 2798796415u)) * 1597334677u);
                let _e688 = ((_e526 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e689 = floor(_e688);
                let _e690 = (_e688 - _e689);
                let _e694 = ((_e690 * _e690) * (vec3<f32>(3f, 3f, 3f) - (_e690 * 2f)));
                let _e696 = bitcast<vec3<u32>>(vec3<i32>(_e689));
                let _e705 = ((((_e696.x * 1597334677u) ^ (_e696.y * 3812015801u)) ^ (_e696.z * 2798796415u)) * 1597334677u);
                let _e714 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(1f, 0f, 0f))));
                let _e723 = ((((_e714.x * 1597334677u) ^ (_e714.y * 3812015801u)) ^ (_e714.z * 2798796415u)) * 1597334677u);
                let _e734 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(0f, 1f, 0f))));
                let _e743 = ((((_e734.x * 1597334677u) ^ (_e734.y * 3812015801u)) ^ (_e734.z * 2798796415u)) * 1597334677u);
                let _e752 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(1f, 1f, 0f))));
                let _e761 = ((((_e752.x * 1597334677u) ^ (_e752.y * 3812015801u)) ^ (_e752.z * 2798796415u)) * 1597334677u);
                let _e773 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(0f, 0f, 1f))));
                let _e782 = ((((_e773.x * 1597334677u) ^ (_e773.y * 3812015801u)) ^ (_e773.z * 2798796415u)) * 1597334677u);
                let _e791 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(1f, 0f, 1f))));
                let _e800 = ((((_e791.x * 1597334677u) ^ (_e791.y * 3812015801u)) ^ (_e791.z * 2798796415u)) * 1597334677u);
                let _e810 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(0f, 1f, 1f))));
                let _e819 = ((((_e810.x * 1597334677u) ^ (_e810.y * 3812015801u)) ^ (_e810.z * 2798796415u)) * 1597334677u);
                let _e828 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(1f, 1f, 1f))));
                let _e837 = ((((_e828.x * 1597334677u) ^ (_e828.y * 3812015801u)) ^ (_e828.z * 2798796415u)) * 1597334677u);
                let _e850 = mix(0.45f, 0.05f, _e508);
                phi_11234_ = smoothstep(-(_e850), _e850, ((_e522 + -24.45f) + ((((mix(mix(mix((f32(((_e543 ^ (_e543 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e561 ^ (_e561 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e532.x), mix((f32(((_e581 ^ (_e581 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e599 ^ (_e599 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e532.x), _e532.y), mix(mix((f32(((_e620 ^ (_e620 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e638 ^ (_e638 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e532.x), mix((f32(((_e657 ^ (_e657 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e675 ^ (_e675 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e532.x), _e532.y), _e532.z) * 0.65f) + (mix(mix(mix((f32(((_e705 ^ (_e705 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e723 ^ (_e723 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e694.x), mix((f32(((_e743 ^ (_e743 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e761 ^ (_e761 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e694.x), _e694.y), mix(mix((f32(((_e782 ^ (_e782 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e800 ^ (_e800 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e694.x), mix((f32(((_e819 ^ (_e819 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e837 ^ (_e837 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e694.x), _e694.y), _e694.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e508))));
                break;
            }
        }
        let _e859 = phi_11234_;
        let _e861 = local_22;
        let _e4226 = local_63;
        phi_12225_ = _e4226;
        phi_12152_ = _e859;
        phi_11572_ = mix(_e471, ((_e433 * _e861) * mix(vec3<f32>(1f, 1f, 1f), (_e438 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e859));
    }
    let _e869 = phi_12225_;
    let _e871 = phi_12152_;
    let _e873 = phi_11572_;
    let _e874 = global_10;
    let _e875 = normalize(_e874);
    let _e878 = global_9.member_6[3u];
    let _e879 = (_e878 < -0.5f);
    phi_12036_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_11248_ = _e429;
    phi_11240_ = _e875;
    if _e879 {
        let _e880 = textureSample(global_23, global_6, _e259);
        let _e881 = global_11;
        let _e882 = _e881.xyz;
        let _e885 = (_e882 - (_e875 * dot(_e875, _e882)));
        phi_11239_ = _e875;
        if (dot(_e885, _e885) > 0.000000000001f) {
            let _e888 = normalize(_e885);
            let _e891 = global_11[3u];
            phi_11239_ = normalize((((_e888 * ((_e880.x * 2f) - 1f)) + ((cross(_e875, _e888) * select(1f, -1f, (_e891 < 0f))) * ((_e880.y * 2f) - 1f))) + (_e875 * ((_e880.z * 2f) - 1f))));
        }
        let _e911 = phi_11239_;
        phi_11266_ = _e429;
        if _e277 {
            let _e912 = global_13;
            let _e913 = global_14;
            let _e914 = global_15;
            phi_11266_ = normalize((transpose(mat3x3<f32>(_e912, _e913, _e914)) * _e911));
        }
        let _e920 = phi_11266_;
        phi_12036_ = _e880;
        phi_11248_ = _e920;
        phi_11240_ = _e911;
    }
    let _e922 = phi_12036_;
    let _e924 = phi_11248_;
    let _e926 = phi_11240_;
    let _e929 = global_9.member_6[1u];
    let _e930 = (_e929 > 0.5f);
    if (_e930 && _e277) {
        let _e934 = global_9.member_7[1u];
        let _e937 = ((_e934 > 0.5f) && (_e934 < 1.5f));
        let _e939 = sign((_e924 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_11372_ = vec3<f32>(0f, 0f, 0f);
        if (_e427.x > 0f) {
            let _e942 = vec3(_e937);
            let _e943 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e942);
            let _e944 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e942);
            let _e946 = vec3<f32>(_e939.x, 0f, 0f);
            let _e949 = textureSampleGrad(global_16, global_6, _e425, _e423.xy, _e423.zw);
            let _e952 = global_9.member_6[2u];
            if (_e952 > 0.5f) {
                if (_e952 > 1.5f) {
                    phi_11321_ = _e949.xw;
                } else {
                    phi_11321_ = _e949.xy;
                }
                let _e958 = phi_11321_;
                let _e960 = ((_e958 * 2f) - vec2<f32>(1f, 1f));
                phi_11322_ = vec3<f32>(_e960.x, _e960.y, sqrt(clamp((1f - dot(_e960, _e960)), 0f, 1f)));
            } else {
                phi_11322_ = ((_e949.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e972 = phi_11322_;
            let _e975 = global_9.member_4[2u];
            let _e977 = (_e972.xy * _e975);
            let _e982 = vec3<f32>(_e977.x, _e972.y, _e972.z);
            let _e992 = (vec3<f32>(dot(_e924, _e943), dot(_e924, _e944), dot(_e924, _e946)) + vec3<f32>(0f, 0f, 1f));
            let _e993 = (vec3<f32>(_e982.x, _e977.y, _e982.z) * vec3<f32>(-1f, -1f, 1f));
            let _e999 = (((_e992 * dot(_e992, _e993)) / vec3(_e992.z)) - _e993);
            phi_11372_ = ((((_e943 * _e999.x) + (_e944 * _e999.y)) + (_e946 * _e999.z)) * _e427.x);
        }
        let _e1010 = phi_11372_;
        phi_11421_ = _e1010;
        if (_e427.y > 0f) {
            let _e1014 = vec3((_e934 > 1.5f));
            let _e1015 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1014);
            let _e1016 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1014);
            let _e1018 = vec3<f32>(0f, _e939.y, 0f);
            let _e1021 = textureSampleGrad(global_16, global_6, _e421, _e419.xy, _e419.zw);
            let _e1024 = global_9.member_6[2u];
            if (_e1024 > 0.5f) {
                if (_e1024 > 1.5f) {
                    phi_11365_ = _e1021.xw;
                } else {
                    phi_11365_ = _e1021.xy;
                }
                let _e1030 = phi_11365_;
                let _e1032 = ((_e1030 * 2f) - vec2<f32>(1f, 1f));
                phi_11366_ = vec3<f32>(_e1032.x, _e1032.y, sqrt(clamp((1f - dot(_e1032, _e1032)), 0f, 1f)));
            } else {
                phi_11366_ = ((_e1021.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1044 = phi_11366_;
            let _e1047 = global_9.member_4[2u];
            let _e1049 = (_e1044.xy * _e1047);
            let _e1054 = vec3<f32>(_e1049.x, _e1044.y, _e1044.z);
            let _e1064 = (vec3<f32>(dot(_e924, _e1015), dot(_e924, _e1016), dot(_e924, _e1018)) + vec3<f32>(0f, 0f, 1f));
            let _e1065 = (vec3<f32>(_e1054.x, _e1049.y, _e1054.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1071 = (((_e1064 * dot(_e1064, _e1065)) / vec3(_e1064.z)) - _e1065);
            phi_11421_ = (_e1010 + ((((_e1015 * _e1071.x) + (_e1016 * _e1071.y)) + (_e1018 * _e1071.z)) * _e427.y));
        }
        let _e1083 = phi_11421_;
        phi_11422_ = _e1083;
        if (_e427.z > 0f) {
            let _e1086 = vec3(_e937);
            let _e1087 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1086);
            let _e1088 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1086);
            let _e1090 = vec3<f32>(0f, 0f, _e939.z);
            let _e1093 = textureSampleGrad(global_16, global_6, _e417, _e415.xy, _e415.zw);
            let _e1096 = global_9.member_6[2u];
            if (_e1096 > 0.5f) {
                if (_e1096 > 1.5f) {
                    phi_11414_ = _e1093.xw;
                } else {
                    phi_11414_ = _e1093.xy;
                }
                let _e1102 = phi_11414_;
                let _e1104 = ((_e1102 * 2f) - vec2<f32>(1f, 1f));
                phi_11415_ = vec3<f32>(_e1104.x, _e1104.y, sqrt(clamp((1f - dot(_e1104, _e1104)), 0f, 1f)));
            } else {
                phi_11415_ = ((_e1093.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1116 = phi_11415_;
            let _e1119 = global_9.member_4[2u];
            let _e1121 = (_e1116.xy * _e1119);
            let _e1126 = vec3<f32>(_e1121.x, _e1116.y, _e1116.z);
            let _e1136 = (vec3<f32>(dot(_e924, _e1087), dot(_e924, _e1088), dot(_e924, _e1090)) + vec3<f32>(0f, 0f, 1f));
            let _e1137 = (vec3<f32>(_e1126.x, _e1121.y, _e1126.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1143 = (((_e1136 * dot(_e1136, _e1137)) / vec3(_e1136.z)) - _e1137);
            phi_11422_ = (_e1083 + ((((_e1087 * _e1143.x) + (_e1088 * _e1143.y)) + (_e1090 * _e1143.z)) * _e427.z));
        }
        let _e1155 = phi_11422_;
        let _e1156 = global_13;
        let _e1157 = global_14;
        let _e1158 = global_15;
        let _e1161 = cross(_e1156, _e1157);
        phi_11426_ = normalize(((mat3x3<f32>(cross(_e1157, _e1158), cross(_e1158, _e1156), _e1161) * _e1155) * select(1f, -1f, (dot(_e1161, _e1158) < 0f))));
    } else {
        phi_11427_ = _e926;
        if _e930 {
            let _e1169 = global_11;
            let _e1170 = _e1169.xyz;
            let _e1173 = (_e1170 - (_e926 * dot(_e926, _e1170)));
            phi_11428_ = _e926;
            if (dot(_e1173, _e1173) > 0.000000000001f) {
                let _e1176 = normalize(_e1173);
                let _e1179 = global_11[3u];
                let _e1183 = textureSample(global_16, global_6, _e273);
                let _e1186 = global_9.member_6[2u];
                if (_e1186 > 0.5f) {
                    if (_e1186 > 1.5f) {
                        phi_11242_ = _e1183.xw;
                    } else {
                        phi_11242_ = _e1183.xy;
                    }
                    let _e1192 = phi_11242_;
                    let _e1194 = ((_e1192 * 2f) - vec2<f32>(1f, 1f));
                    phi_11243_ = vec3<f32>(_e1194.x, _e1194.y, sqrt(clamp((1f - dot(_e1194, _e1194)), 0f, 1f)));
                } else {
                    phi_11243_ = ((_e1183.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1206 = phi_11243_;
                let _e1209 = global_9.member_4[2u];
                let _e1211 = (_e1206.xy * _e1209);
                phi_11428_ = normalize((((_e1176 * _e1211.x) + ((cross(_e926, _e1176) * select(1f, -1f, (_e1179 < 0f))) * _e1211.y)) + (_e926 * _e1206.z)));
            }
            let _e1222 = phi_11428_;
            phi_11427_ = _e1222;
        }
        let _e1224 = phi_11427_;
        phi_11426_ = _e1224;
    }
    let _e1226 = phi_11426_;
    let _e1229 = global_9.member_5[3u];
    let _e1230 = (_e1229 > 0.5f);
    if _e1230 {
        let _e1233 = global_9.member_1[2u];
        phi_11423_ = clamp(_e1233, 0f, 1f);
    } else {
        phi_11423_ = 0f;
    }
    let _e1236 = phi_11423_;
    phi_3469_ = _e1230;
    if _e1230 {
        let _e1237 = global_27;
        phi_3469_ = !(_e1237);
    }
    let _e1240 = phi_3469_;
    phi_12310_ = _e1226;
    if (_e1240 && (_e1236 <= 0f)) {
        phi_12310_ = -(_e1226);
    }
    let _e1245 = phi_12310_;
    let _e1247 = global.member_4;
    let _e1249 = normalize(_e1247.xyz);
    let _e1251 = global.member_6;
    let _e1252 = _e1251.xyz;
    let _e1253 = global_18;
    let _e1254 = (_e1252 - _e1253);
    let _e1255 = normalize(_e1254);
    let _e1257 = normalize((_e1249 + _e1255));
    let _e1258 = global_27;
    let _e1260 = (_e875 * select(-1f, 1f, _e1258));
    let _e1262 = global_28[0u];
    let _e1263 = (_e1262 > 0.5f);
    let _e1266 = global.member_5[3u];
    phi_12371_ = 1f;
    phi_12291_ = _e873;
    if ((_e1266 > 0.5f) && _e1263) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1272 = global.member_21[0u];
                let _e1273 = i32(_e1272);
                let _e1275 = global.member_20;
                let _e1280 = global.member_20[3u];
                let _e1281 = (dot(_e1275.xyz, _e1253) + _e1280);
                phi_11429_ = 0i;
                local_42 = _e1281;
                local_43 = _e1281;
                loop {
                    let _e1283 = phi_11429_;
                    local_23 = _e1283;
                    local_24 = _e1283;
                    local_25 = _e1283;
                    local_26 = _e1283;
                    local_27 = _e1283;
                    local_28 = _e1283;
                    local_29 = _e1283;
                    local_34 = _e1283;
                    local_35 = _e1283;
                    local_36 = _e1283;
                    let _e1285 = (_e1283 < (_e1273 - 1i));
                    phi_5970_ = _e1285;
                    if _e1285 {
                        let _e1288 = global.member_16[_e1283];
                        phi_5970_ = (_e1281 > _e1288);
                    }
                    let _e1291 = phi_5970_;
                    if _e1291 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11429_ = (_e1283 + 1i);
                    }
                }
                let _e1295 = local_23;
                let _e1297 = global.member_16[_e1295];
                if (_e1281 > _e1297) {
                    phi_11507_ = vec3<f32>(1f, 1f, 1f);
                    phi_11506_ = 1f;
                    break;
                }
                let _e1299 = dot(_e1260, _e1249);
                let _e1303 = sqrt(max((1f - (_e1299 * _e1299)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1307 = global.member_25[2u];
                        let _e1308 = (_e1307 <= 0f);
                        local_30 = _e1307;
                        local_37 = _e1308;
                        local_38 = _e1307;
                        if _e1308 {
                            let _e1311 = global.member_22[2u];
                            phi_11431_ = _e1311;
                            break;
                        }
                        let _e1314 = global.member_14[0i];
                        let _e1317 = local_24;
                        let _e1319 = global.member_14[_e1317];
                        let _e1339 = global.member_25[3u];
                        phi_11431_ = max((_e1339 * (length(vec3<f32>(_e1319[0].x, _e1319[1].x, _e1319[2].x)) / length(vec3<f32>(_e1314[0].x, _e1314[1].x, _e1314[2].x)))), min(_e1339, 1f));
                        break;
                    }
                }
                let _e1344 = phi_11431_;
                let _e1347 = local_25;
                let _e1349 = global.member_18[_e1347];
                let _e1354 = (_e1253 + (_e1260 * (_e1349 * (1f + (_e1344 * _e1303)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1358 = local_26;
                        let _e1360 = global.member_14[_e1358];
                        let _e1365 = (_e1360 * vec4<f32>(_e1354.x, _e1354.y, _e1354.z, 1f));
                        let _e1367 = (_e1365.x < 0f);
                        phi_6160_ = _e1367;
                        if !(_e1367) {
                            phi_6160_ = (_e1365.x > 1f);
                        }
                        let _e1371 = phi_6160_;
                        phi_6167_ = _e1371;
                        if !(_e1371) {
                            phi_6167_ = (_e1365.y < 0f);
                        }
                        let _e1376 = phi_6167_;
                        phi_6174_ = _e1376;
                        if !(_e1376) {
                            phi_6174_ = (_e1365.y > 1f);
                        }
                        let _e1381 = phi_6174_;
                        if _e1381 {
                            phi_11449_ = 1f;
                            break;
                        }
                        let _e1383 = local_27;
                        let _e1387 = local_28;
                        let _e1393 = global.member_23;
                        let _e1394 = _e1393.xy;
                        let _e1395 = (vec2<f32>(f32((_e1383 & 1i)), f32((_e1387 >> bitcast<u32>(1i)))) * _e1394);
                        let _e1400 = local_29;
                        let _e1402 = global.member_19[_e1400];
                        let _e1403 = (min(_e1365.z, 1f) - _e1402);
                        let _e1406 = (_e1395 + (_e1365.xy * _e1394));
                        let _e1408 = global.member_22;
                        let _e1409 = _e1408.xy;
                        let _e1410 = (_e1409 * 0.5f);
                        let _e1411 = (_e1395 + _e1410);
                        let _e1413 = ((_e1395 + _e1394) - _e1410);
                        let _e1418 = vec4<f32>(_e1411.x, _e1411.y, _e1413.x, _e1413.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1421 = local_30;
                                let _e1422 = i32(_e1421);
                                if (_e1422 > 0i) {
                                    let _e1425 = global_3;
                                    let _e1429 = global.member_10[3u];
                                    let _e1437 = (fract((52.982918f * fract(dot((_e1425.xy + vec2((5.588238f * _e1429))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11448_ = vec2<f32>(cos(_e1437), sin(_e1437));
                                    phi_11446_ = 0f;
                                    phi_11445_ = 0f;
                                    phi_11444_ = 0i;
                                    loop {
                                        let _e1444 = phi_11448_;
                                        let _e1446 = phi_11446_;
                                        let _e1448 = phi_11445_;
                                        let _e1450 = phi_11444_;
                                        local_31 = _e1448;
                                        local_32 = _e1446;
                                        if (_e1450 < _e1422) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1454 = ((f32(_e1450) + 0.5f) * (1f / f32(_e1422)));
                                            let _e1458 = (1f - (0.5f * _e1454));
                                            let _e1463 = clamp((_e1406 + ((_e1444 * sqrt(_e1454)) * (_e1409 * _e1344))), _e1418.xy, _e1418.zw);
                                            let _e1468 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1463.x, _e1463.y, _e1403).xy, _e1403);
                                            phi_11448_ = vec2<f32>(((_e1444.x * -0.7373688f) - (_e1444.y * 0.6754903f)), ((_e1444.x * 0.6754903f) + (_e1444.y * -0.7373688f)));
                                            phi_11446_ = (_e1446 + _e1458);
                                            phi_11445_ = (_e1448 + (_e1458 * _e1468));
                                            phi_11444_ = (_e1450 + 1i);
                                        }
                                    }
                                    let _e1483 = local_31;
                                    let _e1485 = local_32;
                                    phi_11447_ = (_e1483 / _e1485);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1490 = global.member_22[2u];
                                        let _e1491 = i32(_e1490);
                                        if (_e1491 <= 0i) {
                                            let _e1495 = clamp(_e1406, _e1418.xy, _e1418.zw);
                                            let _e1500 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1495.x, _e1495.y, _e1403).xy, _e1403);
                                            phi_11443_ = _e1500;
                                            break;
                                        }
                                        let _e1502 = ((_e1406 / _e1409) + vec2<f32>(0.5f, 0.5f));
                                        let _e1503 = floor(_e1502);
                                        let _e1504 = (_e1502 - _e1503);
                                        let _e1506 = (_e1491 == 1i);
                                        if _e1506 {
                                            let _e1507 = (_e1504 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1507);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1507);
                                            let _e1513 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1504) / _e1513) - vec2<f32>(1f, 1f));
                                            let _e1517 = local_18[1i];
                                            local_19[1i] = ((_e1504 / _e1517) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1521 = (_e1504 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1521);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1521);
                                            let _e1529 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1504 * 2f)) / _e1529) - vec2<f32>(2f, 2f));
                                            let _e1534 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1504) / _e1534);
                                            let _e1537 = local_18[2i];
                                            local_19[2i] = ((_e1504 / _e1537) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1542 = select(3i, 2i, _e1506);
                                        phi_11436_ = 0f;
                                        phi_11433_ = 0i;
                                        loop {
                                            let _e1544 = phi_11436_;
                                            let _e1546 = phi_11433_;
                                            local_33 = _e1544;
                                            if (_e1546 < _e1542) {
                                                phi_11442_ = _e1544;
                                                phi_11439_ = 0i;
                                                loop {
                                                    let _e1549 = phi_11442_;
                                                    let _e1551 = phi_11439_;
                                                    local_64 = _e1549;
                                                    if (_e1551 < _e1542) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1555 = local_19[_e1551][0u];
                                                        let _e1558 = local_19[_e1546][1u];
                                                        let _e1564 = clamp((_e1409 * ((_e1503 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1555, _e1558))), _e1418.xy, _e1418.zw);
                                                        let _e1567 = local_18[_e1551][0u];
                                                        let _e1570 = local_18[_e1546][1u];
                                                        let _e1576 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1564.x, _e1564.y, _e1403).xy, _e1403);
                                                        phi_11442_ = (_e1549 + ((_e1567 * _e1570) * _e1576));
                                                        phi_11439_ = (_e1551 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4273 = local_64;
                                                phi_11436_ = _e4273;
                                                phi_11433_ = (_e1546 + 1i);
                                            }
                                        }
                                        let _e1582 = local_33;
                                        phi_11443_ = (_e1582 * select(0.0069444445f, 0.0625f, _e1506));
                                        break;
                                    }
                                }
                                let _e1585 = phi_11443_;
                                phi_11447_ = _e1585;
                                break;
                            }
                        }
                        let _e1587 = phi_11447_;
                        phi_11449_ = _e1587;
                        break;
                    }
                }
                let _e1589 = phi_11449_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1591 = local_34;
                let _e1593 = local_20[_e1591];
                let _e1596 = local_35;
                let _e1598 = global.member_17[_e1596];
                phi_11504_ = _e1589;
                phi_11501_ = _e1593;
                if (_e1281 > _e1598) {
                    let _e1602 = ((_e1281 - _e1598) / (_e1297 - _e1598));
                    let _e1604 = local_36;
                    let _e1605 = (_e1604 + 1i);
                    if (_e1605 < _e1273) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1609 = local_37;
                                if _e1609 {
                                    let _e1612 = global.member_22[2u];
                                    phi_11460_ = _e1612;
                                    break;
                                }
                                let _e1615 = global.member_14[0i];
                                let _e1618 = global.member_14[_e1605];
                                let _e1638 = global.member_25[3u];
                                phi_11460_ = max((_e1638 * (length(vec3<f32>(_e1618[0].x, _e1618[1].x, _e1618[2].x)) / length(vec3<f32>(_e1615[0].x, _e1615[1].x, _e1615[2].x)))), min(_e1638, 1f));
                                break;
                            }
                        }
                        let _e1643 = phi_11460_;
                        let _e1646 = global.member_18[_e1605];
                        let _e1651 = (_e1253 + (_e1260 * (_e1646 * (1f + (_e1643 * _e1303)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1655 = global.member_14[_e1605];
                                let _e1660 = (_e1655 * vec4<f32>(_e1651.x, _e1651.y, _e1651.z, 1f));
                                let _e1662 = (_e1660.x < 0f);
                                phi_6646_ = _e1662;
                                if !(_e1662) {
                                    phi_6646_ = (_e1660.x > 1f);
                                }
                                let _e1666 = phi_6646_;
                                phi_6653_ = _e1666;
                                if !(_e1666) {
                                    phi_6653_ = (_e1660.y < 0f);
                                }
                                let _e1671 = phi_6653_;
                                phi_6660_ = _e1671;
                                if !(_e1671) {
                                    phi_6660_ = (_e1660.y > 1f);
                                }
                                let _e1676 = phi_6660_;
                                if _e1676 {
                                    phi_11479_ = 1f;
                                    break;
                                }
                                let _e1684 = global.member_23;
                                let _e1685 = _e1684.xy;
                                let _e1686 = (vec2<f32>(f32((_e1605 & 1i)), f32((_e1605 >> bitcast<u32>(1i)))) * _e1685);
                                let _e1691 = global.member_19[_e1605];
                                let _e1692 = (min(_e1660.z, 1f) - _e1691);
                                let _e1695 = (_e1686 + (_e1660.xy * _e1685));
                                let _e1697 = global.member_22;
                                let _e1698 = _e1697.xy;
                                let _e1699 = (_e1698 * 0.5f);
                                let _e1700 = (_e1686 + _e1699);
                                let _e1702 = ((_e1686 + _e1685) - _e1699);
                                let _e1707 = vec4<f32>(_e1700.x, _e1700.y, _e1702.x, _e1702.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1710 = local_38;
                                        let _e1711 = i32(_e1710);
                                        if (_e1711 > 0i) {
                                            let _e1714 = global_3;
                                            let _e1718 = global.member_10[3u];
                                            let _e1726 = (fract((52.982918f * fract(dot((_e1714.xy + vec2((5.588238f * _e1718))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11478_ = vec2<f32>(cos(_e1726), sin(_e1726));
                                            phi_11476_ = 0f;
                                            phi_11475_ = 0f;
                                            phi_11474_ = 0i;
                                            loop {
                                                let _e1733 = phi_11478_;
                                                let _e1735 = phi_11476_;
                                                let _e1737 = phi_11475_;
                                                let _e1739 = phi_11474_;
                                                local_39 = _e1737;
                                                local_40 = _e1735;
                                                if (_e1739 < _e1711) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1743 = ((f32(_e1739) + 0.5f) * (1f / f32(_e1711)));
                                                    let _e1747 = (1f - (0.5f * _e1743));
                                                    let _e1752 = clamp((_e1695 + ((_e1733 * sqrt(_e1743)) * (_e1698 * _e1643))), _e1707.xy, _e1707.zw);
                                                    let _e1757 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1752.x, _e1752.y, _e1692).xy, _e1692);
                                                    phi_11478_ = vec2<f32>(((_e1733.x * -0.7373688f) - (_e1733.y * 0.6754903f)), ((_e1733.x * 0.6754903f) + (_e1733.y * -0.7373688f)));
                                                    phi_11476_ = (_e1735 + _e1747);
                                                    phi_11475_ = (_e1737 + (_e1747 * _e1757));
                                                    phi_11474_ = (_e1739 + 1i);
                                                }
                                            }
                                            let _e1772 = local_39;
                                            let _e1774 = local_40;
                                            phi_11477_ = (_e1772 / _e1774);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1779 = global.member_22[2u];
                                                let _e1780 = i32(_e1779);
                                                if (_e1780 <= 0i) {
                                                    let _e1784 = clamp(_e1695, _e1707.xy, _e1707.zw);
                                                    let _e1789 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1784.x, _e1784.y, _e1692).xy, _e1692);
                                                    phi_11473_ = _e1789;
                                                    break;
                                                }
                                                let _e1791 = ((_e1695 / _e1698) + vec2<f32>(0.5f, 0.5f));
                                                let _e1792 = floor(_e1791);
                                                let _e1793 = (_e1791 - _e1792);
                                                let _e1795 = (_e1780 == 1i);
                                                if _e1795 {
                                                    let _e1796 = (_e1793 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1796);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1796);
                                                    let _e1802 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1793) / _e1802) - vec2<f32>(1f, 1f));
                                                    let _e1806 = local_16[1i];
                                                    local_17[1i] = ((_e1793 / _e1806) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1810 = (_e1793 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1810);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1810);
                                                    let _e1818 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1793 * 2f)) / _e1818) - vec2<f32>(2f, 2f));
                                                    let _e1823 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1793) / _e1823);
                                                    let _e1826 = local_16[2i];
                                                    local_17[2i] = ((_e1793 / _e1826) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1831 = select(3i, 2i, _e1795);
                                                phi_11466_ = 0f;
                                                phi_11463_ = 0i;
                                                loop {
                                                    let _e1833 = phi_11466_;
                                                    let _e1835 = phi_11463_;
                                                    local_41 = _e1833;
                                                    if (_e1835 < _e1831) {
                                                        phi_11472_ = _e1833;
                                                        phi_11469_ = 0i;
                                                        loop {
                                                            let _e1838 = phi_11472_;
                                                            let _e1840 = phi_11469_;
                                                            local_65 = _e1838;
                                                            if (_e1840 < _e1831) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1844 = local_17[_e1840][0u];
                                                                let _e1847 = local_17[_e1835][1u];
                                                                let _e1853 = clamp((_e1698 * ((_e1792 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1844, _e1847))), _e1707.xy, _e1707.zw);
                                                                let _e1856 = local_16[_e1840][0u];
                                                                let _e1859 = local_16[_e1835][1u];
                                                                let _e1865 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1853.x, _e1853.y, _e1692).xy, _e1692);
                                                                phi_11472_ = (_e1838 + ((_e1856 * _e1859) * _e1865));
                                                                phi_11469_ = (_e1840 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4298 = local_65;
                                                        phi_11466_ = _e4298;
                                                        phi_11463_ = (_e1835 + 1i);
                                                    }
                                                }
                                                let _e1871 = local_41;
                                                phi_11473_ = (_e1871 * select(0.0069444445f, 0.0625f, _e1795));
                                                break;
                                            }
                                        }
                                        let _e1874 = phi_11473_;
                                        phi_11477_ = _e1874;
                                        break;
                                    }
                                }
                                let _e1876 = phi_11477_;
                                phi_11479_ = _e1876;
                                break;
                            }
                        }
                        let _e1878 = phi_11479_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1881 = local_21[_e1605];
                        phi_11505_ = mix(_e1589, _e1878, _e1602);
                        phi_11502_ = mix(_e1593, _e1881, vec3(_e1602));
                    } else {
                        phi_11505_ = mix(_e1589, 1f, _e1602);
                        phi_11502_ = _e1593;
                    }
                    let _e1886 = phi_11505_;
                    let _e1888 = phi_11502_;
                    phi_11504_ = _e1886;
                    phi_11501_ = _e1888;
                }
                let _e1890 = phi_11504_;
                let _e1892 = phi_11501_;
                let _e1895 = global.member_22[3u];
                phi_11507_ = select(vec3<f32>(1f, 1f, 1f), _e1892, vec3((_e1895 > 0.5f)));
                phi_11506_ = _e1890;
                break;
            }
        }
        let _e1900 = phi_11507_;
        let _e1902 = phi_11506_;
        phi_12372_ = _e1902;
        if (_e1902 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1906 = smoothstep(0f, 0.1f, dot(_e1260, _e1249));
                    let _e1909 = global.member_21[1u];
                    if ((_e1909 < 0.5f) || (_e1906 <= 0f)) {
                        phi_11552_ = 1f;
                        break;
                    }
                    let _e1915 = global.member_24[3u];
                    let _e1916 = i32(_e1915);
                    let _e1917 = global_3;
                    let _e1919 = vec2<i32>(_e1917.xy);
                    let _e1929 = i32(_e1909);
                    let _e1931 = local_42;
                    phi_11537_ = 0f;
                    phi_11536_ = 0f;
                    phi_11535_ = -1i;
                    loop {
                        let _e1935 = phi_11537_;
                        let _e1937 = phi_11536_;
                        let _e1939 = phi_11535_;
                        local_44 = _e1937;
                        local_45 = _e1937;
                        local_46 = _e1935;
                        if (_e1939 <= 1i) {
                            phi_11547_ = _e1937;
                            phi_11543_ = _e1935;
                            phi_11538_ = -1i;
                            loop {
                                let _e1942 = phi_11547_;
                                let _e1944 = phi_11543_;
                                let _e1946 = phi_11538_;
                                local_66 = _e1944;
                                local_67 = _e1942;
                                if (_e1946 <= 1i) {
                                    let _e1949 = ((_e1919 >> bitcast<vec2<u32>>(vec2(_e1916))) + vec2<i32>(_e1946, _e1939));
                                    let _e1951 = (_e1949.x < 0i);
                                    phi_7143_ = _e1951;
                                    if !(_e1951) {
                                        phi_7143_ = (_e1949.y < 0i);
                                    }
                                    let _e1956 = phi_7143_;
                                    phi_7151_ = _e1956;
                                    if !(_e1956) {
                                        phi_7151_ = (_e1949.x >= _e1929);
                                    }
                                    let _e1960 = phi_7151_;
                                    if _e1960 {
                                        phi_12989_ = _e1942;
                                        phi_12988_ = _e1944;
                                        continue;
                                    }
                                    let _e1965 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1919) / vec2(f32((1i << bitcast<u32>(_e1916))))) - vec2<f32>(_e1949)))), vec2<f32>(0f, 0f));
                                    let _e1968 = (_e1965.x * _e1965.y);
                                    let _e1974 = global_4.member[((_e1949.y * _e1929) + _e1949.x)];
                                    let _e1975 = (_e1968 <= 0f);
                                    phi_7188_ = _e1975;
                                    if !(_e1975) {
                                        let _e1980 = local_43;
                                        phi_7188_ = (abs((bitcast<f32>((_e1974 & 4294967040u)) - _e1980)) > ((0.01f * _e1931) + 0.002f));
                                    }
                                    let _e1985 = phi_7188_;
                                    if _e1985 {
                                        phi_12989_ = _e1942;
                                        phi_12988_ = _e1944;
                                        continue;
                                    }
                                    phi_12989_ = (_e1942 + _e1968);
                                    phi_12988_ = (_e1944 + (_e1968 * f32((_e1974 & 255u))));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1992 = phi_12989_;
                                    let _e1994 = phi_12988_;
                                    phi_11547_ = _e1992;
                                    phi_11543_ = _e1994;
                                    phi_11538_ = (_e1946 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4315 = local_66;
                            phi_11537_ = _e4315;
                            let _e4318 = local_67;
                            phi_11536_ = _e4318;
                            phi_11535_ = (_e1939 + 1i);
                        }
                    }
                    let _e1998 = local_44;
                    if (_e1998 <= 0f) {
                        phi_11552_ = 1f;
                        break;
                    }
                    let _e2001 = local_45;
                    let _e2004 = local_46;
                    phi_11552_ = mix(1f, (_e2004 / (255f * _e2001)), _e1906);
                    break;
                }
            }
            let _e2008 = phi_11552_;
            phi_12372_ = (_e1902 * _e2008);
        }
        let _e2011 = phi_12372_;
        phi_12371_ = _e2011;
        phi_12291_ = (_e873 * _e1900);
    }
    let _e2014 = phi_12371_;
    let _e2016 = phi_12291_;
    let _e2018 = global.member_5;
    let _e2022 = global.member_4[3u];
    let _e2023 = (_e2018.xyz * _e2022);
    let _e2024 = (_e878 > 0.5f);
    if _e2024 {
        phi_11983_ = 1f;
    } else {
        let _e2027 = global_9.member_4[3u];
        if _e277 {
            phi_11878_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2032 = textureSampleGrad(global_23, global_6, _e425, _e423.xy, _e423.zw);
                phi_11878_ = (_e2032 * _e427.x);
            }
            let _e2035 = phi_11878_;
            phi_11980_ = _e2035;
            if (_e427.y > 0f) {
                let _e2040 = textureSampleGrad(global_23, global_6, _e421, _e419.xy, _e419.zw);
                phi_11980_ = (_e2035 + (_e2040 * _e427.y));
            }
            let _e2044 = phi_11980_;
            phi_11981_ = _e2044;
            if (_e427.z > 0f) {
                let _e2049 = textureSampleGrad(global_23, global_6, _e417, _e415.xy, _e415.zw);
                phi_11981_ = (_e2044 + (_e2049 * _e427.z));
            }
            let _e2053 = phi_11981_;
            phi_11982_ = _e2053;
        } else {
            let _e2054 = textureSample(global_23, global_6, _e273);
            phi_11982_ = _e2054;
        }
        let _e2056 = phi_11982_;
        phi_11983_ = (1f + (_e2027 * (_e2056.x - 1f)));
    }
    let _e2062 = phi_11983_;
    phi_12089_ = _e2062;
    if _e879 {
        let _e2065 = global_9.member_4[3u];
        if _e277 {
            phi_12008_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2070 = textureSampleGrad(global_29, global_6, _e425, _e423.xy, _e423.zw);
                phi_12008_ = (_e2070 * _e427.x);
            }
            let _e2073 = phi_12008_;
            phi_12020_ = _e2073;
            if (_e427.y > 0f) {
                let _e2078 = textureSampleGrad(global_29, global_6, _e421, _e419.xy, _e419.zw);
                phi_12020_ = (_e2073 + (_e2078 * _e427.y));
            }
            let _e2082 = phi_12020_;
            phi_12021_ = _e2082;
            if (_e427.z > 0f) {
                let _e2087 = textureSampleGrad(global_29, global_6, _e417, _e415.xy, _e415.zw);
                phi_12021_ = (_e2082 + (_e2087 * _e427.z));
            }
            let _e2091 = phi_12021_;
            phi_12022_ = _e2091;
        } else {
            let _e2092 = textureSample(global_29, global_6, _e273);
            phi_12022_ = _e2092;
        }
        let _e2094 = phi_12022_;
        phi_12089_ = ((1f + (_e2065 * (_e2094.x - 1f))) * _e922.w);
    }
    let _e2102 = phi_12089_;
    let _e2104 = global_11[3u];
    let _e2105 = abs(_e2104);
    phi_12474_ = _e2102;
    if (_e2105 > 0f) {
        phi_12474_ = (_e2102 * min(_e2105, 1f));
    }
    let _e2110 = phi_12474_;
    if !(_e1230) {
        let _e2112 = dot(_e1245, _e1249);
        let _e2119 = global_9.member_1[3u];
        let _e2123 = global_9.member_1[2u];
        let _e2130 = global.member_29[0u];
        if (_e2130 > 0.5f) {
            let _e2133 = global.member_29;
            let _e2140 = ((_e2133.z * _e1245.x) - (_e2133.w * _e1245.z));
            let _e2144 = ((_e2133.w * _e1245.x) + (_e2133.z * _e1245.z));
            let _e2148 = (1.092548f * _e2140);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1245.y), (0.488603f * _e2144), (0.488603f * _e2140), (_e2148 * _e1245.y), ((1.092548f * _e1245.y) * _e2144), (0.315392f * (((3f * _e2144) * _e2144) - 1f)), (_e2148 * _e2144), (0.546274f * ((_e2140 * _e2140) - (_e1245.y * _e1245.y))));
            phi_12653_ = vec3<f32>(0f, 0f, 0f);
            phi_12652_ = 0i;
            loop {
                let _e2163 = phi_12653_;
                let _e2165 = phi_12652_;
                local_47 = _e2163;
                if (_e2165 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2169 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2165, 0i)), 0i);
                    let _e2172 = local_15[_e2165];
                    phi_12653_ = (_e2163 + (_e2169.xyz * _e2172));
                    phi_12652_ = (_e2165 + 1i);
                }
            }
            let _e2177 = local_47;
            let _e2181 = global.member_29[1u];
            phi_12654_ = (max(_e2177, vec3<f32>(0f, 0f, 0f)) * _e2181);
        } else {
            let _e2184 = global.member_9;
            let _e2187 = global.member_8;
            let _e2196 = global.member_8[3u];
            phi_12654_ = (mix(_e2184.xyz, _e2187.xyz, vec3(((_e1245.y * 0.5f) + 0.5f))) * _e2196);
        }
        let _e2199 = phi_12654_;
        let _e2205 = ((_e2016 * ((_e2199 * _e2110) + ((_e2023 * max(_e2112, 0f)) * _e2014))) + ((_e2023 * ((pow(max(dot(_e1245, _e1257), 0f), _e2119) * _e2123) * step(0f, _e2112))) * _e2014));
        let _e2208 = global.member_13[3u];
        phi_12663_ = _e2205;
        if (_e2208 > 0.5f) {
            let _e2211 = global.member_11;
            let _e2216 = global.member_11[3u];
            let _e2218 = global_3;
            let _e2219 = _e2218.xy;
            let _e2221 = global.member_12;
            let _e2226 = global.member_13;
            let _e2229 = clamp(floor((_e2219 * _e2221.xy)), vec2<f32>(0f, 0f), (_e2226.xy - vec2<f32>(1f, 1f)));
            let _e2234 = global.member_12[2u];
            let _e2238 = global.member_12[3u];
            let _e2243 = global.member_13[2u];
            let _e2248 = global.member_13[1u];
            let _e2254 = global.member_13[0u];
            let _e2258 = u32(((((clamp(floor(((log2(max((dot(_e2211.xyz, _e1253) + _e2216), 0.000001f)) * _e2234) + _e2238)), 0f, (_e2243 - 1f)) * _e2248) + _e2229.y) * _e2254) + _e2229.x));
            let _e2265 = global_21.member[(_e2258 >> bitcast<u32>(2i))][(_e2258 & 3u)];
            let _e2266 = (_e2265 & 65535u);
            phi_12664_ = _e2205;
            phi_12661_ = _e2266;
            loop {
                let _e2270 = phi_12664_;
                let _e2272 = phi_12661_;
                local_71 = _e2270;
                if (_e2272 < (_e2266 + (_e2265 >> bitcast<u32>(16i)))) {
                    let _e2275 = (_e2272 / 3u);
                    let _e2282 = global_22.member[(_e2275 >> bitcast<u32>(2i))][(_e2275 & 3u)];
                    let _e2288 = ((_e2282 >> bitcast<u32>(((_e2272 - (_e2275 * 3u)) * 10u))) & 1023u);
                    let _e2291 = global_17.member[_e2288];
                    let _e2293 = (_e2291.xyz - _e1253);
                    let _e2294 = dot(_e2293, _e2293);
                    let _e2296 = (_e2294 * _e2291.w);
                    let _e2299 = clamp((1f - (_e2296 * _e2296)), 0f, 1f);
                    let _e2302 = (_e2293 * inverseSqrt(max(_e2294, 0.00000001f)));
                    let _e2305 = global_19.member[_e2288];
                    let _e2308 = global_20.member[_e2288];
                    let _e2316 = clamp(((dot(-(_e2302), _e2308.xyz) * _e2305.w) + _e2308.w), 0f, 1f);
                    let _e2323 = (_e2305.xyz * ((((_e2299 * _e2299) * _e2316) * _e2316) / max(_e2294, 0.0001f)));
                    phi_12939_ = _e2323;
                    if _e1263 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2327 = global.member_21[2u];
                                let _e2328 = u32(_e2327);
                                if (_e2288 < _e2328) {
                                    let _e2332 = global.member_26[_e2288];
                                    let _e2335 = global.member_15[_e2288];
                                    let _e2344 = (_e2332.z * max((_e2335 * vec4<f32>(_e1253.x, _e1253.y, _e1253.z, 1f)).w, 0f));
                                    let _e2347 = global.member_25[0u];
                                    let _e2353 = global.member_25[1u];
                                    let _e2356 = ((_e1253 + (_e1260 * (_e2344 * _e2347))) + (_e2302 * (_e2344 * _e2353)));
                                    let _e2361 = (_e2335 * vec4<f32>(_e2356.x, _e2356.y, _e2356.z, 1f));
                                    if (_e2361.w <= 0f) {
                                        phi_12873_ = 1f;
                                        break;
                                    }
                                    let _e2366 = (_e2361.xyz / vec3(_e2361.w));
                                    let _e2368 = (_e2366.x < 0f);
                                    phi_7744_ = _e2368;
                                    if !(_e2368) {
                                        phi_7744_ = (_e2366.x > 1f);
                                    }
                                    let _e2372 = phi_7744_;
                                    phi_7751_ = _e2372;
                                    if !(_e2372) {
                                        phi_7751_ = (_e2366.y < 0f);
                                    }
                                    let _e2377 = phi_7751_;
                                    phi_7758_ = _e2377;
                                    if !(_e2377) {
                                        phi_7758_ = (_e2366.y > 1f);
                                    }
                                    let _e2382 = phi_7758_;
                                    phi_7765_ = _e2382;
                                    if !(_e2382) {
                                        phi_7765_ = (_e2366.z > 1f);
                                    }
                                    let _e2387 = phi_7765_;
                                    if _e2387 {
                                        phi_12873_ = 1f;
                                        break;
                                    }
                                    let _e2390 = _e2332.xy;
                                    let _e2392 = global.member_23;
                                    let _e2393 = _e2392.zw;
                                    let _e2396 = global.member_25[3u];
                                    let _e2398 = (_e2390 + (_e2366.xy * _e2393));
                                    let _e2400 = global.member_22;
                                    let _e2401 = _e2400.xy;
                                    let _e2402 = (_e2401 * 0.5f);
                                    let _e2403 = (_e2390 + _e2402);
                                    let _e2405 = ((_e2390 + _e2393) - _e2402);
                                    let _e2410 = vec4<f32>(_e2403.x, _e2403.y, _e2405.x, _e2405.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2414 = global.member_25[2u];
                                            let _e2415 = i32(_e2414);
                                            if (_e2415 > 0i) {
                                                let _e2420 = global.member_10[3u];
                                                let _e2428 = (fract((52.982918f * fract(dot((_e2219 + vec2((5.588238f * _e2420))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12872_ = vec2<f32>(cos(_e2428), sin(_e2428));
                                                phi_12870_ = 0f;
                                                phi_12869_ = 0f;
                                                phi_12868_ = 0i;
                                                loop {
                                                    let _e2435 = phi_12872_;
                                                    let _e2437 = phi_12870_;
                                                    let _e2439 = phi_12869_;
                                                    let _e2441 = phi_12868_;
                                                    local_48 = _e2439;
                                                    local_49 = _e2437;
                                                    if (_e2441 < _e2415) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2445 = ((f32(_e2441) + 0.5f) * (1f / f32(_e2415)));
                                                        let _e2449 = (1f - (0.5f * _e2445));
                                                        let _e2454 = clamp((_e2398 + ((_e2435 * sqrt(_e2445)) * (_e2401 * _e2396))), _e2410.xy, _e2410.zw);
                                                        let _e2459 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2454.x, _e2454.y, _e2366.z).xy, _e2366.z);
                                                        phi_12872_ = vec2<f32>(((_e2435.x * -0.7373688f) - (_e2435.y * 0.6754903f)), ((_e2435.x * 0.6754903f) + (_e2435.y * -0.7373688f)));
                                                        phi_12870_ = (_e2437 + _e2449);
                                                        phi_12869_ = (_e2439 + (_e2449 * _e2459));
                                                        phi_12868_ = (_e2441 + 1i);
                                                    }
                                                }
                                                let _e2474 = local_48;
                                                let _e2476 = local_49;
                                                phi_12871_ = (_e2474 / _e2476);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2481 = global.member_22[2u];
                                                    let _e2482 = i32(_e2481);
                                                    if (_e2482 <= 0i) {
                                                        let _e2486 = clamp(_e2398, _e2410.xy, _e2410.zw);
                                                        let _e2491 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2486.x, _e2486.y, _e2366.z).xy, _e2366.z);
                                                        phi_12867_ = _e2491;
                                                        break;
                                                    }
                                                    let _e2493 = ((_e2398 / _e2401) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2494 = floor(_e2493);
                                                    let _e2495 = (_e2493 - _e2494);
                                                    let _e2497 = (_e2482 == 1i);
                                                    if _e2497 {
                                                        let _e2498 = (_e2495 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2498);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2498);
                                                        let _e2504 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2495) / _e2504) - vec2<f32>(1f, 1f));
                                                        let _e2508 = local_11[1i];
                                                        local_12[1i] = ((_e2495 / _e2508) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2512 = (_e2495 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2512);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2512);
                                                        let _e2520 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2495 * 2f)) / _e2520) - vec2<f32>(2f, 2f));
                                                        let _e2525 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2495) / _e2525);
                                                        let _e2528 = local_11[2i];
                                                        local_12[2i] = ((_e2495 / _e2528) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2533 = select(3i, 2i, _e2497);
                                                    phi_12860_ = 0f;
                                                    phi_12857_ = 0i;
                                                    loop {
                                                        let _e2535 = phi_12860_;
                                                        let _e2537 = phi_12857_;
                                                        local_50 = _e2535;
                                                        if (_e2537 < _e2533) {
                                                            phi_12866_ = _e2535;
                                                            phi_12863_ = 0i;
                                                            loop {
                                                                let _e2540 = phi_12866_;
                                                                let _e2542 = phi_12863_;
                                                                local_69 = _e2540;
                                                                if (_e2542 < _e2533) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2546 = local_12[_e2542][0u];
                                                                    let _e2549 = local_12[_e2537][1u];
                                                                    let _e2555 = clamp((_e2401 * ((_e2494 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2546, _e2549))), _e2410.xy, _e2410.zw);
                                                                    let _e2558 = local_11[_e2542][0u];
                                                                    let _e2561 = local_11[_e2537][1u];
                                                                    let _e2567 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2555.x, _e2555.y, _e2366.z).xy, _e2366.z);
                                                                    phi_12866_ = (_e2540 + ((_e2558 * _e2561) * _e2567));
                                                                    phi_12863_ = (_e2542 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4367 = local_69;
                                                            phi_12860_ = _e4367;
                                                            phi_12857_ = (_e2537 + 1i);
                                                        }
                                                    }
                                                    let _e2573 = local_50;
                                                    phi_12867_ = (_e2573 * select(0.0069444445f, 0.0625f, _e2497));
                                                    break;
                                                }
                                            }
                                            let _e2576 = phi_12867_;
                                            phi_12871_ = _e2576;
                                            break;
                                        }
                                    }
                                    let _e2578 = phi_12871_;
                                    phi_12873_ = _e2578;
                                    break;
                                }
                                let _e2579 = (_e2288 - _e2328);
                                let _e2582 = global.member_21[3u];
                                if (_e2579 >= u32(_e2582)) {
                                    phi_12873_ = 1f;
                                    break;
                                }
                                let _e2587 = global.member_27[_e2579];
                                let _e2590 = global.member_28[_e2579];
                                let _e2592 = _e2587.xyz;
                                let _e2595 = (_e2587.w * length((_e1253 - _e2592)));
                                let _e2598 = global.member_25[0u];
                                let _e2604 = global.member_25[1u];
                                let _e2608 = (((_e1253 + (_e1260 * (_e2595 * _e2598))) + (_e2302 * (_e2595 * _e2604))) - _e2592);
                                let _e2609 = abs(_e2608);
                                let _e2612 = (_e2609.x >= _e2609.y);
                                phi_7837_ = _e2612;
                                if _e2612 {
                                    phi_7837_ = (_e2609.x >= _e2609.z);
                                }
                                let _e2616 = phi_7837_;
                                if _e2616 {
                                    phi_12839_ = select(1i, 0i, (_e2608.x > 0f));
                                    phi_12837_ = _e2609.x;
                                } else {
                                    let _e2621 = (_e2609.y >= _e2609.z);
                                    if _e2621 {
                                        phi_12840_ = select(3i, 2i, (_e2608.y > 0f));
                                    } else {
                                        phi_12840_ = select(5i, 4i, (_e2608.z > 0f));
                                    }
                                    let _e2629 = phi_12840_;
                                    phi_12839_ = _e2629;
                                    phi_12837_ = select(_e2609.z, _e2609.y, _e2621);
                                }
                                let _e2632 = phi_12839_;
                                let _e2634 = phi_12837_;
                                if (_e2634 <= 0f) {
                                    phi_12873_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2637 = local_13[_e2632];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2640 = local_14[_e2632];
                                let _e2645 = global.member_24[2u];
                                let _e2648 = (vec2<f32>(dot(_e2608, _e2637), dot(_e2608, _e2640)) / vec2((_e2634 * _e2645)));
                                let _e2652 = (_e2590.z + (_e2590.w / _e2634));
                                if (_e2652 > 1f) {
                                    phi_12873_ = 1f;
                                    break;
                                }
                                let _e2667 = global.member_24;
                                let _e2668 = _e2667.xy;
                                let _e2670 = (_e2590.xy + (vec2<f32>(f32((_e2632 - (i32(floor((f32(_e2632) / f32(3i)))) * 3i))), f32((_e2632 / 3i))) * _e2668));
                                let _e2680 = global.member_25[3u];
                                let _e2682 = (_e2670 + (vec2<f32>((0.5f + (0.5f * _e2648.x)), (0.5f - (0.5f * _e2648.y))) * _e2668));
                                let _e2684 = global.member_22;
                                let _e2685 = _e2684.xy;
                                let _e2686 = (_e2685 * 0.5f);
                                let _e2687 = (_e2670 + _e2686);
                                let _e2689 = ((_e2670 + _e2668) - _e2686);
                                let _e2694 = vec4<f32>(_e2687.x, _e2687.y, _e2689.x, _e2689.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2698 = global.member_25[2u];
                                        let _e2699 = i32(_e2698);
                                        if (_e2699 > 0i) {
                                            let _e2704 = global.member_10[3u];
                                            let _e2712 = (fract((52.982918f * fract(dot((_e2219 + vec2((5.588238f * _e2704))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12856_ = vec2<f32>(cos(_e2712), sin(_e2712));
                                            phi_12854_ = 0f;
                                            phi_12853_ = 0f;
                                            phi_12852_ = 0i;
                                            loop {
                                                let _e2719 = phi_12856_;
                                                let _e2721 = phi_12854_;
                                                let _e2723 = phi_12853_;
                                                let _e2725 = phi_12852_;
                                                local_51 = _e2723;
                                                local_52 = _e2721;
                                                if (_e2725 < _e2699) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2729 = ((f32(_e2725) + 0.5f) * (1f / f32(_e2699)));
                                                    let _e2733 = (1f - (0.5f * _e2729));
                                                    let _e2738 = clamp((_e2682 + ((_e2719 * sqrt(_e2729)) * (_e2685 * _e2680))), _e2694.xy, _e2694.zw);
                                                    let _e2743 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2738.x, _e2738.y, _e2652).xy, _e2652);
                                                    phi_12856_ = vec2<f32>(((_e2719.x * -0.7373688f) - (_e2719.y * 0.6754903f)), ((_e2719.x * 0.6754903f) + (_e2719.y * -0.7373688f)));
                                                    phi_12854_ = (_e2721 + _e2733);
                                                    phi_12853_ = (_e2723 + (_e2733 * _e2743));
                                                    phi_12852_ = (_e2725 + 1i);
                                                }
                                            }
                                            let _e2758 = local_51;
                                            let _e2760 = local_52;
                                            phi_12855_ = (_e2758 / _e2760);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2765 = global.member_22[2u];
                                                let _e2766 = i32(_e2765);
                                                if (_e2766 <= 0i) {
                                                    let _e2770 = clamp(_e2682, _e2694.xy, _e2694.zw);
                                                    let _e2775 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2770.x, _e2770.y, _e2652).xy, _e2652);
                                                    phi_12851_ = _e2775;
                                                    break;
                                                }
                                                let _e2777 = ((_e2682 / _e2685) + vec2<f32>(0.5f, 0.5f));
                                                let _e2778 = floor(_e2777);
                                                let _e2779 = (_e2777 - _e2778);
                                                let _e2781 = (_e2766 == 1i);
                                                if _e2781 {
                                                    let _e2782 = (_e2779 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2782);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2782);
                                                    let _e2788 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2779) / _e2788) - vec2<f32>(1f, 1f));
                                                    let _e2792 = local_9[1i];
                                                    local_10[1i] = ((_e2779 / _e2792) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2796 = (_e2779 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2796);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2796);
                                                    let _e2804 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2779 * 2f)) / _e2804) - vec2<f32>(2f, 2f));
                                                    let _e2809 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2779) / _e2809);
                                                    let _e2812 = local_9[2i];
                                                    local_10[2i] = ((_e2779 / _e2812) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2817 = select(3i, 2i, _e2781);
                                                phi_12844_ = 0f;
                                                phi_12841_ = 0i;
                                                loop {
                                                    let _e2819 = phi_12844_;
                                                    let _e2821 = phi_12841_;
                                                    local_53 = _e2819;
                                                    if (_e2821 < _e2817) {
                                                        phi_12850_ = _e2819;
                                                        phi_12847_ = 0i;
                                                        loop {
                                                            let _e2824 = phi_12850_;
                                                            let _e2826 = phi_12847_;
                                                            local_70 = _e2824;
                                                            if (_e2826 < _e2817) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2830 = local_10[_e2826][0u];
                                                                let _e2833 = local_10[_e2821][1u];
                                                                let _e2839 = clamp((_e2685 * ((_e2778 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2830, _e2833))), _e2694.xy, _e2694.zw);
                                                                let _e2842 = local_9[_e2826][0u];
                                                                let _e2845 = local_9[_e2821][1u];
                                                                let _e2851 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2839.x, _e2839.y, _e2652).xy, _e2652);
                                                                phi_12850_ = (_e2824 + ((_e2842 * _e2845) * _e2851));
                                                                phi_12847_ = (_e2826 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4386 = local_70;
                                                        phi_12844_ = _e4386;
                                                        phi_12841_ = (_e2821 + 1i);
                                                    }
                                                }
                                                let _e2857 = local_53;
                                                phi_12851_ = (_e2857 * select(0.0069444445f, 0.0625f, _e2781));
                                                break;
                                            }
                                        }
                                        let _e2860 = phi_12851_;
                                        phi_12855_ = _e2860;
                                        break;
                                    }
                                }
                                let _e2862 = phi_12855_;
                                phi_12873_ = _e2862;
                                break;
                            }
                        }
                        let _e2864 = phi_12873_;
                        phi_12939_ = (_e2323 * _e2864);
                    }
                    let _e2867 = phi_12939_;
                    let _e2868 = dot(_e1245, _e2302);
                    local_68 = (_e2270 + (((_e2016 * max(_e2868, 0f)) * _e2867) + (_e2867 * ((pow(max(dot(_e1245, normalize((_e2302 + _e1255))), 0f), _e2119) * _e2123) * step(0f, _e2868)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4353 = local_68;
                    phi_12664_ = _e4353;
                    phi_12661_ = (_e2272 + bitcast<u32>(1i));
                }
            }
            let _e4397 = local_71;
            phi_12663_ = _e4397;
        }
        let _e2886 = phi_12663_;
        phi_12662_ = _e2886;
    } else {
        if _e277 {
            phi_12119_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2891 = textureSampleGrad(global_29, global_6, _e425, _e423.xy, _e423.zw);
                phi_12119_ = (_e2891 * _e427.x);
            }
            let _e2894 = phi_12119_;
            phi_12133_ = _e2894;
            if (_e427.y > 0f) {
                let _e2899 = textureSampleGrad(global_29, global_6, _e421, _e419.xy, _e419.zw);
                phi_12133_ = (_e2894 + (_e2899 * _e427.y));
            }
            let _e2903 = phi_12133_;
            phi_12134_ = _e2903;
            if (_e427.z > 0f) {
                let _e2908 = textureSampleGrad(global_29, global_6, _e417, _e415.xy, _e415.zw);
                phi_12134_ = (_e2903 + (_e2908 * _e427.z));
            }
            let _e2912 = phi_12134_;
            phi_12135_ = _e2912;
        } else {
            let _e2913 = textureSample(global_29, global_6, _e273);
            phi_12135_ = _e2913;
        }
        let _e2915 = phi_12135_;
        let _e2918 = global_9.member_4[0u];
        let _e2921 = clamp((_e2918 * _e2915.z), 0f, 1f);
        let _e2924 = global_9.member_4[1u];
        let _e2927 = clamp((_e2924 * _e2915.y), 0.045f, 1f);
        phi_12300_ = _e2921;
        phi_12282_ = _e2927;
        if (_e871 > 0f) {
            phi_12300_ = mix(_e2921, _e869.y, _e871);
            phi_12282_ = mix(_e2927, max(_e869.x, 0.045f), _e871);
        }
        let _e2935 = phi_12300_;
        let _e2937 = phi_12282_;
        let _e2938 = (_e2937 * _e2937);
        let _e2940 = (_e2016 * (1f - _e2935));
        let _e2942 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2016, vec3(_e2935));
        let _e2943 = (_e1236 > 0f);
        phi_12355_ = _e1245;
        if _e2943 {
            let _e2944 = dpdx(_e1253);
            let _e2945 = dpdy(_e1253);
            let _e2946 = cross(_e2944, _e2945);
            phi_12356_ = _e1245;
            if (dot(_e2946, _e2946) > 0.00000000000000000001f) {
                phi_12356_ = normalize(((normalize(_e2946) * select(1f, -1f, (dot(_e2946, _e1255) < 0f))) + (_e1245 - _e875)));
            }
            let _e2958 = phi_12356_;
            phi_12355_ = _e2958;
        }
        let _e2960 = phi_12355_;
        let _e2962 = max(dot(_e2960, _e1255), 0.0001f);
        let _e2965 = dot(_e2960, _e1249);
        let _e2966 = clamp(_e2965, 0f, 1f);
        let _e2968 = clamp(dot(_e2960, _e1257), 0f, 1f);
        let _e2970 = clamp(dot(_e1255, _e1257), 0f, 1f);
        phi_12360_ = _e2962;
        phi_12359_ = _e2970;
        if _e2943 {
            phi_12360_ = max(_e2962, 0.5f);
            phi_12359_ = max(_e2970, 0.5f);
        }
        let _e2974 = phi_12360_;
        let _e2976 = phi_12359_;
        let _e2979 = (vec3<f32>(1f, 1f, 1f) - _e2942);
        let _e2981 = (_e2942 + (_e2979 * pow((1f - _e2976), 5f)));
        let _e2982 = (_e2938 * _e2938);
        let _e2984 = (_e2982 - 1f);
        let _e2986 = (((_e2968 * _e2968) * _e2984) + 1f);
        let _e2991 = (1f - _e2982);
        let _e2994 = sqrt((((_e2974 * _e2974) * _e2991) + _e2982));
        let _e3013 = ((((((vec3<f32>(1f, 1f, 1f) - _e2981) * _e2940) * clamp(dot(_e1245, _e1249), 0f, 1f)) + (((_e2981 * ((_e2982 / ((3.1415927f * _e2986) * _e2986)) * (0.5f / max(((_e2966 * _e2994) + (_e2974 * sqrt((((_e2966 * _e2966) * _e2991) + _e2982)))), 0.00001f)))) * 3.1415927f) * _e2966)) * _e2023) * _e2014);
        phi_12488_ = _e3013;
        if _e2943 {
            phi_12488_ = (_e3013 + (((((_e2940 * _e2023) * _e2014) * _e1236) * clamp(-(_e2965), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1255), _e1249), 0f, 1f), 3f)))));
        }
        let _e3029 = phi_12488_;
        let _e3032 = global.member_29[0u];
        if (_e3032 > 0.5f) {
            let _e3038 = textureSample(global_7, global_8, (((vec2<f32>(_e2974, _e2937) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3041 = global.member_29;
            let _e3048 = ((_e3041.z * _e1245.x) - (_e3041.w * _e1245.z));
            let _e3052 = ((_e3041.w * _e1245.x) + (_e3041.z * _e1245.z));
            let _e3056 = (1.092548f * _e3048);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1245.y), (0.488603f * _e3052), (0.488603f * _e3048), (_e3056 * _e1245.y), ((1.092548f * _e1245.y) * _e3052), (0.315392f * (((3f * _e3052) * _e3052) - 1f)), (_e3056 * _e3052), (0.546274f * ((_e3048 * _e3048) - (_e1245.y * _e1245.y))));
            phi_12392_ = vec3<f32>(0f, 0f, 0f);
            phi_12391_ = 0i;
            loop {
                let _e3071 = phi_12392_;
                let _e3073 = phi_12391_;
                local_54 = _e3071;
                if (_e3073 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3077 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e3073, 0i)), 0i);
                    let _e3080 = local_8[_e3073];
                    phi_12392_ = (_e3071 + (_e3077.xyz * _e3080));
                    phi_12391_ = (_e3073 + 1i);
                }
            }
            let _e3085 = local_54;
            let _e3089 = global.member_29[1u];
            let _e3092 = reflect(-(_e1255), _e2960);
            let _e3109 = vec2<f32>(((atan2(((_e3041.z * _e3092.x) - (_e3041.w * _e3092.z)), -(((_e3041.w * _e3092.x) + (_e3041.z * _e3092.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3092.y, -1f, 1f)) * 0.31830987f));
            let _e3110 = (_e2937 * 5f);
            let _e3112 = min(i32(_e3110), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3114 = local_6[_e3112];
            let _e3118 = ((_e3109 * vec2<f32>(_e3114.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3119 = floor(_e3118);
            let _e3120 = (_e3118 - _e3119);
            let _e3122 = i32(_e3119.x);
            let _e3124 = i32(_e3119.y);
            phi_12395_ = _e3122;
            if (_e3122 < 0i) {
                phi_12395_ = (_e3122 + _e3114.z);
            }
            let _e3129 = phi_12395_;
            phi_12396_ = _e3129;
            if (_e3129 >= _e3114.z) {
                phi_12396_ = (_e3129 - _e3114.z);
            }
            let _e3134 = phi_12396_;
            let _e3135 = (_e3134 + 1i);
            let _e3137 = select(_e3135, 0i, (_e3135 == _e3114.z));
            let _e3141 = min((_e3124 + 1i), (_e3114.w - 1i));
            let _e3142 = max(_e3124, 0i);
            let _e3143 = _e3114.xy;
            let _e3146 = textureLoad(global_5, (_e3143 + vec2<i32>(_e3134, _e3142)), 0i);
            let _e3150 = textureLoad(global_5, (_e3143 + vec2<i32>(_e3137, _e3142)), 0i);
            let _e3154 = textureLoad(global_5, (_e3143 + vec2<i32>(_e3134, _e3141)), 0i);
            let _e3158 = textureLoad(global_5, (_e3143 + vec2<i32>(_e3137, _e3141)), 0i);
            let _e3161 = vec3(_e3120.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3169 = local_7[(_e3112 + 1i)];
            let _e3173 = ((_e3109 * vec2<f32>(_e3169.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3174 = floor(_e3173);
            let _e3175 = (_e3173 - _e3174);
            let _e3177 = i32(_e3174.x);
            let _e3179 = i32(_e3174.y);
            phi_12402_ = _e3177;
            if (_e3177 < 0i) {
                phi_12402_ = (_e3177 + _e3169.z);
            }
            let _e3184 = phi_12402_;
            phi_12403_ = _e3184;
            if (_e3184 >= _e3169.z) {
                phi_12403_ = (_e3184 - _e3169.z);
            }
            let _e3189 = phi_12403_;
            let _e3190 = (_e3189 + 1i);
            let _e3192 = select(_e3190, 0i, (_e3190 == _e3169.z));
            let _e3196 = min((_e3179 + 1i), (_e3169.w - 1i));
            let _e3197 = max(_e3179, 0i);
            let _e3198 = _e3169.xy;
            let _e3201 = textureLoad(global_5, (_e3198 + vec2<i32>(_e3189, _e3197)), 0i);
            let _e3205 = textureLoad(global_5, (_e3198 + vec2<i32>(_e3192, _e3197)), 0i);
            let _e3209 = textureLoad(global_5, (_e3198 + vec2<i32>(_e3189, _e3196)), 0i);
            let _e3213 = textureLoad(global_5, (_e3198 + vec2<i32>(_e3192, _e3196)), 0i);
            let _e3216 = vec3(_e3175.x);
            phi_12446_ = (max(_e3085, vec3<f32>(0f, 0f, 0f)) * _e3089);
            phi_12434_ = _e3038.xy;
            phi_12410_ = (mix(mix(mix(_e3146.xyz, _e3150.xyz, _e3161), mix(_e3154.xyz, _e3158.xyz, _e3161), vec3(_e3120.y)), mix(mix(_e3201.xyz, _e3205.xyz, _e3216), mix(_e3209.xyz, _e3213.xyz, _e3216), vec3(_e3175.y)), vec3((_e3110 - f32(_e3112)))) * _e3089);
        } else {
            let _e3228 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2937) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3241 = global.member_9;
            let _e3242 = _e3241.xyz;
            let _e3244 = global.member_8;
            let _e3245 = _e3244.xyz;
            let _e3253 = global.member_8[3u];
            let _e3254 = (mix(_e3242, _e3245, vec3(((_e1245.y * 0.5f) + 0.5f))) * _e3253);
            phi_12446_ = _e3254;
            phi_12434_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3228.x * _e3228.x), exp2((-9.28f * _e2974))) * _e3228.x) + _e3228.y)) + _e3228.zw);
            phi_12410_ = mix((mix(_e3242, _e3245, vec3(((reflect(-(_e1255), _e2960).y * 0.5f) + 0.5f))) * _e3253), _e3254, vec3(_e2937));
        }
        let _e3266 = phi_12446_;
        let _e3268 = phi_12434_;
        let _e3270 = phi_12410_;
        phi_3995_ = _e2024;
        if _e2024 {
            let _e3273 = global.member_33[2u];
            phi_3995_ = (_e3273 > 0.5f);
        }
        let _e3276 = phi_3995_;
        phi_12455_ = _e3270;
        if _e3276 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3279 = global.member_31;
                    let _e3280 = _e3279.xyz;
                    let _e3283 = global.member_33[0u];
                    let _e3288 = global.member_31[3u];
                    let _e3297 = global.member_32[1u];
                    let _e3303 = global.member_32[0u];
                    let _e3306 = (((_e3303 * (1f - smoothstep((_e3283 * 0.5f), _e3283, abs((dot(_e3280, _e1253) - _e3288))))) * smoothstep(0.5f, 0.9f, dot(_e1260, _e3280))) * (1f - smoothstep((_e3297 * 0.5f), _e3297, _e2937)));
                    if (_e3306 <= 0f) {
                        phi_12431_ = _e3270;
                        break;
                    }
                    let _e3313 = global.member_32[3u];
                    let _e3315 = (_e1253 + ((_e1245 - (_e3280 * dot(_e1245, _e3280))) * _e3313));
                    let _e3317 = global.member_30;
                    let _e3322 = (_e3317 * vec4<f32>(_e3315.x, _e3315.y, _e3315.z, 1f));
                    let _e3334 = global.member_32[2u];
                    phi_12430_ = 0f;
                    phi_12429_ = vec3<f32>(0f, 0f, 0f);
                    phi_12428_ = 0i;
                    loop {
                        let _e3337 = phi_12430_;
                        let _e3339 = phi_12429_;
                        let _e3341 = phi_12428_;
                        local_55 = _e3339;
                        local_56 = _e3337;
                        if (_e3341 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3343 = f32(_e3341);
                            let _e3348 = (_e3343 * 2.3999631f);
                            let _e3352 = global.member_33[1u];
                            let _e3357 = ((((vec2<f32>(_e3322.x, -(_e3322.y)) / vec2(_e3322.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3348) * _e3352), sin(_e3348)) * (sqrt(((_e3343 + 0.5f) * 0.083333336f)) * (_e3334 * _e2937))));
                            let _e3359 = min(_e3357, (vec2<f32>(1f, 1f) - _e3357));
                            let _e3363 = smoothstep(0f, 0.04f, min(_e3359.x, _e3359.y));
                            let _e3365 = textureSampleLevel(global_23, global_6, clamp(_e3357, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3366 = _e3365.xyz;
                            phi_12430_ = (_e3337 + (_e3365.w * _e3363));
                            phi_12429_ = (_e3339 + ((_e3366 / (vec3<f32>(1f, 1f, 1f) - min(_e3366, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3363));
                            phi_12428_ = (_e3341 + 1i);
                        }
                    }
                    let _e3377 = local_55;
                    let _e3380 = local_56;
                    phi_12431_ = mix(_e3270, ((_e3377 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3270 * (1f - (_e3380 * 0.083333336f)))), vec3(_e3306));
                    break;
                }
            }
            let _e3388 = phi_12431_;
            phi_12455_ = _e3388;
        }
        let _e3390 = phi_12455_;
        let _e3395 = ((_e2942 * _e3268.x) + vec3(_e3268.y));
        let _e3402 = (_e3029 + (((((vec3<f32>(1f, 1f, 1f) - _e3395) * _e2940) * _e3266) + (_e3395 * _e3390)) * _e2110));
        let _e3405 = global.member_13[3u];
        phi_12665_ = _e3402;
        if (_e3405 > 0.5f) {
            let _e3408 = global.member_11;
            let _e3413 = global.member_11[3u];
            let _e3415 = global_3;
            let _e3416 = _e3415.xy;
            let _e3418 = global.member_12;
            let _e3423 = global.member_13;
            let _e3426 = clamp(floor((_e3416 * _e3418.xy)), vec2<f32>(0f, 0f), (_e3423.xy - vec2<f32>(1f, 1f)));
            let _e3431 = global.member_12[2u];
            let _e3435 = global.member_12[3u];
            let _e3440 = global.member_13[2u];
            let _e3445 = global.member_13[1u];
            let _e3451 = global.member_13[0u];
            let _e3455 = u32(((((clamp(floor(((log2(max((dot(_e3408.xyz, _e1253) + _e3413), 0.000001f)) * _e3431) + _e3435)), 0f, (_e3440 - 1f)) * _e3445) + _e3426.y) * _e3451) + _e3426.x));
            let _e3462 = global_21.member[(_e3455 >> bitcast<u32>(2i))][(_e3455 & 3u)];
            let _e3463 = (_e3462 & 65535u);
            phi_12610_ = _e3402;
            phi_12491_ = _e3463;
            loop {
                let _e3467 = phi_12610_;
                let _e3469 = phi_12491_;
                local_75 = _e3467;
                if (_e3469 < (_e3463 + (_e3462 >> bitcast<u32>(16i)))) {
                    let _e3472 = (_e3469 / 3u);
                    let _e3479 = global_22.member[(_e3472 >> bitcast<u32>(2i))][(_e3472 & 3u)];
                    let _e3485 = ((_e3479 >> bitcast<u32>(((_e3469 - (_e3472 * 3u)) * 10u))) & 1023u);
                    let _e3488 = global_17.member[_e3485];
                    let _e3490 = (_e3488.xyz - _e1253);
                    let _e3491 = dot(_e3490, _e3490);
                    let _e3493 = (_e3491 * _e3488.w);
                    let _e3496 = clamp((1f - (_e3493 * _e3493)), 0f, 1f);
                    let _e3499 = (_e3490 * inverseSqrt(max(_e3491, 0.00000001f)));
                    let _e3502 = global_19.member[_e3485];
                    let _e3505 = global_20.member[_e3485];
                    let _e3513 = clamp(((dot(-(_e3499), _e3505.xyz) * _e3502.w) + _e3505.w), 0f, 1f);
                    let _e3520 = (_e3502.xyz * ((((_e3496 * _e3496) * _e3513) * _e3513) / max(_e3491, 0.0001f)));
                    phi_12608_ = _e3520;
                    if _e1263 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3524 = global.member_21[2u];
                                let _e3525 = u32(_e3524);
                                if (_e3485 < _e3525) {
                                    let _e3529 = global.member_26[_e3485];
                                    let _e3532 = global.member_15[_e3485];
                                    let _e3541 = (_e3529.z * max((_e3532 * vec4<f32>(_e1253.x, _e1253.y, _e1253.z, 1f)).w, 0f));
                                    let _e3544 = global.member_25[0u];
                                    let _e3550 = global.member_25[1u];
                                    let _e3553 = ((_e1253 + (_e1260 * (_e3541 * _e3544))) + (_e3499 * (_e3541 * _e3550)));
                                    let _e3558 = (_e3532 * vec4<f32>(_e3553.x, _e3553.y, _e3553.z, 1f));
                                    if (_e3558.w <= 0f) {
                                        phi_12528_ = 1f;
                                        break;
                                    }
                                    let _e3563 = (_e3558.xyz / vec3(_e3558.w));
                                    let _e3565 = (_e3563.x < 0f);
                                    phi_9793_ = _e3565;
                                    if !(_e3565) {
                                        phi_9793_ = (_e3563.x > 1f);
                                    }
                                    let _e3569 = phi_9793_;
                                    phi_9800_ = _e3569;
                                    if !(_e3569) {
                                        phi_9800_ = (_e3563.y < 0f);
                                    }
                                    let _e3574 = phi_9800_;
                                    phi_9807_ = _e3574;
                                    if !(_e3574) {
                                        phi_9807_ = (_e3563.y > 1f);
                                    }
                                    let _e3579 = phi_9807_;
                                    phi_9814_ = _e3579;
                                    if !(_e3579) {
                                        phi_9814_ = (_e3563.z > 1f);
                                    }
                                    let _e3584 = phi_9814_;
                                    if _e3584 {
                                        phi_12528_ = 1f;
                                        break;
                                    }
                                    let _e3587 = _e3529.xy;
                                    let _e3589 = global.member_23;
                                    let _e3590 = _e3589.zw;
                                    let _e3593 = global.member_25[3u];
                                    let _e3595 = (_e3587 + (_e3563.xy * _e3590));
                                    let _e3597 = global.member_22;
                                    let _e3598 = _e3597.xy;
                                    let _e3599 = (_e3598 * 0.5f);
                                    let _e3600 = (_e3587 + _e3599);
                                    let _e3602 = ((_e3587 + _e3590) - _e3599);
                                    let _e3607 = vec4<f32>(_e3600.x, _e3600.y, _e3602.x, _e3602.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3611 = global.member_25[2u];
                                            let _e3612 = i32(_e3611);
                                            if (_e3612 > 0i) {
                                                let _e3617 = global.member_10[3u];
                                                let _e3625 = (fract((52.982918f * fract(dot((_e3416 + vec2((5.588238f * _e3617))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12527_ = vec2<f32>(cos(_e3625), sin(_e3625));
                                                phi_12525_ = 0f;
                                                phi_12524_ = 0f;
                                                phi_12523_ = 0i;
                                                loop {
                                                    let _e3632 = phi_12527_;
                                                    let _e3634 = phi_12525_;
                                                    let _e3636 = phi_12524_;
                                                    let _e3638 = phi_12523_;
                                                    local_57 = _e3636;
                                                    local_58 = _e3634;
                                                    if (_e3638 < _e3612) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3642 = ((f32(_e3638) + 0.5f) * (1f / f32(_e3612)));
                                                        let _e3646 = (1f - (0.5f * _e3642));
                                                        let _e3651 = clamp((_e3595 + ((_e3632 * sqrt(_e3642)) * (_e3598 * _e3593))), _e3607.xy, _e3607.zw);
                                                        let _e3656 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3651.x, _e3651.y, _e3563.z).xy, _e3563.z);
                                                        phi_12527_ = vec2<f32>(((_e3632.x * -0.7373688f) - (_e3632.y * 0.6754903f)), ((_e3632.x * 0.6754903f) + (_e3632.y * -0.7373688f)));
                                                        phi_12525_ = (_e3634 + _e3646);
                                                        phi_12524_ = (_e3636 + (_e3646 * _e3656));
                                                        phi_12523_ = (_e3638 + 1i);
                                                    }
                                                }
                                                let _e3671 = local_57;
                                                let _e3673 = local_58;
                                                phi_12526_ = (_e3671 / _e3673);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3678 = global.member_22[2u];
                                                    let _e3679 = i32(_e3678);
                                                    if (_e3679 <= 0i) {
                                                        let _e3683 = clamp(_e3595, _e3607.xy, _e3607.zw);
                                                        let _e3688 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3683.x, _e3683.y, _e3563.z).xy, _e3563.z);
                                                        phi_12522_ = _e3688;
                                                        break;
                                                    }
                                                    let _e3690 = ((_e3595 / _e3598) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3691 = floor(_e3690);
                                                    let _e3692 = (_e3690 - _e3691);
                                                    let _e3694 = (_e3679 == 1i);
                                                    if _e3694 {
                                                        let _e3695 = (_e3692 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3695);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3695);
                                                        let _e3701 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3692) / _e3701) - vec2<f32>(1f, 1f));
                                                        let _e3705 = local_2[1i];
                                                        local_3[1i] = ((_e3692 / _e3705) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3709 = (_e3692 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3709);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3709);
                                                        let _e3717 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3692 * 2f)) / _e3717) - vec2<f32>(2f, 2f));
                                                        let _e3722 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3692) / _e3722);
                                                        let _e3725 = local_2[2i];
                                                        local_3[2i] = ((_e3692 / _e3725) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3730 = select(3i, 2i, _e3694);
                                                    phi_12515_ = 0f;
                                                    phi_12512_ = 0i;
                                                    loop {
                                                        let _e3732 = phi_12515_;
                                                        let _e3734 = phi_12512_;
                                                        local_59 = _e3732;
                                                        if (_e3734 < _e3730) {
                                                            phi_12521_ = _e3732;
                                                            phi_12518_ = 0i;
                                                            loop {
                                                                let _e3737 = phi_12521_;
                                                                let _e3739 = phi_12518_;
                                                                local_73 = _e3737;
                                                                if (_e3739 < _e3730) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3743 = local_3[_e3739][0u];
                                                                    let _e3746 = local_3[_e3734][1u];
                                                                    let _e3752 = clamp((_e3598 * ((_e3691 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3743, _e3746))), _e3607.xy, _e3607.zw);
                                                                    let _e3755 = local_2[_e3739][0u];
                                                                    let _e3758 = local_2[_e3734][1u];
                                                                    let _e3764 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3752.x, _e3752.y, _e3563.z).xy, _e3563.z);
                                                                    phi_12521_ = (_e3737 + ((_e3755 * _e3758) * _e3764));
                                                                    phi_12518_ = (_e3739 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4443 = local_73;
                                                            phi_12515_ = _e4443;
                                                            phi_12512_ = (_e3734 + 1i);
                                                        }
                                                    }
                                                    let _e3770 = local_59;
                                                    phi_12522_ = (_e3770 * select(0.0069444445f, 0.0625f, _e3694));
                                                    break;
                                                }
                                            }
                                            let _e3773 = phi_12522_;
                                            phi_12526_ = _e3773;
                                            break;
                                        }
                                    }
                                    let _e3775 = phi_12526_;
                                    phi_12528_ = _e3775;
                                    break;
                                }
                                let _e3776 = (_e3485 - _e3525);
                                let _e3779 = global.member_21[3u];
                                if (_e3776 >= u32(_e3779)) {
                                    phi_12528_ = 1f;
                                    break;
                                }
                                let _e3784 = global.member_27[_e3776];
                                let _e3787 = global.member_28[_e3776];
                                let _e3789 = _e3784.xyz;
                                let _e3792 = (_e3784.w * length((_e1253 - _e3789)));
                                let _e3795 = global.member_25[0u];
                                let _e3801 = global.member_25[1u];
                                let _e3805 = (((_e1253 + (_e1260 * (_e3792 * _e3795))) + (_e3499 * (_e3792 * _e3801))) - _e3789);
                                let _e3806 = abs(_e3805);
                                let _e3809 = (_e3806.x >= _e3806.y);
                                phi_9886_ = _e3809;
                                if _e3809 {
                                    phi_9886_ = (_e3806.x >= _e3806.z);
                                }
                                let _e3813 = phi_9886_;
                                if _e3813 {
                                    phi_12494_ = select(1i, 0i, (_e3805.x > 0f));
                                    phi_12492_ = _e3806.x;
                                } else {
                                    let _e3818 = (_e3806.y >= _e3806.z);
                                    if _e3818 {
                                        phi_12495_ = select(3i, 2i, (_e3805.y > 0f));
                                    } else {
                                        phi_12495_ = select(5i, 4i, (_e3805.z > 0f));
                                    }
                                    let _e3826 = phi_12495_;
                                    phi_12494_ = _e3826;
                                    phi_12492_ = select(_e3806.z, _e3806.y, _e3818);
                                }
                                let _e3829 = phi_12494_;
                                let _e3831 = phi_12492_;
                                if (_e3831 <= 0f) {
                                    phi_12528_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3834 = local_4[_e3829];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3837 = local_5[_e3829];
                                let _e3842 = global.member_24[2u];
                                let _e3845 = (vec2<f32>(dot(_e3805, _e3834), dot(_e3805, _e3837)) / vec2((_e3831 * _e3842)));
                                let _e3849 = (_e3787.z + (_e3787.w / _e3831));
                                if (_e3849 > 1f) {
                                    phi_12528_ = 1f;
                                    break;
                                }
                                let _e3864 = global.member_24;
                                let _e3865 = _e3864.xy;
                                let _e3867 = (_e3787.xy + (vec2<f32>(f32((_e3829 - (i32(floor((f32(_e3829) / f32(3i)))) * 3i))), f32((_e3829 / 3i))) * _e3865));
                                let _e3877 = global.member_25[3u];
                                let _e3879 = (_e3867 + (vec2<f32>((0.5f + (0.5f * _e3845.x)), (0.5f - (0.5f * _e3845.y))) * _e3865));
                                let _e3881 = global.member_22;
                                let _e3882 = _e3881.xy;
                                let _e3883 = (_e3882 * 0.5f);
                                let _e3884 = (_e3867 + _e3883);
                                let _e3886 = ((_e3867 + _e3865) - _e3883);
                                let _e3891 = vec4<f32>(_e3884.x, _e3884.y, _e3886.x, _e3886.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3895 = global.member_25[2u];
                                        let _e3896 = i32(_e3895);
                                        if (_e3896 > 0i) {
                                            let _e3901 = global.member_10[3u];
                                            let _e3909 = (fract((52.982918f * fract(dot((_e3416 + vec2((5.588238f * _e3901))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12511_ = vec2<f32>(cos(_e3909), sin(_e3909));
                                            phi_12509_ = 0f;
                                            phi_12508_ = 0f;
                                            phi_12507_ = 0i;
                                            loop {
                                                let _e3916 = phi_12511_;
                                                let _e3918 = phi_12509_;
                                                let _e3920 = phi_12508_;
                                                let _e3922 = phi_12507_;
                                                local_60 = _e3920;
                                                local_61 = _e3918;
                                                if (_e3922 < _e3896) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3926 = ((f32(_e3922) + 0.5f) * (1f / f32(_e3896)));
                                                    let _e3930 = (1f - (0.5f * _e3926));
                                                    let _e3935 = clamp((_e3879 + ((_e3916 * sqrt(_e3926)) * (_e3882 * _e3877))), _e3891.xy, _e3891.zw);
                                                    let _e3940 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3935.x, _e3935.y, _e3849).xy, _e3849);
                                                    phi_12511_ = vec2<f32>(((_e3916.x * -0.7373688f) - (_e3916.y * 0.6754903f)), ((_e3916.x * 0.6754903f) + (_e3916.y * -0.7373688f)));
                                                    phi_12509_ = (_e3918 + _e3930);
                                                    phi_12508_ = (_e3920 + (_e3930 * _e3940));
                                                    phi_12507_ = (_e3922 + 1i);
                                                }
                                            }
                                            let _e3955 = local_60;
                                            let _e3957 = local_61;
                                            phi_12510_ = (_e3955 / _e3957);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3962 = global.member_22[2u];
                                                let _e3963 = i32(_e3962);
                                                if (_e3963 <= 0i) {
                                                    let _e3967 = clamp(_e3879, _e3891.xy, _e3891.zw);
                                                    let _e3972 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3967.x, _e3967.y, _e3849).xy, _e3849);
                                                    phi_12506_ = _e3972;
                                                    break;
                                                }
                                                let _e3974 = ((_e3879 / _e3882) + vec2<f32>(0.5f, 0.5f));
                                                let _e3975 = floor(_e3974);
                                                let _e3976 = (_e3974 - _e3975);
                                                let _e3978 = (_e3963 == 1i);
                                                if _e3978 {
                                                    let _e3979 = (_e3976 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3979);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3979);
                                                    let _e3985 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3976) / _e3985) - vec2<f32>(1f, 1f));
                                                    let _e3989 = local[1i];
                                                    local_1[1i] = ((_e3976 / _e3989) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3993 = (_e3976 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3993);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3993);
                                                    let _e4001 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3976 * 2f)) / _e4001) - vec2<f32>(2f, 2f));
                                                    let _e4006 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3976) / _e4006);
                                                    let _e4009 = local[2i];
                                                    local_1[2i] = ((_e3976 / _e4009) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4014 = select(3i, 2i, _e3978);
                                                phi_12499_ = 0f;
                                                phi_12496_ = 0i;
                                                loop {
                                                    let _e4016 = phi_12499_;
                                                    let _e4018 = phi_12496_;
                                                    local_62 = _e4016;
                                                    if (_e4018 < _e4014) {
                                                        phi_12505_ = _e4016;
                                                        phi_12502_ = 0i;
                                                        loop {
                                                            let _e4021 = phi_12505_;
                                                            let _e4023 = phi_12502_;
                                                            local_74 = _e4021;
                                                            if (_e4023 < _e4014) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4027 = local_1[_e4023][0u];
                                                                let _e4030 = local_1[_e4018][1u];
                                                                let _e4036 = clamp((_e3882 * ((_e3975 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4027, _e4030))), _e3891.xy, _e3891.zw);
                                                                let _e4039 = local[_e4023][0u];
                                                                let _e4042 = local[_e4018][1u];
                                                                let _e4048 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4036.x, _e4036.y, _e3849).xy, _e3849);
                                                                phi_12505_ = (_e4021 + ((_e4039 * _e4042) * _e4048));
                                                                phi_12502_ = (_e4023 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4462 = local_74;
                                                        phi_12499_ = _e4462;
                                                        phi_12496_ = (_e4018 + 1i);
                                                    }
                                                }
                                                let _e4054 = local_62;
                                                phi_12506_ = (_e4054 * select(0.0069444445f, 0.0625f, _e3978));
                                                break;
                                            }
                                        }
                                        let _e4057 = phi_12506_;
                                        phi_12510_ = _e4057;
                                        break;
                                    }
                                }
                                let _e4059 = phi_12510_;
                                phi_12528_ = _e4059;
                                break;
                            }
                        }
                        let _e4061 = phi_12528_;
                        phi_12608_ = (_e3520 * _e4061);
                    }
                    let _e4064 = phi_12608_;
                    let _e4066 = normalize((_e3499 + _e1255));
                    let _e4068 = clamp(dot(_e1245, _e3499), 0f, 1f);
                    let _e4070 = clamp(dot(_e1245, _e4066), 0f, 1f);
                    let _e4076 = (_e2942 + (_e2979 * pow((1f - clamp(dot(_e1255, _e4066), 0f, 1f)), 5f)));
                    let _e4079 = (((_e4070 * _e4070) * _e2984) + 1f);
                    local_72 = (_e3467 + (((((vec3<f32>(1f, 1f, 1f) - _e4076) * _e2940) + ((_e4076 * ((_e2982 / ((3.1415927f * _e4079) * _e4079)) * (0.5f / max(((_e4068 * _e2994) + (_e2974 * sqrt((((_e4068 * _e4068) * _e2991) + _e2982)))), 0.00001f)))) * 3.1415927f)) * _e4068) * _e4064));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4429 = local_72;
                    phi_12610_ = _e4429;
                    phi_12491_ = (_e3469 + bitcast<u32>(1i));
                }
            }
            let _e4473 = local_75;
            phi_12665_ = _e4473;
        }
        let _e4104 = phi_12665_;
        phi_12662_ = _e4104;
    }
    let _e4106 = phi_12662_;
    let _e4109 = global_9.member_1[1u];
    let _e4113 = global_9.member_5;
    let _e4115 = textureSample(global_30, global_6, _e273);
    let _e4118 = global_28;
    let _e4124 = -(length(_e1254));
    let _e4127 = global.member_7[3u];
    let _e4133 = global.member_9[3u];
    phi_12711_ = (1f - exp((_e4124 * _e4127)));
    if (_e4133 != 0f) {
        let _e4137 = (_e4133 * (_e1253 - _e1252).y);
        if (abs(_e4137) < 0.0001f) {
            phi_12708_ = (1f - (0.5f * _e4137));
        } else {
            phi_12708_ = ((1f - exp(min(-(_e4137), 60f))) / _e4137);
        }
        let _e4148 = phi_12708_;
        let _e4152 = global.member_6[1u];
        let _e4155 = global.member_6[3u];
        phi_12711_ = (1f - exp(((_e4124 * (_e4127 * exp(min((-(_e4133) * (_e4152 - _e4155)), 30f)))) * _e4148)));
    }
    let _e4166 = phi_12711_;
    let _e4168 = global.member_7;
    let _e4171 = mix((mix(_e4106, _e2016, vec3(_e4109)) + ((_e4113.xyz * _e4115.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4118.yzw))), _e4168.xyz, vec3(_e4166));
    let _e4174 = global.member_33[3u];
    phi_12712_ = _e4171;
    if (_e4174 > 0.5f) {
        phi_12712_ = (_e4171 / (vec3<f32>(1f, 1f, 1f) + _e4171));
    }
    let _e4179 = phi_12712_;
    global_31 = vec4<f32>(_e4179.x, _e4179.y, _e4179.z, _e450);
    let _e4184 = global_33;
    let _e4185 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4185.w <= 0f) {
                phi_12836_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12836_ = (((_e4185.xy / vec2(_e4185.w)) - (_e4184.xy / vec2(_e4184.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4199 = phi_12836_;
    global_32 = _e4199;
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

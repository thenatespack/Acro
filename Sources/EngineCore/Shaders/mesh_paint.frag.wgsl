// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 2e8e577ee88f3c7d
// glsl-fnv1a64: a46ad71f169736b6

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
    var phi_10797_: vec2<f32>;
    var phi_10798_: vec2<f32>;
    var phi_10799_: vec2<f32>;
    var phi_10800_: vec2<f32>;
    var phi_10801_: vec2<f32>;
    var phi_10802_: vec2<f32>;
    var phi_10803_: vec2<f32>;
    var phi_10804_: vec2<f32>;
    var phi_10805_: vec2<f32>;
    var phi_10806_: vec4<f32>;
    var phi_10807_: vec4<f32>;
    var phi_10808_: vec4<f32>;
    var phi_10979_: vec4<f32>;
    var phi_10957_: vec2<f32>;
    var phi_10930_: vec4<f32>;
    var phi_10910_: vec2<f32>;
    var phi_10885_: vec4<f32>;
    var phi_10866_: vec2<f32>;
    var phi_10847_: vec3<f32>;
    var phi_10827_: vec3<f32>;
    var phi_10809_: vec4<f32>;
    var phi_10812_: vec3<f32>;
    var phi_10810_: f32;
    var local_22: vec3<f32>;
    var phi_11696_: vec2<f32>;
    var phi_11631_: f32;
    var phi_11122_: vec3<f32>;
    var phi_10815_: vec3<f32>;
    var phi_10842_: vec3<f32>;
    var phi_11523_: vec4<f32>;
    var phi_10824_: vec3<f32>;
    var phi_10816_: vec3<f32>;
    var phi_10897_: vec2<f32>;
    var phi_10898_: vec3<f32>;
    var phi_10948_: vec3<f32>;
    var phi_10941_: vec2<f32>;
    var phi_10942_: vec3<f32>;
    var phi_10997_: vec3<f32>;
    var phi_10990_: vec2<f32>;
    var phi_10991_: vec3<f32>;
    var phi_10998_: vec3<f32>;
    var phi_10818_: vec2<f32>;
    var phi_10819_: vec3<f32>;
    var phi_11004_: vec3<f32>;
    var phi_11003_: vec3<f32>;
    var phi_11002_: vec3<f32>;
    var phi_10999_: f32;
    var phi_3271_: bool;
    var phi_11773_: vec3<f32>;
    var phi_11005_: i32;
    var phi_5764_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11007_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_5954_: bool;
    var phi_5961_: bool;
    var phi_5968_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11024_: vec2<f32>;
    var phi_11022_: f32;
    var phi_11021_: f32;
    var phi_11020_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11012_: f32;
    var phi_11009_: i32;
    var phi_11018_: f32;
    var phi_11015_: i32;
    var local_33: f32;
    var phi_11019_: f32;
    var phi_11023_: f32;
    var phi_11025_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11036_: f32;
    var phi_6433_: bool;
    var phi_6440_: bool;
    var phi_6447_: bool;
    var local_38: f32;
    var phi_11054_: vec2<f32>;
    var phi_11052_: f32;
    var phi_11051_: f32;
    var phi_11050_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11042_: f32;
    var phi_11039_: i32;
    var phi_11048_: f32;
    var phi_11045_: i32;
    var local_41: f32;
    var phi_11049_: f32;
    var phi_11053_: f32;
    var phi_11055_: f32;
    var phi_11081_: f32;
    var phi_11078_: vec3<f32>;
    var phi_11080_: f32;
    var phi_11077_: vec3<f32>;
    var phi_11083_: vec3<f32>;
    var phi_11082_: f32;
    var phi_11826_: f32;
    var phi_11754_: vec3<f32>;
    var phi_11381_: vec4<f32>;
    var phi_11467_: vec4<f32>;
    var phi_11468_: vec4<f32>;
    var phi_11469_: vec4<f32>;
    var phi_11470_: f32;
    var phi_11495_: vec4<f32>;
    var phi_11507_: vec4<f32>;
    var phi_11508_: vec4<f32>;
    var phi_11509_: vec4<f32>;
    var phi_11568_: f32;
    var phi_11928_: f32;
    var phi_12107_: vec3<f32>;
    var phi_12106_: i32;
    var local_42: vec3<f32>;
    var phi_12108_: vec3<f32>;
    var phi_12118_: vec3<f32>;
    var phi_12115_: u32;
    var phi_7356_: bool;
    var phi_7363_: bool;
    var phi_7370_: bool;
    var phi_7377_: bool;
    var phi_12203_: vec2<f32>;
    var phi_12201_: f32;
    var phi_12200_: f32;
    var phi_12199_: i32;
    var local_43: f32;
    var local_44: f32;
    var phi_12191_: f32;
    var phi_12188_: i32;
    var phi_12197_: f32;
    var phi_12194_: i32;
    var local_45: f32;
    var phi_12198_: f32;
    var phi_12202_: f32;
    var phi_7449_: bool;
    var phi_12171_: i32;
    var phi_12170_: i32;
    var phi_12168_: f32;
    var phi_12187_: vec2<f32>;
    var phi_12185_: f32;
    var phi_12184_: f32;
    var phi_12183_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_12175_: f32;
    var phi_12172_: i32;
    var phi_12181_: f32;
    var phi_12178_: i32;
    var local_48: f32;
    var phi_12182_: f32;
    var phi_12186_: f32;
    var phi_12204_: f32;
    var phi_12270_: vec3<f32>;
    var phi_12117_: vec3<f32>;
    var phi_11598_: vec4<f32>;
    var phi_11612_: vec4<f32>;
    var phi_11613_: vec4<f32>;
    var phi_11614_: vec4<f32>;
    var phi_11763_: f32;
    var phi_11745_: f32;
    var phi_11811_: vec3<f32>;
    var phi_11810_: vec3<f32>;
    var phi_11815_: f32;
    var phi_11814_: f32;
    var phi_11942_: vec3<f32>;
    var phi_11846_: vec3<f32>;
    var phi_11845_: i32;
    var local_49: vec3<f32>;
    var phi_11849_: i32;
    var phi_11850_: i32;
    var phi_11856_: i32;
    var phi_11857_: i32;
    var phi_11900_: vec3<f32>;
    var phi_11888_: vec2<f32>;
    var phi_11864_: vec3<f32>;
    var phi_3791_: bool;
    var phi_11884_: f32;
    var phi_11883_: vec3<f32>;
    var phi_11882_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_11885_: vec3<f32>;
    var phi_11909_: vec3<f32>;
    var phi_12064_: vec3<f32>;
    var phi_11945_: u32;
    var phi_9391_: bool;
    var phi_9398_: bool;
    var phi_9405_: bool;
    var phi_9412_: bool;
    var phi_11981_: vec2<f32>;
    var phi_11979_: f32;
    var phi_11978_: f32;
    var phi_11977_: i32;
    var local_52: f32;
    var local_53: f32;
    var phi_11969_: f32;
    var phi_11966_: i32;
    var phi_11975_: f32;
    var phi_11972_: i32;
    var local_54: f32;
    var phi_11976_: f32;
    var phi_11980_: f32;
    var phi_9484_: bool;
    var phi_11949_: i32;
    var phi_11948_: i32;
    var phi_11946_: f32;
    var phi_11965_: vec2<f32>;
    var phi_11963_: f32;
    var phi_11962_: f32;
    var phi_11961_: i32;
    var local_55: f32;
    var local_56: f32;
    var phi_11953_: f32;
    var phi_11950_: i32;
    var phi_11959_: f32;
    var phi_11956_: i32;
    var local_57: f32;
    var phi_11960_: f32;
    var phi_11964_: f32;
    var phi_11982_: f32;
    var phi_12062_: vec3<f32>;
    var phi_12119_: vec3<f32>;
    var phi_12116_: vec3<f32>;
    var phi_12162_: f32;
    var phi_12165_: f32;
    var phi_12166_: vec3<f32>;
    var phi_12167_: vec2<f32>;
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
            phi_10797_ = _e294.yz;
        } else {
            phi_10797_ = vec2<f32>(_e294.z, -(_e294.y));
        }
        let _e311 = phi_10797_;
        let _e312 = (_e311 + _e301);
        let _e313 = (_e271 > 1.5f);
        if _e313 {
            phi_10798_ = _e294.zx;
        } else {
            phi_10798_ = _e294.xz;
        }
        let _e317 = phi_10798_;
        let _e318 = (_e317 + _e301);
        if _e304 {
            phi_10799_ = _e294.yx;
        } else {
            phi_10799_ = vec2<f32>(_e294.x, -(_e294.y));
        }
        let _e325 = phi_10799_;
        let _e326 = (_e325 + _e301);
        if _e304 {
            phi_10800_ = _e296.yz;
        } else {
            phi_10800_ = vec2<f32>(_e296.z, -(_e296.y));
        }
        let _e333 = phi_10800_;
        if _e304 {
            phi_10801_ = _e298.yz;
        } else {
            phi_10801_ = vec2<f32>(_e298.z, -(_e298.y));
        }
        let _e340 = phi_10801_;
        let _e345 = vec4<f32>(_e333.x, _e333.y, _e340.x, _e340.y);
        if _e313 {
            phi_10802_ = _e296.zx;
        } else {
            phi_10802_ = _e296.xz;
        }
        let _e349 = phi_10802_;
        if _e313 {
            phi_10803_ = _e298.zx;
        } else {
            phi_10803_ = _e298.xz;
        }
        let _e353 = phi_10803_;
        let _e358 = vec4<f32>(_e349.x, _e349.y, _e353.x, _e353.y);
        if _e304 {
            phi_10804_ = _e296.yx;
        } else {
            phi_10804_ = vec2<f32>(_e296.x, -(_e296.y));
        }
        let _e365 = phi_10804_;
        if _e304 {
            phi_10805_ = _e298.yx;
        } else {
            phi_10805_ = vec2<f32>(_e298.x, -(_e298.y));
        }
        let _e372 = phi_10805_;
        let _e377 = vec4<f32>(_e365.x, _e365.y, _e372.x, _e372.y);
        phi_10806_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e292.x > 0f) {
            let _e382 = textureSampleGrad(global_24, global_5, _e312, _e345.xy, _e345.zw);
            phi_10806_ = (_e382 * _e292.x);
        }
        let _e385 = phi_10806_;
        phi_10807_ = _e385;
        if (_e292.y > 0f) {
            let _e390 = textureSampleGrad(global_24, global_5, _e318, _e358.xy, _e358.zw);
            phi_10807_ = (_e385 + (_e390 * _e292.y));
        }
        let _e394 = phi_10807_;
        phi_10808_ = _e394;
        if (_e292.z > 0f) {
            let _e399 = textureSampleGrad(global_24, global_5, _e326, _e377.xy, _e377.zw);
            phi_10808_ = (_e394 + (_e399 * _e292.z));
        }
        let _e403 = phi_10808_;
        phi_10979_ = _e377;
        phi_10957_ = _e326;
        phi_10930_ = _e358;
        phi_10910_ = _e318;
        phi_10885_ = _e345;
        phi_10866_ = _e312;
        phi_10847_ = _e292;
        phi_10827_ = _e280;
        phi_10809_ = _e403;
    } else {
        let _e404 = textureSample(global_24, global_5, _e264);
        phi_10979_ = vec4<f32>();
        phi_10957_ = vec2<f32>();
        phi_10930_ = vec4<f32>();
        phi_10910_ = vec2<f32>();
        phi_10885_ = vec4<f32>();
        phi_10866_ = vec2<f32>();
        phi_10847_ = vec3<f32>();
        phi_10827_ = vec3<f32>();
        phi_10809_ = _e404;
    }
    let _e406 = phi_10979_;
    let _e408 = phi_10957_;
    let _e410 = phi_10930_;
    let _e412 = phi_10910_;
    let _e414 = phi_10885_;
    let _e416 = phi_10866_;
    let _e418 = phi_10847_;
    let _e420 = phi_10827_;
    let _e422 = phi_10809_;
    let _e423 = global_25;
    let _e424 = _e423.xyz;
    let _e426 = global_8.member;
    let _e429 = _e422.xyz;
    let _e432 = global_25[3u];
    let _e435 = global_8.member[3u];
    let _e439 = global_26;
    let _e441 = (((_e424 * _e426.xyz) * _e429) * _e439.xyz);
    let _e443 = global_26[3u];
    let _e447 = global_8.member_1[0u];
    phi_10812_ = _e441;
    if (_e447 > 0.5f) {
        let _e449 = global_17;
        let _e452 = floor((_e449.xz * vec2<f32>(0.5f, 0.5f)));
        let _e456 = abs((_e452.x + _e452.y));
        phi_10812_ = (_e441 * select(0.75f, 1f, ((_e456 - (floor((_e456 / 2f)) * 2f)) < 0.5f)));
    }
    let _e465 = phi_10812_;
    let _e468 = global_8.member_3[3u];
    phi_11696_ = vec2<f32>(0f, 0f);
    phi_11631_ = 0f;
    phi_11122_ = _e465;
    if (_e468 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e473 = global_8.member_2[3u];
                let _e475 = vec4<f32>(_e473, _e468, 0f, 0f).xyy;
                let _e477 = floor((_e475 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e479 = (_e475 - (_e477 * 65536f));
                let _e481 = floor((_e479 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e483 = (_e479 - (_e481 * 256f));
                let _e495 = (_e477.y - 128f);
                let _e502 = (floor((_e495 * 0.03125f)) * 0.33333334f);
                let _e506 = global_9;
                let _e507 = normalize(_e506);
                let _e508 = global_10;
                let _e509 = _e508.xyz;
                let _e510 = dot(_e507, _e509);
                let _e516 = ((_e510 / max(length((_e509 - (_e507 * _e510))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e483.x, _e481.x, _e477.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_58 = (vec2<f32>(_e483.y, _e481.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e516) < -2f) {
                    phi_10810_ = 0f;
                    break;
                }
                let _e519 = global_11;
                let _e520 = (_e519 * (4f * exp2(((_e495 - (floor((_e495 / 32f)) * 32f)) * 0.33333334f))));
                let _e521 = floor(_e520);
                let _e522 = (_e520 - _e521);
                let _e526 = ((_e522 * _e522) * (vec3<f32>(3f, 3f, 3f) - (_e522 * 2f)));
                let _e528 = bitcast<vec3<u32>>(vec3<i32>(_e521));
                let _e537 = ((((_e528.x * 1597334677u) ^ (_e528.y * 3812015801u)) ^ (_e528.z * 2798796415u)) * 1597334677u);
                let _e546 = bitcast<vec3<u32>>(vec3<i32>((_e521 + vec3<f32>(1f, 0f, 0f))));
                let _e555 = ((((_e546.x * 1597334677u) ^ (_e546.y * 3812015801u)) ^ (_e546.z * 2798796415u)) * 1597334677u);
                let _e566 = bitcast<vec3<u32>>(vec3<i32>((_e521 + vec3<f32>(0f, 1f, 0f))));
                let _e575 = ((((_e566.x * 1597334677u) ^ (_e566.y * 3812015801u)) ^ (_e566.z * 2798796415u)) * 1597334677u);
                let _e584 = bitcast<vec3<u32>>(vec3<i32>((_e521 + vec3<f32>(1f, 1f, 0f))));
                let _e593 = ((((_e584.x * 1597334677u) ^ (_e584.y * 3812015801u)) ^ (_e584.z * 2798796415u)) * 1597334677u);
                let _e605 = bitcast<vec3<u32>>(vec3<i32>((_e521 + vec3<f32>(0f, 0f, 1f))));
                let _e614 = ((((_e605.x * 1597334677u) ^ (_e605.y * 3812015801u)) ^ (_e605.z * 2798796415u)) * 1597334677u);
                let _e623 = bitcast<vec3<u32>>(vec3<i32>((_e521 + vec3<f32>(1f, 0f, 1f))));
                let _e632 = ((((_e623.x * 1597334677u) ^ (_e623.y * 3812015801u)) ^ (_e623.z * 2798796415u)) * 1597334677u);
                let _e642 = bitcast<vec3<u32>>(vec3<i32>((_e521 + vec3<f32>(0f, 1f, 1f))));
                let _e651 = ((((_e642.x * 1597334677u) ^ (_e642.y * 3812015801u)) ^ (_e642.z * 2798796415u)) * 1597334677u);
                let _e660 = bitcast<vec3<u32>>(vec3<i32>((_e521 + vec3<f32>(1f, 1f, 1f))));
                let _e669 = ((((_e660.x * 1597334677u) ^ (_e660.y * 3812015801u)) ^ (_e660.z * 2798796415u)) * 1597334677u);
                let _e682 = ((_e520 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e683 = floor(_e682);
                let _e684 = (_e682 - _e683);
                let _e688 = ((_e684 * _e684) * (vec3<f32>(3f, 3f, 3f) - (_e684 * 2f)));
                let _e690 = bitcast<vec3<u32>>(vec3<i32>(_e683));
                let _e699 = ((((_e690.x * 1597334677u) ^ (_e690.y * 3812015801u)) ^ (_e690.z * 2798796415u)) * 1597334677u);
                let _e708 = bitcast<vec3<u32>>(vec3<i32>((_e683 + vec3<f32>(1f, 0f, 0f))));
                let _e717 = ((((_e708.x * 1597334677u) ^ (_e708.y * 3812015801u)) ^ (_e708.z * 2798796415u)) * 1597334677u);
                let _e728 = bitcast<vec3<u32>>(vec3<i32>((_e683 + vec3<f32>(0f, 1f, 0f))));
                let _e737 = ((((_e728.x * 1597334677u) ^ (_e728.y * 3812015801u)) ^ (_e728.z * 2798796415u)) * 1597334677u);
                let _e746 = bitcast<vec3<u32>>(vec3<i32>((_e683 + vec3<f32>(1f, 1f, 0f))));
                let _e755 = ((((_e746.x * 1597334677u) ^ (_e746.y * 3812015801u)) ^ (_e746.z * 2798796415u)) * 1597334677u);
                let _e767 = bitcast<vec3<u32>>(vec3<i32>((_e683 + vec3<f32>(0f, 0f, 1f))));
                let _e776 = ((((_e767.x * 1597334677u) ^ (_e767.y * 3812015801u)) ^ (_e767.z * 2798796415u)) * 1597334677u);
                let _e785 = bitcast<vec3<u32>>(vec3<i32>((_e683 + vec3<f32>(1f, 0f, 1f))));
                let _e794 = ((((_e785.x * 1597334677u) ^ (_e785.y * 3812015801u)) ^ (_e785.z * 2798796415u)) * 1597334677u);
                let _e804 = bitcast<vec3<u32>>(vec3<i32>((_e683 + vec3<f32>(0f, 1f, 1f))));
                let _e813 = ((((_e804.x * 1597334677u) ^ (_e804.y * 3812015801u)) ^ (_e804.z * 2798796415u)) * 1597334677u);
                let _e822 = bitcast<vec3<u32>>(vec3<i32>((_e683 + vec3<f32>(1f, 1f, 1f))));
                let _e831 = ((((_e822.x * 1597334677u) ^ (_e822.y * 3812015801u)) ^ (_e822.z * 2798796415u)) * 1597334677u);
                let _e844 = mix(0.45f, 0.05f, _e502);
                phi_10810_ = smoothstep(-(_e844), _e844, ((_e516 + -24.45f) + ((((mix(mix(mix((f32(((_e537 ^ (_e537 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e555 ^ (_e555 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e526.x), mix((f32(((_e575 ^ (_e575 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e593 ^ (_e593 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e526.x), _e526.y), mix(mix((f32(((_e614 ^ (_e614 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e632 ^ (_e632 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e526.x), mix((f32(((_e651 ^ (_e651 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e669 ^ (_e669 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e526.x), _e526.y), _e526.z) * 0.65f) + (mix(mix(mix((f32(((_e699 ^ (_e699 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e717 ^ (_e717 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e688.x), mix((f32(((_e737 ^ (_e737 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e755 ^ (_e755 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e688.x), _e688.y), mix(mix((f32(((_e776 ^ (_e776 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e794 ^ (_e794 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e688.x), mix((f32(((_e813 ^ (_e813 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e831 ^ (_e831 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e688.x), _e688.y), _e688.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e502))));
                break;
            }
        }
        let _e853 = phi_10810_;
        let _e855 = local_22;
        let _e4084 = local_58;
        phi_11696_ = _e4084;
        phi_11631_ = _e853;
        phi_11122_ = mix(_e465, ((_e424 * _e855) * mix(vec3<f32>(1f, 1f, 1f), (_e429 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e853));
    }
    let _e863 = phi_11696_;
    let _e865 = phi_11631_;
    let _e867 = phi_11122_;
    let _e868 = global_9;
    let _e869 = normalize(_e868);
    let _e872 = global_8.member_6[3u];
    let _e873 = (_e872 < -0.5f);
    phi_11523_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_10824_ = _e420;
    phi_10816_ = _e869;
    if _e873 {
        let _e874 = textureSample(global_22, global_5, _e250);
        let _e875 = global_10;
        let _e876 = _e875.xyz;
        let _e879 = (_e876 - (_e869 * dot(_e869, _e876)));
        phi_10815_ = _e869;
        if (dot(_e879, _e879) > 0.000000000001f) {
            let _e882 = normalize(_e879);
            let _e885 = global_10[3u];
            phi_10815_ = normalize((((_e882 * ((_e874.x * 2f) - 1f)) + ((cross(_e869, _e882) * select(1f, -1f, (_e885 < 0f))) * ((_e874.y * 2f) - 1f))) + (_e869 * ((_e874.z * 2f) - 1f))));
        }
        let _e905 = phi_10815_;
        phi_10842_ = _e420;
        if _e268 {
            let _e906 = global_12;
            let _e907 = global_13;
            let _e908 = global_14;
            phi_10842_ = normalize((transpose(mat3x3<f32>(_e906, _e907, _e908)) * _e905));
        }
        let _e914 = phi_10842_;
        phi_11523_ = _e874;
        phi_10824_ = _e914;
        phi_10816_ = _e905;
    }
    let _e916 = phi_11523_;
    let _e918 = phi_10824_;
    let _e920 = phi_10816_;
    let _e923 = global_8.member_6[1u];
    let _e924 = (_e923 > 0.5f);
    if (_e924 && _e268) {
        let _e928 = global_8.member_7[1u];
        let _e931 = ((_e928 > 0.5f) && (_e928 < 1.5f));
        let _e933 = sign((_e918 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_10948_ = vec3<f32>(0f, 0f, 0f);
        if (_e418.x > 0f) {
            let _e936 = vec3(_e931);
            let _e937 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e936);
            let _e938 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e936);
            let _e940 = vec3<f32>(_e933.x, 0f, 0f);
            let _e943 = textureSampleGrad(global_15, global_5, _e416, _e414.xy, _e414.zw);
            let _e946 = global_8.member_6[2u];
            if (_e946 > 0.5f) {
                if (_e946 > 1.5f) {
                    phi_10897_ = _e943.xw;
                } else {
                    phi_10897_ = _e943.xy;
                }
                let _e952 = phi_10897_;
                let _e954 = ((_e952 * 2f) - vec2<f32>(1f, 1f));
                phi_10898_ = vec3<f32>(_e954.x, _e954.y, sqrt(clamp((1f - dot(_e954, _e954)), 0f, 1f)));
            } else {
                phi_10898_ = ((_e943.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e966 = phi_10898_;
            let _e969 = global_8.member_4[2u];
            let _e971 = (_e966.xy * _e969);
            let _e976 = vec3<f32>(_e971.x, _e966.y, _e966.z);
            let _e986 = (vec3<f32>(dot(_e918, _e937), dot(_e918, _e938), dot(_e918, _e940)) + vec3<f32>(0f, 0f, 1f));
            let _e987 = (vec3<f32>(_e976.x, _e971.y, _e976.z) * vec3<f32>(-1f, -1f, 1f));
            let _e993 = (((_e986 * dot(_e986, _e987)) / vec3(_e986.z)) - _e987);
            phi_10948_ = ((((_e937 * _e993.x) + (_e938 * _e993.y)) + (_e940 * _e993.z)) * _e418.x);
        }
        let _e1004 = phi_10948_;
        phi_10997_ = _e1004;
        if (_e418.y > 0f) {
            let _e1008 = vec3((_e928 > 1.5f));
            let _e1009 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1008);
            let _e1010 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1008);
            let _e1012 = vec3<f32>(0f, _e933.y, 0f);
            let _e1015 = textureSampleGrad(global_15, global_5, _e412, _e410.xy, _e410.zw);
            let _e1018 = global_8.member_6[2u];
            if (_e1018 > 0.5f) {
                if (_e1018 > 1.5f) {
                    phi_10941_ = _e1015.xw;
                } else {
                    phi_10941_ = _e1015.xy;
                }
                let _e1024 = phi_10941_;
                let _e1026 = ((_e1024 * 2f) - vec2<f32>(1f, 1f));
                phi_10942_ = vec3<f32>(_e1026.x, _e1026.y, sqrt(clamp((1f - dot(_e1026, _e1026)), 0f, 1f)));
            } else {
                phi_10942_ = ((_e1015.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1038 = phi_10942_;
            let _e1041 = global_8.member_4[2u];
            let _e1043 = (_e1038.xy * _e1041);
            let _e1048 = vec3<f32>(_e1043.x, _e1038.y, _e1038.z);
            let _e1058 = (vec3<f32>(dot(_e918, _e1009), dot(_e918, _e1010), dot(_e918, _e1012)) + vec3<f32>(0f, 0f, 1f));
            let _e1059 = (vec3<f32>(_e1048.x, _e1043.y, _e1048.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1065 = (((_e1058 * dot(_e1058, _e1059)) / vec3(_e1058.z)) - _e1059);
            phi_10997_ = (_e1004 + ((((_e1009 * _e1065.x) + (_e1010 * _e1065.y)) + (_e1012 * _e1065.z)) * _e418.y));
        }
        let _e1077 = phi_10997_;
        phi_10998_ = _e1077;
        if (_e418.z > 0f) {
            let _e1080 = vec3(_e931);
            let _e1081 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1080);
            let _e1082 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1080);
            let _e1084 = vec3<f32>(0f, 0f, _e933.z);
            let _e1087 = textureSampleGrad(global_15, global_5, _e408, _e406.xy, _e406.zw);
            let _e1090 = global_8.member_6[2u];
            if (_e1090 > 0.5f) {
                if (_e1090 > 1.5f) {
                    phi_10990_ = _e1087.xw;
                } else {
                    phi_10990_ = _e1087.xy;
                }
                let _e1096 = phi_10990_;
                let _e1098 = ((_e1096 * 2f) - vec2<f32>(1f, 1f));
                phi_10991_ = vec3<f32>(_e1098.x, _e1098.y, sqrt(clamp((1f - dot(_e1098, _e1098)), 0f, 1f)));
            } else {
                phi_10991_ = ((_e1087.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1110 = phi_10991_;
            let _e1113 = global_8.member_4[2u];
            let _e1115 = (_e1110.xy * _e1113);
            let _e1120 = vec3<f32>(_e1115.x, _e1110.y, _e1110.z);
            let _e1130 = (vec3<f32>(dot(_e918, _e1081), dot(_e918, _e1082), dot(_e918, _e1084)) + vec3<f32>(0f, 0f, 1f));
            let _e1131 = (vec3<f32>(_e1120.x, _e1115.y, _e1120.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1137 = (((_e1130 * dot(_e1130, _e1131)) / vec3(_e1130.z)) - _e1131);
            phi_10998_ = (_e1077 + ((((_e1081 * _e1137.x) + (_e1082 * _e1137.y)) + (_e1084 * _e1137.z)) * _e418.z));
        }
        let _e1149 = phi_10998_;
        let _e1150 = global_12;
        let _e1151 = global_13;
        let _e1152 = global_14;
        let _e1155 = cross(_e1150, _e1151);
        phi_11002_ = normalize(((mat3x3<f32>(cross(_e1151, _e1152), cross(_e1152, _e1150), _e1155) * _e1149) * select(1f, -1f, (dot(_e1155, _e1152) < 0f))));
    } else {
        phi_11003_ = _e920;
        if _e924 {
            let _e1163 = global_10;
            let _e1164 = _e1163.xyz;
            let _e1167 = (_e1164 - (_e920 * dot(_e920, _e1164)));
            phi_11004_ = _e920;
            if (dot(_e1167, _e1167) > 0.000000000001f) {
                let _e1170 = normalize(_e1167);
                let _e1173 = global_10[3u];
                let _e1177 = textureSample(global_15, global_5, _e264);
                let _e1180 = global_8.member_6[2u];
                if (_e1180 > 0.5f) {
                    if (_e1180 > 1.5f) {
                        phi_10818_ = _e1177.xw;
                    } else {
                        phi_10818_ = _e1177.xy;
                    }
                    let _e1186 = phi_10818_;
                    let _e1188 = ((_e1186 * 2f) - vec2<f32>(1f, 1f));
                    phi_10819_ = vec3<f32>(_e1188.x, _e1188.y, sqrt(clamp((1f - dot(_e1188, _e1188)), 0f, 1f)));
                } else {
                    phi_10819_ = ((_e1177.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1200 = phi_10819_;
                let _e1203 = global_8.member_4[2u];
                let _e1205 = (_e1200.xy * _e1203);
                phi_11004_ = normalize((((_e1170 * _e1205.x) + ((cross(_e920, _e1170) * select(1f, -1f, (_e1173 < 0f))) * _e1205.y)) + (_e920 * _e1200.z)));
            }
            let _e1216 = phi_11004_;
            phi_11003_ = _e1216;
        }
        let _e1218 = phi_11003_;
        phi_11002_ = _e1218;
    }
    let _e1220 = phi_11002_;
    let _e1223 = global_8.member_5[3u];
    let _e1224 = (_e1223 > 0.5f);
    if _e1224 {
        let _e1227 = global_8.member_1[2u];
        phi_10999_ = clamp(_e1227, 0f, 1f);
    } else {
        phi_10999_ = 0f;
    }
    let _e1230 = phi_10999_;
    phi_3271_ = _e1224;
    if _e1224 {
        let _e1231 = global_27;
        phi_3271_ = !(_e1231);
    }
    let _e1234 = phi_3271_;
    phi_11773_ = _e1220;
    if (_e1234 && (_e1230 <= 0f)) {
        phi_11773_ = -(_e1220);
    }
    let _e1239 = phi_11773_;
    let _e1241 = global.member_4;
    let _e1243 = normalize(_e1241.xyz);
    let _e1245 = global.member_6;
    let _e1246 = _e1245.xyz;
    let _e1247 = global_17;
    let _e1248 = (_e1246 - _e1247);
    let _e1249 = normalize(_e1248);
    let _e1251 = normalize((_e1243 + _e1249));
    let _e1252 = global_27;
    let _e1254 = (_e869 * select(-1f, 1f, _e1252));
    let _e1256 = global_28[0u];
    let _e1257 = (_e1256 > 0.5f);
    let _e1260 = global.member_5[3u];
    phi_11826_ = 1f;
    phi_11754_ = _e867;
    if ((_e1260 > 0.5f) && _e1257) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1266 = global.member_21[0u];
                let _e1267 = i32(_e1266);
                let _e1269 = global.member_20;
                let _e1274 = global.member_20[3u];
                let _e1275 = (dot(_e1269.xyz, _e1247) + _e1274);
                phi_11005_ = 0i;
                loop {
                    let _e1277 = phi_11005_;
                    local_23 = _e1277;
                    local_24 = _e1277;
                    local_25 = _e1277;
                    local_26 = _e1277;
                    local_27 = _e1277;
                    local_28 = _e1277;
                    local_29 = _e1277;
                    local_34 = _e1277;
                    local_35 = _e1277;
                    local_36 = _e1277;
                    let _e1279 = (_e1277 < (_e1267 - 1i));
                    phi_5764_ = _e1279;
                    if _e1279 {
                        let _e1282 = global.member_16[_e1277];
                        phi_5764_ = (_e1275 > _e1282);
                    }
                    let _e1285 = phi_5764_;
                    if _e1285 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11005_ = (_e1277 + 1i);
                    }
                }
                let _e1289 = local_23;
                let _e1291 = global.member_16[_e1289];
                if (_e1275 > _e1291) {
                    phi_11083_ = vec3<f32>(1f, 1f, 1f);
                    phi_11082_ = 1f;
                    break;
                }
                let _e1293 = dot(_e1254, _e1243);
                let _e1297 = sqrt(max((1f - (_e1293 * _e1293)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1301 = global.member_25[2u];
                        let _e1302 = (_e1301 <= 0f);
                        local_30 = _e1301;
                        local_37 = _e1302;
                        local_38 = _e1301;
                        if _e1302 {
                            let _e1305 = global.member_22[2u];
                            phi_11007_ = _e1305;
                            break;
                        }
                        let _e1308 = global.member_14[0i];
                        let _e1311 = local_24;
                        let _e1313 = global.member_14[_e1311];
                        let _e1333 = global.member_25[3u];
                        phi_11007_ = max((_e1333 * (length(vec3<f32>(_e1313[0].x, _e1313[1].x, _e1313[2].x)) / length(vec3<f32>(_e1308[0].x, _e1308[1].x, _e1308[2].x)))), min(_e1333, 1f));
                        break;
                    }
                }
                let _e1338 = phi_11007_;
                let _e1341 = local_25;
                let _e1343 = global.member_18[_e1341];
                let _e1348 = (_e1247 + (_e1254 * (_e1343 * (1f + (_e1338 * _e1297)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1352 = local_26;
                        let _e1354 = global.member_14[_e1352];
                        let _e1359 = (_e1354 * vec4<f32>(_e1348.x, _e1348.y, _e1348.z, 1f));
                        let _e1361 = (_e1359.x < 0f);
                        phi_5954_ = _e1361;
                        if !(_e1361) {
                            phi_5954_ = (_e1359.x > 1f);
                        }
                        let _e1365 = phi_5954_;
                        phi_5961_ = _e1365;
                        if !(_e1365) {
                            phi_5961_ = (_e1359.y < 0f);
                        }
                        let _e1370 = phi_5961_;
                        phi_5968_ = _e1370;
                        if !(_e1370) {
                            phi_5968_ = (_e1359.y > 1f);
                        }
                        let _e1375 = phi_5968_;
                        if _e1375 {
                            phi_11025_ = 1f;
                            break;
                        }
                        let _e1377 = local_27;
                        let _e1381 = local_28;
                        let _e1387 = global.member_23;
                        let _e1388 = _e1387.xy;
                        let _e1389 = (vec2<f32>(f32((_e1377 & 1i)), f32((_e1381 >> bitcast<u32>(1i)))) * _e1388);
                        let _e1394 = local_29;
                        let _e1396 = global.member_19[_e1394];
                        let _e1397 = (min(_e1359.z, 1f) - _e1396);
                        let _e1400 = (_e1389 + (_e1359.xy * _e1388));
                        let _e1402 = global.member_22;
                        let _e1403 = _e1402.xy;
                        let _e1404 = (_e1403 * 0.5f);
                        let _e1405 = (_e1389 + _e1404);
                        let _e1407 = ((_e1389 + _e1388) - _e1404);
                        let _e1412 = vec4<f32>(_e1405.x, _e1405.y, _e1407.x, _e1407.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1415 = local_30;
                                let _e1416 = i32(_e1415);
                                if (_e1416 > 0i) {
                                    let _e1419 = global_3;
                                    let _e1425 = (fract((52.982918f * fract(dot(_e1419.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11024_ = vec2<f32>(cos(_e1425), sin(_e1425));
                                    phi_11022_ = 0f;
                                    phi_11021_ = 0f;
                                    phi_11020_ = 0i;
                                    loop {
                                        let _e1432 = phi_11024_;
                                        let _e1434 = phi_11022_;
                                        let _e1436 = phi_11021_;
                                        let _e1438 = phi_11020_;
                                        local_31 = _e1436;
                                        local_32 = _e1434;
                                        if (_e1438 < _e1416) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1442 = ((f32(_e1438) + 0.5f) * (1f / f32(_e1416)));
                                            let _e1446 = (1f - (0.5f * _e1442));
                                            let _e1451 = clamp((_e1400 + ((_e1432 * sqrt(_e1442)) * (_e1403 * _e1338))), _e1412.xy, _e1412.zw);
                                            let _e1456 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1451.x, _e1451.y, _e1397).xy, _e1397);
                                            phi_11024_ = vec2<f32>(((_e1432.x * -0.7373688f) - (_e1432.y * 0.6754903f)), ((_e1432.x * 0.6754903f) + (_e1432.y * -0.7373688f)));
                                            phi_11022_ = (_e1434 + _e1446);
                                            phi_11021_ = (_e1436 + (_e1446 * _e1456));
                                            phi_11020_ = (_e1438 + 1i);
                                        }
                                    }
                                    let _e1471 = local_31;
                                    let _e1473 = local_32;
                                    phi_11023_ = (_e1471 / _e1473);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1478 = global.member_22[2u];
                                        let _e1479 = i32(_e1478);
                                        if (_e1479 <= 0i) {
                                            let _e1483 = clamp(_e1400, _e1412.xy, _e1412.zw);
                                            let _e1488 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1483.x, _e1483.y, _e1397).xy, _e1397);
                                            phi_11019_ = _e1488;
                                            break;
                                        }
                                        let _e1490 = ((_e1400 / _e1403) + vec2<f32>(0.5f, 0.5f));
                                        let _e1491 = floor(_e1490);
                                        let _e1492 = (_e1490 - _e1491);
                                        let _e1494 = (_e1479 == 1i);
                                        if _e1494 {
                                            let _e1495 = (_e1492 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1495);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1495);
                                            let _e1501 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1492) / _e1501) - vec2<f32>(1f, 1f));
                                            let _e1505 = local_18[1i];
                                            local_19[1i] = ((_e1492 / _e1505) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1509 = (_e1492 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1509);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1509);
                                            let _e1517 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1492 * 2f)) / _e1517) - vec2<f32>(2f, 2f));
                                            let _e1522 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1492) / _e1522);
                                            let _e1525 = local_18[2i];
                                            local_19[2i] = ((_e1492 / _e1525) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1530 = select(3i, 2i, _e1494);
                                        phi_11012_ = 0f;
                                        phi_11009_ = 0i;
                                        loop {
                                            let _e1532 = phi_11012_;
                                            let _e1534 = phi_11009_;
                                            local_33 = _e1532;
                                            if (_e1534 < _e1530) {
                                                phi_11018_ = _e1532;
                                                phi_11015_ = 0i;
                                                loop {
                                                    let _e1537 = phi_11018_;
                                                    let _e1539 = phi_11015_;
                                                    local_59 = _e1537;
                                                    if (_e1539 < _e1530) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1543 = local_19[_e1539][0u];
                                                        let _e1546 = local_19[_e1534][1u];
                                                        let _e1552 = clamp((_e1403 * ((_e1491 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1543, _e1546))), _e1412.xy, _e1412.zw);
                                                        let _e1555 = local_18[_e1539][0u];
                                                        let _e1558 = local_18[_e1534][1u];
                                                        let _e1564 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1552.x, _e1552.y, _e1397).xy, _e1397);
                                                        phi_11018_ = (_e1537 + ((_e1555 * _e1558) * _e1564));
                                                        phi_11015_ = (_e1539 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4131 = local_59;
                                                phi_11012_ = _e4131;
                                                phi_11009_ = (_e1534 + 1i);
                                            }
                                        }
                                        let _e1570 = local_33;
                                        phi_11019_ = (_e1570 * select(0.0069444445f, 0.0625f, _e1494));
                                        break;
                                    }
                                }
                                let _e1573 = phi_11019_;
                                phi_11023_ = _e1573;
                                break;
                            }
                        }
                        let _e1575 = phi_11023_;
                        phi_11025_ = _e1575;
                        break;
                    }
                }
                let _e1577 = phi_11025_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1579 = local_34;
                let _e1581 = local_20[_e1579];
                let _e1584 = local_35;
                let _e1586 = global.member_17[_e1584];
                phi_11080_ = _e1577;
                phi_11077_ = _e1581;
                if (_e1275 > _e1586) {
                    let _e1590 = ((_e1275 - _e1586) / (_e1291 - _e1586));
                    let _e1592 = local_36;
                    let _e1593 = (_e1592 + 1i);
                    if (_e1593 < _e1267) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1597 = local_37;
                                if _e1597 {
                                    let _e1600 = global.member_22[2u];
                                    phi_11036_ = _e1600;
                                    break;
                                }
                                let _e1603 = global.member_14[0i];
                                let _e1606 = global.member_14[_e1593];
                                let _e1626 = global.member_25[3u];
                                phi_11036_ = max((_e1626 * (length(vec3<f32>(_e1606[0].x, _e1606[1].x, _e1606[2].x)) / length(vec3<f32>(_e1603[0].x, _e1603[1].x, _e1603[2].x)))), min(_e1626, 1f));
                                break;
                            }
                        }
                        let _e1631 = phi_11036_;
                        let _e1634 = global.member_18[_e1593];
                        let _e1639 = (_e1247 + (_e1254 * (_e1634 * (1f + (_e1631 * _e1297)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1643 = global.member_14[_e1593];
                                let _e1648 = (_e1643 * vec4<f32>(_e1639.x, _e1639.y, _e1639.z, 1f));
                                let _e1650 = (_e1648.x < 0f);
                                phi_6433_ = _e1650;
                                if !(_e1650) {
                                    phi_6433_ = (_e1648.x > 1f);
                                }
                                let _e1654 = phi_6433_;
                                phi_6440_ = _e1654;
                                if !(_e1654) {
                                    phi_6440_ = (_e1648.y < 0f);
                                }
                                let _e1659 = phi_6440_;
                                phi_6447_ = _e1659;
                                if !(_e1659) {
                                    phi_6447_ = (_e1648.y > 1f);
                                }
                                let _e1664 = phi_6447_;
                                if _e1664 {
                                    phi_11055_ = 1f;
                                    break;
                                }
                                let _e1672 = global.member_23;
                                let _e1673 = _e1672.xy;
                                let _e1674 = (vec2<f32>(f32((_e1593 & 1i)), f32((_e1593 >> bitcast<u32>(1i)))) * _e1673);
                                let _e1679 = global.member_19[_e1593];
                                let _e1680 = (min(_e1648.z, 1f) - _e1679);
                                let _e1683 = (_e1674 + (_e1648.xy * _e1673));
                                let _e1685 = global.member_22;
                                let _e1686 = _e1685.xy;
                                let _e1687 = (_e1686 * 0.5f);
                                let _e1688 = (_e1674 + _e1687);
                                let _e1690 = ((_e1674 + _e1673) - _e1687);
                                let _e1695 = vec4<f32>(_e1688.x, _e1688.y, _e1690.x, _e1690.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1698 = local_38;
                                        let _e1699 = i32(_e1698);
                                        if (_e1699 > 0i) {
                                            let _e1702 = global_3;
                                            let _e1708 = (fract((52.982918f * fract(dot(_e1702.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11054_ = vec2<f32>(cos(_e1708), sin(_e1708));
                                            phi_11052_ = 0f;
                                            phi_11051_ = 0f;
                                            phi_11050_ = 0i;
                                            loop {
                                                let _e1715 = phi_11054_;
                                                let _e1717 = phi_11052_;
                                                let _e1719 = phi_11051_;
                                                let _e1721 = phi_11050_;
                                                local_39 = _e1719;
                                                local_40 = _e1717;
                                                if (_e1721 < _e1699) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1725 = ((f32(_e1721) + 0.5f) * (1f / f32(_e1699)));
                                                    let _e1729 = (1f - (0.5f * _e1725));
                                                    let _e1734 = clamp((_e1683 + ((_e1715 * sqrt(_e1725)) * (_e1686 * _e1631))), _e1695.xy, _e1695.zw);
                                                    let _e1739 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1734.x, _e1734.y, _e1680).xy, _e1680);
                                                    phi_11054_ = vec2<f32>(((_e1715.x * -0.7373688f) - (_e1715.y * 0.6754903f)), ((_e1715.x * 0.6754903f) + (_e1715.y * -0.7373688f)));
                                                    phi_11052_ = (_e1717 + _e1729);
                                                    phi_11051_ = (_e1719 + (_e1729 * _e1739));
                                                    phi_11050_ = (_e1721 + 1i);
                                                }
                                            }
                                            let _e1754 = local_39;
                                            let _e1756 = local_40;
                                            phi_11053_ = (_e1754 / _e1756);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1761 = global.member_22[2u];
                                                let _e1762 = i32(_e1761);
                                                if (_e1762 <= 0i) {
                                                    let _e1766 = clamp(_e1683, _e1695.xy, _e1695.zw);
                                                    let _e1771 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1766.x, _e1766.y, _e1680).xy, _e1680);
                                                    phi_11049_ = _e1771;
                                                    break;
                                                }
                                                let _e1773 = ((_e1683 / _e1686) + vec2<f32>(0.5f, 0.5f));
                                                let _e1774 = floor(_e1773);
                                                let _e1775 = (_e1773 - _e1774);
                                                let _e1777 = (_e1762 == 1i);
                                                if _e1777 {
                                                    let _e1778 = (_e1775 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1778);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1778);
                                                    let _e1784 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1775) / _e1784) - vec2<f32>(1f, 1f));
                                                    let _e1788 = local_16[1i];
                                                    local_17[1i] = ((_e1775 / _e1788) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1792 = (_e1775 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1792);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1792);
                                                    let _e1800 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1775 * 2f)) / _e1800) - vec2<f32>(2f, 2f));
                                                    let _e1805 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1775) / _e1805);
                                                    let _e1808 = local_16[2i];
                                                    local_17[2i] = ((_e1775 / _e1808) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1813 = select(3i, 2i, _e1777);
                                                phi_11042_ = 0f;
                                                phi_11039_ = 0i;
                                                loop {
                                                    let _e1815 = phi_11042_;
                                                    let _e1817 = phi_11039_;
                                                    local_41 = _e1815;
                                                    if (_e1817 < _e1813) {
                                                        phi_11048_ = _e1815;
                                                        phi_11045_ = 0i;
                                                        loop {
                                                            let _e1820 = phi_11048_;
                                                            let _e1822 = phi_11045_;
                                                            local_60 = _e1820;
                                                            if (_e1822 < _e1813) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1826 = local_17[_e1822][0u];
                                                                let _e1829 = local_17[_e1817][1u];
                                                                let _e1835 = clamp((_e1686 * ((_e1774 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1826, _e1829))), _e1695.xy, _e1695.zw);
                                                                let _e1838 = local_16[_e1822][0u];
                                                                let _e1841 = local_16[_e1817][1u];
                                                                let _e1847 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1835.x, _e1835.y, _e1680).xy, _e1680);
                                                                phi_11048_ = (_e1820 + ((_e1838 * _e1841) * _e1847));
                                                                phi_11045_ = (_e1822 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4156 = local_60;
                                                        phi_11042_ = _e4156;
                                                        phi_11039_ = (_e1817 + 1i);
                                                    }
                                                }
                                                let _e1853 = local_41;
                                                phi_11049_ = (_e1853 * select(0.0069444445f, 0.0625f, _e1777));
                                                break;
                                            }
                                        }
                                        let _e1856 = phi_11049_;
                                        phi_11053_ = _e1856;
                                        break;
                                    }
                                }
                                let _e1858 = phi_11053_;
                                phi_11055_ = _e1858;
                                break;
                            }
                        }
                        let _e1860 = phi_11055_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1863 = local_21[_e1593];
                        phi_11081_ = mix(_e1577, _e1860, _e1590);
                        phi_11078_ = mix(_e1581, _e1863, vec3(_e1590));
                    } else {
                        phi_11081_ = mix(_e1577, 1f, _e1590);
                        phi_11078_ = _e1581;
                    }
                    let _e1868 = phi_11081_;
                    let _e1870 = phi_11078_;
                    phi_11080_ = _e1868;
                    phi_11077_ = _e1870;
                }
                let _e1872 = phi_11080_;
                let _e1874 = phi_11077_;
                let _e1877 = global.member_22[3u];
                phi_11083_ = select(vec3<f32>(1f, 1f, 1f), _e1874, vec3((_e1877 > 0.5f)));
                phi_11082_ = _e1872;
                break;
            }
        }
        let _e1882 = phi_11083_;
        let _e1884 = phi_11082_;
        phi_11826_ = _e1884;
        phi_11754_ = (_e867 * _e1882);
    }
    let _e1887 = phi_11826_;
    let _e1889 = phi_11754_;
    let _e1891 = global.member_5;
    let _e1895 = global.member_4[3u];
    let _e1896 = (_e1891.xyz * _e1895);
    let _e1897 = (_e872 > 0.5f);
    if _e1897 {
        phi_11470_ = 1f;
    } else {
        let _e1900 = global_8.member_4[3u];
        if _e268 {
            phi_11381_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e418.x > 0f) {
                let _e1905 = textureSampleGrad(global_22, global_5, _e416, _e414.xy, _e414.zw);
                phi_11381_ = (_e1905 * _e418.x);
            }
            let _e1908 = phi_11381_;
            phi_11467_ = _e1908;
            if (_e418.y > 0f) {
                let _e1913 = textureSampleGrad(global_22, global_5, _e412, _e410.xy, _e410.zw);
                phi_11467_ = (_e1908 + (_e1913 * _e418.y));
            }
            let _e1917 = phi_11467_;
            phi_11468_ = _e1917;
            if (_e418.z > 0f) {
                let _e1922 = textureSampleGrad(global_22, global_5, _e408, _e406.xy, _e406.zw);
                phi_11468_ = (_e1917 + (_e1922 * _e418.z));
            }
            let _e1926 = phi_11468_;
            phi_11469_ = _e1926;
        } else {
            let _e1927 = textureSample(global_22, global_5, _e264);
            phi_11469_ = _e1927;
        }
        let _e1929 = phi_11469_;
        phi_11470_ = (1f + (_e1900 * (_e1929.x - 1f)));
    }
    let _e1935 = phi_11470_;
    phi_11568_ = _e1935;
    if _e873 {
        let _e1938 = global_8.member_4[3u];
        if _e268 {
            phi_11495_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e418.x > 0f) {
                let _e1943 = textureSampleGrad(global_29, global_5, _e416, _e414.xy, _e414.zw);
                phi_11495_ = (_e1943 * _e418.x);
            }
            let _e1946 = phi_11495_;
            phi_11507_ = _e1946;
            if (_e418.y > 0f) {
                let _e1951 = textureSampleGrad(global_29, global_5, _e412, _e410.xy, _e410.zw);
                phi_11507_ = (_e1946 + (_e1951 * _e418.y));
            }
            let _e1955 = phi_11507_;
            phi_11508_ = _e1955;
            if (_e418.z > 0f) {
                let _e1960 = textureSampleGrad(global_29, global_5, _e408, _e406.xy, _e406.zw);
                phi_11508_ = (_e1955 + (_e1960 * _e418.z));
            }
            let _e1964 = phi_11508_;
            phi_11509_ = _e1964;
        } else {
            let _e1965 = textureSample(global_29, global_5, _e264);
            phi_11509_ = _e1965;
        }
        let _e1967 = phi_11509_;
        phi_11568_ = ((1f + (_e1938 * (_e1967.x - 1f))) * _e916.w);
    }
    let _e1975 = phi_11568_;
    let _e1977 = global_10[3u];
    let _e1978 = abs(_e1977);
    phi_11928_ = _e1975;
    if (_e1978 > 0f) {
        phi_11928_ = (_e1975 * min(_e1978, 1f));
    }
    let _e1983 = phi_11928_;
    if !(_e1224) {
        let _e1985 = dot(_e1239, _e1243);
        let _e1992 = global_8.member_1[3u];
        let _e1996 = global_8.member_1[2u];
        let _e2003 = global.member_29[0u];
        if (_e2003 > 0.5f) {
            let _e2006 = global.member_29;
            let _e2013 = ((_e2006.z * _e1239.x) - (_e2006.w * _e1239.z));
            let _e2017 = ((_e2006.w * _e1239.x) + (_e2006.z * _e1239.z));
            let _e2021 = (1.092548f * _e2013);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1239.y), (0.488603f * _e2017), (0.488603f * _e2013), (_e2021 * _e1239.y), ((1.092548f * _e1239.y) * _e2017), (0.315392f * (((3f * _e2017) * _e2017) - 1f)), (_e2021 * _e2017), (0.546274f * ((_e2013 * _e2013) - (_e1239.y * _e1239.y))));
            phi_12107_ = vec3<f32>(0f, 0f, 0f);
            phi_12106_ = 0i;
            loop {
                let _e2036 = phi_12107_;
                let _e2038 = phi_12106_;
                local_42 = _e2036;
                if (_e2038 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2042 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2038, 0i)), 0i);
                    let _e2045 = local_15[_e2038];
                    phi_12107_ = (_e2036 + (_e2042.xyz * _e2045));
                    phi_12106_ = (_e2038 + 1i);
                }
            }
            let _e2050 = local_42;
            let _e2054 = global.member_29[1u];
            phi_12108_ = (max(_e2050, vec3<f32>(0f, 0f, 0f)) * _e2054);
        } else {
            let _e2057 = global.member_9;
            let _e2060 = global.member_8;
            let _e2069 = global.member_8[3u];
            phi_12108_ = (mix(_e2057.xyz, _e2060.xyz, vec3(((_e1239.y * 0.5f) + 0.5f))) * _e2069);
        }
        let _e2072 = phi_12108_;
        let _e2078 = ((_e1889 * ((_e2072 * _e1983) + ((_e1896 * max(_e1985, 0f)) * _e1887))) + ((_e1896 * ((pow(max(dot(_e1239, _e1251), 0f), _e1992) * _e1996) * step(0f, _e1985))) * _e1887));
        let _e2081 = global.member_13[3u];
        phi_12117_ = _e2078;
        if (_e2081 > 0.5f) {
            let _e2084 = global.member_11;
            let _e2089 = global.member_11[3u];
            let _e2091 = global_3;
            let _e2092 = _e2091.xy;
            let _e2094 = global.member_12;
            let _e2099 = global.member_13;
            let _e2102 = clamp(floor((_e2092 * _e2094.xy)), vec2<f32>(0f, 0f), (_e2099.xy - vec2<f32>(1f, 1f)));
            let _e2107 = global.member_12[2u];
            let _e2111 = global.member_12[3u];
            let _e2116 = global.member_13[2u];
            let _e2121 = global.member_13[1u];
            let _e2127 = global.member_13[0u];
            let _e2131 = u32(((((clamp(floor(((log2(max((dot(_e2084.xyz, _e1247) + _e2089), 0.000001f)) * _e2107) + _e2111)), 0f, (_e2116 - 1f)) * _e2121) + _e2102.y) * _e2127) + _e2102.x));
            let _e2138 = global_20.member[(_e2131 >> bitcast<u32>(2i))][(_e2131 & 3u)];
            let _e2139 = (_e2138 & 65535u);
            phi_12118_ = _e2078;
            phi_12115_ = _e2139;
            loop {
                let _e2143 = phi_12118_;
                let _e2145 = phi_12115_;
                local_64 = _e2143;
                if (_e2145 < (_e2139 + (_e2138 >> bitcast<u32>(16i)))) {
                    let _e2148 = (_e2145 / 3u);
                    let _e2155 = global_21.member[(_e2148 >> bitcast<u32>(2i))][(_e2148 & 3u)];
                    let _e2161 = ((_e2155 >> bitcast<u32>(((_e2145 - (_e2148 * 3u)) * 10u))) & 1023u);
                    let _e2164 = global_16.member[_e2161];
                    let _e2166 = (_e2164.xyz - _e1247);
                    let _e2167 = dot(_e2166, _e2166);
                    let _e2169 = (_e2167 * _e2164.w);
                    let _e2172 = clamp((1f - (_e2169 * _e2169)), 0f, 1f);
                    let _e2175 = (_e2166 * inverseSqrt(max(_e2167, 0.00000001f)));
                    let _e2178 = global_18.member[_e2161];
                    let _e2181 = global_19.member[_e2161];
                    let _e2189 = clamp(((dot(-(_e2175), _e2181.xyz) * _e2178.w) + _e2181.w), 0f, 1f);
                    let _e2196 = (_e2178.xyz * ((((_e2172 * _e2172) * _e2189) * _e2189) / max(_e2167, 0.0001f)));
                    phi_12270_ = _e2196;
                    if _e1257 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2200 = global.member_21[2u];
                                let _e2201 = u32(_e2200);
                                if (_e2161 < _e2201) {
                                    let _e2205 = global.member_26[_e2161];
                                    let _e2208 = global.member_15[_e2161];
                                    let _e2217 = (_e2205.z * max((_e2208 * vec4<f32>(_e1247.x, _e1247.y, _e1247.z, 1f)).w, 0f));
                                    let _e2220 = global.member_25[0u];
                                    let _e2226 = global.member_25[1u];
                                    let _e2229 = ((_e1247 + (_e1254 * (_e2217 * _e2220))) + (_e2175 * (_e2217 * _e2226)));
                                    let _e2234 = (_e2208 * vec4<f32>(_e2229.x, _e2229.y, _e2229.z, 1f));
                                    if (_e2234.w <= 0f) {
                                        phi_12204_ = 1f;
                                        break;
                                    }
                                    let _e2239 = (_e2234.xyz / vec3(_e2234.w));
                                    let _e2241 = (_e2239.x < 0f);
                                    phi_7356_ = _e2241;
                                    if !(_e2241) {
                                        phi_7356_ = (_e2239.x > 1f);
                                    }
                                    let _e2245 = phi_7356_;
                                    phi_7363_ = _e2245;
                                    if !(_e2245) {
                                        phi_7363_ = (_e2239.y < 0f);
                                    }
                                    let _e2250 = phi_7363_;
                                    phi_7370_ = _e2250;
                                    if !(_e2250) {
                                        phi_7370_ = (_e2239.y > 1f);
                                    }
                                    let _e2255 = phi_7370_;
                                    phi_7377_ = _e2255;
                                    if !(_e2255) {
                                        phi_7377_ = (_e2239.z > 1f);
                                    }
                                    let _e2260 = phi_7377_;
                                    if _e2260 {
                                        phi_12204_ = 1f;
                                        break;
                                    }
                                    let _e2263 = _e2205.xy;
                                    let _e2265 = global.member_23;
                                    let _e2266 = _e2265.zw;
                                    let _e2269 = global.member_25[3u];
                                    let _e2271 = (_e2263 + (_e2239.xy * _e2266));
                                    let _e2273 = global.member_22;
                                    let _e2274 = _e2273.xy;
                                    let _e2275 = (_e2274 * 0.5f);
                                    let _e2276 = (_e2263 + _e2275);
                                    let _e2278 = ((_e2263 + _e2266) - _e2275);
                                    let _e2283 = vec4<f32>(_e2276.x, _e2276.y, _e2278.x, _e2278.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2287 = global.member_25[2u];
                                            let _e2288 = i32(_e2287);
                                            if (_e2288 > 0i) {
                                                let _e2295 = (fract((52.982918f * fract(dot(_e2092, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12203_ = vec2<f32>(cos(_e2295), sin(_e2295));
                                                phi_12201_ = 0f;
                                                phi_12200_ = 0f;
                                                phi_12199_ = 0i;
                                                loop {
                                                    let _e2302 = phi_12203_;
                                                    let _e2304 = phi_12201_;
                                                    let _e2306 = phi_12200_;
                                                    let _e2308 = phi_12199_;
                                                    local_43 = _e2306;
                                                    local_44 = _e2304;
                                                    if (_e2308 < _e2288) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2312 = ((f32(_e2308) + 0.5f) * (1f / f32(_e2288)));
                                                        let _e2316 = (1f - (0.5f * _e2312));
                                                        let _e2321 = clamp((_e2271 + ((_e2302 * sqrt(_e2312)) * (_e2274 * _e2269))), _e2283.xy, _e2283.zw);
                                                        let _e2326 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2321.x, _e2321.y, _e2239.z).xy, _e2239.z);
                                                        phi_12203_ = vec2<f32>(((_e2302.x * -0.7373688f) - (_e2302.y * 0.6754903f)), ((_e2302.x * 0.6754903f) + (_e2302.y * -0.7373688f)));
                                                        phi_12201_ = (_e2304 + _e2316);
                                                        phi_12200_ = (_e2306 + (_e2316 * _e2326));
                                                        phi_12199_ = (_e2308 + 1i);
                                                    }
                                                }
                                                let _e2341 = local_43;
                                                let _e2343 = local_44;
                                                phi_12202_ = (_e2341 / _e2343);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2348 = global.member_22[2u];
                                                    let _e2349 = i32(_e2348);
                                                    if (_e2349 <= 0i) {
                                                        let _e2353 = clamp(_e2271, _e2283.xy, _e2283.zw);
                                                        let _e2358 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2353.x, _e2353.y, _e2239.z).xy, _e2239.z);
                                                        phi_12198_ = _e2358;
                                                        break;
                                                    }
                                                    let _e2360 = ((_e2271 / _e2274) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2361 = floor(_e2360);
                                                    let _e2362 = (_e2360 - _e2361);
                                                    let _e2364 = (_e2349 == 1i);
                                                    if _e2364 {
                                                        let _e2365 = (_e2362 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2365);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2365);
                                                        let _e2371 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2362) / _e2371) - vec2<f32>(1f, 1f));
                                                        let _e2375 = local_11[1i];
                                                        local_12[1i] = ((_e2362 / _e2375) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2379 = (_e2362 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2379);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2379);
                                                        let _e2387 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2362 * 2f)) / _e2387) - vec2<f32>(2f, 2f));
                                                        let _e2392 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2362) / _e2392);
                                                        let _e2395 = local_11[2i];
                                                        local_12[2i] = ((_e2362 / _e2395) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2400 = select(3i, 2i, _e2364);
                                                    phi_12191_ = 0f;
                                                    phi_12188_ = 0i;
                                                    loop {
                                                        let _e2402 = phi_12191_;
                                                        let _e2404 = phi_12188_;
                                                        local_45 = _e2402;
                                                        if (_e2404 < _e2400) {
                                                            phi_12197_ = _e2402;
                                                            phi_12194_ = 0i;
                                                            loop {
                                                                let _e2407 = phi_12197_;
                                                                let _e2409 = phi_12194_;
                                                                local_62 = _e2407;
                                                                if (_e2409 < _e2400) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2413 = local_12[_e2409][0u];
                                                                    let _e2416 = local_12[_e2404][1u];
                                                                    let _e2422 = clamp((_e2274 * ((_e2361 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2413, _e2416))), _e2283.xy, _e2283.zw);
                                                                    let _e2425 = local_11[_e2409][0u];
                                                                    let _e2428 = local_11[_e2404][1u];
                                                                    let _e2434 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2422.x, _e2422.y, _e2239.z).xy, _e2239.z);
                                                                    phi_12197_ = (_e2407 + ((_e2425 * _e2428) * _e2434));
                                                                    phi_12194_ = (_e2409 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4203 = local_62;
                                                            phi_12191_ = _e4203;
                                                            phi_12188_ = (_e2404 + 1i);
                                                        }
                                                    }
                                                    let _e2440 = local_45;
                                                    phi_12198_ = (_e2440 * select(0.0069444445f, 0.0625f, _e2364));
                                                    break;
                                                }
                                            }
                                            let _e2443 = phi_12198_;
                                            phi_12202_ = _e2443;
                                            break;
                                        }
                                    }
                                    let _e2445 = phi_12202_;
                                    phi_12204_ = _e2445;
                                    break;
                                }
                                let _e2446 = (_e2161 - _e2201);
                                let _e2449 = global.member_21[3u];
                                if (_e2446 >= u32(_e2449)) {
                                    phi_12204_ = 1f;
                                    break;
                                }
                                let _e2454 = global.member_27[_e2446];
                                let _e2457 = global.member_28[_e2446];
                                let _e2459 = _e2454.xyz;
                                let _e2462 = (_e2454.w * length((_e1247 - _e2459)));
                                let _e2465 = global.member_25[0u];
                                let _e2471 = global.member_25[1u];
                                let _e2475 = (((_e1247 + (_e1254 * (_e2462 * _e2465))) + (_e2175 * (_e2462 * _e2471))) - _e2459);
                                let _e2476 = abs(_e2475);
                                let _e2479 = (_e2476.x >= _e2476.y);
                                phi_7449_ = _e2479;
                                if _e2479 {
                                    phi_7449_ = (_e2476.x >= _e2476.z);
                                }
                                let _e2483 = phi_7449_;
                                if _e2483 {
                                    phi_12170_ = select(1i, 0i, (_e2475.x > 0f));
                                    phi_12168_ = _e2476.x;
                                } else {
                                    let _e2488 = (_e2476.y >= _e2476.z);
                                    if _e2488 {
                                        phi_12171_ = select(3i, 2i, (_e2475.y > 0f));
                                    } else {
                                        phi_12171_ = select(5i, 4i, (_e2475.z > 0f));
                                    }
                                    let _e2496 = phi_12171_;
                                    phi_12170_ = _e2496;
                                    phi_12168_ = select(_e2476.z, _e2476.y, _e2488);
                                }
                                let _e2499 = phi_12170_;
                                let _e2501 = phi_12168_;
                                if (_e2501 <= 0f) {
                                    phi_12204_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2504 = local_13[_e2499];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2507 = local_14[_e2499];
                                let _e2512 = global.member_24[2u];
                                let _e2515 = (vec2<f32>(dot(_e2475, _e2504), dot(_e2475, _e2507)) / vec2((_e2501 * _e2512)));
                                let _e2519 = (_e2457.z + (_e2457.w / _e2501));
                                if (_e2519 > 1f) {
                                    phi_12204_ = 1f;
                                    break;
                                }
                                let _e2534 = global.member_24;
                                let _e2535 = _e2534.xy;
                                let _e2537 = (_e2457.xy + (vec2<f32>(f32((_e2499 - (i32(floor((f32(_e2499) / f32(3i)))) * 3i))), f32((_e2499 / 3i))) * _e2535));
                                let _e2547 = global.member_25[3u];
                                let _e2549 = (_e2537 + (vec2<f32>((0.5f + (0.5f * _e2515.x)), (0.5f - (0.5f * _e2515.y))) * _e2535));
                                let _e2551 = global.member_22;
                                let _e2552 = _e2551.xy;
                                let _e2553 = (_e2552 * 0.5f);
                                let _e2554 = (_e2537 + _e2553);
                                let _e2556 = ((_e2537 + _e2535) - _e2553);
                                let _e2561 = vec4<f32>(_e2554.x, _e2554.y, _e2556.x, _e2556.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2565 = global.member_25[2u];
                                        let _e2566 = i32(_e2565);
                                        if (_e2566 > 0i) {
                                            let _e2573 = (fract((52.982918f * fract(dot(_e2092, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12187_ = vec2<f32>(cos(_e2573), sin(_e2573));
                                            phi_12185_ = 0f;
                                            phi_12184_ = 0f;
                                            phi_12183_ = 0i;
                                            loop {
                                                let _e2580 = phi_12187_;
                                                let _e2582 = phi_12185_;
                                                let _e2584 = phi_12184_;
                                                let _e2586 = phi_12183_;
                                                local_46 = _e2584;
                                                local_47 = _e2582;
                                                if (_e2586 < _e2566) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2590 = ((f32(_e2586) + 0.5f) * (1f / f32(_e2566)));
                                                    let _e2594 = (1f - (0.5f * _e2590));
                                                    let _e2599 = clamp((_e2549 + ((_e2580 * sqrt(_e2590)) * (_e2552 * _e2547))), _e2561.xy, _e2561.zw);
                                                    let _e2604 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2599.x, _e2599.y, _e2519).xy, _e2519);
                                                    phi_12187_ = vec2<f32>(((_e2580.x * -0.7373688f) - (_e2580.y * 0.6754903f)), ((_e2580.x * 0.6754903f) + (_e2580.y * -0.7373688f)));
                                                    phi_12185_ = (_e2582 + _e2594);
                                                    phi_12184_ = (_e2584 + (_e2594 * _e2604));
                                                    phi_12183_ = (_e2586 + 1i);
                                                }
                                            }
                                            let _e2619 = local_46;
                                            let _e2621 = local_47;
                                            phi_12186_ = (_e2619 / _e2621);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2626 = global.member_22[2u];
                                                let _e2627 = i32(_e2626);
                                                if (_e2627 <= 0i) {
                                                    let _e2631 = clamp(_e2549, _e2561.xy, _e2561.zw);
                                                    let _e2636 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2631.x, _e2631.y, _e2519).xy, _e2519);
                                                    phi_12182_ = _e2636;
                                                    break;
                                                }
                                                let _e2638 = ((_e2549 / _e2552) + vec2<f32>(0.5f, 0.5f));
                                                let _e2639 = floor(_e2638);
                                                let _e2640 = (_e2638 - _e2639);
                                                let _e2642 = (_e2627 == 1i);
                                                if _e2642 {
                                                    let _e2643 = (_e2640 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2643);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2643);
                                                    let _e2649 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2640) / _e2649) - vec2<f32>(1f, 1f));
                                                    let _e2653 = local_9[1i];
                                                    local_10[1i] = ((_e2640 / _e2653) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2657 = (_e2640 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2657);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2657);
                                                    let _e2665 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2640 * 2f)) / _e2665) - vec2<f32>(2f, 2f));
                                                    let _e2670 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2640) / _e2670);
                                                    let _e2673 = local_9[2i];
                                                    local_10[2i] = ((_e2640 / _e2673) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2678 = select(3i, 2i, _e2642);
                                                phi_12175_ = 0f;
                                                phi_12172_ = 0i;
                                                loop {
                                                    let _e2680 = phi_12175_;
                                                    let _e2682 = phi_12172_;
                                                    local_48 = _e2680;
                                                    if (_e2682 < _e2678) {
                                                        phi_12181_ = _e2680;
                                                        phi_12178_ = 0i;
                                                        loop {
                                                            let _e2685 = phi_12181_;
                                                            let _e2687 = phi_12178_;
                                                            local_63 = _e2685;
                                                            if (_e2687 < _e2678) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2691 = local_10[_e2687][0u];
                                                                let _e2694 = local_10[_e2682][1u];
                                                                let _e2700 = clamp((_e2552 * ((_e2639 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2691, _e2694))), _e2561.xy, _e2561.zw);
                                                                let _e2703 = local_9[_e2687][0u];
                                                                let _e2706 = local_9[_e2682][1u];
                                                                let _e2712 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2700.x, _e2700.y, _e2519).xy, _e2519);
                                                                phi_12181_ = (_e2685 + ((_e2703 * _e2706) * _e2712));
                                                                phi_12178_ = (_e2687 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4222 = local_63;
                                                        phi_12175_ = _e4222;
                                                        phi_12172_ = (_e2682 + 1i);
                                                    }
                                                }
                                                let _e2718 = local_48;
                                                phi_12182_ = (_e2718 * select(0.0069444445f, 0.0625f, _e2642));
                                                break;
                                            }
                                        }
                                        let _e2721 = phi_12182_;
                                        phi_12186_ = _e2721;
                                        break;
                                    }
                                }
                                let _e2723 = phi_12186_;
                                phi_12204_ = _e2723;
                                break;
                            }
                        }
                        let _e2725 = phi_12204_;
                        phi_12270_ = (_e2196 * _e2725);
                    }
                    let _e2728 = phi_12270_;
                    let _e2729 = dot(_e1239, _e2175);
                    local_61 = (_e2143 + (((_e1889 * max(_e2729, 0f)) * _e2728) + (_e2728 * ((pow(max(dot(_e1239, normalize((_e2175 + _e1249))), 0f), _e1992) * _e1996) * step(0f, _e2729)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4189 = local_61;
                    phi_12118_ = _e4189;
                    phi_12115_ = (_e2145 + bitcast<u32>(1i));
                }
            }
            let _e4233 = local_64;
            phi_12117_ = _e4233;
        }
        let _e2747 = phi_12117_;
        phi_12116_ = _e2747;
    } else {
        if _e268 {
            phi_11598_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e418.x > 0f) {
                let _e2752 = textureSampleGrad(global_29, global_5, _e416, _e414.xy, _e414.zw);
                phi_11598_ = (_e2752 * _e418.x);
            }
            let _e2755 = phi_11598_;
            phi_11612_ = _e2755;
            if (_e418.y > 0f) {
                let _e2760 = textureSampleGrad(global_29, global_5, _e412, _e410.xy, _e410.zw);
                phi_11612_ = (_e2755 + (_e2760 * _e418.y));
            }
            let _e2764 = phi_11612_;
            phi_11613_ = _e2764;
            if (_e418.z > 0f) {
                let _e2769 = textureSampleGrad(global_29, global_5, _e408, _e406.xy, _e406.zw);
                phi_11613_ = (_e2764 + (_e2769 * _e418.z));
            }
            let _e2773 = phi_11613_;
            phi_11614_ = _e2773;
        } else {
            let _e2774 = textureSample(global_29, global_5, _e264);
            phi_11614_ = _e2774;
        }
        let _e2776 = phi_11614_;
        let _e2779 = global_8.member_4[0u];
        let _e2783 = global_30[1u];
        let _e2785 = clamp(((_e2779 * _e2776.z) * _e2783), 0f, 1f);
        let _e2788 = global_8.member_4[1u];
        let _e2792 = global_30[0u];
        let _e2794 = clamp(((_e2788 * _e2776.y) * _e2792), 0.045f, 1f);
        phi_11763_ = _e2785;
        phi_11745_ = _e2794;
        if (_e865 > 0f) {
            phi_11763_ = mix(_e2785, _e863.y, _e865);
            phi_11745_ = mix(_e2794, max(_e863.x, 0.045f), _e865);
        }
        let _e2802 = phi_11763_;
        let _e2804 = phi_11745_;
        let _e2805 = (_e2804 * _e2804);
        let _e2807 = (_e1889 * (1f - _e2802));
        let _e2809 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1889, vec3(_e2802));
        let _e2810 = (_e1230 > 0f);
        phi_11810_ = _e1239;
        if _e2810 {
            let _e2811 = dpdx(_e1247);
            let _e2812 = dpdy(_e1247);
            let _e2813 = cross(_e2811, _e2812);
            phi_11811_ = _e1239;
            if (dot(_e2813, _e2813) > 0.00000000000000000001f) {
                phi_11811_ = normalize(((normalize(_e2813) * select(1f, -1f, (dot(_e2813, _e1249) < 0f))) + (_e1239 - _e869)));
            }
            let _e2825 = phi_11811_;
            phi_11810_ = _e2825;
        }
        let _e2827 = phi_11810_;
        let _e2829 = max(dot(_e2827, _e1249), 0.0001f);
        let _e2832 = dot(_e2827, _e1243);
        let _e2833 = clamp(_e2832, 0f, 1f);
        let _e2835 = clamp(dot(_e2827, _e1251), 0f, 1f);
        let _e2837 = clamp(dot(_e1249, _e1251), 0f, 1f);
        phi_11815_ = _e2829;
        phi_11814_ = _e2837;
        if _e2810 {
            phi_11815_ = max(_e2829, 0.5f);
            phi_11814_ = max(_e2837, 0.5f);
        }
        let _e2841 = phi_11815_;
        let _e2843 = phi_11814_;
        let _e2846 = (vec3<f32>(1f, 1f, 1f) - _e2809);
        let _e2848 = (_e2809 + (_e2846 * pow((1f - _e2843), 5f)));
        let _e2849 = (_e2805 * _e2805);
        let _e2851 = (_e2849 - 1f);
        let _e2853 = (((_e2835 * _e2835) * _e2851) + 1f);
        let _e2858 = (1f - _e2849);
        let _e2861 = sqrt((((_e2841 * _e2841) * _e2858) + _e2849));
        let _e2880 = ((((((vec3<f32>(1f, 1f, 1f) - _e2848) * _e2807) * clamp(dot(_e1239, _e1243), 0f, 1f)) + (((_e2848 * ((_e2849 / ((3.1415927f * _e2853) * _e2853)) * (0.5f / max(((_e2833 * _e2861) + (_e2841 * sqrt((((_e2833 * _e2833) * _e2858) + _e2849)))), 0.00001f)))) * 3.1415927f) * _e2833)) * _e1896) * _e1887);
        phi_11942_ = _e2880;
        if _e2810 {
            phi_11942_ = (_e2880 + (((((_e2807 * _e1896) * _e1887) * _e1230) * clamp(-(_e2832), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1249), _e1243), 0f, 1f), 3f)))));
        }
        let _e2896 = phi_11942_;
        let _e2899 = global.member_29[0u];
        if (_e2899 > 0.5f) {
            let _e2905 = textureSample(global_6, global_7, (((vec2<f32>(_e2841, _e2804) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2908 = global.member_29;
            let _e2915 = ((_e2908.z * _e1239.x) - (_e2908.w * _e1239.z));
            let _e2919 = ((_e2908.w * _e1239.x) + (_e2908.z * _e1239.z));
            let _e2923 = (1.092548f * _e2915);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1239.y), (0.488603f * _e2919), (0.488603f * _e2915), (_e2923 * _e1239.y), ((1.092548f * _e1239.y) * _e2919), (0.315392f * (((3f * _e2919) * _e2919) - 1f)), (_e2923 * _e2919), (0.546274f * ((_e2915 * _e2915) - (_e1239.y * _e1239.y))));
            phi_11846_ = vec3<f32>(0f, 0f, 0f);
            phi_11845_ = 0i;
            loop {
                let _e2938 = phi_11846_;
                let _e2940 = phi_11845_;
                local_49 = _e2938;
                if (_e2940 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2944 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2940, 0i)), 0i);
                    let _e2947 = local_8[_e2940];
                    phi_11846_ = (_e2938 + (_e2944.xyz * _e2947));
                    phi_11845_ = (_e2940 + 1i);
                }
            }
            let _e2952 = local_49;
            let _e2956 = global.member_29[1u];
            let _e2959 = reflect(-(_e1249), _e2827);
            let _e2976 = vec2<f32>(((atan2(((_e2908.z * _e2959.x) - (_e2908.w * _e2959.z)), -(((_e2908.w * _e2959.x) + (_e2908.z * _e2959.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2959.y, -1f, 1f)) * 0.31830987f));
            let _e2977 = (_e2804 * 5f);
            let _e2979 = min(i32(_e2977), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2981 = local_6[_e2979];
            let _e2985 = ((_e2976 * vec2<f32>(_e2981.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2986 = floor(_e2985);
            let _e2987 = (_e2985 - _e2986);
            let _e2989 = i32(_e2986.x);
            let _e2991 = i32(_e2986.y);
            phi_11849_ = _e2989;
            if (_e2989 < 0i) {
                phi_11849_ = (_e2989 + _e2981.z);
            }
            let _e2996 = phi_11849_;
            phi_11850_ = _e2996;
            if (_e2996 >= _e2981.z) {
                phi_11850_ = (_e2996 - _e2981.z);
            }
            let _e3001 = phi_11850_;
            let _e3002 = (_e3001 + 1i);
            let _e3004 = select(_e3002, 0i, (_e3002 == _e2981.z));
            let _e3008 = min((_e2991 + 1i), (_e2981.w - 1i));
            let _e3009 = max(_e2991, 0i);
            let _e3010 = _e2981.xy;
            let _e3013 = textureLoad(global_4, (_e3010 + vec2<i32>(_e3001, _e3009)), 0i);
            let _e3017 = textureLoad(global_4, (_e3010 + vec2<i32>(_e3004, _e3009)), 0i);
            let _e3021 = textureLoad(global_4, (_e3010 + vec2<i32>(_e3001, _e3008)), 0i);
            let _e3025 = textureLoad(global_4, (_e3010 + vec2<i32>(_e3004, _e3008)), 0i);
            let _e3028 = vec3(_e2987.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3036 = local_7[(_e2979 + 1i)];
            let _e3040 = ((_e2976 * vec2<f32>(_e3036.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3041 = floor(_e3040);
            let _e3042 = (_e3040 - _e3041);
            let _e3044 = i32(_e3041.x);
            let _e3046 = i32(_e3041.y);
            phi_11856_ = _e3044;
            if (_e3044 < 0i) {
                phi_11856_ = (_e3044 + _e3036.z);
            }
            let _e3051 = phi_11856_;
            phi_11857_ = _e3051;
            if (_e3051 >= _e3036.z) {
                phi_11857_ = (_e3051 - _e3036.z);
            }
            let _e3056 = phi_11857_;
            let _e3057 = (_e3056 + 1i);
            let _e3059 = select(_e3057, 0i, (_e3057 == _e3036.z));
            let _e3063 = min((_e3046 + 1i), (_e3036.w - 1i));
            let _e3064 = max(_e3046, 0i);
            let _e3065 = _e3036.xy;
            let _e3068 = textureLoad(global_4, (_e3065 + vec2<i32>(_e3056, _e3064)), 0i);
            let _e3072 = textureLoad(global_4, (_e3065 + vec2<i32>(_e3059, _e3064)), 0i);
            let _e3076 = textureLoad(global_4, (_e3065 + vec2<i32>(_e3056, _e3063)), 0i);
            let _e3080 = textureLoad(global_4, (_e3065 + vec2<i32>(_e3059, _e3063)), 0i);
            let _e3083 = vec3(_e3042.x);
            phi_11900_ = (max(_e2952, vec3<f32>(0f, 0f, 0f)) * _e2956);
            phi_11888_ = _e2905.xy;
            phi_11864_ = (mix(mix(mix(_e3013.xyz, _e3017.xyz, _e3028), mix(_e3021.xyz, _e3025.xyz, _e3028), vec3(_e2987.y)), mix(mix(_e3068.xyz, _e3072.xyz, _e3083), mix(_e3076.xyz, _e3080.xyz, _e3083), vec3(_e3042.y)), vec3((_e2977 - f32(_e2979)))) * _e2956);
        } else {
            let _e3095 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2804) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3108 = global.member_9;
            let _e3109 = _e3108.xyz;
            let _e3111 = global.member_8;
            let _e3112 = _e3111.xyz;
            let _e3120 = global.member_8[3u];
            let _e3121 = (mix(_e3109, _e3112, vec3(((_e1239.y * 0.5f) + 0.5f))) * _e3120);
            phi_11900_ = _e3121;
            phi_11888_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3095.x * _e3095.x), exp2((-9.28f * _e2841))) * _e3095.x) + _e3095.y)) + _e3095.zw);
            phi_11864_ = mix((mix(_e3109, _e3112, vec3(((reflect(-(_e1249), _e2827).y * 0.5f) + 0.5f))) * _e3120), _e3121, vec3(_e2804));
        }
        let _e3133 = phi_11900_;
        let _e3135 = phi_11888_;
        let _e3137 = phi_11864_;
        phi_3791_ = _e1897;
        if _e1897 {
            let _e3140 = global.member_33[2u];
            phi_3791_ = (_e3140 > 0.5f);
        }
        let _e3143 = phi_3791_;
        phi_11909_ = _e3137;
        if _e3143 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3146 = global.member_31;
                    let _e3147 = _e3146.xyz;
                    let _e3150 = global.member_33[0u];
                    let _e3155 = global.member_31[3u];
                    let _e3164 = global.member_32[1u];
                    let _e3170 = global.member_32[0u];
                    let _e3173 = (((_e3170 * (1f - smoothstep((_e3150 * 0.5f), _e3150, abs((dot(_e3147, _e1247) - _e3155))))) * smoothstep(0.5f, 0.9f, dot(_e1254, _e3147))) * (1f - smoothstep((_e3164 * 0.5f), _e3164, _e2804)));
                    if (_e3173 <= 0f) {
                        phi_11885_ = _e3137;
                        break;
                    }
                    let _e3180 = global.member_32[3u];
                    let _e3182 = (_e1247 + ((_e1239 - (_e3147 * dot(_e1239, _e3147))) * _e3180));
                    let _e3184 = global.member_30;
                    let _e3189 = (_e3184 * vec4<f32>(_e3182.x, _e3182.y, _e3182.z, 1f));
                    let _e3201 = global.member_32[2u];
                    phi_11884_ = 0f;
                    phi_11883_ = vec3<f32>(0f, 0f, 0f);
                    phi_11882_ = 0i;
                    loop {
                        let _e3204 = phi_11884_;
                        let _e3206 = phi_11883_;
                        let _e3208 = phi_11882_;
                        local_50 = _e3206;
                        local_51 = _e3204;
                        if (_e3208 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3210 = f32(_e3208);
                            let _e3215 = (_e3210 * 2.3999631f);
                            let _e3219 = global.member_33[1u];
                            let _e3224 = ((((vec2<f32>(_e3189.x, -(_e3189.y)) / vec2(_e3189.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3215) * _e3219), sin(_e3215)) * (sqrt(((_e3210 + 0.5f) * 0.083333336f)) * (_e3201 * _e2804))));
                            let _e3226 = min(_e3224, (vec2<f32>(1f, 1f) - _e3224));
                            let _e3230 = smoothstep(0f, 0.04f, min(_e3226.x, _e3226.y));
                            let _e3232 = textureSampleLevel(global_22, global_5, clamp(_e3224, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3233 = _e3232.xyz;
                            phi_11884_ = (_e3204 + (_e3232.w * _e3230));
                            phi_11883_ = (_e3206 + ((_e3233 / (vec3<f32>(1f, 1f, 1f) - min(_e3233, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3230));
                            phi_11882_ = (_e3208 + 1i);
                        }
                    }
                    let _e3244 = local_50;
                    let _e3247 = local_51;
                    phi_11885_ = mix(_e3137, ((_e3244 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3137 * (1f - (_e3247 * 0.083333336f)))), vec3(_e3173));
                    break;
                }
            }
            let _e3255 = phi_11885_;
            phi_11909_ = _e3255;
        }
        let _e3257 = phi_11909_;
        let _e3262 = ((_e2809 * _e3135.x) + vec3(_e3135.y));
        let _e3269 = (_e2896 + (((((vec3<f32>(1f, 1f, 1f) - _e3262) * _e2807) * _e3133) + (_e3262 * _e3257)) * _e1983));
        let _e3272 = global.member_13[3u];
        phi_12119_ = _e3269;
        if (_e3272 > 0.5f) {
            let _e3275 = global.member_11;
            let _e3280 = global.member_11[3u];
            let _e3282 = global_3;
            let _e3283 = _e3282.xy;
            let _e3285 = global.member_12;
            let _e3290 = global.member_13;
            let _e3293 = clamp(floor((_e3283 * _e3285.xy)), vec2<f32>(0f, 0f), (_e3290.xy - vec2<f32>(1f, 1f)));
            let _e3298 = global.member_12[2u];
            let _e3302 = global.member_12[3u];
            let _e3307 = global.member_13[2u];
            let _e3312 = global.member_13[1u];
            let _e3318 = global.member_13[0u];
            let _e3322 = u32(((((clamp(floor(((log2(max((dot(_e3275.xyz, _e1247) + _e3280), 0.000001f)) * _e3298) + _e3302)), 0f, (_e3307 - 1f)) * _e3312) + _e3293.y) * _e3318) + _e3293.x));
            let _e3329 = global_20.member[(_e3322 >> bitcast<u32>(2i))][(_e3322 & 3u)];
            let _e3330 = (_e3329 & 65535u);
            phi_12064_ = _e3269;
            phi_11945_ = _e3330;
            loop {
                let _e3334 = phi_12064_;
                let _e3336 = phi_11945_;
                local_68 = _e3334;
                if (_e3336 < (_e3330 + (_e3329 >> bitcast<u32>(16i)))) {
                    let _e3339 = (_e3336 / 3u);
                    let _e3346 = global_21.member[(_e3339 >> bitcast<u32>(2i))][(_e3339 & 3u)];
                    let _e3352 = ((_e3346 >> bitcast<u32>(((_e3336 - (_e3339 * 3u)) * 10u))) & 1023u);
                    let _e3355 = global_16.member[_e3352];
                    let _e3357 = (_e3355.xyz - _e1247);
                    let _e3358 = dot(_e3357, _e3357);
                    let _e3360 = (_e3358 * _e3355.w);
                    let _e3363 = clamp((1f - (_e3360 * _e3360)), 0f, 1f);
                    let _e3366 = (_e3357 * inverseSqrt(max(_e3358, 0.00000001f)));
                    let _e3369 = global_18.member[_e3352];
                    let _e3372 = global_19.member[_e3352];
                    let _e3380 = clamp(((dot(-(_e3366), _e3372.xyz) * _e3369.w) + _e3372.w), 0f, 1f);
                    let _e3387 = (_e3369.xyz * ((((_e3363 * _e3363) * _e3380) * _e3380) / max(_e3358, 0.0001f)));
                    phi_12062_ = _e3387;
                    if _e1257 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3391 = global.member_21[2u];
                                let _e3392 = u32(_e3391);
                                if (_e3352 < _e3392) {
                                    let _e3396 = global.member_26[_e3352];
                                    let _e3399 = global.member_15[_e3352];
                                    let _e3408 = (_e3396.z * max((_e3399 * vec4<f32>(_e1247.x, _e1247.y, _e1247.z, 1f)).w, 0f));
                                    let _e3411 = global.member_25[0u];
                                    let _e3417 = global.member_25[1u];
                                    let _e3420 = ((_e1247 + (_e1254 * (_e3408 * _e3411))) + (_e3366 * (_e3408 * _e3417)));
                                    let _e3425 = (_e3399 * vec4<f32>(_e3420.x, _e3420.y, _e3420.z, 1f));
                                    if (_e3425.w <= 0f) {
                                        phi_11982_ = 1f;
                                        break;
                                    }
                                    let _e3430 = (_e3425.xyz / vec3(_e3425.w));
                                    let _e3432 = (_e3430.x < 0f);
                                    phi_9391_ = _e3432;
                                    if !(_e3432) {
                                        phi_9391_ = (_e3430.x > 1f);
                                    }
                                    let _e3436 = phi_9391_;
                                    phi_9398_ = _e3436;
                                    if !(_e3436) {
                                        phi_9398_ = (_e3430.y < 0f);
                                    }
                                    let _e3441 = phi_9398_;
                                    phi_9405_ = _e3441;
                                    if !(_e3441) {
                                        phi_9405_ = (_e3430.y > 1f);
                                    }
                                    let _e3446 = phi_9405_;
                                    phi_9412_ = _e3446;
                                    if !(_e3446) {
                                        phi_9412_ = (_e3430.z > 1f);
                                    }
                                    let _e3451 = phi_9412_;
                                    if _e3451 {
                                        phi_11982_ = 1f;
                                        break;
                                    }
                                    let _e3454 = _e3396.xy;
                                    let _e3456 = global.member_23;
                                    let _e3457 = _e3456.zw;
                                    let _e3460 = global.member_25[3u];
                                    let _e3462 = (_e3454 + (_e3430.xy * _e3457));
                                    let _e3464 = global.member_22;
                                    let _e3465 = _e3464.xy;
                                    let _e3466 = (_e3465 * 0.5f);
                                    let _e3467 = (_e3454 + _e3466);
                                    let _e3469 = ((_e3454 + _e3457) - _e3466);
                                    let _e3474 = vec4<f32>(_e3467.x, _e3467.y, _e3469.x, _e3469.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3478 = global.member_25[2u];
                                            let _e3479 = i32(_e3478);
                                            if (_e3479 > 0i) {
                                                let _e3486 = (fract((52.982918f * fract(dot(_e3283, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_11981_ = vec2<f32>(cos(_e3486), sin(_e3486));
                                                phi_11979_ = 0f;
                                                phi_11978_ = 0f;
                                                phi_11977_ = 0i;
                                                loop {
                                                    let _e3493 = phi_11981_;
                                                    let _e3495 = phi_11979_;
                                                    let _e3497 = phi_11978_;
                                                    let _e3499 = phi_11977_;
                                                    local_52 = _e3497;
                                                    local_53 = _e3495;
                                                    if (_e3499 < _e3479) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3503 = ((f32(_e3499) + 0.5f) * (1f / f32(_e3479)));
                                                        let _e3507 = (1f - (0.5f * _e3503));
                                                        let _e3512 = clamp((_e3462 + ((_e3493 * sqrt(_e3503)) * (_e3465 * _e3460))), _e3474.xy, _e3474.zw);
                                                        let _e3517 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3512.x, _e3512.y, _e3430.z).xy, _e3430.z);
                                                        phi_11981_ = vec2<f32>(((_e3493.x * -0.7373688f) - (_e3493.y * 0.6754903f)), ((_e3493.x * 0.6754903f) + (_e3493.y * -0.7373688f)));
                                                        phi_11979_ = (_e3495 + _e3507);
                                                        phi_11978_ = (_e3497 + (_e3507 * _e3517));
                                                        phi_11977_ = (_e3499 + 1i);
                                                    }
                                                }
                                                let _e3532 = local_52;
                                                let _e3534 = local_53;
                                                phi_11980_ = (_e3532 / _e3534);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3539 = global.member_22[2u];
                                                    let _e3540 = i32(_e3539);
                                                    if (_e3540 <= 0i) {
                                                        let _e3544 = clamp(_e3462, _e3474.xy, _e3474.zw);
                                                        let _e3549 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3544.x, _e3544.y, _e3430.z).xy, _e3430.z);
                                                        phi_11976_ = _e3549;
                                                        break;
                                                    }
                                                    let _e3551 = ((_e3462 / _e3465) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3552 = floor(_e3551);
                                                    let _e3553 = (_e3551 - _e3552);
                                                    let _e3555 = (_e3540 == 1i);
                                                    if _e3555 {
                                                        let _e3556 = (_e3553 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3556);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3556);
                                                        let _e3562 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3553) / _e3562) - vec2<f32>(1f, 1f));
                                                        let _e3566 = local_2[1i];
                                                        local_3[1i] = ((_e3553 / _e3566) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3570 = (_e3553 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3570);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3570);
                                                        let _e3578 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3553 * 2f)) / _e3578) - vec2<f32>(2f, 2f));
                                                        let _e3583 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3553) / _e3583);
                                                        let _e3586 = local_2[2i];
                                                        local_3[2i] = ((_e3553 / _e3586) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3591 = select(3i, 2i, _e3555);
                                                    phi_11969_ = 0f;
                                                    phi_11966_ = 0i;
                                                    loop {
                                                        let _e3593 = phi_11969_;
                                                        let _e3595 = phi_11966_;
                                                        local_54 = _e3593;
                                                        if (_e3595 < _e3591) {
                                                            phi_11975_ = _e3593;
                                                            phi_11972_ = 0i;
                                                            loop {
                                                                let _e3598 = phi_11975_;
                                                                let _e3600 = phi_11972_;
                                                                local_66 = _e3598;
                                                                if (_e3600 < _e3591) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3604 = local_3[_e3600][0u];
                                                                    let _e3607 = local_3[_e3595][1u];
                                                                    let _e3613 = clamp((_e3465 * ((_e3552 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3604, _e3607))), _e3474.xy, _e3474.zw);
                                                                    let _e3616 = local_2[_e3600][0u];
                                                                    let _e3619 = local_2[_e3595][1u];
                                                                    let _e3625 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3613.x, _e3613.y, _e3430.z).xy, _e3430.z);
                                                                    phi_11975_ = (_e3598 + ((_e3616 * _e3619) * _e3625));
                                                                    phi_11972_ = (_e3600 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4279 = local_66;
                                                            phi_11969_ = _e4279;
                                                            phi_11966_ = (_e3595 + 1i);
                                                        }
                                                    }
                                                    let _e3631 = local_54;
                                                    phi_11976_ = (_e3631 * select(0.0069444445f, 0.0625f, _e3555));
                                                    break;
                                                }
                                            }
                                            let _e3634 = phi_11976_;
                                            phi_11980_ = _e3634;
                                            break;
                                        }
                                    }
                                    let _e3636 = phi_11980_;
                                    phi_11982_ = _e3636;
                                    break;
                                }
                                let _e3637 = (_e3352 - _e3392);
                                let _e3640 = global.member_21[3u];
                                if (_e3637 >= u32(_e3640)) {
                                    phi_11982_ = 1f;
                                    break;
                                }
                                let _e3645 = global.member_27[_e3637];
                                let _e3648 = global.member_28[_e3637];
                                let _e3650 = _e3645.xyz;
                                let _e3653 = (_e3645.w * length((_e1247 - _e3650)));
                                let _e3656 = global.member_25[0u];
                                let _e3662 = global.member_25[1u];
                                let _e3666 = (((_e1247 + (_e1254 * (_e3653 * _e3656))) + (_e3366 * (_e3653 * _e3662))) - _e3650);
                                let _e3667 = abs(_e3666);
                                let _e3670 = (_e3667.x >= _e3667.y);
                                phi_9484_ = _e3670;
                                if _e3670 {
                                    phi_9484_ = (_e3667.x >= _e3667.z);
                                }
                                let _e3674 = phi_9484_;
                                if _e3674 {
                                    phi_11948_ = select(1i, 0i, (_e3666.x > 0f));
                                    phi_11946_ = _e3667.x;
                                } else {
                                    let _e3679 = (_e3667.y >= _e3667.z);
                                    if _e3679 {
                                        phi_11949_ = select(3i, 2i, (_e3666.y > 0f));
                                    } else {
                                        phi_11949_ = select(5i, 4i, (_e3666.z > 0f));
                                    }
                                    let _e3687 = phi_11949_;
                                    phi_11948_ = _e3687;
                                    phi_11946_ = select(_e3667.z, _e3667.y, _e3679);
                                }
                                let _e3690 = phi_11948_;
                                let _e3692 = phi_11946_;
                                if (_e3692 <= 0f) {
                                    phi_11982_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3695 = local_4[_e3690];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3698 = local_5[_e3690];
                                let _e3703 = global.member_24[2u];
                                let _e3706 = (vec2<f32>(dot(_e3666, _e3695), dot(_e3666, _e3698)) / vec2((_e3692 * _e3703)));
                                let _e3710 = (_e3648.z + (_e3648.w / _e3692));
                                if (_e3710 > 1f) {
                                    phi_11982_ = 1f;
                                    break;
                                }
                                let _e3725 = global.member_24;
                                let _e3726 = _e3725.xy;
                                let _e3728 = (_e3648.xy + (vec2<f32>(f32((_e3690 - (i32(floor((f32(_e3690) / f32(3i)))) * 3i))), f32((_e3690 / 3i))) * _e3726));
                                let _e3738 = global.member_25[3u];
                                let _e3740 = (_e3728 + (vec2<f32>((0.5f + (0.5f * _e3706.x)), (0.5f - (0.5f * _e3706.y))) * _e3726));
                                let _e3742 = global.member_22;
                                let _e3743 = _e3742.xy;
                                let _e3744 = (_e3743 * 0.5f);
                                let _e3745 = (_e3728 + _e3744);
                                let _e3747 = ((_e3728 + _e3726) - _e3744);
                                let _e3752 = vec4<f32>(_e3745.x, _e3745.y, _e3747.x, _e3747.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3756 = global.member_25[2u];
                                        let _e3757 = i32(_e3756);
                                        if (_e3757 > 0i) {
                                            let _e3764 = (fract((52.982918f * fract(dot(_e3283, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11965_ = vec2<f32>(cos(_e3764), sin(_e3764));
                                            phi_11963_ = 0f;
                                            phi_11962_ = 0f;
                                            phi_11961_ = 0i;
                                            loop {
                                                let _e3771 = phi_11965_;
                                                let _e3773 = phi_11963_;
                                                let _e3775 = phi_11962_;
                                                let _e3777 = phi_11961_;
                                                local_55 = _e3775;
                                                local_56 = _e3773;
                                                if (_e3777 < _e3757) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3781 = ((f32(_e3777) + 0.5f) * (1f / f32(_e3757)));
                                                    let _e3785 = (1f - (0.5f * _e3781));
                                                    let _e3790 = clamp((_e3740 + ((_e3771 * sqrt(_e3781)) * (_e3743 * _e3738))), _e3752.xy, _e3752.zw);
                                                    let _e3795 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3790.x, _e3790.y, _e3710).xy, _e3710);
                                                    phi_11965_ = vec2<f32>(((_e3771.x * -0.7373688f) - (_e3771.y * 0.6754903f)), ((_e3771.x * 0.6754903f) + (_e3771.y * -0.7373688f)));
                                                    phi_11963_ = (_e3773 + _e3785);
                                                    phi_11962_ = (_e3775 + (_e3785 * _e3795));
                                                    phi_11961_ = (_e3777 + 1i);
                                                }
                                            }
                                            let _e3810 = local_55;
                                            let _e3812 = local_56;
                                            phi_11964_ = (_e3810 / _e3812);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3817 = global.member_22[2u];
                                                let _e3818 = i32(_e3817);
                                                if (_e3818 <= 0i) {
                                                    let _e3822 = clamp(_e3740, _e3752.xy, _e3752.zw);
                                                    let _e3827 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3822.x, _e3822.y, _e3710).xy, _e3710);
                                                    phi_11960_ = _e3827;
                                                    break;
                                                }
                                                let _e3829 = ((_e3740 / _e3743) + vec2<f32>(0.5f, 0.5f));
                                                let _e3830 = floor(_e3829);
                                                let _e3831 = (_e3829 - _e3830);
                                                let _e3833 = (_e3818 == 1i);
                                                if _e3833 {
                                                    let _e3834 = (_e3831 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3834);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3834);
                                                    let _e3840 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3831) / _e3840) - vec2<f32>(1f, 1f));
                                                    let _e3844 = local[1i];
                                                    local_1[1i] = ((_e3831 / _e3844) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3848 = (_e3831 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3848);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3848);
                                                    let _e3856 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3831 * 2f)) / _e3856) - vec2<f32>(2f, 2f));
                                                    let _e3861 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3831) / _e3861);
                                                    let _e3864 = local[2i];
                                                    local_1[2i] = ((_e3831 / _e3864) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3869 = select(3i, 2i, _e3833);
                                                phi_11953_ = 0f;
                                                phi_11950_ = 0i;
                                                loop {
                                                    let _e3871 = phi_11953_;
                                                    let _e3873 = phi_11950_;
                                                    local_57 = _e3871;
                                                    if (_e3873 < _e3869) {
                                                        phi_11959_ = _e3871;
                                                        phi_11956_ = 0i;
                                                        loop {
                                                            let _e3876 = phi_11959_;
                                                            let _e3878 = phi_11956_;
                                                            local_67 = _e3876;
                                                            if (_e3878 < _e3869) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3882 = local_1[_e3878][0u];
                                                                let _e3885 = local_1[_e3873][1u];
                                                                let _e3891 = clamp((_e3743 * ((_e3830 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3882, _e3885))), _e3752.xy, _e3752.zw);
                                                                let _e3894 = local[_e3878][0u];
                                                                let _e3897 = local[_e3873][1u];
                                                                let _e3903 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3891.x, _e3891.y, _e3710).xy, _e3710);
                                                                phi_11959_ = (_e3876 + ((_e3894 * _e3897) * _e3903));
                                                                phi_11956_ = (_e3878 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4298 = local_67;
                                                        phi_11953_ = _e4298;
                                                        phi_11950_ = (_e3873 + 1i);
                                                    }
                                                }
                                                let _e3909 = local_57;
                                                phi_11960_ = (_e3909 * select(0.0069444445f, 0.0625f, _e3833));
                                                break;
                                            }
                                        }
                                        let _e3912 = phi_11960_;
                                        phi_11964_ = _e3912;
                                        break;
                                    }
                                }
                                let _e3914 = phi_11964_;
                                phi_11982_ = _e3914;
                                break;
                            }
                        }
                        let _e3916 = phi_11982_;
                        phi_12062_ = (_e3387 * _e3916);
                    }
                    let _e3919 = phi_12062_;
                    let _e3921 = normalize((_e3366 + _e1249));
                    let _e3923 = clamp(dot(_e1239, _e3366), 0f, 1f);
                    let _e3925 = clamp(dot(_e1239, _e3921), 0f, 1f);
                    let _e3931 = (_e2809 + (_e2846 * pow((1f - clamp(dot(_e1249, _e3921), 0f, 1f)), 5f)));
                    let _e3934 = (((_e3925 * _e3925) * _e2851) + 1f);
                    local_65 = (_e3334 + (((((vec3<f32>(1f, 1f, 1f) - _e3931) * _e2807) + ((_e3931 * ((_e2849 / ((3.1415927f * _e3934) * _e3934)) * (0.5f / max(((_e3923 * _e2861) + (_e2841 * sqrt((((_e3923 * _e3923) * _e2858) + _e2849)))), 0.00001f)))) * 3.1415927f)) * _e3923) * _e3919));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4265 = local_65;
                    phi_12064_ = _e4265;
                    phi_11945_ = (_e3336 + bitcast<u32>(1i));
                }
            }
            let _e4309 = local_68;
            phi_12119_ = _e4309;
        }
        let _e3959 = phi_12119_;
        phi_12116_ = _e3959;
    }
    let _e3961 = phi_12116_;
    let _e3964 = global_8.member_1[1u];
    let _e3968 = global_8.member_5;
    let _e3970 = textureSample(global_31, global_5, _e264);
    let _e3973 = global_28;
    let _e3978 = global_30[2u];
    let _e3982 = -(length(_e1248));
    let _e3985 = global.member_7[3u];
    let _e3991 = global.member_9[3u];
    phi_12165_ = (1f - exp((_e3982 * _e3985)));
    if (_e3991 != 0f) {
        let _e3995 = (_e3991 * (_e1247 - _e1246).y);
        if (abs(_e3995) < 0.0001f) {
            phi_12162_ = (1f - (0.5f * _e3995));
        } else {
            phi_12162_ = ((1f - exp(min(-(_e3995), 60f))) / _e3995);
        }
        let _e4006 = phi_12162_;
        let _e4010 = global.member_6[1u];
        let _e4013 = global.member_6[3u];
        phi_12165_ = (1f - exp(((_e3982 * (_e3985 * exp(min((-(_e3991) * (_e4010 - _e4013)), 30f)))) * _e4006)));
    }
    let _e4024 = phi_12165_;
    let _e4026 = global.member_7;
    let _e4029 = mix((mix(_e3961, _e1889, vec3(_e3964)) + (((_e3968.xyz * _e3970.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3973.yzw)) * _e3978)), _e4026.xyz, vec3(_e4024));
    let _e4032 = global.member_33[3u];
    phi_12166_ = _e4029;
    if (_e4032 > 0.5f) {
        phi_12166_ = (_e4029 / (vec3<f32>(1f, 1f, 1f) + _e4029));
    }
    let _e4037 = phi_12166_;
    global_32 = vec4<f32>(_e4037.x, _e4037.y, _e4037.z, (((_e432 * _e435) * _e422.w) * _e443));
    let _e4042 = global_34;
    let _e4043 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4043.w <= 0f) {
                phi_12167_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12167_ = (((_e4043.xy / vec2(_e4043.w)) - (_e4042.xy / vec2(_e4042.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4057 = phi_12167_;
    global_33 = _e4057;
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

// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: c36c2c46dc0ea479
// glsl-fnv1a64: 8ca1a5e24f97303a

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
var<private> global_26: bool;
var<private> global_27: vec4<f32>;
@group(2) @binding(10) 
var global_28: texture_2d<f32>;
@group(2) @binding(13) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
var<private> global_31: vec2<f32>;
var<private> global_32: vec4<f32>;
var<private> global_33: vec4<f32>;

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
    var phi_10778_: vec2<f32>;
    var phi_10779_: vec2<f32>;
    var phi_10780_: vec2<f32>;
    var phi_10781_: vec2<f32>;
    var phi_10782_: vec2<f32>;
    var phi_10783_: vec2<f32>;
    var phi_10784_: vec2<f32>;
    var phi_10785_: vec2<f32>;
    var phi_10786_: vec2<f32>;
    var phi_10787_: vec4<f32>;
    var phi_10788_: vec4<f32>;
    var phi_10789_: vec4<f32>;
    var phi_10960_: vec4<f32>;
    var phi_10938_: vec2<f32>;
    var phi_10911_: vec4<f32>;
    var phi_10891_: vec2<f32>;
    var phi_10866_: vec4<f32>;
    var phi_10847_: vec2<f32>;
    var phi_10828_: vec3<f32>;
    var phi_10808_: vec3<f32>;
    var phi_10790_: vec4<f32>;
    var phi_10793_: vec3<f32>;
    var phi_10791_: f32;
    var local_22: vec3<f32>;
    var phi_11677_: vec2<f32>;
    var phi_11612_: f32;
    var phi_11103_: vec3<f32>;
    var phi_10796_: vec3<f32>;
    var phi_10823_: vec3<f32>;
    var phi_11504_: vec4<f32>;
    var phi_10805_: vec3<f32>;
    var phi_10797_: vec3<f32>;
    var phi_10878_: vec2<f32>;
    var phi_10879_: vec3<f32>;
    var phi_10929_: vec3<f32>;
    var phi_10922_: vec2<f32>;
    var phi_10923_: vec3<f32>;
    var phi_10978_: vec3<f32>;
    var phi_10971_: vec2<f32>;
    var phi_10972_: vec3<f32>;
    var phi_10979_: vec3<f32>;
    var phi_10799_: vec2<f32>;
    var phi_10800_: vec3<f32>;
    var phi_10985_: vec3<f32>;
    var phi_10984_: vec3<f32>;
    var phi_10983_: vec3<f32>;
    var phi_10980_: f32;
    var phi_3262_: bool;
    var phi_11754_: vec3<f32>;
    var phi_10986_: i32;
    var phi_5745_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_10988_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_5935_: bool;
    var phi_5942_: bool;
    var phi_5949_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11005_: vec2<f32>;
    var phi_11003_: f32;
    var phi_11002_: f32;
    var phi_11001_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_10993_: f32;
    var phi_10990_: i32;
    var phi_10999_: f32;
    var phi_10996_: i32;
    var local_33: f32;
    var phi_11000_: f32;
    var phi_11004_: f32;
    var phi_11006_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11017_: f32;
    var phi_6414_: bool;
    var phi_6421_: bool;
    var phi_6428_: bool;
    var local_38: f32;
    var phi_11035_: vec2<f32>;
    var phi_11033_: f32;
    var phi_11032_: f32;
    var phi_11031_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11023_: f32;
    var phi_11020_: i32;
    var phi_11029_: f32;
    var phi_11026_: i32;
    var local_41: f32;
    var phi_11030_: f32;
    var phi_11034_: f32;
    var phi_11036_: f32;
    var phi_11062_: f32;
    var phi_11059_: vec3<f32>;
    var phi_11061_: f32;
    var phi_11058_: vec3<f32>;
    var phi_11064_: vec3<f32>;
    var phi_11063_: f32;
    var phi_11807_: f32;
    var phi_11735_: vec3<f32>;
    var phi_11362_: vec4<f32>;
    var phi_11448_: vec4<f32>;
    var phi_11449_: vec4<f32>;
    var phi_11450_: vec4<f32>;
    var phi_11451_: f32;
    var phi_11476_: vec4<f32>;
    var phi_11488_: vec4<f32>;
    var phi_11489_: vec4<f32>;
    var phi_11490_: vec4<f32>;
    var phi_11549_: f32;
    var phi_11909_: f32;
    var phi_12088_: vec3<f32>;
    var phi_12087_: i32;
    var local_42: vec3<f32>;
    var phi_12089_: vec3<f32>;
    var phi_12099_: vec3<f32>;
    var phi_12096_: u32;
    var phi_7337_: bool;
    var phi_7344_: bool;
    var phi_7351_: bool;
    var phi_7358_: bool;
    var phi_12184_: vec2<f32>;
    var phi_12182_: f32;
    var phi_12181_: f32;
    var phi_12180_: i32;
    var local_43: f32;
    var local_44: f32;
    var phi_12172_: f32;
    var phi_12169_: i32;
    var phi_12178_: f32;
    var phi_12175_: i32;
    var local_45: f32;
    var phi_12179_: f32;
    var phi_12183_: f32;
    var phi_7430_: bool;
    var phi_12152_: i32;
    var phi_12151_: i32;
    var phi_12149_: f32;
    var phi_12168_: vec2<f32>;
    var phi_12166_: f32;
    var phi_12165_: f32;
    var phi_12164_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_12156_: f32;
    var phi_12153_: i32;
    var phi_12162_: f32;
    var phi_12159_: i32;
    var local_48: f32;
    var phi_12163_: f32;
    var phi_12167_: f32;
    var phi_12185_: f32;
    var phi_12251_: vec3<f32>;
    var phi_12098_: vec3<f32>;
    var phi_11579_: vec4<f32>;
    var phi_11593_: vec4<f32>;
    var phi_11594_: vec4<f32>;
    var phi_11595_: vec4<f32>;
    var phi_11744_: f32;
    var phi_11726_: f32;
    var phi_11792_: vec3<f32>;
    var phi_11791_: vec3<f32>;
    var phi_11796_: f32;
    var phi_11795_: f32;
    var phi_11923_: vec3<f32>;
    var phi_11827_: vec3<f32>;
    var phi_11826_: i32;
    var local_49: vec3<f32>;
    var phi_11830_: i32;
    var phi_11831_: i32;
    var phi_11837_: i32;
    var phi_11838_: i32;
    var phi_11881_: vec3<f32>;
    var phi_11869_: vec2<f32>;
    var phi_11845_: vec3<f32>;
    var phi_3775_: bool;
    var phi_11865_: f32;
    var phi_11864_: vec3<f32>;
    var phi_11863_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_11866_: vec3<f32>;
    var phi_11890_: vec3<f32>;
    var phi_12045_: vec3<f32>;
    var phi_11926_: u32;
    var phi_9372_: bool;
    var phi_9379_: bool;
    var phi_9386_: bool;
    var phi_9393_: bool;
    var phi_11962_: vec2<f32>;
    var phi_11960_: f32;
    var phi_11959_: f32;
    var phi_11958_: i32;
    var local_52: f32;
    var local_53: f32;
    var phi_11950_: f32;
    var phi_11947_: i32;
    var phi_11956_: f32;
    var phi_11953_: i32;
    var local_54: f32;
    var phi_11957_: f32;
    var phi_11961_: f32;
    var phi_9465_: bool;
    var phi_11930_: i32;
    var phi_11929_: i32;
    var phi_11927_: f32;
    var phi_11946_: vec2<f32>;
    var phi_11944_: f32;
    var phi_11943_: f32;
    var phi_11942_: i32;
    var local_55: f32;
    var local_56: f32;
    var phi_11934_: f32;
    var phi_11931_: i32;
    var phi_11940_: f32;
    var phi_11937_: i32;
    var local_57: f32;
    var phi_11941_: f32;
    var phi_11945_: f32;
    var phi_11963_: f32;
    var phi_12043_: vec3<f32>;
    var phi_12100_: vec3<f32>;
    var phi_12097_: vec3<f32>;
    var phi_12143_: f32;
    var phi_12146_: f32;
    var phi_12147_: vec3<f32>;
    var phi_12148_: vec2<f32>;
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

    let _e246 = global_8.member_2;
    let _e248 = global_23;
    let _e252 = global_8.member_2[2u];
    let _e255 = global_8.member_3;
    let _e260 = global_8.member_3[2u];
    let _e262 = vec2<f32>((dot(_e246.xy, _e248) + _e252), (dot(_e255.xy, _e248) + _e260));
    let _e265 = global_8.member_7[0u];
    let _e266 = (_e265 > 0f);
    if _e266 {
        let _e269 = global_8.member_7[1u];
        let _e270 = global_12;
        let _e271 = global_13;
        let _e272 = global_14;
        let _e275 = global_9;
        let _e278 = normalize((transpose(mat3x3<f32>(_e270, _e271, _e272)) * normalize(_e275)));
        let _e281 = max((abs(_e278) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e282 = (_e281 * _e281);
        let _e290 = (_e282 / vec3(max(((_e282.x + _e282.y) + _e282.z), 0.00000001f)));
        let _e291 = global_11;
        let _e292 = (_e291 * _e265);
        let _e293 = dpdx(_e291);
        let _e294 = (_e293 * _e265);
        let _e295 = dpdy(_e291);
        let _e296 = (_e295 * _e265);
        let _e298 = global_8.member_7;
        let _e299 = _e298.zw;
        let _e302 = ((_e269 > 0.5f) && (_e269 < 1.5f));
        if _e302 {
            phi_10778_ = _e292.yz;
        } else {
            phi_10778_ = vec2<f32>(_e292.z, -(_e292.y));
        }
        let _e309 = phi_10778_;
        let _e310 = (_e309 + _e299);
        let _e311 = (_e269 > 1.5f);
        if _e311 {
            phi_10779_ = _e292.zx;
        } else {
            phi_10779_ = _e292.xz;
        }
        let _e315 = phi_10779_;
        let _e316 = (_e315 + _e299);
        if _e302 {
            phi_10780_ = _e292.yx;
        } else {
            phi_10780_ = vec2<f32>(_e292.x, -(_e292.y));
        }
        let _e323 = phi_10780_;
        let _e324 = (_e323 + _e299);
        if _e302 {
            phi_10781_ = _e294.yz;
        } else {
            phi_10781_ = vec2<f32>(_e294.z, -(_e294.y));
        }
        let _e331 = phi_10781_;
        if _e302 {
            phi_10782_ = _e296.yz;
        } else {
            phi_10782_ = vec2<f32>(_e296.z, -(_e296.y));
        }
        let _e338 = phi_10782_;
        let _e343 = vec4<f32>(_e331.x, _e331.y, _e338.x, _e338.y);
        if _e311 {
            phi_10783_ = _e294.zx;
        } else {
            phi_10783_ = _e294.xz;
        }
        let _e347 = phi_10783_;
        if _e311 {
            phi_10784_ = _e296.zx;
        } else {
            phi_10784_ = _e296.xz;
        }
        let _e351 = phi_10784_;
        let _e356 = vec4<f32>(_e347.x, _e347.y, _e351.x, _e351.y);
        if _e302 {
            phi_10785_ = _e294.yx;
        } else {
            phi_10785_ = vec2<f32>(_e294.x, -(_e294.y));
        }
        let _e363 = phi_10785_;
        if _e302 {
            phi_10786_ = _e296.yx;
        } else {
            phi_10786_ = vec2<f32>(_e296.x, -(_e296.y));
        }
        let _e370 = phi_10786_;
        let _e375 = vec4<f32>(_e363.x, _e363.y, _e370.x, _e370.y);
        phi_10787_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e290.x > 0f) {
            let _e380 = textureSampleGrad(global_24, global_5, _e310, _e343.xy, _e343.zw);
            phi_10787_ = (_e380 * _e290.x);
        }
        let _e383 = phi_10787_;
        phi_10788_ = _e383;
        if (_e290.y > 0f) {
            let _e388 = textureSampleGrad(global_24, global_5, _e316, _e356.xy, _e356.zw);
            phi_10788_ = (_e383 + (_e388 * _e290.y));
        }
        let _e392 = phi_10788_;
        phi_10789_ = _e392;
        if (_e290.z > 0f) {
            let _e397 = textureSampleGrad(global_24, global_5, _e324, _e375.xy, _e375.zw);
            phi_10789_ = (_e392 + (_e397 * _e290.z));
        }
        let _e401 = phi_10789_;
        phi_10960_ = _e375;
        phi_10938_ = _e324;
        phi_10911_ = _e356;
        phi_10891_ = _e316;
        phi_10866_ = _e343;
        phi_10847_ = _e310;
        phi_10828_ = _e290;
        phi_10808_ = _e278;
        phi_10790_ = _e401;
    } else {
        let _e402 = textureSample(global_24, global_5, _e262);
        phi_10960_ = vec4<f32>();
        phi_10938_ = vec2<f32>();
        phi_10911_ = vec4<f32>();
        phi_10891_ = vec2<f32>();
        phi_10866_ = vec4<f32>();
        phi_10847_ = vec2<f32>();
        phi_10828_ = vec3<f32>();
        phi_10808_ = vec3<f32>();
        phi_10790_ = _e402;
    }
    let _e404 = phi_10960_;
    let _e406 = phi_10938_;
    let _e408 = phi_10911_;
    let _e410 = phi_10891_;
    let _e412 = phi_10866_;
    let _e414 = phi_10847_;
    let _e416 = phi_10828_;
    let _e418 = phi_10808_;
    let _e420 = phi_10790_;
    let _e421 = global_25;
    let _e422 = _e421.xyz;
    let _e424 = global_8.member;
    let _e427 = _e420.xyz;
    let _e428 = ((_e422 * _e424.xyz) * _e427);
    let _e430 = global_25[3u];
    let _e433 = global_8.member[3u];
    let _e439 = global_8.member_1[0u];
    phi_10793_ = _e428;
    if (_e439 > 0.5f) {
        let _e441 = global_17;
        let _e444 = floor((_e441.xz * vec2<f32>(0.5f, 0.5f)));
        let _e448 = abs((_e444.x + _e444.y));
        phi_10793_ = (_e428 * select(0.75f, 1f, ((_e448 - (floor((_e448 / 2f)) * 2f)) < 0.5f)));
    }
    let _e457 = phi_10793_;
    let _e460 = global_8.member_3[3u];
    phi_11677_ = vec2<f32>(0f, 0f);
    phi_11612_ = 0f;
    phi_11103_ = _e457;
    if (_e460 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e465 = global_8.member_2[3u];
                let _e467 = vec4<f32>(_e465, _e460, 0f, 0f).xyy;
                let _e469 = floor((_e467 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e471 = (_e467 - (_e469 * 65536f));
                let _e473 = floor((_e471 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e475 = (_e471 - (_e473 * 256f));
                let _e487 = (_e469.y - 128f);
                let _e494 = (floor((_e487 * 0.03125f)) * 0.33333334f);
                let _e498 = global_9;
                let _e499 = normalize(_e498);
                let _e500 = global_10;
                let _e501 = _e500.xyz;
                let _e502 = dot(_e499, _e501);
                let _e508 = ((_e502 / max(length((_e501 - (_e499 * _e502))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e475.x, _e473.x, _e469.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_58 = (vec2<f32>(_e475.y, _e473.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e508) < -2f) {
                    phi_10791_ = 0f;
                    break;
                }
                let _e511 = global_11;
                let _e512 = (_e511 * (4f * exp2(((_e487 - (floor((_e487 / 32f)) * 32f)) * 0.33333334f))));
                let _e513 = floor(_e512);
                let _e514 = (_e512 - _e513);
                let _e518 = ((_e514 * _e514) * (vec3<f32>(3f, 3f, 3f) - (_e514 * 2f)));
                let _e520 = bitcast<vec3<u32>>(vec3<i32>(_e513));
                let _e529 = ((((_e520.x * 1597334677u) ^ (_e520.y * 3812015801u)) ^ (_e520.z * 2798796415u)) * 1597334677u);
                let _e538 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(1f, 0f, 0f))));
                let _e547 = ((((_e538.x * 1597334677u) ^ (_e538.y * 3812015801u)) ^ (_e538.z * 2798796415u)) * 1597334677u);
                let _e558 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(0f, 1f, 0f))));
                let _e567 = ((((_e558.x * 1597334677u) ^ (_e558.y * 3812015801u)) ^ (_e558.z * 2798796415u)) * 1597334677u);
                let _e576 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(1f, 1f, 0f))));
                let _e585 = ((((_e576.x * 1597334677u) ^ (_e576.y * 3812015801u)) ^ (_e576.z * 2798796415u)) * 1597334677u);
                let _e597 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(0f, 0f, 1f))));
                let _e606 = ((((_e597.x * 1597334677u) ^ (_e597.y * 3812015801u)) ^ (_e597.z * 2798796415u)) * 1597334677u);
                let _e615 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(1f, 0f, 1f))));
                let _e624 = ((((_e615.x * 1597334677u) ^ (_e615.y * 3812015801u)) ^ (_e615.z * 2798796415u)) * 1597334677u);
                let _e634 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(0f, 1f, 1f))));
                let _e643 = ((((_e634.x * 1597334677u) ^ (_e634.y * 3812015801u)) ^ (_e634.z * 2798796415u)) * 1597334677u);
                let _e652 = bitcast<vec3<u32>>(vec3<i32>((_e513 + vec3<f32>(1f, 1f, 1f))));
                let _e661 = ((((_e652.x * 1597334677u) ^ (_e652.y * 3812015801u)) ^ (_e652.z * 2798796415u)) * 1597334677u);
                let _e674 = ((_e512 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e675 = floor(_e674);
                let _e676 = (_e674 - _e675);
                let _e680 = ((_e676 * _e676) * (vec3<f32>(3f, 3f, 3f) - (_e676 * 2f)));
                let _e682 = bitcast<vec3<u32>>(vec3<i32>(_e675));
                let _e691 = ((((_e682.x * 1597334677u) ^ (_e682.y * 3812015801u)) ^ (_e682.z * 2798796415u)) * 1597334677u);
                let _e700 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(1f, 0f, 0f))));
                let _e709 = ((((_e700.x * 1597334677u) ^ (_e700.y * 3812015801u)) ^ (_e700.z * 2798796415u)) * 1597334677u);
                let _e720 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(0f, 1f, 0f))));
                let _e729 = ((((_e720.x * 1597334677u) ^ (_e720.y * 3812015801u)) ^ (_e720.z * 2798796415u)) * 1597334677u);
                let _e738 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(1f, 1f, 0f))));
                let _e747 = ((((_e738.x * 1597334677u) ^ (_e738.y * 3812015801u)) ^ (_e738.z * 2798796415u)) * 1597334677u);
                let _e759 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(0f, 0f, 1f))));
                let _e768 = ((((_e759.x * 1597334677u) ^ (_e759.y * 3812015801u)) ^ (_e759.z * 2798796415u)) * 1597334677u);
                let _e777 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(1f, 0f, 1f))));
                let _e786 = ((((_e777.x * 1597334677u) ^ (_e777.y * 3812015801u)) ^ (_e777.z * 2798796415u)) * 1597334677u);
                let _e796 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(0f, 1f, 1f))));
                let _e805 = ((((_e796.x * 1597334677u) ^ (_e796.y * 3812015801u)) ^ (_e796.z * 2798796415u)) * 1597334677u);
                let _e814 = bitcast<vec3<u32>>(vec3<i32>((_e675 + vec3<f32>(1f, 1f, 1f))));
                let _e823 = ((((_e814.x * 1597334677u) ^ (_e814.y * 3812015801u)) ^ (_e814.z * 2798796415u)) * 1597334677u);
                let _e836 = mix(0.45f, 0.05f, _e494);
                phi_10791_ = smoothstep(-(_e836), _e836, ((_e508 + -24.45f) + ((((mix(mix(mix((f32(((_e529 ^ (_e529 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e547 ^ (_e547 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e518.x), mix((f32(((_e567 ^ (_e567 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e585 ^ (_e585 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e518.x), _e518.y), mix(mix((f32(((_e606 ^ (_e606 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e624 ^ (_e624 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e518.x), mix((f32(((_e643 ^ (_e643 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e661 ^ (_e661 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e518.x), _e518.y), _e518.z) * 0.65f) + (mix(mix(mix((f32(((_e691 ^ (_e691 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e709 ^ (_e709 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e680.x), mix((f32(((_e729 ^ (_e729 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e747 ^ (_e747 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e680.x), _e680.y), mix(mix((f32(((_e768 ^ (_e768 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e786 ^ (_e786 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e680.x), mix((f32(((_e805 ^ (_e805 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e823 ^ (_e823 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e680.x), _e680.y), _e680.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e494))));
                break;
            }
        }
        let _e845 = phi_10791_;
        let _e847 = local_22;
        let _e4067 = local_58;
        phi_11677_ = _e4067;
        phi_11612_ = _e845;
        phi_11103_ = mix(_e457, ((_e422 * _e847) * mix(vec3<f32>(1f, 1f, 1f), (_e427 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e845));
    }
    let _e855 = phi_11677_;
    let _e857 = phi_11612_;
    let _e859 = phi_11103_;
    let _e860 = global_9;
    let _e861 = normalize(_e860);
    let _e864 = global_8.member_6[3u];
    let _e865 = (_e864 < -0.5f);
    phi_11504_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_10805_ = _e418;
    phi_10797_ = _e861;
    if _e865 {
        let _e866 = textureSample(global_22, global_5, _e248);
        let _e867 = global_10;
        let _e868 = _e867.xyz;
        let _e871 = (_e868 - (_e861 * dot(_e861, _e868)));
        phi_10796_ = _e861;
        if (dot(_e871, _e871) > 0.000000000001f) {
            let _e874 = normalize(_e871);
            let _e877 = global_10[3u];
            phi_10796_ = normalize((((_e874 * ((_e866.x * 2f) - 1f)) + ((cross(_e861, _e874) * select(1f, -1f, (_e877 < 0f))) * ((_e866.y * 2f) - 1f))) + (_e861 * ((_e866.z * 2f) - 1f))));
        }
        let _e897 = phi_10796_;
        phi_10823_ = _e418;
        if _e266 {
            let _e898 = global_12;
            let _e899 = global_13;
            let _e900 = global_14;
            phi_10823_ = normalize((transpose(mat3x3<f32>(_e898, _e899, _e900)) * _e897));
        }
        let _e906 = phi_10823_;
        phi_11504_ = _e866;
        phi_10805_ = _e906;
        phi_10797_ = _e897;
    }
    let _e908 = phi_11504_;
    let _e910 = phi_10805_;
    let _e912 = phi_10797_;
    let _e915 = global_8.member_6[1u];
    let _e916 = (_e915 > 0.5f);
    if (_e916 && _e266) {
        let _e920 = global_8.member_7[1u];
        let _e923 = ((_e920 > 0.5f) && (_e920 < 1.5f));
        let _e925 = sign((_e910 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_10929_ = vec3<f32>(0f, 0f, 0f);
        if (_e416.x > 0f) {
            let _e928 = vec3(_e923);
            let _e929 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e928);
            let _e930 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e928);
            let _e932 = vec3<f32>(_e925.x, 0f, 0f);
            let _e935 = textureSampleGrad(global_15, global_5, _e414, _e412.xy, _e412.zw);
            let _e938 = global_8.member_6[2u];
            if (_e938 > 0.5f) {
                if (_e938 > 1.5f) {
                    phi_10878_ = _e935.xw;
                } else {
                    phi_10878_ = _e935.xy;
                }
                let _e944 = phi_10878_;
                let _e946 = ((_e944 * 2f) - vec2<f32>(1f, 1f));
                phi_10879_ = vec3<f32>(_e946.x, _e946.y, sqrt(clamp((1f - dot(_e946, _e946)), 0f, 1f)));
            } else {
                phi_10879_ = ((_e935.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e958 = phi_10879_;
            let _e961 = global_8.member_4[2u];
            let _e963 = (_e958.xy * _e961);
            let _e968 = vec3<f32>(_e963.x, _e958.y, _e958.z);
            let _e978 = (vec3<f32>(dot(_e910, _e929), dot(_e910, _e930), dot(_e910, _e932)) + vec3<f32>(0f, 0f, 1f));
            let _e979 = (vec3<f32>(_e968.x, _e963.y, _e968.z) * vec3<f32>(-1f, -1f, 1f));
            let _e985 = (((_e978 * dot(_e978, _e979)) / vec3(_e978.z)) - _e979);
            phi_10929_ = ((((_e929 * _e985.x) + (_e930 * _e985.y)) + (_e932 * _e985.z)) * _e416.x);
        }
        let _e996 = phi_10929_;
        phi_10978_ = _e996;
        if (_e416.y > 0f) {
            let _e1000 = vec3((_e920 > 1.5f));
            let _e1001 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1000);
            let _e1002 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1000);
            let _e1004 = vec3<f32>(0f, _e925.y, 0f);
            let _e1007 = textureSampleGrad(global_15, global_5, _e410, _e408.xy, _e408.zw);
            let _e1010 = global_8.member_6[2u];
            if (_e1010 > 0.5f) {
                if (_e1010 > 1.5f) {
                    phi_10922_ = _e1007.xw;
                } else {
                    phi_10922_ = _e1007.xy;
                }
                let _e1016 = phi_10922_;
                let _e1018 = ((_e1016 * 2f) - vec2<f32>(1f, 1f));
                phi_10923_ = vec3<f32>(_e1018.x, _e1018.y, sqrt(clamp((1f - dot(_e1018, _e1018)), 0f, 1f)));
            } else {
                phi_10923_ = ((_e1007.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1030 = phi_10923_;
            let _e1033 = global_8.member_4[2u];
            let _e1035 = (_e1030.xy * _e1033);
            let _e1040 = vec3<f32>(_e1035.x, _e1030.y, _e1030.z);
            let _e1050 = (vec3<f32>(dot(_e910, _e1001), dot(_e910, _e1002), dot(_e910, _e1004)) + vec3<f32>(0f, 0f, 1f));
            let _e1051 = (vec3<f32>(_e1040.x, _e1035.y, _e1040.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1057 = (((_e1050 * dot(_e1050, _e1051)) / vec3(_e1050.z)) - _e1051);
            phi_10978_ = (_e996 + ((((_e1001 * _e1057.x) + (_e1002 * _e1057.y)) + (_e1004 * _e1057.z)) * _e416.y));
        }
        let _e1069 = phi_10978_;
        phi_10979_ = _e1069;
        if (_e416.z > 0f) {
            let _e1072 = vec3(_e923);
            let _e1073 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1072);
            let _e1074 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1072);
            let _e1076 = vec3<f32>(0f, 0f, _e925.z);
            let _e1079 = textureSampleGrad(global_15, global_5, _e406, _e404.xy, _e404.zw);
            let _e1082 = global_8.member_6[2u];
            if (_e1082 > 0.5f) {
                if (_e1082 > 1.5f) {
                    phi_10971_ = _e1079.xw;
                } else {
                    phi_10971_ = _e1079.xy;
                }
                let _e1088 = phi_10971_;
                let _e1090 = ((_e1088 * 2f) - vec2<f32>(1f, 1f));
                phi_10972_ = vec3<f32>(_e1090.x, _e1090.y, sqrt(clamp((1f - dot(_e1090, _e1090)), 0f, 1f)));
            } else {
                phi_10972_ = ((_e1079.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1102 = phi_10972_;
            let _e1105 = global_8.member_4[2u];
            let _e1107 = (_e1102.xy * _e1105);
            let _e1112 = vec3<f32>(_e1107.x, _e1102.y, _e1102.z);
            let _e1122 = (vec3<f32>(dot(_e910, _e1073), dot(_e910, _e1074), dot(_e910, _e1076)) + vec3<f32>(0f, 0f, 1f));
            let _e1123 = (vec3<f32>(_e1112.x, _e1107.y, _e1112.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1129 = (((_e1122 * dot(_e1122, _e1123)) / vec3(_e1122.z)) - _e1123);
            phi_10979_ = (_e1069 + ((((_e1073 * _e1129.x) + (_e1074 * _e1129.y)) + (_e1076 * _e1129.z)) * _e416.z));
        }
        let _e1141 = phi_10979_;
        let _e1142 = global_12;
        let _e1143 = global_13;
        let _e1144 = global_14;
        let _e1147 = cross(_e1142, _e1143);
        phi_10983_ = normalize(((mat3x3<f32>(cross(_e1143, _e1144), cross(_e1144, _e1142), _e1147) * _e1141) * select(1f, -1f, (dot(_e1147, _e1144) < 0f))));
    } else {
        phi_10984_ = _e912;
        if _e916 {
            let _e1155 = global_10;
            let _e1156 = _e1155.xyz;
            let _e1159 = (_e1156 - (_e912 * dot(_e912, _e1156)));
            phi_10985_ = _e912;
            if (dot(_e1159, _e1159) > 0.000000000001f) {
                let _e1162 = normalize(_e1159);
                let _e1165 = global_10[3u];
                let _e1169 = textureSample(global_15, global_5, _e262);
                let _e1172 = global_8.member_6[2u];
                if (_e1172 > 0.5f) {
                    if (_e1172 > 1.5f) {
                        phi_10799_ = _e1169.xw;
                    } else {
                        phi_10799_ = _e1169.xy;
                    }
                    let _e1178 = phi_10799_;
                    let _e1180 = ((_e1178 * 2f) - vec2<f32>(1f, 1f));
                    phi_10800_ = vec3<f32>(_e1180.x, _e1180.y, sqrt(clamp((1f - dot(_e1180, _e1180)), 0f, 1f)));
                } else {
                    phi_10800_ = ((_e1169.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1192 = phi_10800_;
                let _e1195 = global_8.member_4[2u];
                let _e1197 = (_e1192.xy * _e1195);
                phi_10985_ = normalize((((_e1162 * _e1197.x) + ((cross(_e912, _e1162) * select(1f, -1f, (_e1165 < 0f))) * _e1197.y)) + (_e912 * _e1192.z)));
            }
            let _e1208 = phi_10985_;
            phi_10984_ = _e1208;
        }
        let _e1210 = phi_10984_;
        phi_10983_ = _e1210;
    }
    let _e1212 = phi_10983_;
    let _e1215 = global_8.member_5[3u];
    let _e1216 = (_e1215 > 0.5f);
    if _e1216 {
        let _e1219 = global_8.member_1[2u];
        phi_10980_ = clamp(_e1219, 0f, 1f);
    } else {
        phi_10980_ = 0f;
    }
    let _e1222 = phi_10980_;
    phi_3262_ = _e1216;
    if _e1216 {
        let _e1223 = global_26;
        phi_3262_ = !(_e1223);
    }
    let _e1226 = phi_3262_;
    phi_11754_ = _e1212;
    if (_e1226 && (_e1222 <= 0f)) {
        phi_11754_ = -(_e1212);
    }
    let _e1231 = phi_11754_;
    let _e1233 = global.member_4;
    let _e1235 = normalize(_e1233.xyz);
    let _e1237 = global.member_6;
    let _e1238 = _e1237.xyz;
    let _e1239 = global_17;
    let _e1240 = (_e1238 - _e1239);
    let _e1241 = normalize(_e1240);
    let _e1243 = normalize((_e1235 + _e1241));
    let _e1244 = global_26;
    let _e1246 = (_e861 * select(-1f, 1f, _e1244));
    let _e1248 = global_27[0u];
    let _e1249 = (_e1248 > 0.5f);
    let _e1252 = global.member_5[3u];
    phi_11807_ = 1f;
    phi_11735_ = _e859;
    if ((_e1252 > 0.5f) && _e1249) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1258 = global.member_21[0u];
                let _e1259 = i32(_e1258);
                let _e1261 = global.member_20;
                let _e1266 = global.member_20[3u];
                let _e1267 = (dot(_e1261.xyz, _e1239) + _e1266);
                phi_10986_ = 0i;
                loop {
                    let _e1269 = phi_10986_;
                    local_23 = _e1269;
                    local_24 = _e1269;
                    local_25 = _e1269;
                    local_26 = _e1269;
                    local_27 = _e1269;
                    local_28 = _e1269;
                    local_29 = _e1269;
                    local_34 = _e1269;
                    local_35 = _e1269;
                    local_36 = _e1269;
                    let _e1271 = (_e1269 < (_e1259 - 1i));
                    phi_5745_ = _e1271;
                    if _e1271 {
                        let _e1274 = global.member_16[_e1269];
                        phi_5745_ = (_e1267 > _e1274);
                    }
                    let _e1277 = phi_5745_;
                    if _e1277 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_10986_ = (_e1269 + 1i);
                    }
                }
                let _e1281 = local_23;
                let _e1283 = global.member_16[_e1281];
                if (_e1267 > _e1283) {
                    phi_11064_ = vec3<f32>(1f, 1f, 1f);
                    phi_11063_ = 1f;
                    break;
                }
                let _e1285 = dot(_e1246, _e1235);
                let _e1289 = sqrt(max((1f - (_e1285 * _e1285)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1293 = global.member_25[2u];
                        let _e1294 = (_e1293 <= 0f);
                        local_30 = _e1293;
                        local_37 = _e1294;
                        local_38 = _e1293;
                        if _e1294 {
                            let _e1297 = global.member_22[2u];
                            phi_10988_ = _e1297;
                            break;
                        }
                        let _e1300 = global.member_14[0i];
                        let _e1303 = local_24;
                        let _e1305 = global.member_14[_e1303];
                        let _e1325 = global.member_25[3u];
                        phi_10988_ = max((_e1325 * (length(vec3<f32>(_e1305[0].x, _e1305[1].x, _e1305[2].x)) / length(vec3<f32>(_e1300[0].x, _e1300[1].x, _e1300[2].x)))), min(_e1325, 1f));
                        break;
                    }
                }
                let _e1330 = phi_10988_;
                let _e1333 = local_25;
                let _e1335 = global.member_18[_e1333];
                let _e1340 = (_e1239 + (_e1246 * (_e1335 * (1f + (_e1330 * _e1289)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1344 = local_26;
                        let _e1346 = global.member_14[_e1344];
                        let _e1351 = (_e1346 * vec4<f32>(_e1340.x, _e1340.y, _e1340.z, 1f));
                        let _e1353 = (_e1351.x < 0f);
                        phi_5935_ = _e1353;
                        if !(_e1353) {
                            phi_5935_ = (_e1351.x > 1f);
                        }
                        let _e1357 = phi_5935_;
                        phi_5942_ = _e1357;
                        if !(_e1357) {
                            phi_5942_ = (_e1351.y < 0f);
                        }
                        let _e1362 = phi_5942_;
                        phi_5949_ = _e1362;
                        if !(_e1362) {
                            phi_5949_ = (_e1351.y > 1f);
                        }
                        let _e1367 = phi_5949_;
                        if _e1367 {
                            phi_11006_ = 1f;
                            break;
                        }
                        let _e1369 = local_27;
                        let _e1373 = local_28;
                        let _e1379 = global.member_23;
                        let _e1380 = _e1379.xy;
                        let _e1381 = (vec2<f32>(f32((_e1369 & 1i)), f32((_e1373 >> bitcast<u32>(1i)))) * _e1380);
                        let _e1386 = local_29;
                        let _e1388 = global.member_19[_e1386];
                        let _e1389 = (min(_e1351.z, 1f) - _e1388);
                        let _e1392 = (_e1381 + (_e1351.xy * _e1380));
                        let _e1394 = global.member_22;
                        let _e1395 = _e1394.xy;
                        let _e1396 = (_e1395 * 0.5f);
                        let _e1397 = (_e1381 + _e1396);
                        let _e1399 = ((_e1381 + _e1380) - _e1396);
                        let _e1404 = vec4<f32>(_e1397.x, _e1397.y, _e1399.x, _e1399.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1407 = local_30;
                                let _e1408 = i32(_e1407);
                                if (_e1408 > 0i) {
                                    let _e1411 = global_3;
                                    let _e1417 = (fract((52.982918f * fract(dot(_e1411.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11005_ = vec2<f32>(cos(_e1417), sin(_e1417));
                                    phi_11003_ = 0f;
                                    phi_11002_ = 0f;
                                    phi_11001_ = 0i;
                                    loop {
                                        let _e1424 = phi_11005_;
                                        let _e1426 = phi_11003_;
                                        let _e1428 = phi_11002_;
                                        let _e1430 = phi_11001_;
                                        local_31 = _e1428;
                                        local_32 = _e1426;
                                        if (_e1430 < _e1408) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1434 = ((f32(_e1430) + 0.5f) * (1f / f32(_e1408)));
                                            let _e1438 = (1f - (0.5f * _e1434));
                                            let _e1443 = clamp((_e1392 + ((_e1424 * sqrt(_e1434)) * (_e1395 * _e1330))), _e1404.xy, _e1404.zw);
                                            let _e1448 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1443.x, _e1443.y, _e1389).xy, _e1389);
                                            phi_11005_ = vec2<f32>(((_e1424.x * -0.7373688f) - (_e1424.y * 0.6754903f)), ((_e1424.x * 0.6754903f) + (_e1424.y * -0.7373688f)));
                                            phi_11003_ = (_e1426 + _e1438);
                                            phi_11002_ = (_e1428 + (_e1438 * _e1448));
                                            phi_11001_ = (_e1430 + 1i);
                                        }
                                    }
                                    let _e1463 = local_31;
                                    let _e1465 = local_32;
                                    phi_11004_ = (_e1463 / _e1465);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1470 = global.member_22[2u];
                                        let _e1471 = i32(_e1470);
                                        if (_e1471 <= 0i) {
                                            let _e1475 = clamp(_e1392, _e1404.xy, _e1404.zw);
                                            let _e1480 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1475.x, _e1475.y, _e1389).xy, _e1389);
                                            phi_11000_ = _e1480;
                                            break;
                                        }
                                        let _e1482 = ((_e1392 / _e1395) + vec2<f32>(0.5f, 0.5f));
                                        let _e1483 = floor(_e1482);
                                        let _e1484 = (_e1482 - _e1483);
                                        let _e1486 = (_e1471 == 1i);
                                        if _e1486 {
                                            let _e1487 = (_e1484 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1487);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1487);
                                            let _e1493 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1484) / _e1493) - vec2<f32>(1f, 1f));
                                            let _e1497 = local_18[1i];
                                            local_19[1i] = ((_e1484 / _e1497) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1501 = (_e1484 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1501);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1501);
                                            let _e1509 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1484 * 2f)) / _e1509) - vec2<f32>(2f, 2f));
                                            let _e1514 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1484) / _e1514);
                                            let _e1517 = local_18[2i];
                                            local_19[2i] = ((_e1484 / _e1517) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1522 = select(3i, 2i, _e1486);
                                        phi_10993_ = 0f;
                                        phi_10990_ = 0i;
                                        loop {
                                            let _e1524 = phi_10993_;
                                            let _e1526 = phi_10990_;
                                            local_33 = _e1524;
                                            if (_e1526 < _e1522) {
                                                phi_10999_ = _e1524;
                                                phi_10996_ = 0i;
                                                loop {
                                                    let _e1529 = phi_10999_;
                                                    let _e1531 = phi_10996_;
                                                    local_59 = _e1529;
                                                    if (_e1531 < _e1522) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1535 = local_19[_e1531][0u];
                                                        let _e1538 = local_19[_e1526][1u];
                                                        let _e1544 = clamp((_e1395 * ((_e1483 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1535, _e1538))), _e1404.xy, _e1404.zw);
                                                        let _e1547 = local_18[_e1531][0u];
                                                        let _e1550 = local_18[_e1526][1u];
                                                        let _e1556 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1544.x, _e1544.y, _e1389).xy, _e1389);
                                                        phi_10999_ = (_e1529 + ((_e1547 * _e1550) * _e1556));
                                                        phi_10996_ = (_e1531 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4114 = local_59;
                                                phi_10993_ = _e4114;
                                                phi_10990_ = (_e1526 + 1i);
                                            }
                                        }
                                        let _e1562 = local_33;
                                        phi_11000_ = (_e1562 * select(0.0069444445f, 0.0625f, _e1486));
                                        break;
                                    }
                                }
                                let _e1565 = phi_11000_;
                                phi_11004_ = _e1565;
                                break;
                            }
                        }
                        let _e1567 = phi_11004_;
                        phi_11006_ = _e1567;
                        break;
                    }
                }
                let _e1569 = phi_11006_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1571 = local_34;
                let _e1573 = local_20[_e1571];
                let _e1576 = local_35;
                let _e1578 = global.member_17[_e1576];
                phi_11061_ = _e1569;
                phi_11058_ = _e1573;
                if (_e1267 > _e1578) {
                    let _e1582 = ((_e1267 - _e1578) / (_e1283 - _e1578));
                    let _e1584 = local_36;
                    let _e1585 = (_e1584 + 1i);
                    if (_e1585 < _e1259) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1589 = local_37;
                                if _e1589 {
                                    let _e1592 = global.member_22[2u];
                                    phi_11017_ = _e1592;
                                    break;
                                }
                                let _e1595 = global.member_14[0i];
                                let _e1598 = global.member_14[_e1585];
                                let _e1618 = global.member_25[3u];
                                phi_11017_ = max((_e1618 * (length(vec3<f32>(_e1598[0].x, _e1598[1].x, _e1598[2].x)) / length(vec3<f32>(_e1595[0].x, _e1595[1].x, _e1595[2].x)))), min(_e1618, 1f));
                                break;
                            }
                        }
                        let _e1623 = phi_11017_;
                        let _e1626 = global.member_18[_e1585];
                        let _e1631 = (_e1239 + (_e1246 * (_e1626 * (1f + (_e1623 * _e1289)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1635 = global.member_14[_e1585];
                                let _e1640 = (_e1635 * vec4<f32>(_e1631.x, _e1631.y, _e1631.z, 1f));
                                let _e1642 = (_e1640.x < 0f);
                                phi_6414_ = _e1642;
                                if !(_e1642) {
                                    phi_6414_ = (_e1640.x > 1f);
                                }
                                let _e1646 = phi_6414_;
                                phi_6421_ = _e1646;
                                if !(_e1646) {
                                    phi_6421_ = (_e1640.y < 0f);
                                }
                                let _e1651 = phi_6421_;
                                phi_6428_ = _e1651;
                                if !(_e1651) {
                                    phi_6428_ = (_e1640.y > 1f);
                                }
                                let _e1656 = phi_6428_;
                                if _e1656 {
                                    phi_11036_ = 1f;
                                    break;
                                }
                                let _e1664 = global.member_23;
                                let _e1665 = _e1664.xy;
                                let _e1666 = (vec2<f32>(f32((_e1585 & 1i)), f32((_e1585 >> bitcast<u32>(1i)))) * _e1665);
                                let _e1671 = global.member_19[_e1585];
                                let _e1672 = (min(_e1640.z, 1f) - _e1671);
                                let _e1675 = (_e1666 + (_e1640.xy * _e1665));
                                let _e1677 = global.member_22;
                                let _e1678 = _e1677.xy;
                                let _e1679 = (_e1678 * 0.5f);
                                let _e1680 = (_e1666 + _e1679);
                                let _e1682 = ((_e1666 + _e1665) - _e1679);
                                let _e1687 = vec4<f32>(_e1680.x, _e1680.y, _e1682.x, _e1682.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1690 = local_38;
                                        let _e1691 = i32(_e1690);
                                        if (_e1691 > 0i) {
                                            let _e1694 = global_3;
                                            let _e1700 = (fract((52.982918f * fract(dot(_e1694.xy, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11035_ = vec2<f32>(cos(_e1700), sin(_e1700));
                                            phi_11033_ = 0f;
                                            phi_11032_ = 0f;
                                            phi_11031_ = 0i;
                                            loop {
                                                let _e1707 = phi_11035_;
                                                let _e1709 = phi_11033_;
                                                let _e1711 = phi_11032_;
                                                let _e1713 = phi_11031_;
                                                local_39 = _e1711;
                                                local_40 = _e1709;
                                                if (_e1713 < _e1691) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1717 = ((f32(_e1713) + 0.5f) * (1f / f32(_e1691)));
                                                    let _e1721 = (1f - (0.5f * _e1717));
                                                    let _e1726 = clamp((_e1675 + ((_e1707 * sqrt(_e1717)) * (_e1678 * _e1623))), _e1687.xy, _e1687.zw);
                                                    let _e1731 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1726.x, _e1726.y, _e1672).xy, _e1672);
                                                    phi_11035_ = vec2<f32>(((_e1707.x * -0.7373688f) - (_e1707.y * 0.6754903f)), ((_e1707.x * 0.6754903f) + (_e1707.y * -0.7373688f)));
                                                    phi_11033_ = (_e1709 + _e1721);
                                                    phi_11032_ = (_e1711 + (_e1721 * _e1731));
                                                    phi_11031_ = (_e1713 + 1i);
                                                }
                                            }
                                            let _e1746 = local_39;
                                            let _e1748 = local_40;
                                            phi_11034_ = (_e1746 / _e1748);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1753 = global.member_22[2u];
                                                let _e1754 = i32(_e1753);
                                                if (_e1754 <= 0i) {
                                                    let _e1758 = clamp(_e1675, _e1687.xy, _e1687.zw);
                                                    let _e1763 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1758.x, _e1758.y, _e1672).xy, _e1672);
                                                    phi_11030_ = _e1763;
                                                    break;
                                                }
                                                let _e1765 = ((_e1675 / _e1678) + vec2<f32>(0.5f, 0.5f));
                                                let _e1766 = floor(_e1765);
                                                let _e1767 = (_e1765 - _e1766);
                                                let _e1769 = (_e1754 == 1i);
                                                if _e1769 {
                                                    let _e1770 = (_e1767 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1770);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1770);
                                                    let _e1776 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1767) / _e1776) - vec2<f32>(1f, 1f));
                                                    let _e1780 = local_16[1i];
                                                    local_17[1i] = ((_e1767 / _e1780) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1784 = (_e1767 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1784);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1784);
                                                    let _e1792 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1767 * 2f)) / _e1792) - vec2<f32>(2f, 2f));
                                                    let _e1797 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1767) / _e1797);
                                                    let _e1800 = local_16[2i];
                                                    local_17[2i] = ((_e1767 / _e1800) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1805 = select(3i, 2i, _e1769);
                                                phi_11023_ = 0f;
                                                phi_11020_ = 0i;
                                                loop {
                                                    let _e1807 = phi_11023_;
                                                    let _e1809 = phi_11020_;
                                                    local_41 = _e1807;
                                                    if (_e1809 < _e1805) {
                                                        phi_11029_ = _e1807;
                                                        phi_11026_ = 0i;
                                                        loop {
                                                            let _e1812 = phi_11029_;
                                                            let _e1814 = phi_11026_;
                                                            local_60 = _e1812;
                                                            if (_e1814 < _e1805) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1818 = local_17[_e1814][0u];
                                                                let _e1821 = local_17[_e1809][1u];
                                                                let _e1827 = clamp((_e1678 * ((_e1766 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1818, _e1821))), _e1687.xy, _e1687.zw);
                                                                let _e1830 = local_16[_e1814][0u];
                                                                let _e1833 = local_16[_e1809][1u];
                                                                let _e1839 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1827.x, _e1827.y, _e1672).xy, _e1672);
                                                                phi_11029_ = (_e1812 + ((_e1830 * _e1833) * _e1839));
                                                                phi_11026_ = (_e1814 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4139 = local_60;
                                                        phi_11023_ = _e4139;
                                                        phi_11020_ = (_e1809 + 1i);
                                                    }
                                                }
                                                let _e1845 = local_41;
                                                phi_11030_ = (_e1845 * select(0.0069444445f, 0.0625f, _e1769));
                                                break;
                                            }
                                        }
                                        let _e1848 = phi_11030_;
                                        phi_11034_ = _e1848;
                                        break;
                                    }
                                }
                                let _e1850 = phi_11034_;
                                phi_11036_ = _e1850;
                                break;
                            }
                        }
                        let _e1852 = phi_11036_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1855 = local_21[_e1585];
                        phi_11062_ = mix(_e1569, _e1852, _e1582);
                        phi_11059_ = mix(_e1573, _e1855, vec3(_e1582));
                    } else {
                        phi_11062_ = mix(_e1569, 1f, _e1582);
                        phi_11059_ = _e1573;
                    }
                    let _e1860 = phi_11062_;
                    let _e1862 = phi_11059_;
                    phi_11061_ = _e1860;
                    phi_11058_ = _e1862;
                }
                let _e1864 = phi_11061_;
                let _e1866 = phi_11058_;
                let _e1869 = global.member_22[3u];
                phi_11064_ = select(vec3<f32>(1f, 1f, 1f), _e1866, vec3((_e1869 > 0.5f)));
                phi_11063_ = _e1864;
                break;
            }
        }
        let _e1874 = phi_11064_;
        let _e1876 = phi_11063_;
        phi_11807_ = _e1876;
        phi_11735_ = (_e859 * _e1874);
    }
    let _e1879 = phi_11807_;
    let _e1881 = phi_11735_;
    let _e1883 = global.member_5;
    let _e1887 = global.member_4[3u];
    let _e1888 = (_e1883.xyz * _e1887);
    let _e1889 = (_e864 > 0.5f);
    if _e1889 {
        phi_11451_ = 1f;
    } else {
        let _e1892 = global_8.member_4[3u];
        if _e266 {
            phi_11362_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e416.x > 0f) {
                let _e1897 = textureSampleGrad(global_22, global_5, _e414, _e412.xy, _e412.zw);
                phi_11362_ = (_e1897 * _e416.x);
            }
            let _e1900 = phi_11362_;
            phi_11448_ = _e1900;
            if (_e416.y > 0f) {
                let _e1905 = textureSampleGrad(global_22, global_5, _e410, _e408.xy, _e408.zw);
                phi_11448_ = (_e1900 + (_e1905 * _e416.y));
            }
            let _e1909 = phi_11448_;
            phi_11449_ = _e1909;
            if (_e416.z > 0f) {
                let _e1914 = textureSampleGrad(global_22, global_5, _e406, _e404.xy, _e404.zw);
                phi_11449_ = (_e1909 + (_e1914 * _e416.z));
            }
            let _e1918 = phi_11449_;
            phi_11450_ = _e1918;
        } else {
            let _e1919 = textureSample(global_22, global_5, _e262);
            phi_11450_ = _e1919;
        }
        let _e1921 = phi_11450_;
        phi_11451_ = (1f + (_e1892 * (_e1921.x - 1f)));
    }
    let _e1927 = phi_11451_;
    phi_11549_ = _e1927;
    if _e865 {
        let _e1930 = global_8.member_4[3u];
        if _e266 {
            phi_11476_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e416.x > 0f) {
                let _e1935 = textureSampleGrad(global_28, global_5, _e414, _e412.xy, _e412.zw);
                phi_11476_ = (_e1935 * _e416.x);
            }
            let _e1938 = phi_11476_;
            phi_11488_ = _e1938;
            if (_e416.y > 0f) {
                let _e1943 = textureSampleGrad(global_28, global_5, _e410, _e408.xy, _e408.zw);
                phi_11488_ = (_e1938 + (_e1943 * _e416.y));
            }
            let _e1947 = phi_11488_;
            phi_11489_ = _e1947;
            if (_e416.z > 0f) {
                let _e1952 = textureSampleGrad(global_28, global_5, _e406, _e404.xy, _e404.zw);
                phi_11489_ = (_e1947 + (_e1952 * _e416.z));
            }
            let _e1956 = phi_11489_;
            phi_11490_ = _e1956;
        } else {
            let _e1957 = textureSample(global_28, global_5, _e262);
            phi_11490_ = _e1957;
        }
        let _e1959 = phi_11490_;
        phi_11549_ = ((1f + (_e1930 * (_e1959.x - 1f))) * _e908.w);
    }
    let _e1967 = phi_11549_;
    let _e1969 = global_10[3u];
    let _e1970 = abs(_e1969);
    phi_11909_ = _e1967;
    if (_e1970 > 0f) {
        phi_11909_ = (_e1967 * min(_e1970, 1f));
    }
    let _e1975 = phi_11909_;
    if !(_e1216) {
        let _e1977 = dot(_e1231, _e1235);
        let _e1984 = global_8.member_1[3u];
        let _e1988 = global_8.member_1[2u];
        let _e1995 = global.member_29[0u];
        if (_e1995 > 0.5f) {
            let _e1998 = global.member_29;
            let _e2005 = ((_e1998.z * _e1231.x) - (_e1998.w * _e1231.z));
            let _e2009 = ((_e1998.w * _e1231.x) + (_e1998.z * _e1231.z));
            let _e2013 = (1.092548f * _e2005);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1231.y), (0.488603f * _e2009), (0.488603f * _e2005), (_e2013 * _e1231.y), ((1.092548f * _e1231.y) * _e2009), (0.315392f * (((3f * _e2009) * _e2009) - 1f)), (_e2013 * _e2009), (0.546274f * ((_e2005 * _e2005) - (_e1231.y * _e1231.y))));
            phi_12088_ = vec3<f32>(0f, 0f, 0f);
            phi_12087_ = 0i;
            loop {
                let _e2028 = phi_12088_;
                let _e2030 = phi_12087_;
                local_42 = _e2028;
                if (_e2030 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2034 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2030, 0i)), 0i);
                    let _e2037 = local_15[_e2030];
                    phi_12088_ = (_e2028 + (_e2034.xyz * _e2037));
                    phi_12087_ = (_e2030 + 1i);
                }
            }
            let _e2042 = local_42;
            let _e2046 = global.member_29[1u];
            phi_12089_ = (max(_e2042, vec3<f32>(0f, 0f, 0f)) * _e2046);
        } else {
            let _e2049 = global.member_9;
            let _e2052 = global.member_8;
            let _e2061 = global.member_8[3u];
            phi_12089_ = (mix(_e2049.xyz, _e2052.xyz, vec3(((_e1231.y * 0.5f) + 0.5f))) * _e2061);
        }
        let _e2064 = phi_12089_;
        let _e2070 = ((_e1881 * ((_e2064 * _e1975) + ((_e1888 * max(_e1977, 0f)) * _e1879))) + ((_e1888 * ((pow(max(dot(_e1231, _e1243), 0f), _e1984) * _e1988) * step(0f, _e1977))) * _e1879));
        let _e2073 = global.member_13[3u];
        phi_12098_ = _e2070;
        if (_e2073 > 0.5f) {
            let _e2076 = global.member_11;
            let _e2081 = global.member_11[3u];
            let _e2083 = global_3;
            let _e2084 = _e2083.xy;
            let _e2086 = global.member_12;
            let _e2091 = global.member_13;
            let _e2094 = clamp(floor((_e2084 * _e2086.xy)), vec2<f32>(0f, 0f), (_e2091.xy - vec2<f32>(1f, 1f)));
            let _e2099 = global.member_12[2u];
            let _e2103 = global.member_12[3u];
            let _e2108 = global.member_13[2u];
            let _e2113 = global.member_13[1u];
            let _e2119 = global.member_13[0u];
            let _e2123 = u32(((((clamp(floor(((log2(max((dot(_e2076.xyz, _e1239) + _e2081), 0.000001f)) * _e2099) + _e2103)), 0f, (_e2108 - 1f)) * _e2113) + _e2094.y) * _e2119) + _e2094.x));
            let _e2130 = global_20.member[(_e2123 >> bitcast<u32>(2i))][(_e2123 & 3u)];
            let _e2131 = (_e2130 & 65535u);
            phi_12099_ = _e2070;
            phi_12096_ = _e2131;
            loop {
                let _e2135 = phi_12099_;
                let _e2137 = phi_12096_;
                local_64 = _e2135;
                if (_e2137 < (_e2131 + (_e2130 >> bitcast<u32>(16i)))) {
                    let _e2140 = (_e2137 / 3u);
                    let _e2147 = global_21.member[(_e2140 >> bitcast<u32>(2i))][(_e2140 & 3u)];
                    let _e2153 = ((_e2147 >> bitcast<u32>(((_e2137 - (_e2140 * 3u)) * 10u))) & 1023u);
                    let _e2156 = global_16.member[_e2153];
                    let _e2158 = (_e2156.xyz - _e1239);
                    let _e2159 = dot(_e2158, _e2158);
                    let _e2161 = (_e2159 * _e2156.w);
                    let _e2164 = clamp((1f - (_e2161 * _e2161)), 0f, 1f);
                    let _e2167 = (_e2158 * inverseSqrt(max(_e2159, 0.00000001f)));
                    let _e2170 = global_18.member[_e2153];
                    let _e2173 = global_19.member[_e2153];
                    let _e2181 = clamp(((dot(-(_e2167), _e2173.xyz) * _e2170.w) + _e2173.w), 0f, 1f);
                    let _e2188 = (_e2170.xyz * ((((_e2164 * _e2164) * _e2181) * _e2181) / max(_e2159, 0.0001f)));
                    phi_12251_ = _e2188;
                    if _e1249 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2192 = global.member_21[2u];
                                let _e2193 = u32(_e2192);
                                if (_e2153 < _e2193) {
                                    let _e2197 = global.member_26[_e2153];
                                    let _e2200 = global.member_15[_e2153];
                                    let _e2209 = (_e2197.z * max((_e2200 * vec4<f32>(_e1239.x, _e1239.y, _e1239.z, 1f)).w, 0f));
                                    let _e2212 = global.member_25[0u];
                                    let _e2218 = global.member_25[1u];
                                    let _e2221 = ((_e1239 + (_e1246 * (_e2209 * _e2212))) + (_e2167 * (_e2209 * _e2218)));
                                    let _e2226 = (_e2200 * vec4<f32>(_e2221.x, _e2221.y, _e2221.z, 1f));
                                    if (_e2226.w <= 0f) {
                                        phi_12185_ = 1f;
                                        break;
                                    }
                                    let _e2231 = (_e2226.xyz / vec3(_e2226.w));
                                    let _e2233 = (_e2231.x < 0f);
                                    phi_7337_ = _e2233;
                                    if !(_e2233) {
                                        phi_7337_ = (_e2231.x > 1f);
                                    }
                                    let _e2237 = phi_7337_;
                                    phi_7344_ = _e2237;
                                    if !(_e2237) {
                                        phi_7344_ = (_e2231.y < 0f);
                                    }
                                    let _e2242 = phi_7344_;
                                    phi_7351_ = _e2242;
                                    if !(_e2242) {
                                        phi_7351_ = (_e2231.y > 1f);
                                    }
                                    let _e2247 = phi_7351_;
                                    phi_7358_ = _e2247;
                                    if !(_e2247) {
                                        phi_7358_ = (_e2231.z > 1f);
                                    }
                                    let _e2252 = phi_7358_;
                                    if _e2252 {
                                        phi_12185_ = 1f;
                                        break;
                                    }
                                    let _e2255 = _e2197.xy;
                                    let _e2257 = global.member_23;
                                    let _e2258 = _e2257.zw;
                                    let _e2261 = global.member_25[3u];
                                    let _e2263 = (_e2255 + (_e2231.xy * _e2258));
                                    let _e2265 = global.member_22;
                                    let _e2266 = _e2265.xy;
                                    let _e2267 = (_e2266 * 0.5f);
                                    let _e2268 = (_e2255 + _e2267);
                                    let _e2270 = ((_e2255 + _e2258) - _e2267);
                                    let _e2275 = vec4<f32>(_e2268.x, _e2268.y, _e2270.x, _e2270.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2279 = global.member_25[2u];
                                            let _e2280 = i32(_e2279);
                                            if (_e2280 > 0i) {
                                                let _e2287 = (fract((52.982918f * fract(dot(_e2084, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12184_ = vec2<f32>(cos(_e2287), sin(_e2287));
                                                phi_12182_ = 0f;
                                                phi_12181_ = 0f;
                                                phi_12180_ = 0i;
                                                loop {
                                                    let _e2294 = phi_12184_;
                                                    let _e2296 = phi_12182_;
                                                    let _e2298 = phi_12181_;
                                                    let _e2300 = phi_12180_;
                                                    local_43 = _e2298;
                                                    local_44 = _e2296;
                                                    if (_e2300 < _e2280) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2304 = ((f32(_e2300) + 0.5f) * (1f / f32(_e2280)));
                                                        let _e2308 = (1f - (0.5f * _e2304));
                                                        let _e2313 = clamp((_e2263 + ((_e2294 * sqrt(_e2304)) * (_e2266 * _e2261))), _e2275.xy, _e2275.zw);
                                                        let _e2318 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2313.x, _e2313.y, _e2231.z).xy, _e2231.z);
                                                        phi_12184_ = vec2<f32>(((_e2294.x * -0.7373688f) - (_e2294.y * 0.6754903f)), ((_e2294.x * 0.6754903f) + (_e2294.y * -0.7373688f)));
                                                        phi_12182_ = (_e2296 + _e2308);
                                                        phi_12181_ = (_e2298 + (_e2308 * _e2318));
                                                        phi_12180_ = (_e2300 + 1i);
                                                    }
                                                }
                                                let _e2333 = local_43;
                                                let _e2335 = local_44;
                                                phi_12183_ = (_e2333 / _e2335);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2340 = global.member_22[2u];
                                                    let _e2341 = i32(_e2340);
                                                    if (_e2341 <= 0i) {
                                                        let _e2345 = clamp(_e2263, _e2275.xy, _e2275.zw);
                                                        let _e2350 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2345.x, _e2345.y, _e2231.z).xy, _e2231.z);
                                                        phi_12179_ = _e2350;
                                                        break;
                                                    }
                                                    let _e2352 = ((_e2263 / _e2266) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2353 = floor(_e2352);
                                                    let _e2354 = (_e2352 - _e2353);
                                                    let _e2356 = (_e2341 == 1i);
                                                    if _e2356 {
                                                        let _e2357 = (_e2354 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2357);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2357);
                                                        let _e2363 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2354) / _e2363) - vec2<f32>(1f, 1f));
                                                        let _e2367 = local_11[1i];
                                                        local_12[1i] = ((_e2354 / _e2367) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2371 = (_e2354 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2371);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2371);
                                                        let _e2379 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2354 * 2f)) / _e2379) - vec2<f32>(2f, 2f));
                                                        let _e2384 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2354) / _e2384);
                                                        let _e2387 = local_11[2i];
                                                        local_12[2i] = ((_e2354 / _e2387) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2392 = select(3i, 2i, _e2356);
                                                    phi_12172_ = 0f;
                                                    phi_12169_ = 0i;
                                                    loop {
                                                        let _e2394 = phi_12172_;
                                                        let _e2396 = phi_12169_;
                                                        local_45 = _e2394;
                                                        if (_e2396 < _e2392) {
                                                            phi_12178_ = _e2394;
                                                            phi_12175_ = 0i;
                                                            loop {
                                                                let _e2399 = phi_12178_;
                                                                let _e2401 = phi_12175_;
                                                                local_62 = _e2399;
                                                                if (_e2401 < _e2392) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2405 = local_12[_e2401][0u];
                                                                    let _e2408 = local_12[_e2396][1u];
                                                                    let _e2414 = clamp((_e2266 * ((_e2353 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2405, _e2408))), _e2275.xy, _e2275.zw);
                                                                    let _e2417 = local_11[_e2401][0u];
                                                                    let _e2420 = local_11[_e2396][1u];
                                                                    let _e2426 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2414.x, _e2414.y, _e2231.z).xy, _e2231.z);
                                                                    phi_12178_ = (_e2399 + ((_e2417 * _e2420) * _e2426));
                                                                    phi_12175_ = (_e2401 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4186 = local_62;
                                                            phi_12172_ = _e4186;
                                                            phi_12169_ = (_e2396 + 1i);
                                                        }
                                                    }
                                                    let _e2432 = local_45;
                                                    phi_12179_ = (_e2432 * select(0.0069444445f, 0.0625f, _e2356));
                                                    break;
                                                }
                                            }
                                            let _e2435 = phi_12179_;
                                            phi_12183_ = _e2435;
                                            break;
                                        }
                                    }
                                    let _e2437 = phi_12183_;
                                    phi_12185_ = _e2437;
                                    break;
                                }
                                let _e2438 = (_e2153 - _e2193);
                                let _e2441 = global.member_21[3u];
                                if (_e2438 >= u32(_e2441)) {
                                    phi_12185_ = 1f;
                                    break;
                                }
                                let _e2446 = global.member_27[_e2438];
                                let _e2449 = global.member_28[_e2438];
                                let _e2451 = _e2446.xyz;
                                let _e2454 = (_e2446.w * length((_e1239 - _e2451)));
                                let _e2457 = global.member_25[0u];
                                let _e2463 = global.member_25[1u];
                                let _e2467 = (((_e1239 + (_e1246 * (_e2454 * _e2457))) + (_e2167 * (_e2454 * _e2463))) - _e2451);
                                let _e2468 = abs(_e2467);
                                let _e2471 = (_e2468.x >= _e2468.y);
                                phi_7430_ = _e2471;
                                if _e2471 {
                                    phi_7430_ = (_e2468.x >= _e2468.z);
                                }
                                let _e2475 = phi_7430_;
                                if _e2475 {
                                    phi_12151_ = select(1i, 0i, (_e2467.x > 0f));
                                    phi_12149_ = _e2468.x;
                                } else {
                                    let _e2480 = (_e2468.y >= _e2468.z);
                                    if _e2480 {
                                        phi_12152_ = select(3i, 2i, (_e2467.y > 0f));
                                    } else {
                                        phi_12152_ = select(5i, 4i, (_e2467.z > 0f));
                                    }
                                    let _e2488 = phi_12152_;
                                    phi_12151_ = _e2488;
                                    phi_12149_ = select(_e2468.z, _e2468.y, _e2480);
                                }
                                let _e2491 = phi_12151_;
                                let _e2493 = phi_12149_;
                                if (_e2493 <= 0f) {
                                    phi_12185_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2496 = local_13[_e2491];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2499 = local_14[_e2491];
                                let _e2504 = global.member_24[2u];
                                let _e2507 = (vec2<f32>(dot(_e2467, _e2496), dot(_e2467, _e2499)) / vec2((_e2493 * _e2504)));
                                let _e2511 = (_e2449.z + (_e2449.w / _e2493));
                                if (_e2511 > 1f) {
                                    phi_12185_ = 1f;
                                    break;
                                }
                                let _e2526 = global.member_24;
                                let _e2527 = _e2526.xy;
                                let _e2529 = (_e2449.xy + (vec2<f32>(f32((_e2491 - (i32(floor((f32(_e2491) / f32(3i)))) * 3i))), f32((_e2491 / 3i))) * _e2527));
                                let _e2539 = global.member_25[3u];
                                let _e2541 = (_e2529 + (vec2<f32>((0.5f + (0.5f * _e2507.x)), (0.5f - (0.5f * _e2507.y))) * _e2527));
                                let _e2543 = global.member_22;
                                let _e2544 = _e2543.xy;
                                let _e2545 = (_e2544 * 0.5f);
                                let _e2546 = (_e2529 + _e2545);
                                let _e2548 = ((_e2529 + _e2527) - _e2545);
                                let _e2553 = vec4<f32>(_e2546.x, _e2546.y, _e2548.x, _e2548.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2557 = global.member_25[2u];
                                        let _e2558 = i32(_e2557);
                                        if (_e2558 > 0i) {
                                            let _e2565 = (fract((52.982918f * fract(dot(_e2084, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12168_ = vec2<f32>(cos(_e2565), sin(_e2565));
                                            phi_12166_ = 0f;
                                            phi_12165_ = 0f;
                                            phi_12164_ = 0i;
                                            loop {
                                                let _e2572 = phi_12168_;
                                                let _e2574 = phi_12166_;
                                                let _e2576 = phi_12165_;
                                                let _e2578 = phi_12164_;
                                                local_46 = _e2576;
                                                local_47 = _e2574;
                                                if (_e2578 < _e2558) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2582 = ((f32(_e2578) + 0.5f) * (1f / f32(_e2558)));
                                                    let _e2586 = (1f - (0.5f * _e2582));
                                                    let _e2591 = clamp((_e2541 + ((_e2572 * sqrt(_e2582)) * (_e2544 * _e2539))), _e2553.xy, _e2553.zw);
                                                    let _e2596 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2591.x, _e2591.y, _e2511).xy, _e2511);
                                                    phi_12168_ = vec2<f32>(((_e2572.x * -0.7373688f) - (_e2572.y * 0.6754903f)), ((_e2572.x * 0.6754903f) + (_e2572.y * -0.7373688f)));
                                                    phi_12166_ = (_e2574 + _e2586);
                                                    phi_12165_ = (_e2576 + (_e2586 * _e2596));
                                                    phi_12164_ = (_e2578 + 1i);
                                                }
                                            }
                                            let _e2611 = local_46;
                                            let _e2613 = local_47;
                                            phi_12167_ = (_e2611 / _e2613);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2618 = global.member_22[2u];
                                                let _e2619 = i32(_e2618);
                                                if (_e2619 <= 0i) {
                                                    let _e2623 = clamp(_e2541, _e2553.xy, _e2553.zw);
                                                    let _e2628 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2623.x, _e2623.y, _e2511).xy, _e2511);
                                                    phi_12163_ = _e2628;
                                                    break;
                                                }
                                                let _e2630 = ((_e2541 / _e2544) + vec2<f32>(0.5f, 0.5f));
                                                let _e2631 = floor(_e2630);
                                                let _e2632 = (_e2630 - _e2631);
                                                let _e2634 = (_e2619 == 1i);
                                                if _e2634 {
                                                    let _e2635 = (_e2632 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2635);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2635);
                                                    let _e2641 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2632) / _e2641) - vec2<f32>(1f, 1f));
                                                    let _e2645 = local_9[1i];
                                                    local_10[1i] = ((_e2632 / _e2645) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2649 = (_e2632 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2649);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2649);
                                                    let _e2657 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2632 * 2f)) / _e2657) - vec2<f32>(2f, 2f));
                                                    let _e2662 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2632) / _e2662);
                                                    let _e2665 = local_9[2i];
                                                    local_10[2i] = ((_e2632 / _e2665) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2670 = select(3i, 2i, _e2634);
                                                phi_12156_ = 0f;
                                                phi_12153_ = 0i;
                                                loop {
                                                    let _e2672 = phi_12156_;
                                                    let _e2674 = phi_12153_;
                                                    local_48 = _e2672;
                                                    if (_e2674 < _e2670) {
                                                        phi_12162_ = _e2672;
                                                        phi_12159_ = 0i;
                                                        loop {
                                                            let _e2677 = phi_12162_;
                                                            let _e2679 = phi_12159_;
                                                            local_63 = _e2677;
                                                            if (_e2679 < _e2670) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2683 = local_10[_e2679][0u];
                                                                let _e2686 = local_10[_e2674][1u];
                                                                let _e2692 = clamp((_e2544 * ((_e2631 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2683, _e2686))), _e2553.xy, _e2553.zw);
                                                                let _e2695 = local_9[_e2679][0u];
                                                                let _e2698 = local_9[_e2674][1u];
                                                                let _e2704 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2692.x, _e2692.y, _e2511).xy, _e2511);
                                                                phi_12162_ = (_e2677 + ((_e2695 * _e2698) * _e2704));
                                                                phi_12159_ = (_e2679 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4205 = local_63;
                                                        phi_12156_ = _e4205;
                                                        phi_12153_ = (_e2674 + 1i);
                                                    }
                                                }
                                                let _e2710 = local_48;
                                                phi_12163_ = (_e2710 * select(0.0069444445f, 0.0625f, _e2634));
                                                break;
                                            }
                                        }
                                        let _e2713 = phi_12163_;
                                        phi_12167_ = _e2713;
                                        break;
                                    }
                                }
                                let _e2715 = phi_12167_;
                                phi_12185_ = _e2715;
                                break;
                            }
                        }
                        let _e2717 = phi_12185_;
                        phi_12251_ = (_e2188 * _e2717);
                    }
                    let _e2720 = phi_12251_;
                    let _e2721 = dot(_e1231, _e2167);
                    local_61 = (_e2135 + (((_e1881 * max(_e2721, 0f)) * _e2720) + (_e2720 * ((pow(max(dot(_e1231, normalize((_e2167 + _e1241))), 0f), _e1984) * _e1988) * step(0f, _e2721)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4172 = local_61;
                    phi_12099_ = _e4172;
                    phi_12096_ = (_e2137 + bitcast<u32>(1i));
                }
            }
            let _e4216 = local_64;
            phi_12098_ = _e4216;
        }
        let _e2739 = phi_12098_;
        phi_12097_ = _e2739;
    } else {
        if _e266 {
            phi_11579_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e416.x > 0f) {
                let _e2744 = textureSampleGrad(global_28, global_5, _e414, _e412.xy, _e412.zw);
                phi_11579_ = (_e2744 * _e416.x);
            }
            let _e2747 = phi_11579_;
            phi_11593_ = _e2747;
            if (_e416.y > 0f) {
                let _e2752 = textureSampleGrad(global_28, global_5, _e410, _e408.xy, _e408.zw);
                phi_11593_ = (_e2747 + (_e2752 * _e416.y));
            }
            let _e2756 = phi_11593_;
            phi_11594_ = _e2756;
            if (_e416.z > 0f) {
                let _e2761 = textureSampleGrad(global_28, global_5, _e406, _e404.xy, _e404.zw);
                phi_11594_ = (_e2756 + (_e2761 * _e416.z));
            }
            let _e2765 = phi_11594_;
            phi_11595_ = _e2765;
        } else {
            let _e2766 = textureSample(global_28, global_5, _e262);
            phi_11595_ = _e2766;
        }
        let _e2768 = phi_11595_;
        let _e2771 = global_8.member_4[0u];
        let _e2774 = clamp((_e2771 * _e2768.z), 0f, 1f);
        let _e2777 = global_8.member_4[1u];
        let _e2780 = clamp((_e2777 * _e2768.y), 0.045f, 1f);
        phi_11744_ = _e2774;
        phi_11726_ = _e2780;
        if (_e857 > 0f) {
            phi_11744_ = mix(_e2774, _e855.y, _e857);
            phi_11726_ = mix(_e2780, max(_e855.x, 0.045f), _e857);
        }
        let _e2788 = phi_11744_;
        let _e2790 = phi_11726_;
        let _e2791 = (_e2790 * _e2790);
        let _e2793 = (_e1881 * (1f - _e2788));
        let _e2795 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1881, vec3(_e2788));
        let _e2796 = (_e1222 > 0f);
        phi_11791_ = _e1231;
        if _e2796 {
            let _e2797 = dpdx(_e1239);
            let _e2798 = dpdy(_e1239);
            let _e2799 = cross(_e2797, _e2798);
            phi_11792_ = _e1231;
            if (dot(_e2799, _e2799) > 0.00000000000000000001f) {
                phi_11792_ = normalize(((normalize(_e2799) * select(1f, -1f, (dot(_e2799, _e1241) < 0f))) + (_e1231 - _e861)));
            }
            let _e2811 = phi_11792_;
            phi_11791_ = _e2811;
        }
        let _e2813 = phi_11791_;
        let _e2815 = max(dot(_e2813, _e1241), 0.0001f);
        let _e2818 = dot(_e2813, _e1235);
        let _e2819 = clamp(_e2818, 0f, 1f);
        let _e2821 = clamp(dot(_e2813, _e1243), 0f, 1f);
        let _e2823 = clamp(dot(_e1241, _e1243), 0f, 1f);
        phi_11796_ = _e2815;
        phi_11795_ = _e2823;
        if _e2796 {
            phi_11796_ = max(_e2815, 0.5f);
            phi_11795_ = max(_e2823, 0.5f);
        }
        let _e2827 = phi_11796_;
        let _e2829 = phi_11795_;
        let _e2832 = (vec3<f32>(1f, 1f, 1f) - _e2795);
        let _e2834 = (_e2795 + (_e2832 * pow((1f - _e2829), 5f)));
        let _e2835 = (_e2791 * _e2791);
        let _e2837 = (_e2835 - 1f);
        let _e2839 = (((_e2821 * _e2821) * _e2837) + 1f);
        let _e2844 = (1f - _e2835);
        let _e2847 = sqrt((((_e2827 * _e2827) * _e2844) + _e2835));
        let _e2866 = ((((((vec3<f32>(1f, 1f, 1f) - _e2834) * _e2793) * clamp(dot(_e1231, _e1235), 0f, 1f)) + (((_e2834 * ((_e2835 / ((3.1415927f * _e2839) * _e2839)) * (0.5f / max(((_e2819 * _e2847) + (_e2827 * sqrt((((_e2819 * _e2819) * _e2844) + _e2835)))), 0.00001f)))) * 3.1415927f) * _e2819)) * _e1888) * _e1879);
        phi_11923_ = _e2866;
        if _e2796 {
            phi_11923_ = (_e2866 + (((((_e2793 * _e1888) * _e1879) * _e1222) * clamp(-(_e2818), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1241), _e1235), 0f, 1f), 3f)))));
        }
        let _e2882 = phi_11923_;
        let _e2885 = global.member_29[0u];
        if (_e2885 > 0.5f) {
            let _e2891 = textureSample(global_6, global_7, (((vec2<f32>(_e2827, _e2790) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2894 = global.member_29;
            let _e2901 = ((_e2894.z * _e1231.x) - (_e2894.w * _e1231.z));
            let _e2905 = ((_e2894.w * _e1231.x) + (_e2894.z * _e1231.z));
            let _e2909 = (1.092548f * _e2901);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1231.y), (0.488603f * _e2905), (0.488603f * _e2901), (_e2909 * _e1231.y), ((1.092548f * _e1231.y) * _e2905), (0.315392f * (((3f * _e2905) * _e2905) - 1f)), (_e2909 * _e2905), (0.546274f * ((_e2901 * _e2901) - (_e1231.y * _e1231.y))));
            phi_11827_ = vec3<f32>(0f, 0f, 0f);
            phi_11826_ = 0i;
            loop {
                let _e2924 = phi_11827_;
                let _e2926 = phi_11826_;
                local_49 = _e2924;
                if (_e2926 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2930 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2926, 0i)), 0i);
                    let _e2933 = local_8[_e2926];
                    phi_11827_ = (_e2924 + (_e2930.xyz * _e2933));
                    phi_11826_ = (_e2926 + 1i);
                }
            }
            let _e2938 = local_49;
            let _e2942 = global.member_29[1u];
            let _e2945 = reflect(-(_e1241), _e2813);
            let _e2962 = vec2<f32>(((atan2(((_e2894.z * _e2945.x) - (_e2894.w * _e2945.z)), -(((_e2894.w * _e2945.x) + (_e2894.z * _e2945.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2945.y, -1f, 1f)) * 0.31830987f));
            let _e2963 = (_e2790 * 5f);
            let _e2965 = min(i32(_e2963), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2967 = local_6[_e2965];
            let _e2971 = ((_e2962 * vec2<f32>(_e2967.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2972 = floor(_e2971);
            let _e2973 = (_e2971 - _e2972);
            let _e2975 = i32(_e2972.x);
            let _e2977 = i32(_e2972.y);
            phi_11830_ = _e2975;
            if (_e2975 < 0i) {
                phi_11830_ = (_e2975 + _e2967.z);
            }
            let _e2982 = phi_11830_;
            phi_11831_ = _e2982;
            if (_e2982 >= _e2967.z) {
                phi_11831_ = (_e2982 - _e2967.z);
            }
            let _e2987 = phi_11831_;
            let _e2988 = (_e2987 + 1i);
            let _e2990 = select(_e2988, 0i, (_e2988 == _e2967.z));
            let _e2994 = min((_e2977 + 1i), (_e2967.w - 1i));
            let _e2995 = max(_e2977, 0i);
            let _e2996 = _e2967.xy;
            let _e2999 = textureLoad(global_4, (_e2996 + vec2<i32>(_e2987, _e2995)), 0i);
            let _e3003 = textureLoad(global_4, (_e2996 + vec2<i32>(_e2990, _e2995)), 0i);
            let _e3007 = textureLoad(global_4, (_e2996 + vec2<i32>(_e2987, _e2994)), 0i);
            let _e3011 = textureLoad(global_4, (_e2996 + vec2<i32>(_e2990, _e2994)), 0i);
            let _e3014 = vec3(_e2973.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3022 = local_7[(_e2965 + 1i)];
            let _e3026 = ((_e2962 * vec2<f32>(_e3022.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3027 = floor(_e3026);
            let _e3028 = (_e3026 - _e3027);
            let _e3030 = i32(_e3027.x);
            let _e3032 = i32(_e3027.y);
            phi_11837_ = _e3030;
            if (_e3030 < 0i) {
                phi_11837_ = (_e3030 + _e3022.z);
            }
            let _e3037 = phi_11837_;
            phi_11838_ = _e3037;
            if (_e3037 >= _e3022.z) {
                phi_11838_ = (_e3037 - _e3022.z);
            }
            let _e3042 = phi_11838_;
            let _e3043 = (_e3042 + 1i);
            let _e3045 = select(_e3043, 0i, (_e3043 == _e3022.z));
            let _e3049 = min((_e3032 + 1i), (_e3022.w - 1i));
            let _e3050 = max(_e3032, 0i);
            let _e3051 = _e3022.xy;
            let _e3054 = textureLoad(global_4, (_e3051 + vec2<i32>(_e3042, _e3050)), 0i);
            let _e3058 = textureLoad(global_4, (_e3051 + vec2<i32>(_e3045, _e3050)), 0i);
            let _e3062 = textureLoad(global_4, (_e3051 + vec2<i32>(_e3042, _e3049)), 0i);
            let _e3066 = textureLoad(global_4, (_e3051 + vec2<i32>(_e3045, _e3049)), 0i);
            let _e3069 = vec3(_e3028.x);
            phi_11881_ = (max(_e2938, vec3<f32>(0f, 0f, 0f)) * _e2942);
            phi_11869_ = _e2891.xy;
            phi_11845_ = (mix(mix(mix(_e2999.xyz, _e3003.xyz, _e3014), mix(_e3007.xyz, _e3011.xyz, _e3014), vec3(_e2973.y)), mix(mix(_e3054.xyz, _e3058.xyz, _e3069), mix(_e3062.xyz, _e3066.xyz, _e3069), vec3(_e3028.y)), vec3((_e2963 - f32(_e2965)))) * _e2942);
        } else {
            let _e3081 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2790) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3094 = global.member_9;
            let _e3095 = _e3094.xyz;
            let _e3097 = global.member_8;
            let _e3098 = _e3097.xyz;
            let _e3106 = global.member_8[3u];
            let _e3107 = (mix(_e3095, _e3098, vec3(((_e1231.y * 0.5f) + 0.5f))) * _e3106);
            phi_11881_ = _e3107;
            phi_11869_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3081.x * _e3081.x), exp2((-9.28f * _e2827))) * _e3081.x) + _e3081.y)) + _e3081.zw);
            phi_11845_ = mix((mix(_e3095, _e3098, vec3(((reflect(-(_e1241), _e2813).y * 0.5f) + 0.5f))) * _e3106), _e3107, vec3(_e2790));
        }
        let _e3119 = phi_11881_;
        let _e3121 = phi_11869_;
        let _e3123 = phi_11845_;
        phi_3775_ = _e1889;
        if _e1889 {
            let _e3126 = global.member_33[2u];
            phi_3775_ = (_e3126 > 0.5f);
        }
        let _e3129 = phi_3775_;
        phi_11890_ = _e3123;
        if _e3129 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3132 = global.member_31;
                    let _e3133 = _e3132.xyz;
                    let _e3136 = global.member_33[0u];
                    let _e3141 = global.member_31[3u];
                    let _e3150 = global.member_32[1u];
                    let _e3156 = global.member_32[0u];
                    let _e3159 = (((_e3156 * (1f - smoothstep((_e3136 * 0.5f), _e3136, abs((dot(_e3133, _e1239) - _e3141))))) * smoothstep(0.5f, 0.9f, dot(_e1246, _e3133))) * (1f - smoothstep((_e3150 * 0.5f), _e3150, _e2790)));
                    if (_e3159 <= 0f) {
                        phi_11866_ = _e3123;
                        break;
                    }
                    let _e3166 = global.member_32[3u];
                    let _e3168 = (_e1239 + ((_e1231 - (_e3133 * dot(_e1231, _e3133))) * _e3166));
                    let _e3170 = global.member_30;
                    let _e3175 = (_e3170 * vec4<f32>(_e3168.x, _e3168.y, _e3168.z, 1f));
                    let _e3187 = global.member_32[2u];
                    phi_11865_ = 0f;
                    phi_11864_ = vec3<f32>(0f, 0f, 0f);
                    phi_11863_ = 0i;
                    loop {
                        let _e3190 = phi_11865_;
                        let _e3192 = phi_11864_;
                        let _e3194 = phi_11863_;
                        local_50 = _e3192;
                        local_51 = _e3190;
                        if (_e3194 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3196 = f32(_e3194);
                            let _e3201 = (_e3196 * 2.3999631f);
                            let _e3205 = global.member_33[1u];
                            let _e3210 = ((((vec2<f32>(_e3175.x, -(_e3175.y)) / vec2(_e3175.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3201) * _e3205), sin(_e3201)) * (sqrt(((_e3196 + 0.5f) * 0.083333336f)) * (_e3187 * _e2790))));
                            let _e3212 = min(_e3210, (vec2<f32>(1f, 1f) - _e3210));
                            let _e3216 = smoothstep(0f, 0.04f, min(_e3212.x, _e3212.y));
                            let _e3218 = textureSampleLevel(global_22, global_5, clamp(_e3210, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3219 = _e3218.xyz;
                            phi_11865_ = (_e3190 + (_e3218.w * _e3216));
                            phi_11864_ = (_e3192 + ((_e3219 / (vec3<f32>(1f, 1f, 1f) - min(_e3219, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3216));
                            phi_11863_ = (_e3194 + 1i);
                        }
                    }
                    let _e3230 = local_50;
                    let _e3233 = local_51;
                    phi_11866_ = mix(_e3123, ((_e3230 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3123 * (1f - (_e3233 * 0.083333336f)))), vec3(_e3159));
                    break;
                }
            }
            let _e3241 = phi_11866_;
            phi_11890_ = _e3241;
        }
        let _e3243 = phi_11890_;
        let _e3248 = ((_e2795 * _e3121.x) + vec3(_e3121.y));
        let _e3255 = (_e2882 + (((((vec3<f32>(1f, 1f, 1f) - _e3248) * _e2793) * _e3119) + (_e3248 * _e3243)) * _e1975));
        let _e3258 = global.member_13[3u];
        phi_12100_ = _e3255;
        if (_e3258 > 0.5f) {
            let _e3261 = global.member_11;
            let _e3266 = global.member_11[3u];
            let _e3268 = global_3;
            let _e3269 = _e3268.xy;
            let _e3271 = global.member_12;
            let _e3276 = global.member_13;
            let _e3279 = clamp(floor((_e3269 * _e3271.xy)), vec2<f32>(0f, 0f), (_e3276.xy - vec2<f32>(1f, 1f)));
            let _e3284 = global.member_12[2u];
            let _e3288 = global.member_12[3u];
            let _e3293 = global.member_13[2u];
            let _e3298 = global.member_13[1u];
            let _e3304 = global.member_13[0u];
            let _e3308 = u32(((((clamp(floor(((log2(max((dot(_e3261.xyz, _e1239) + _e3266), 0.000001f)) * _e3284) + _e3288)), 0f, (_e3293 - 1f)) * _e3298) + _e3279.y) * _e3304) + _e3279.x));
            let _e3315 = global_20.member[(_e3308 >> bitcast<u32>(2i))][(_e3308 & 3u)];
            let _e3316 = (_e3315 & 65535u);
            phi_12045_ = _e3255;
            phi_11926_ = _e3316;
            loop {
                let _e3320 = phi_12045_;
                let _e3322 = phi_11926_;
                local_68 = _e3320;
                if (_e3322 < (_e3316 + (_e3315 >> bitcast<u32>(16i)))) {
                    let _e3325 = (_e3322 / 3u);
                    let _e3332 = global_21.member[(_e3325 >> bitcast<u32>(2i))][(_e3325 & 3u)];
                    let _e3338 = ((_e3332 >> bitcast<u32>(((_e3322 - (_e3325 * 3u)) * 10u))) & 1023u);
                    let _e3341 = global_16.member[_e3338];
                    let _e3343 = (_e3341.xyz - _e1239);
                    let _e3344 = dot(_e3343, _e3343);
                    let _e3346 = (_e3344 * _e3341.w);
                    let _e3349 = clamp((1f - (_e3346 * _e3346)), 0f, 1f);
                    let _e3352 = (_e3343 * inverseSqrt(max(_e3344, 0.00000001f)));
                    let _e3355 = global_18.member[_e3338];
                    let _e3358 = global_19.member[_e3338];
                    let _e3366 = clamp(((dot(-(_e3352), _e3358.xyz) * _e3355.w) + _e3358.w), 0f, 1f);
                    let _e3373 = (_e3355.xyz * ((((_e3349 * _e3349) * _e3366) * _e3366) / max(_e3344, 0.0001f)));
                    phi_12043_ = _e3373;
                    if _e1249 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3377 = global.member_21[2u];
                                let _e3378 = u32(_e3377);
                                if (_e3338 < _e3378) {
                                    let _e3382 = global.member_26[_e3338];
                                    let _e3385 = global.member_15[_e3338];
                                    let _e3394 = (_e3382.z * max((_e3385 * vec4<f32>(_e1239.x, _e1239.y, _e1239.z, 1f)).w, 0f));
                                    let _e3397 = global.member_25[0u];
                                    let _e3403 = global.member_25[1u];
                                    let _e3406 = ((_e1239 + (_e1246 * (_e3394 * _e3397))) + (_e3352 * (_e3394 * _e3403)));
                                    let _e3411 = (_e3385 * vec4<f32>(_e3406.x, _e3406.y, _e3406.z, 1f));
                                    if (_e3411.w <= 0f) {
                                        phi_11963_ = 1f;
                                        break;
                                    }
                                    let _e3416 = (_e3411.xyz / vec3(_e3411.w));
                                    let _e3418 = (_e3416.x < 0f);
                                    phi_9372_ = _e3418;
                                    if !(_e3418) {
                                        phi_9372_ = (_e3416.x > 1f);
                                    }
                                    let _e3422 = phi_9372_;
                                    phi_9379_ = _e3422;
                                    if !(_e3422) {
                                        phi_9379_ = (_e3416.y < 0f);
                                    }
                                    let _e3427 = phi_9379_;
                                    phi_9386_ = _e3427;
                                    if !(_e3427) {
                                        phi_9386_ = (_e3416.y > 1f);
                                    }
                                    let _e3432 = phi_9386_;
                                    phi_9393_ = _e3432;
                                    if !(_e3432) {
                                        phi_9393_ = (_e3416.z > 1f);
                                    }
                                    let _e3437 = phi_9393_;
                                    if _e3437 {
                                        phi_11963_ = 1f;
                                        break;
                                    }
                                    let _e3440 = _e3382.xy;
                                    let _e3442 = global.member_23;
                                    let _e3443 = _e3442.zw;
                                    let _e3446 = global.member_25[3u];
                                    let _e3448 = (_e3440 + (_e3416.xy * _e3443));
                                    let _e3450 = global.member_22;
                                    let _e3451 = _e3450.xy;
                                    let _e3452 = (_e3451 * 0.5f);
                                    let _e3453 = (_e3440 + _e3452);
                                    let _e3455 = ((_e3440 + _e3443) - _e3452);
                                    let _e3460 = vec4<f32>(_e3453.x, _e3453.y, _e3455.x, _e3455.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3464 = global.member_25[2u];
                                            let _e3465 = i32(_e3464);
                                            if (_e3465 > 0i) {
                                                let _e3472 = (fract((52.982918f * fract(dot(_e3269, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_11962_ = vec2<f32>(cos(_e3472), sin(_e3472));
                                                phi_11960_ = 0f;
                                                phi_11959_ = 0f;
                                                phi_11958_ = 0i;
                                                loop {
                                                    let _e3479 = phi_11962_;
                                                    let _e3481 = phi_11960_;
                                                    let _e3483 = phi_11959_;
                                                    let _e3485 = phi_11958_;
                                                    local_52 = _e3483;
                                                    local_53 = _e3481;
                                                    if (_e3485 < _e3465) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3489 = ((f32(_e3485) + 0.5f) * (1f / f32(_e3465)));
                                                        let _e3493 = (1f - (0.5f * _e3489));
                                                        let _e3498 = clamp((_e3448 + ((_e3479 * sqrt(_e3489)) * (_e3451 * _e3446))), _e3460.xy, _e3460.zw);
                                                        let _e3503 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3498.x, _e3498.y, _e3416.z).xy, _e3416.z);
                                                        phi_11962_ = vec2<f32>(((_e3479.x * -0.7373688f) - (_e3479.y * 0.6754903f)), ((_e3479.x * 0.6754903f) + (_e3479.y * -0.7373688f)));
                                                        phi_11960_ = (_e3481 + _e3493);
                                                        phi_11959_ = (_e3483 + (_e3493 * _e3503));
                                                        phi_11958_ = (_e3485 + 1i);
                                                    }
                                                }
                                                let _e3518 = local_52;
                                                let _e3520 = local_53;
                                                phi_11961_ = (_e3518 / _e3520);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3525 = global.member_22[2u];
                                                    let _e3526 = i32(_e3525);
                                                    if (_e3526 <= 0i) {
                                                        let _e3530 = clamp(_e3448, _e3460.xy, _e3460.zw);
                                                        let _e3535 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3530.x, _e3530.y, _e3416.z).xy, _e3416.z);
                                                        phi_11957_ = _e3535;
                                                        break;
                                                    }
                                                    let _e3537 = ((_e3448 / _e3451) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3538 = floor(_e3537);
                                                    let _e3539 = (_e3537 - _e3538);
                                                    let _e3541 = (_e3526 == 1i);
                                                    if _e3541 {
                                                        let _e3542 = (_e3539 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3542);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3542);
                                                        let _e3548 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3539) / _e3548) - vec2<f32>(1f, 1f));
                                                        let _e3552 = local_2[1i];
                                                        local_3[1i] = ((_e3539 / _e3552) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3556 = (_e3539 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3556);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3556);
                                                        let _e3564 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3539 * 2f)) / _e3564) - vec2<f32>(2f, 2f));
                                                        let _e3569 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3539) / _e3569);
                                                        let _e3572 = local_2[2i];
                                                        local_3[2i] = ((_e3539 / _e3572) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3577 = select(3i, 2i, _e3541);
                                                    phi_11950_ = 0f;
                                                    phi_11947_ = 0i;
                                                    loop {
                                                        let _e3579 = phi_11950_;
                                                        let _e3581 = phi_11947_;
                                                        local_54 = _e3579;
                                                        if (_e3581 < _e3577) {
                                                            phi_11956_ = _e3579;
                                                            phi_11953_ = 0i;
                                                            loop {
                                                                let _e3584 = phi_11956_;
                                                                let _e3586 = phi_11953_;
                                                                local_66 = _e3584;
                                                                if (_e3586 < _e3577) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3590 = local_3[_e3586][0u];
                                                                    let _e3593 = local_3[_e3581][1u];
                                                                    let _e3599 = clamp((_e3451 * ((_e3538 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3590, _e3593))), _e3460.xy, _e3460.zw);
                                                                    let _e3602 = local_2[_e3586][0u];
                                                                    let _e3605 = local_2[_e3581][1u];
                                                                    let _e3611 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3599.x, _e3599.y, _e3416.z).xy, _e3416.z);
                                                                    phi_11956_ = (_e3584 + ((_e3602 * _e3605) * _e3611));
                                                                    phi_11953_ = (_e3586 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4262 = local_66;
                                                            phi_11950_ = _e4262;
                                                            phi_11947_ = (_e3581 + 1i);
                                                        }
                                                    }
                                                    let _e3617 = local_54;
                                                    phi_11957_ = (_e3617 * select(0.0069444445f, 0.0625f, _e3541));
                                                    break;
                                                }
                                            }
                                            let _e3620 = phi_11957_;
                                            phi_11961_ = _e3620;
                                            break;
                                        }
                                    }
                                    let _e3622 = phi_11961_;
                                    phi_11963_ = _e3622;
                                    break;
                                }
                                let _e3623 = (_e3338 - _e3378);
                                let _e3626 = global.member_21[3u];
                                if (_e3623 >= u32(_e3626)) {
                                    phi_11963_ = 1f;
                                    break;
                                }
                                let _e3631 = global.member_27[_e3623];
                                let _e3634 = global.member_28[_e3623];
                                let _e3636 = _e3631.xyz;
                                let _e3639 = (_e3631.w * length((_e1239 - _e3636)));
                                let _e3642 = global.member_25[0u];
                                let _e3648 = global.member_25[1u];
                                let _e3652 = (((_e1239 + (_e1246 * (_e3639 * _e3642))) + (_e3352 * (_e3639 * _e3648))) - _e3636);
                                let _e3653 = abs(_e3652);
                                let _e3656 = (_e3653.x >= _e3653.y);
                                phi_9465_ = _e3656;
                                if _e3656 {
                                    phi_9465_ = (_e3653.x >= _e3653.z);
                                }
                                let _e3660 = phi_9465_;
                                if _e3660 {
                                    phi_11929_ = select(1i, 0i, (_e3652.x > 0f));
                                    phi_11927_ = _e3653.x;
                                } else {
                                    let _e3665 = (_e3653.y >= _e3653.z);
                                    if _e3665 {
                                        phi_11930_ = select(3i, 2i, (_e3652.y > 0f));
                                    } else {
                                        phi_11930_ = select(5i, 4i, (_e3652.z > 0f));
                                    }
                                    let _e3673 = phi_11930_;
                                    phi_11929_ = _e3673;
                                    phi_11927_ = select(_e3653.z, _e3653.y, _e3665);
                                }
                                let _e3676 = phi_11929_;
                                let _e3678 = phi_11927_;
                                if (_e3678 <= 0f) {
                                    phi_11963_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3681 = local_4[_e3676];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3684 = local_5[_e3676];
                                let _e3689 = global.member_24[2u];
                                let _e3692 = (vec2<f32>(dot(_e3652, _e3681), dot(_e3652, _e3684)) / vec2((_e3678 * _e3689)));
                                let _e3696 = (_e3634.z + (_e3634.w / _e3678));
                                if (_e3696 > 1f) {
                                    phi_11963_ = 1f;
                                    break;
                                }
                                let _e3711 = global.member_24;
                                let _e3712 = _e3711.xy;
                                let _e3714 = (_e3634.xy + (vec2<f32>(f32((_e3676 - (i32(floor((f32(_e3676) / f32(3i)))) * 3i))), f32((_e3676 / 3i))) * _e3712));
                                let _e3724 = global.member_25[3u];
                                let _e3726 = (_e3714 + (vec2<f32>((0.5f + (0.5f * _e3692.x)), (0.5f - (0.5f * _e3692.y))) * _e3712));
                                let _e3728 = global.member_22;
                                let _e3729 = _e3728.xy;
                                let _e3730 = (_e3729 * 0.5f);
                                let _e3731 = (_e3714 + _e3730);
                                let _e3733 = ((_e3714 + _e3712) - _e3730);
                                let _e3738 = vec4<f32>(_e3731.x, _e3731.y, _e3733.x, _e3733.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3742 = global.member_25[2u];
                                        let _e3743 = i32(_e3742);
                                        if (_e3743 > 0i) {
                                            let _e3750 = (fract((52.982918f * fract(dot(_e3269, vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11946_ = vec2<f32>(cos(_e3750), sin(_e3750));
                                            phi_11944_ = 0f;
                                            phi_11943_ = 0f;
                                            phi_11942_ = 0i;
                                            loop {
                                                let _e3757 = phi_11946_;
                                                let _e3759 = phi_11944_;
                                                let _e3761 = phi_11943_;
                                                let _e3763 = phi_11942_;
                                                local_55 = _e3761;
                                                local_56 = _e3759;
                                                if (_e3763 < _e3743) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3767 = ((f32(_e3763) + 0.5f) * (1f / f32(_e3743)));
                                                    let _e3771 = (1f - (0.5f * _e3767));
                                                    let _e3776 = clamp((_e3726 + ((_e3757 * sqrt(_e3767)) * (_e3729 * _e3724))), _e3738.xy, _e3738.zw);
                                                    let _e3781 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3776.x, _e3776.y, _e3696).xy, _e3696);
                                                    phi_11946_ = vec2<f32>(((_e3757.x * -0.7373688f) - (_e3757.y * 0.6754903f)), ((_e3757.x * 0.6754903f) + (_e3757.y * -0.7373688f)));
                                                    phi_11944_ = (_e3759 + _e3771);
                                                    phi_11943_ = (_e3761 + (_e3771 * _e3781));
                                                    phi_11942_ = (_e3763 + 1i);
                                                }
                                            }
                                            let _e3796 = local_55;
                                            let _e3798 = local_56;
                                            phi_11945_ = (_e3796 / _e3798);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3803 = global.member_22[2u];
                                                let _e3804 = i32(_e3803);
                                                if (_e3804 <= 0i) {
                                                    let _e3808 = clamp(_e3726, _e3738.xy, _e3738.zw);
                                                    let _e3813 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3808.x, _e3808.y, _e3696).xy, _e3696);
                                                    phi_11941_ = _e3813;
                                                    break;
                                                }
                                                let _e3815 = ((_e3726 / _e3729) + vec2<f32>(0.5f, 0.5f));
                                                let _e3816 = floor(_e3815);
                                                let _e3817 = (_e3815 - _e3816);
                                                let _e3819 = (_e3804 == 1i);
                                                if _e3819 {
                                                    let _e3820 = (_e3817 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3820);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3820);
                                                    let _e3826 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3817) / _e3826) - vec2<f32>(1f, 1f));
                                                    let _e3830 = local[1i];
                                                    local_1[1i] = ((_e3817 / _e3830) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3834 = (_e3817 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3834);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3834);
                                                    let _e3842 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3817 * 2f)) / _e3842) - vec2<f32>(2f, 2f));
                                                    let _e3847 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3817) / _e3847);
                                                    let _e3850 = local[2i];
                                                    local_1[2i] = ((_e3817 / _e3850) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3855 = select(3i, 2i, _e3819);
                                                phi_11934_ = 0f;
                                                phi_11931_ = 0i;
                                                loop {
                                                    let _e3857 = phi_11934_;
                                                    let _e3859 = phi_11931_;
                                                    local_57 = _e3857;
                                                    if (_e3859 < _e3855) {
                                                        phi_11940_ = _e3857;
                                                        phi_11937_ = 0i;
                                                        loop {
                                                            let _e3862 = phi_11940_;
                                                            let _e3864 = phi_11937_;
                                                            local_67 = _e3862;
                                                            if (_e3864 < _e3855) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3868 = local_1[_e3864][0u];
                                                                let _e3871 = local_1[_e3859][1u];
                                                                let _e3877 = clamp((_e3729 * ((_e3816 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3868, _e3871))), _e3738.xy, _e3738.zw);
                                                                let _e3880 = local[_e3864][0u];
                                                                let _e3883 = local[_e3859][1u];
                                                                let _e3889 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3877.x, _e3877.y, _e3696).xy, _e3696);
                                                                phi_11940_ = (_e3862 + ((_e3880 * _e3883) * _e3889));
                                                                phi_11937_ = (_e3864 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4281 = local_67;
                                                        phi_11934_ = _e4281;
                                                        phi_11931_ = (_e3859 + 1i);
                                                    }
                                                }
                                                let _e3895 = local_57;
                                                phi_11941_ = (_e3895 * select(0.0069444445f, 0.0625f, _e3819));
                                                break;
                                            }
                                        }
                                        let _e3898 = phi_11941_;
                                        phi_11945_ = _e3898;
                                        break;
                                    }
                                }
                                let _e3900 = phi_11945_;
                                phi_11963_ = _e3900;
                                break;
                            }
                        }
                        let _e3902 = phi_11963_;
                        phi_12043_ = (_e3373 * _e3902);
                    }
                    let _e3905 = phi_12043_;
                    let _e3907 = normalize((_e3352 + _e1241));
                    let _e3909 = clamp(dot(_e1231, _e3352), 0f, 1f);
                    let _e3911 = clamp(dot(_e1231, _e3907), 0f, 1f);
                    let _e3917 = (_e2795 + (_e2832 * pow((1f - clamp(dot(_e1241, _e3907), 0f, 1f)), 5f)));
                    let _e3920 = (((_e3911 * _e3911) * _e2837) + 1f);
                    local_65 = (_e3320 + (((((vec3<f32>(1f, 1f, 1f) - _e3917) * _e2793) + ((_e3917 * ((_e2835 / ((3.1415927f * _e3920) * _e3920)) * (0.5f / max(((_e3909 * _e2847) + (_e2827 * sqrt((((_e3909 * _e3909) * _e2844) + _e2835)))), 0.00001f)))) * 3.1415927f)) * _e3909) * _e3905));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4248 = local_65;
                    phi_12045_ = _e4248;
                    phi_11926_ = (_e3322 + bitcast<u32>(1i));
                }
            }
            let _e4292 = local_68;
            phi_12100_ = _e4292;
        }
        let _e3945 = phi_12100_;
        phi_12097_ = _e3945;
    }
    let _e3947 = phi_12097_;
    let _e3950 = global_8.member_1[1u];
    let _e3954 = global_8.member_5;
    let _e3956 = textureSample(global_29, global_5, _e262);
    let _e3959 = global_27;
    let _e3965 = -(length(_e1240));
    let _e3968 = global.member_7[3u];
    let _e3974 = global.member_9[3u];
    phi_12146_ = (1f - exp((_e3965 * _e3968)));
    if (_e3974 != 0f) {
        let _e3978 = (_e3974 * (_e1239 - _e1238).y);
        if (abs(_e3978) < 0.0001f) {
            phi_12143_ = (1f - (0.5f * _e3978));
        } else {
            phi_12143_ = ((1f - exp(min(-(_e3978), 60f))) / _e3978);
        }
        let _e3989 = phi_12143_;
        let _e3993 = global.member_6[1u];
        let _e3996 = global.member_6[3u];
        phi_12146_ = (1f - exp(((_e3965 * (_e3968 * exp(min((-(_e3974) * (_e3993 - _e3996)), 30f)))) * _e3989)));
    }
    let _e4007 = phi_12146_;
    let _e4009 = global.member_7;
    let _e4012 = mix((mix(_e3947, _e1881, vec3(_e3950)) + ((_e3954.xyz * _e3956.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3959.yzw))), _e4009.xyz, vec3(_e4007));
    let _e4015 = global.member_33[3u];
    phi_12147_ = _e4012;
    if (_e4015 > 0.5f) {
        phi_12147_ = (_e4012 / (vec3<f32>(1f, 1f, 1f) + _e4012));
    }
    let _e4020 = phi_12147_;
    global_30 = vec4<f32>(_e4020.x, _e4020.y, _e4020.z, ((_e430 * _e433) * _e420.w));
    let _e4025 = global_32;
    let _e4026 = global_33;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4026.w <= 0f) {
                phi_12148_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12148_ = (((_e4026.xy / vec2(_e4026.w)) - (_e4025.xy / vec2(_e4025.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4040 = phi_12148_;
    global_31 = _e4040;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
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
    global_32 = param_12;
    global_33 = param_13;
    function_();
    let _e30 = global_30;
    let _e31 = global_31;
    return FragmentOutput(_e30, _e31);
}

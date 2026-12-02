// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: f881ec5f27f8cadd
// glsl-fnv1a64: 1435de29f742ccf0

#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

template<typename T, size_t Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

// Implementation of the GLSL mod() function, which is slightly different than Metal fmod()
template<typename Tx, typename Ty>
inline Tx mod(Tx x, Ty y)
{
    return x - y * floor(x / y);
}

// Implementation of signed integer mod accurate to SPIR-V specification
template<typename Tx, typename Ty>
inline Tx spvSMod(Tx x, Ty y)
{
    Tx remainder = x - y * (x / y);
    return select(Tx(remainder + y), remainder, remainder == 0 || (x >= 0) == (y >= 0));
}

template <typename T>
static inline depth2d<T> spvDepthCast(texture2d<T> t)
{
    return reinterpret_cast<thread const depth2d<T> &>(t);
}

template <typename T>
static inline depth2d_array<T> spvDepthCast(texture2d_array<T> t)
{
    return reinterpret_cast<thread const depth2d_array<T> &>(t);
}

template <typename T>
static inline depthcube<T> spvDepthCast(texturecube<T> t)
{
    return reinterpret_cast<thread const depthcube<T> &>(t);
}

template <typename T>
static inline depthcube_array<T> spvDepthCast(texturecube_array<T> t)
{
    return reinterpret_cast<thread const depthcube_array<T> &>(t);
}

struct _258
{
    float4x4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    float4 _m7;
    float4 _m8;
    float4 _m9;
    float4 _m10;
    float4 _m11;
    float4 _m12;
    float4 _m13;
    float4x4 _m14[4];
    float4x4 _m15[8];
    float4 _m16;
    float4 _m17;
    float4 _m18;
    float4 _m19;
    float4 _m20;
    float4 _m21;
    float4 _m22;
    float4 _m23;
    float4 _m24;
    float4 _m25;
    float4 _m26[8];
    float4 _m27[4];
    float4 _m28[4];
    float4 _m29;
    float4x4 _m30;
    float4 _m31;
    float4 _m32;
    float4 _m33;
    float4 _m34;
};

struct _1377
{
    uint _m0[1];
};

struct _2073
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    float4 _m7;
};

struct _2758
{
    float4 _m0[1024];
};

struct _2792
{
    float4 _m0[1024];
};

struct _2800
{
    float4 _m0[1024];
};

struct _2894
{
    uint4 _m0[1024];
};

struct _2915
{
    uint4 _m0[1024];
};

constant float3 _11269 = {};
constant float2 _11307 = {};
constant float4 _11322 = {};

constant spvUnsafeArray<float3, 4> _864 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1181 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1190 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1785 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4259 [[color(0)]];
    float2 m_4267 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2767 [[user(locn0)]];
    float3 m_2144 [[user(locn1)]];
    float2 m_3134 [[user(locn2)]];
    float4 m_3167 [[user(locn3)]];
    float3 m_2178 [[user(locn4)]];
    float4 m_3497 [[user(locn5)]];
    float4 m_4268 [[user(locn6)]];
    float4 m_4269 [[user(locn7)]];
    float4 m_2149 [[user(locn8)]];
    float4 m_3187 [[user(locn9)]];
    float4 m_3765 [[user(locn10)]];
    float3 m_2285 [[user(locn11)]];
    float3 m_2287 [[user(locn12)]];
    float3 m_2289 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2073& _2075 [[buffer(2)]], constant _2758& _2760 [[buffer(3)]], constant _2792& _2794 [[buffer(4)]], constant _2800& _2802 [[buffer(5)]], constant _2894& _2896 [[buffer(6)]], constant _2915& _2917 [[buffer(7)]], constant _258& _260 [[buffer(15)]], const device _1377& _1379 [[buffer(22)]], texture2d<float> _280 [[texture(0)]], texture2d<float> _3158 [[texture(1)]], texture2d<float> _3576 [[texture(2)]], texture2d<float> _2542 [[texture(3)]], texture2d<float> _3081 [[texture(4)]], texture2d<float> _4146 [[texture(5)]], texture2d<float> _1723 [[texture(6)]], texture2d<float> _1829 [[texture(7)]], sampler _280Smplr [[sampler(0)]], sampler _1725 [[sampler(1)]], sampler _1831 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3148 = float2(dot(_2075._m2.xy, in.m_3134) + _2075._m2.z, dot(_2075._m3.xy, in.m_3134) + _2075._m3.z);
    bool _3152 = _2075._m7.x > 0.0;
    float4 _11238;
    float3 _11256;
    float3 _11276;
    float2 _11295;
    float4 _11314;
    float2 _11339;
    float4 _11359;
    float2 _11386;
    float4 _11408;
    if (_3152)
    {
        float3 _4396 = fast::normalize(transpose(float3x3(in.m_2285, in.m_2287, in.m_2289)) * fast::normalize(in.m_2144));
        float3 _4402 = fast::max(abs(_4396) - float3(0.5), float3(0.0));
        float3 _4405 = _4402 * _4402;
        float3 _4417 = _4405 / float3(fast::max((_4405.x + _4405.y) + _4405.z, 9.9999999392252902907785028219223e-09));
        float3 _4420 = in.m_2178 * _2075._m7.x;
        float3 _4422 = dfdx(in.m_2178);
        float3 _4424 = _4422 * _2075._m7.x;
        float3 _4426 = dfdy(in.m_2178);
        float3 _4428 = _4426 * _2075._m7.x;
        bool _4487 = (_2075._m7.y > 0.5) && (_2075._m7.y < 1.5);
        float2 _11226;
        if (_4487)
        {
            _11226 = _4420.yz;
        }
        else
        {
            _11226 = float2(_4420.z, -_4420.y);
        }
        float2 _4436 = _11226 + _2075._m7.zw;
        bool _4504 = _2075._m7.y > 1.5;
        float2 _11227;
        if (_4504)
        {
            _11227 = _4420.zx;
        }
        else
        {
            _11227 = _4420.xz;
        }
        float2 _4441 = _11227 + _2075._m7.zw;
        float2 _11228;
        if (_4487)
        {
            _11228 = _4420.yx;
        }
        else
        {
            _11228 = float2(_4420.x, -_4420.y);
        }
        float2 _4446 = _11228 + _2075._m7.zw;
        float2 _11229;
        if (_4487)
        {
            _11229 = _4424.yz;
        }
        else
        {
            _11229 = float2(_4424.z, -_4424.y);
        }
        float2 _11230;
        if (_4487)
        {
            _11230 = _4428.yz;
        }
        else
        {
            _11230 = float2(_4428.z, -_4428.y);
        }
        float4 _4457 = float4(_11229, _11230);
        float2 _11231;
        if (_4504)
        {
            _11231 = _4424.zx;
        }
        else
        {
            _11231 = _4424.xz;
        }
        float2 _11232;
        if (_4504)
        {
            _11232 = _4428.zx;
        }
        else
        {
            _11232 = _4428.xz;
        }
        float4 _4468 = float4(_11231, _11232);
        float2 _11233;
        if (_4487)
        {
            _11233 = _4424.yx;
        }
        else
        {
            _11233 = float2(_4424.x, -_4424.y);
        }
        float2 _11234;
        if (_4487)
        {
            _11234 = _4428.yx;
        }
        else
        {
            _11234 = float2(_4428.x, -_4428.y);
        }
        float4 _4479 = float4(_11233, _11234);
        float _4643 = _4417.x;
        float4 _11235;
        if (_4643 > 0.0)
        {
            _11235 = _3158.sample(_1725, _4436, gradient2d(_4457.xy, _4457.zw)) * _4643;
        }
        else
        {
            _11235 = float4(0.0);
        }
        float _4662 = _4417.y;
        float4 _11236;
        if (_4662 > 0.0)
        {
            _11236 = _11235 + (_3158.sample(_1725, _4441, gradient2d(_4468.xy, _4468.zw)) * _4662);
        }
        else
        {
            _11236 = _11235;
        }
        float _4681 = _4417.z;
        float4 _11237;
        if (_4681 > 0.0)
        {
            _11237 = _11236 + (_3158.sample(_1725, _4446, gradient2d(_4479.xy, _4479.zw)) * _4681);
        }
        else
        {
            _11237 = _11236;
        }
        _11408 = _4479;
        _11386 = _4446;
        _11359 = _4468;
        _11339 = _4441;
        _11314 = _4457;
        _11295 = _4436;
        _11276 = _4417;
        _11256 = _4396;
        _11238 = _11237;
    }
    else
    {
        _11408 = _11322;
        _11386 = _11307;
        _11359 = _11322;
        _11339 = _11307;
        _11314 = _11322;
        _11295 = _11307;
        _11276 = _11269;
        _11256 = _11269;
        _11238 = _3158.sample(_1725, _3148);
    }
    float3 _3191 = ((in.m_3167.xyz * _2075._m0.xyz) * _11238.xyz) * in.m_3187.xyz;
    float3 _11241;
    if (_2075._m1.x > 0.5)
    {
        float2 _3206 = floor(in.m_2767.xz * float2(0.5));
        _11241 = _3191 * ((mod(abs(_3206.x + _3206.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _11241 = _3191;
    }
    float3 _11577;
    float _12157;
    float2 _12230;
    if (_2075._m3.w > 0.5)
    {
        float3 _4758;
        float2 _4765;
        float _11239;
        do
        {
            float3 _4729 = float4(_2075._m2.w, _2075._m3.w, 0.0, 0.0).xyy;
            float3 _4732 = floor(_4729 * float3(1.52587890625e-05));
            float3 _4737 = _4729 - (_4732 * 65536.0);
            float3 _4740 = floor(_4737 * float3(0.00390625));
            float3 _4748 = _4737 - (_4740 * 256.0);
            _4758 = (float3(_4748.x, _4740.x, _4732.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4765 = float2(_4748.y, _4740.y) * float2(0.0039215688593685626983642578125);
            float _4768 = _4732.y - 128.0;
            float _4774 = floor(_4768 * 0.03125) * 0.3333333432674407958984375;
            float3 _4780 = fast::normalize(in.m_2144);
            float _4784 = dot(_4780, in.m_2149.xyz);
            float _4796 = (_4784 / fast::max(length(in.m_2149.xyz - (_4780 * _4784)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4796) < (-2.0))
            {
                _11239 = 0.0;
                break;
            }
            float3 _4804 = in.m_2178 * (4.0 * exp2(mod(_4768, 32.0) * 0.3333333432674407958984375));
            float3 _4848 = floor(_4804);
            float3 _4851 = _4804 - _4848;
            float3 _4859 = (_4851 * _4851) * (float3(3.0) - (_4851 * 2.0));
            uint3 _4926 = uint3(int3(_4848));
            uint _4939 = (((_4926.x * 1597334677u) ^ (_4926.y * 3812015801u)) ^ (_4926.z * 2798796415u)) * 1597334677u;
            uint3 _4954 = uint3(int3(_4848 + float3(1.0, 0.0, 0.0)));
            uint _4967 = (((_4954.x * 1597334677u) ^ (_4954.y * 3812015801u)) ^ (_4954.z * 2798796415u)) * 1597334677u;
            float _4868 = _4859.x;
            uint3 _4982 = uint3(int3(_4848 + float3(0.0, 1.0, 0.0)));
            uint _4995 = (((_4982.x * 1597334677u) ^ (_4982.y * 3812015801u)) ^ (_4982.z * 2798796415u)) * 1597334677u;
            uint3 _5010 = uint3(int3(_4848 + float3(1.0, 1.0, 0.0)));
            uint _5023 = (((_5010.x * 1597334677u) ^ (_5010.y * 3812015801u)) ^ (_5010.z * 2798796415u)) * 1597334677u;
            float _4884 = _4859.y;
            uint3 _5038 = uint3(int3(_4848 + float3(0.0, 0.0, 1.0)));
            uint _5051 = (((_5038.x * 1597334677u) ^ (_5038.y * 3812015801u)) ^ (_5038.z * 2798796415u)) * 1597334677u;
            uint3 _5066 = uint3(int3(_4848 + float3(1.0, 0.0, 1.0)));
            uint _5079 = (((_5066.x * 1597334677u) ^ (_5066.y * 3812015801u)) ^ (_5066.z * 2798796415u)) * 1597334677u;
            uint3 _5094 = uint3(int3(_4848 + float3(0.0, 1.0, 1.0)));
            uint _5107 = (((_5094.x * 1597334677u) ^ (_5094.y * 3812015801u)) ^ (_5094.z * 2798796415u)) * 1597334677u;
            uint3 _5122 = uint3(int3(_4848 + float3(1.0)));
            uint _5135 = (((_5122.x * 1597334677u) ^ (_5122.y * 3812015801u)) ^ (_5122.z * 2798796415u)) * 1597334677u;
            float3 _4810 = (_4804 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5161 = floor(_4810);
            float3 _5164 = _4810 - _5161;
            float3 _5172 = (_5164 * _5164) * (float3(3.0) - (_5164 * 2.0));
            uint3 _5239 = uint3(int3(_5161));
            uint _5252 = (((_5239.x * 1597334677u) ^ (_5239.y * 3812015801u)) ^ (_5239.z * 2798796415u)) * 1597334677u;
            uint3 _5267 = uint3(int3(_5161 + float3(1.0, 0.0, 0.0)));
            uint _5280 = (((_5267.x * 1597334677u) ^ (_5267.y * 3812015801u)) ^ (_5267.z * 2798796415u)) * 1597334677u;
            float _5181 = _5172.x;
            uint3 _5295 = uint3(int3(_5161 + float3(0.0, 1.0, 0.0)));
            uint _5308 = (((_5295.x * 1597334677u) ^ (_5295.y * 3812015801u)) ^ (_5295.z * 2798796415u)) * 1597334677u;
            uint3 _5323 = uint3(int3(_5161 + float3(1.0, 1.0, 0.0)));
            uint _5336 = (((_5323.x * 1597334677u) ^ (_5323.y * 3812015801u)) ^ (_5323.z * 2798796415u)) * 1597334677u;
            float _5197 = _5172.y;
            uint3 _5351 = uint3(int3(_5161 + float3(0.0, 0.0, 1.0)));
            uint _5364 = (((_5351.x * 1597334677u) ^ (_5351.y * 3812015801u)) ^ (_5351.z * 2798796415u)) * 1597334677u;
            uint3 _5379 = uint3(int3(_5161 + float3(1.0, 0.0, 1.0)));
            uint _5392 = (((_5379.x * 1597334677u) ^ (_5379.y * 3812015801u)) ^ (_5379.z * 2798796415u)) * 1597334677u;
            uint3 _5407 = uint3(int3(_5161 + float3(0.0, 1.0, 1.0)));
            uint _5420 = (((_5407.x * 1597334677u) ^ (_5407.y * 3812015801u)) ^ (_5407.z * 2798796415u)) * 1597334677u;
            uint3 _5435 = uint3(int3(_5161 + float3(1.0)));
            uint _5448 = (((_5435.x * 1597334677u) ^ (_5435.y * 3812015801u)) ^ (_5435.z * 2798796415u)) * 1597334677u;
            float _4815 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4774);
            float _4819 = ((mix(mix(mix(float((_4939 ^ (_4939 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4967 ^ (_4967 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4868), mix(float((_4995 ^ (_4995 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5023 ^ (_5023 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4868), _4884), mix(mix(float((_5051 ^ (_5051 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5079 ^ (_5079 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4868), mix(float((_5107 ^ (_5107 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5135 ^ (_5135 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4868), _4884), _4859.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5252 ^ (_5252 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5280 ^ (_5280 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5181), mix(float((_5308 ^ (_5308 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5336 ^ (_5336 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5181), _5197), mix(mix(float((_5364 ^ (_5364 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5392 ^ (_5392 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5181), mix(float((_5420 ^ (_5420 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5448 ^ (_5448 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5181), _5197), _5172.z) * 0.3499999940395355224609375)) - 0.5;
            _11239 = smoothstep(-_4815, _4815, (_4796 + (-24.450000762939453125)) + (_4819 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4774)));
            break;
        } while(false);
        _12230 = _4765;
        _12157 = _11239;
        _11577 = mix(_11241, (in.m_3167.xyz * _4758) * mix(float3(1.0), _11238.xyz * 2.0, float3(0.5)), float3(_11239));
    }
    else
    {
        _12230 = float2(0.0);
        _12157 = 0.0;
        _11577 = _11241;
    }
    float3 _3248 = fast::normalize(in.m_2144);
    bool _3252 = _2075._m6.w < (-0.5);
    float3 _11245;
    float3 _11253;
    float4 _12041;
    if (_3252)
    {
        float4 _3262 = _3081.sample(_1725, in.m_3134);
        float3 _3272 = in.m_2149.xyz - (_3248 * dot(_3248, in.m_2149.xyz));
        float3 _11244;
        if (dot(_3272, _3272) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3281 = fast::normalize(_3272);
            _11244 = fast::normalize(((_3281 * ((_3262.x * 2.0) - 1.0)) + ((cross(_3248, _3281) * ((in.m_2149.w < 0.0) ? (-1.0) : 1.0)) * ((_3262.y * 2.0) - 1.0))) + (_3248 * ((_3262.z * 2.0) - 1.0)));
        }
        else
        {
            _11244 = _3248;
        }
        float3 _11271;
        if (_3152)
        {
            _11271 = fast::normalize(transpose(float3x3(in.m_2285, in.m_2287, in.m_2289)) * _11244);
        }
        else
        {
            _11271 = _11256;
        }
        _12041 = _3262;
        _11253 = _11271;
        _11245 = _11244;
    }
    else
    {
        _12041 = float4(0.5, 0.5, 1.0, 1.0);
        _11253 = _11256;
        _11245 = _3248;
    }
    bool _3337 = _2075._m6.y > 0.5;
    float3 _11431;
    if (_3337 && _3152)
    {
        bool _5495 = (_2075._m7.y > 0.5) && (_2075._m7.y < 1.5);
        float3 _5498 = sign(_11253 + float3(9.9999999747524270787835121154785e-07));
        float3 _11377;
        if (_11276.x > 0.0)
        {
            bool3 _5504 = bool3(_5495);
            float3 _5505 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5504);
            float3 _5508 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5504);
            float3 _5513 = float3(_5498.x, 0.0, 0.0);
            float4 _5626 = _2542.sample(_1725, _11295, gradient2d(_11314.xy, _11314.zw));
            float3 _11327;
            if (_2075._m6.z > 0.5)
            {
                float2 _11326;
                if (_2075._m6.z > 1.5)
                {
                    _11326 = _5626.xw;
                }
                else
                {
                    _11326 = _5626.xy;
                }
                float2 _5688 = (_11326 * 2.0) - float2(1.0);
                _11327 = float3(_5688, sqrt(fast::clamp(1.0 - dot(_5688, _5688), 0.0, 1.0)));
            }
            else
            {
                _11327 = (_5626.xyz * 2.0) - float3(1.0);
            }
            float2 _5710 = _11327.xy * _2075._m4.z;
            float3 _10943 = _11327;
            _10943.x = _5710.x;
            _10943.y = _5710.y;
            float3 _5638 = float3(dot(_11253, _5505), dot(_11253, _5508), dot(_11253, _5513)) + float3(0.0, 0.0, 1.0);
            float3 _5640 = _10943 * float3(-1.0, -1.0, 1.0);
            float3 _5651 = ((_5638 * dot(_5638, _5640)) / float3(_5638.z)) - _5640;
            _11377 = (((_5505 * _5651.x) + (_5508 * _5651.y)) + (_5513 * _5651.z)) * _11276.x;
        }
        else
        {
            _11377 = float3(0.0);
        }
        float3 _11426;
        if (_11276.y > 0.0)
        {
            bool3 _5529 = bool3(_2075._m7.y > 1.5);
            float3 _5530 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5529);
            float3 _5534 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5529);
            float3 _5539 = float3(0.0, _5498.y, 0.0);
            float4 _5731 = _2542.sample(_1725, _11339, gradient2d(_11359.xy, _11359.zw));
            float3 _11371;
            if (_2075._m6.z > 0.5)
            {
                float2 _11370;
                if (_2075._m6.z > 1.5)
                {
                    _11370 = _5731.xw;
                }
                else
                {
                    _11370 = _5731.xy;
                }
                float2 _5793 = (_11370 * 2.0) - float2(1.0);
                _11371 = float3(_5793, sqrt(fast::clamp(1.0 - dot(_5793, _5793), 0.0, 1.0)));
            }
            else
            {
                _11371 = (_5731.xyz * 2.0) - float3(1.0);
            }
            float2 _5815 = _11371.xy * _2075._m4.z;
            float3 _10954 = _11371;
            _10954.x = _5815.x;
            _10954.y = _5815.y;
            float3 _5743 = float3(dot(_11253, _5530), dot(_11253, _5534), dot(_11253, _5539)) + float3(0.0, 0.0, 1.0);
            float3 _5745 = _10954 * float3(-1.0, -1.0, 1.0);
            float3 _5756 = ((_5743 * dot(_5743, _5745)) / float3(_5743.z)) - _5745;
            _11426 = _11377 + ((((_5530 * _5756.x) + (_5534 * _5756.y)) + (_5539 * _5756.z)) * _11276.y);
        }
        else
        {
            _11426 = _11377;
        }
        float3 _11427;
        if (_11276.z > 0.0)
        {
            bool3 _5554 = bool3(_5495);
            float3 _5555 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5554);
            float3 _5558 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5554);
            float3 _5563 = float3(0.0, 0.0, _5498.z);
            float4 _5836 = _2542.sample(_1725, _11386, gradient2d(_11408.xy, _11408.zw));
            float3 _11420;
            if (_2075._m6.z > 0.5)
            {
                float2 _11419;
                if (_2075._m6.z > 1.5)
                {
                    _11419 = _5836.xw;
                }
                else
                {
                    _11419 = _5836.xy;
                }
                float2 _5898 = (_11419 * 2.0) - float2(1.0);
                _11420 = float3(_5898, sqrt(fast::clamp(1.0 - dot(_5898, _5898), 0.0, 1.0)));
            }
            else
            {
                _11420 = (_5836.xyz * 2.0) - float3(1.0);
            }
            float2 _5920 = _11420.xy * _2075._m4.z;
            float3 _10965 = _11420;
            _10965.x = _5920.x;
            _10965.y = _5920.y;
            float3 _5848 = float3(dot(_11253, _5555), dot(_11253, _5558), dot(_11253, _5563)) + float3(0.0, 0.0, 1.0);
            float3 _5850 = _10965 * float3(-1.0, -1.0, 1.0);
            float3 _5861 = ((_5848 * dot(_5848, _5850)) / float3(_5848.z)) - _5850;
            _11427 = _11426 + ((((_5555 * _5861.x) + (_5558 * _5861.y)) + (_5563 * _5861.z)) * _11276.z);
        }
        else
        {
            _11427 = _11426;
        }
        float3 _5584 = cross(in.m_2285, in.m_2287);
        _11431 = fast::normalize((float3x3(cross(in.m_2287, in.m_2289), cross(in.m_2289, in.m_2285), _5584) * _11427) * ((dot(_5584, in.m_2289) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11432;
        if (_3337)
        {
            float3 _3358 = in.m_2149.xyz - (_11245 * dot(_11245, in.m_2149.xyz));
            float3 _11433;
            if (dot(_3358, _3358) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3366 = fast::normalize(_3358);
                float4 _3381 = _2542.sample(_1725, _3148);
                float3 _11248;
                if (_2075._m6.z > 0.5)
                {
                    float2 _11247;
                    if (_2075._m6.z > 1.5)
                    {
                        _11247 = _3381.xw;
                    }
                    else
                    {
                        _11247 = _3381.xy;
                    }
                    float2 _3402 = (_11247 * 2.0) - float2(1.0);
                    _11248 = float3(_3402, sqrt(fast::clamp(1.0 - dot(_3402, _3402), 0.0, 1.0)));
                }
                else
                {
                    _11248 = (_3381.xyz * 2.0) - float3(1.0);
                }
                float2 _3424 = _11248.xy * _2075._m4.z;
                _11433 = fast::normalize(((_3366 * _3424.x) + ((cross(_11245, _3366) * ((in.m_2149.w < 0.0) ? (-1.0) : 1.0)) * _3424.y)) + (_11245 * _11248.z));
            }
            else
            {
                _11433 = _11245;
            }
            _11432 = _11433;
        }
        else
        {
            _11432 = _11245;
        }
        _11431 = _11432;
    }
    bool _3447 = _2075._m5.w > 0.5;
    float _11428;
    if (_3447)
    {
        _11428 = fast::clamp(_2075._m1.z, 0.0, 1.0);
    }
    else
    {
        _11428 = 0.0;
    }
    bool _3465;
    if (_3447)
    {
        _3465 = !gl_FrontFacing;
    }
    else
    {
        _3465 = _3447;
    }
    float3 _12315;
    if (_3465 && (_11428 <= 0.0))
    {
        _12315 = -_11431;
    }
    else
    {
        _12315 = _11431;
    }
    float3 _3477 = fast::normalize(_260._m4.xyz);
    float3 _3483 = _260._m6.xyz - in.m_2767;
    float3 _3484 = fast::normalize(_3483);
    float3 _3489 = fast::normalize(_3477 + _3484);
    float3 _3495 = _3248 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3500 = in.m_3497.x > 0.5;
    float3 _12296;
    float _12376;
    if ((_260._m5.w > 0.5) && _3500)
    {
        float _5962;
        float _11511;
        float3 _11512;
        do
        {
            int _5954 = int(_260._m21.x);
            _5962 = dot(_260._m20.xyz, in.m_2767) + _260._m20.w;
            int _11434;
            _11434 = 0;
            for (;;)
            {
                bool _5968 = _11434 < (_5954 - 1);
                bool _5976;
                if (_5968)
                {
                    _5976 = _5962 > _260._m16[_11434];
                }
                else
                {
                    _5976 = _5968;
                }
                if (_5976)
                {
                    _11434++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5962 > _260._m16[_11434])
            {
                _11512 = float3(1.0);
                _11511 = 1.0;
                break;
            }
            float _6097;
            bool _6098;
            float _5994 = dot(_3495, _3477);
            float _6000 = sqrt(fast::max(1.0 - (_5994 * _5994), 0.0));
            float _11436;
            do
            {
                _6097 = _260._m25.z;
                _6098 = _6097 <= 0.0;
                if (_6098)
                {
                    _11436 = _260._m22.z;
                    break;
                }
                _11436 = fast::max(_260._m25.w * (length(float3(_260._m14[_11434][0].x, _260._m14[_11434][1].x, _260._m14[_11434][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                break;
            } while(false);
            float _11454;
            do
            {
                float4 _6155 = _260._m14[_11434] * float4(in.m_2767 + (_3495 * (_260._m18[_11434] * (1.0 + (_11436 * _6000)))), 1.0);
                float _6158 = _6155.x;
                bool _6159 = _6158 < 0.0;
                bool _6166;
                if (!_6159)
                {
                    _6166 = _6158 > 1.0;
                }
                else
                {
                    _6166 = _6159;
                }
                bool _6173;
                if (!_6166)
                {
                    _6173 = _6155.y < 0.0;
                }
                else
                {
                    _6173 = _6166;
                }
                bool _6180;
                if (!_6173)
                {
                    _6180 = _6155.y > 1.0;
                }
                else
                {
                    _6180 = _6173;
                }
                if (_6180)
                {
                    _11454 = 1.0;
                    break;
                }
                float2 _6193 = float2(float(_11434 & 1), float(_11434 >> 1)) * _260._m23.xy;
                float _6200 = fast::min(_6155.z, 1.0) - _260._m19[_11434];
                float2 _6223 = _6193 + (_6155.xy * _260._m23.xy);
                float2 _6236 = _260._m22.xy * 0.5;
                float4 _6249 = float4(_6193 + _6236, (_6193 + _260._m23.xy) - _6236);
                float _11452;
                do
                {
                    int _6266 = int(_6097);
                    if (_6266 > 0)
                    {
                        float2 _6300 = _260._m22.xy * _11436;
                        float _6302 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6310 = 1.0 / float(_6266);
                        float _11450;
                        float _11451;
                        float2 _11453;
                        _11453 = float2(cos(_6302), sin(_6302));
                        _11451 = 0.0;
                        _11450 = 0.0;
                        for (int _11449 = 0; _11449 < _6266; )
                        {
                            float _6321 = (float(_11449) + 0.5) * _6310;
                            float _6328 = 1.0 - (0.5 * _6321);
                            float2 _6338 = fast::clamp(_6223 + ((_11453 * sqrt(_6321)) * _6300), _6249.xy, _6249.zw);
                            _11453 = float2((_11453.x * (-0.7373688220977783203125)) - (_11453.y * 0.675490319728851318359375), (_11453.x * 0.675490319728851318359375) + (_11453.y * (-0.7373688220977783203125)));
                            _11451 += _6328;
                            _11450 += (_6328 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6338, _6200).xy, _6200));
                            _11449++;
                            continue;
                        }
                        _11452 = _11450 / _11451;
                        break;
                    }
                    float _11448;
                    do
                    {
                        int _6414 = int(_260._m22.z);
                        if (_6414 <= 0)
                        {
                            _11448 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6223, _6249.xy, _6249.zw), _6200).xy, _6200);
                            break;
                        }
                        float2 _6437 = (_6223 / _260._m22.xy) + float2(0.5);
                        float2 _6438 = floor(_6437);
                        float2 _6443 = _6437 - _6438;
                        float2 _6446 = _6438 - float2(0.5);
                        bool _6450 = _6414 == 1;
                        spvUnsafeArray<float2, 3> _6398;
                        spvUnsafeArray<float2, 3> _6399;
                        if (_6450)
                        {
                            float2 _6453 = _6443 * 2.0;
                            _6398[0] = float2(3.0) - _6453;
                            _6398[1] = float2(1.0) + _6453;
                            _6399[0] = ((float2(2.0) - _6443) / _6398[0]) - float2(1.0);
                            _6399[1] = (_6443 / _6398[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6480 = _6443 * 3.0;
                            _6398[0] = float2(4.0) - _6480;
                            _6398[1] = float2(7.0);
                            _6398[2] = float2(1.0) + _6480;
                            _6399[0] = ((float2(3.0) - (_6443 * 2.0)) / _6398[0]) - float2(2.0);
                            _6399[1] = (float2(3.0) + _6443) / _6398[1];
                            _6399[2] = (_6443 / _6398[2]) + float2(2.0);
                        }
                        int _12920 = _6450 ? 2 : 3;
                        int _11438;
                        float _11441;
                        _11441 = 0.0;
                        _11438 = 0;
                        float _11447;
                        for (; _11438 < _12920; _11441 = _11447, _11438++)
                        {
                            _11447 = _11441;
                            for (int _11444 = 0; _11444 < _12920; )
                            {
                                float2 _6542 = fast::clamp(_260._m22.xy * (_6446 + float2(_6399[_11444].x, _6399[_11438].y)), _6249.xy, _6249.zw);
                                _11447 += ((_6398[_11444].x * _6398[_11438].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6542, _6200).xy, _6200));
                                _11444++;
                                continue;
                            }
                        }
                        _11448 = _11441 * (_6450 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11452 = _11448;
                    break;
                } while(false);
                _11454 = _11452;
                break;
            } while(false);
            float3 _11506;
            float _11509;
            if (_5962 > _260._m17[_11434])
            {
                float _6036 = (_5962 - _260._m17[_11434]) / (_260._m16[_11434] - _260._m17[_11434]);
                int _6038 = _11434 + 1;
                float3 _11507;
                float _11510;
                if (_6038 < _5954)
                {
                    float _11465;
                    do
                    {
                        if (_6098)
                        {
                            _11465 = _260._m22.z;
                            break;
                        }
                        _11465 = fast::max(_260._m25.w * (length(float3(_260._m14[_6038][0].x, _260._m14[_6038][1].x, _260._m14[_6038][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11484;
                    do
                    {
                        float4 _6641 = _260._m14[_6038] * float4(in.m_2767 + (_3495 * (_260._m18[_6038] * (1.0 + (_11465 * _6000)))), 1.0);
                        float _6644 = _6641.x;
                        bool _6645 = _6644 < 0.0;
                        bool _6652;
                        if (!_6645)
                        {
                            _6652 = _6644 > 1.0;
                        }
                        else
                        {
                            _6652 = _6645;
                        }
                        bool _6659;
                        if (!_6652)
                        {
                            _6659 = _6641.y < 0.0;
                        }
                        else
                        {
                            _6659 = _6652;
                        }
                        bool _6666;
                        if (!_6659)
                        {
                            _6666 = _6641.y > 1.0;
                        }
                        else
                        {
                            _6666 = _6659;
                        }
                        if (_6666)
                        {
                            _11484 = 1.0;
                            break;
                        }
                        float2 _6679 = float2(float(_6038 & 1), float(_6038 >> 1)) * _260._m23.xy;
                        float _6686 = fast::min(_6641.z, 1.0) - _260._m19[_6038];
                        float2 _6709 = _6679 + (_6641.xy * _260._m23.xy);
                        float2 _6722 = _260._m22.xy * 0.5;
                        float4 _6735 = float4(_6679 + _6722, (_6679 + _260._m23.xy) - _6722);
                        float _11482;
                        do
                        {
                            int _6752 = int(_6097);
                            if (_6752 > 0)
                            {
                                float2 _6786 = _260._m22.xy * _11465;
                                float _6788 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6796 = 1.0 / float(_6752);
                                float _11480;
                                float _11481;
                                float2 _11483;
                                _11483 = float2(cos(_6788), sin(_6788));
                                _11481 = 0.0;
                                _11480 = 0.0;
                                for (int _11479 = 0; _11479 < _6752; )
                                {
                                    float _6807 = (float(_11479) + 0.5) * _6796;
                                    float _6814 = 1.0 - (0.5 * _6807);
                                    float2 _6824 = fast::clamp(_6709 + ((_11483 * sqrt(_6807)) * _6786), _6735.xy, _6735.zw);
                                    _11483 = float2((_11483.x * (-0.7373688220977783203125)) - (_11483.y * 0.675490319728851318359375), (_11483.x * 0.675490319728851318359375) + (_11483.y * (-0.7373688220977783203125)));
                                    _11481 += _6814;
                                    _11480 += (_6814 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6824, _6686).xy, _6686));
                                    _11479++;
                                    continue;
                                }
                                _11482 = _11480 / _11481;
                                break;
                            }
                            float _11478;
                            do
                            {
                                int _6900 = int(_260._m22.z);
                                if (_6900 <= 0)
                                {
                                    _11478 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6709, _6735.xy, _6735.zw), _6686).xy, _6686);
                                    break;
                                }
                                float2 _6923 = (_6709 / _260._m22.xy) + float2(0.5);
                                float2 _6924 = floor(_6923);
                                float2 _6929 = _6923 - _6924;
                                float2 _6932 = _6924 - float2(0.5);
                                bool _6936 = _6900 == 1;
                                spvUnsafeArray<float2, 3> _6884;
                                spvUnsafeArray<float2, 3> _6885;
                                if (_6936)
                                {
                                    float2 _6939 = _6929 * 2.0;
                                    _6884[0] = float2(3.0) - _6939;
                                    _6884[1] = float2(1.0) + _6939;
                                    _6885[0] = ((float2(2.0) - _6929) / _6884[0]) - float2(1.0);
                                    _6885[1] = (_6929 / _6884[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6966 = _6929 * 3.0;
                                    _6884[0] = float2(4.0) - _6966;
                                    _6884[1] = float2(7.0);
                                    _6884[2] = float2(1.0) + _6966;
                                    _6885[0] = ((float2(3.0) - (_6929 * 2.0)) / _6884[0]) - float2(2.0);
                                    _6885[1] = (float2(3.0) + _6929) / _6884[1];
                                    _6885[2] = (_6929 / _6884[2]) + float2(2.0);
                                }
                                int _12922 = _6936 ? 2 : 3;
                                int _11468;
                                float _11471;
                                _11471 = 0.0;
                                _11468 = 0;
                                float _11477;
                                for (; _11468 < _12922; _11471 = _11477, _11468++)
                                {
                                    _11477 = _11471;
                                    for (int _11474 = 0; _11474 < _12922; )
                                    {
                                        float2 _7028 = fast::clamp(_260._m22.xy * (_6932 + float2(_6885[_11474].x, _6885[_11468].y)), _6735.xy, _6735.zw);
                                        _11477 += ((_6884[_11474].x * _6884[_11468].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_7028, _6686).xy, _6686));
                                        _11474++;
                                        continue;
                                    }
                                }
                                _11478 = _11471 * (_6936 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11482 = _11478;
                            break;
                        } while(false);
                        _11484 = _11482;
                        break;
                    } while(false);
                    _11510 = mix(_11454, _11484, _6036);
                    _11507 = mix(_864[_11434], _864[_6038], float3(_6036));
                }
                else
                {
                    _11510 = mix(_11454, 1.0, _6036);
                    _11507 = _864[_11434];
                }
                _11509 = _11510;
                _11506 = _11507;
            }
            else
            {
                _11509 = _11454;
                _11506 = _864[_11434];
            }
            _11512 = select(float3(1.0), _11506, bool3(_260._m22.w > 0.5));
            _11511 = _11509;
            break;
        } while(false);
        float _12377;
        if (_11511 > 0.0)
        {
            float _11557;
            do
            {
                float _7085 = smoothstep(0.0, 0.100000001490116119384765625, dot(_3495, _3477));
                if ((_260._m21.y < 0.5) || (_7085 <= 0.0))
                {
                    _11557 = 1.0;
                    break;
                }
                int _7096 = int(_260._m24.w);
                int2 _7099 = int2(gl_FragCoord.xy);
                float2 _7106 = float2(_7099) / float2(float(1 << _7096));
                int2 _7110 = _7099 >> int2(_7096);
                int _7113 = int(_260._m21.y);
                float _7124 = (0.00999999977648258209228515625 * _5962) + 0.00200000009499490261077880859375;
                float _11541;
                float _11542;
                _11542 = 0.0;
                _11541 = 0.0;
                float _11548;
                float _11552;
                for (int _11540 = -1; _11540 <= 1; _11542 = _11548, _11541 = _11552, _11540++)
                {
                    _11552 = _11541;
                    _11548 = _11542;
                    float _12870;
                    float _12871;
                    for (int _11543 = -1; _11543 <= 1; _11552 = _12871, _11548 = _12870, _11543++)
                    {
                        int2 _7139 = _7110 + int2(_11543, _11540);
                        int _7141 = _7139.x;
                        bool _7142 = _7141 < 0;
                        bool _7149;
                        if (!_7142)
                        {
                            _7149 = _7139.y < 0;
                        }
                        else
                        {
                            _7149 = _7142;
                        }
                        bool _7157;
                        if (!_7149)
                        {
                            _7157 = _7141 >= _7113;
                        }
                        else
                        {
                            _7157 = _7149;
                        }
                        if (_7157)
                        {
                            _12871 = _11552;
                            _12870 = _11548;
                            continue;
                        }
                        float2 _7166 = fast::max(float2(1.5) - abs(_7106 - float2(_7139)), float2(0.0));
                        float _7171 = _7166.x * _7166.y;
                        int _7178 = (_7139.y * _7113) + _7141;
                        bool _7182 = _7171 <= 0.0;
                        bool _7194;
                        if (!_7182)
                        {
                            _7194 = abs(as_type<float>(_1379._m0[_7178] & 4294967040u) - _5962) > _7124;
                        }
                        else
                        {
                            _7194 = _7182;
                        }
                        if (_7194)
                        {
                            _12871 = _11552;
                            _12870 = _11548;
                            continue;
                        }
                        _12871 = _11552 + _7171;
                        _12870 = _11548 + (_7171 * float(_1379._m0[_7178] & 255u));
                    }
                }
                if (_11541 <= 0.0)
                {
                    _11557 = 1.0;
                    break;
                }
                _11557 = mix(1.0, _11542 / (255.0 * _11541), _7085);
                break;
            } while(false);
            _12377 = _11511 * _11557;
        }
        else
        {
            _12377 = _11511;
        }
        _12376 = _12377;
        _12296 = _11577 * _11512;
    }
    else
    {
        _12376 = 1.0;
        _12296 = _11577;
    }
    float3 _3539 = _260._m5.xyz * _260._m4.w;
    bool _3543 = _2075._m6.w > 0.5;
    float _11988;
    if (_3543)
    {
        _11988 = 1.0;
    }
    else
    {
        float4 _11987;
        if (_3152)
        {
            float4 _11883;
            if (_11276.x > 0.0)
            {
                _11883 = _3081.sample(_1725, _11295, gradient2d(_11314.xy, _11314.zw)) * _11276.x;
            }
            else
            {
                _11883 = float4(0.0);
            }
            float4 _11985;
            if (_11276.y > 0.0)
            {
                _11985 = _11883 + (_3081.sample(_1725, _11339, gradient2d(_11359.xy, _11359.zw)) * _11276.y);
            }
            else
            {
                _11985 = _11883;
            }
            float4 _11986;
            if (_11276.z > 0.0)
            {
                _11986 = _11985 + (_3081.sample(_1725, _11386, gradient2d(_11408.xy, _11408.zw)) * _11276.z);
            }
            else
            {
                _11986 = _11985;
            }
            _11987 = _11986;
        }
        else
        {
            _11987 = _3081.sample(_1725, _3148);
        }
        _11988 = 1.0 + (_2075._m4.w * (_11987.x - 1.0));
    }
    float _12094;
    if (_3252)
    {
        float4 _12027;
        if (_3152)
        {
            float4 _12013;
            if (_11276.x > 0.0)
            {
                _12013 = _3576.sample(_1725, _11295, gradient2d(_11314.xy, _11314.zw)) * _11276.x;
            }
            else
            {
                _12013 = float4(0.0);
            }
            float4 _12025;
            if (_11276.y > 0.0)
            {
                _12025 = _12013 + (_3576.sample(_1725, _11339, gradient2d(_11359.xy, _11359.zw)) * _11276.y);
            }
            else
            {
                _12025 = _12013;
            }
            float4 _12026;
            if (_11276.z > 0.0)
            {
                _12026 = _12025 + (_3576.sample(_1725, _11386, gradient2d(_11408.xy, _11408.zw)) * _11276.z);
            }
            else
            {
                _12026 = _12025;
            }
            _12027 = _12026;
        }
        else
        {
            _12027 = _3576.sample(_1725, _3148);
        }
        _12094 = (1.0 + (_2075._m4.w * (_12027.x - 1.0))) * _12041.w;
    }
    else
    {
        _12094 = _11988;
    }
    float _3595 = abs(in.m_2149.w);
    float _12479;
    if (_3595 > 0.0)
    {
        _12479 = _12094 * fast::min(_3595, 1.0);
    }
    else
    {
        _12479 = _12094;
    }
    float3 _12667;
    if (!_3447)
    {
        float _3611 = dot(_12315, _3477);
        float3 _12659;
        if (_260._m29.x > 0.5)
        {
            float _7407 = (_260._m29.z * _12315.x) - (_260._m29.w * _12315.z);
            float _7420 = (_260._m29.w * _12315.x) + (_260._m29.z * _12315.z);
            float _7438 = 1.09254801273345947265625 * _7407;
            spvUnsafeArray<float, 9> _10843 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12315.y, 0.48860299587249755859375 * _7420, 0.48860299587249755859375 * _7407, _7438 * _12315.y, (1.09254801273345947265625 * _12315.y) * _7420, 0.3153919875621795654296875 * (((3.0 * _7420) * _7420) - 1.0), _7438 * _7420, 0.546274006366729736328125 * ((_7407 * _7407) - (_12315.y * _12315.y)) });
            spvUnsafeArray<float, 9> _7352 = _10843;
            float3 _12658;
            _12658 = float3(0.0);
            for (int _12657 = 0; _12657 < 9; )
            {
                _12658 += (_1723.read(uint2((int2(496, 256) + int2(_12657, 0))), 0).xyz * _7352[_12657]);
                _12657++;
                continue;
            }
            _12659 = fast::max(_12658, float3(0.0)) * _260._m29.y;
        }
        else
        {
            _12659 = mix(_260._m9.xyz, _260._m8.xyz, float3((_12315.y * 0.5) + 0.5)) * _260._m8.w;
        }
        float3 _3661 = (_12296 * ((_12659 * _12479) + ((_3539 * fast::max(_3611, 0.0)) * _12376))) + ((_3539 * ((powr(fast::max(dot(_12315, _3489), 0.0), _2075._m1.w) * _2075._m1.z) * step(0.0, _3611))) * _12376);
        float3 _12668;
        if (_260._m13.w > 0.5)
        {
            float2 _7523 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _7551 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2767) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _7523.y) * _260._m13.x) + _7523.x);
            uint _7553 = _7551 >> uint(2);
            uint _7555 = _7551 & 3u;
            uint _7559 = _2896._m0[_7553][_7555] & 65535u;
            uint _7561 = _2896._m0[_7553][_7555] >> uint(16);
            float3 _12669;
            _12669 = _3661;
            float3 _3742;
            spvUnsafeArray<float2, 3> _8125;
            spvUnsafeArray<float2, 3> _8126;
            spvUnsafeArray<float2, 3> _8488;
            spvUnsafeArray<float2, 3> _8489;
            for (uint _12666 = _7559; _12666 < (_7559 + _7561); _12669 = _3742, _12666++)
            {
                uint _7567 = _12666 / 3u;
                uint _7580 = (_2917._m0[_7567 >> uint(2)][_7567 & 3u] >> ((_12666 - (_7567 * 3u)) * 10u)) & 1023u;
                float3 _7597 = _2760._m0[_7580].xyz - in.m_2767;
                float _7600 = dot(_7597, _7597);
                float _7604 = _7600 * _2760._m0[_7580].w;
                float _7609 = fast::clamp(1.0 - (_7604 * _7604), 0.0, 1.0);
                float3 _7614 = _7597 * rsqrt(fast::max(_7600, 9.9999999392252902907785028219223e-09));
                float _7632 = fast::clamp((dot(-_7614, _2802._m0[_7580].xyz) * _2794._m0[_7580].w) + _2802._m0[_7580].w, 0.0, 1.0);
                float3 _7645 = _2794._m0[_7580].xyz * ((((_7609 * _7609) * _7632) * _7632) / fast::max(_7600, 9.9999997473787516355514526367188e-05));
                float3 _12821;
                if (_3500)
                {
                    float _12755;
                    do
                    {
                        uint _7683 = uint(_260._m21.z);
                        if (_7580 < _7683)
                        {
                            float _7705 = _260._m26[_7580].z * fast::max((_260._m15[_7580] * float4(in.m_2767, 1.0)).w, 0.0);
                            float4 _7729 = _260._m15[_7580] * float4((in.m_2767 + (_3495 * (_7705 * _260._m25.x))) + (_7614 * (_7705 * _260._m25.y)), 1.0);
                            float _7731 = _7729.w;
                            if (_7731 <= 0.0)
                            {
                                _12755 = 1.0;
                                break;
                            }
                            float3 _7740 = _7729.xyz / float3(_7731);
                            float _7742 = _7740.x;
                            bool _7743 = _7742 < 0.0;
                            bool _7750;
                            if (!_7743)
                            {
                                _7750 = _7742 > 1.0;
                            }
                            else
                            {
                                _7750 = _7743;
                            }
                            bool _7757;
                            if (!_7750)
                            {
                                _7757 = _7740.y < 0.0;
                            }
                            else
                            {
                                _7757 = _7750;
                            }
                            bool _7764;
                            if (!_7757)
                            {
                                _7764 = _7740.y > 1.0;
                            }
                            else
                            {
                                _7764 = _7757;
                            }
                            bool _7771;
                            if (!_7764)
                            {
                                _7771 = _7740.z > 1.0;
                            }
                            else
                            {
                                _7771 = _7764;
                            }
                            if (_7771)
                            {
                                _12755 = 1.0;
                                break;
                            }
                            float _7777 = _7740.z;
                            float2 _7950 = _260._m26[_7580].xy + (_7740.xy * _260._m23.zw);
                            float2 _7963 = _260._m22.xy * 0.5;
                            float4 _7976 = float4(_260._m26[_7580].xy + _7963, (_260._m26[_7580].xy + _260._m23.zw) - _7963);
                            float _12753;
                            do
                            {
                                int _7993 = int(_260._m25.z);
                                if (_7993 > 0)
                                {
                                    float2 _8027 = _260._m22.xy * _260._m25.w;
                                    float _8029 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8037 = 1.0 / float(_7993);
                                    float _12751;
                                    float _12752;
                                    float2 _12754;
                                    _12754 = float2(cos(_8029), sin(_8029));
                                    _12752 = 0.0;
                                    _12751 = 0.0;
                                    for (int _12750 = 0; _12750 < _7993; )
                                    {
                                        float _8048 = (float(_12750) + 0.5) * _8037;
                                        float2 _8052 = _12754 * sqrt(_8048);
                                        float _8055 = 1.0 - (0.5 * _8048);
                                        _12754 = float2((_12754.x * (-0.7373688220977783203125)) - (_12754.y * 0.675490319728851318359375), (_12754.x * 0.675490319728851318359375) + (_12754.y * (-0.7373688220977783203125)));
                                        _12752 += _8055;
                                        _12751 += (_8055 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_7950 + (_8052 * _8027), _7976.xy, _7976.zw), _7777).xy, _7777));
                                        _12750++;
                                        continue;
                                    }
                                    _12753 = _12751 / _12752;
                                    break;
                                }
                                float _12749;
                                do
                                {
                                    int _8141 = int(_260._m22.z);
                                    if (_8141 <= 0)
                                    {
                                        float2 _8151 = fast::clamp(_7950, _7976.xy, _7976.zw);
                                        _12749 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_8151, _7777).xy, _7777);
                                        break;
                                    }
                                    float2 _8164 = (_7950 / _260._m22.xy) + float2(0.5);
                                    float2 _8165 = floor(_8164);
                                    float2 _8170 = _8164 - _8165;
                                    float2 _8173 = _8165 - float2(0.5);
                                    bool _8177 = _8141 == 1;
                                    if (_8177)
                                    {
                                        float2 _8180 = _8170 * 2.0;
                                        _8125[0] = float2(3.0) - _8180;
                                        _8125[1] = float2(1.0) + _8180;
                                        _8126[0] = ((float2(2.0) - _8170) / _8125[0]) - float2(1.0);
                                        _8126[1] = (_8170 / _8125[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _8207 = _8170 * 3.0;
                                        _8125[0] = float2(4.0) - _8207;
                                        _8125[1] = float2(7.0);
                                        _8125[2] = float2(1.0) + _8207;
                                        _8126[0] = ((float2(3.0) - (_8170 * 2.0)) / _8125[0]) - float2(2.0);
                                        _8126[1] = (float2(3.0) + _8170) / _8125[1];
                                        _8126[2] = (_8170 / _8125[2]) + float2(2.0);
                                    }
                                    int _12926 = _8177 ? 2 : 3;
                                    int _12739;
                                    float _12742;
                                    _12742 = 0.0;
                                    _12739 = 0;
                                    float _12748;
                                    for (; _12739 < _12926; _12742 = _12748, _12739++)
                                    {
                                        _12748 = _12742;
                                        for (int _12745 = 0; _12745 < _12926; )
                                        {
                                            _12748 += ((_8125[_12745].x * _8125[_12739].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8173 + float2(_8126[_12745].x, _8126[_12739].y)), _7976.xy, _7976.zw), _7777).xy, _7777));
                                            _12745++;
                                            continue;
                                        }
                                    }
                                    _12749 = _12742 * (_8177 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12753 = _12749;
                                break;
                            } while(false);
                            _12755 = _12753;
                            break;
                        }
                        uint _7789 = _7580 - _7683;
                        if (_7789 >= uint(_260._m21.w))
                        {
                            _12755 = 1.0;
                            break;
                        }
                        float _7810 = _260._m27[_7789].w * length(in.m_2767 - _260._m27[_7789].xyz);
                        float3 _7828 = ((in.m_2767 + (_3495 * (_7810 * _260._m25.x))) + (_7614 * (_7810 * _260._m25.y))) - _260._m27[_7789].xyz;
                        float3 _7830 = abs(_7828);
                        float _7832 = _7830.x;
                        float _7834 = _7830.y;
                        bool _7835 = _7832 >= _7834;
                        bool _7843;
                        if (_7835)
                        {
                            _7843 = _7832 >= _7830.z;
                        }
                        else
                        {
                            _7843 = _7835;
                        }
                        float _12719;
                        int _12721;
                        if (_7843)
                        {
                            _12721 = (_7828.x > 0.0) ? 0 : 1;
                            _12719 = _7832;
                        }
                        else
                        {
                            float _7855 = _7830.z;
                            bool _7856 = _7834 >= _7855;
                            int _12722;
                            if (_7856)
                            {
                                _12722 = (_7828.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12722 = (_7828.z > 0.0) ? 4 : 5;
                            }
                            _12721 = _12722;
                            _12719 = _7856 ? _7834 : _7855;
                        }
                        if (_12719 <= 0.0)
                        {
                            _12755 = 1.0;
                            break;
                        }
                        float2 _7893 = float2(dot(_7828, _1181[_12721]), dot(_7828, _1190[_12721])) / float2(_12719 * _260._m24.z);
                        float _7900 = _260._m28[_7789].z + (_260._m28[_7789].w / _12719);
                        if (_7900 > 1.0)
                        {
                            _12755 = 1.0;
                            break;
                        }
                        float2 _7918 = _260._m28[_7789].xy + (float2(float(spvSMod(_12721, 3)), float(_12721 / 3)) * _260._m24.xy);
                        float2 _8313 = _7918 + (float2(0.5 + (0.5 * _7893.x), 0.5 - (0.5 * _7893.y)) * _260._m24.xy);
                        float2 _8326 = _260._m22.xy * 0.5;
                        float4 _8339 = float4(_7918 + _8326, (_7918 + _260._m24.xy) - _8326);
                        float _12737;
                        do
                        {
                            int _8356 = int(_260._m25.z);
                            if (_8356 > 0)
                            {
                                float2 _8390 = _260._m22.xy * _260._m25.w;
                                float _8392 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8400 = 1.0 / float(_8356);
                                float _12735;
                                float _12736;
                                float2 _12738;
                                _12738 = float2(cos(_8392), sin(_8392));
                                _12736 = 0.0;
                                _12735 = 0.0;
                                for (int _12734 = 0; _12734 < _8356; )
                                {
                                    float _8411 = (float(_12734) + 0.5) * _8400;
                                    float2 _8415 = _12738 * sqrt(_8411);
                                    float _8418 = 1.0 - (0.5 * _8411);
                                    _12738 = float2((_12738.x * (-0.7373688220977783203125)) - (_12738.y * 0.675490319728851318359375), (_12738.x * 0.675490319728851318359375) + (_12738.y * (-0.7373688220977783203125)));
                                    _12736 += _8418;
                                    _12735 += (_8418 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8313 + (_8415 * _8390), _8339.xy, _8339.zw), _7900).xy, _7900));
                                    _12734++;
                                    continue;
                                }
                                _12737 = _12735 / _12736;
                                break;
                            }
                            float _12733;
                            do
                            {
                                int _8504 = int(_260._m22.z);
                                if (_8504 <= 0)
                                {
                                    _12733 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8313, _8339.xy, _8339.zw), _7900).xy, _7900);
                                    break;
                                }
                                float2 _8527 = (_8313 / _260._m22.xy) + float2(0.5);
                                float2 _8528 = floor(_8527);
                                float2 _8533 = _8527 - _8528;
                                float2 _8536 = _8528 - float2(0.5);
                                bool _8540 = _8504 == 1;
                                if (_8540)
                                {
                                    float2 _8543 = _8533 * 2.0;
                                    _8488[0] = float2(3.0) - _8543;
                                    _8488[1] = float2(1.0) + _8543;
                                    _8489[0] = ((float2(2.0) - _8533) / _8488[0]) - float2(1.0);
                                    _8489[1] = (_8533 / _8488[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8570 = _8533 * 3.0;
                                    _8488[0] = float2(4.0) - _8570;
                                    _8488[1] = float2(7.0);
                                    _8488[2] = float2(1.0) + _8570;
                                    _8489[0] = ((float2(3.0) - (_8533 * 2.0)) / _8488[0]) - float2(2.0);
                                    _8489[1] = (float2(3.0) + _8533) / _8488[1];
                                    _8489[2] = (_8533 / _8488[2]) + float2(2.0);
                                }
                                int _12929 = _8540 ? 2 : 3;
                                int _12723;
                                float _12726;
                                _12726 = 0.0;
                                _12723 = 0;
                                float _12732;
                                for (; _12723 < _12929; _12726 = _12732, _12723++)
                                {
                                    _12732 = _12726;
                                    for (int _12729 = 0; _12729 < _12929; )
                                    {
                                        _12732 += ((_8488[_12729].x * _8488[_12723].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8536 + float2(_8489[_12729].x, _8489[_12723].y)), _8339.xy, _8339.zw), _7900).xy, _7900));
                                        _12729++;
                                        continue;
                                    }
                                }
                                _12733 = _12726 * (_8540 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12737 = _12733;
                            break;
                        } while(false);
                        _12755 = _12737;
                        break;
                    } while(false);
                    _12821 = _7645 * _12755;
                }
                else
                {
                    _12821 = _7645;
                }
                float _3713 = dot(_12315, _7614);
                _3742 = _12669 + (((_12296 * fast::max(_3713, 0.0)) * _12821) + (_12821 * ((powr(fast::max(dot(_12315, fast::normalize(_7614 + _3484)), 0.0), _2075._m1.w) * _2075._m1.z) * step(0.0, _3713))));
            }
            _12668 = _12669;
        }
        else
        {
            _12668 = _3661;
        }
        _12667 = _12668;
    }
    else
    {
        float4 _12140;
        if (_3152)
        {
            float4 _12124;
            if (_11276.x > 0.0)
            {
                _12124 = _3576.sample(_1725, _11295, gradient2d(_11314.xy, _11314.zw)) * _11276.x;
            }
            else
            {
                _12124 = float4(0.0);
            }
            float4 _12138;
            if (_11276.y > 0.0)
            {
                _12138 = _12124 + (_3576.sample(_1725, _11339, gradient2d(_11359.xy, _11359.zw)) * _11276.y);
            }
            else
            {
                _12138 = _12124;
            }
            float4 _12139;
            if (_11276.z > 0.0)
            {
                _12139 = _12138 + (_3576.sample(_1725, _11386, gradient2d(_11408.xy, _11408.zw)) * _11276.z);
            }
            else
            {
                _12139 = _12138;
            }
            _12140 = _12139;
        }
        else
        {
            _12140 = _3576.sample(_1725, _3148);
        }
        float _3769 = fast::clamp((_2075._m4.x * _12140.z) * in.m_3765.y, 0.0, 1.0);
        float _3780 = fast::clamp((_2075._m4.y * _12140.y) * in.m_3765.x, 0.04500000178813934326171875, 1.0);
        float _12287;
        float _12305;
        if (_12157 > 0.0)
        {
            _12305 = mix(_3769, _12230.y, _12157);
            _12287 = mix(_3780, fast::max(_12230.x, 0.04500000178813934326171875), _12157);
        }
        else
        {
            _12305 = _3769;
            _12287 = _3780;
        }
        float _3799 = _12287 * _12287;
        float3 _3804 = _12296 * (1.0 - _12305);
        float3 _3810 = mix(float3(0.039999999105930328369140625), _12296, float3(_12305));
        bool _3814 = _11428 > 0.0;
        float3 _12360;
        if (_3814)
        {
            float3 _3819 = dfdx(in.m_2767);
            float3 _3821 = dfdy(in.m_2767);
            float3 _3822 = cross(_3819, _3821);
            float3 _12361;
            if (dot(_3822, _3822) > 9.9999996826552253889678874634872e-21)
            {
                _12361 = fast::normalize((fast::normalize(_3822) * ((dot(_3822, _3484) < 0.0) ? (-1.0) : 1.0)) + (_12315 - _3248));
            }
            else
            {
                _12361 = _12315;
            }
            _12360 = _12361;
        }
        else
        {
            _12360 = _12315;
        }
        float _3848 = fast::max(dot(_12360, _3484), 9.9999997473787516355514526367188e-05);
        float _3857 = dot(_12360, _3477);
        float _3858 = fast::clamp(_3857, 0.0, 1.0);
        float _3863 = fast::clamp(dot(_12360, _3489), 0.0, 1.0);
        float _3868 = fast::clamp(dot(_3484, _3489), 0.0, 1.0);
        float _12364;
        float _12365;
        if (_3814)
        {
            _12365 = fast::max(_3848, 0.5);
            _12364 = fast::max(_3868, 0.5);
        }
        else
        {
            _12365 = _3848;
            _12364 = _3868;
        }
        float3 _8733 = float3(1.0) - _3810;
        float3 _8736 = _3810 + (_8733 * powr(1.0 - _12364, 5.0));
        float _8743 = _3799 * _3799;
        float _8748 = _8743 - 1.0;
        float _8750 = ((_3863 * _3863) * _8748) + 1.0;
        float _8770 = 1.0 - _8743;
        float _8774 = sqrt(((_12365 * _12365) * _8770) + _8743);
        float3 _3914 = (((((float3(1.0) - _8736) * _3804) * fast::clamp(dot(_12315, _3477), 0.0, 1.0)) + (((_8736 * ((_8743 / ((3.1415927410125732421875 * _8750) * _8750)) * (0.5 / fast::max((_3858 * _8774) + (_12365 * sqrt(((_3858 * _3858) * _8770) + _8743)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3858)) * _3539) * _12376;
        float3 _12493;
        if (_3814)
        {
            _12493 = _3914 + (((((_3804 * _3539) * _12376) * _11428) * fast::clamp(-_3857, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3484, _3477), 0.0, 1.0), 3.0))));
        }
        else
        {
            _12493 = _3914;
        }
        float3 _12415;
        float2 _12439;
        float3 _12451;
        if (_260._m29.x > 0.5)
        {
            float4 _8807 = _1829.sample(_1831, (((float2(_12365, _12287) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8866 = (_260._m29.z * _12315.x) - (_260._m29.w * _12315.z);
            float _8879 = (_260._m29.w * _12315.x) + (_260._m29.z * _12315.z);
            float _8897 = 1.09254801273345947265625 * _8866;
            spvUnsafeArray<float, 9> _10824 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12315.y, 0.48860299587249755859375 * _8879, 0.48860299587249755859375 * _8866, _8897 * _12315.y, (1.09254801273345947265625 * _12315.y) * _8879, 0.3153919875621795654296875 * (((3.0 * _8879) * _8879) - 1.0), _8897 * _8879, 0.546274006366729736328125 * ((_8866 * _8866) - (_12315.y * _12315.y)) });
            spvUnsafeArray<float, 9> _8811 = _10824;
            float3 _12397;
            _12397 = float3(0.0);
            for (int _12396 = 0; _12396 < 9; )
            {
                _12397 += (_1723.read(uint2((int2(496, 256) + int2(_12396, 0))), 0).xyz * _8811[_12396]);
                _12396++;
                continue;
            }
            float3 _3966 = reflect(-_3484, _12360);
            float _8992 = _3966.x;
            float _8997 = _3966.z;
            float2 _9029 = float2((precise::atan2((_260._m29.z * _8992) - (_260._m29.w * _8997), -((_260._m29.w * _8992) + (_260._m29.z * _8997))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3966.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8961 = _12287 * 5.0;
            int _8964 = min(int(_8961), 4);
            float2 _9050 = (_9029 * float2(_1785[_8964].zw)) - float2(0.5);
            float2 _9052 = floor(_9050);
            float2 _9055 = _9050 - _9052;
            int _9058 = int(_9052.x);
            int _9061 = int(_9052.y);
            int _12400;
            if (_9058 < 0)
            {
                _12400 = _9058 + _1785[_8964].z;
            }
            else
            {
                _12400 = _9058;
            }
            int _12401;
            if (_12400 >= _1785[_8964].z)
            {
                _12401 = _12400 - _1785[_8964].z;
            }
            else
            {
                _12401 = _12400;
            }
            int _9081 = _12401 + 1;
            int _12930 = (_9081 == _1785[_8964].z) ? 0 : _9081;
            int _9096 = min((_9061 + 1), (_1785[_8964].w - 1));
            int _9098 = max(_9061, 0);
            float3 _9151 = float3(_9055.x);
            int _8971 = _8964 + 1;
            float2 _9183 = (_9029 * float2(_1785[_8971].zw)) - float2(0.5);
            float2 _9185 = floor(_9183);
            float2 _9188 = _9183 - _9185;
            int _9191 = int(_9185.x);
            int _9194 = int(_9185.y);
            int _12407;
            if (_9191 < 0)
            {
                _12407 = _9191 + _1785[_8971].z;
            }
            else
            {
                _12407 = _9191;
            }
            int _12408;
            if (_12407 >= _1785[_8971].z)
            {
                _12408 = _12407 - _1785[_8971].z;
            }
            else
            {
                _12408 = _12407;
            }
            int _9214 = _12408 + 1;
            int _12931 = (_9214 == _1785[_8971].z) ? 0 : _9214;
            int _9229 = min((_9194 + 1), (_1785[_8971].w - 1));
            int _9231 = max(_9194, 0);
            float3 _9284 = float3(_9188.x);
            float3 _8986 = mix(mix(mix(_1723.read(uint2((_1785[_8964].xy + int2(_12401, _9098))), 0).xyz, _1723.read(uint2((_1785[_8964].xy + int2(_12930, _9098))), 0).xyz, _9151), mix(_1723.read(uint2((_1785[_8964].xy + int2(_12401, _9096))), 0).xyz, _1723.read(uint2((_1785[_8964].xy + int2(_12930, _9096))), 0).xyz, _9151), float3(_9055.y)), mix(mix(_1723.read(uint2((_1785[_8971].xy + int2(_12408, _9231))), 0).xyz, _1723.read(uint2((_1785[_8971].xy + int2(_12931, _9231))), 0).xyz, _9284), mix(_1723.read(uint2((_1785[_8971].xy + int2(_12408, _9229))), 0).xyz, _1723.read(uint2((_1785[_8971].xy + int2(_12931, _9229))), 0).xyz, _9284), float3(_9188.y)), float3(_8961 - float(_8964))) * _260._m29.y;
            _12451 = fast::max(_12397, float3(0.0)) * _260._m29.y;
            _12439 = _8807.xy;
            _12415 = _8986;
        }
        else
        {
            float4 _9302 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _12287) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _9304 = _9302.x;
            float3 _9339 = mix(_260._m9.xyz, _260._m8.xyz, float3((_12315.y * 0.5) + 0.5)) * _260._m8.w;
            _12451 = _9339;
            _12439 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_9304 * _9304, exp2((-9.27999973297119140625) * _12365)) * _9304) + _9302.y)) + _9302.zw;
            _12415 = mix(mix(_260._m9.xyz, _260._m8.xyz, float3((reflect(-_3484, _12360).y * 0.5) + 0.5)) * _260._m8.w, _9339, float3(_12287));
        }
        bool _3998;
        if (_3543)
        {
            _3998 = _260._m33.z > 0.5;
        }
        else
        {
            _3998 = _3543;
        }
        float3 _12460;
        if (_3998)
        {
            float3 _12436;
            do
            {
                float _9418 = ((_260._m32.x * (1.0 - smoothstep(_260._m33.x * 0.5, _260._m33.x, abs(dot(_260._m31.xyz, in.m_2767) - _260._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3495, _260._m31.xyz))) * (1.0 - smoothstep(_260._m32.y * 0.5, _260._m32.y, _12287));
                if (_9418 <= 0.0)
                {
                    _12436 = _12415;
                    break;
                }
                float4 _9443 = _260._m30 * float4(in.m_2767 + ((_12315 - (_260._m31.xyz * dot(_12315, _260._m31.xyz))) * _260._m32.w), 1.0);
                float2 _9456 = ((float2(_9443.x, -_9443.y) / float2(_9443.w)) * 0.5) + float2(0.5);
                float _9460 = _260._m32.z * _12287;
                float3 _12434;
                float _12435;
                _12435 = 0.0;
                _12434 = float3(0.0);
                for (int _12433 = 0; _12433 < 12; )
                {
                    float _9467 = float(_12433);
                    float _9475 = _9467 * 2.3999631404876708984375;
                    float2 _9487 = _9456 + (float2(cos(_9475) * _260._m33.y, sin(_9475)) * (sqrt((_9467 + 0.5) * 0.083333335816860198974609375) * _9460));
                    float2 _9492 = fast::min(_9487, float2(1.0) - _9487);
                    float _9498 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9492.x, _9492.y));
                    float4 _9506 = _3081.sample(_1725, fast::clamp(_9487, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9508 = _9506.xyz;
                    _12435 += (_9506.w * _9498);
                    _12434 += ((_9508 / (float3(1.0) - fast::min(_9508, float3(0.99500000476837158203125)))) * _9498);
                    _12433++;
                    continue;
                }
                _12436 = mix(_12415, (_12434 * float3(0.083333335816860198974609375)) + (_12415 * (1.0 - (_12435 * 0.083333335816860198974609375))), float3(_9418));
                break;
            } while(false);
            _12460 = _12436;
        }
        else
        {
            _12460 = _12415;
        }
        float3 _4018 = (_3810 * _12439.x) + float3(_12439.y);
        float3 _4034 = _12493 + (((((float3(1.0) - _4018) * _3804) * _12451) + (_4018 * _12460)) * _12479);
        float3 _12670;
        if (_260._m13.w > 0.5)
        {
            float2 _9572 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _9600 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2767) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _9572.y) * _260._m13.x) + _9572.x);
            uint _9602 = _9600 >> uint(2);
            uint _9604 = _9600 & 3u;
            uint _9608 = _2896._m0[_9602][_9604] & 65535u;
            uint _9610 = _2896._m0[_9602][_9604] >> uint(16);
            float3 _12615;
            _12615 = _4034;
            float3 _4134;
            spvUnsafeArray<float2, 3> _10174;
            spvUnsafeArray<float2, 3> _10175;
            spvUnsafeArray<float2, 3> _10537;
            spvUnsafeArray<float2, 3> _10538;
            for (uint _12496 = _9608; _12496 < (_9608 + _9610); _12615 = _4134, _12496++)
            {
                uint _9616 = _12496 / 3u;
                uint _9629 = (_2917._m0[_9616 >> uint(2)][_9616 & 3u] >> ((_12496 - (_9616 * 3u)) * 10u)) & 1023u;
                float3 _9646 = _2760._m0[_9629].xyz - in.m_2767;
                float _9649 = dot(_9646, _9646);
                float _9653 = _9649 * _2760._m0[_9629].w;
                float _9658 = fast::clamp(1.0 - (_9653 * _9653), 0.0, 1.0);
                float3 _9663 = _9646 * rsqrt(fast::max(_9649, 9.9999999392252902907785028219223e-09));
                float _9681 = fast::clamp((dot(-_9663, _2802._m0[_9629].xyz) * _2794._m0[_9629].w) + _2802._m0[_9629].w, 0.0, 1.0);
                float3 _9694 = _2794._m0[_9629].xyz * ((((_9658 * _9658) * _9681) * _9681) / fast::max(_9649, 9.9999997473787516355514526367188e-05));
                float3 _12613;
                if (_3500)
                {
                    float _12533;
                    do
                    {
                        uint _9732 = uint(_260._m21.z);
                        if (_9629 < _9732)
                        {
                            float _9754 = _260._m26[_9629].z * fast::max((_260._m15[_9629] * float4(in.m_2767, 1.0)).w, 0.0);
                            float4 _9778 = _260._m15[_9629] * float4((in.m_2767 + (_3495 * (_9754 * _260._m25.x))) + (_9663 * (_9754 * _260._m25.y)), 1.0);
                            float _9780 = _9778.w;
                            if (_9780 <= 0.0)
                            {
                                _12533 = 1.0;
                                break;
                            }
                            float3 _9789 = _9778.xyz / float3(_9780);
                            float _9791 = _9789.x;
                            bool _9792 = _9791 < 0.0;
                            bool _9799;
                            if (!_9792)
                            {
                                _9799 = _9791 > 1.0;
                            }
                            else
                            {
                                _9799 = _9792;
                            }
                            bool _9806;
                            if (!_9799)
                            {
                                _9806 = _9789.y < 0.0;
                            }
                            else
                            {
                                _9806 = _9799;
                            }
                            bool _9813;
                            if (!_9806)
                            {
                                _9813 = _9789.y > 1.0;
                            }
                            else
                            {
                                _9813 = _9806;
                            }
                            bool _9820;
                            if (!_9813)
                            {
                                _9820 = _9789.z > 1.0;
                            }
                            else
                            {
                                _9820 = _9813;
                            }
                            if (_9820)
                            {
                                _12533 = 1.0;
                                break;
                            }
                            float _9826 = _9789.z;
                            float2 _9999 = _260._m26[_9629].xy + (_9789.xy * _260._m23.zw);
                            float2 _10012 = _260._m22.xy * 0.5;
                            float4 _10025 = float4(_260._m26[_9629].xy + _10012, (_260._m26[_9629].xy + _260._m23.zw) - _10012);
                            float _12531;
                            do
                            {
                                int _10042 = int(_260._m25.z);
                                if (_10042 > 0)
                                {
                                    float2 _10076 = _260._m22.xy * _260._m25.w;
                                    float _10078 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10086 = 1.0 / float(_10042);
                                    float _12529;
                                    float _12530;
                                    float2 _12532;
                                    _12532 = float2(cos(_10078), sin(_10078));
                                    _12530 = 0.0;
                                    _12529 = 0.0;
                                    for (int _12528 = 0; _12528 < _10042; )
                                    {
                                        float _10097 = (float(_12528) + 0.5) * _10086;
                                        float2 _10101 = _12532 * sqrt(_10097);
                                        float _10104 = 1.0 - (0.5 * _10097);
                                        _12532 = float2((_12532.x * (-0.7373688220977783203125)) - (_12532.y * 0.675490319728851318359375), (_12532.x * 0.675490319728851318359375) + (_12532.y * (-0.7373688220977783203125)));
                                        _12530 += _10104;
                                        _12529 += (_10104 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_9999 + (_10101 * _10076), _10025.xy, _10025.zw), _9826).xy, _9826));
                                        _12528++;
                                        continue;
                                    }
                                    _12531 = _12529 / _12530;
                                    break;
                                }
                                float _12527;
                                do
                                {
                                    int _10190 = int(_260._m22.z);
                                    if (_10190 <= 0)
                                    {
                                        float2 _10200 = fast::clamp(_9999, _10025.xy, _10025.zw);
                                        _12527 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_10200, _9826).xy, _9826);
                                        break;
                                    }
                                    float2 _10213 = (_9999 / _260._m22.xy) + float2(0.5);
                                    float2 _10214 = floor(_10213);
                                    float2 _10219 = _10213 - _10214;
                                    float2 _10222 = _10214 - float2(0.5);
                                    bool _10226 = _10190 == 1;
                                    if (_10226)
                                    {
                                        float2 _10229 = _10219 * 2.0;
                                        _10174[0] = float2(3.0) - _10229;
                                        _10174[1] = float2(1.0) + _10229;
                                        _10175[0] = ((float2(2.0) - _10219) / _10174[0]) - float2(1.0);
                                        _10175[1] = (_10219 / _10174[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10256 = _10219 * 3.0;
                                        _10174[0] = float2(4.0) - _10256;
                                        _10174[1] = float2(7.0);
                                        _10174[2] = float2(1.0) + _10256;
                                        _10175[0] = ((float2(3.0) - (_10219 * 2.0)) / _10174[0]) - float2(2.0);
                                        _10175[1] = (float2(3.0) + _10219) / _10174[1];
                                        _10175[2] = (_10219 / _10174[2]) + float2(2.0);
                                    }
                                    int _12933 = _10226 ? 2 : 3;
                                    int _12517;
                                    float _12520;
                                    _12520 = 0.0;
                                    _12517 = 0;
                                    float _12526;
                                    for (; _12517 < _12933; _12520 = _12526, _12517++)
                                    {
                                        _12526 = _12520;
                                        for (int _12523 = 0; _12523 < _12933; )
                                        {
                                            _12526 += ((_10174[_12523].x * _10174[_12517].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10222 + float2(_10175[_12523].x, _10175[_12517].y)), _10025.xy, _10025.zw), _9826).xy, _9826));
                                            _12523++;
                                            continue;
                                        }
                                    }
                                    _12527 = _12520 * (_10226 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12531 = _12527;
                                break;
                            } while(false);
                            _12533 = _12531;
                            break;
                        }
                        uint _9838 = _9629 - _9732;
                        if (_9838 >= uint(_260._m21.w))
                        {
                            _12533 = 1.0;
                            break;
                        }
                        float _9859 = _260._m27[_9838].w * length(in.m_2767 - _260._m27[_9838].xyz);
                        float3 _9877 = ((in.m_2767 + (_3495 * (_9859 * _260._m25.x))) + (_9663 * (_9859 * _260._m25.y))) - _260._m27[_9838].xyz;
                        float3 _9879 = abs(_9877);
                        float _9881 = _9879.x;
                        float _9883 = _9879.y;
                        bool _9884 = _9881 >= _9883;
                        bool _9892;
                        if (_9884)
                        {
                            _9892 = _9881 >= _9879.z;
                        }
                        else
                        {
                            _9892 = _9884;
                        }
                        float _12497;
                        int _12499;
                        if (_9892)
                        {
                            _12499 = (_9877.x > 0.0) ? 0 : 1;
                            _12497 = _9881;
                        }
                        else
                        {
                            float _9904 = _9879.z;
                            bool _9905 = _9883 >= _9904;
                            int _12500;
                            if (_9905)
                            {
                                _12500 = (_9877.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12500 = (_9877.z > 0.0) ? 4 : 5;
                            }
                            _12499 = _12500;
                            _12497 = _9905 ? _9883 : _9904;
                        }
                        if (_12497 <= 0.0)
                        {
                            _12533 = 1.0;
                            break;
                        }
                        float2 _9942 = float2(dot(_9877, _1181[_12499]), dot(_9877, _1190[_12499])) / float2(_12497 * _260._m24.z);
                        float _9949 = _260._m28[_9838].z + (_260._m28[_9838].w / _12497);
                        if (_9949 > 1.0)
                        {
                            _12533 = 1.0;
                            break;
                        }
                        float2 _9967 = _260._m28[_9838].xy + (float2(float(spvSMod(_12499, 3)), float(_12499 / 3)) * _260._m24.xy);
                        float2 _10362 = _9967 + (float2(0.5 + (0.5 * _9942.x), 0.5 - (0.5 * _9942.y)) * _260._m24.xy);
                        float2 _10375 = _260._m22.xy * 0.5;
                        float4 _10388 = float4(_9967 + _10375, (_9967 + _260._m24.xy) - _10375);
                        float _12515;
                        do
                        {
                            int _10405 = int(_260._m25.z);
                            if (_10405 > 0)
                            {
                                float2 _10439 = _260._m22.xy * _260._m25.w;
                                float _10441 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10449 = 1.0 / float(_10405);
                                float _12513;
                                float _12514;
                                float2 _12516;
                                _12516 = float2(cos(_10441), sin(_10441));
                                _12514 = 0.0;
                                _12513 = 0.0;
                                for (int _12512 = 0; _12512 < _10405; )
                                {
                                    float _10460 = (float(_12512) + 0.5) * _10449;
                                    float2 _10464 = _12516 * sqrt(_10460);
                                    float _10467 = 1.0 - (0.5 * _10460);
                                    _12516 = float2((_12516.x * (-0.7373688220977783203125)) - (_12516.y * 0.675490319728851318359375), (_12516.x * 0.675490319728851318359375) + (_12516.y * (-0.7373688220977783203125)));
                                    _12514 += _10467;
                                    _12513 += (_10467 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10362 + (_10464 * _10439), _10388.xy, _10388.zw), _9949).xy, _9949));
                                    _12512++;
                                    continue;
                                }
                                _12515 = _12513 / _12514;
                                break;
                            }
                            float _12511;
                            do
                            {
                                int _10553 = int(_260._m22.z);
                                if (_10553 <= 0)
                                {
                                    _12511 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10362, _10388.xy, _10388.zw), _9949).xy, _9949);
                                    break;
                                }
                                float2 _10576 = (_10362 / _260._m22.xy) + float2(0.5);
                                float2 _10577 = floor(_10576);
                                float2 _10582 = _10576 - _10577;
                                float2 _10585 = _10577 - float2(0.5);
                                bool _10589 = _10553 == 1;
                                if (_10589)
                                {
                                    float2 _10592 = _10582 * 2.0;
                                    _10537[0] = float2(3.0) - _10592;
                                    _10537[1] = float2(1.0) + _10592;
                                    _10538[0] = ((float2(2.0) - _10582) / _10537[0]) - float2(1.0);
                                    _10538[1] = (_10582 / _10537[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10619 = _10582 * 3.0;
                                    _10537[0] = float2(4.0) - _10619;
                                    _10537[1] = float2(7.0);
                                    _10537[2] = float2(1.0) + _10619;
                                    _10538[0] = ((float2(3.0) - (_10582 * 2.0)) / _10537[0]) - float2(2.0);
                                    _10538[1] = (float2(3.0) + _10582) / _10537[1];
                                    _10538[2] = (_10582 / _10537[2]) + float2(2.0);
                                }
                                int _12936 = _10589 ? 2 : 3;
                                int _12501;
                                float _12504;
                                _12504 = 0.0;
                                _12501 = 0;
                                float _12510;
                                for (; _12501 < _12936; _12504 = _12510, _12501++)
                                {
                                    _12510 = _12504;
                                    for (int _12507 = 0; _12507 < _12936; )
                                    {
                                        _12510 += ((_10537[_12507].x * _10537[_12501].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10585 + float2(_10538[_12507].x, _10538[_12501].y)), _10388.xy, _10388.zw), _9949).xy, _9949));
                                        _12507++;
                                        continue;
                                    }
                                }
                                _12511 = _12504 * (_10589 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12515 = _12511;
                            break;
                        } while(false);
                        _12533 = _12515;
                        break;
                    } while(false);
                    _12613 = _9694 * _12533;
                }
                else
                {
                    _12613 = _9694;
                }
                float3 _4086 = fast::normalize(_9663 + _3484);
                float _4091 = fast::clamp(dot(_12315, _9663), 0.0, 1.0);
                float _4096 = fast::clamp(dot(_12315, _4086), 0.0, 1.0);
                float3 _10724 = _3810 + (_8733 * powr(1.0 - fast::clamp(dot(_3484, _4086), 0.0, 1.0), 5.0));
                float _10738 = ((_4096 * _4096) * _8748) + 1.0;
                _4134 = _12615 + (((((float3(1.0) - _10724) * _3804) + ((_10724 * ((_8743 / ((3.1415927410125732421875 * _10738) * _10738)) * (0.5 / fast::max((_4091 * _8774) + (_12365 * sqrt(((_4091 * _4091) * _8770) + _8743)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4091) * _12613);
            }
            _12670 = _12615;
        }
        else
        {
            _12670 = _4034;
        }
        _12667 = _12670;
    }
    float4 _4151 = _4146.sample(_1725, _3148);
    float _4172 = -length(_3483);
    float _12716;
    if (_260._m9.w != 0.0)
    {
        float _4196 = _260._m9.w * (in.m_2767 - _260._m6.xyz).y;
        float _12713;
        if (abs(_4196) < 9.9999997473787516355514526367188e-05)
        {
            _12713 = 1.0 - (0.5 * _4196);
        }
        else
        {
            _12713 = (1.0 - exp(fast::min(-_4196, 60.0))) / _4196;
        }
        _12716 = 1.0 - exp((_4172 * (_260._m7.w * exp(fast::min((-_260._m9.w) * (_260._m6.y - _260._m6.w), 30.0)))) * _12713);
    }
    else
    {
        _12716 = 1.0 - exp(_4172 * _260._m7.w);
    }
    float3 _4247 = mix(mix(_12667, _12296, float3(_2075._m1.y)) + (((_2075._m5.xyz * _4151.xyz) * (float3(1.0) + in.m_3497.yzw)) * in.m_3765.z), _260._m7.xyz, float3(_12716));
    float3 _12717;
    if (_260._m33.w > 0.5)
    {
        _12717 = _4247 / (float3(1.0) + _4247);
    }
    else
    {
        _12717 = _4247;
    }
    out.m_4259 = float4(_12717, ((in.m_3167.w * _2075._m0.w) * _11238.w) * in.m_3187.w);
    float2 _12718;
    do
    {
        if (in.m_4269.w <= 0.0)
        {
            _12718 = float2(0.0);
            break;
        }
        _12718 = ((in.m_4269.xy / float2(in.m_4269.w)) - (in.m_4268.xy / float2(in.m_4268.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4267 = _12718;
    return out;
}


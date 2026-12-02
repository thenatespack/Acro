// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: bc7ed7ae85131fa9
// glsl-fnv1a64: 508e69670ad04374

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

constant float3 _11250 = {};
constant float2 _11288 = {};
constant float4 _11303 = {};

constant spvUnsafeArray<float3, 4> _864 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1181 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1190 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1785 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4240 [[color(0)]];
    float2 m_4248 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2767 [[user(locn0)]];
    float3 m_2144 [[user(locn1)]];
    float2 m_3134 [[user(locn2)]];
    float4 m_3167 [[user(locn3)]];
    float3 m_2178 [[user(locn4)]];
    float4 m_3488 [[user(locn5)]];
    float4 m_4249 [[user(locn6)]];
    float4 m_4250 [[user(locn7)]];
    float4 m_2149 [[user(locn8)]];
    float3 m_2285 [[user(locn11)]];
    float3 m_2287 [[user(locn12)]];
    float3 m_2289 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2073& _2075 [[buffer(2)]], constant _2758& _2760 [[buffer(3)]], constant _2792& _2794 [[buffer(4)]], constant _2800& _2802 [[buffer(5)]], constant _2894& _2896 [[buffer(6)]], constant _2915& _2917 [[buffer(7)]], constant _258& _260 [[buffer(15)]], const device _1377& _1379 [[buffer(22)]], texture2d<float> _280 [[texture(0)]], texture2d<float> _3158 [[texture(1)]], texture2d<float> _3567 [[texture(2)]], texture2d<float> _2542 [[texture(3)]], texture2d<float> _3081 [[texture(4)]], texture2d<float> _4130 [[texture(5)]], texture2d<float> _1723 [[texture(6)]], texture2d<float> _1829 [[texture(7)]], sampler _280Smplr [[sampler(0)]], sampler _1725 [[sampler(1)]], sampler _1831 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3148 = float2(dot(_2075._m2.xy, in.m_3134) + _2075._m2.z, dot(_2075._m3.xy, in.m_3134) + _2075._m3.z);
    bool _3152 = _2075._m7.x > 0.0;
    float4 _11219;
    float3 _11237;
    float3 _11257;
    float2 _11276;
    float4 _11295;
    float2 _11320;
    float4 _11340;
    float2 _11367;
    float4 _11389;
    if (_3152)
    {
        float3 _4377 = fast::normalize(transpose(float3x3(in.m_2285, in.m_2287, in.m_2289)) * fast::normalize(in.m_2144));
        float3 _4383 = fast::max(abs(_4377) - float3(0.5), float3(0.0));
        float3 _4386 = _4383 * _4383;
        float3 _4398 = _4386 / float3(fast::max((_4386.x + _4386.y) + _4386.z, 9.9999999392252902907785028219223e-09));
        float3 _4401 = in.m_2178 * _2075._m7.x;
        float3 _4403 = dfdx(in.m_2178);
        float3 _4405 = _4403 * _2075._m7.x;
        float3 _4407 = dfdy(in.m_2178);
        float3 _4409 = _4407 * _2075._m7.x;
        bool _4468 = (_2075._m7.y > 0.5) && (_2075._m7.y < 1.5);
        float2 _11207;
        if (_4468)
        {
            _11207 = _4401.yz;
        }
        else
        {
            _11207 = float2(_4401.z, -_4401.y);
        }
        float2 _4417 = _11207 + _2075._m7.zw;
        bool _4485 = _2075._m7.y > 1.5;
        float2 _11208;
        if (_4485)
        {
            _11208 = _4401.zx;
        }
        else
        {
            _11208 = _4401.xz;
        }
        float2 _4422 = _11208 + _2075._m7.zw;
        float2 _11209;
        if (_4468)
        {
            _11209 = _4401.yx;
        }
        else
        {
            _11209 = float2(_4401.x, -_4401.y);
        }
        float2 _4427 = _11209 + _2075._m7.zw;
        float2 _11210;
        if (_4468)
        {
            _11210 = _4405.yz;
        }
        else
        {
            _11210 = float2(_4405.z, -_4405.y);
        }
        float2 _11211;
        if (_4468)
        {
            _11211 = _4409.yz;
        }
        else
        {
            _11211 = float2(_4409.z, -_4409.y);
        }
        float4 _4438 = float4(_11210, _11211);
        float2 _11212;
        if (_4485)
        {
            _11212 = _4405.zx;
        }
        else
        {
            _11212 = _4405.xz;
        }
        float2 _11213;
        if (_4485)
        {
            _11213 = _4409.zx;
        }
        else
        {
            _11213 = _4409.xz;
        }
        float4 _4449 = float4(_11212, _11213);
        float2 _11214;
        if (_4468)
        {
            _11214 = _4405.yx;
        }
        else
        {
            _11214 = float2(_4405.x, -_4405.y);
        }
        float2 _11215;
        if (_4468)
        {
            _11215 = _4409.yx;
        }
        else
        {
            _11215 = float2(_4409.x, -_4409.y);
        }
        float4 _4460 = float4(_11214, _11215);
        float _4624 = _4398.x;
        float4 _11216;
        if (_4624 > 0.0)
        {
            _11216 = _3158.sample(_1725, _4417, gradient2d(_4438.xy, _4438.zw)) * _4624;
        }
        else
        {
            _11216 = float4(0.0);
        }
        float _4643 = _4398.y;
        float4 _11217;
        if (_4643 > 0.0)
        {
            _11217 = _11216 + (_3158.sample(_1725, _4422, gradient2d(_4449.xy, _4449.zw)) * _4643);
        }
        else
        {
            _11217 = _11216;
        }
        float _4662 = _4398.z;
        float4 _11218;
        if (_4662 > 0.0)
        {
            _11218 = _11217 + (_3158.sample(_1725, _4427, gradient2d(_4460.xy, _4460.zw)) * _4662);
        }
        else
        {
            _11218 = _11217;
        }
        _11389 = _4460;
        _11367 = _4427;
        _11340 = _4449;
        _11320 = _4422;
        _11295 = _4438;
        _11276 = _4417;
        _11257 = _4398;
        _11237 = _4377;
        _11219 = _11218;
    }
    else
    {
        _11389 = _11303;
        _11367 = _11288;
        _11340 = _11303;
        _11320 = _11288;
        _11295 = _11303;
        _11276 = _11288;
        _11257 = _11250;
        _11237 = _11250;
        _11219 = _3158.sample(_1725, _3148);
    }
    float3 _3176 = (in.m_3167.xyz * _2075._m0.xyz) * _11219.xyz;
    float3 _11222;
    if (_2075._m1.x > 0.5)
    {
        float2 _3197 = floor(in.m_2767.xz * float2(0.5));
        _11222 = _3176 * ((mod(abs(_3197.x + _3197.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _11222 = _3176;
    }
    float3 _11558;
    float _12138;
    float2 _12211;
    if (_2075._m3.w > 0.5)
    {
        float3 _4739;
        float2 _4746;
        float _11220;
        do
        {
            float3 _4710 = float4(_2075._m2.w, _2075._m3.w, 0.0, 0.0).xyy;
            float3 _4713 = floor(_4710 * float3(1.52587890625e-05));
            float3 _4718 = _4710 - (_4713 * 65536.0);
            float3 _4721 = floor(_4718 * float3(0.00390625));
            float3 _4729 = _4718 - (_4721 * 256.0);
            _4739 = (float3(_4729.x, _4721.x, _4713.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4746 = float2(_4729.y, _4721.y) * float2(0.0039215688593685626983642578125);
            float _4749 = _4713.y - 128.0;
            float _4755 = floor(_4749 * 0.03125) * 0.3333333432674407958984375;
            float3 _4761 = fast::normalize(in.m_2144);
            float _4765 = dot(_4761, in.m_2149.xyz);
            float _4777 = (_4765 / fast::max(length(in.m_2149.xyz - (_4761 * _4765)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4777) < (-2.0))
            {
                _11220 = 0.0;
                break;
            }
            float3 _4785 = in.m_2178 * (4.0 * exp2(mod(_4749, 32.0) * 0.3333333432674407958984375));
            float3 _4829 = floor(_4785);
            float3 _4832 = _4785 - _4829;
            float3 _4840 = (_4832 * _4832) * (float3(3.0) - (_4832 * 2.0));
            uint3 _4907 = uint3(int3(_4829));
            uint _4920 = (((_4907.x * 1597334677u) ^ (_4907.y * 3812015801u)) ^ (_4907.z * 2798796415u)) * 1597334677u;
            uint3 _4935 = uint3(int3(_4829 + float3(1.0, 0.0, 0.0)));
            uint _4948 = (((_4935.x * 1597334677u) ^ (_4935.y * 3812015801u)) ^ (_4935.z * 2798796415u)) * 1597334677u;
            float _4849 = _4840.x;
            uint3 _4963 = uint3(int3(_4829 + float3(0.0, 1.0, 0.0)));
            uint _4976 = (((_4963.x * 1597334677u) ^ (_4963.y * 3812015801u)) ^ (_4963.z * 2798796415u)) * 1597334677u;
            uint3 _4991 = uint3(int3(_4829 + float3(1.0, 1.0, 0.0)));
            uint _5004 = (((_4991.x * 1597334677u) ^ (_4991.y * 3812015801u)) ^ (_4991.z * 2798796415u)) * 1597334677u;
            float _4865 = _4840.y;
            uint3 _5019 = uint3(int3(_4829 + float3(0.0, 0.0, 1.0)));
            uint _5032 = (((_5019.x * 1597334677u) ^ (_5019.y * 3812015801u)) ^ (_5019.z * 2798796415u)) * 1597334677u;
            uint3 _5047 = uint3(int3(_4829 + float3(1.0, 0.0, 1.0)));
            uint _5060 = (((_5047.x * 1597334677u) ^ (_5047.y * 3812015801u)) ^ (_5047.z * 2798796415u)) * 1597334677u;
            uint3 _5075 = uint3(int3(_4829 + float3(0.0, 1.0, 1.0)));
            uint _5088 = (((_5075.x * 1597334677u) ^ (_5075.y * 3812015801u)) ^ (_5075.z * 2798796415u)) * 1597334677u;
            uint3 _5103 = uint3(int3(_4829 + float3(1.0)));
            uint _5116 = (((_5103.x * 1597334677u) ^ (_5103.y * 3812015801u)) ^ (_5103.z * 2798796415u)) * 1597334677u;
            float3 _4791 = (_4785 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5142 = floor(_4791);
            float3 _5145 = _4791 - _5142;
            float3 _5153 = (_5145 * _5145) * (float3(3.0) - (_5145 * 2.0));
            uint3 _5220 = uint3(int3(_5142));
            uint _5233 = (((_5220.x * 1597334677u) ^ (_5220.y * 3812015801u)) ^ (_5220.z * 2798796415u)) * 1597334677u;
            uint3 _5248 = uint3(int3(_5142 + float3(1.0, 0.0, 0.0)));
            uint _5261 = (((_5248.x * 1597334677u) ^ (_5248.y * 3812015801u)) ^ (_5248.z * 2798796415u)) * 1597334677u;
            float _5162 = _5153.x;
            uint3 _5276 = uint3(int3(_5142 + float3(0.0, 1.0, 0.0)));
            uint _5289 = (((_5276.x * 1597334677u) ^ (_5276.y * 3812015801u)) ^ (_5276.z * 2798796415u)) * 1597334677u;
            uint3 _5304 = uint3(int3(_5142 + float3(1.0, 1.0, 0.0)));
            uint _5317 = (((_5304.x * 1597334677u) ^ (_5304.y * 3812015801u)) ^ (_5304.z * 2798796415u)) * 1597334677u;
            float _5178 = _5153.y;
            uint3 _5332 = uint3(int3(_5142 + float3(0.0, 0.0, 1.0)));
            uint _5345 = (((_5332.x * 1597334677u) ^ (_5332.y * 3812015801u)) ^ (_5332.z * 2798796415u)) * 1597334677u;
            uint3 _5360 = uint3(int3(_5142 + float3(1.0, 0.0, 1.0)));
            uint _5373 = (((_5360.x * 1597334677u) ^ (_5360.y * 3812015801u)) ^ (_5360.z * 2798796415u)) * 1597334677u;
            uint3 _5388 = uint3(int3(_5142 + float3(0.0, 1.0, 1.0)));
            uint _5401 = (((_5388.x * 1597334677u) ^ (_5388.y * 3812015801u)) ^ (_5388.z * 2798796415u)) * 1597334677u;
            uint3 _5416 = uint3(int3(_5142 + float3(1.0)));
            uint _5429 = (((_5416.x * 1597334677u) ^ (_5416.y * 3812015801u)) ^ (_5416.z * 2798796415u)) * 1597334677u;
            float _4796 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4755);
            float _4800 = ((mix(mix(mix(float((_4920 ^ (_4920 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4948 ^ (_4948 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4849), mix(float((_4976 ^ (_4976 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5004 ^ (_5004 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4849), _4865), mix(mix(float((_5032 ^ (_5032 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5060 ^ (_5060 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4849), mix(float((_5088 ^ (_5088 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5116 ^ (_5116 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4849), _4865), _4840.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5233 ^ (_5233 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5261 ^ (_5261 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5162), mix(float((_5289 ^ (_5289 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5317 ^ (_5317 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5162), _5178), mix(mix(float((_5345 ^ (_5345 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5373 ^ (_5373 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5162), mix(float((_5401 ^ (_5401 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5429 ^ (_5429 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5162), _5178), _5153.z) * 0.3499999940395355224609375)) - 0.5;
            _11220 = smoothstep(-_4796, _4796, (_4777 + (-24.450000762939453125)) + (_4800 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4755)));
            break;
        } while(false);
        _12211 = _4746;
        _12138 = _11220;
        _11558 = mix(_11222, (in.m_3167.xyz * _4739) * mix(float3(1.0), _11219.xyz * 2.0, float3(0.5)), float3(_11220));
    }
    else
    {
        _12211 = float2(0.0);
        _12138 = 0.0;
        _11558 = _11222;
    }
    float3 _3239 = fast::normalize(in.m_2144);
    bool _3243 = _2075._m6.w < (-0.5);
    float3 _11226;
    float3 _11234;
    float4 _12022;
    if (_3243)
    {
        float4 _3253 = _3081.sample(_1725, in.m_3134);
        float3 _3263 = in.m_2149.xyz - (_3239 * dot(_3239, in.m_2149.xyz));
        float3 _11225;
        if (dot(_3263, _3263) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3272 = fast::normalize(_3263);
            _11225 = fast::normalize(((_3272 * ((_3253.x * 2.0) - 1.0)) + ((cross(_3239, _3272) * ((in.m_2149.w < 0.0) ? (-1.0) : 1.0)) * ((_3253.y * 2.0) - 1.0))) + (_3239 * ((_3253.z * 2.0) - 1.0)));
        }
        else
        {
            _11225 = _3239;
        }
        float3 _11252;
        if (_3152)
        {
            _11252 = fast::normalize(transpose(float3x3(in.m_2285, in.m_2287, in.m_2289)) * _11225);
        }
        else
        {
            _11252 = _11237;
        }
        _12022 = _3253;
        _11234 = _11252;
        _11226 = _11225;
    }
    else
    {
        _12022 = float4(0.5, 0.5, 1.0, 1.0);
        _11234 = _11237;
        _11226 = _3239;
    }
    bool _3328 = _2075._m6.y > 0.5;
    float3 _11412;
    if (_3328 && _3152)
    {
        bool _5476 = (_2075._m7.y > 0.5) && (_2075._m7.y < 1.5);
        float3 _5479 = sign(_11234 + float3(9.9999999747524270787835121154785e-07));
        float3 _11358;
        if (_11257.x > 0.0)
        {
            bool3 _5485 = bool3(_5476);
            float3 _5486 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5485);
            float3 _5489 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5485);
            float3 _5494 = float3(_5479.x, 0.0, 0.0);
            float4 _5607 = _2542.sample(_1725, _11276, gradient2d(_11295.xy, _11295.zw));
            float3 _11308;
            if (_2075._m6.z > 0.5)
            {
                float2 _11307;
                if (_2075._m6.z > 1.5)
                {
                    _11307 = _5607.xw;
                }
                else
                {
                    _11307 = _5607.xy;
                }
                float2 _5669 = (_11307 * 2.0) - float2(1.0);
                _11308 = float3(_5669, sqrt(fast::clamp(1.0 - dot(_5669, _5669), 0.0, 1.0)));
            }
            else
            {
                _11308 = (_5607.xyz * 2.0) - float3(1.0);
            }
            float2 _5691 = _11308.xy * _2075._m4.z;
            float3 _10924 = _11308;
            _10924.x = _5691.x;
            _10924.y = _5691.y;
            float3 _5619 = float3(dot(_11234, _5486), dot(_11234, _5489), dot(_11234, _5494)) + float3(0.0, 0.0, 1.0);
            float3 _5621 = _10924 * float3(-1.0, -1.0, 1.0);
            float3 _5632 = ((_5619 * dot(_5619, _5621)) / float3(_5619.z)) - _5621;
            _11358 = (((_5486 * _5632.x) + (_5489 * _5632.y)) + (_5494 * _5632.z)) * _11257.x;
        }
        else
        {
            _11358 = float3(0.0);
        }
        float3 _11407;
        if (_11257.y > 0.0)
        {
            bool3 _5510 = bool3(_2075._m7.y > 1.5);
            float3 _5511 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5510);
            float3 _5515 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5510);
            float3 _5520 = float3(0.0, _5479.y, 0.0);
            float4 _5712 = _2542.sample(_1725, _11320, gradient2d(_11340.xy, _11340.zw));
            float3 _11352;
            if (_2075._m6.z > 0.5)
            {
                float2 _11351;
                if (_2075._m6.z > 1.5)
                {
                    _11351 = _5712.xw;
                }
                else
                {
                    _11351 = _5712.xy;
                }
                float2 _5774 = (_11351 * 2.0) - float2(1.0);
                _11352 = float3(_5774, sqrt(fast::clamp(1.0 - dot(_5774, _5774), 0.0, 1.0)));
            }
            else
            {
                _11352 = (_5712.xyz * 2.0) - float3(1.0);
            }
            float2 _5796 = _11352.xy * _2075._m4.z;
            float3 _10935 = _11352;
            _10935.x = _5796.x;
            _10935.y = _5796.y;
            float3 _5724 = float3(dot(_11234, _5511), dot(_11234, _5515), dot(_11234, _5520)) + float3(0.0, 0.0, 1.0);
            float3 _5726 = _10935 * float3(-1.0, -1.0, 1.0);
            float3 _5737 = ((_5724 * dot(_5724, _5726)) / float3(_5724.z)) - _5726;
            _11407 = _11358 + ((((_5511 * _5737.x) + (_5515 * _5737.y)) + (_5520 * _5737.z)) * _11257.y);
        }
        else
        {
            _11407 = _11358;
        }
        float3 _11408;
        if (_11257.z > 0.0)
        {
            bool3 _5535 = bool3(_5476);
            float3 _5536 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5535);
            float3 _5539 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5535);
            float3 _5544 = float3(0.0, 0.0, _5479.z);
            float4 _5817 = _2542.sample(_1725, _11367, gradient2d(_11389.xy, _11389.zw));
            float3 _11401;
            if (_2075._m6.z > 0.5)
            {
                float2 _11400;
                if (_2075._m6.z > 1.5)
                {
                    _11400 = _5817.xw;
                }
                else
                {
                    _11400 = _5817.xy;
                }
                float2 _5879 = (_11400 * 2.0) - float2(1.0);
                _11401 = float3(_5879, sqrt(fast::clamp(1.0 - dot(_5879, _5879), 0.0, 1.0)));
            }
            else
            {
                _11401 = (_5817.xyz * 2.0) - float3(1.0);
            }
            float2 _5901 = _11401.xy * _2075._m4.z;
            float3 _10946 = _11401;
            _10946.x = _5901.x;
            _10946.y = _5901.y;
            float3 _5829 = float3(dot(_11234, _5536), dot(_11234, _5539), dot(_11234, _5544)) + float3(0.0, 0.0, 1.0);
            float3 _5831 = _10946 * float3(-1.0, -1.0, 1.0);
            float3 _5842 = ((_5829 * dot(_5829, _5831)) / float3(_5829.z)) - _5831;
            _11408 = _11407 + ((((_5536 * _5842.x) + (_5539 * _5842.y)) + (_5544 * _5842.z)) * _11257.z);
        }
        else
        {
            _11408 = _11407;
        }
        float3 _5565 = cross(in.m_2285, in.m_2287);
        _11412 = fast::normalize((float3x3(cross(in.m_2287, in.m_2289), cross(in.m_2289, in.m_2285), _5565) * _11408) * ((dot(_5565, in.m_2289) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11413;
        if (_3328)
        {
            float3 _3349 = in.m_2149.xyz - (_11226 * dot(_11226, in.m_2149.xyz));
            float3 _11414;
            if (dot(_3349, _3349) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3357 = fast::normalize(_3349);
                float4 _3372 = _2542.sample(_1725, _3148);
                float3 _11229;
                if (_2075._m6.z > 0.5)
                {
                    float2 _11228;
                    if (_2075._m6.z > 1.5)
                    {
                        _11228 = _3372.xw;
                    }
                    else
                    {
                        _11228 = _3372.xy;
                    }
                    float2 _3393 = (_11228 * 2.0) - float2(1.0);
                    _11229 = float3(_3393, sqrt(fast::clamp(1.0 - dot(_3393, _3393), 0.0, 1.0)));
                }
                else
                {
                    _11229 = (_3372.xyz * 2.0) - float3(1.0);
                }
                float2 _3415 = _11229.xy * _2075._m4.z;
                _11414 = fast::normalize(((_3357 * _3415.x) + ((cross(_11226, _3357) * ((in.m_2149.w < 0.0) ? (-1.0) : 1.0)) * _3415.y)) + (_11226 * _11229.z));
            }
            else
            {
                _11414 = _11226;
            }
            _11413 = _11414;
        }
        else
        {
            _11413 = _11226;
        }
        _11412 = _11413;
    }
    bool _3438 = _2075._m5.w > 0.5;
    float _11409;
    if (_3438)
    {
        _11409 = fast::clamp(_2075._m1.z, 0.0, 1.0);
    }
    else
    {
        _11409 = 0.0;
    }
    bool _3456;
    if (_3438)
    {
        _3456 = !gl_FrontFacing;
    }
    else
    {
        _3456 = _3438;
    }
    float3 _12296;
    if (_3456 && (_11409 <= 0.0))
    {
        _12296 = -_11412;
    }
    else
    {
        _12296 = _11412;
    }
    float3 _3468 = fast::normalize(_260._m4.xyz);
    float3 _3474 = _260._m6.xyz - in.m_2767;
    float3 _3475 = fast::normalize(_3474);
    float3 _3480 = fast::normalize(_3468 + _3475);
    float3 _3486 = _3239 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3491 = in.m_3488.x > 0.5;
    float3 _12277;
    float _12357;
    if ((_260._m5.w > 0.5) && _3491)
    {
        float _5943;
        float _11492;
        float3 _11493;
        do
        {
            int _5935 = int(_260._m21.x);
            _5943 = dot(_260._m20.xyz, in.m_2767) + _260._m20.w;
            int _11415;
            _11415 = 0;
            for (;;)
            {
                bool _5949 = _11415 < (_5935 - 1);
                bool _5957;
                if (_5949)
                {
                    _5957 = _5943 > _260._m16[_11415];
                }
                else
                {
                    _5957 = _5949;
                }
                if (_5957)
                {
                    _11415++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5943 > _260._m16[_11415])
            {
                _11493 = float3(1.0);
                _11492 = 1.0;
                break;
            }
            float _6078;
            bool _6079;
            float _5975 = dot(_3486, _3468);
            float _5981 = sqrt(fast::max(1.0 - (_5975 * _5975), 0.0));
            float _11417;
            do
            {
                _6078 = _260._m25.z;
                _6079 = _6078 <= 0.0;
                if (_6079)
                {
                    _11417 = _260._m22.z;
                    break;
                }
                _11417 = fast::max(_260._m25.w * (length(float3(_260._m14[_11415][0].x, _260._m14[_11415][1].x, _260._m14[_11415][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                break;
            } while(false);
            float _11435;
            do
            {
                float4 _6136 = _260._m14[_11415] * float4(in.m_2767 + (_3486 * (_260._m18[_11415] * (1.0 + (_11417 * _5981)))), 1.0);
                float _6139 = _6136.x;
                bool _6140 = _6139 < 0.0;
                bool _6147;
                if (!_6140)
                {
                    _6147 = _6139 > 1.0;
                }
                else
                {
                    _6147 = _6140;
                }
                bool _6154;
                if (!_6147)
                {
                    _6154 = _6136.y < 0.0;
                }
                else
                {
                    _6154 = _6147;
                }
                bool _6161;
                if (!_6154)
                {
                    _6161 = _6136.y > 1.0;
                }
                else
                {
                    _6161 = _6154;
                }
                if (_6161)
                {
                    _11435 = 1.0;
                    break;
                }
                float2 _6174 = float2(float(_11415 & 1), float(_11415 >> 1)) * _260._m23.xy;
                float _6181 = fast::min(_6136.z, 1.0) - _260._m19[_11415];
                float2 _6204 = _6174 + (_6136.xy * _260._m23.xy);
                float2 _6217 = _260._m22.xy * 0.5;
                float4 _6230 = float4(_6174 + _6217, (_6174 + _260._m23.xy) - _6217);
                float _11433;
                do
                {
                    int _6247 = int(_6078);
                    if (_6247 > 0)
                    {
                        float2 _6281 = _260._m22.xy * _11417;
                        float _6283 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6291 = 1.0 / float(_6247);
                        float _11431;
                        float _11432;
                        float2 _11434;
                        _11434 = float2(cos(_6283), sin(_6283));
                        _11432 = 0.0;
                        _11431 = 0.0;
                        for (int _11430 = 0; _11430 < _6247; )
                        {
                            float _6302 = (float(_11430) + 0.5) * _6291;
                            float _6309 = 1.0 - (0.5 * _6302);
                            float2 _6319 = fast::clamp(_6204 + ((_11434 * sqrt(_6302)) * _6281), _6230.xy, _6230.zw);
                            _11434 = float2((_11434.x * (-0.7373688220977783203125)) - (_11434.y * 0.675490319728851318359375), (_11434.x * 0.675490319728851318359375) + (_11434.y * (-0.7373688220977783203125)));
                            _11432 += _6309;
                            _11431 += (_6309 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6319, _6181).xy, _6181));
                            _11430++;
                            continue;
                        }
                        _11433 = _11431 / _11432;
                        break;
                    }
                    float _11429;
                    do
                    {
                        int _6395 = int(_260._m22.z);
                        if (_6395 <= 0)
                        {
                            _11429 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6204, _6230.xy, _6230.zw), _6181).xy, _6181);
                            break;
                        }
                        float2 _6418 = (_6204 / _260._m22.xy) + float2(0.5);
                        float2 _6419 = floor(_6418);
                        float2 _6424 = _6418 - _6419;
                        float2 _6427 = _6419 - float2(0.5);
                        bool _6431 = _6395 == 1;
                        spvUnsafeArray<float2, 3> _6379;
                        spvUnsafeArray<float2, 3> _6380;
                        if (_6431)
                        {
                            float2 _6434 = _6424 * 2.0;
                            _6379[0] = float2(3.0) - _6434;
                            _6379[1] = float2(1.0) + _6434;
                            _6380[0] = ((float2(2.0) - _6424) / _6379[0]) - float2(1.0);
                            _6380[1] = (_6424 / _6379[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6461 = _6424 * 3.0;
                            _6379[0] = float2(4.0) - _6461;
                            _6379[1] = float2(7.0);
                            _6379[2] = float2(1.0) + _6461;
                            _6380[0] = ((float2(3.0) - (_6424 * 2.0)) / _6379[0]) - float2(2.0);
                            _6380[1] = (float2(3.0) + _6424) / _6379[1];
                            _6380[2] = (_6424 / _6379[2]) + float2(2.0);
                        }
                        int _12901 = _6431 ? 2 : 3;
                        int _11419;
                        float _11422;
                        _11422 = 0.0;
                        _11419 = 0;
                        float _11428;
                        for (; _11419 < _12901; _11422 = _11428, _11419++)
                        {
                            _11428 = _11422;
                            for (int _11425 = 0; _11425 < _12901; )
                            {
                                float2 _6523 = fast::clamp(_260._m22.xy * (_6427 + float2(_6380[_11425].x, _6380[_11419].y)), _6230.xy, _6230.zw);
                                _11428 += ((_6379[_11425].x * _6379[_11419].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6523, _6181).xy, _6181));
                                _11425++;
                                continue;
                            }
                        }
                        _11429 = _11422 * (_6431 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11433 = _11429;
                    break;
                } while(false);
                _11435 = _11433;
                break;
            } while(false);
            float3 _11487;
            float _11490;
            if (_5943 > _260._m17[_11415])
            {
                float _6017 = (_5943 - _260._m17[_11415]) / (_260._m16[_11415] - _260._m17[_11415]);
                int _6019 = _11415 + 1;
                float3 _11488;
                float _11491;
                if (_6019 < _5935)
                {
                    float _11446;
                    do
                    {
                        if (_6079)
                        {
                            _11446 = _260._m22.z;
                            break;
                        }
                        _11446 = fast::max(_260._m25.w * (length(float3(_260._m14[_6019][0].x, _260._m14[_6019][1].x, _260._m14[_6019][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11465;
                    do
                    {
                        float4 _6622 = _260._m14[_6019] * float4(in.m_2767 + (_3486 * (_260._m18[_6019] * (1.0 + (_11446 * _5981)))), 1.0);
                        float _6625 = _6622.x;
                        bool _6626 = _6625 < 0.0;
                        bool _6633;
                        if (!_6626)
                        {
                            _6633 = _6625 > 1.0;
                        }
                        else
                        {
                            _6633 = _6626;
                        }
                        bool _6640;
                        if (!_6633)
                        {
                            _6640 = _6622.y < 0.0;
                        }
                        else
                        {
                            _6640 = _6633;
                        }
                        bool _6647;
                        if (!_6640)
                        {
                            _6647 = _6622.y > 1.0;
                        }
                        else
                        {
                            _6647 = _6640;
                        }
                        if (_6647)
                        {
                            _11465 = 1.0;
                            break;
                        }
                        float2 _6660 = float2(float(_6019 & 1), float(_6019 >> 1)) * _260._m23.xy;
                        float _6667 = fast::min(_6622.z, 1.0) - _260._m19[_6019];
                        float2 _6690 = _6660 + (_6622.xy * _260._m23.xy);
                        float2 _6703 = _260._m22.xy * 0.5;
                        float4 _6716 = float4(_6660 + _6703, (_6660 + _260._m23.xy) - _6703);
                        float _11463;
                        do
                        {
                            int _6733 = int(_6078);
                            if (_6733 > 0)
                            {
                                float2 _6767 = _260._m22.xy * _11446;
                                float _6769 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6777 = 1.0 / float(_6733);
                                float _11461;
                                float _11462;
                                float2 _11464;
                                _11464 = float2(cos(_6769), sin(_6769));
                                _11462 = 0.0;
                                _11461 = 0.0;
                                for (int _11460 = 0; _11460 < _6733; )
                                {
                                    float _6788 = (float(_11460) + 0.5) * _6777;
                                    float _6795 = 1.0 - (0.5 * _6788);
                                    float2 _6805 = fast::clamp(_6690 + ((_11464 * sqrt(_6788)) * _6767), _6716.xy, _6716.zw);
                                    _11464 = float2((_11464.x * (-0.7373688220977783203125)) - (_11464.y * 0.675490319728851318359375), (_11464.x * 0.675490319728851318359375) + (_11464.y * (-0.7373688220977783203125)));
                                    _11462 += _6795;
                                    _11461 += (_6795 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6805, _6667).xy, _6667));
                                    _11460++;
                                    continue;
                                }
                                _11463 = _11461 / _11462;
                                break;
                            }
                            float _11459;
                            do
                            {
                                int _6881 = int(_260._m22.z);
                                if (_6881 <= 0)
                                {
                                    _11459 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6690, _6716.xy, _6716.zw), _6667).xy, _6667);
                                    break;
                                }
                                float2 _6904 = (_6690 / _260._m22.xy) + float2(0.5);
                                float2 _6905 = floor(_6904);
                                float2 _6910 = _6904 - _6905;
                                float2 _6913 = _6905 - float2(0.5);
                                bool _6917 = _6881 == 1;
                                spvUnsafeArray<float2, 3> _6865;
                                spvUnsafeArray<float2, 3> _6866;
                                if (_6917)
                                {
                                    float2 _6920 = _6910 * 2.0;
                                    _6865[0] = float2(3.0) - _6920;
                                    _6865[1] = float2(1.0) + _6920;
                                    _6866[0] = ((float2(2.0) - _6910) / _6865[0]) - float2(1.0);
                                    _6866[1] = (_6910 / _6865[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6947 = _6910 * 3.0;
                                    _6865[0] = float2(4.0) - _6947;
                                    _6865[1] = float2(7.0);
                                    _6865[2] = float2(1.0) + _6947;
                                    _6866[0] = ((float2(3.0) - (_6910 * 2.0)) / _6865[0]) - float2(2.0);
                                    _6866[1] = (float2(3.0) + _6910) / _6865[1];
                                    _6866[2] = (_6910 / _6865[2]) + float2(2.0);
                                }
                                int _12903 = _6917 ? 2 : 3;
                                int _11449;
                                float _11452;
                                _11452 = 0.0;
                                _11449 = 0;
                                float _11458;
                                for (; _11449 < _12903; _11452 = _11458, _11449++)
                                {
                                    _11458 = _11452;
                                    for (int _11455 = 0; _11455 < _12903; )
                                    {
                                        float2 _7009 = fast::clamp(_260._m22.xy * (_6913 + float2(_6866[_11455].x, _6866[_11449].y)), _6716.xy, _6716.zw);
                                        _11458 += ((_6865[_11455].x * _6865[_11449].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_7009, _6667).xy, _6667));
                                        _11455++;
                                        continue;
                                    }
                                }
                                _11459 = _11452 * (_6917 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11463 = _11459;
                            break;
                        } while(false);
                        _11465 = _11463;
                        break;
                    } while(false);
                    _11491 = mix(_11435, _11465, _6017);
                    _11488 = mix(_864[_11415], _864[_6019], float3(_6017));
                }
                else
                {
                    _11491 = mix(_11435, 1.0, _6017);
                    _11488 = _864[_11415];
                }
                _11490 = _11491;
                _11487 = _11488;
            }
            else
            {
                _11490 = _11435;
                _11487 = _864[_11415];
            }
            _11493 = select(float3(1.0), _11487, bool3(_260._m22.w > 0.5));
            _11492 = _11490;
            break;
        } while(false);
        float _12358;
        if (_11492 > 0.0)
        {
            float _11538;
            do
            {
                float _7066 = smoothstep(0.0, 0.100000001490116119384765625, dot(_3486, _3468));
                if ((_260._m21.y < 0.5) || (_7066 <= 0.0))
                {
                    _11538 = 1.0;
                    break;
                }
                int _7077 = int(_260._m24.w);
                int2 _7080 = int2(gl_FragCoord.xy);
                float2 _7087 = float2(_7080) / float2(float(1 << _7077));
                int2 _7091 = _7080 >> int2(_7077);
                int _7094 = int(_260._m21.y);
                float _7105 = (0.00999999977648258209228515625 * _5943) + 0.00200000009499490261077880859375;
                float _11522;
                float _11523;
                _11523 = 0.0;
                _11522 = 0.0;
                float _11529;
                float _11533;
                for (int _11521 = -1; _11521 <= 1; _11523 = _11529, _11522 = _11533, _11521++)
                {
                    _11533 = _11522;
                    _11529 = _11523;
                    float _12851;
                    float _12852;
                    for (int _11524 = -1; _11524 <= 1; _11533 = _12852, _11529 = _12851, _11524++)
                    {
                        int2 _7120 = _7091 + int2(_11524, _11521);
                        int _7122 = _7120.x;
                        bool _7123 = _7122 < 0;
                        bool _7130;
                        if (!_7123)
                        {
                            _7130 = _7120.y < 0;
                        }
                        else
                        {
                            _7130 = _7123;
                        }
                        bool _7138;
                        if (!_7130)
                        {
                            _7138 = _7122 >= _7094;
                        }
                        else
                        {
                            _7138 = _7130;
                        }
                        if (_7138)
                        {
                            _12852 = _11533;
                            _12851 = _11529;
                            continue;
                        }
                        float2 _7147 = fast::max(float2(1.5) - abs(_7087 - float2(_7120)), float2(0.0));
                        float _7152 = _7147.x * _7147.y;
                        int _7159 = (_7120.y * _7094) + _7122;
                        bool _7163 = _7152 <= 0.0;
                        bool _7175;
                        if (!_7163)
                        {
                            _7175 = abs(as_type<float>(_1379._m0[_7159] & 4294967040u) - _5943) > _7105;
                        }
                        else
                        {
                            _7175 = _7163;
                        }
                        if (_7175)
                        {
                            _12852 = _11533;
                            _12851 = _11529;
                            continue;
                        }
                        _12852 = _11533 + _7152;
                        _12851 = _11529 + (_7152 * float(_1379._m0[_7159] & 255u));
                    }
                }
                if (_11522 <= 0.0)
                {
                    _11538 = 1.0;
                    break;
                }
                _11538 = mix(1.0, _11523 / (255.0 * _11522), _7066);
                break;
            } while(false);
            _12358 = _11492 * _11538;
        }
        else
        {
            _12358 = _11492;
        }
        _12357 = _12358;
        _12277 = _11558 * _11493;
    }
    else
    {
        _12357 = 1.0;
        _12277 = _11558;
    }
    float3 _3530 = _260._m5.xyz * _260._m4.w;
    bool _3534 = _2075._m6.w > 0.5;
    float _11969;
    if (_3534)
    {
        _11969 = 1.0;
    }
    else
    {
        float4 _11968;
        if (_3152)
        {
            float4 _11864;
            if (_11257.x > 0.0)
            {
                _11864 = _3081.sample(_1725, _11276, gradient2d(_11295.xy, _11295.zw)) * _11257.x;
            }
            else
            {
                _11864 = float4(0.0);
            }
            float4 _11966;
            if (_11257.y > 0.0)
            {
                _11966 = _11864 + (_3081.sample(_1725, _11320, gradient2d(_11340.xy, _11340.zw)) * _11257.y);
            }
            else
            {
                _11966 = _11864;
            }
            float4 _11967;
            if (_11257.z > 0.0)
            {
                _11967 = _11966 + (_3081.sample(_1725, _11367, gradient2d(_11389.xy, _11389.zw)) * _11257.z);
            }
            else
            {
                _11967 = _11966;
            }
            _11968 = _11967;
        }
        else
        {
            _11968 = _3081.sample(_1725, _3148);
        }
        _11969 = 1.0 + (_2075._m4.w * (_11968.x - 1.0));
    }
    float _12075;
    if (_3243)
    {
        float4 _12008;
        if (_3152)
        {
            float4 _11994;
            if (_11257.x > 0.0)
            {
                _11994 = _3567.sample(_1725, _11276, gradient2d(_11295.xy, _11295.zw)) * _11257.x;
            }
            else
            {
                _11994 = float4(0.0);
            }
            float4 _12006;
            if (_11257.y > 0.0)
            {
                _12006 = _11994 + (_3567.sample(_1725, _11320, gradient2d(_11340.xy, _11340.zw)) * _11257.y);
            }
            else
            {
                _12006 = _11994;
            }
            float4 _12007;
            if (_11257.z > 0.0)
            {
                _12007 = _12006 + (_3567.sample(_1725, _11367, gradient2d(_11389.xy, _11389.zw)) * _11257.z);
            }
            else
            {
                _12007 = _12006;
            }
            _12008 = _12007;
        }
        else
        {
            _12008 = _3567.sample(_1725, _3148);
        }
        _12075 = (1.0 + (_2075._m4.w * (_12008.x - 1.0))) * _12022.w;
    }
    else
    {
        _12075 = _11969;
    }
    float _3586 = abs(in.m_2149.w);
    float _12460;
    if (_3586 > 0.0)
    {
        _12460 = _12075 * fast::min(_3586, 1.0);
    }
    else
    {
        _12460 = _12075;
    }
    float3 _12648;
    if (!_3438)
    {
        float _3602 = dot(_12296, _3468);
        float3 _12640;
        if (_260._m29.x > 0.5)
        {
            float _7388 = (_260._m29.z * _12296.x) - (_260._m29.w * _12296.z);
            float _7401 = (_260._m29.w * _12296.x) + (_260._m29.z * _12296.z);
            float _7419 = 1.09254801273345947265625 * _7388;
            spvUnsafeArray<float, 9> _10824 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12296.y, 0.48860299587249755859375 * _7401, 0.48860299587249755859375 * _7388, _7419 * _12296.y, (1.09254801273345947265625 * _12296.y) * _7401, 0.3153919875621795654296875 * (((3.0 * _7401) * _7401) - 1.0), _7419 * _7401, 0.546274006366729736328125 * ((_7388 * _7388) - (_12296.y * _12296.y)) });
            spvUnsafeArray<float, 9> _7333 = _10824;
            float3 _12639;
            _12639 = float3(0.0);
            for (int _12638 = 0; _12638 < 9; )
            {
                _12639 += (_1723.read(uint2((int2(496, 256) + int2(_12638, 0))), 0).xyz * _7333[_12638]);
                _12638++;
                continue;
            }
            _12640 = fast::max(_12639, float3(0.0)) * _260._m29.y;
        }
        else
        {
            _12640 = mix(_260._m9.xyz, _260._m8.xyz, float3((_12296.y * 0.5) + 0.5)) * _260._m8.w;
        }
        float3 _3652 = (_12277 * ((_12640 * _12460) + ((_3530 * fast::max(_3602, 0.0)) * _12357))) + ((_3530 * ((powr(fast::max(dot(_12296, _3480), 0.0), _2075._m1.w) * _2075._m1.z) * step(0.0, _3602))) * _12357);
        float3 _12649;
        if (_260._m13.w > 0.5)
        {
            float2 _7504 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _7532 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2767) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _7504.y) * _260._m13.x) + _7504.x);
            uint _7534 = _7532 >> uint(2);
            uint _7536 = _7532 & 3u;
            uint _7540 = _2896._m0[_7534][_7536] & 65535u;
            uint _7542 = _2896._m0[_7534][_7536] >> uint(16);
            float3 _12650;
            _12650 = _3652;
            float3 _3733;
            spvUnsafeArray<float2, 3> _8106;
            spvUnsafeArray<float2, 3> _8107;
            spvUnsafeArray<float2, 3> _8469;
            spvUnsafeArray<float2, 3> _8470;
            for (uint _12647 = _7540; _12647 < (_7540 + _7542); _12650 = _3733, _12647++)
            {
                uint _7548 = _12647 / 3u;
                uint _7561 = (_2917._m0[_7548 >> uint(2)][_7548 & 3u] >> ((_12647 - (_7548 * 3u)) * 10u)) & 1023u;
                float3 _7578 = _2760._m0[_7561].xyz - in.m_2767;
                float _7581 = dot(_7578, _7578);
                float _7585 = _7581 * _2760._m0[_7561].w;
                float _7590 = fast::clamp(1.0 - (_7585 * _7585), 0.0, 1.0);
                float3 _7595 = _7578 * rsqrt(fast::max(_7581, 9.9999999392252902907785028219223e-09));
                float _7613 = fast::clamp((dot(-_7595, _2802._m0[_7561].xyz) * _2794._m0[_7561].w) + _2802._m0[_7561].w, 0.0, 1.0);
                float3 _7626 = _2794._m0[_7561].xyz * ((((_7590 * _7590) * _7613) * _7613) / fast::max(_7581, 9.9999997473787516355514526367188e-05));
                float3 _12802;
                if (_3491)
                {
                    float _12736;
                    do
                    {
                        uint _7664 = uint(_260._m21.z);
                        if (_7561 < _7664)
                        {
                            float _7686 = _260._m26[_7561].z * fast::max((_260._m15[_7561] * float4(in.m_2767, 1.0)).w, 0.0);
                            float4 _7710 = _260._m15[_7561] * float4((in.m_2767 + (_3486 * (_7686 * _260._m25.x))) + (_7595 * (_7686 * _260._m25.y)), 1.0);
                            float _7712 = _7710.w;
                            if (_7712 <= 0.0)
                            {
                                _12736 = 1.0;
                                break;
                            }
                            float3 _7721 = _7710.xyz / float3(_7712);
                            float _7723 = _7721.x;
                            bool _7724 = _7723 < 0.0;
                            bool _7731;
                            if (!_7724)
                            {
                                _7731 = _7723 > 1.0;
                            }
                            else
                            {
                                _7731 = _7724;
                            }
                            bool _7738;
                            if (!_7731)
                            {
                                _7738 = _7721.y < 0.0;
                            }
                            else
                            {
                                _7738 = _7731;
                            }
                            bool _7745;
                            if (!_7738)
                            {
                                _7745 = _7721.y > 1.0;
                            }
                            else
                            {
                                _7745 = _7738;
                            }
                            bool _7752;
                            if (!_7745)
                            {
                                _7752 = _7721.z > 1.0;
                            }
                            else
                            {
                                _7752 = _7745;
                            }
                            if (_7752)
                            {
                                _12736 = 1.0;
                                break;
                            }
                            float _7758 = _7721.z;
                            float2 _7931 = _260._m26[_7561].xy + (_7721.xy * _260._m23.zw);
                            float2 _7944 = _260._m22.xy * 0.5;
                            float4 _7957 = float4(_260._m26[_7561].xy + _7944, (_260._m26[_7561].xy + _260._m23.zw) - _7944);
                            float _12734;
                            do
                            {
                                int _7974 = int(_260._m25.z);
                                if (_7974 > 0)
                                {
                                    float2 _8008 = _260._m22.xy * _260._m25.w;
                                    float _8010 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8018 = 1.0 / float(_7974);
                                    float _12732;
                                    float _12733;
                                    float2 _12735;
                                    _12735 = float2(cos(_8010), sin(_8010));
                                    _12733 = 0.0;
                                    _12732 = 0.0;
                                    for (int _12731 = 0; _12731 < _7974; )
                                    {
                                        float _8029 = (float(_12731) + 0.5) * _8018;
                                        float2 _8033 = _12735 * sqrt(_8029);
                                        float _8036 = 1.0 - (0.5 * _8029);
                                        _12735 = float2((_12735.x * (-0.7373688220977783203125)) - (_12735.y * 0.675490319728851318359375), (_12735.x * 0.675490319728851318359375) + (_12735.y * (-0.7373688220977783203125)));
                                        _12733 += _8036;
                                        _12732 += (_8036 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_7931 + (_8033 * _8008), _7957.xy, _7957.zw), _7758).xy, _7758));
                                        _12731++;
                                        continue;
                                    }
                                    _12734 = _12732 / _12733;
                                    break;
                                }
                                float _12730;
                                do
                                {
                                    int _8122 = int(_260._m22.z);
                                    if (_8122 <= 0)
                                    {
                                        float2 _8132 = fast::clamp(_7931, _7957.xy, _7957.zw);
                                        _12730 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_8132, _7758).xy, _7758);
                                        break;
                                    }
                                    float2 _8145 = (_7931 / _260._m22.xy) + float2(0.5);
                                    float2 _8146 = floor(_8145);
                                    float2 _8151 = _8145 - _8146;
                                    float2 _8154 = _8146 - float2(0.5);
                                    bool _8158 = _8122 == 1;
                                    if (_8158)
                                    {
                                        float2 _8161 = _8151 * 2.0;
                                        _8106[0] = float2(3.0) - _8161;
                                        _8106[1] = float2(1.0) + _8161;
                                        _8107[0] = ((float2(2.0) - _8151) / _8106[0]) - float2(1.0);
                                        _8107[1] = (_8151 / _8106[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _8188 = _8151 * 3.0;
                                        _8106[0] = float2(4.0) - _8188;
                                        _8106[1] = float2(7.0);
                                        _8106[2] = float2(1.0) + _8188;
                                        _8107[0] = ((float2(3.0) - (_8151 * 2.0)) / _8106[0]) - float2(2.0);
                                        _8107[1] = (float2(3.0) + _8151) / _8106[1];
                                        _8107[2] = (_8151 / _8106[2]) + float2(2.0);
                                    }
                                    int _12907 = _8158 ? 2 : 3;
                                    int _12720;
                                    float _12723;
                                    _12723 = 0.0;
                                    _12720 = 0;
                                    float _12729;
                                    for (; _12720 < _12907; _12723 = _12729, _12720++)
                                    {
                                        _12729 = _12723;
                                        for (int _12726 = 0; _12726 < _12907; )
                                        {
                                            _12729 += ((_8106[_12726].x * _8106[_12720].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8154 + float2(_8107[_12726].x, _8107[_12720].y)), _7957.xy, _7957.zw), _7758).xy, _7758));
                                            _12726++;
                                            continue;
                                        }
                                    }
                                    _12730 = _12723 * (_8158 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12734 = _12730;
                                break;
                            } while(false);
                            _12736 = _12734;
                            break;
                        }
                        uint _7770 = _7561 - _7664;
                        if (_7770 >= uint(_260._m21.w))
                        {
                            _12736 = 1.0;
                            break;
                        }
                        float _7791 = _260._m27[_7770].w * length(in.m_2767 - _260._m27[_7770].xyz);
                        float3 _7809 = ((in.m_2767 + (_3486 * (_7791 * _260._m25.x))) + (_7595 * (_7791 * _260._m25.y))) - _260._m27[_7770].xyz;
                        float3 _7811 = abs(_7809);
                        float _7813 = _7811.x;
                        float _7815 = _7811.y;
                        bool _7816 = _7813 >= _7815;
                        bool _7824;
                        if (_7816)
                        {
                            _7824 = _7813 >= _7811.z;
                        }
                        else
                        {
                            _7824 = _7816;
                        }
                        float _12700;
                        int _12702;
                        if (_7824)
                        {
                            _12702 = (_7809.x > 0.0) ? 0 : 1;
                            _12700 = _7813;
                        }
                        else
                        {
                            float _7836 = _7811.z;
                            bool _7837 = _7815 >= _7836;
                            int _12703;
                            if (_7837)
                            {
                                _12703 = (_7809.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12703 = (_7809.z > 0.0) ? 4 : 5;
                            }
                            _12702 = _12703;
                            _12700 = _7837 ? _7815 : _7836;
                        }
                        if (_12700 <= 0.0)
                        {
                            _12736 = 1.0;
                            break;
                        }
                        float2 _7874 = float2(dot(_7809, _1181[_12702]), dot(_7809, _1190[_12702])) / float2(_12700 * _260._m24.z);
                        float _7881 = _260._m28[_7770].z + (_260._m28[_7770].w / _12700);
                        if (_7881 > 1.0)
                        {
                            _12736 = 1.0;
                            break;
                        }
                        float2 _7899 = _260._m28[_7770].xy + (float2(float(spvSMod(_12702, 3)), float(_12702 / 3)) * _260._m24.xy);
                        float2 _8294 = _7899 + (float2(0.5 + (0.5 * _7874.x), 0.5 - (0.5 * _7874.y)) * _260._m24.xy);
                        float2 _8307 = _260._m22.xy * 0.5;
                        float4 _8320 = float4(_7899 + _8307, (_7899 + _260._m24.xy) - _8307);
                        float _12718;
                        do
                        {
                            int _8337 = int(_260._m25.z);
                            if (_8337 > 0)
                            {
                                float2 _8371 = _260._m22.xy * _260._m25.w;
                                float _8373 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8381 = 1.0 / float(_8337);
                                float _12716;
                                float _12717;
                                float2 _12719;
                                _12719 = float2(cos(_8373), sin(_8373));
                                _12717 = 0.0;
                                _12716 = 0.0;
                                for (int _12715 = 0; _12715 < _8337; )
                                {
                                    float _8392 = (float(_12715) + 0.5) * _8381;
                                    float2 _8396 = _12719 * sqrt(_8392);
                                    float _8399 = 1.0 - (0.5 * _8392);
                                    _12719 = float2((_12719.x * (-0.7373688220977783203125)) - (_12719.y * 0.675490319728851318359375), (_12719.x * 0.675490319728851318359375) + (_12719.y * (-0.7373688220977783203125)));
                                    _12717 += _8399;
                                    _12716 += (_8399 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8294 + (_8396 * _8371), _8320.xy, _8320.zw), _7881).xy, _7881));
                                    _12715++;
                                    continue;
                                }
                                _12718 = _12716 / _12717;
                                break;
                            }
                            float _12714;
                            do
                            {
                                int _8485 = int(_260._m22.z);
                                if (_8485 <= 0)
                                {
                                    _12714 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8294, _8320.xy, _8320.zw), _7881).xy, _7881);
                                    break;
                                }
                                float2 _8508 = (_8294 / _260._m22.xy) + float2(0.5);
                                float2 _8509 = floor(_8508);
                                float2 _8514 = _8508 - _8509;
                                float2 _8517 = _8509 - float2(0.5);
                                bool _8521 = _8485 == 1;
                                if (_8521)
                                {
                                    float2 _8524 = _8514 * 2.0;
                                    _8469[0] = float2(3.0) - _8524;
                                    _8469[1] = float2(1.0) + _8524;
                                    _8470[0] = ((float2(2.0) - _8514) / _8469[0]) - float2(1.0);
                                    _8470[1] = (_8514 / _8469[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8551 = _8514 * 3.0;
                                    _8469[0] = float2(4.0) - _8551;
                                    _8469[1] = float2(7.0);
                                    _8469[2] = float2(1.0) + _8551;
                                    _8470[0] = ((float2(3.0) - (_8514 * 2.0)) / _8469[0]) - float2(2.0);
                                    _8470[1] = (float2(3.0) + _8514) / _8469[1];
                                    _8470[2] = (_8514 / _8469[2]) + float2(2.0);
                                }
                                int _12910 = _8521 ? 2 : 3;
                                int _12704;
                                float _12707;
                                _12707 = 0.0;
                                _12704 = 0;
                                float _12713;
                                for (; _12704 < _12910; _12707 = _12713, _12704++)
                                {
                                    _12713 = _12707;
                                    for (int _12710 = 0; _12710 < _12910; )
                                    {
                                        _12713 += ((_8469[_12710].x * _8469[_12704].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8517 + float2(_8470[_12710].x, _8470[_12704].y)), _8320.xy, _8320.zw), _7881).xy, _7881));
                                        _12710++;
                                        continue;
                                    }
                                }
                                _12714 = _12707 * (_8521 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12718 = _12714;
                            break;
                        } while(false);
                        _12736 = _12718;
                        break;
                    } while(false);
                    _12802 = _7626 * _12736;
                }
                else
                {
                    _12802 = _7626;
                }
                float _3704 = dot(_12296, _7595);
                _3733 = _12650 + (((_12277 * fast::max(_3704, 0.0)) * _12802) + (_12802 * ((powr(fast::max(dot(_12296, fast::normalize(_7595 + _3475)), 0.0), _2075._m1.w) * _2075._m1.z) * step(0.0, _3704))));
            }
            _12649 = _12650;
        }
        else
        {
            _12649 = _3652;
        }
        _12648 = _12649;
    }
    else
    {
        float4 _12121;
        if (_3152)
        {
            float4 _12105;
            if (_11257.x > 0.0)
            {
                _12105 = _3567.sample(_1725, _11276, gradient2d(_11295.xy, _11295.zw)) * _11257.x;
            }
            else
            {
                _12105 = float4(0.0);
            }
            float4 _12119;
            if (_11257.y > 0.0)
            {
                _12119 = _12105 + (_3567.sample(_1725, _11320, gradient2d(_11340.xy, _11340.zw)) * _11257.y);
            }
            else
            {
                _12119 = _12105;
            }
            float4 _12120;
            if (_11257.z > 0.0)
            {
                _12120 = _12119 + (_3567.sample(_1725, _11367, gradient2d(_11389.xy, _11389.zw)) * _11257.z);
            }
            else
            {
                _12120 = _12119;
            }
            _12121 = _12120;
        }
        else
        {
            _12121 = _3567.sample(_1725, _3148);
        }
        float _3756 = fast::clamp(_2075._m4.x * _12121.z, 0.0, 1.0);
        float _3764 = fast::clamp(_2075._m4.y * _12121.y, 0.04500000178813934326171875, 1.0);
        float _12268;
        float _12286;
        if (_12138 > 0.0)
        {
            _12286 = mix(_3756, _12211.y, _12138);
            _12268 = mix(_3764, fast::max(_12211.x, 0.04500000178813934326171875), _12138);
        }
        else
        {
            _12286 = _3756;
            _12268 = _3764;
        }
        float _3783 = _12268 * _12268;
        float3 _3788 = _12277 * (1.0 - _12286);
        float3 _3794 = mix(float3(0.039999999105930328369140625), _12277, float3(_12286));
        bool _3798 = _11409 > 0.0;
        float3 _12341;
        if (_3798)
        {
            float3 _3803 = dfdx(in.m_2767);
            float3 _3805 = dfdy(in.m_2767);
            float3 _3806 = cross(_3803, _3805);
            float3 _12342;
            if (dot(_3806, _3806) > 9.9999996826552253889678874634872e-21)
            {
                _12342 = fast::normalize((fast::normalize(_3806) * ((dot(_3806, _3475) < 0.0) ? (-1.0) : 1.0)) + (_12296 - _3239));
            }
            else
            {
                _12342 = _12296;
            }
            _12341 = _12342;
        }
        else
        {
            _12341 = _12296;
        }
        float _3832 = fast::max(dot(_12341, _3475), 9.9999997473787516355514526367188e-05);
        float _3841 = dot(_12341, _3468);
        float _3842 = fast::clamp(_3841, 0.0, 1.0);
        float _3847 = fast::clamp(dot(_12341, _3480), 0.0, 1.0);
        float _3852 = fast::clamp(dot(_3475, _3480), 0.0, 1.0);
        float _12345;
        float _12346;
        if (_3798)
        {
            _12346 = fast::max(_3832, 0.5);
            _12345 = fast::max(_3852, 0.5);
        }
        else
        {
            _12346 = _3832;
            _12345 = _3852;
        }
        float3 _8714 = float3(1.0) - _3794;
        float3 _8717 = _3794 + (_8714 * powr(1.0 - _12345, 5.0));
        float _8724 = _3783 * _3783;
        float _8729 = _8724 - 1.0;
        float _8731 = ((_3847 * _3847) * _8729) + 1.0;
        float _8751 = 1.0 - _8724;
        float _8755 = sqrt(((_12346 * _12346) * _8751) + _8724);
        float3 _3898 = (((((float3(1.0) - _8717) * _3788) * fast::clamp(dot(_12296, _3468), 0.0, 1.0)) + (((_8717 * ((_8724 / ((3.1415927410125732421875 * _8731) * _8731)) * (0.5 / fast::max((_3842 * _8755) + (_12346 * sqrt(((_3842 * _3842) * _8751) + _8724)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3842)) * _3530) * _12357;
        float3 _12474;
        if (_3798)
        {
            _12474 = _3898 + (((((_3788 * _3530) * _12357) * _11409) * fast::clamp(-_3841, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3475, _3468), 0.0, 1.0), 3.0))));
        }
        else
        {
            _12474 = _3898;
        }
        float3 _12396;
        float2 _12420;
        float3 _12432;
        if (_260._m29.x > 0.5)
        {
            float4 _8788 = _1829.sample(_1831, (((float2(_12346, _12268) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8847 = (_260._m29.z * _12296.x) - (_260._m29.w * _12296.z);
            float _8860 = (_260._m29.w * _12296.x) + (_260._m29.z * _12296.z);
            float _8878 = 1.09254801273345947265625 * _8847;
            spvUnsafeArray<float, 9> _10805 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12296.y, 0.48860299587249755859375 * _8860, 0.48860299587249755859375 * _8847, _8878 * _12296.y, (1.09254801273345947265625 * _12296.y) * _8860, 0.3153919875621795654296875 * (((3.0 * _8860) * _8860) - 1.0), _8878 * _8860, 0.546274006366729736328125 * ((_8847 * _8847) - (_12296.y * _12296.y)) });
            spvUnsafeArray<float, 9> _8792 = _10805;
            float3 _12378;
            _12378 = float3(0.0);
            for (int _12377 = 0; _12377 < 9; )
            {
                _12378 += (_1723.read(uint2((int2(496, 256) + int2(_12377, 0))), 0).xyz * _8792[_12377]);
                _12377++;
                continue;
            }
            float3 _3950 = reflect(-_3475, _12341);
            float _8973 = _3950.x;
            float _8978 = _3950.z;
            float2 _9010 = float2((precise::atan2((_260._m29.z * _8973) - (_260._m29.w * _8978), -((_260._m29.w * _8973) + (_260._m29.z * _8978))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3950.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8942 = _12268 * 5.0;
            int _8945 = min(int(_8942), 4);
            float2 _9031 = (_9010 * float2(_1785[_8945].zw)) - float2(0.5);
            float2 _9033 = floor(_9031);
            float2 _9036 = _9031 - _9033;
            int _9039 = int(_9033.x);
            int _9042 = int(_9033.y);
            int _12381;
            if (_9039 < 0)
            {
                _12381 = _9039 + _1785[_8945].z;
            }
            else
            {
                _12381 = _9039;
            }
            int _12382;
            if (_12381 >= _1785[_8945].z)
            {
                _12382 = _12381 - _1785[_8945].z;
            }
            else
            {
                _12382 = _12381;
            }
            int _9062 = _12382 + 1;
            int _12911 = (_9062 == _1785[_8945].z) ? 0 : _9062;
            int _9077 = min((_9042 + 1), (_1785[_8945].w - 1));
            int _9079 = max(_9042, 0);
            float3 _9132 = float3(_9036.x);
            int _8952 = _8945 + 1;
            float2 _9164 = (_9010 * float2(_1785[_8952].zw)) - float2(0.5);
            float2 _9166 = floor(_9164);
            float2 _9169 = _9164 - _9166;
            int _9172 = int(_9166.x);
            int _9175 = int(_9166.y);
            int _12388;
            if (_9172 < 0)
            {
                _12388 = _9172 + _1785[_8952].z;
            }
            else
            {
                _12388 = _9172;
            }
            int _12389;
            if (_12388 >= _1785[_8952].z)
            {
                _12389 = _12388 - _1785[_8952].z;
            }
            else
            {
                _12389 = _12388;
            }
            int _9195 = _12389 + 1;
            int _12912 = (_9195 == _1785[_8952].z) ? 0 : _9195;
            int _9210 = min((_9175 + 1), (_1785[_8952].w - 1));
            int _9212 = max(_9175, 0);
            float3 _9265 = float3(_9169.x);
            float3 _8967 = mix(mix(mix(_1723.read(uint2((_1785[_8945].xy + int2(_12382, _9079))), 0).xyz, _1723.read(uint2((_1785[_8945].xy + int2(_12911, _9079))), 0).xyz, _9132), mix(_1723.read(uint2((_1785[_8945].xy + int2(_12382, _9077))), 0).xyz, _1723.read(uint2((_1785[_8945].xy + int2(_12911, _9077))), 0).xyz, _9132), float3(_9036.y)), mix(mix(_1723.read(uint2((_1785[_8952].xy + int2(_12389, _9212))), 0).xyz, _1723.read(uint2((_1785[_8952].xy + int2(_12912, _9212))), 0).xyz, _9265), mix(_1723.read(uint2((_1785[_8952].xy + int2(_12389, _9210))), 0).xyz, _1723.read(uint2((_1785[_8952].xy + int2(_12912, _9210))), 0).xyz, _9265), float3(_9169.y)), float3(_8942 - float(_8945))) * _260._m29.y;
            _12432 = fast::max(_12378, float3(0.0)) * _260._m29.y;
            _12420 = _8788.xy;
            _12396 = _8967;
        }
        else
        {
            float4 _9283 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _12268) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _9285 = _9283.x;
            float3 _9320 = mix(_260._m9.xyz, _260._m8.xyz, float3((_12296.y * 0.5) + 0.5)) * _260._m8.w;
            _12432 = _9320;
            _12420 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_9285 * _9285, exp2((-9.27999973297119140625) * _12346)) * _9285) + _9283.y)) + _9283.zw;
            _12396 = mix(mix(_260._m9.xyz, _260._m8.xyz, float3((reflect(-_3475, _12341).y * 0.5) + 0.5)) * _260._m8.w, _9320, float3(_12268));
        }
        bool _3982;
        if (_3534)
        {
            _3982 = _260._m33.z > 0.5;
        }
        else
        {
            _3982 = _3534;
        }
        float3 _12441;
        if (_3982)
        {
            float3 _12417;
            do
            {
                float _9399 = ((_260._m32.x * (1.0 - smoothstep(_260._m33.x * 0.5, _260._m33.x, abs(dot(_260._m31.xyz, in.m_2767) - _260._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3486, _260._m31.xyz))) * (1.0 - smoothstep(_260._m32.y * 0.5, _260._m32.y, _12268));
                if (_9399 <= 0.0)
                {
                    _12417 = _12396;
                    break;
                }
                float4 _9424 = _260._m30 * float4(in.m_2767 + ((_12296 - (_260._m31.xyz * dot(_12296, _260._m31.xyz))) * _260._m32.w), 1.0);
                float2 _9437 = ((float2(_9424.x, -_9424.y) / float2(_9424.w)) * 0.5) + float2(0.5);
                float _9441 = _260._m32.z * _12268;
                float3 _12415;
                float _12416;
                _12416 = 0.0;
                _12415 = float3(0.0);
                for (int _12414 = 0; _12414 < 12; )
                {
                    float _9448 = float(_12414);
                    float _9456 = _9448 * 2.3999631404876708984375;
                    float2 _9468 = _9437 + (float2(cos(_9456) * _260._m33.y, sin(_9456)) * (sqrt((_9448 + 0.5) * 0.083333335816860198974609375) * _9441));
                    float2 _9473 = fast::min(_9468, float2(1.0) - _9468);
                    float _9479 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9473.x, _9473.y));
                    float4 _9487 = _3081.sample(_1725, fast::clamp(_9468, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9489 = _9487.xyz;
                    _12416 += (_9487.w * _9479);
                    _12415 += ((_9489 / (float3(1.0) - fast::min(_9489, float3(0.99500000476837158203125)))) * _9479);
                    _12414++;
                    continue;
                }
                _12417 = mix(_12396, (_12415 * float3(0.083333335816860198974609375)) + (_12396 * (1.0 - (_12416 * 0.083333335816860198974609375))), float3(_9399));
                break;
            } while(false);
            _12441 = _12417;
        }
        else
        {
            _12441 = _12396;
        }
        float3 _4002 = (_3794 * _12420.x) + float3(_12420.y);
        float3 _4018 = _12474 + (((((float3(1.0) - _4002) * _3788) * _12432) + (_4002 * _12441)) * _12460);
        float3 _12651;
        if (_260._m13.w > 0.5)
        {
            float2 _9553 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _9581 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2767) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _9553.y) * _260._m13.x) + _9553.x);
            uint _9583 = _9581 >> uint(2);
            uint _9585 = _9581 & 3u;
            uint _9589 = _2896._m0[_9583][_9585] & 65535u;
            uint _9591 = _2896._m0[_9583][_9585] >> uint(16);
            float3 _12596;
            _12596 = _4018;
            float3 _4118;
            spvUnsafeArray<float2, 3> _10155;
            spvUnsafeArray<float2, 3> _10156;
            spvUnsafeArray<float2, 3> _10518;
            spvUnsafeArray<float2, 3> _10519;
            for (uint _12477 = _9589; _12477 < (_9589 + _9591); _12596 = _4118, _12477++)
            {
                uint _9597 = _12477 / 3u;
                uint _9610 = (_2917._m0[_9597 >> uint(2)][_9597 & 3u] >> ((_12477 - (_9597 * 3u)) * 10u)) & 1023u;
                float3 _9627 = _2760._m0[_9610].xyz - in.m_2767;
                float _9630 = dot(_9627, _9627);
                float _9634 = _9630 * _2760._m0[_9610].w;
                float _9639 = fast::clamp(1.0 - (_9634 * _9634), 0.0, 1.0);
                float3 _9644 = _9627 * rsqrt(fast::max(_9630, 9.9999999392252902907785028219223e-09));
                float _9662 = fast::clamp((dot(-_9644, _2802._m0[_9610].xyz) * _2794._m0[_9610].w) + _2802._m0[_9610].w, 0.0, 1.0);
                float3 _9675 = _2794._m0[_9610].xyz * ((((_9639 * _9639) * _9662) * _9662) / fast::max(_9630, 9.9999997473787516355514526367188e-05));
                float3 _12594;
                if (_3491)
                {
                    float _12514;
                    do
                    {
                        uint _9713 = uint(_260._m21.z);
                        if (_9610 < _9713)
                        {
                            float _9735 = _260._m26[_9610].z * fast::max((_260._m15[_9610] * float4(in.m_2767, 1.0)).w, 0.0);
                            float4 _9759 = _260._m15[_9610] * float4((in.m_2767 + (_3486 * (_9735 * _260._m25.x))) + (_9644 * (_9735 * _260._m25.y)), 1.0);
                            float _9761 = _9759.w;
                            if (_9761 <= 0.0)
                            {
                                _12514 = 1.0;
                                break;
                            }
                            float3 _9770 = _9759.xyz / float3(_9761);
                            float _9772 = _9770.x;
                            bool _9773 = _9772 < 0.0;
                            bool _9780;
                            if (!_9773)
                            {
                                _9780 = _9772 > 1.0;
                            }
                            else
                            {
                                _9780 = _9773;
                            }
                            bool _9787;
                            if (!_9780)
                            {
                                _9787 = _9770.y < 0.0;
                            }
                            else
                            {
                                _9787 = _9780;
                            }
                            bool _9794;
                            if (!_9787)
                            {
                                _9794 = _9770.y > 1.0;
                            }
                            else
                            {
                                _9794 = _9787;
                            }
                            bool _9801;
                            if (!_9794)
                            {
                                _9801 = _9770.z > 1.0;
                            }
                            else
                            {
                                _9801 = _9794;
                            }
                            if (_9801)
                            {
                                _12514 = 1.0;
                                break;
                            }
                            float _9807 = _9770.z;
                            float2 _9980 = _260._m26[_9610].xy + (_9770.xy * _260._m23.zw);
                            float2 _9993 = _260._m22.xy * 0.5;
                            float4 _10006 = float4(_260._m26[_9610].xy + _9993, (_260._m26[_9610].xy + _260._m23.zw) - _9993);
                            float _12512;
                            do
                            {
                                int _10023 = int(_260._m25.z);
                                if (_10023 > 0)
                                {
                                    float2 _10057 = _260._m22.xy * _260._m25.w;
                                    float _10059 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10067 = 1.0 / float(_10023);
                                    float _12510;
                                    float _12511;
                                    float2 _12513;
                                    _12513 = float2(cos(_10059), sin(_10059));
                                    _12511 = 0.0;
                                    _12510 = 0.0;
                                    for (int _12509 = 0; _12509 < _10023; )
                                    {
                                        float _10078 = (float(_12509) + 0.5) * _10067;
                                        float2 _10082 = _12513 * sqrt(_10078);
                                        float _10085 = 1.0 - (0.5 * _10078);
                                        _12513 = float2((_12513.x * (-0.7373688220977783203125)) - (_12513.y * 0.675490319728851318359375), (_12513.x * 0.675490319728851318359375) + (_12513.y * (-0.7373688220977783203125)));
                                        _12511 += _10085;
                                        _12510 += (_10085 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_9980 + (_10082 * _10057), _10006.xy, _10006.zw), _9807).xy, _9807));
                                        _12509++;
                                        continue;
                                    }
                                    _12512 = _12510 / _12511;
                                    break;
                                }
                                float _12508;
                                do
                                {
                                    int _10171 = int(_260._m22.z);
                                    if (_10171 <= 0)
                                    {
                                        float2 _10181 = fast::clamp(_9980, _10006.xy, _10006.zw);
                                        _12508 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_10181, _9807).xy, _9807);
                                        break;
                                    }
                                    float2 _10194 = (_9980 / _260._m22.xy) + float2(0.5);
                                    float2 _10195 = floor(_10194);
                                    float2 _10200 = _10194 - _10195;
                                    float2 _10203 = _10195 - float2(0.5);
                                    bool _10207 = _10171 == 1;
                                    if (_10207)
                                    {
                                        float2 _10210 = _10200 * 2.0;
                                        _10155[0] = float2(3.0) - _10210;
                                        _10155[1] = float2(1.0) + _10210;
                                        _10156[0] = ((float2(2.0) - _10200) / _10155[0]) - float2(1.0);
                                        _10156[1] = (_10200 / _10155[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10237 = _10200 * 3.0;
                                        _10155[0] = float2(4.0) - _10237;
                                        _10155[1] = float2(7.0);
                                        _10155[2] = float2(1.0) + _10237;
                                        _10156[0] = ((float2(3.0) - (_10200 * 2.0)) / _10155[0]) - float2(2.0);
                                        _10156[1] = (float2(3.0) + _10200) / _10155[1];
                                        _10156[2] = (_10200 / _10155[2]) + float2(2.0);
                                    }
                                    int _12914 = _10207 ? 2 : 3;
                                    int _12498;
                                    float _12501;
                                    _12501 = 0.0;
                                    _12498 = 0;
                                    float _12507;
                                    for (; _12498 < _12914; _12501 = _12507, _12498++)
                                    {
                                        _12507 = _12501;
                                        for (int _12504 = 0; _12504 < _12914; )
                                        {
                                            _12507 += ((_10155[_12504].x * _10155[_12498].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10203 + float2(_10156[_12504].x, _10156[_12498].y)), _10006.xy, _10006.zw), _9807).xy, _9807));
                                            _12504++;
                                            continue;
                                        }
                                    }
                                    _12508 = _12501 * (_10207 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12512 = _12508;
                                break;
                            } while(false);
                            _12514 = _12512;
                            break;
                        }
                        uint _9819 = _9610 - _9713;
                        if (_9819 >= uint(_260._m21.w))
                        {
                            _12514 = 1.0;
                            break;
                        }
                        float _9840 = _260._m27[_9819].w * length(in.m_2767 - _260._m27[_9819].xyz);
                        float3 _9858 = ((in.m_2767 + (_3486 * (_9840 * _260._m25.x))) + (_9644 * (_9840 * _260._m25.y))) - _260._m27[_9819].xyz;
                        float3 _9860 = abs(_9858);
                        float _9862 = _9860.x;
                        float _9864 = _9860.y;
                        bool _9865 = _9862 >= _9864;
                        bool _9873;
                        if (_9865)
                        {
                            _9873 = _9862 >= _9860.z;
                        }
                        else
                        {
                            _9873 = _9865;
                        }
                        float _12478;
                        int _12480;
                        if (_9873)
                        {
                            _12480 = (_9858.x > 0.0) ? 0 : 1;
                            _12478 = _9862;
                        }
                        else
                        {
                            float _9885 = _9860.z;
                            bool _9886 = _9864 >= _9885;
                            int _12481;
                            if (_9886)
                            {
                                _12481 = (_9858.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12481 = (_9858.z > 0.0) ? 4 : 5;
                            }
                            _12480 = _12481;
                            _12478 = _9886 ? _9864 : _9885;
                        }
                        if (_12478 <= 0.0)
                        {
                            _12514 = 1.0;
                            break;
                        }
                        float2 _9923 = float2(dot(_9858, _1181[_12480]), dot(_9858, _1190[_12480])) / float2(_12478 * _260._m24.z);
                        float _9930 = _260._m28[_9819].z + (_260._m28[_9819].w / _12478);
                        if (_9930 > 1.0)
                        {
                            _12514 = 1.0;
                            break;
                        }
                        float2 _9948 = _260._m28[_9819].xy + (float2(float(spvSMod(_12480, 3)), float(_12480 / 3)) * _260._m24.xy);
                        float2 _10343 = _9948 + (float2(0.5 + (0.5 * _9923.x), 0.5 - (0.5 * _9923.y)) * _260._m24.xy);
                        float2 _10356 = _260._m22.xy * 0.5;
                        float4 _10369 = float4(_9948 + _10356, (_9948 + _260._m24.xy) - _10356);
                        float _12496;
                        do
                        {
                            int _10386 = int(_260._m25.z);
                            if (_10386 > 0)
                            {
                                float2 _10420 = _260._m22.xy * _260._m25.w;
                                float _10422 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10430 = 1.0 / float(_10386);
                                float _12494;
                                float _12495;
                                float2 _12497;
                                _12497 = float2(cos(_10422), sin(_10422));
                                _12495 = 0.0;
                                _12494 = 0.0;
                                for (int _12493 = 0; _12493 < _10386; )
                                {
                                    float _10441 = (float(_12493) + 0.5) * _10430;
                                    float2 _10445 = _12497 * sqrt(_10441);
                                    float _10448 = 1.0 - (0.5 * _10441);
                                    _12497 = float2((_12497.x * (-0.7373688220977783203125)) - (_12497.y * 0.675490319728851318359375), (_12497.x * 0.675490319728851318359375) + (_12497.y * (-0.7373688220977783203125)));
                                    _12495 += _10448;
                                    _12494 += (_10448 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10343 + (_10445 * _10420), _10369.xy, _10369.zw), _9930).xy, _9930));
                                    _12493++;
                                    continue;
                                }
                                _12496 = _12494 / _12495;
                                break;
                            }
                            float _12492;
                            do
                            {
                                int _10534 = int(_260._m22.z);
                                if (_10534 <= 0)
                                {
                                    _12492 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10343, _10369.xy, _10369.zw), _9930).xy, _9930);
                                    break;
                                }
                                float2 _10557 = (_10343 / _260._m22.xy) + float2(0.5);
                                float2 _10558 = floor(_10557);
                                float2 _10563 = _10557 - _10558;
                                float2 _10566 = _10558 - float2(0.5);
                                bool _10570 = _10534 == 1;
                                if (_10570)
                                {
                                    float2 _10573 = _10563 * 2.0;
                                    _10518[0] = float2(3.0) - _10573;
                                    _10518[1] = float2(1.0) + _10573;
                                    _10519[0] = ((float2(2.0) - _10563) / _10518[0]) - float2(1.0);
                                    _10519[1] = (_10563 / _10518[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10600 = _10563 * 3.0;
                                    _10518[0] = float2(4.0) - _10600;
                                    _10518[1] = float2(7.0);
                                    _10518[2] = float2(1.0) + _10600;
                                    _10519[0] = ((float2(3.0) - (_10563 * 2.0)) / _10518[0]) - float2(2.0);
                                    _10519[1] = (float2(3.0) + _10563) / _10518[1];
                                    _10519[2] = (_10563 / _10518[2]) + float2(2.0);
                                }
                                int _12917 = _10570 ? 2 : 3;
                                int _12482;
                                float _12485;
                                _12485 = 0.0;
                                _12482 = 0;
                                float _12491;
                                for (; _12482 < _12917; _12485 = _12491, _12482++)
                                {
                                    _12491 = _12485;
                                    for (int _12488 = 0; _12488 < _12917; )
                                    {
                                        _12491 += ((_10518[_12488].x * _10518[_12482].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10566 + float2(_10519[_12488].x, _10519[_12482].y)), _10369.xy, _10369.zw), _9930).xy, _9930));
                                        _12488++;
                                        continue;
                                    }
                                }
                                _12492 = _12485 * (_10570 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12496 = _12492;
                            break;
                        } while(false);
                        _12514 = _12496;
                        break;
                    } while(false);
                    _12594 = _9675 * _12514;
                }
                else
                {
                    _12594 = _9675;
                }
                float3 _4070 = fast::normalize(_9644 + _3475);
                float _4075 = fast::clamp(dot(_12296, _9644), 0.0, 1.0);
                float _4080 = fast::clamp(dot(_12296, _4070), 0.0, 1.0);
                float3 _10705 = _3794 + (_8714 * powr(1.0 - fast::clamp(dot(_3475, _4070), 0.0, 1.0), 5.0));
                float _10719 = ((_4080 * _4080) * _8729) + 1.0;
                _4118 = _12596 + (((((float3(1.0) - _10705) * _3788) + ((_10705 * ((_8724 / ((3.1415927410125732421875 * _10719) * _10719)) * (0.5 / fast::max((_4075 * _8755) + (_12346 * sqrt(((_4075 * _4075) * _8751) + _8724)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4075) * _12594);
            }
            _12651 = _12596;
        }
        else
        {
            _12651 = _4018;
        }
        _12648 = _12651;
    }
    float4 _4135 = _4130.sample(_1725, _3148);
    float _4153 = -length(_3474);
    float _12697;
    if (_260._m9.w != 0.0)
    {
        float _4177 = _260._m9.w * (in.m_2767 - _260._m6.xyz).y;
        float _12694;
        if (abs(_4177) < 9.9999997473787516355514526367188e-05)
        {
            _12694 = 1.0 - (0.5 * _4177);
        }
        else
        {
            _12694 = (1.0 - exp(fast::min(-_4177, 60.0))) / _4177;
        }
        _12697 = 1.0 - exp((_4153 * (_260._m7.w * exp(fast::min((-_260._m9.w) * (_260._m6.y - _260._m6.w), 30.0)))) * _12694);
    }
    else
    {
        _12697 = 1.0 - exp(_4153 * _260._m7.w);
    }
    float3 _4228 = mix(mix(_12648, _12277, float3(_2075._m1.y)) + ((_2075._m5.xyz * _4135.xyz) * (float3(1.0) + in.m_3488.yzw)), _260._m7.xyz, float3(_12697));
    float3 _12698;
    if (_260._m33.w > 0.5)
    {
        _12698 = _4228 / (float3(1.0) + _4228);
    }
    else
    {
        _12698 = _4228;
    }
    out.m_4240 = float4(_12698, (in.m_3167.w * _2075._m0.w) * _11219.w);
    float2 _12699;
    do
    {
        if (in.m_4250.w <= 0.0)
        {
            _12699 = float2(0.0);
            break;
        }
        _12699 = ((in.m_4250.xy / float2(in.m_4250.w)) - (in.m_4249.xy / float2(in.m_4249.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4248 = _12699;
    return out;
}


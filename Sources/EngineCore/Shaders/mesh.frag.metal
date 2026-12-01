// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 886cd93af7277821
// glsl-fnv1a64: 8ca1a5e24f97303a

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

struct _224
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

struct _1611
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

struct _2299
{
    float4 _m0[1024];
};

struct _2333
{
    float4 _m0[1024];
};

struct _2341
{
    float4 _m0[1024];
};

struct _2436
{
    uint4 _m0[1024];
};

struct _2457
{
    uint4 _m0[1024];
};

constant float3 _9321 = {};
constant float2 _9353 = {};
constant float4 _9365 = {};

constant spvUnsafeArray<float3, 4> _600 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _904 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _913 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1323 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3660 [[color(0)]];
    float2 m_3668 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2308 [[user(locn0)]];
    float3 m_1683 [[user(locn1)]];
    float2 m_2676 [[user(locn2)]];
    float4 m_2709 [[user(locn3)]];
    float3 m_1718 [[user(locn4)]];
    float4 m_2945 [[user(locn5)]];
    float4 m_3669 [[user(locn6)]];
    float4 m_3670 [[user(locn7)]];
    float4 m_1689 [[user(locn8)]];
    float3 m_1826 [[user(locn11)]];
    float3 m_1828 [[user(locn12)]];
    float3 m_1830 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1611& _1613 [[buffer(2)]], constant _2299& _2301 [[buffer(3)]], constant _2333& _2335 [[buffer(4)]], constant _2341& _2343 [[buffer(5)]], constant _2436& _2438 [[buffer(6)]], constant _2457& _2459 [[buffer(7)]], constant _224& _226 [[buffer(15)]], texture2d<float> _246 [[texture(0)]], texture2d<float> _2700 [[texture(1)]], texture2d<float> _3161 [[texture(2)]], texture2d<float> _2083 [[texture(3)]], texture2d<float> _2623 [[texture(4)]], texture2d<float> _3550 [[texture(5)]], texture2d<float> _1261 [[texture(6)]], texture2d<float> _1367 [[texture(7)]], sampler _246Smplr [[sampler(0)]], sampler _1263 [[sampler(1)]], sampler _1369 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2690 = float2(dot(_1613._m2.xy, in.m_2676) + _1613._m2.z, dot(_1613._m3.xy, in.m_2676) + _1613._m3.z);
    bool _2694 = _1613._m7.x > 0.0;
    float4 _9294;
    float3 _9308;
    float3 _9325;
    float2 _9341;
    float4 _9357;
    float2 _9379;
    float4 _9396;
    float2 _9420;
    float4 _9439;
    if (_2694)
    {
        float3 _3782 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * fast::normalize(in.m_1683));
        float3 _3788 = fast::max(abs(_3782) - float3(0.5), float3(0.0));
        float3 _3791 = _3788 * _3788;
        float3 _3803 = _3791 / float3(fast::max((_3791.x + _3791.y) + _3791.z, 9.9999999392252902907785028219223e-09));
        float3 _3806 = in.m_1718 * _1613._m7.x;
        float3 _3808 = dfdx(in.m_1718);
        float3 _3810 = _3808 * _1613._m7.x;
        float3 _3812 = dfdy(in.m_1718);
        float3 _3814 = _3812 * _1613._m7.x;
        bool _3873 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float2 _9282;
        if (_3873)
        {
            _9282 = _3806.yz;
        }
        else
        {
            _9282 = float2(_3806.z, -_3806.y);
        }
        float2 _3822 = _9282 + _1613._m7.zw;
        bool _3890 = _1613._m7.y > 1.5;
        float2 _9283;
        if (_3890)
        {
            _9283 = _3806.zx;
        }
        else
        {
            _9283 = _3806.xz;
        }
        float2 _3827 = _9283 + _1613._m7.zw;
        float2 _9284;
        if (_3873)
        {
            _9284 = _3806.yx;
        }
        else
        {
            _9284 = float2(_3806.x, -_3806.y);
        }
        float2 _3832 = _9284 + _1613._m7.zw;
        float2 _9285;
        if (_3873)
        {
            _9285 = _3810.yz;
        }
        else
        {
            _9285 = float2(_3810.z, -_3810.y);
        }
        float2 _9286;
        if (_3873)
        {
            _9286 = _3814.yz;
        }
        else
        {
            _9286 = float2(_3814.z, -_3814.y);
        }
        float4 _3843 = float4(_9285, _9286);
        float2 _9287;
        if (_3890)
        {
            _9287 = _3810.zx;
        }
        else
        {
            _9287 = _3810.xz;
        }
        float2 _9288;
        if (_3890)
        {
            _9288 = _3814.zx;
        }
        else
        {
            _9288 = _3814.xz;
        }
        float4 _3854 = float4(_9287, _9288);
        float2 _9289;
        if (_3873)
        {
            _9289 = _3810.yx;
        }
        else
        {
            _9289 = float2(_3810.x, -_3810.y);
        }
        float2 _9290;
        if (_3873)
        {
            _9290 = _3814.yx;
        }
        else
        {
            _9290 = float2(_3814.x, -_3814.y);
        }
        float4 _3865 = float4(_9289, _9290);
        float _4029 = _3803.x;
        float4 _9291;
        if (_4029 > 0.0)
        {
            _9291 = _2700.sample(_1263, _3822, gradient2d(_3843.xy, _3843.zw)) * _4029;
        }
        else
        {
            _9291 = float4(0.0);
        }
        float _4048 = _3803.y;
        float4 _9292;
        if (_4048 > 0.0)
        {
            _9292 = _9291 + (_2700.sample(_1263, _3827, gradient2d(_3854.xy, _3854.zw)) * _4048);
        }
        else
        {
            _9292 = _9291;
        }
        float _4067 = _3803.z;
        float4 _9293;
        if (_4067 > 0.0)
        {
            _9293 = _9292 + (_2700.sample(_1263, _3832, gradient2d(_3865.xy, _3865.zw)) * _4067);
        }
        else
        {
            _9293 = _9292;
        }
        _9439 = _3865;
        _9420 = _3832;
        _9396 = _3854;
        _9379 = _3827;
        _9357 = _3843;
        _9341 = _3822;
        _9325 = _3803;
        _9308 = _3782;
        _9294 = _9293;
    }
    else
    {
        _9439 = _9365;
        _9420 = _9353;
        _9396 = _9365;
        _9379 = _9353;
        _9357 = _9365;
        _9341 = _9353;
        _9325 = _9321;
        _9308 = _9321;
        _9294 = _2700.sample(_1263, _2690);
    }
    float3 _2718 = (in.m_2709.xyz * _1613._m0.xyz) * _9294.xyz;
    float3 _9297;
    if (_1613._m1.x > 0.5)
    {
        float2 _2739 = floor(in.m_2308.xz * float2(0.5));
        _9297 = _2718 * ((mod(abs(_2739.x + _2739.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _9297 = _2718;
    }
    float3 _9551;
    float _9910;
    float2 _9961;
    if (_1613._m3.w > 0.5)
    {
        float3 _4144;
        float2 _4151;
        float _9295;
        do
        {
            float3 _4115 = float4(_1613._m2.w, _1613._m3.w, 0.0, 0.0).xyy;
            float3 _4118 = floor(_4115 * float3(1.52587890625e-05));
            float3 _4123 = _4115 - (_4118 * 65536.0);
            float3 _4126 = floor(_4123 * float3(0.00390625));
            float3 _4134 = _4123 - (_4126 * 256.0);
            _4144 = (float3(_4134.x, _4126.x, _4118.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4151 = float2(_4134.y, _4126.y) * float2(0.0039215688593685626983642578125);
            float _4154 = _4118.y - 128.0;
            float _4160 = floor(_4154 * 0.03125) * 0.3333333432674407958984375;
            float3 _4166 = fast::normalize(in.m_1683);
            float _4170 = dot(_4166, in.m_1689.xyz);
            float _4182 = (_4170 / fast::max(length(in.m_1689.xyz - (_4166 * _4170)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4182) < (-2.0))
            {
                _9295 = 0.0;
                break;
            }
            float3 _4190 = in.m_1718 * (4.0 * exp2(mod(_4154, 32.0) * 0.3333333432674407958984375));
            float3 _4234 = floor(_4190);
            float3 _4237 = _4190 - _4234;
            float3 _4245 = (_4237 * _4237) * (float3(3.0) - (_4237 * 2.0));
            uint3 _4312 = uint3(int3(_4234));
            uint _4325 = (((_4312.x * 1597334677u) ^ (_4312.y * 3812015801u)) ^ (_4312.z * 2798796415u)) * 1597334677u;
            uint3 _4340 = uint3(int3(_4234 + float3(1.0, 0.0, 0.0)));
            uint _4353 = (((_4340.x * 1597334677u) ^ (_4340.y * 3812015801u)) ^ (_4340.z * 2798796415u)) * 1597334677u;
            float _4254 = _4245.x;
            uint3 _4368 = uint3(int3(_4234 + float3(0.0, 1.0, 0.0)));
            uint _4381 = (((_4368.x * 1597334677u) ^ (_4368.y * 3812015801u)) ^ (_4368.z * 2798796415u)) * 1597334677u;
            uint3 _4396 = uint3(int3(_4234 + float3(1.0, 1.0, 0.0)));
            uint _4409 = (((_4396.x * 1597334677u) ^ (_4396.y * 3812015801u)) ^ (_4396.z * 2798796415u)) * 1597334677u;
            float _4270 = _4245.y;
            uint3 _4424 = uint3(int3(_4234 + float3(0.0, 0.0, 1.0)));
            uint _4437 = (((_4424.x * 1597334677u) ^ (_4424.y * 3812015801u)) ^ (_4424.z * 2798796415u)) * 1597334677u;
            uint3 _4452 = uint3(int3(_4234 + float3(1.0, 0.0, 1.0)));
            uint _4465 = (((_4452.x * 1597334677u) ^ (_4452.y * 3812015801u)) ^ (_4452.z * 2798796415u)) * 1597334677u;
            uint3 _4480 = uint3(int3(_4234 + float3(0.0, 1.0, 1.0)));
            uint _4493 = (((_4480.x * 1597334677u) ^ (_4480.y * 3812015801u)) ^ (_4480.z * 2798796415u)) * 1597334677u;
            uint3 _4508 = uint3(int3(_4234 + float3(1.0)));
            uint _4521 = (((_4508.x * 1597334677u) ^ (_4508.y * 3812015801u)) ^ (_4508.z * 2798796415u)) * 1597334677u;
            float3 _4196 = (_4190 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4547 = floor(_4196);
            float3 _4550 = _4196 - _4547;
            float3 _4558 = (_4550 * _4550) * (float3(3.0) - (_4550 * 2.0));
            uint3 _4625 = uint3(int3(_4547));
            uint _4638 = (((_4625.x * 1597334677u) ^ (_4625.y * 3812015801u)) ^ (_4625.z * 2798796415u)) * 1597334677u;
            uint3 _4653 = uint3(int3(_4547 + float3(1.0, 0.0, 0.0)));
            uint _4666 = (((_4653.x * 1597334677u) ^ (_4653.y * 3812015801u)) ^ (_4653.z * 2798796415u)) * 1597334677u;
            float _4567 = _4558.x;
            uint3 _4681 = uint3(int3(_4547 + float3(0.0, 1.0, 0.0)));
            uint _4694 = (((_4681.x * 1597334677u) ^ (_4681.y * 3812015801u)) ^ (_4681.z * 2798796415u)) * 1597334677u;
            uint3 _4709 = uint3(int3(_4547 + float3(1.0, 1.0, 0.0)));
            uint _4722 = (((_4709.x * 1597334677u) ^ (_4709.y * 3812015801u)) ^ (_4709.z * 2798796415u)) * 1597334677u;
            float _4583 = _4558.y;
            uint3 _4737 = uint3(int3(_4547 + float3(0.0, 0.0, 1.0)));
            uint _4750 = (((_4737.x * 1597334677u) ^ (_4737.y * 3812015801u)) ^ (_4737.z * 2798796415u)) * 1597334677u;
            uint3 _4765 = uint3(int3(_4547 + float3(1.0, 0.0, 1.0)));
            uint _4778 = (((_4765.x * 1597334677u) ^ (_4765.y * 3812015801u)) ^ (_4765.z * 2798796415u)) * 1597334677u;
            uint3 _4793 = uint3(int3(_4547 + float3(0.0, 1.0, 1.0)));
            uint _4806 = (((_4793.x * 1597334677u) ^ (_4793.y * 3812015801u)) ^ (_4793.z * 2798796415u)) * 1597334677u;
            uint3 _4821 = uint3(int3(_4547 + float3(1.0)));
            uint _4834 = (((_4821.x * 1597334677u) ^ (_4821.y * 3812015801u)) ^ (_4821.z * 2798796415u)) * 1597334677u;
            float _4201 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4160);
            float _4205 = ((mix(mix(mix(float((_4325 ^ (_4325 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4353 ^ (_4353 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4254), mix(float((_4381 ^ (_4381 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4409 ^ (_4409 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4254), _4270), mix(mix(float((_4437 ^ (_4437 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4465 ^ (_4465 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4254), mix(float((_4493 ^ (_4493 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4521 ^ (_4521 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4254), _4270), _4245.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_4638 ^ (_4638 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4666 ^ (_4666 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4567), mix(float((_4694 ^ (_4694 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4722 ^ (_4722 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4567), _4583), mix(mix(float((_4750 ^ (_4750 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4778 ^ (_4778 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4567), mix(float((_4806 ^ (_4806 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4834 ^ (_4834 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4567), _4583), _4558.z) * 0.3499999940395355224609375)) - 0.5;
            _9295 = smoothstep(-_4201, _4201, (_4182 + (-24.450000762939453125)) + (_4205 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4160)));
            break;
        } while(false);
        _9961 = _4151;
        _9910 = _9295;
        _9551 = mix(_9297, (in.m_2709.xyz * _4144) * mix(float3(1.0), _9294.xyz * 2.0, float3(0.5)), float3(_9295));
    }
    else
    {
        _9961 = float2(0.0);
        _9910 = 0.0;
        _9551 = _9297;
    }
    float3 _2781 = fast::normalize(in.m_1683);
    bool _2784 = _1613._m6.y > 0.5;
    float3 _9460;
    if (_2784 && _2694)
    {
        bool _4881 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float3 _4884 = sign(_9308 + float3(9.9999999747524270787835121154785e-07));
        float3 _9412;
        if (_9325.x > 0.0)
        {
            bool3 _4890 = bool3(_4881);
            float3 _4891 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _4890);
            float3 _4894 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _4890);
            float3 _4899 = float3(_4884.x, 0.0, 0.0);
            float4 _5012 = _2083.sample(_1263, _9341, gradient2d(_9357.xy, _9357.zw));
            float3 _9368;
            if (_1613._m6.z > 0.5)
            {
                float2 _9367;
                if (_1613._m6.z > 1.5)
                {
                    _9367 = _5012.xw;
                }
                else
                {
                    _9367 = _5012.xy;
                }
                float2 _5074 = (_9367 * 2.0) - float2(1.0);
                _9368 = float3(_5074, sqrt(fast::clamp(1.0 - dot(_5074, _5074), 0.0, 1.0)));
            }
            else
            {
                _9368 = (_5012.xyz * 2.0) - float3(1.0);
            }
            float2 _5096 = _9368.xy * _1613._m4.z;
            float3 _9050 = _9368;
            _9050.x = _5096.x;
            _9050.y = _5096.y;
            float3 _5024 = float3(dot(_9308, _4891), dot(_9308, _4894), dot(_9308, _4899)) + float3(0.0, 0.0, 1.0);
            float3 _5026 = _9050 * float3(-1.0, -1.0, 1.0);
            float3 _5037 = ((_5024 * dot(_5024, _5026)) / float3(_5024.z)) - _5026;
            _9412 = (((_4891 * _5037.x) + (_4894 * _5037.y)) + (_4899 * _5037.z)) * _9325.x;
        }
        else
        {
            _9412 = float3(0.0);
        }
        float3 _9455;
        if (_9325.y > 0.0)
        {
            bool3 _4915 = bool3(_1613._m7.y > 1.5);
            float3 _4916 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _4915);
            float3 _4920 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _4915);
            float3 _4925 = float3(0.0, _4884.y, 0.0);
            float4 _5117 = _2083.sample(_1263, _9379, gradient2d(_9396.xy, _9396.zw));
            float3 _9406;
            if (_1613._m6.z > 0.5)
            {
                float2 _9405;
                if (_1613._m6.z > 1.5)
                {
                    _9405 = _5117.xw;
                }
                else
                {
                    _9405 = _5117.xy;
                }
                float2 _5179 = (_9405 * 2.0) - float2(1.0);
                _9406 = float3(_5179, sqrt(fast::clamp(1.0 - dot(_5179, _5179), 0.0, 1.0)));
            }
            else
            {
                _9406 = (_5117.xyz * 2.0) - float3(1.0);
            }
            float2 _5201 = _9406.xy * _1613._m4.z;
            float3 _9061 = _9406;
            _9061.x = _5201.x;
            _9061.y = _5201.y;
            float3 _5129 = float3(dot(_9308, _4916), dot(_9308, _4920), dot(_9308, _4925)) + float3(0.0, 0.0, 1.0);
            float3 _5131 = _9061 * float3(-1.0, -1.0, 1.0);
            float3 _5142 = ((_5129 * dot(_5129, _5131)) / float3(_5129.z)) - _5131;
            _9455 = _9412 + ((((_4916 * _5142.x) + (_4920 * _5142.y)) + (_4925 * _5142.z)) * _9325.y);
        }
        else
        {
            _9455 = _9412;
        }
        float3 _9456;
        if (_9325.z > 0.0)
        {
            bool3 _4940 = bool3(_4881);
            float3 _4941 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _4940);
            float3 _4944 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _4940);
            float3 _4949 = float3(0.0, 0.0, _4884.z);
            float4 _5222 = _2083.sample(_1263, _9420, gradient2d(_9439.xy, _9439.zw));
            float3 _9449;
            if (_1613._m6.z > 0.5)
            {
                float2 _9448;
                if (_1613._m6.z > 1.5)
                {
                    _9448 = _5222.xw;
                }
                else
                {
                    _9448 = _5222.xy;
                }
                float2 _5284 = (_9448 * 2.0) - float2(1.0);
                _9449 = float3(_5284, sqrt(fast::clamp(1.0 - dot(_5284, _5284), 0.0, 1.0)));
            }
            else
            {
                _9449 = (_5222.xyz * 2.0) - float3(1.0);
            }
            float2 _5306 = _9449.xy * _1613._m4.z;
            float3 _9072 = _9449;
            _9072.x = _5306.x;
            _9072.y = _5306.y;
            float3 _5234 = float3(dot(_9308, _4941), dot(_9308, _4944), dot(_9308, _4949)) + float3(0.0, 0.0, 1.0);
            float3 _5236 = _9072 * float3(-1.0, -1.0, 1.0);
            float3 _5247 = ((_5234 * dot(_5234, _5236)) / float3(_5234.z)) - _5236;
            _9456 = _9455 + ((((_4941 * _5247.x) + (_4944 * _5247.y)) + (_4949 * _5247.z)) * _9325.z);
        }
        else
        {
            _9456 = _9455;
        }
        float3 _4970 = cross(in.m_1826, in.m_1828);
        _9460 = fast::normalize((float3x3(cross(in.m_1828, in.m_1830), cross(in.m_1830, in.m_1826), _4970) * _9456) * ((dot(_4970, in.m_1830) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _9461;
        if (_2784)
        {
            float3 _2805 = in.m_1689.xyz - (_2781 * dot(_2781, in.m_1689.xyz));
            float3 _9462;
            if (dot(_2805, _2805) > 9.9999999600419720025001879548654e-13)
            {
                float3 _2814 = fast::normalize(_2805);
                float4 _2829 = _2083.sample(_1263, _2690);
                float3 _9301;
                if (_1613._m6.z > 0.5)
                {
                    float2 _9300;
                    if (_1613._m6.z > 1.5)
                    {
                        _9300 = _2829.xw;
                    }
                    else
                    {
                        _9300 = _2829.xy;
                    }
                    float2 _2850 = (_9300 * 2.0) - float2(1.0);
                    _9301 = float3(_2850, sqrt(fast::clamp(1.0 - dot(_2850, _2850), 0.0, 1.0)));
                }
                else
                {
                    _9301 = (_2829.xyz * 2.0) - float3(1.0);
                }
                float2 _2872 = _9301.xy * _1613._m4.z;
                _9462 = fast::normalize(((_2814 * _2872.x) + ((cross(_2781, _2814) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * _2872.y)) + (_2781 * _9301.z));
            }
            else
            {
                _9462 = _2781;
            }
            _9461 = _9462;
        }
        else
        {
            _9461 = _2781;
        }
        _9460 = _9461;
    }
    bool _2895 = _1613._m5.w > 0.5;
    float _9457;
    if (_2895)
    {
        _9457 = fast::clamp(_1613._m1.z, 0.0, 1.0);
    }
    else
    {
        _9457 = 0.0;
    }
    bool _2913;
    if (_2895)
    {
        _2913 = !gl_FrontFacing;
    }
    else
    {
        _2913 = _2895;
    }
    float3 _10020;
    if (_2913 && (_9457 <= 0.0))
    {
        _10020 = -_9460;
    }
    else
    {
        _10020 = _9460;
    }
    float3 _2925 = fast::normalize(_226._m4.xyz);
    float3 _2931 = _226._m6.xyz - in.m_2308;
    float3 _2932 = fast::normalize(_2931);
    float3 _2937 = fast::normalize(_2925 + _2932);
    float3 _2943 = _2781 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _2948 = in.m_2945.x > 0.5;
    float3 _10006;
    float _10062;
    if ((_226._m5.w > 0.5) && _2948)
    {
        float _9518;
        float3 _9519;
        do
        {
            int _5332 = int(_226._m21.x);
            float _5340 = dot(_226._m20.xyz, in.m_2308) + _226._m20.w;
            int _9463;
            _9463 = 0;
            for (;;)
            {
                bool _5346 = _9463 < (_5332 - 1);
                bool _5354;
                if (_5346)
                {
                    _5354 = _5340 > _226._m16[_9463];
                }
                else
                {
                    _5354 = _5346;
                }
                if (_5354)
                {
                    _9463++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5340 > _226._m16[_9463])
            {
                _9519 = float3(1.0);
                _9518 = 1.0;
                break;
            }
            float _9476;
            do
            {
                float4 _5456 = _226._m14[_9463] * float4(in.m_2308 + (_2943 * _226._m18[_9463]), 1.0);
                float _5459 = _5456.x;
                bool _5460 = _5459 < 0.0;
                bool _5467;
                if (!_5460)
                {
                    _5467 = _5459 > 1.0;
                }
                else
                {
                    _5467 = _5460;
                }
                bool _5474;
                if (!_5467)
                {
                    _5474 = _5456.y < 0.0;
                }
                else
                {
                    _5474 = _5467;
                }
                bool _5481;
                if (!_5474)
                {
                    _5481 = _5456.y > 1.0;
                }
                else
                {
                    _5481 = _5474;
                }
                if (_5481)
                {
                    _9476 = 1.0;
                    break;
                }
                float2 _5494 = float2(float(_9463 & 1), float(_9463 >> 1)) * _226._m23.xy;
                float _5501 = fast::min(_5456.z, 1.0) - _226._m19[_9463];
                float2 _5520 = _226._m22.xy * 0.5;
                float2 _5525 = _5494 + (_5456.xy * _226._m23.xy);
                float4 _5538 = float4(_5494 + _5520, (_5494 + _226._m23.xy) - _5520);
                float _9475;
                do
                {
                    int _5564 = int(_226._m22.z);
                    if (_5564 <= 0)
                    {
                        _9475 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5525, _5538.xy, _5538.zw), _5501).xy, _5501);
                        break;
                    }
                    float2 _5587 = (_5525 / _226._m22.xy) + float2(0.5);
                    float2 _5588 = floor(_5587);
                    float2 _5593 = _5587 - _5588;
                    float2 _5596 = _5588 - float2(0.5);
                    bool _5600 = _5564 == 1;
                    spvUnsafeArray<float2, 3> _5548;
                    spvUnsafeArray<float2, 3> _5549;
                    if (_5600)
                    {
                        float2 _5603 = _5593 * 2.0;
                        _5548[0] = float2(3.0) - _5603;
                        _5548[1] = float2(1.0) + _5603;
                        _5549[0] = ((float2(2.0) - _5593) / _5548[0]) - float2(1.0);
                        _5549[1] = (_5593 / _5548[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _5630 = _5593 * 3.0;
                        _5548[0] = float2(4.0) - _5630;
                        _5548[1] = float2(7.0);
                        _5548[2] = float2(1.0) + _5630;
                        _5549[0] = ((float2(3.0) - (_5593 * 2.0)) / _5548[0]) - float2(2.0);
                        _5549[1] = (float2(3.0) + _5593) / _5548[1];
                        _5549[2] = (_5593 / _5548[2]) + float2(2.0);
                    }
                    int _10529 = _5600 ? 2 : 3;
                    int _9465;
                    float _9468;
                    _9468 = 0.0;
                    _9465 = 0;
                    float _9474;
                    for (; _9465 < _10529; _9468 = _9474, _9465++)
                    {
                        _9474 = _9468;
                        for (int _9471 = 0; _9471 < _10529; )
                        {
                            _9474 += ((_5548[_9471].x * _5548[_9465].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5596 + float2(_5549[_9471].x, _5549[_9465].y)), _5538.xy, _5538.zw), _5501).xy, _5501));
                            _9471++;
                            continue;
                        }
                    }
                    _9475 = _9468 * (_5600 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _9476 = _9475;
                break;
            } while(false);
            float3 _9513;
            float _9516;
            if (_5340 > _226._m17[_9463])
            {
                float _5394 = (_5340 - _226._m17[_9463]) / (_226._m16[_9463] - _226._m17[_9463]);
                int _5396 = _9463 + 1;
                float3 _9514;
                float _9517;
                if (_5396 < _5332)
                {
                    float _9496;
                    do
                    {
                        float4 _5743 = _226._m14[_5396] * float4(in.m_2308 + (_2943 * _226._m18[_5396]), 1.0);
                        float _5746 = _5743.x;
                        bool _5747 = _5746 < 0.0;
                        bool _5754;
                        if (!_5747)
                        {
                            _5754 = _5746 > 1.0;
                        }
                        else
                        {
                            _5754 = _5747;
                        }
                        bool _5761;
                        if (!_5754)
                        {
                            _5761 = _5743.y < 0.0;
                        }
                        else
                        {
                            _5761 = _5754;
                        }
                        bool _5768;
                        if (!_5761)
                        {
                            _5768 = _5743.y > 1.0;
                        }
                        else
                        {
                            _5768 = _5761;
                        }
                        if (_5768)
                        {
                            _9496 = 1.0;
                            break;
                        }
                        float2 _5781 = float2(float(_5396 & 1), float(_5396 >> 1)) * _226._m23.xy;
                        float _5788 = fast::min(_5743.z, 1.0) - _226._m19[_5396];
                        float2 _5807 = _226._m22.xy * 0.5;
                        float2 _5812 = _5781 + (_5743.xy * _226._m23.xy);
                        float4 _5825 = float4(_5781 + _5807, (_5781 + _226._m23.xy) - _5807);
                        float _9495;
                        do
                        {
                            int _5851 = int(_226._m22.z);
                            if (_5851 <= 0)
                            {
                                _9495 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5812, _5825.xy, _5825.zw), _5788).xy, _5788);
                                break;
                            }
                            float2 _5874 = (_5812 / _226._m22.xy) + float2(0.5);
                            float2 _5875 = floor(_5874);
                            float2 _5880 = _5874 - _5875;
                            float2 _5883 = _5875 - float2(0.5);
                            bool _5887 = _5851 == 1;
                            spvUnsafeArray<float2, 3> _5835;
                            spvUnsafeArray<float2, 3> _5836;
                            if (_5887)
                            {
                                float2 _5890 = _5880 * 2.0;
                                _5835[0] = float2(3.0) - _5890;
                                _5835[1] = float2(1.0) + _5890;
                                _5836[0] = ((float2(2.0) - _5880) / _5835[0]) - float2(1.0);
                                _5836[1] = (_5880 / _5835[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _5917 = _5880 * 3.0;
                                _5835[0] = float2(4.0) - _5917;
                                _5835[1] = float2(7.0);
                                _5835[2] = float2(1.0) + _5917;
                                _5836[0] = ((float2(3.0) - (_5880 * 2.0)) / _5835[0]) - float2(2.0);
                                _5836[1] = (float2(3.0) + _5880) / _5835[1];
                                _5836[2] = (_5880 / _5835[2]) + float2(2.0);
                            }
                            int _10531 = _5887 ? 2 : 3;
                            int _9485;
                            float _9488;
                            _9488 = 0.0;
                            _9485 = 0;
                            float _9494;
                            for (; _9485 < _10531; _9488 = _9494, _9485++)
                            {
                                _9494 = _9488;
                                for (int _9491 = 0; _9491 < _10531; )
                                {
                                    _9494 += ((_5835[_9491].x * _5835[_9485].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5883 + float2(_5836[_9491].x, _5836[_9485].y)), _5825.xy, _5825.zw), _5788).xy, _5788));
                                    _9491++;
                                    continue;
                                }
                            }
                            _9495 = _9488 * (_5887 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _9496 = _9495;
                        break;
                    } while(false);
                    _9517 = mix(_9476, _9496, _5394);
                    _9514 = mix(_600[_9463], _600[_5396], float3(_5394));
                }
                else
                {
                    _9517 = mix(_9476, 1.0, _5394);
                    _9514 = _600[_9463];
                }
                _9516 = _9517;
                _9513 = _9514;
            }
            else
            {
                _9516 = _9476;
                _9513 = _600[_9463];
            }
            _9519 = select(float3(1.0), _9513, bool3(_226._m22.w > 0.5));
            _9518 = _9516;
            break;
        } while(false);
        _10062 = _9518;
        _10006 = _9551 * _9519;
    }
    else
    {
        _10062 = 1.0;
        _10006 = _9551;
    }
    float3 _2974 = _226._m5.xyz * _226._m4.w;
    bool _2978 = _1613._m6.w > 0.5;
    float _9849;
    if (_2978)
    {
        _9849 = 1.0;
    }
    else
    {
        float4 _9848;
        if (_2694)
        {
            float4 _9772;
            if (_9325.x > 0.0)
            {
                _9772 = _2623.sample(_1263, _9341, gradient2d(_9357.xy, _9357.zw)) * _9325.x;
            }
            else
            {
                _9772 = float4(0.0);
            }
            float4 _9846;
            if (_9325.y > 0.0)
            {
                _9846 = _9772 + (_2623.sample(_1263, _9379, gradient2d(_9396.xy, _9396.zw)) * _9325.y);
            }
            else
            {
                _9846 = _9772;
            }
            float4 _9847;
            if (_9325.z > 0.0)
            {
                _9847 = _9846 + (_2623.sample(_1263, _9420, gradient2d(_9439.xy, _9439.zw)) * _9325.z);
            }
            else
            {
                _9847 = _9846;
            }
            _9848 = _9847;
        }
        else
        {
            _9848 = _2623.sample(_1263, _2690);
        }
        _9849 = 1.0 + (_1613._m4.w * (_9848.x - 1.0));
    }
    float _3005 = abs(in.m_1689.w);
    float _10160;
    if (_3005 > 0.0)
    {
        _10160 = _9849 * fast::min(_3005, 1.0);
    }
    else
    {
        _10160 = _9849;
    }
    float3 _10318;
    if (!_2895)
    {
        float _3021 = dot(_10020, _2925);
        float3 _10310;
        if (_226._m29.x > 0.5)
        {
            float _6129 = (_226._m29.z * _10020.x) - (_226._m29.w * _10020.z);
            float _6142 = (_226._m29.w * _10020.x) + (_226._m29.z * _10020.z);
            float _6160 = 1.09254801273345947265625 * _6129;
            spvUnsafeArray<float, 9> _8953 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10020.y, 0.48860299587249755859375 * _6142, 0.48860299587249755859375 * _6129, _6160 * _10020.y, (1.09254801273345947265625 * _10020.y) * _6142, 0.3153919875621795654296875 * (((3.0 * _6142) * _6142) - 1.0), _6160 * _6142, 0.546274006366729736328125 * ((_6129 * _6129) - (_10020.y * _10020.y)) });
            spvUnsafeArray<float, 9> _6074 = _8953;
            float3 _10309;
            _10309 = float3(0.0);
            for (int _10308 = 0; _10308 < 9; )
            {
                _10309 += (_1261.read(uint2((int2(496, 256) + int2(_10308, 0))), 0).xyz * _6074[_10308]);
                _10308++;
                continue;
            }
            _10310 = fast::max(_10309, float3(0.0)) * _226._m29.y;
        }
        else
        {
            _10310 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10020.y * 0.5) + 0.5)) * _226._m8.w;
        }
        float3 _3071 = (_10006 * ((_10310 * _10160) + ((_2974 * fast::max(_3021, 0.0)) * _10062))) + ((_2974 * ((powr(fast::max(dot(_10020, _2937), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3021))) * _10062);
        float3 _10319;
        if (_226._m13.w > 0.5)
        {
            float2 _6245 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _6273 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _6245.y) * _226._m13.x) + _6245.x);
            uint _6275 = _6273 >> uint(2);
            uint _6277 = _6273 & 3u;
            uint _6281 = _2438._m0[_6275][_6277] & 65535u;
            uint _6283 = _2438._m0[_6275][_6277] >> uint(16);
            float3 _10320;
            _10320 = _3071;
            float3 _3152;
            spvUnsafeArray<float2, 3> _6691;
            spvUnsafeArray<float2, 3> _6692;
            spvUnsafeArray<float2, 3> _6904;
            spvUnsafeArray<float2, 3> _6905;
            for (uint _10317 = _6281; _10317 < (_6281 + _6283); _10320 = _3152, _10317++)
            {
                uint _6289 = _10317 / 3u;
                uint _6302 = (_2459._m0[_6289 >> uint(2)][_6289 & 3u] >> ((_10317 - (_6289 * 3u)) * 10u)) & 1023u;
                float3 _6319 = _2301._m0[_6302].xyz - in.m_2308;
                float _6322 = dot(_6319, _6319);
                float _6326 = _6322 * _2301._m0[_6302].w;
                float _6331 = fast::clamp(1.0 - (_6326 * _6326), 0.0, 1.0);
                float3 _6336 = _6319 * rsqrt(fast::max(_6322, 9.9999999392252902907785028219223e-09));
                float _6354 = fast::clamp((dot(-_6336, _2343._m0[_6302].xyz) * _2335._m0[_6302].w) + _2343._m0[_6302].w, 0.0, 1.0);
                float3 _6367 = _2335._m0[_6302].xyz * ((((_6331 * _6331) * _6354) * _6354) / fast::max(_6322, 9.9999997473787516355514526367188e-05));
                float3 _10446;
                if (_2948)
                {
                    float _10392;
                    do
                    {
                        uint _6403 = uint(_226._m21.z);
                        if (_6302 < _6403)
                        {
                            float _6425 = _226._m26[_6302].z * fast::max((_226._m15[_6302] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _6449 = _226._m15[_6302] * float4((in.m_2308 + (_2943 * (_6425 * _226._m25.x))) + (_6336 * (_6425 * _226._m25.y)), 1.0);
                            float _6451 = _6449.w;
                            if (_6451 <= 0.0)
                            {
                                _10392 = 1.0;
                                break;
                            }
                            float3 _6460 = _6449.xyz / float3(_6451);
                            float _6462 = _6460.x;
                            bool _6463 = _6462 < 0.0;
                            bool _6470;
                            if (!_6463)
                            {
                                _6470 = _6462 > 1.0;
                            }
                            else
                            {
                                _6470 = _6463;
                            }
                            bool _6477;
                            if (!_6470)
                            {
                                _6477 = _6460.y < 0.0;
                            }
                            else
                            {
                                _6477 = _6470;
                            }
                            bool _6484;
                            if (!_6477)
                            {
                                _6484 = _6460.y > 1.0;
                            }
                            else
                            {
                                _6484 = _6477;
                            }
                            bool _6491;
                            if (!_6484)
                            {
                                _6491 = _6460.z > 1.0;
                            }
                            else
                            {
                                _6491 = _6484;
                            }
                            if (_6491)
                            {
                                _10392 = 1.0;
                                break;
                            }
                            float _6497 = _6460.z;
                            float2 _6663 = _226._m22.xy * 0.5;
                            float2 _6668 = _226._m26[_6302].xy + (_6460.xy * _226._m23.zw);
                            float4 _6681 = float4(_226._m26[_6302].xy + _6663, (_226._m26[_6302].xy + _226._m23.zw) - _6663);
                            float _10391;
                            do
                            {
                                int _6707 = int(_226._m22.z);
                                if (_6707 <= 0)
                                {
                                    float2 _6717 = fast::clamp(_6668, _6681.xy, _6681.zw);
                                    _10391 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_6717, _6497).xy, _6497);
                                    break;
                                }
                                float2 _6730 = (_6668 / _226._m22.xy) + float2(0.5);
                                float2 _6731 = floor(_6730);
                                float2 _6736 = _6730 - _6731;
                                float2 _6739 = _6731 - float2(0.5);
                                bool _6743 = _6707 == 1;
                                if (_6743)
                                {
                                    float2 _6746 = _6736 * 2.0;
                                    _6691[0] = float2(3.0) - _6746;
                                    _6691[1] = float2(1.0) + _6746;
                                    _6692[0] = ((float2(2.0) - _6736) / _6691[0]) - float2(1.0);
                                    _6692[1] = (_6736 / _6691[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6773 = _6736 * 3.0;
                                    _6691[0] = float2(4.0) - _6773;
                                    _6691[1] = float2(7.0);
                                    _6691[2] = float2(1.0) + _6773;
                                    _6692[0] = ((float2(3.0) - (_6736 * 2.0)) / _6691[0]) - float2(2.0);
                                    _6692[1] = (float2(3.0) + _6736) / _6691[1];
                                    _6692[2] = (_6736 / _6691[2]) + float2(2.0);
                                }
                                int _10535 = _6743 ? 2 : 3;
                                int _10381;
                                float _10384;
                                _10384 = 0.0;
                                _10381 = 0;
                                float _10390;
                                for (; _10381 < _10535; _10384 = _10390, _10381++)
                                {
                                    _10390 = _10384;
                                    for (int _10387 = 0; _10387 < _10535; )
                                    {
                                        _10390 += ((_6691[_10387].x * _6691[_10381].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6739 + float2(_6692[_10387].x, _6692[_10381].y)), _6681.xy, _6681.zw), _6497).xy, _6497));
                                        _10387++;
                                        continue;
                                    }
                                }
                                _10391 = _10384 * (_6743 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10392 = _10391;
                            break;
                        }
                        uint _6507 = _6302 - _6403;
                        if (_6507 >= uint(_226._m21.w))
                        {
                            _10392 = 1.0;
                            break;
                        }
                        float _6528 = _226._m27[_6507].w * length(in.m_2308 - _226._m27[_6507].xyz);
                        float3 _6546 = ((in.m_2308 + (_2943 * (_6528 * _226._m25.x))) + (_6336 * (_6528 * _226._m25.y))) - _226._m27[_6507].xyz;
                        float3 _6548 = abs(_6546);
                        float _6550 = _6548.x;
                        float _6552 = _6548.y;
                        bool _6553 = _6550 >= _6552;
                        bool _6561;
                        if (_6553)
                        {
                            _6561 = _6550 >= _6548.z;
                        }
                        else
                        {
                            _6561 = _6553;
                        }
                        float _10366;
                        int _10368;
                        if (_6561)
                        {
                            _10368 = (_6546.x > 0.0) ? 0 : 1;
                            _10366 = _6550;
                        }
                        else
                        {
                            float _6573 = _6548.z;
                            bool _6574 = _6552 >= _6573;
                            int _10369;
                            if (_6574)
                            {
                                _10369 = (_6546.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10369 = (_6546.z > 0.0) ? 4 : 5;
                            }
                            _10368 = _10369;
                            _10366 = _6574 ? _6552 : _6573;
                        }
                        if (_10366 <= 0.0)
                        {
                            _10392 = 1.0;
                            break;
                        }
                        float2 _6611 = float2(dot(_6546, _904[_10368]), dot(_6546, _913[_10368])) / float2(_10366 * _226._m24.z);
                        float _6618 = _226._m28[_6507].z + (_226._m28[_6507].w / _10366);
                        if (_6618 > 1.0)
                        {
                            _10392 = 1.0;
                            break;
                        }
                        float2 _6636 = _226._m28[_6507].xy + (float2(float(spvSMod(_10368, 3)), float(_10368 / 3)) * _226._m24.xy);
                        float2 _6876 = _226._m22.xy * 0.5;
                        float2 _6881 = _6636 + (float2(0.5 + (0.5 * _6611.x), 0.5 - (0.5 * _6611.y)) * _226._m24.xy);
                        float4 _6894 = float4(_6636 + _6876, (_6636 + _226._m24.xy) - _6876);
                        float _10380;
                        do
                        {
                            int _6920 = int(_226._m22.z);
                            if (_6920 <= 0)
                            {
                                _10380 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_6881, _6894.xy, _6894.zw), _6618).xy, _6618);
                                break;
                            }
                            float2 _6943 = (_6881 / _226._m22.xy) + float2(0.5);
                            float2 _6944 = floor(_6943);
                            float2 _6949 = _6943 - _6944;
                            float2 _6952 = _6944 - float2(0.5);
                            bool _6956 = _6920 == 1;
                            if (_6956)
                            {
                                float2 _6959 = _6949 * 2.0;
                                _6904[0] = float2(3.0) - _6959;
                                _6904[1] = float2(1.0) + _6959;
                                _6905[0] = ((float2(2.0) - _6949) / _6904[0]) - float2(1.0);
                                _6905[1] = (_6949 / _6904[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _6986 = _6949 * 3.0;
                                _6904[0] = float2(4.0) - _6986;
                                _6904[1] = float2(7.0);
                                _6904[2] = float2(1.0) + _6986;
                                _6905[0] = ((float2(3.0) - (_6949 * 2.0)) / _6904[0]) - float2(2.0);
                                _6905[1] = (float2(3.0) + _6949) / _6904[1];
                                _6905[2] = (_6949 / _6904[2]) + float2(2.0);
                            }
                            int _10538 = _6956 ? 2 : 3;
                            int _10370;
                            float _10373;
                            _10373 = 0.0;
                            _10370 = 0;
                            float _10379;
                            for (; _10370 < _10538; _10373 = _10379, _10370++)
                            {
                                _10379 = _10373;
                                for (int _10376 = 0; _10376 < _10538; )
                                {
                                    _10379 += ((_6904[_10376].x * _6904[_10370].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6952 + float2(_6905[_10376].x, _6905[_10370].y)), _6894.xy, _6894.zw), _6618).xy, _6618));
                                    _10376++;
                                    continue;
                                }
                            }
                            _10380 = _10373 * (_6956 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10392 = _10380;
                        break;
                    } while(false);
                    _10446 = _6367 * _10392;
                }
                else
                {
                    _10446 = _6367;
                }
                float _3123 = dot(_10020, _6336);
                _3152 = _10320 + (((_10006 * fast::max(_3123, 0.0)) * _10446) + (_10446 * ((powr(fast::max(dot(_10020, fast::normalize(_6336 + _2932)), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3123))));
            }
            _10319 = _10320;
        }
        else
        {
            _10319 = _3071;
        }
        _10318 = _10319;
    }
    else
    {
        float4 _9895;
        if (_2694)
        {
            float4 _9879;
            if (_9325.x > 0.0)
            {
                _9879 = _3161.sample(_1263, _9341, gradient2d(_9357.xy, _9357.zw)) * _9325.x;
            }
            else
            {
                _9879 = float4(0.0);
            }
            float4 _9893;
            if (_9325.y > 0.0)
            {
                _9893 = _9879 + (_3161.sample(_1263, _9379, gradient2d(_9396.xy, _9396.zw)) * _9325.y);
            }
            else
            {
                _9893 = _9879;
            }
            float4 _9894;
            if (_9325.z > 0.0)
            {
                _9894 = _9893 + (_3161.sample(_1263, _9420, gradient2d(_9439.xy, _9439.zw)) * _9325.z);
            }
            else
            {
                _9894 = _9893;
            }
            _9895 = _9894;
        }
        else
        {
            _9895 = _3161.sample(_1263, _2690);
        }
        float _3176 = fast::clamp(_1613._m4.x * _9895.z, 0.0, 1.0);
        float _3184 = fast::clamp(_1613._m4.y * _9895.y, 0.04500000178813934326171875, 1.0);
        float _9998;
        float _10011;
        if (_9910 > 0.0)
        {
            _10011 = mix(_3176, _9961.y, _9910);
            _9998 = mix(_3184, fast::max(_9961.x, 0.04500000178813934326171875), _9910);
        }
        else
        {
            _10011 = _3176;
            _9998 = _3184;
        }
        float _3203 = _9998 * _9998;
        float3 _3208 = _10006 * (1.0 - _10011);
        float3 _3214 = mix(float3(0.039999999105930328369140625), _10006, float3(_10011));
        bool _3218 = _9457 > 0.0;
        float3 _10047;
        if (_3218)
        {
            float3 _3223 = dfdx(in.m_2308);
            float3 _3225 = dfdy(in.m_2308);
            float3 _3226 = cross(_3223, _3225);
            float3 _10048;
            if (dot(_3226, _3226) > 9.9999996826552253889678874634872e-21)
            {
                _10048 = fast::normalize((fast::normalize(_3226) * ((dot(_3226, _2932) < 0.0) ? (-1.0) : 1.0)) + (_10020 - _2781));
            }
            else
            {
                _10048 = _10020;
            }
            _10047 = _10048;
        }
        else
        {
            _10047 = _10020;
        }
        float _3252 = fast::max(dot(_10047, _2932), 9.9999997473787516355514526367188e-05);
        float _3261 = dot(_10047, _2925);
        float _3262 = fast::clamp(_3261, 0.0, 1.0);
        float _3267 = fast::clamp(dot(_10047, _2937), 0.0, 1.0);
        float _3272 = fast::clamp(dot(_2932, _2937), 0.0, 1.0);
        float _10051;
        float _10052;
        if (_3218)
        {
            _10052 = fast::max(_3252, 0.5);
            _10051 = fast::max(_3272, 0.5);
        }
        else
        {
            _10052 = _3252;
            _10051 = _3272;
        }
        float3 _7149 = float3(1.0) - _3214;
        float3 _7152 = _3214 + (_7149 * powr(1.0 - _10051, 5.0));
        float _7159 = _3203 * _3203;
        float _7164 = _7159 - 1.0;
        float _7166 = ((_3267 * _3267) * _7164) + 1.0;
        float _7186 = 1.0 - _7159;
        float _7190 = sqrt(((_10052 * _10052) * _7186) + _7159);
        float3 _3318 = (((((float3(1.0) - _7152) * _3208) * fast::clamp(dot(_10020, _2925), 0.0, 1.0)) + (((_7152 * ((_7159 / ((3.1415927410125732421875 * _7166) * _7166)) * (0.5 / fast::max((_3262 * _7190) + (_10052 * sqrt(((_3262 * _3262) * _7186) + _7159)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3262)) * _2974) * _10062;
        float3 _10174;
        if (_3218)
        {
            _10174 = _3318 + (((((_3208 * _2974) * _10062) * _9457) * fast::clamp(-_3261, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_2932, _2925), 0.0, 1.0), 3.0))));
        }
        else
        {
            _10174 = _3318;
        }
        float3 _10096;
        float2 _10120;
        float3 _10132;
        if (_226._m29.x > 0.5)
        {
            float4 _7223 = _1367.sample(_1369, (((float2(_10052, _9998) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _7282 = (_226._m29.z * _10020.x) - (_226._m29.w * _10020.z);
            float _7295 = (_226._m29.w * _10020.x) + (_226._m29.z * _10020.z);
            float _7313 = 1.09254801273345947265625 * _7282;
            spvUnsafeArray<float, 9> _8934 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10020.y, 0.48860299587249755859375 * _7295, 0.48860299587249755859375 * _7282, _7313 * _10020.y, (1.09254801273345947265625 * _10020.y) * _7295, 0.3153919875621795654296875 * (((3.0 * _7295) * _7295) - 1.0), _7313 * _7295, 0.546274006366729736328125 * ((_7282 * _7282) - (_10020.y * _10020.y)) });
            spvUnsafeArray<float, 9> _7227 = _8934;
            float3 _10078;
            _10078 = float3(0.0);
            for (int _10077 = 0; _10077 < 9; )
            {
                _10078 += (_1261.read(uint2((int2(496, 256) + int2(_10077, 0))), 0).xyz * _7227[_10077]);
                _10077++;
                continue;
            }
            float3 _3370 = reflect(-_2932, _10047);
            float _7408 = _3370.x;
            float _7413 = _3370.z;
            float2 _7445 = float2((precise::atan2((_226._m29.z * _7408) - (_226._m29.w * _7413), -((_226._m29.w * _7408) + (_226._m29.z * _7413))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3370.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _7377 = _9998 * 5.0;
            int _7380 = min(int(_7377), 4);
            float2 _7466 = (_7445 * float2(_1323[_7380].zw)) - float2(0.5);
            float2 _7468 = floor(_7466);
            float2 _7471 = _7466 - _7468;
            int _7474 = int(_7468.x);
            int _7477 = int(_7468.y);
            int _10081;
            if (_7474 < 0)
            {
                _10081 = _7474 + _1323[_7380].z;
            }
            else
            {
                _10081 = _7474;
            }
            int _10082;
            if (_10081 >= _1323[_7380].z)
            {
                _10082 = _10081 - _1323[_7380].z;
            }
            else
            {
                _10082 = _10081;
            }
            int _7497 = _10082 + 1;
            int _10539 = (_7497 == _1323[_7380].z) ? 0 : _7497;
            int _7512 = min((_7477 + 1), (_1323[_7380].w - 1));
            int _7514 = max(_7477, 0);
            float3 _7567 = float3(_7471.x);
            int _7387 = _7380 + 1;
            float2 _7599 = (_7445 * float2(_1323[_7387].zw)) - float2(0.5);
            float2 _7601 = floor(_7599);
            float2 _7604 = _7599 - _7601;
            int _7607 = int(_7601.x);
            int _7610 = int(_7601.y);
            int _10088;
            if (_7607 < 0)
            {
                _10088 = _7607 + _1323[_7387].z;
            }
            else
            {
                _10088 = _7607;
            }
            int _10089;
            if (_10088 >= _1323[_7387].z)
            {
                _10089 = _10088 - _1323[_7387].z;
            }
            else
            {
                _10089 = _10088;
            }
            int _7630 = _10089 + 1;
            int _10540 = (_7630 == _1323[_7387].z) ? 0 : _7630;
            int _7645 = min((_7610 + 1), (_1323[_7387].w - 1));
            int _7647 = max(_7610, 0);
            float3 _7700 = float3(_7604.x);
            float3 _7402 = mix(mix(mix(_1261.read(uint2((_1323[_7380].xy + int2(_10082, _7514))), 0).xyz, _1261.read(uint2((_1323[_7380].xy + int2(_10539, _7514))), 0).xyz, _7567), mix(_1261.read(uint2((_1323[_7380].xy + int2(_10082, _7512))), 0).xyz, _1261.read(uint2((_1323[_7380].xy + int2(_10539, _7512))), 0).xyz, _7567), float3(_7471.y)), mix(mix(_1261.read(uint2((_1323[_7387].xy + int2(_10089, _7647))), 0).xyz, _1261.read(uint2((_1323[_7387].xy + int2(_10540, _7647))), 0).xyz, _7700), mix(_1261.read(uint2((_1323[_7387].xy + int2(_10089, _7645))), 0).xyz, _1261.read(uint2((_1323[_7387].xy + int2(_10540, _7645))), 0).xyz, _7700), float3(_7604.y)), float3(_7377 - float(_7380))) * _226._m29.y;
            _10132 = fast::max(_10078, float3(0.0)) * _226._m29.y;
            _10120 = _7223.xy;
            _10096 = _7402;
        }
        else
        {
            float4 _7718 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _9998) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _7720 = _7718.x;
            float3 _7755 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10020.y * 0.5) + 0.5)) * _226._m8.w;
            _10132 = _7755;
            _10120 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_7720 * _7720, exp2((-9.27999973297119140625) * _10052)) * _7720) + _7718.y)) + _7718.zw;
            _10096 = mix(mix(_226._m9.xyz, _226._m8.xyz, float3((reflect(-_2932, _10047).y * 0.5) + 0.5)) * _226._m8.w, _7755, float3(_9998));
        }
        bool _3402;
        if (_2978)
        {
            _3402 = _226._m33.z > 0.5;
        }
        else
        {
            _3402 = _2978;
        }
        float3 _10141;
        if (_3402)
        {
            float3 _10117;
            do
            {
                float _7834 = ((_226._m32.x * (1.0 - smoothstep(_226._m33.x * 0.5, _226._m33.x, abs(dot(_226._m31.xyz, in.m_2308) - _226._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_2943, _226._m31.xyz))) * (1.0 - smoothstep(_226._m32.y * 0.5, _226._m32.y, _9998));
                if (_7834 <= 0.0)
                {
                    _10117 = _10096;
                    break;
                }
                float4 _7859 = _226._m30 * float4(in.m_2308 + ((_10020 - (_226._m31.xyz * dot(_10020, _226._m31.xyz))) * _226._m32.w), 1.0);
                float2 _7872 = ((float2(_7859.x, -_7859.y) / float2(_7859.w)) * 0.5) + float2(0.5);
                float _7876 = _226._m32.z * _9998;
                float3 _10115;
                float _10116;
                _10116 = 0.0;
                _10115 = float3(0.0);
                for (int _10114 = 0; _10114 < 12; )
                {
                    float _7883 = float(_10114);
                    float _7891 = _7883 * 2.3999631404876708984375;
                    float2 _7903 = _7872 + (float2(cos(_7891) * _226._m33.y, sin(_7891)) * (sqrt((_7883 + 0.5) * 0.083333335816860198974609375) * _7876));
                    float2 _7908 = fast::min(_7903, float2(1.0) - _7903);
                    float _7914 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_7908.x, _7908.y));
                    float4 _7922 = _2623.sample(_1263, fast::clamp(_7903, float2(0.0), float2(1.0)), level(0.0));
                    float3 _7924 = _7922.xyz;
                    _10116 += (_7922.w * _7914);
                    _10115 += ((_7924 / (float3(1.0) - fast::min(_7924, float3(0.99500000476837158203125)))) * _7914);
                    _10114++;
                    continue;
                }
                _10117 = mix(_10096, (_10115 * float3(0.083333335816860198974609375)) + (_10096 * (1.0 - (_10116 * 0.083333335816860198974609375))), float3(_7834));
                break;
            } while(false);
            _10141 = _10117;
        }
        else
        {
            _10141 = _10096;
        }
        float3 _3422 = (_3214 * _10120.x) + float3(_10120.y);
        float3 _3438 = _10174 + (((((float3(1.0) - _3422) * _3208) * _10132) + (_3422 * _10141)) * _10160);
        float3 _10321;
        if (_226._m13.w > 0.5)
        {
            float2 _7988 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _8016 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _7988.y) * _226._m13.x) + _7988.x);
            uint _8018 = _8016 >> uint(2);
            uint _8020 = _8016 & 3u;
            uint _8024 = _2438._m0[_8018][_8020] & 65535u;
            uint _8026 = _2438._m0[_8018][_8020] >> uint(16);
            float3 _10274;
            _10274 = _3438;
            float3 _3538;
            spvUnsafeArray<float2, 3> _8434;
            spvUnsafeArray<float2, 3> _8435;
            spvUnsafeArray<float2, 3> _8647;
            spvUnsafeArray<float2, 3> _8648;
            for (uint _10177 = _8024; _10177 < (_8024 + _8026); _10274 = _3538, _10177++)
            {
                uint _8032 = _10177 / 3u;
                uint _8045 = (_2459._m0[_8032 >> uint(2)][_8032 & 3u] >> ((_10177 - (_8032 * 3u)) * 10u)) & 1023u;
                float3 _8062 = _2301._m0[_8045].xyz - in.m_2308;
                float _8065 = dot(_8062, _8062);
                float _8069 = _8065 * _2301._m0[_8045].w;
                float _8074 = fast::clamp(1.0 - (_8069 * _8069), 0.0, 1.0);
                float3 _8079 = _8062 * rsqrt(fast::max(_8065, 9.9999999392252902907785028219223e-09));
                float _8097 = fast::clamp((dot(-_8079, _2343._m0[_8045].xyz) * _2335._m0[_8045].w) + _2343._m0[_8045].w, 0.0, 1.0);
                float3 _8110 = _2335._m0[_8045].xyz * ((((_8074 * _8074) * _8097) * _8097) / fast::max(_8065, 9.9999997473787516355514526367188e-05));
                float3 _10272;
                if (_2948)
                {
                    float _10204;
                    do
                    {
                        uint _8146 = uint(_226._m21.z);
                        if (_8045 < _8146)
                        {
                            float _8168 = _226._m26[_8045].z * fast::max((_226._m15[_8045] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _8192 = _226._m15[_8045] * float4((in.m_2308 + (_2943 * (_8168 * _226._m25.x))) + (_8079 * (_8168 * _226._m25.y)), 1.0);
                            float _8194 = _8192.w;
                            if (_8194 <= 0.0)
                            {
                                _10204 = 1.0;
                                break;
                            }
                            float3 _8203 = _8192.xyz / float3(_8194);
                            float _8205 = _8203.x;
                            bool _8206 = _8205 < 0.0;
                            bool _8213;
                            if (!_8206)
                            {
                                _8213 = _8205 > 1.0;
                            }
                            else
                            {
                                _8213 = _8206;
                            }
                            bool _8220;
                            if (!_8213)
                            {
                                _8220 = _8203.y < 0.0;
                            }
                            else
                            {
                                _8220 = _8213;
                            }
                            bool _8227;
                            if (!_8220)
                            {
                                _8227 = _8203.y > 1.0;
                            }
                            else
                            {
                                _8227 = _8220;
                            }
                            bool _8234;
                            if (!_8227)
                            {
                                _8234 = _8203.z > 1.0;
                            }
                            else
                            {
                                _8234 = _8227;
                            }
                            if (_8234)
                            {
                                _10204 = 1.0;
                                break;
                            }
                            float _8240 = _8203.z;
                            float2 _8406 = _226._m22.xy * 0.5;
                            float2 _8411 = _226._m26[_8045].xy + (_8203.xy * _226._m23.zw);
                            float4 _8424 = float4(_226._m26[_8045].xy + _8406, (_226._m26[_8045].xy + _226._m23.zw) - _8406);
                            float _10203;
                            do
                            {
                                int _8450 = int(_226._m22.z);
                                if (_8450 <= 0)
                                {
                                    float2 _8460 = fast::clamp(_8411, _8424.xy, _8424.zw);
                                    _10203 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_8460, _8240).xy, _8240);
                                    break;
                                }
                                float2 _8473 = (_8411 / _226._m22.xy) + float2(0.5);
                                float2 _8474 = floor(_8473);
                                float2 _8479 = _8473 - _8474;
                                float2 _8482 = _8474 - float2(0.5);
                                bool _8486 = _8450 == 1;
                                if (_8486)
                                {
                                    float2 _8489 = _8479 * 2.0;
                                    _8434[0] = float2(3.0) - _8489;
                                    _8434[1] = float2(1.0) + _8489;
                                    _8435[0] = ((float2(2.0) - _8479) / _8434[0]) - float2(1.0);
                                    _8435[1] = (_8479 / _8434[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8516 = _8479 * 3.0;
                                    _8434[0] = float2(4.0) - _8516;
                                    _8434[1] = float2(7.0);
                                    _8434[2] = float2(1.0) + _8516;
                                    _8435[0] = ((float2(3.0) - (_8479 * 2.0)) / _8434[0]) - float2(2.0);
                                    _8435[1] = (float2(3.0) + _8479) / _8434[1];
                                    _8435[2] = (_8479 / _8434[2]) + float2(2.0);
                                }
                                int _10542 = _8486 ? 2 : 3;
                                int _10193;
                                float _10196;
                                _10196 = 0.0;
                                _10193 = 0;
                                float _10202;
                                for (; _10193 < _10542; _10196 = _10202, _10193++)
                                {
                                    _10202 = _10196;
                                    for (int _10199 = 0; _10199 < _10542; )
                                    {
                                        _10202 += ((_8434[_10199].x * _8434[_10193].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8482 + float2(_8435[_10199].x, _8435[_10193].y)), _8424.xy, _8424.zw), _8240).xy, _8240));
                                        _10199++;
                                        continue;
                                    }
                                }
                                _10203 = _10196 * (_8486 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10204 = _10203;
                            break;
                        }
                        uint _8250 = _8045 - _8146;
                        if (_8250 >= uint(_226._m21.w))
                        {
                            _10204 = 1.0;
                            break;
                        }
                        float _8271 = _226._m27[_8250].w * length(in.m_2308 - _226._m27[_8250].xyz);
                        float3 _8289 = ((in.m_2308 + (_2943 * (_8271 * _226._m25.x))) + (_8079 * (_8271 * _226._m25.y))) - _226._m27[_8250].xyz;
                        float3 _8291 = abs(_8289);
                        float _8293 = _8291.x;
                        float _8295 = _8291.y;
                        bool _8296 = _8293 >= _8295;
                        bool _8304;
                        if (_8296)
                        {
                            _8304 = _8293 >= _8291.z;
                        }
                        else
                        {
                            _8304 = _8296;
                        }
                        float _10178;
                        int _10180;
                        if (_8304)
                        {
                            _10180 = (_8289.x > 0.0) ? 0 : 1;
                            _10178 = _8293;
                        }
                        else
                        {
                            float _8316 = _8291.z;
                            bool _8317 = _8295 >= _8316;
                            int _10181;
                            if (_8317)
                            {
                                _10181 = (_8289.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10181 = (_8289.z > 0.0) ? 4 : 5;
                            }
                            _10180 = _10181;
                            _10178 = _8317 ? _8295 : _8316;
                        }
                        if (_10178 <= 0.0)
                        {
                            _10204 = 1.0;
                            break;
                        }
                        float2 _8354 = float2(dot(_8289, _904[_10180]), dot(_8289, _913[_10180])) / float2(_10178 * _226._m24.z);
                        float _8361 = _226._m28[_8250].z + (_226._m28[_8250].w / _10178);
                        if (_8361 > 1.0)
                        {
                            _10204 = 1.0;
                            break;
                        }
                        float2 _8379 = _226._m28[_8250].xy + (float2(float(spvSMod(_10180, 3)), float(_10180 / 3)) * _226._m24.xy);
                        float2 _8619 = _226._m22.xy * 0.5;
                        float2 _8624 = _8379 + (float2(0.5 + (0.5 * _8354.x), 0.5 - (0.5 * _8354.y)) * _226._m24.xy);
                        float4 _8637 = float4(_8379 + _8619, (_8379 + _226._m24.xy) - _8619);
                        float _10192;
                        do
                        {
                            int _8663 = int(_226._m22.z);
                            if (_8663 <= 0)
                            {
                                _10192 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_8624, _8637.xy, _8637.zw), _8361).xy, _8361);
                                break;
                            }
                            float2 _8686 = (_8624 / _226._m22.xy) + float2(0.5);
                            float2 _8687 = floor(_8686);
                            float2 _8692 = _8686 - _8687;
                            float2 _8695 = _8687 - float2(0.5);
                            bool _8699 = _8663 == 1;
                            if (_8699)
                            {
                                float2 _8702 = _8692 * 2.0;
                                _8647[0] = float2(3.0) - _8702;
                                _8647[1] = float2(1.0) + _8702;
                                _8648[0] = ((float2(2.0) - _8692) / _8647[0]) - float2(1.0);
                                _8648[1] = (_8692 / _8647[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _8729 = _8692 * 3.0;
                                _8647[0] = float2(4.0) - _8729;
                                _8647[1] = float2(7.0);
                                _8647[2] = float2(1.0) + _8729;
                                _8648[0] = ((float2(3.0) - (_8692 * 2.0)) / _8647[0]) - float2(2.0);
                                _8648[1] = (float2(3.0) + _8692) / _8647[1];
                                _8648[2] = (_8692 / _8647[2]) + float2(2.0);
                            }
                            int _10545 = _8699 ? 2 : 3;
                            int _10182;
                            float _10185;
                            _10185 = 0.0;
                            _10182 = 0;
                            float _10191;
                            for (; _10182 < _10545; _10185 = _10191, _10182++)
                            {
                                _10191 = _10185;
                                for (int _10188 = 0; _10188 < _10545; )
                                {
                                    _10191 += ((_8647[_10188].x * _8647[_10182].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8695 + float2(_8648[_10188].x, _8648[_10182].y)), _8637.xy, _8637.zw), _8361).xy, _8361));
                                    _10188++;
                                    continue;
                                }
                            }
                            _10192 = _10185 * (_8699 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10204 = _10192;
                        break;
                    } while(false);
                    _10272 = _8110 * _10204;
                }
                else
                {
                    _10272 = _8110;
                }
                float3 _3490 = fast::normalize(_8079 + _2932);
                float _3495 = fast::clamp(dot(_10020, _8079), 0.0, 1.0);
                float _3500 = fast::clamp(dot(_10020, _3490), 0.0, 1.0);
                float3 _8834 = _3214 + (_7149 * powr(1.0 - fast::clamp(dot(_2932, _3490), 0.0, 1.0), 5.0));
                float _8848 = ((_3500 * _3500) * _7164) + 1.0;
                _3538 = _10274 + (((((float3(1.0) - _8834) * _3208) + ((_8834 * ((_7159 / ((3.1415927410125732421875 * _8848) * _8848)) * (0.5 / fast::max((_3495 * _7190) + (_10052 * sqrt(((_3495 * _3495) * _7186) + _7159)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3495) * _10272);
            }
            _10321 = _10274;
        }
        else
        {
            _10321 = _3438;
        }
        _10318 = _10321;
    }
    float4 _3555 = _3550.sample(_1263, _2690);
    float _3573 = -length(_2931);
    float _10363;
    if (_226._m9.w != 0.0)
    {
        float _3597 = _226._m9.w * (in.m_2308 - _226._m6.xyz).y;
        float _10360;
        if (abs(_3597) < 9.9999997473787516355514526367188e-05)
        {
            _10360 = 1.0 - (0.5 * _3597);
        }
        else
        {
            _10360 = (1.0 - exp(fast::min(-_3597, 60.0))) / _3597;
        }
        _10363 = 1.0 - exp((_3573 * (_226._m7.w * exp(fast::min((-_226._m9.w) * (_226._m6.y - _226._m6.w), 30.0)))) * _10360);
    }
    else
    {
        _10363 = 1.0 - exp(_3573 * _226._m7.w);
    }
    float3 _3648 = mix(mix(_10318, _10006, float3(_1613._m1.y)) + ((_1613._m5.xyz * _3555.xyz) * (float3(1.0) + in.m_2945.yzw)), _226._m7.xyz, float3(_10363));
    float3 _10364;
    if (_226._m33.w > 0.5)
    {
        _10364 = _3648 / (float3(1.0) + _3648);
    }
    else
    {
        _10364 = _3648;
    }
    out.m_3660 = float4(_10364, (in.m_2709.w * _1613._m0.w) * _9294.w);
    float2 _10365;
    do
    {
        if (in.m_3670.w <= 0.0)
        {
            _10365 = float2(0.0);
            break;
        }
        _10365 = ((in.m_3670.xy / float2(in.m_3670.w)) - (in.m_3669.xy / float2(in.m_3669.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3668 = _10365;
    return out;
}


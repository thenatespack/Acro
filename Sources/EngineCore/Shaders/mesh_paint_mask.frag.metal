// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: f17117044c5042ac
// glsl-fnv1a64: 72efd934e73050e1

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

constant float3 _9539 = {};
constant float2 _9577 = {};
constant float4 _9592 = {};

constant spvUnsafeArray<float3, 4> _600 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _904 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _913 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1323 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3801 [[color(0)]];
    float2 m_3809 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2308 [[user(locn0)]];
    float3 m_1683 [[user(locn1)]];
    float2 m_2676 [[user(locn2)]];
    float4 m_2709 [[user(locn3)]];
    float3 m_1718 [[user(locn4)]];
    float4 m_3052 [[user(locn5)]];
    float4 m_3810 [[user(locn6)]];
    float4 m_3811 [[user(locn7)]];
    float4 m_1689 [[user(locn8)]];
    float4 m_2742 [[user(locn9)]];
    float4 m_3307 [[user(locn10)]];
    float3 m_1826 [[user(locn11)]];
    float3 m_1828 [[user(locn12)]];
    float3 m_1830 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1611& _1613 [[buffer(2)]], constant _2299& _2301 [[buffer(3)]], constant _2333& _2335 [[buffer(4)]], constant _2341& _2343 [[buffer(5)]], constant _2436& _2438 [[buffer(6)]], constant _2457& _2459 [[buffer(7)]], constant _224& _226 [[buffer(15)]], texture2d<float> _246 [[texture(0)]], texture2d<float> _2700 [[texture(1)]], texture2d<float> _3118 [[texture(2)]], texture2d<float> _2083 [[texture(3)]], texture2d<float> _2623 [[texture(4)]], texture2d<float> _3688 [[texture(5)]], texture2d<float> _1261 [[texture(6)]], texture2d<float> _1367 [[texture(7)]], sampler _246Smplr [[sampler(0)]], sampler _1263 [[sampler(1)]], sampler _1369 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2690 = float2(dot(_1613._m2.xy, in.m_2676) + _1613._m2.z, dot(_1613._m3.xy, in.m_2676) + _1613._m3.z);
    bool _2694 = _1613._m7.x > 0.0;
    float4 _9508;
    float3 _9526;
    float3 _9546;
    float2 _9565;
    float4 _9584;
    float2 _9609;
    float4 _9629;
    float2 _9656;
    float4 _9678;
    if (_2694)
    {
        float3 _3923 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * fast::normalize(in.m_1683));
        float3 _3929 = fast::max(abs(_3923) - float3(0.5), float3(0.0));
        float3 _3932 = _3929 * _3929;
        float3 _3944 = _3932 / float3(fast::max((_3932.x + _3932.y) + _3932.z, 9.9999999392252902907785028219223e-09));
        float3 _3947 = in.m_1718 * _1613._m7.x;
        float3 _3949 = dfdx(in.m_1718);
        float3 _3951 = _3949 * _1613._m7.x;
        float3 _3953 = dfdy(in.m_1718);
        float3 _3955 = _3953 * _1613._m7.x;
        bool _4014 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float2 _9496;
        if (_4014)
        {
            _9496 = _3947.yz;
        }
        else
        {
            _9496 = float2(_3947.z, -_3947.y);
        }
        float2 _3963 = _9496 + _1613._m7.zw;
        bool _4031 = _1613._m7.y > 1.5;
        float2 _9497;
        if (_4031)
        {
            _9497 = _3947.zx;
        }
        else
        {
            _9497 = _3947.xz;
        }
        float2 _3968 = _9497 + _1613._m7.zw;
        float2 _9498;
        if (_4014)
        {
            _9498 = _3947.yx;
        }
        else
        {
            _9498 = float2(_3947.x, -_3947.y);
        }
        float2 _3973 = _9498 + _1613._m7.zw;
        float2 _9499;
        if (_4014)
        {
            _9499 = _3951.yz;
        }
        else
        {
            _9499 = float2(_3951.z, -_3951.y);
        }
        float2 _9500;
        if (_4014)
        {
            _9500 = _3955.yz;
        }
        else
        {
            _9500 = float2(_3955.z, -_3955.y);
        }
        float4 _3984 = float4(_9499, _9500);
        float2 _9501;
        if (_4031)
        {
            _9501 = _3951.zx;
        }
        else
        {
            _9501 = _3951.xz;
        }
        float2 _9502;
        if (_4031)
        {
            _9502 = _3955.zx;
        }
        else
        {
            _9502 = _3955.xz;
        }
        float4 _3995 = float4(_9501, _9502);
        float2 _9503;
        if (_4014)
        {
            _9503 = _3951.yx;
        }
        else
        {
            _9503 = float2(_3951.x, -_3951.y);
        }
        float2 _9504;
        if (_4014)
        {
            _9504 = _3955.yx;
        }
        else
        {
            _9504 = float2(_3955.x, -_3955.y);
        }
        float4 _4006 = float4(_9503, _9504);
        float _4170 = _3944.x;
        float4 _9505;
        if (_4170 > 0.0)
        {
            _9505 = _2700.sample(_1263, _3963, gradient2d(_3984.xy, _3984.zw)) * _4170;
        }
        else
        {
            _9505 = float4(0.0);
        }
        float _4189 = _3944.y;
        float4 _9506;
        if (_4189 > 0.0)
        {
            _9506 = _9505 + (_2700.sample(_1263, _3968, gradient2d(_3995.xy, _3995.zw)) * _4189);
        }
        else
        {
            _9506 = _9505;
        }
        float _4208 = _3944.z;
        float4 _9507;
        if (_4208 > 0.0)
        {
            _9507 = _9506 + (_2700.sample(_1263, _3973, gradient2d(_4006.xy, _4006.zw)) * _4208);
        }
        else
        {
            _9507 = _9506;
        }
        _9678 = _4006;
        _9656 = _3973;
        _9629 = _3995;
        _9609 = _3968;
        _9584 = _3984;
        _9565 = _3963;
        _9546 = _3944;
        _9526 = _3923;
        _9508 = _9507;
    }
    else
    {
        _9678 = _9592;
        _9656 = _9577;
        _9629 = _9592;
        _9609 = _9577;
        _9584 = _9592;
        _9565 = _9577;
        _9546 = _9539;
        _9526 = _9539;
        _9508 = _2700.sample(_1263, _2690);
    }
    if ((_1613._m0.w * _9508.w) < _1613._m6.x)
    {
        discard_fragment();
    }
    float3 _2746 = ((in.m_2709.xyz * _1613._m0.xyz) * _9508.xyz) * in.m_2742.xyz;
    float3 _9511;
    if (_1613._m1.x > 0.5)
    {
        float2 _2761 = floor(in.m_2308.xz * float2(0.5));
        _9511 = _2746 * ((mod(abs(_2761.x + _2761.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _9511 = _2746;
    }
    float3 _9793;
    float _10248;
    float2 _10307;
    if (_1613._m3.w > 0.5)
    {
        float3 _4285;
        float2 _4292;
        float _9509;
        do
        {
            float3 _4256 = float4(_1613._m2.w, _1613._m3.w, 0.0, 0.0).xyy;
            float3 _4259 = floor(_4256 * float3(1.52587890625e-05));
            float3 _4264 = _4256 - (_4259 * 65536.0);
            float3 _4267 = floor(_4264 * float3(0.00390625));
            float3 _4275 = _4264 - (_4267 * 256.0);
            _4285 = (float3(_4275.x, _4267.x, _4259.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4292 = float2(_4275.y, _4267.y) * float2(0.0039215688593685626983642578125);
            float _4295 = _4259.y - 128.0;
            float _4301 = floor(_4295 * 0.03125) * 0.3333333432674407958984375;
            float3 _4307 = fast::normalize(in.m_1683);
            float _4311 = dot(_4307, in.m_1689.xyz);
            float _4323 = (_4311 / fast::max(length(in.m_1689.xyz - (_4307 * _4311)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4323) < (-2.0))
            {
                _9509 = 0.0;
                break;
            }
            float3 _4331 = in.m_1718 * (4.0 * exp2(mod(_4295, 32.0) * 0.3333333432674407958984375));
            float3 _4375 = floor(_4331);
            float3 _4378 = _4331 - _4375;
            float3 _4386 = (_4378 * _4378) * (float3(3.0) - (_4378 * 2.0));
            uint3 _4453 = uint3(int3(_4375));
            uint _4466 = (((_4453.x * 1597334677u) ^ (_4453.y * 3812015801u)) ^ (_4453.z * 2798796415u)) * 1597334677u;
            uint3 _4481 = uint3(int3(_4375 + float3(1.0, 0.0, 0.0)));
            uint _4494 = (((_4481.x * 1597334677u) ^ (_4481.y * 3812015801u)) ^ (_4481.z * 2798796415u)) * 1597334677u;
            float _4395 = _4386.x;
            uint3 _4509 = uint3(int3(_4375 + float3(0.0, 1.0, 0.0)));
            uint _4522 = (((_4509.x * 1597334677u) ^ (_4509.y * 3812015801u)) ^ (_4509.z * 2798796415u)) * 1597334677u;
            uint3 _4537 = uint3(int3(_4375 + float3(1.0, 1.0, 0.0)));
            uint _4550 = (((_4537.x * 1597334677u) ^ (_4537.y * 3812015801u)) ^ (_4537.z * 2798796415u)) * 1597334677u;
            float _4411 = _4386.y;
            uint3 _4565 = uint3(int3(_4375 + float3(0.0, 0.0, 1.0)));
            uint _4578 = (((_4565.x * 1597334677u) ^ (_4565.y * 3812015801u)) ^ (_4565.z * 2798796415u)) * 1597334677u;
            uint3 _4593 = uint3(int3(_4375 + float3(1.0, 0.0, 1.0)));
            uint _4606 = (((_4593.x * 1597334677u) ^ (_4593.y * 3812015801u)) ^ (_4593.z * 2798796415u)) * 1597334677u;
            uint3 _4621 = uint3(int3(_4375 + float3(0.0, 1.0, 1.0)));
            uint _4634 = (((_4621.x * 1597334677u) ^ (_4621.y * 3812015801u)) ^ (_4621.z * 2798796415u)) * 1597334677u;
            uint3 _4649 = uint3(int3(_4375 + float3(1.0)));
            uint _4662 = (((_4649.x * 1597334677u) ^ (_4649.y * 3812015801u)) ^ (_4649.z * 2798796415u)) * 1597334677u;
            float3 _4337 = (_4331 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4688 = floor(_4337);
            float3 _4691 = _4337 - _4688;
            float3 _4699 = (_4691 * _4691) * (float3(3.0) - (_4691 * 2.0));
            uint3 _4766 = uint3(int3(_4688));
            uint _4779 = (((_4766.x * 1597334677u) ^ (_4766.y * 3812015801u)) ^ (_4766.z * 2798796415u)) * 1597334677u;
            uint3 _4794 = uint3(int3(_4688 + float3(1.0, 0.0, 0.0)));
            uint _4807 = (((_4794.x * 1597334677u) ^ (_4794.y * 3812015801u)) ^ (_4794.z * 2798796415u)) * 1597334677u;
            float _4708 = _4699.x;
            uint3 _4822 = uint3(int3(_4688 + float3(0.0, 1.0, 0.0)));
            uint _4835 = (((_4822.x * 1597334677u) ^ (_4822.y * 3812015801u)) ^ (_4822.z * 2798796415u)) * 1597334677u;
            uint3 _4850 = uint3(int3(_4688 + float3(1.0, 1.0, 0.0)));
            uint _4863 = (((_4850.x * 1597334677u) ^ (_4850.y * 3812015801u)) ^ (_4850.z * 2798796415u)) * 1597334677u;
            float _4724 = _4699.y;
            uint3 _4878 = uint3(int3(_4688 + float3(0.0, 0.0, 1.0)));
            uint _4891 = (((_4878.x * 1597334677u) ^ (_4878.y * 3812015801u)) ^ (_4878.z * 2798796415u)) * 1597334677u;
            uint3 _4906 = uint3(int3(_4688 + float3(1.0, 0.0, 1.0)));
            uint _4919 = (((_4906.x * 1597334677u) ^ (_4906.y * 3812015801u)) ^ (_4906.z * 2798796415u)) * 1597334677u;
            uint3 _4934 = uint3(int3(_4688 + float3(0.0, 1.0, 1.0)));
            uint _4947 = (((_4934.x * 1597334677u) ^ (_4934.y * 3812015801u)) ^ (_4934.z * 2798796415u)) * 1597334677u;
            uint3 _4962 = uint3(int3(_4688 + float3(1.0)));
            uint _4975 = (((_4962.x * 1597334677u) ^ (_4962.y * 3812015801u)) ^ (_4962.z * 2798796415u)) * 1597334677u;
            float _4342 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4301);
            float _4346 = ((mix(mix(mix(float((_4466 ^ (_4466 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4494 ^ (_4494 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4395), mix(float((_4522 ^ (_4522 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4550 ^ (_4550 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4395), _4411), mix(mix(float((_4578 ^ (_4578 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4606 ^ (_4606 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4395), mix(float((_4634 ^ (_4634 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4662 ^ (_4662 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4395), _4411), _4386.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_4779 ^ (_4779 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4807 ^ (_4807 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4708), mix(float((_4835 ^ (_4835 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4863 ^ (_4863 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4708), _4724), mix(mix(float((_4891 ^ (_4891 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4919 ^ (_4919 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4708), mix(float((_4947 ^ (_4947 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4975 ^ (_4975 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4708), _4724), _4699.z) * 0.3499999940395355224609375)) - 0.5;
            _9509 = smoothstep(-_4342, _4342, (_4323 + (-24.450000762939453125)) + (_4346 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4301)));
            break;
        } while(false);
        _10307 = _4292;
        _10248 = _9509;
        _9793 = mix(_9511, (in.m_2709.xyz * _4285) * mix(float3(1.0), _9508.xyz * 2.0, float3(0.5)), float3(_9509));
    }
    else
    {
        _10307 = float2(0.0);
        _10248 = 0.0;
        _9793 = _9511;
    }
    float3 _2803 = fast::normalize(in.m_1683);
    bool _2807 = _1613._m6.w < (-0.5);
    float3 _9515;
    float3 _9523;
    float4 _10146;
    if (_2807)
    {
        float4 _2817 = _2623.sample(_1263, in.m_2676);
        float3 _2827 = in.m_1689.xyz - (_2803 * dot(_2803, in.m_1689.xyz));
        float3 _9514;
        if (dot(_2827, _2827) > 9.9999999600419720025001879548654e-13)
        {
            float3 _2836 = fast::normalize(_2827);
            _9514 = fast::normalize(((_2836 * ((_2817.x * 2.0) - 1.0)) + ((cross(_2803, _2836) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * ((_2817.y * 2.0) - 1.0))) + (_2803 * ((_2817.z * 2.0) - 1.0)));
        }
        else
        {
            _9514 = _2803;
        }
        float3 _9541;
        if (_2694)
        {
            _9541 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * _9514);
        }
        else
        {
            _9541 = _9526;
        }
        _10146 = _2817;
        _9523 = _9541;
        _9515 = _9514;
    }
    else
    {
        _10146 = float4(0.5, 0.5, 1.0, 1.0);
        _9523 = _9526;
        _9515 = _2803;
    }
    bool _2892 = _1613._m6.y > 0.5;
    float3 _9701;
    if (_2892 && _2694)
    {
        bool _5022 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float3 _5025 = sign(_9523 + float3(9.9999999747524270787835121154785e-07));
        float3 _9647;
        if (_9546.x > 0.0)
        {
            bool3 _5031 = bool3(_5022);
            float3 _5032 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5031);
            float3 _5035 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5031);
            float3 _5040 = float3(_5025.x, 0.0, 0.0);
            float4 _5153 = _2083.sample(_1263, _9565, gradient2d(_9584.xy, _9584.zw));
            float3 _9597;
            if (_1613._m6.z > 0.5)
            {
                float2 _9596;
                if (_1613._m6.z > 1.5)
                {
                    _9596 = _5153.xw;
                }
                else
                {
                    _9596 = _5153.xy;
                }
                float2 _5215 = (_9596 * 2.0) - float2(1.0);
                _9597 = float3(_5215, sqrt(fast::clamp(1.0 - dot(_5215, _5215), 0.0, 1.0)));
            }
            else
            {
                _9597 = (_5153.xyz * 2.0) - float3(1.0);
            }
            float2 _5237 = _9597.xy * _1613._m4.z;
            float3 _9256 = _9597;
            _9256.x = _5237.x;
            _9256.y = _5237.y;
            float3 _5165 = float3(dot(_9523, _5032), dot(_9523, _5035), dot(_9523, _5040)) + float3(0.0, 0.0, 1.0);
            float3 _5167 = _9256 * float3(-1.0, -1.0, 1.0);
            float3 _5178 = ((_5165 * dot(_5165, _5167)) / float3(_5165.z)) - _5167;
            _9647 = (((_5032 * _5178.x) + (_5035 * _5178.y)) + (_5040 * _5178.z)) * _9546.x;
        }
        else
        {
            _9647 = float3(0.0);
        }
        float3 _9696;
        if (_9546.y > 0.0)
        {
            bool3 _5056 = bool3(_1613._m7.y > 1.5);
            float3 _5057 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5056);
            float3 _5061 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5056);
            float3 _5066 = float3(0.0, _5025.y, 0.0);
            float4 _5258 = _2083.sample(_1263, _9609, gradient2d(_9629.xy, _9629.zw));
            float3 _9641;
            if (_1613._m6.z > 0.5)
            {
                float2 _9640;
                if (_1613._m6.z > 1.5)
                {
                    _9640 = _5258.xw;
                }
                else
                {
                    _9640 = _5258.xy;
                }
                float2 _5320 = (_9640 * 2.0) - float2(1.0);
                _9641 = float3(_5320, sqrt(fast::clamp(1.0 - dot(_5320, _5320), 0.0, 1.0)));
            }
            else
            {
                _9641 = (_5258.xyz * 2.0) - float3(1.0);
            }
            float2 _5342 = _9641.xy * _1613._m4.z;
            float3 _9267 = _9641;
            _9267.x = _5342.x;
            _9267.y = _5342.y;
            float3 _5270 = float3(dot(_9523, _5057), dot(_9523, _5061), dot(_9523, _5066)) + float3(0.0, 0.0, 1.0);
            float3 _5272 = _9267 * float3(-1.0, -1.0, 1.0);
            float3 _5283 = ((_5270 * dot(_5270, _5272)) / float3(_5270.z)) - _5272;
            _9696 = _9647 + ((((_5057 * _5283.x) + (_5061 * _5283.y)) + (_5066 * _5283.z)) * _9546.y);
        }
        else
        {
            _9696 = _9647;
        }
        float3 _9697;
        if (_9546.z > 0.0)
        {
            bool3 _5081 = bool3(_5022);
            float3 _5082 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5081);
            float3 _5085 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5081);
            float3 _5090 = float3(0.0, 0.0, _5025.z);
            float4 _5363 = _2083.sample(_1263, _9656, gradient2d(_9678.xy, _9678.zw));
            float3 _9690;
            if (_1613._m6.z > 0.5)
            {
                float2 _9689;
                if (_1613._m6.z > 1.5)
                {
                    _9689 = _5363.xw;
                }
                else
                {
                    _9689 = _5363.xy;
                }
                float2 _5425 = (_9689 * 2.0) - float2(1.0);
                _9690 = float3(_5425, sqrt(fast::clamp(1.0 - dot(_5425, _5425), 0.0, 1.0)));
            }
            else
            {
                _9690 = (_5363.xyz * 2.0) - float3(1.0);
            }
            float2 _5447 = _9690.xy * _1613._m4.z;
            float3 _9278 = _9690;
            _9278.x = _5447.x;
            _9278.y = _5447.y;
            float3 _5375 = float3(dot(_9523, _5082), dot(_9523, _5085), dot(_9523, _5090)) + float3(0.0, 0.0, 1.0);
            float3 _5377 = _9278 * float3(-1.0, -1.0, 1.0);
            float3 _5388 = ((_5375 * dot(_5375, _5377)) / float3(_5375.z)) - _5377;
            _9697 = _9696 + ((((_5082 * _5388.x) + (_5085 * _5388.y)) + (_5090 * _5388.z)) * _9546.z);
        }
        else
        {
            _9697 = _9696;
        }
        float3 _5111 = cross(in.m_1826, in.m_1828);
        _9701 = fast::normalize((float3x3(cross(in.m_1828, in.m_1830), cross(in.m_1830, in.m_1826), _5111) * _9697) * ((dot(_5111, in.m_1830) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _9702;
        if (_2892)
        {
            float3 _2913 = in.m_1689.xyz - (_9515 * dot(_9515, in.m_1689.xyz));
            float3 _9703;
            if (dot(_2913, _2913) > 9.9999999600419720025001879548654e-13)
            {
                float3 _2921 = fast::normalize(_2913);
                float4 _2936 = _2083.sample(_1263, _2690);
                float3 _9518;
                if (_1613._m6.z > 0.5)
                {
                    float2 _9517;
                    if (_1613._m6.z > 1.5)
                    {
                        _9517 = _2936.xw;
                    }
                    else
                    {
                        _9517 = _2936.xy;
                    }
                    float2 _2957 = (_9517 * 2.0) - float2(1.0);
                    _9518 = float3(_2957, sqrt(fast::clamp(1.0 - dot(_2957, _2957), 0.0, 1.0)));
                }
                else
                {
                    _9518 = (_2936.xyz * 2.0) - float3(1.0);
                }
                float2 _2979 = _9518.xy * _1613._m4.z;
                _9703 = fast::normalize(((_2921 * _2979.x) + ((cross(_9515, _2921) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * _2979.y)) + (_9515 * _9518.z));
            }
            else
            {
                _9703 = _9515;
            }
            _9702 = _9703;
        }
        else
        {
            _9702 = _9515;
        }
        _9701 = _9702;
    }
    bool _3002 = _1613._m5.w > 0.5;
    float _9698;
    if (_3002)
    {
        _9698 = fast::clamp(_1613._m1.z, 0.0, 1.0);
    }
    else
    {
        _9698 = 0.0;
    }
    bool _3020;
    if (_3002)
    {
        _3020 = !gl_FrontFacing;
    }
    else
    {
        _3020 = _3002;
    }
    float3 _10378;
    if (_3020 && (_9698 <= 0.0))
    {
        _10378 = -_9701;
    }
    else
    {
        _10378 = _9701;
    }
    float3 _3032 = fast::normalize(_226._m4.xyz);
    float3 _3038 = _226._m6.xyz - in.m_2308;
    float3 _3039 = fast::normalize(_3038);
    float3 _3044 = fast::normalize(_3032 + _3039);
    float3 _3050 = _2803 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3055 = in.m_3052.x > 0.5;
    float3 _10359;
    float _10425;
    if ((_226._m5.w > 0.5) && _3055)
    {
        float _9759;
        float3 _9760;
        do
        {
            int _5473 = int(_226._m21.x);
            float _5481 = dot(_226._m20.xyz, in.m_2308) + _226._m20.w;
            int _9704;
            _9704 = 0;
            for (;;)
            {
                bool _5487 = _9704 < (_5473 - 1);
                bool _5495;
                if (_5487)
                {
                    _5495 = _5481 > _226._m16[_9704];
                }
                else
                {
                    _5495 = _5487;
                }
                if (_5495)
                {
                    _9704++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5481 > _226._m16[_9704])
            {
                _9760 = float3(1.0);
                _9759 = 1.0;
                break;
            }
            float _9717;
            do
            {
                float4 _5597 = _226._m14[_9704] * float4(in.m_2308 + (_3050 * _226._m18[_9704]), 1.0);
                float _5600 = _5597.x;
                bool _5601 = _5600 < 0.0;
                bool _5608;
                if (!_5601)
                {
                    _5608 = _5600 > 1.0;
                }
                else
                {
                    _5608 = _5601;
                }
                bool _5615;
                if (!_5608)
                {
                    _5615 = _5597.y < 0.0;
                }
                else
                {
                    _5615 = _5608;
                }
                bool _5622;
                if (!_5615)
                {
                    _5622 = _5597.y > 1.0;
                }
                else
                {
                    _5622 = _5615;
                }
                if (_5622)
                {
                    _9717 = 1.0;
                    break;
                }
                float2 _5635 = float2(float(_9704 & 1), float(_9704 >> 1)) * _226._m23.xy;
                float _5642 = fast::min(_5597.z, 1.0) - _226._m19[_9704];
                float2 _5661 = _226._m22.xy * 0.5;
                float2 _5666 = _5635 + (_5597.xy * _226._m23.xy);
                float4 _5679 = float4(_5635 + _5661, (_5635 + _226._m23.xy) - _5661);
                float _9716;
                do
                {
                    int _5705 = int(_226._m22.z);
                    if (_5705 <= 0)
                    {
                        _9716 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5666, _5679.xy, _5679.zw), _5642).xy, _5642);
                        break;
                    }
                    float2 _5728 = (_5666 / _226._m22.xy) + float2(0.5);
                    float2 _5729 = floor(_5728);
                    float2 _5734 = _5728 - _5729;
                    float2 _5737 = _5729 - float2(0.5);
                    bool _5741 = _5705 == 1;
                    spvUnsafeArray<float2, 3> _5689;
                    spvUnsafeArray<float2, 3> _5690;
                    if (_5741)
                    {
                        float2 _5744 = _5734 * 2.0;
                        _5689[0] = float2(3.0) - _5744;
                        _5689[1] = float2(1.0) + _5744;
                        _5690[0] = ((float2(2.0) - _5734) / _5689[0]) - float2(1.0);
                        _5690[1] = (_5734 / _5689[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _5771 = _5734 * 3.0;
                        _5689[0] = float2(4.0) - _5771;
                        _5689[1] = float2(7.0);
                        _5689[2] = float2(1.0) + _5771;
                        _5690[0] = ((float2(3.0) - (_5734 * 2.0)) / _5689[0]) - float2(2.0);
                        _5690[1] = (float2(3.0) + _5734) / _5689[1];
                        _5690[2] = (_5734 / _5689[2]) + float2(2.0);
                    }
                    int _11018 = _5741 ? 2 : 3;
                    int _9706;
                    float _9709;
                    _9709 = 0.0;
                    _9706 = 0;
                    float _9715;
                    for (; _9706 < _11018; _9709 = _9715, _9706++)
                    {
                        _9715 = _9709;
                        for (int _9712 = 0; _9712 < _11018; )
                        {
                            _9715 += ((_5689[_9712].x * _5689[_9706].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5737 + float2(_5690[_9712].x, _5690[_9706].y)), _5679.xy, _5679.zw), _5642).xy, _5642));
                            _9712++;
                            continue;
                        }
                    }
                    _9716 = _9709 * (_5741 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _9717 = _9716;
                break;
            } while(false);
            float3 _9754;
            float _9757;
            if (_5481 > _226._m17[_9704])
            {
                float _5535 = (_5481 - _226._m17[_9704]) / (_226._m16[_9704] - _226._m17[_9704]);
                int _5537 = _9704 + 1;
                float3 _9755;
                float _9758;
                if (_5537 < _5473)
                {
                    float _9737;
                    do
                    {
                        float4 _5884 = _226._m14[_5537] * float4(in.m_2308 + (_3050 * _226._m18[_5537]), 1.0);
                        float _5887 = _5884.x;
                        bool _5888 = _5887 < 0.0;
                        bool _5895;
                        if (!_5888)
                        {
                            _5895 = _5887 > 1.0;
                        }
                        else
                        {
                            _5895 = _5888;
                        }
                        bool _5902;
                        if (!_5895)
                        {
                            _5902 = _5884.y < 0.0;
                        }
                        else
                        {
                            _5902 = _5895;
                        }
                        bool _5909;
                        if (!_5902)
                        {
                            _5909 = _5884.y > 1.0;
                        }
                        else
                        {
                            _5909 = _5902;
                        }
                        if (_5909)
                        {
                            _9737 = 1.0;
                            break;
                        }
                        float2 _5922 = float2(float(_5537 & 1), float(_5537 >> 1)) * _226._m23.xy;
                        float _5929 = fast::min(_5884.z, 1.0) - _226._m19[_5537];
                        float2 _5948 = _226._m22.xy * 0.5;
                        float2 _5953 = _5922 + (_5884.xy * _226._m23.xy);
                        float4 _5966 = float4(_5922 + _5948, (_5922 + _226._m23.xy) - _5948);
                        float _9736;
                        do
                        {
                            int _5992 = int(_226._m22.z);
                            if (_5992 <= 0)
                            {
                                _9736 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5953, _5966.xy, _5966.zw), _5929).xy, _5929);
                                break;
                            }
                            float2 _6015 = (_5953 / _226._m22.xy) + float2(0.5);
                            float2 _6016 = floor(_6015);
                            float2 _6021 = _6015 - _6016;
                            float2 _6024 = _6016 - float2(0.5);
                            bool _6028 = _5992 == 1;
                            spvUnsafeArray<float2, 3> _5976;
                            spvUnsafeArray<float2, 3> _5977;
                            if (_6028)
                            {
                                float2 _6031 = _6021 * 2.0;
                                _5976[0] = float2(3.0) - _6031;
                                _5976[1] = float2(1.0) + _6031;
                                _5977[0] = ((float2(2.0) - _6021) / _5976[0]) - float2(1.0);
                                _5977[1] = (_6021 / _5976[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _6058 = _6021 * 3.0;
                                _5976[0] = float2(4.0) - _6058;
                                _5976[1] = float2(7.0);
                                _5976[2] = float2(1.0) + _6058;
                                _5977[0] = ((float2(3.0) - (_6021 * 2.0)) / _5976[0]) - float2(2.0);
                                _5977[1] = (float2(3.0) + _6021) / _5976[1];
                                _5977[2] = (_6021 / _5976[2]) + float2(2.0);
                            }
                            int _11020 = _6028 ? 2 : 3;
                            int _9726;
                            float _9729;
                            _9729 = 0.0;
                            _9726 = 0;
                            float _9735;
                            for (; _9726 < _11020; _9729 = _9735, _9726++)
                            {
                                _9735 = _9729;
                                for (int _9732 = 0; _9732 < _11020; )
                                {
                                    _9735 += ((_5976[_9732].x * _5976[_9726].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6024 + float2(_5977[_9732].x, _5977[_9726].y)), _5966.xy, _5966.zw), _5929).xy, _5929));
                                    _9732++;
                                    continue;
                                }
                            }
                            _9736 = _9729 * (_6028 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _9737 = _9736;
                        break;
                    } while(false);
                    _9758 = mix(_9717, _9737, _5535);
                    _9755 = mix(_600[_9704], _600[_5537], float3(_5535));
                }
                else
                {
                    _9758 = mix(_9717, 1.0, _5535);
                    _9755 = _600[_9704];
                }
                _9757 = _9758;
                _9754 = _9755;
            }
            else
            {
                _9757 = _9717;
                _9754 = _600[_9704];
            }
            _9760 = select(float3(1.0), _9754, bool3(_226._m22.w > 0.5));
            _9759 = _9757;
            break;
        } while(false);
        _10425 = _9759;
        _10359 = _9793 * _9760;
    }
    else
    {
        _10425 = 1.0;
        _10359 = _9793;
    }
    float3 _3081 = _226._m5.xyz * _226._m4.w;
    bool _3085 = _1613._m6.w > 0.5;
    float _10093;
    if (_3085)
    {
        _10093 = 1.0;
    }
    else
    {
        float4 _10092;
        if (_2694)
        {
            float4 _10016;
            if (_9546.x > 0.0)
            {
                _10016 = _2623.sample(_1263, _9565, gradient2d(_9584.xy, _9584.zw)) * _9546.x;
            }
            else
            {
                _10016 = float4(0.0);
            }
            float4 _10090;
            if (_9546.y > 0.0)
            {
                _10090 = _10016 + (_2623.sample(_1263, _9609, gradient2d(_9629.xy, _9629.zw)) * _9546.y);
            }
            else
            {
                _10090 = _10016;
            }
            float4 _10091;
            if (_9546.z > 0.0)
            {
                _10091 = _10090 + (_2623.sample(_1263, _9656, gradient2d(_9678.xy, _9678.zw)) * _9546.z);
            }
            else
            {
                _10091 = _10090;
            }
            _10092 = _10091;
        }
        else
        {
            _10092 = _2623.sample(_1263, _2690);
        }
        _10093 = 1.0 + (_1613._m4.w * (_10092.x - 1.0));
    }
    float _10185;
    if (_2807)
    {
        float4 _10132;
        if (_2694)
        {
            float4 _10118;
            if (_9546.x > 0.0)
            {
                _10118 = _3118.sample(_1263, _9565, gradient2d(_9584.xy, _9584.zw)) * _9546.x;
            }
            else
            {
                _10118 = float4(0.0);
            }
            float4 _10130;
            if (_9546.y > 0.0)
            {
                _10130 = _10118 + (_3118.sample(_1263, _9609, gradient2d(_9629.xy, _9629.zw)) * _9546.y);
            }
            else
            {
                _10130 = _10118;
            }
            float4 _10131;
            if (_9546.z > 0.0)
            {
                _10131 = _10130 + (_3118.sample(_1263, _9656, gradient2d(_9678.xy, _9678.zw)) * _9546.z);
            }
            else
            {
                _10131 = _10130;
            }
            _10132 = _10131;
        }
        else
        {
            _10132 = _3118.sample(_1263, _2690);
        }
        _10185 = (1.0 + (_1613._m4.w * (_10132.x - 1.0))) * _10146.w;
    }
    else
    {
        _10185 = _10093;
    }
    float _3137 = abs(in.m_1689.w);
    float _10527;
    if (_3137 > 0.0)
    {
        _10527 = _10185 * fast::min(_3137, 1.0);
    }
    else
    {
        _10527 = _10185;
    }
    float3 _10685;
    if (!_3002)
    {
        float _3153 = dot(_10378, _3032);
        float3 _10677;
        if (_226._m29.x > 0.5)
        {
            float _6331 = (_226._m29.z * _10378.x) - (_226._m29.w * _10378.z);
            float _6344 = (_226._m29.w * _10378.x) + (_226._m29.z * _10378.z);
            float _6362 = 1.09254801273345947265625 * _6331;
            spvUnsafeArray<float, 9> _9155 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10378.y, 0.48860299587249755859375 * _6344, 0.48860299587249755859375 * _6331, _6362 * _10378.y, (1.09254801273345947265625 * _10378.y) * _6344, 0.3153919875621795654296875 * (((3.0 * _6344) * _6344) - 1.0), _6362 * _6344, 0.546274006366729736328125 * ((_6331 * _6331) - (_10378.y * _10378.y)) });
            spvUnsafeArray<float, 9> _6276 = _9155;
            float3 _10676;
            _10676 = float3(0.0);
            for (int _10675 = 0; _10675 < 9; )
            {
                _10676 += (_1261.read(uint2((int2(496, 256) + int2(_10675, 0))), 0).xyz * _6276[_10675]);
                _10675++;
                continue;
            }
            _10677 = fast::max(_10676, float3(0.0)) * _226._m29.y;
        }
        else
        {
            _10677 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10378.y * 0.5) + 0.5)) * _226._m8.w;
        }
        float3 _3203 = (_10359 * ((_10677 * _10527) + ((_3081 * fast::max(_3153, 0.0)) * _10425))) + ((_3081 * ((powr(fast::max(dot(_10378, _3044), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3153))) * _10425);
        float3 _10686;
        if (_226._m13.w > 0.5)
        {
            float2 _6447 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _6475 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _6447.y) * _226._m13.x) + _6447.x);
            uint _6477 = _6475 >> uint(2);
            uint _6479 = _6475 & 3u;
            uint _6483 = _2438._m0[_6477][_6479] & 65535u;
            uint _6485 = _2438._m0[_6477][_6479] >> uint(16);
            float3 _10687;
            _10687 = _3203;
            float3 _3284;
            spvUnsafeArray<float2, 3> _6893;
            spvUnsafeArray<float2, 3> _6894;
            spvUnsafeArray<float2, 3> _7106;
            spvUnsafeArray<float2, 3> _7107;
            for (uint _10684 = _6483; _10684 < (_6483 + _6485); _10687 = _3284, _10684++)
            {
                uint _6491 = _10684 / 3u;
                uint _6504 = (_2459._m0[_6491 >> uint(2)][_6491 & 3u] >> ((_10684 - (_6491 * 3u)) * 10u)) & 1023u;
                float3 _6521 = _2301._m0[_6504].xyz - in.m_2308;
                float _6524 = dot(_6521, _6521);
                float _6528 = _6524 * _2301._m0[_6504].w;
                float _6533 = fast::clamp(1.0 - (_6528 * _6528), 0.0, 1.0);
                float3 _6538 = _6521 * rsqrt(fast::max(_6524, 9.9999999392252902907785028219223e-09));
                float _6556 = fast::clamp((dot(-_6538, _2343._m0[_6504].xyz) * _2335._m0[_6504].w) + _2343._m0[_6504].w, 0.0, 1.0);
                float3 _6569 = _2335._m0[_6504].xyz * ((((_6533 * _6533) * _6556) * _6556) / fast::max(_6524, 9.9999997473787516355514526367188e-05));
                float3 _10918;
                if (_3055)
                {
                    float _10864;
                    do
                    {
                        uint _6605 = uint(_226._m21.z);
                        if (_6504 < _6605)
                        {
                            float _6627 = _226._m26[_6504].z * fast::max((_226._m15[_6504] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _6651 = _226._m15[_6504] * float4((in.m_2308 + (_3050 * (_6627 * _226._m25.x))) + (_6538 * (_6627 * _226._m25.y)), 1.0);
                            float _6653 = _6651.w;
                            if (_6653 <= 0.0)
                            {
                                _10864 = 1.0;
                                break;
                            }
                            float3 _6662 = _6651.xyz / float3(_6653);
                            float _6664 = _6662.x;
                            bool _6665 = _6664 < 0.0;
                            bool _6672;
                            if (!_6665)
                            {
                                _6672 = _6664 > 1.0;
                            }
                            else
                            {
                                _6672 = _6665;
                            }
                            bool _6679;
                            if (!_6672)
                            {
                                _6679 = _6662.y < 0.0;
                            }
                            else
                            {
                                _6679 = _6672;
                            }
                            bool _6686;
                            if (!_6679)
                            {
                                _6686 = _6662.y > 1.0;
                            }
                            else
                            {
                                _6686 = _6679;
                            }
                            bool _6693;
                            if (!_6686)
                            {
                                _6693 = _6662.z > 1.0;
                            }
                            else
                            {
                                _6693 = _6686;
                            }
                            if (_6693)
                            {
                                _10864 = 1.0;
                                break;
                            }
                            float _6699 = _6662.z;
                            float2 _6865 = _226._m22.xy * 0.5;
                            float2 _6870 = _226._m26[_6504].xy + (_6662.xy * _226._m23.zw);
                            float4 _6883 = float4(_226._m26[_6504].xy + _6865, (_226._m26[_6504].xy + _226._m23.zw) - _6865);
                            float _10863;
                            do
                            {
                                int _6909 = int(_226._m22.z);
                                if (_6909 <= 0)
                                {
                                    float2 _6919 = fast::clamp(_6870, _6883.xy, _6883.zw);
                                    _10863 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_6919, _6699).xy, _6699);
                                    break;
                                }
                                float2 _6932 = (_6870 / _226._m22.xy) + float2(0.5);
                                float2 _6933 = floor(_6932);
                                float2 _6938 = _6932 - _6933;
                                float2 _6941 = _6933 - float2(0.5);
                                bool _6945 = _6909 == 1;
                                if (_6945)
                                {
                                    float2 _6948 = _6938 * 2.0;
                                    _6893[0] = float2(3.0) - _6948;
                                    _6893[1] = float2(1.0) + _6948;
                                    _6894[0] = ((float2(2.0) - _6938) / _6893[0]) - float2(1.0);
                                    _6894[1] = (_6938 / _6893[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6975 = _6938 * 3.0;
                                    _6893[0] = float2(4.0) - _6975;
                                    _6893[1] = float2(7.0);
                                    _6893[2] = float2(1.0) + _6975;
                                    _6894[0] = ((float2(3.0) - (_6938 * 2.0)) / _6893[0]) - float2(2.0);
                                    _6894[1] = (float2(3.0) + _6938) / _6893[1];
                                    _6894[2] = (_6938 / _6893[2]) + float2(2.0);
                                }
                                int _11024 = _6945 ? 2 : 3;
                                int _10853;
                                float _10856;
                                _10856 = 0.0;
                                _10853 = 0;
                                float _10862;
                                for (; _10853 < _11024; _10856 = _10862, _10853++)
                                {
                                    _10862 = _10856;
                                    for (int _10859 = 0; _10859 < _11024; )
                                    {
                                        _10862 += ((_6893[_10859].x * _6893[_10853].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6941 + float2(_6894[_10859].x, _6894[_10853].y)), _6883.xy, _6883.zw), _6699).xy, _6699));
                                        _10859++;
                                        continue;
                                    }
                                }
                                _10863 = _10856 * (_6945 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10864 = _10863;
                            break;
                        }
                        uint _6709 = _6504 - _6605;
                        if (_6709 >= uint(_226._m21.w))
                        {
                            _10864 = 1.0;
                            break;
                        }
                        float _6730 = _226._m27[_6709].w * length(in.m_2308 - _226._m27[_6709].xyz);
                        float3 _6748 = ((in.m_2308 + (_3050 * (_6730 * _226._m25.x))) + (_6538 * (_6730 * _226._m25.y))) - _226._m27[_6709].xyz;
                        float3 _6750 = abs(_6748);
                        float _6752 = _6750.x;
                        float _6754 = _6750.y;
                        bool _6755 = _6752 >= _6754;
                        bool _6763;
                        if (_6755)
                        {
                            _6763 = _6752 >= _6750.z;
                        }
                        else
                        {
                            _6763 = _6755;
                        }
                        float _10838;
                        int _10840;
                        if (_6763)
                        {
                            _10840 = (_6748.x > 0.0) ? 0 : 1;
                            _10838 = _6752;
                        }
                        else
                        {
                            float _6775 = _6750.z;
                            bool _6776 = _6754 >= _6775;
                            int _10841;
                            if (_6776)
                            {
                                _10841 = (_6748.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10841 = (_6748.z > 0.0) ? 4 : 5;
                            }
                            _10840 = _10841;
                            _10838 = _6776 ? _6754 : _6775;
                        }
                        if (_10838 <= 0.0)
                        {
                            _10864 = 1.0;
                            break;
                        }
                        float2 _6813 = float2(dot(_6748, _904[_10840]), dot(_6748, _913[_10840])) / float2(_10838 * _226._m24.z);
                        float _6820 = _226._m28[_6709].z + (_226._m28[_6709].w / _10838);
                        if (_6820 > 1.0)
                        {
                            _10864 = 1.0;
                            break;
                        }
                        float2 _6838 = _226._m28[_6709].xy + (float2(float(spvSMod(_10840, 3)), float(_10840 / 3)) * _226._m24.xy);
                        float2 _7078 = _226._m22.xy * 0.5;
                        float2 _7083 = _6838 + (float2(0.5 + (0.5 * _6813.x), 0.5 - (0.5 * _6813.y)) * _226._m24.xy);
                        float4 _7096 = float4(_6838 + _7078, (_6838 + _226._m24.xy) - _7078);
                        float _10852;
                        do
                        {
                            int _7122 = int(_226._m22.z);
                            if (_7122 <= 0)
                            {
                                _10852 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_7083, _7096.xy, _7096.zw), _6820).xy, _6820);
                                break;
                            }
                            float2 _7145 = (_7083 / _226._m22.xy) + float2(0.5);
                            float2 _7146 = floor(_7145);
                            float2 _7151 = _7145 - _7146;
                            float2 _7154 = _7146 - float2(0.5);
                            bool _7158 = _7122 == 1;
                            if (_7158)
                            {
                                float2 _7161 = _7151 * 2.0;
                                _7106[0] = float2(3.0) - _7161;
                                _7106[1] = float2(1.0) + _7161;
                                _7107[0] = ((float2(2.0) - _7151) / _7106[0]) - float2(1.0);
                                _7107[1] = (_7151 / _7106[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7188 = _7151 * 3.0;
                                _7106[0] = float2(4.0) - _7188;
                                _7106[1] = float2(7.0);
                                _7106[2] = float2(1.0) + _7188;
                                _7107[0] = ((float2(3.0) - (_7151 * 2.0)) / _7106[0]) - float2(2.0);
                                _7107[1] = (float2(3.0) + _7151) / _7106[1];
                                _7107[2] = (_7151 / _7106[2]) + float2(2.0);
                            }
                            int _11027 = _7158 ? 2 : 3;
                            int _10842;
                            float _10845;
                            _10845 = 0.0;
                            _10842 = 0;
                            float _10851;
                            for (; _10842 < _11027; _10845 = _10851, _10842++)
                            {
                                _10851 = _10845;
                                for (int _10848 = 0; _10848 < _11027; )
                                {
                                    _10851 += ((_7106[_10848].x * _7106[_10842].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_7154 + float2(_7107[_10848].x, _7107[_10842].y)), _7096.xy, _7096.zw), _6820).xy, _6820));
                                    _10848++;
                                    continue;
                                }
                            }
                            _10852 = _10845 * (_7158 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10864 = _10852;
                        break;
                    } while(false);
                    _10918 = _6569 * _10864;
                }
                else
                {
                    _10918 = _6569;
                }
                float _3255 = dot(_10378, _6538);
                _3284 = _10687 + (((_10359 * fast::max(_3255, 0.0)) * _10918) + (_10918 * ((powr(fast::max(dot(_10378, fast::normalize(_6538 + _3039)), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3255))));
            }
            _10686 = _10687;
        }
        else
        {
            _10686 = _3203;
        }
        _10685 = _10686;
    }
    else
    {
        float4 _10231;
        if (_2694)
        {
            float4 _10215;
            if (_9546.x > 0.0)
            {
                _10215 = _3118.sample(_1263, _9565, gradient2d(_9584.xy, _9584.zw)) * _9546.x;
            }
            else
            {
                _10215 = float4(0.0);
            }
            float4 _10229;
            if (_9546.y > 0.0)
            {
                _10229 = _10215 + (_3118.sample(_1263, _9609, gradient2d(_9629.xy, _9629.zw)) * _9546.y);
            }
            else
            {
                _10229 = _10215;
            }
            float4 _10230;
            if (_9546.z > 0.0)
            {
                _10230 = _10229 + (_3118.sample(_1263, _9656, gradient2d(_9678.xy, _9678.zw)) * _9546.z);
            }
            else
            {
                _10230 = _10229;
            }
            _10231 = _10230;
        }
        else
        {
            _10231 = _3118.sample(_1263, _2690);
        }
        float _3311 = fast::clamp((_1613._m4.x * _10231.z) * in.m_3307.y, 0.0, 1.0);
        float _3322 = fast::clamp((_1613._m4.y * _10231.y) * in.m_3307.x, 0.04500000178813934326171875, 1.0);
        float _10350;
        float _10368;
        if (_10248 > 0.0)
        {
            _10368 = mix(_3311, _10307.y, _10248);
            _10350 = mix(_3322, fast::max(_10307.x, 0.04500000178813934326171875), _10248);
        }
        else
        {
            _10368 = _3311;
            _10350 = _3322;
        }
        float _3341 = _10350 * _10350;
        float3 _3346 = _10359 * (1.0 - _10368);
        float3 _3352 = mix(float3(0.039999999105930328369140625), _10359, float3(_10368));
        bool _3356 = _9698 > 0.0;
        float3 _10409;
        if (_3356)
        {
            float3 _3361 = dfdx(in.m_2308);
            float3 _3363 = dfdy(in.m_2308);
            float3 _3364 = cross(_3361, _3363);
            float3 _10410;
            if (dot(_3364, _3364) > 9.9999996826552253889678874634872e-21)
            {
                _10410 = fast::normalize((fast::normalize(_3364) * ((dot(_3364, _3039) < 0.0) ? (-1.0) : 1.0)) + (_10378 - _2803));
            }
            else
            {
                _10410 = _10378;
            }
            _10409 = _10410;
        }
        else
        {
            _10409 = _10378;
        }
        float _3390 = fast::max(dot(_10409, _3039), 9.9999997473787516355514526367188e-05);
        float _3399 = dot(_10409, _3032);
        float _3400 = fast::clamp(_3399, 0.0, 1.0);
        float _3405 = fast::clamp(dot(_10409, _3044), 0.0, 1.0);
        float _3410 = fast::clamp(dot(_3039, _3044), 0.0, 1.0);
        float _10413;
        float _10414;
        if (_3356)
        {
            _10414 = fast::max(_3390, 0.5);
            _10413 = fast::max(_3410, 0.5);
        }
        else
        {
            _10414 = _3390;
            _10413 = _3410;
        }
        float3 _7351 = float3(1.0) - _3352;
        float3 _7354 = _3352 + (_7351 * powr(1.0 - _10413, 5.0));
        float _7361 = _3341 * _3341;
        float _7366 = _7361 - 1.0;
        float _7368 = ((_3405 * _3405) * _7366) + 1.0;
        float _7388 = 1.0 - _7361;
        float _7392 = sqrt(((_10414 * _10414) * _7388) + _7361);
        float3 _3456 = (((((float3(1.0) - _7354) * _3346) * fast::clamp(dot(_10378, _3032), 0.0, 1.0)) + (((_7354 * ((_7361 / ((3.1415927410125732421875 * _7368) * _7368)) * (0.5 / fast::max((_3400 * _7392) + (_10414 * sqrt(((_3400 * _3400) * _7388) + _7361)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3400)) * _3081) * _10425;
        float3 _10541;
        if (_3356)
        {
            _10541 = _3456 + (((((_3346 * _3081) * _10425) * _9698) * fast::clamp(-_3399, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3039, _3032), 0.0, 1.0), 3.0))));
        }
        else
        {
            _10541 = _3456;
        }
        float3 _10463;
        float2 _10487;
        float3 _10499;
        if (_226._m29.x > 0.5)
        {
            float4 _7425 = _1367.sample(_1369, (((float2(_10414, _10350) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _7484 = (_226._m29.z * _10378.x) - (_226._m29.w * _10378.z);
            float _7497 = (_226._m29.w * _10378.x) + (_226._m29.z * _10378.z);
            float _7515 = 1.09254801273345947265625 * _7484;
            spvUnsafeArray<float, 9> _9136 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10378.y, 0.48860299587249755859375 * _7497, 0.48860299587249755859375 * _7484, _7515 * _10378.y, (1.09254801273345947265625 * _10378.y) * _7497, 0.3153919875621795654296875 * (((3.0 * _7497) * _7497) - 1.0), _7515 * _7497, 0.546274006366729736328125 * ((_7484 * _7484) - (_10378.y * _10378.y)) });
            spvUnsafeArray<float, 9> _7429 = _9136;
            float3 _10445;
            _10445 = float3(0.0);
            for (int _10444 = 0; _10444 < 9; )
            {
                _10445 += (_1261.read(uint2((int2(496, 256) + int2(_10444, 0))), 0).xyz * _7429[_10444]);
                _10444++;
                continue;
            }
            float3 _3508 = reflect(-_3039, _10409);
            float _7610 = _3508.x;
            float _7615 = _3508.z;
            float2 _7647 = float2((precise::atan2((_226._m29.z * _7610) - (_226._m29.w * _7615), -((_226._m29.w * _7610) + (_226._m29.z * _7615))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3508.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _7579 = _10350 * 5.0;
            int _7582 = min(int(_7579), 4);
            float2 _7668 = (_7647 * float2(_1323[_7582].zw)) - float2(0.5);
            float2 _7670 = floor(_7668);
            float2 _7673 = _7668 - _7670;
            int _7676 = int(_7670.x);
            int _7679 = int(_7670.y);
            int _10448;
            if (_7676 < 0)
            {
                _10448 = _7676 + _1323[_7582].z;
            }
            else
            {
                _10448 = _7676;
            }
            int _10449;
            if (_10448 >= _1323[_7582].z)
            {
                _10449 = _10448 - _1323[_7582].z;
            }
            else
            {
                _10449 = _10448;
            }
            int _7699 = _10449 + 1;
            int _11028 = (_7699 == _1323[_7582].z) ? 0 : _7699;
            int _7714 = min((_7679 + 1), (_1323[_7582].w - 1));
            int _7716 = max(_7679, 0);
            float3 _7769 = float3(_7673.x);
            int _7589 = _7582 + 1;
            float2 _7801 = (_7647 * float2(_1323[_7589].zw)) - float2(0.5);
            float2 _7803 = floor(_7801);
            float2 _7806 = _7801 - _7803;
            int _7809 = int(_7803.x);
            int _7812 = int(_7803.y);
            int _10455;
            if (_7809 < 0)
            {
                _10455 = _7809 + _1323[_7589].z;
            }
            else
            {
                _10455 = _7809;
            }
            int _10456;
            if (_10455 >= _1323[_7589].z)
            {
                _10456 = _10455 - _1323[_7589].z;
            }
            else
            {
                _10456 = _10455;
            }
            int _7832 = _10456 + 1;
            int _11029 = (_7832 == _1323[_7589].z) ? 0 : _7832;
            int _7847 = min((_7812 + 1), (_1323[_7589].w - 1));
            int _7849 = max(_7812, 0);
            float3 _7902 = float3(_7806.x);
            float3 _7604 = mix(mix(mix(_1261.read(uint2((_1323[_7582].xy + int2(_10449, _7716))), 0).xyz, _1261.read(uint2((_1323[_7582].xy + int2(_11028, _7716))), 0).xyz, _7769), mix(_1261.read(uint2((_1323[_7582].xy + int2(_10449, _7714))), 0).xyz, _1261.read(uint2((_1323[_7582].xy + int2(_11028, _7714))), 0).xyz, _7769), float3(_7673.y)), mix(mix(_1261.read(uint2((_1323[_7589].xy + int2(_10456, _7849))), 0).xyz, _1261.read(uint2((_1323[_7589].xy + int2(_11029, _7849))), 0).xyz, _7902), mix(_1261.read(uint2((_1323[_7589].xy + int2(_10456, _7847))), 0).xyz, _1261.read(uint2((_1323[_7589].xy + int2(_11029, _7847))), 0).xyz, _7902), float3(_7806.y)), float3(_7579 - float(_7582))) * _226._m29.y;
            _10499 = fast::max(_10445, float3(0.0)) * _226._m29.y;
            _10487 = _7425.xy;
            _10463 = _7604;
        }
        else
        {
            float4 _7920 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _10350) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _7922 = _7920.x;
            float3 _7957 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10378.y * 0.5) + 0.5)) * _226._m8.w;
            _10499 = _7957;
            _10487 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_7922 * _7922, exp2((-9.27999973297119140625) * _10414)) * _7922) + _7920.y)) + _7920.zw;
            _10463 = mix(mix(_226._m9.xyz, _226._m8.xyz, float3((reflect(-_3039, _10409).y * 0.5) + 0.5)) * _226._m8.w, _7957, float3(_10350));
        }
        bool _3540;
        if (_3085)
        {
            _3540 = _226._m33.z > 0.5;
        }
        else
        {
            _3540 = _3085;
        }
        float3 _10508;
        if (_3540)
        {
            float3 _10484;
            do
            {
                float _8036 = ((_226._m32.x * (1.0 - smoothstep(_226._m33.x * 0.5, _226._m33.x, abs(dot(_226._m31.xyz, in.m_2308) - _226._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3050, _226._m31.xyz))) * (1.0 - smoothstep(_226._m32.y * 0.5, _226._m32.y, _10350));
                if (_8036 <= 0.0)
                {
                    _10484 = _10463;
                    break;
                }
                float4 _8061 = _226._m30 * float4(in.m_2308 + ((_10378 - (_226._m31.xyz * dot(_10378, _226._m31.xyz))) * _226._m32.w), 1.0);
                float2 _8074 = ((float2(_8061.x, -_8061.y) / float2(_8061.w)) * 0.5) + float2(0.5);
                float _8078 = _226._m32.z * _10350;
                float3 _10482;
                float _10483;
                _10483 = 0.0;
                _10482 = float3(0.0);
                for (int _10481 = 0; _10481 < 12; )
                {
                    float _8085 = float(_10481);
                    float _8093 = _8085 * 2.3999631404876708984375;
                    float2 _8105 = _8074 + (float2(cos(_8093) * _226._m33.y, sin(_8093)) * (sqrt((_8085 + 0.5) * 0.083333335816860198974609375) * _8078));
                    float2 _8110 = fast::min(_8105, float2(1.0) - _8105);
                    float _8116 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_8110.x, _8110.y));
                    float4 _8124 = _2623.sample(_1263, fast::clamp(_8105, float2(0.0), float2(1.0)), level(0.0));
                    float3 _8126 = _8124.xyz;
                    _10483 += (_8124.w * _8116);
                    _10482 += ((_8126 / (float3(1.0) - fast::min(_8126, float3(0.99500000476837158203125)))) * _8116);
                    _10481++;
                    continue;
                }
                _10484 = mix(_10463, (_10482 * float3(0.083333335816860198974609375)) + (_10463 * (1.0 - (_10483 * 0.083333335816860198974609375))), float3(_8036));
                break;
            } while(false);
            _10508 = _10484;
        }
        else
        {
            _10508 = _10463;
        }
        float3 _3560 = (_3352 * _10487.x) + float3(_10487.y);
        float3 _3576 = _10541 + (((((float3(1.0) - _3560) * _3346) * _10499) + (_3560 * _10508)) * _10527);
        float3 _10688;
        if (_226._m13.w > 0.5)
        {
            float2 _8190 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _8218 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _8190.y) * _226._m13.x) + _8190.x);
            uint _8220 = _8218 >> uint(2);
            uint _8222 = _8218 & 3u;
            uint _8226 = _2438._m0[_8220][_8222] & 65535u;
            uint _8228 = _2438._m0[_8220][_8222] >> uint(16);
            float3 _10641;
            _10641 = _3576;
            float3 _3676;
            spvUnsafeArray<float2, 3> _8636;
            spvUnsafeArray<float2, 3> _8637;
            spvUnsafeArray<float2, 3> _8849;
            spvUnsafeArray<float2, 3> _8850;
            for (uint _10544 = _8226; _10544 < (_8226 + _8228); _10641 = _3676, _10544++)
            {
                uint _8234 = _10544 / 3u;
                uint _8247 = (_2459._m0[_8234 >> uint(2)][_8234 & 3u] >> ((_10544 - (_8234 * 3u)) * 10u)) & 1023u;
                float3 _8264 = _2301._m0[_8247].xyz - in.m_2308;
                float _8267 = dot(_8264, _8264);
                float _8271 = _8267 * _2301._m0[_8247].w;
                float _8276 = fast::clamp(1.0 - (_8271 * _8271), 0.0, 1.0);
                float3 _8281 = _8264 * rsqrt(fast::max(_8267, 9.9999999392252902907785028219223e-09));
                float _8299 = fast::clamp((dot(-_8281, _2343._m0[_8247].xyz) * _2335._m0[_8247].w) + _2343._m0[_8247].w, 0.0, 1.0);
                float3 _8312 = _2335._m0[_8247].xyz * ((((_8276 * _8276) * _8299) * _8299) / fast::max(_8267, 9.9999997473787516355514526367188e-05));
                float3 _10639;
                if (_3055)
                {
                    float _10571;
                    do
                    {
                        uint _8348 = uint(_226._m21.z);
                        if (_8247 < _8348)
                        {
                            float _8370 = _226._m26[_8247].z * fast::max((_226._m15[_8247] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _8394 = _226._m15[_8247] * float4((in.m_2308 + (_3050 * (_8370 * _226._m25.x))) + (_8281 * (_8370 * _226._m25.y)), 1.0);
                            float _8396 = _8394.w;
                            if (_8396 <= 0.0)
                            {
                                _10571 = 1.0;
                                break;
                            }
                            float3 _8405 = _8394.xyz / float3(_8396);
                            float _8407 = _8405.x;
                            bool _8408 = _8407 < 0.0;
                            bool _8415;
                            if (!_8408)
                            {
                                _8415 = _8407 > 1.0;
                            }
                            else
                            {
                                _8415 = _8408;
                            }
                            bool _8422;
                            if (!_8415)
                            {
                                _8422 = _8405.y < 0.0;
                            }
                            else
                            {
                                _8422 = _8415;
                            }
                            bool _8429;
                            if (!_8422)
                            {
                                _8429 = _8405.y > 1.0;
                            }
                            else
                            {
                                _8429 = _8422;
                            }
                            bool _8436;
                            if (!_8429)
                            {
                                _8436 = _8405.z > 1.0;
                            }
                            else
                            {
                                _8436 = _8429;
                            }
                            if (_8436)
                            {
                                _10571 = 1.0;
                                break;
                            }
                            float _8442 = _8405.z;
                            float2 _8608 = _226._m22.xy * 0.5;
                            float2 _8613 = _226._m26[_8247].xy + (_8405.xy * _226._m23.zw);
                            float4 _8626 = float4(_226._m26[_8247].xy + _8608, (_226._m26[_8247].xy + _226._m23.zw) - _8608);
                            float _10570;
                            do
                            {
                                int _8652 = int(_226._m22.z);
                                if (_8652 <= 0)
                                {
                                    float2 _8662 = fast::clamp(_8613, _8626.xy, _8626.zw);
                                    _10570 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_8662, _8442).xy, _8442);
                                    break;
                                }
                                float2 _8675 = (_8613 / _226._m22.xy) + float2(0.5);
                                float2 _8676 = floor(_8675);
                                float2 _8681 = _8675 - _8676;
                                float2 _8684 = _8676 - float2(0.5);
                                bool _8688 = _8652 == 1;
                                if (_8688)
                                {
                                    float2 _8691 = _8681 * 2.0;
                                    _8636[0] = float2(3.0) - _8691;
                                    _8636[1] = float2(1.0) + _8691;
                                    _8637[0] = ((float2(2.0) - _8681) / _8636[0]) - float2(1.0);
                                    _8637[1] = (_8681 / _8636[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8718 = _8681 * 3.0;
                                    _8636[0] = float2(4.0) - _8718;
                                    _8636[1] = float2(7.0);
                                    _8636[2] = float2(1.0) + _8718;
                                    _8637[0] = ((float2(3.0) - (_8681 * 2.0)) / _8636[0]) - float2(2.0);
                                    _8637[1] = (float2(3.0) + _8681) / _8636[1];
                                    _8637[2] = (_8681 / _8636[2]) + float2(2.0);
                                }
                                int _11031 = _8688 ? 2 : 3;
                                int _10560;
                                float _10563;
                                _10563 = 0.0;
                                _10560 = 0;
                                float _10569;
                                for (; _10560 < _11031; _10563 = _10569, _10560++)
                                {
                                    _10569 = _10563;
                                    for (int _10566 = 0; _10566 < _11031; )
                                    {
                                        _10569 += ((_8636[_10566].x * _8636[_10560].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8684 + float2(_8637[_10566].x, _8637[_10560].y)), _8626.xy, _8626.zw), _8442).xy, _8442));
                                        _10566++;
                                        continue;
                                    }
                                }
                                _10570 = _10563 * (_8688 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10571 = _10570;
                            break;
                        }
                        uint _8452 = _8247 - _8348;
                        if (_8452 >= uint(_226._m21.w))
                        {
                            _10571 = 1.0;
                            break;
                        }
                        float _8473 = _226._m27[_8452].w * length(in.m_2308 - _226._m27[_8452].xyz);
                        float3 _8491 = ((in.m_2308 + (_3050 * (_8473 * _226._m25.x))) + (_8281 * (_8473 * _226._m25.y))) - _226._m27[_8452].xyz;
                        float3 _8493 = abs(_8491);
                        float _8495 = _8493.x;
                        float _8497 = _8493.y;
                        bool _8498 = _8495 >= _8497;
                        bool _8506;
                        if (_8498)
                        {
                            _8506 = _8495 >= _8493.z;
                        }
                        else
                        {
                            _8506 = _8498;
                        }
                        float _10545;
                        int _10547;
                        if (_8506)
                        {
                            _10547 = (_8491.x > 0.0) ? 0 : 1;
                            _10545 = _8495;
                        }
                        else
                        {
                            float _8518 = _8493.z;
                            bool _8519 = _8497 >= _8518;
                            int _10548;
                            if (_8519)
                            {
                                _10548 = (_8491.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10548 = (_8491.z > 0.0) ? 4 : 5;
                            }
                            _10547 = _10548;
                            _10545 = _8519 ? _8497 : _8518;
                        }
                        if (_10545 <= 0.0)
                        {
                            _10571 = 1.0;
                            break;
                        }
                        float2 _8556 = float2(dot(_8491, _904[_10547]), dot(_8491, _913[_10547])) / float2(_10545 * _226._m24.z);
                        float _8563 = _226._m28[_8452].z + (_226._m28[_8452].w / _10545);
                        if (_8563 > 1.0)
                        {
                            _10571 = 1.0;
                            break;
                        }
                        float2 _8581 = _226._m28[_8452].xy + (float2(float(spvSMod(_10547, 3)), float(_10547 / 3)) * _226._m24.xy);
                        float2 _8821 = _226._m22.xy * 0.5;
                        float2 _8826 = _8581 + (float2(0.5 + (0.5 * _8556.x), 0.5 - (0.5 * _8556.y)) * _226._m24.xy);
                        float4 _8839 = float4(_8581 + _8821, (_8581 + _226._m24.xy) - _8821);
                        float _10559;
                        do
                        {
                            int _8865 = int(_226._m22.z);
                            if (_8865 <= 0)
                            {
                                _10559 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_8826, _8839.xy, _8839.zw), _8563).xy, _8563);
                                break;
                            }
                            float2 _8888 = (_8826 / _226._m22.xy) + float2(0.5);
                            float2 _8889 = floor(_8888);
                            float2 _8894 = _8888 - _8889;
                            float2 _8897 = _8889 - float2(0.5);
                            bool _8901 = _8865 == 1;
                            if (_8901)
                            {
                                float2 _8904 = _8894 * 2.0;
                                _8849[0] = float2(3.0) - _8904;
                                _8849[1] = float2(1.0) + _8904;
                                _8850[0] = ((float2(2.0) - _8894) / _8849[0]) - float2(1.0);
                                _8850[1] = (_8894 / _8849[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _8931 = _8894 * 3.0;
                                _8849[0] = float2(4.0) - _8931;
                                _8849[1] = float2(7.0);
                                _8849[2] = float2(1.0) + _8931;
                                _8850[0] = ((float2(3.0) - (_8894 * 2.0)) / _8849[0]) - float2(2.0);
                                _8850[1] = (float2(3.0) + _8894) / _8849[1];
                                _8850[2] = (_8894 / _8849[2]) + float2(2.0);
                            }
                            int _11034 = _8901 ? 2 : 3;
                            int _10549;
                            float _10552;
                            _10552 = 0.0;
                            _10549 = 0;
                            float _10558;
                            for (; _10549 < _11034; _10552 = _10558, _10549++)
                            {
                                _10558 = _10552;
                                for (int _10555 = 0; _10555 < _11034; )
                                {
                                    _10558 += ((_8849[_10555].x * _8849[_10549].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8897 + float2(_8850[_10555].x, _8850[_10549].y)), _8839.xy, _8839.zw), _8563).xy, _8563));
                                    _10555++;
                                    continue;
                                }
                            }
                            _10559 = _10552 * (_8901 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10571 = _10559;
                        break;
                    } while(false);
                    _10639 = _8312 * _10571;
                }
                else
                {
                    _10639 = _8312;
                }
                float3 _3628 = fast::normalize(_8281 + _3039);
                float _3633 = fast::clamp(dot(_10378, _8281), 0.0, 1.0);
                float _3638 = fast::clamp(dot(_10378, _3628), 0.0, 1.0);
                float3 _9036 = _3352 + (_7351 * powr(1.0 - fast::clamp(dot(_3039, _3628), 0.0, 1.0), 5.0));
                float _9050 = ((_3638 * _3638) * _7366) + 1.0;
                _3676 = _10641 + (((((float3(1.0) - _9036) * _3346) + ((_9036 * ((_7361 / ((3.1415927410125732421875 * _9050) * _9050)) * (0.5 / fast::max((_3633 * _7392) + (_10414 * sqrt(((_3633 * _3633) * _7388) + _7361)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3633) * _10639);
            }
            _10688 = _10641;
        }
        else
        {
            _10688 = _3576;
        }
        _10685 = _10688;
    }
    float4 _3693 = _3688.sample(_1263, _2690);
    float _3714 = -length(_3038);
    float _10730;
    if (_226._m9.w != 0.0)
    {
        float _3738 = _226._m9.w * (in.m_2308 - _226._m6.xyz).y;
        float _10727;
        if (abs(_3738) < 9.9999997473787516355514526367188e-05)
        {
            _10727 = 1.0 - (0.5 * _3738);
        }
        else
        {
            _10727 = (1.0 - exp(fast::min(-_3738, 60.0))) / _3738;
        }
        _10730 = 1.0 - exp((_3714 * (_226._m7.w * exp(fast::min((-_226._m9.w) * (_226._m6.y - _226._m6.w), 30.0)))) * _10727);
    }
    else
    {
        _10730 = 1.0 - exp(_3714 * _226._m7.w);
    }
    float3 _3789 = mix(mix(_10685, _10359, float3(_1613._m1.y)) + (((_1613._m5.xyz * _3693.xyz) * (float3(1.0) + in.m_3052.yzw)) * in.m_3307.z), _226._m7.xyz, float3(_10730));
    float3 _10731;
    if (_226._m33.w > 0.5)
    {
        _10731 = _3789 / (float3(1.0) + _3789);
    }
    else
    {
        _10731 = _3789;
    }
    out.m_3801 = float4(_10731, in.m_2709.w * in.m_2742.w);
    float2 _10837;
    do
    {
        if (in.m_3811.w <= 0.0)
        {
            _10837 = float2(0.0);
            break;
        }
        _10837 = ((in.m_3811.xy / float2(in.m_3811.w)) - (in.m_3810.xy / float2(in.m_3810.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3809 = _10837;
    return out;
}


// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 814a983796dfa4cd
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

struct _253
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

struct _1877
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

struct _2564
{
    float4 _m0[1024];
};

struct _2598
{
    float4 _m0[1024];
};

struct _2606
{
    float4 _m0[1024];
};

struct _2700
{
    uint4 _m0[1024];
};

struct _2721
{
    uint4 _m0[1024];
};

constant float3 _10854 = {};
constant float2 _10892 = {};
constant float4 _10907 = {};

constant spvUnsafeArray<float3, 4> _850 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1167 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1176 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1589 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4065 [[color(0)]];
    float2 m_4073 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2573 [[user(locn0)]];
    float3 m_1949 [[user(locn1)]];
    float2 m_2940 [[user(locn2)]];
    float4 m_2973 [[user(locn3)]];
    float3 m_1983 [[user(locn4)]];
    float4 m_3316 [[user(locn5)]];
    float4 m_4074 [[user(locn6)]];
    float4 m_4075 [[user(locn7)]];
    float4 m_1954 [[user(locn8)]];
    float4 m_3006 [[user(locn9)]];
    float4 m_3571 [[user(locn10)]];
    float3 m_2091 [[user(locn11)]];
    float3 m_2093 [[user(locn12)]];
    float3 m_2095 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1877& _1879 [[buffer(2)]], constant _2564& _2566 [[buffer(3)]], constant _2598& _2600 [[buffer(4)]], constant _2606& _2608 [[buffer(5)]], constant _2700& _2702 [[buffer(6)]], constant _2721& _2723 [[buffer(7)]], constant _253& _255 [[buffer(15)]], texture2d<float> _275 [[texture(0)]], texture2d<float> _2964 [[texture(1)]], texture2d<float> _3382 [[texture(2)]], texture2d<float> _2348 [[texture(3)]], texture2d<float> _2887 [[texture(4)]], texture2d<float> _3952 [[texture(5)]], texture2d<float> _1527 [[texture(6)]], texture2d<float> _1633 [[texture(7)]], sampler _275Smplr [[sampler(0)]], sampler _1529 [[sampler(1)]], sampler _1635 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2954 = float2(dot(_1879._m2.xy, in.m_2940) + _1879._m2.z, dot(_1879._m3.xy, in.m_2940) + _1879._m3.z);
    bool _2958 = _1879._m7.x > 0.0;
    float4 _10823;
    float3 _10841;
    float3 _10861;
    float2 _10880;
    float4 _10899;
    float2 _10924;
    float4 _10944;
    float2 _10971;
    float4 _10993;
    if (_2958)
    {
        float3 _4197 = fast::normalize(transpose(float3x3(in.m_2091, in.m_2093, in.m_2095)) * fast::normalize(in.m_1949));
        float3 _4203 = fast::max(abs(_4197) - float3(0.5), float3(0.0));
        float3 _4206 = _4203 * _4203;
        float3 _4218 = _4206 / float3(fast::max((_4206.x + _4206.y) + _4206.z, 9.9999999392252902907785028219223e-09));
        float3 _4221 = in.m_1983 * _1879._m7.x;
        float3 _4223 = dfdx(in.m_1983);
        float3 _4225 = _4223 * _1879._m7.x;
        float3 _4227 = dfdy(in.m_1983);
        float3 _4229 = _4227 * _1879._m7.x;
        bool _4288 = (_1879._m7.y > 0.5) && (_1879._m7.y < 1.5);
        float2 _10811;
        if (_4288)
        {
            _10811 = _4221.yz;
        }
        else
        {
            _10811 = float2(_4221.z, -_4221.y);
        }
        float2 _4237 = _10811 + _1879._m7.zw;
        bool _4305 = _1879._m7.y > 1.5;
        float2 _10812;
        if (_4305)
        {
            _10812 = _4221.zx;
        }
        else
        {
            _10812 = _4221.xz;
        }
        float2 _4242 = _10812 + _1879._m7.zw;
        float2 _10813;
        if (_4288)
        {
            _10813 = _4221.yx;
        }
        else
        {
            _10813 = float2(_4221.x, -_4221.y);
        }
        float2 _4247 = _10813 + _1879._m7.zw;
        float2 _10814;
        if (_4288)
        {
            _10814 = _4225.yz;
        }
        else
        {
            _10814 = float2(_4225.z, -_4225.y);
        }
        float2 _10815;
        if (_4288)
        {
            _10815 = _4229.yz;
        }
        else
        {
            _10815 = float2(_4229.z, -_4229.y);
        }
        float4 _4258 = float4(_10814, _10815);
        float2 _10816;
        if (_4305)
        {
            _10816 = _4225.zx;
        }
        else
        {
            _10816 = _4225.xz;
        }
        float2 _10817;
        if (_4305)
        {
            _10817 = _4229.zx;
        }
        else
        {
            _10817 = _4229.xz;
        }
        float4 _4269 = float4(_10816, _10817);
        float2 _10818;
        if (_4288)
        {
            _10818 = _4225.yx;
        }
        else
        {
            _10818 = float2(_4225.x, -_4225.y);
        }
        float2 _10819;
        if (_4288)
        {
            _10819 = _4229.yx;
        }
        else
        {
            _10819 = float2(_4229.x, -_4229.y);
        }
        float4 _4280 = float4(_10818, _10819);
        float _4444 = _4218.x;
        float4 _10820;
        if (_4444 > 0.0)
        {
            _10820 = _2964.sample(_1529, _4237, gradient2d(_4258.xy, _4258.zw)) * _4444;
        }
        else
        {
            _10820 = float4(0.0);
        }
        float _4463 = _4218.y;
        float4 _10821;
        if (_4463 > 0.0)
        {
            _10821 = _10820 + (_2964.sample(_1529, _4242, gradient2d(_4269.xy, _4269.zw)) * _4463);
        }
        else
        {
            _10821 = _10820;
        }
        float _4482 = _4218.z;
        float4 _10822;
        if (_4482 > 0.0)
        {
            _10822 = _10821 + (_2964.sample(_1529, _4247, gradient2d(_4280.xy, _4280.zw)) * _4482);
        }
        else
        {
            _10822 = _10821;
        }
        _10993 = _4280;
        _10971 = _4247;
        _10944 = _4269;
        _10924 = _4242;
        _10899 = _4258;
        _10880 = _4237;
        _10861 = _4218;
        _10841 = _4197;
        _10823 = _10822;
    }
    else
    {
        _10993 = _10907;
        _10971 = _10892;
        _10944 = _10907;
        _10924 = _10892;
        _10899 = _10907;
        _10880 = _10892;
        _10861 = _10854;
        _10841 = _10854;
        _10823 = _2964.sample(_1529, _2954);
    }
    if ((_1879._m0.w * _10823.w) < _1879._m6.x)
    {
        discard_fragment();
    }
    float3 _3010 = ((in.m_2973.xyz * _1879._m0.xyz) * _10823.xyz) * in.m_3006.xyz;
    float3 _10826;
    if (_1879._m1.x > 0.5)
    {
        float2 _3025 = floor(in.m_2573.xz * float2(0.5));
        _10826 = _3010 * ((mod(abs(_3025.x + _3025.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _10826 = _3010;
    }
    float3 _11136;
    float _11645;
    float2 _11710;
    if (_1879._m3.w > 0.5)
    {
        float3 _4559;
        float2 _4566;
        float _10824;
        do
        {
            float3 _4530 = float4(_1879._m2.w, _1879._m3.w, 0.0, 0.0).xyy;
            float3 _4533 = floor(_4530 * float3(1.52587890625e-05));
            float3 _4538 = _4530 - (_4533 * 65536.0);
            float3 _4541 = floor(_4538 * float3(0.00390625));
            float3 _4549 = _4538 - (_4541 * 256.0);
            _4559 = (float3(_4549.x, _4541.x, _4533.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4566 = float2(_4549.y, _4541.y) * float2(0.0039215688593685626983642578125);
            float _4569 = _4533.y - 128.0;
            float _4575 = floor(_4569 * 0.03125) * 0.3333333432674407958984375;
            float3 _4581 = fast::normalize(in.m_1949);
            float _4585 = dot(_4581, in.m_1954.xyz);
            float _4597 = (_4585 / fast::max(length(in.m_1954.xyz - (_4581 * _4585)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4597) < (-2.0))
            {
                _10824 = 0.0;
                break;
            }
            float3 _4605 = in.m_1983 * (4.0 * exp2(mod(_4569, 32.0) * 0.3333333432674407958984375));
            float3 _4649 = floor(_4605);
            float3 _4652 = _4605 - _4649;
            float3 _4660 = (_4652 * _4652) * (float3(3.0) - (_4652 * 2.0));
            uint3 _4727 = uint3(int3(_4649));
            uint _4740 = (((_4727.x * 1597334677u) ^ (_4727.y * 3812015801u)) ^ (_4727.z * 2798796415u)) * 1597334677u;
            uint3 _4755 = uint3(int3(_4649 + float3(1.0, 0.0, 0.0)));
            uint _4768 = (((_4755.x * 1597334677u) ^ (_4755.y * 3812015801u)) ^ (_4755.z * 2798796415u)) * 1597334677u;
            float _4669 = _4660.x;
            uint3 _4783 = uint3(int3(_4649 + float3(0.0, 1.0, 0.0)));
            uint _4796 = (((_4783.x * 1597334677u) ^ (_4783.y * 3812015801u)) ^ (_4783.z * 2798796415u)) * 1597334677u;
            uint3 _4811 = uint3(int3(_4649 + float3(1.0, 1.0, 0.0)));
            uint _4824 = (((_4811.x * 1597334677u) ^ (_4811.y * 3812015801u)) ^ (_4811.z * 2798796415u)) * 1597334677u;
            float _4685 = _4660.y;
            uint3 _4839 = uint3(int3(_4649 + float3(0.0, 0.0, 1.0)));
            uint _4852 = (((_4839.x * 1597334677u) ^ (_4839.y * 3812015801u)) ^ (_4839.z * 2798796415u)) * 1597334677u;
            uint3 _4867 = uint3(int3(_4649 + float3(1.0, 0.0, 1.0)));
            uint _4880 = (((_4867.x * 1597334677u) ^ (_4867.y * 3812015801u)) ^ (_4867.z * 2798796415u)) * 1597334677u;
            uint3 _4895 = uint3(int3(_4649 + float3(0.0, 1.0, 1.0)));
            uint _4908 = (((_4895.x * 1597334677u) ^ (_4895.y * 3812015801u)) ^ (_4895.z * 2798796415u)) * 1597334677u;
            uint3 _4923 = uint3(int3(_4649 + float3(1.0)));
            uint _4936 = (((_4923.x * 1597334677u) ^ (_4923.y * 3812015801u)) ^ (_4923.z * 2798796415u)) * 1597334677u;
            float3 _4611 = (_4605 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4962 = floor(_4611);
            float3 _4965 = _4611 - _4962;
            float3 _4973 = (_4965 * _4965) * (float3(3.0) - (_4965 * 2.0));
            uint3 _5040 = uint3(int3(_4962));
            uint _5053 = (((_5040.x * 1597334677u) ^ (_5040.y * 3812015801u)) ^ (_5040.z * 2798796415u)) * 1597334677u;
            uint3 _5068 = uint3(int3(_4962 + float3(1.0, 0.0, 0.0)));
            uint _5081 = (((_5068.x * 1597334677u) ^ (_5068.y * 3812015801u)) ^ (_5068.z * 2798796415u)) * 1597334677u;
            float _4982 = _4973.x;
            uint3 _5096 = uint3(int3(_4962 + float3(0.0, 1.0, 0.0)));
            uint _5109 = (((_5096.x * 1597334677u) ^ (_5096.y * 3812015801u)) ^ (_5096.z * 2798796415u)) * 1597334677u;
            uint3 _5124 = uint3(int3(_4962 + float3(1.0, 1.0, 0.0)));
            uint _5137 = (((_5124.x * 1597334677u) ^ (_5124.y * 3812015801u)) ^ (_5124.z * 2798796415u)) * 1597334677u;
            float _4998 = _4973.y;
            uint3 _5152 = uint3(int3(_4962 + float3(0.0, 0.0, 1.0)));
            uint _5165 = (((_5152.x * 1597334677u) ^ (_5152.y * 3812015801u)) ^ (_5152.z * 2798796415u)) * 1597334677u;
            uint3 _5180 = uint3(int3(_4962 + float3(1.0, 0.0, 1.0)));
            uint _5193 = (((_5180.x * 1597334677u) ^ (_5180.y * 3812015801u)) ^ (_5180.z * 2798796415u)) * 1597334677u;
            uint3 _5208 = uint3(int3(_4962 + float3(0.0, 1.0, 1.0)));
            uint _5221 = (((_5208.x * 1597334677u) ^ (_5208.y * 3812015801u)) ^ (_5208.z * 2798796415u)) * 1597334677u;
            uint3 _5236 = uint3(int3(_4962 + float3(1.0)));
            uint _5249 = (((_5236.x * 1597334677u) ^ (_5236.y * 3812015801u)) ^ (_5236.z * 2798796415u)) * 1597334677u;
            float _4616 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4575);
            float _4620 = ((mix(mix(mix(float((_4740 ^ (_4740 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4768 ^ (_4768 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4669), mix(float((_4796 ^ (_4796 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4824 ^ (_4824 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4669), _4685), mix(mix(float((_4852 ^ (_4852 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4880 ^ (_4880 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4669), mix(float((_4908 ^ (_4908 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4936 ^ (_4936 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4669), _4685), _4660.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5053 ^ (_5053 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5081 ^ (_5081 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4982), mix(float((_5109 ^ (_5109 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5137 ^ (_5137 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4982), _4998), mix(mix(float((_5165 ^ (_5165 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5193 ^ (_5193 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4982), mix(float((_5221 ^ (_5221 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5249 ^ (_5249 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4982), _4998), _4973.z) * 0.3499999940395355224609375)) - 0.5;
            _10824 = smoothstep(-_4616, _4616, (_4597 + (-24.450000762939453125)) + (_4620 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4575)));
            break;
        } while(false);
        _11710 = _4566;
        _11645 = _10824;
        _11136 = mix(_10826, (in.m_2973.xyz * _4559) * mix(float3(1.0), _10823.xyz * 2.0, float3(0.5)), float3(_10824));
    }
    else
    {
        _11710 = float2(0.0);
        _11645 = 0.0;
        _11136 = _10826;
    }
    float3 _3067 = fast::normalize(in.m_1949);
    bool _3071 = _1879._m6.w < (-0.5);
    float3 _10830;
    float3 _10838;
    float4 _11537;
    if (_3071)
    {
        float4 _3081 = _2887.sample(_1529, in.m_2940);
        float3 _3091 = in.m_1954.xyz - (_3067 * dot(_3067, in.m_1954.xyz));
        float3 _10829;
        if (dot(_3091, _3091) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3100 = fast::normalize(_3091);
            _10829 = fast::normalize(((_3100 * ((_3081.x * 2.0) - 1.0)) + ((cross(_3067, _3100) * ((in.m_1954.w < 0.0) ? (-1.0) : 1.0)) * ((_3081.y * 2.0) - 1.0))) + (_3067 * ((_3081.z * 2.0) - 1.0)));
        }
        else
        {
            _10829 = _3067;
        }
        float3 _10856;
        if (_2958)
        {
            _10856 = fast::normalize(transpose(float3x3(in.m_2091, in.m_2093, in.m_2095)) * _10829);
        }
        else
        {
            _10856 = _10841;
        }
        _11537 = _3081;
        _10838 = _10856;
        _10830 = _10829;
    }
    else
    {
        _11537 = float4(0.5, 0.5, 1.0, 1.0);
        _10838 = _10841;
        _10830 = _3067;
    }
    bool _3156 = _1879._m6.y > 0.5;
    float3 _11016;
    if (_3156 && _2958)
    {
        bool _5296 = (_1879._m7.y > 0.5) && (_1879._m7.y < 1.5);
        float3 _5299 = sign(_10838 + float3(9.9999999747524270787835121154785e-07));
        float3 _10962;
        if (_10861.x > 0.0)
        {
            bool3 _5305 = bool3(_5296);
            float3 _5306 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5305);
            float3 _5309 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5305);
            float3 _5314 = float3(_5299.x, 0.0, 0.0);
            float4 _5427 = _2348.sample(_1529, _10880, gradient2d(_10899.xy, _10899.zw));
            float3 _10912;
            if (_1879._m6.z > 0.5)
            {
                float2 _10911;
                if (_1879._m6.z > 1.5)
                {
                    _10911 = _5427.xw;
                }
                else
                {
                    _10911 = _5427.xy;
                }
                float2 _5489 = (_10911 * 2.0) - float2(1.0);
                _10912 = float3(_5489, sqrt(fast::clamp(1.0 - dot(_5489, _5489), 0.0, 1.0)));
            }
            else
            {
                _10912 = (_5427.xyz * 2.0) - float3(1.0);
            }
            float2 _5511 = _10912.xy * _1879._m4.z;
            float3 _10535 = _10912;
            _10535.x = _5511.x;
            _10535.y = _5511.y;
            float3 _5439 = float3(dot(_10838, _5306), dot(_10838, _5309), dot(_10838, _5314)) + float3(0.0, 0.0, 1.0);
            float3 _5441 = _10535 * float3(-1.0, -1.0, 1.0);
            float3 _5452 = ((_5439 * dot(_5439, _5441)) / float3(_5439.z)) - _5441;
            _10962 = (((_5306 * _5452.x) + (_5309 * _5452.y)) + (_5314 * _5452.z)) * _10861.x;
        }
        else
        {
            _10962 = float3(0.0);
        }
        float3 _11011;
        if (_10861.y > 0.0)
        {
            bool3 _5330 = bool3(_1879._m7.y > 1.5);
            float3 _5331 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5330);
            float3 _5335 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5330);
            float3 _5340 = float3(0.0, _5299.y, 0.0);
            float4 _5532 = _2348.sample(_1529, _10924, gradient2d(_10944.xy, _10944.zw));
            float3 _10956;
            if (_1879._m6.z > 0.5)
            {
                float2 _10955;
                if (_1879._m6.z > 1.5)
                {
                    _10955 = _5532.xw;
                }
                else
                {
                    _10955 = _5532.xy;
                }
                float2 _5594 = (_10955 * 2.0) - float2(1.0);
                _10956 = float3(_5594, sqrt(fast::clamp(1.0 - dot(_5594, _5594), 0.0, 1.0)));
            }
            else
            {
                _10956 = (_5532.xyz * 2.0) - float3(1.0);
            }
            float2 _5616 = _10956.xy * _1879._m4.z;
            float3 _10546 = _10956;
            _10546.x = _5616.x;
            _10546.y = _5616.y;
            float3 _5544 = float3(dot(_10838, _5331), dot(_10838, _5335), dot(_10838, _5340)) + float3(0.0, 0.0, 1.0);
            float3 _5546 = _10546 * float3(-1.0, -1.0, 1.0);
            float3 _5557 = ((_5544 * dot(_5544, _5546)) / float3(_5544.z)) - _5546;
            _11011 = _10962 + ((((_5331 * _5557.x) + (_5335 * _5557.y)) + (_5340 * _5557.z)) * _10861.y);
        }
        else
        {
            _11011 = _10962;
        }
        float3 _11012;
        if (_10861.z > 0.0)
        {
            bool3 _5355 = bool3(_5296);
            float3 _5356 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5355);
            float3 _5359 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5355);
            float3 _5364 = float3(0.0, 0.0, _5299.z);
            float4 _5637 = _2348.sample(_1529, _10971, gradient2d(_10993.xy, _10993.zw));
            float3 _11005;
            if (_1879._m6.z > 0.5)
            {
                float2 _11004;
                if (_1879._m6.z > 1.5)
                {
                    _11004 = _5637.xw;
                }
                else
                {
                    _11004 = _5637.xy;
                }
                float2 _5699 = (_11004 * 2.0) - float2(1.0);
                _11005 = float3(_5699, sqrt(fast::clamp(1.0 - dot(_5699, _5699), 0.0, 1.0)));
            }
            else
            {
                _11005 = (_5637.xyz * 2.0) - float3(1.0);
            }
            float2 _5721 = _11005.xy * _1879._m4.z;
            float3 _10557 = _11005;
            _10557.x = _5721.x;
            _10557.y = _5721.y;
            float3 _5649 = float3(dot(_10838, _5356), dot(_10838, _5359), dot(_10838, _5364)) + float3(0.0, 0.0, 1.0);
            float3 _5651 = _10557 * float3(-1.0, -1.0, 1.0);
            float3 _5662 = ((_5649 * dot(_5649, _5651)) / float3(_5649.z)) - _5651;
            _11012 = _11011 + ((((_5356 * _5662.x) + (_5359 * _5662.y)) + (_5364 * _5662.z)) * _10861.z);
        }
        else
        {
            _11012 = _11011;
        }
        float3 _5385 = cross(in.m_2091, in.m_2093);
        _11016 = fast::normalize((float3x3(cross(in.m_2093, in.m_2095), cross(in.m_2095, in.m_2091), _5385) * _11012) * ((dot(_5385, in.m_2095) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11017;
        if (_3156)
        {
            float3 _3177 = in.m_1954.xyz - (_10830 * dot(_10830, in.m_1954.xyz));
            float3 _11018;
            if (dot(_3177, _3177) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3185 = fast::normalize(_3177);
                float4 _3200 = _2348.sample(_1529, _2954);
                float3 _10833;
                if (_1879._m6.z > 0.5)
                {
                    float2 _10832;
                    if (_1879._m6.z > 1.5)
                    {
                        _10832 = _3200.xw;
                    }
                    else
                    {
                        _10832 = _3200.xy;
                    }
                    float2 _3221 = (_10832 * 2.0) - float2(1.0);
                    _10833 = float3(_3221, sqrt(fast::clamp(1.0 - dot(_3221, _3221), 0.0, 1.0)));
                }
                else
                {
                    _10833 = (_3200.xyz * 2.0) - float3(1.0);
                }
                float2 _3243 = _10833.xy * _1879._m4.z;
                _11018 = fast::normalize(((_3185 * _3243.x) + ((cross(_10830, _3185) * ((in.m_1954.w < 0.0) ? (-1.0) : 1.0)) * _3243.y)) + (_10830 * _10833.z));
            }
            else
            {
                _11018 = _10830;
            }
            _11017 = _11018;
        }
        else
        {
            _11017 = _10830;
        }
        _11016 = _11017;
    }
    bool _3266 = _1879._m5.w > 0.5;
    float _11013;
    if (_3266)
    {
        _11013 = fast::clamp(_1879._m1.z, 0.0, 1.0);
    }
    else
    {
        _11013 = 0.0;
    }
    bool _3284;
    if (_3266)
    {
        _3284 = !gl_FrontFacing;
    }
    else
    {
        _3284 = _3266;
    }
    float3 _11787;
    if (_3284 && (_11013 <= 0.0))
    {
        _11787 = -_11016;
    }
    else
    {
        _11787 = _11016;
    }
    float3 _3296 = fast::normalize(_255._m4.xyz);
    float3 _3302 = _255._m6.xyz - in.m_2573;
    float3 _3303 = fast::normalize(_3302);
    float3 _3308 = fast::normalize(_3296 + _3303);
    float3 _3314 = _3067 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3319 = in.m_3316.x > 0.5;
    float3 _11768;
    float _11840;
    if ((_255._m5.w > 0.5) && _3319)
    {
        float _11096;
        float3 _11097;
        do
        {
            int _5755 = int(_255._m21.x);
            float _5763 = dot(_255._m20.xyz, in.m_2573) + _255._m20.w;
            int _11019;
            _11019 = 0;
            for (;;)
            {
                bool _5769 = _11019 < (_5755 - 1);
                bool _5777;
                if (_5769)
                {
                    _5777 = _5763 > _255._m16[_11019];
                }
                else
                {
                    _5777 = _5769;
                }
                if (_5777)
                {
                    _11019++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5763 > _255._m16[_11019])
            {
                _11097 = float3(1.0);
                _11096 = 1.0;
                break;
            }
            float _5898;
            bool _5899;
            float _5795 = dot(_3314, _3296);
            float _5801 = sqrt(fast::max(1.0 - (_5795 * _5795), 0.0));
            float _11021;
            do
            {
                _5898 = _255._m25.z;
                _5899 = _5898 <= 0.0;
                if (_5899)
                {
                    _11021 = _255._m22.z;
                    break;
                }
                _11021 = fast::max(_255._m25.w * (length(float3(_255._m14[_11019][0].x, _255._m14[_11019][1].x, _255._m14[_11019][2].x)) / length(float3(_255._m14[0][0].x, _255._m14[0][1].x, _255._m14[0][2].x))), fast::min(_255._m25.w, 1.0));
                break;
            } while(false);
            float _11039;
            do
            {
                float4 _5956 = _255._m14[_11019] * float4(in.m_2573 + (_3314 * (_255._m18[_11019] * (1.0 + (_11021 * _5801)))), 1.0);
                float _5959 = _5956.x;
                bool _5960 = _5959 < 0.0;
                bool _5967;
                if (!_5960)
                {
                    _5967 = _5959 > 1.0;
                }
                else
                {
                    _5967 = _5960;
                }
                bool _5974;
                if (!_5967)
                {
                    _5974 = _5956.y < 0.0;
                }
                else
                {
                    _5974 = _5967;
                }
                bool _5981;
                if (!_5974)
                {
                    _5981 = _5956.y > 1.0;
                }
                else
                {
                    _5981 = _5974;
                }
                if (_5981)
                {
                    _11039 = 1.0;
                    break;
                }
                float2 _5994 = float2(float(_11019 & 1), float(_11019 >> 1)) * _255._m23.xy;
                float _6001 = fast::min(_5956.z, 1.0) - _255._m19[_11019];
                float2 _6024 = _5994 + (_5956.xy * _255._m23.xy);
                float2 _6037 = _255._m22.xy * 0.5;
                float4 _6050 = float4(_5994 + _6037, (_5994 + _255._m23.xy) - _6037);
                float _11037;
                do
                {
                    int _6067 = int(_5898);
                    if (_6067 > 0)
                    {
                        float2 _6101 = _255._m22.xy * _11021;
                        float _6103 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6111 = 1.0 / float(_6067);
                        float _11035;
                        float _11036;
                        float2 _11038;
                        _11038 = float2(cos(_6103), sin(_6103));
                        _11036 = 0.0;
                        _11035 = 0.0;
                        for (int _11034 = 0; _11034 < _6067; )
                        {
                            float _6122 = (float(_11034) + 0.5) * _6111;
                            float _6129 = 1.0 - (0.5 * _6122);
                            float2 _6139 = fast::clamp(_6024 + ((_11038 * sqrt(_6122)) * _6101), _6050.xy, _6050.zw);
                            _11038 = float2((_11038.x * (-0.7373688220977783203125)) - (_11038.y * 0.675490319728851318359375), (_11038.x * 0.675490319728851318359375) + (_11038.y * (-0.7373688220977783203125)));
                            _11036 += _6129;
                            _11035 += (_6129 * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6139, _6001).xy, _6001));
                            _11034++;
                            continue;
                        }
                        _11037 = _11035 / _11036;
                        break;
                    }
                    float _11033;
                    do
                    {
                        int _6208 = int(_255._m22.z);
                        if (_6208 <= 0)
                        {
                            _11033 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_6024, _6050.xy, _6050.zw), _6001).xy, _6001);
                            break;
                        }
                        float2 _6231 = (_6024 / _255._m22.xy) + float2(0.5);
                        float2 _6232 = floor(_6231);
                        float2 _6237 = _6231 - _6232;
                        float2 _6240 = _6232 - float2(0.5);
                        bool _6244 = _6208 == 1;
                        spvUnsafeArray<float2, 3> _6192;
                        spvUnsafeArray<float2, 3> _6193;
                        if (_6244)
                        {
                            float2 _6247 = _6237 * 2.0;
                            _6192[0] = float2(3.0) - _6247;
                            _6192[1] = float2(1.0) + _6247;
                            _6193[0] = ((float2(2.0) - _6237) / _6192[0]) - float2(1.0);
                            _6193[1] = (_6237 / _6192[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6274 = _6237 * 3.0;
                            _6192[0] = float2(4.0) - _6274;
                            _6192[1] = float2(7.0);
                            _6192[2] = float2(1.0) + _6274;
                            _6193[0] = ((float2(3.0) - (_6237 * 2.0)) / _6192[0]) - float2(2.0);
                            _6193[1] = (float2(3.0) + _6237) / _6192[1];
                            _6193[2] = (_6237 / _6192[2]) + float2(2.0);
                        }
                        int _12512 = _6244 ? 2 : 3;
                        int _11023;
                        float _11026;
                        _11026 = 0.0;
                        _11023 = 0;
                        float _11032;
                        for (; _11023 < _12512; _11026 = _11032, _11023++)
                        {
                            _11032 = _11026;
                            for (int _11029 = 0; _11029 < _12512; )
                            {
                                float2 _6336 = fast::clamp(_255._m22.xy * (_6240 + float2(_6193[_11029].x, _6193[_11023].y)), _6050.xy, _6050.zw);
                                _11032 += ((_6192[_11029].x * _6192[_11023].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6336, _6001).xy, _6001));
                                _11029++;
                                continue;
                            }
                        }
                        _11033 = _11026 * (_6244 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11037 = _11033;
                    break;
                } while(false);
                _11039 = _11037;
                break;
            } while(false);
            float3 _11091;
            float _11094;
            if (_5763 > _255._m17[_11019])
            {
                float _5837 = (_5763 - _255._m17[_11019]) / (_255._m16[_11019] - _255._m17[_11019]);
                int _5839 = _11019 + 1;
                float3 _11092;
                float _11095;
                if (_5839 < _5755)
                {
                    float _11050;
                    do
                    {
                        if (_5899)
                        {
                            _11050 = _255._m22.z;
                            break;
                        }
                        _11050 = fast::max(_255._m25.w * (length(float3(_255._m14[_5839][0].x, _255._m14[_5839][1].x, _255._m14[_5839][2].x)) / length(float3(_255._m14[0][0].x, _255._m14[0][1].x, _255._m14[0][2].x))), fast::min(_255._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11069;
                    do
                    {
                        float4 _6435 = _255._m14[_5839] * float4(in.m_2573 + (_3314 * (_255._m18[_5839] * (1.0 + (_11050 * _5801)))), 1.0);
                        float _6438 = _6435.x;
                        bool _6439 = _6438 < 0.0;
                        bool _6446;
                        if (!_6439)
                        {
                            _6446 = _6438 > 1.0;
                        }
                        else
                        {
                            _6446 = _6439;
                        }
                        bool _6453;
                        if (!_6446)
                        {
                            _6453 = _6435.y < 0.0;
                        }
                        else
                        {
                            _6453 = _6446;
                        }
                        bool _6460;
                        if (!_6453)
                        {
                            _6460 = _6435.y > 1.0;
                        }
                        else
                        {
                            _6460 = _6453;
                        }
                        if (_6460)
                        {
                            _11069 = 1.0;
                            break;
                        }
                        float2 _6473 = float2(float(_5839 & 1), float(_5839 >> 1)) * _255._m23.xy;
                        float _6480 = fast::min(_6435.z, 1.0) - _255._m19[_5839];
                        float2 _6503 = _6473 + (_6435.xy * _255._m23.xy);
                        float2 _6516 = _255._m22.xy * 0.5;
                        float4 _6529 = float4(_6473 + _6516, (_6473 + _255._m23.xy) - _6516);
                        float _11067;
                        do
                        {
                            int _6546 = int(_5898);
                            if (_6546 > 0)
                            {
                                float2 _6580 = _255._m22.xy * _11050;
                                float _6582 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6590 = 1.0 / float(_6546);
                                float _11065;
                                float _11066;
                                float2 _11068;
                                _11068 = float2(cos(_6582), sin(_6582));
                                _11066 = 0.0;
                                _11065 = 0.0;
                                for (int _11064 = 0; _11064 < _6546; )
                                {
                                    float _6601 = (float(_11064) + 0.5) * _6590;
                                    float _6608 = 1.0 - (0.5 * _6601);
                                    float2 _6618 = fast::clamp(_6503 + ((_11068 * sqrt(_6601)) * _6580), _6529.xy, _6529.zw);
                                    _11068 = float2((_11068.x * (-0.7373688220977783203125)) - (_11068.y * 0.675490319728851318359375), (_11068.x * 0.675490319728851318359375) + (_11068.y * (-0.7373688220977783203125)));
                                    _11066 += _6608;
                                    _11065 += (_6608 * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6618, _6480).xy, _6480));
                                    _11064++;
                                    continue;
                                }
                                _11067 = _11065 / _11066;
                                break;
                            }
                            float _11063;
                            do
                            {
                                int _6687 = int(_255._m22.z);
                                if (_6687 <= 0)
                                {
                                    _11063 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_6503, _6529.xy, _6529.zw), _6480).xy, _6480);
                                    break;
                                }
                                float2 _6710 = (_6503 / _255._m22.xy) + float2(0.5);
                                float2 _6711 = floor(_6710);
                                float2 _6716 = _6710 - _6711;
                                float2 _6719 = _6711 - float2(0.5);
                                bool _6723 = _6687 == 1;
                                spvUnsafeArray<float2, 3> _6671;
                                spvUnsafeArray<float2, 3> _6672;
                                if (_6723)
                                {
                                    float2 _6726 = _6716 * 2.0;
                                    _6671[0] = float2(3.0) - _6726;
                                    _6671[1] = float2(1.0) + _6726;
                                    _6672[0] = ((float2(2.0) - _6716) / _6671[0]) - float2(1.0);
                                    _6672[1] = (_6716 / _6671[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6753 = _6716 * 3.0;
                                    _6671[0] = float2(4.0) - _6753;
                                    _6671[1] = float2(7.0);
                                    _6671[2] = float2(1.0) + _6753;
                                    _6672[0] = ((float2(3.0) - (_6716 * 2.0)) / _6671[0]) - float2(2.0);
                                    _6672[1] = (float2(3.0) + _6716) / _6671[1];
                                    _6672[2] = (_6716 / _6671[2]) + float2(2.0);
                                }
                                int _12514 = _6723 ? 2 : 3;
                                int _11053;
                                float _11056;
                                _11056 = 0.0;
                                _11053 = 0;
                                float _11062;
                                for (; _11053 < _12514; _11056 = _11062, _11053++)
                                {
                                    _11062 = _11056;
                                    for (int _11059 = 0; _11059 < _12514; )
                                    {
                                        float2 _6815 = fast::clamp(_255._m22.xy * (_6719 + float2(_6672[_11059].x, _6672[_11053].y)), _6529.xy, _6529.zw);
                                        _11062 += ((_6671[_11059].x * _6671[_11053].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6815, _6480).xy, _6480));
                                        _11059++;
                                        continue;
                                    }
                                }
                                _11063 = _11056 * (_6723 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11067 = _11063;
                            break;
                        } while(false);
                        _11069 = _11067;
                        break;
                    } while(false);
                    _11095 = mix(_11039, _11069, _5837);
                    _11092 = mix(_850[_11019], _850[_5839], float3(_5837));
                }
                else
                {
                    _11095 = mix(_11039, 1.0, _5837);
                    _11092 = _850[_11019];
                }
                _11094 = _11095;
                _11091 = _11092;
            }
            else
            {
                _11094 = _11039;
                _11091 = _850[_11019];
            }
            _11097 = select(float3(1.0), _11091, bool3(_255._m22.w > 0.5));
            _11096 = _11094;
            break;
        } while(false);
        _11840 = _11096;
        _11768 = _11136 * _11097;
    }
    else
    {
        _11840 = 1.0;
        _11768 = _11136;
    }
    float3 _3345 = _255._m5.xyz * _255._m4.w;
    bool _3349 = _1879._m6.w > 0.5;
    float _11484;
    if (_3349)
    {
        _11484 = 1.0;
    }
    else
    {
        float4 _11483;
        if (_2958)
        {
            float4 _11395;
            if (_10861.x > 0.0)
            {
                _11395 = _2887.sample(_1529, _10880, gradient2d(_10899.xy, _10899.zw)) * _10861.x;
            }
            else
            {
                _11395 = float4(0.0);
            }
            float4 _11481;
            if (_10861.y > 0.0)
            {
                _11481 = _11395 + (_2887.sample(_1529, _10924, gradient2d(_10944.xy, _10944.zw)) * _10861.y);
            }
            else
            {
                _11481 = _11395;
            }
            float4 _11482;
            if (_10861.z > 0.0)
            {
                _11482 = _11481 + (_2887.sample(_1529, _10971, gradient2d(_10993.xy, _10993.zw)) * _10861.z);
            }
            else
            {
                _11482 = _11481;
            }
            _11483 = _11482;
        }
        else
        {
            _11483 = _2887.sample(_1529, _2954);
        }
        _11484 = 1.0 + (_1879._m4.w * (_11483.x - 1.0));
    }
    float _11582;
    if (_3071)
    {
        float4 _11523;
        if (_2958)
        {
            float4 _11509;
            if (_10861.x > 0.0)
            {
                _11509 = _3382.sample(_1529, _10880, gradient2d(_10899.xy, _10899.zw)) * _10861.x;
            }
            else
            {
                _11509 = float4(0.0);
            }
            float4 _11521;
            if (_10861.y > 0.0)
            {
                _11521 = _11509 + (_3382.sample(_1529, _10924, gradient2d(_10944.xy, _10944.zw)) * _10861.y);
            }
            else
            {
                _11521 = _11509;
            }
            float4 _11522;
            if (_10861.z > 0.0)
            {
                _11522 = _11521 + (_3382.sample(_1529, _10971, gradient2d(_10993.xy, _10993.zw)) * _10861.z);
            }
            else
            {
                _11522 = _11521;
            }
            _11523 = _11522;
        }
        else
        {
            _11523 = _3382.sample(_1529, _2954);
        }
        _11582 = (1.0 + (_1879._m4.w * (_11523.x - 1.0))) * _11537.w;
    }
    else
    {
        _11582 = _11484;
    }
    float _3401 = abs(in.m_1954.w);
    float _11942;
    if (_3401 > 0.0)
    {
        _11942 = _11582 * fast::min(_3401, 1.0);
    }
    else
    {
        _11942 = _11582;
    }
    float3 _12130;
    if (!_3266)
    {
        float _3417 = dot(_11787, _3296);
        float3 _12122;
        if (_255._m29.x > 0.5)
        {
            float _7026 = (_255._m29.z * _11787.x) - (_255._m29.w * _11787.z);
            float _7039 = (_255._m29.w * _11787.x) + (_255._m29.z * _11787.z);
            float _7057 = 1.09254801273345947265625 * _7026;
            spvUnsafeArray<float, 9> _10434 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11787.y, 0.48860299587249755859375 * _7039, 0.48860299587249755859375 * _7026, _7057 * _11787.y, (1.09254801273345947265625 * _11787.y) * _7039, 0.3153919875621795654296875 * (((3.0 * _7039) * _7039) - 1.0), _7057 * _7039, 0.546274006366729736328125 * ((_7026 * _7026) - (_11787.y * _11787.y)) });
            spvUnsafeArray<float, 9> _6971 = _10434;
            float3 _12121;
            _12121 = float3(0.0);
            for (int _12120 = 0; _12120 < 9; )
            {
                _12121 += (_1527.read(uint2((int2(496, 256) + int2(_12120, 0))), 0).xyz * _6971[_12120]);
                _12120++;
                continue;
            }
            _12122 = fast::max(_12121, float3(0.0)) * _255._m29.y;
        }
        else
        {
            _12122 = mix(_255._m9.xyz, _255._m8.xyz, float3((_11787.y * 0.5) + 0.5)) * _255._m8.w;
        }
        float3 _3467 = (_11768 * ((_12122 * _11942) + ((_3345 * fast::max(_3417, 0.0)) * _11840))) + ((_3345 * ((powr(fast::max(dot(_11787, _3308), 0.0), _1879._m1.w) * _1879._m1.z) * step(0.0, _3417))) * _11840);
        float3 _12131;
        if (_255._m13.w > 0.5)
        {
            float2 _7142 = fast::clamp(floor(gl_FragCoord.xy * _255._m12.xy), float2(0.0), _255._m13.xy - float2(1.0));
            uint _7170 = uint((((fast::clamp(floor((log2(fast::max(dot(_255._m11.xyz, in.m_2573) + _255._m11.w, 9.9999999747524270787835121154785e-07)) * _255._m12.z) + _255._m12.w), 0.0, _255._m13.z - 1.0) * _255._m13.y) + _7142.y) * _255._m13.x) + _7142.x);
            uint _7172 = _7170 >> uint(2);
            uint _7174 = _7170 & 3u;
            uint _7178 = _2702._m0[_7172][_7174] & 65535u;
            uint _7180 = _2702._m0[_7172][_7174] >> uint(16);
            float3 _12132;
            _12132 = _3467;
            float3 _3548;
            spvUnsafeArray<float2, 3> _7737;
            spvUnsafeArray<float2, 3> _7738;
            spvUnsafeArray<float2, 3> _8093;
            spvUnsafeArray<float2, 3> _8094;
            for (uint _12129 = _7178; _12129 < (_7178 + _7180); _12132 = _3548, _12129++)
            {
                uint _7186 = _12129 / 3u;
                uint _7199 = (_2723._m0[_7186 >> uint(2)][_7186 & 3u] >> ((_12129 - (_7186 * 3u)) * 10u)) & 1023u;
                float3 _7216 = _2566._m0[_7199].xyz - in.m_2573;
                float _7219 = dot(_7216, _7216);
                float _7223 = _7219 * _2566._m0[_7199].w;
                float _7228 = fast::clamp(1.0 - (_7223 * _7223), 0.0, 1.0);
                float3 _7233 = _7216 * rsqrt(fast::max(_7219, 9.9999999392252902907785028219223e-09));
                float _7251 = fast::clamp((dot(-_7233, _2608._m0[_7199].xyz) * _2600._m0[_7199].w) + _2608._m0[_7199].w, 0.0, 1.0);
                float3 _7264 = _2600._m0[_7199].xyz * ((((_7228 * _7228) * _7251) * _7251) / fast::max(_7219, 9.9999997473787516355514526367188e-05));
                float3 _12399;
                if (_3319)
                {
                    float _12333;
                    do
                    {
                        uint _7302 = uint(_255._m21.z);
                        if (_7199 < _7302)
                        {
                            float _7324 = _255._m26[_7199].z * fast::max((_255._m15[_7199] * float4(in.m_2573, 1.0)).w, 0.0);
                            float4 _7348 = _255._m15[_7199] * float4((in.m_2573 + (_3314 * (_7324 * _255._m25.x))) + (_7233 * (_7324 * _255._m25.y)), 1.0);
                            float _7350 = _7348.w;
                            if (_7350 <= 0.0)
                            {
                                _12333 = 1.0;
                                break;
                            }
                            float3 _7359 = _7348.xyz / float3(_7350);
                            float _7361 = _7359.x;
                            bool _7362 = _7361 < 0.0;
                            bool _7369;
                            if (!_7362)
                            {
                                _7369 = _7361 > 1.0;
                            }
                            else
                            {
                                _7369 = _7362;
                            }
                            bool _7376;
                            if (!_7369)
                            {
                                _7376 = _7359.y < 0.0;
                            }
                            else
                            {
                                _7376 = _7369;
                            }
                            bool _7383;
                            if (!_7376)
                            {
                                _7383 = _7359.y > 1.0;
                            }
                            else
                            {
                                _7383 = _7376;
                            }
                            bool _7390;
                            if (!_7383)
                            {
                                _7390 = _7359.z > 1.0;
                            }
                            else
                            {
                                _7390 = _7383;
                            }
                            if (_7390)
                            {
                                _12333 = 1.0;
                                break;
                            }
                            float _7396 = _7359.z;
                            float2 _7569 = _255._m26[_7199].xy + (_7359.xy * _255._m23.zw);
                            float2 _7582 = _255._m22.xy * 0.5;
                            float4 _7595 = float4(_255._m26[_7199].xy + _7582, (_255._m26[_7199].xy + _255._m23.zw) - _7582);
                            float _12331;
                            do
                            {
                                int _7612 = int(_255._m25.z);
                                if (_7612 > 0)
                                {
                                    float2 _7646 = _255._m22.xy * _255._m25.w;
                                    float _7648 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _7656 = 1.0 / float(_7612);
                                    float _12329;
                                    float _12330;
                                    float2 _12332;
                                    _12332 = float2(cos(_7648), sin(_7648));
                                    _12330 = 0.0;
                                    _12329 = 0.0;
                                    for (int _12328 = 0; _12328 < _7612; )
                                    {
                                        float _7667 = (float(_12328) + 0.5) * _7656;
                                        float2 _7671 = _12332 * sqrt(_7667);
                                        float _7674 = 1.0 - (0.5 * _7667);
                                        _12332 = float2((_12332.x * (-0.7373688220977783203125)) - (_12332.y * 0.675490319728851318359375), (_12332.x * 0.675490319728851318359375) + (_12332.y * (-0.7373688220977783203125)));
                                        _12330 += _7674;
                                        _12329 += (_7674 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7569 + (_7671 * _7646), _7595.xy, _7595.zw), _7396).xy, _7396));
                                        _12328++;
                                        continue;
                                    }
                                    _12331 = _12329 / _12330;
                                    break;
                                }
                                float _12327;
                                do
                                {
                                    int _7753 = int(_255._m22.z);
                                    if (_7753 <= 0)
                                    {
                                        float2 _7763 = fast::clamp(_7569, _7595.xy, _7595.zw);
                                        _12327 = spvDepthCast(_275).sample_compare(_275Smplr, float3(_7763, _7396).xy, _7396);
                                        break;
                                    }
                                    float2 _7776 = (_7569 / _255._m22.xy) + float2(0.5);
                                    float2 _7777 = floor(_7776);
                                    float2 _7782 = _7776 - _7777;
                                    float2 _7785 = _7777 - float2(0.5);
                                    bool _7789 = _7753 == 1;
                                    if (_7789)
                                    {
                                        float2 _7792 = _7782 * 2.0;
                                        _7737[0] = float2(3.0) - _7792;
                                        _7737[1] = float2(1.0) + _7792;
                                        _7738[0] = ((float2(2.0) - _7782) / _7737[0]) - float2(1.0);
                                        _7738[1] = (_7782 / _7737[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _7819 = _7782 * 3.0;
                                        _7737[0] = float2(4.0) - _7819;
                                        _7737[1] = float2(7.0);
                                        _7737[2] = float2(1.0) + _7819;
                                        _7738[0] = ((float2(3.0) - (_7782 * 2.0)) / _7737[0]) - float2(2.0);
                                        _7738[1] = (float2(3.0) + _7782) / _7737[1];
                                        _7738[2] = (_7782 / _7737[2]) + float2(2.0);
                                    }
                                    int _12518 = _7789 ? 2 : 3;
                                    int _12317;
                                    float _12320;
                                    _12320 = 0.0;
                                    _12317 = 0;
                                    float _12326;
                                    for (; _12317 < _12518; _12320 = _12326, _12317++)
                                    {
                                        _12326 = _12320;
                                        for (int _12323 = 0; _12323 < _12518; )
                                        {
                                            _12326 += ((_7737[_12323].x * _7737[_12317].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_7785 + float2(_7738[_12323].x, _7738[_12317].y)), _7595.xy, _7595.zw), _7396).xy, _7396));
                                            _12323++;
                                            continue;
                                        }
                                    }
                                    _12327 = _12320 * (_7789 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12331 = _12327;
                                break;
                            } while(false);
                            _12333 = _12331;
                            break;
                        }
                        uint _7408 = _7199 - _7302;
                        if (_7408 >= uint(_255._m21.w))
                        {
                            _12333 = 1.0;
                            break;
                        }
                        float _7429 = _255._m27[_7408].w * length(in.m_2573 - _255._m27[_7408].xyz);
                        float3 _7447 = ((in.m_2573 + (_3314 * (_7429 * _255._m25.x))) + (_7233 * (_7429 * _255._m25.y))) - _255._m27[_7408].xyz;
                        float3 _7449 = abs(_7447);
                        float _7451 = _7449.x;
                        float _7453 = _7449.y;
                        bool _7454 = _7451 >= _7453;
                        bool _7462;
                        if (_7454)
                        {
                            _7462 = _7451 >= _7449.z;
                        }
                        else
                        {
                            _7462 = _7454;
                        }
                        float _12297;
                        int _12299;
                        if (_7462)
                        {
                            _12299 = (_7447.x > 0.0) ? 0 : 1;
                            _12297 = _7451;
                        }
                        else
                        {
                            float _7474 = _7449.z;
                            bool _7475 = _7453 >= _7474;
                            int _12300;
                            if (_7475)
                            {
                                _12300 = (_7447.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12300 = (_7447.z > 0.0) ? 4 : 5;
                            }
                            _12299 = _12300;
                            _12297 = _7475 ? _7453 : _7474;
                        }
                        if (_12297 <= 0.0)
                        {
                            _12333 = 1.0;
                            break;
                        }
                        float2 _7512 = float2(dot(_7447, _1167[_12299]), dot(_7447, _1176[_12299])) / float2(_12297 * _255._m24.z);
                        float _7519 = _255._m28[_7408].z + (_255._m28[_7408].w / _12297);
                        if (_7519 > 1.0)
                        {
                            _12333 = 1.0;
                            break;
                        }
                        float2 _7537 = _255._m28[_7408].xy + (float2(float(spvSMod(_12299, 3)), float(_12299 / 3)) * _255._m24.xy);
                        float2 _7925 = _7537 + (float2(0.5 + (0.5 * _7512.x), 0.5 - (0.5 * _7512.y)) * _255._m24.xy);
                        float2 _7938 = _255._m22.xy * 0.5;
                        float4 _7951 = float4(_7537 + _7938, (_7537 + _255._m24.xy) - _7938);
                        float _12315;
                        do
                        {
                            int _7968 = int(_255._m25.z);
                            if (_7968 > 0)
                            {
                                float2 _8002 = _255._m22.xy * _255._m25.w;
                                float _8004 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8012 = 1.0 / float(_7968);
                                float _12313;
                                float _12314;
                                float2 _12316;
                                _12316 = float2(cos(_8004), sin(_8004));
                                _12314 = 0.0;
                                _12313 = 0.0;
                                for (int _12312 = 0; _12312 < _7968; )
                                {
                                    float _8023 = (float(_12312) + 0.5) * _8012;
                                    float2 _8027 = _12316 * sqrt(_8023);
                                    float _8030 = 1.0 - (0.5 * _8023);
                                    _12316 = float2((_12316.x * (-0.7373688220977783203125)) - (_12316.y * 0.675490319728851318359375), (_12316.x * 0.675490319728851318359375) + (_12316.y * (-0.7373688220977783203125)));
                                    _12314 += _8030;
                                    _12313 += (_8030 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7925 + (_8027 * _8002), _7951.xy, _7951.zw), _7519).xy, _7519));
                                    _12312++;
                                    continue;
                                }
                                _12315 = _12313 / _12314;
                                break;
                            }
                            float _12311;
                            do
                            {
                                int _8109 = int(_255._m22.z);
                                if (_8109 <= 0)
                                {
                                    _12311 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7925, _7951.xy, _7951.zw), _7519).xy, _7519);
                                    break;
                                }
                                float2 _8132 = (_7925 / _255._m22.xy) + float2(0.5);
                                float2 _8133 = floor(_8132);
                                float2 _8138 = _8132 - _8133;
                                float2 _8141 = _8133 - float2(0.5);
                                bool _8145 = _8109 == 1;
                                if (_8145)
                                {
                                    float2 _8148 = _8138 * 2.0;
                                    _8093[0] = float2(3.0) - _8148;
                                    _8093[1] = float2(1.0) + _8148;
                                    _8094[0] = ((float2(2.0) - _8138) / _8093[0]) - float2(1.0);
                                    _8094[1] = (_8138 / _8093[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8175 = _8138 * 3.0;
                                    _8093[0] = float2(4.0) - _8175;
                                    _8093[1] = float2(7.0);
                                    _8093[2] = float2(1.0) + _8175;
                                    _8094[0] = ((float2(3.0) - (_8138 * 2.0)) / _8093[0]) - float2(2.0);
                                    _8094[1] = (float2(3.0) + _8138) / _8093[1];
                                    _8094[2] = (_8138 / _8093[2]) + float2(2.0);
                                }
                                int _12521 = _8145 ? 2 : 3;
                                int _12301;
                                float _12304;
                                _12304 = 0.0;
                                _12301 = 0;
                                float _12310;
                                for (; _12301 < _12521; _12304 = _12310, _12301++)
                                {
                                    _12310 = _12304;
                                    for (int _12307 = 0; _12307 < _12521; )
                                    {
                                        _12310 += ((_8093[_12307].x * _8093[_12301].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_8141 + float2(_8094[_12307].x, _8094[_12301].y)), _7951.xy, _7951.zw), _7519).xy, _7519));
                                        _12307++;
                                        continue;
                                    }
                                }
                                _12311 = _12304 * (_8145 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12315 = _12311;
                            break;
                        } while(false);
                        _12333 = _12315;
                        break;
                    } while(false);
                    _12399 = _7264 * _12333;
                }
                else
                {
                    _12399 = _7264;
                }
                float _3519 = dot(_11787, _7233);
                _3548 = _12132 + (((_11768 * fast::max(_3519, 0.0)) * _12399) + (_12399 * ((powr(fast::max(dot(_11787, fast::normalize(_7233 + _3303)), 0.0), _1879._m1.w) * _1879._m1.z) * step(0.0, _3519))));
            }
            _12131 = _12132;
        }
        else
        {
            _12131 = _3467;
        }
        _12130 = _12131;
    }
    else
    {
        float4 _11628;
        if (_2958)
        {
            float4 _11612;
            if (_10861.x > 0.0)
            {
                _11612 = _3382.sample(_1529, _10880, gradient2d(_10899.xy, _10899.zw)) * _10861.x;
            }
            else
            {
                _11612 = float4(0.0);
            }
            float4 _11626;
            if (_10861.y > 0.0)
            {
                _11626 = _11612 + (_3382.sample(_1529, _10924, gradient2d(_10944.xy, _10944.zw)) * _10861.y);
            }
            else
            {
                _11626 = _11612;
            }
            float4 _11627;
            if (_10861.z > 0.0)
            {
                _11627 = _11626 + (_3382.sample(_1529, _10971, gradient2d(_10993.xy, _10993.zw)) * _10861.z);
            }
            else
            {
                _11627 = _11626;
            }
            _11628 = _11627;
        }
        else
        {
            _11628 = _3382.sample(_1529, _2954);
        }
        float _3575 = fast::clamp((_1879._m4.x * _11628.z) * in.m_3571.y, 0.0, 1.0);
        float _3586 = fast::clamp((_1879._m4.y * _11628.y) * in.m_3571.x, 0.04500000178813934326171875, 1.0);
        float _11759;
        float _11777;
        if (_11645 > 0.0)
        {
            _11777 = mix(_3575, _11710.y, _11645);
            _11759 = mix(_3586, fast::max(_11710.x, 0.04500000178813934326171875), _11645);
        }
        else
        {
            _11777 = _3575;
            _11759 = _3586;
        }
        float _3605 = _11759 * _11759;
        float3 _3610 = _11768 * (1.0 - _11777);
        float3 _3616 = mix(float3(0.039999999105930328369140625), _11768, float3(_11777));
        bool _3620 = _11013 > 0.0;
        float3 _11824;
        if (_3620)
        {
            float3 _3625 = dfdx(in.m_2573);
            float3 _3627 = dfdy(in.m_2573);
            float3 _3628 = cross(_3625, _3627);
            float3 _11825;
            if (dot(_3628, _3628) > 9.9999996826552253889678874634872e-21)
            {
                _11825 = fast::normalize((fast::normalize(_3628) * ((dot(_3628, _3303) < 0.0) ? (-1.0) : 1.0)) + (_11787 - _3067));
            }
            else
            {
                _11825 = _11787;
            }
            _11824 = _11825;
        }
        else
        {
            _11824 = _11787;
        }
        float _3654 = fast::max(dot(_11824, _3303), 9.9999997473787516355514526367188e-05);
        float _3663 = dot(_11824, _3296);
        float _3664 = fast::clamp(_3663, 0.0, 1.0);
        float _3669 = fast::clamp(dot(_11824, _3308), 0.0, 1.0);
        float _3674 = fast::clamp(dot(_3303, _3308), 0.0, 1.0);
        float _11828;
        float _11829;
        if (_3620)
        {
            _11829 = fast::max(_3654, 0.5);
            _11828 = fast::max(_3674, 0.5);
        }
        else
        {
            _11829 = _3654;
            _11828 = _3674;
        }
        float3 _8338 = float3(1.0) - _3616;
        float3 _8341 = _3616 + (_8338 * powr(1.0 - _11828, 5.0));
        float _8348 = _3605 * _3605;
        float _8353 = _8348 - 1.0;
        float _8355 = ((_3669 * _3669) * _8353) + 1.0;
        float _8375 = 1.0 - _8348;
        float _8379 = sqrt(((_11829 * _11829) * _8375) + _8348);
        float3 _3720 = (((((float3(1.0) - _8341) * _3610) * fast::clamp(dot(_11787, _3296), 0.0, 1.0)) + (((_8341 * ((_8348 / ((3.1415927410125732421875 * _8355) * _8355)) * (0.5 / fast::max((_3664 * _8379) + (_11829 * sqrt(((_3664 * _3664) * _8375) + _8348)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3664)) * _3345) * _11840;
        float3 _11956;
        if (_3620)
        {
            _11956 = _3720 + (((((_3610 * _3345) * _11840) * _11013) * fast::clamp(-_3663, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3303, _3296), 0.0, 1.0), 3.0))));
        }
        else
        {
            _11956 = _3720;
        }
        float3 _11878;
        float2 _11902;
        float3 _11914;
        if (_255._m29.x > 0.5)
        {
            float4 _8412 = _1633.sample(_1635, (((float2(_11829, _11759) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8471 = (_255._m29.z * _11787.x) - (_255._m29.w * _11787.z);
            float _8484 = (_255._m29.w * _11787.x) + (_255._m29.z * _11787.z);
            float _8502 = 1.09254801273345947265625 * _8471;
            spvUnsafeArray<float, 9> _10415 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11787.y, 0.48860299587249755859375 * _8484, 0.48860299587249755859375 * _8471, _8502 * _11787.y, (1.09254801273345947265625 * _11787.y) * _8484, 0.3153919875621795654296875 * (((3.0 * _8484) * _8484) - 1.0), _8502 * _8484, 0.546274006366729736328125 * ((_8471 * _8471) - (_11787.y * _11787.y)) });
            spvUnsafeArray<float, 9> _8416 = _10415;
            float3 _11860;
            _11860 = float3(0.0);
            for (int _11859 = 0; _11859 < 9; )
            {
                _11860 += (_1527.read(uint2((int2(496, 256) + int2(_11859, 0))), 0).xyz * _8416[_11859]);
                _11859++;
                continue;
            }
            float3 _3772 = reflect(-_3303, _11824);
            float _8597 = _3772.x;
            float _8602 = _3772.z;
            float2 _8634 = float2((precise::atan2((_255._m29.z * _8597) - (_255._m29.w * _8602), -((_255._m29.w * _8597) + (_255._m29.z * _8602))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3772.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8566 = _11759 * 5.0;
            int _8569 = min(int(_8566), 4);
            float2 _8655 = (_8634 * float2(_1589[_8569].zw)) - float2(0.5);
            float2 _8657 = floor(_8655);
            float2 _8660 = _8655 - _8657;
            int _8663 = int(_8657.x);
            int _8666 = int(_8657.y);
            int _11863;
            if (_8663 < 0)
            {
                _11863 = _8663 + _1589[_8569].z;
            }
            else
            {
                _11863 = _8663;
            }
            int _11864;
            if (_11863 >= _1589[_8569].z)
            {
                _11864 = _11863 - _1589[_8569].z;
            }
            else
            {
                _11864 = _11863;
            }
            int _8686 = _11864 + 1;
            int _12522 = (_8686 == _1589[_8569].z) ? 0 : _8686;
            int _8701 = min((_8666 + 1), (_1589[_8569].w - 1));
            int _8703 = max(_8666, 0);
            float3 _8756 = float3(_8660.x);
            int _8576 = _8569 + 1;
            float2 _8788 = (_8634 * float2(_1589[_8576].zw)) - float2(0.5);
            float2 _8790 = floor(_8788);
            float2 _8793 = _8788 - _8790;
            int _8796 = int(_8790.x);
            int _8799 = int(_8790.y);
            int _11870;
            if (_8796 < 0)
            {
                _11870 = _8796 + _1589[_8576].z;
            }
            else
            {
                _11870 = _8796;
            }
            int _11871;
            if (_11870 >= _1589[_8576].z)
            {
                _11871 = _11870 - _1589[_8576].z;
            }
            else
            {
                _11871 = _11870;
            }
            int _8819 = _11871 + 1;
            int _12523 = (_8819 == _1589[_8576].z) ? 0 : _8819;
            int _8834 = min((_8799 + 1), (_1589[_8576].w - 1));
            int _8836 = max(_8799, 0);
            float3 _8889 = float3(_8793.x);
            float3 _8591 = mix(mix(mix(_1527.read(uint2((_1589[_8569].xy + int2(_11864, _8703))), 0).xyz, _1527.read(uint2((_1589[_8569].xy + int2(_12522, _8703))), 0).xyz, _8756), mix(_1527.read(uint2((_1589[_8569].xy + int2(_11864, _8701))), 0).xyz, _1527.read(uint2((_1589[_8569].xy + int2(_12522, _8701))), 0).xyz, _8756), float3(_8660.y)), mix(mix(_1527.read(uint2((_1589[_8576].xy + int2(_11871, _8836))), 0).xyz, _1527.read(uint2((_1589[_8576].xy + int2(_12523, _8836))), 0).xyz, _8889), mix(_1527.read(uint2((_1589[_8576].xy + int2(_11871, _8834))), 0).xyz, _1527.read(uint2((_1589[_8576].xy + int2(_12523, _8834))), 0).xyz, _8889), float3(_8793.y)), float3(_8566 - float(_8569))) * _255._m29.y;
            _11914 = fast::max(_11860, float3(0.0)) * _255._m29.y;
            _11902 = _8412.xy;
            _11878 = _8591;
        }
        else
        {
            float4 _8907 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _11759) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _8909 = _8907.x;
            float3 _8944 = mix(_255._m9.xyz, _255._m8.xyz, float3((_11787.y * 0.5) + 0.5)) * _255._m8.w;
            _11914 = _8944;
            _11902 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_8909 * _8909, exp2((-9.27999973297119140625) * _11829)) * _8909) + _8907.y)) + _8907.zw;
            _11878 = mix(mix(_255._m9.xyz, _255._m8.xyz, float3((reflect(-_3303, _11824).y * 0.5) + 0.5)) * _255._m8.w, _8944, float3(_11759));
        }
        bool _3804;
        if (_3349)
        {
            _3804 = _255._m33.z > 0.5;
        }
        else
        {
            _3804 = _3349;
        }
        float3 _11923;
        if (_3804)
        {
            float3 _11899;
            do
            {
                float _9023 = ((_255._m32.x * (1.0 - smoothstep(_255._m33.x * 0.5, _255._m33.x, abs(dot(_255._m31.xyz, in.m_2573) - _255._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3314, _255._m31.xyz))) * (1.0 - smoothstep(_255._m32.y * 0.5, _255._m32.y, _11759));
                if (_9023 <= 0.0)
                {
                    _11899 = _11878;
                    break;
                }
                float4 _9048 = _255._m30 * float4(in.m_2573 + ((_11787 - (_255._m31.xyz * dot(_11787, _255._m31.xyz))) * _255._m32.w), 1.0);
                float2 _9061 = ((float2(_9048.x, -_9048.y) / float2(_9048.w)) * 0.5) + float2(0.5);
                float _9065 = _255._m32.z * _11759;
                float3 _11897;
                float _11898;
                _11898 = 0.0;
                _11897 = float3(0.0);
                for (int _11896 = 0; _11896 < 12; )
                {
                    float _9072 = float(_11896);
                    float _9080 = _9072 * 2.3999631404876708984375;
                    float2 _9092 = _9061 + (float2(cos(_9080) * _255._m33.y, sin(_9080)) * (sqrt((_9072 + 0.5) * 0.083333335816860198974609375) * _9065));
                    float2 _9097 = fast::min(_9092, float2(1.0) - _9092);
                    float _9103 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9097.x, _9097.y));
                    float4 _9111 = _2887.sample(_1529, fast::clamp(_9092, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9113 = _9111.xyz;
                    _11898 += (_9111.w * _9103);
                    _11897 += ((_9113 / (float3(1.0) - fast::min(_9113, float3(0.99500000476837158203125)))) * _9103);
                    _11896++;
                    continue;
                }
                _11899 = mix(_11878, (_11897 * float3(0.083333335816860198974609375)) + (_11878 * (1.0 - (_11898 * 0.083333335816860198974609375))), float3(_9023));
                break;
            } while(false);
            _11923 = _11899;
        }
        else
        {
            _11923 = _11878;
        }
        float3 _3824 = (_3616 * _11902.x) + float3(_11902.y);
        float3 _3840 = _11956 + (((((float3(1.0) - _3824) * _3610) * _11914) + (_3824 * _11923)) * _11942);
        float3 _12133;
        if (_255._m13.w > 0.5)
        {
            float2 _9177 = fast::clamp(floor(gl_FragCoord.xy * _255._m12.xy), float2(0.0), _255._m13.xy - float2(1.0));
            uint _9205 = uint((((fast::clamp(floor((log2(fast::max(dot(_255._m11.xyz, in.m_2573) + _255._m11.w, 9.9999999747524270787835121154785e-07)) * _255._m12.z) + _255._m12.w), 0.0, _255._m13.z - 1.0) * _255._m13.y) + _9177.y) * _255._m13.x) + _9177.x);
            uint _9207 = _9205 >> uint(2);
            uint _9209 = _9205 & 3u;
            uint _9213 = _2702._m0[_9207][_9209] & 65535u;
            uint _9215 = _2702._m0[_9207][_9209] >> uint(16);
            float3 _12078;
            _12078 = _3840;
            float3 _3940;
            spvUnsafeArray<float2, 3> _9772;
            spvUnsafeArray<float2, 3> _9773;
            spvUnsafeArray<float2, 3> _10128;
            spvUnsafeArray<float2, 3> _10129;
            for (uint _11959 = _9213; _11959 < (_9213 + _9215); _12078 = _3940, _11959++)
            {
                uint _9221 = _11959 / 3u;
                uint _9234 = (_2723._m0[_9221 >> uint(2)][_9221 & 3u] >> ((_11959 - (_9221 * 3u)) * 10u)) & 1023u;
                float3 _9251 = _2566._m0[_9234].xyz - in.m_2573;
                float _9254 = dot(_9251, _9251);
                float _9258 = _9254 * _2566._m0[_9234].w;
                float _9263 = fast::clamp(1.0 - (_9258 * _9258), 0.0, 1.0);
                float3 _9268 = _9251 * rsqrt(fast::max(_9254, 9.9999999392252902907785028219223e-09));
                float _9286 = fast::clamp((dot(-_9268, _2608._m0[_9234].xyz) * _2600._m0[_9234].w) + _2608._m0[_9234].w, 0.0, 1.0);
                float3 _9299 = _2600._m0[_9234].xyz * ((((_9263 * _9263) * _9286) * _9286) / fast::max(_9254, 9.9999997473787516355514526367188e-05));
                float3 _12076;
                if (_3319)
                {
                    float _11996;
                    do
                    {
                        uint _9337 = uint(_255._m21.z);
                        if (_9234 < _9337)
                        {
                            float _9359 = _255._m26[_9234].z * fast::max((_255._m15[_9234] * float4(in.m_2573, 1.0)).w, 0.0);
                            float4 _9383 = _255._m15[_9234] * float4((in.m_2573 + (_3314 * (_9359 * _255._m25.x))) + (_9268 * (_9359 * _255._m25.y)), 1.0);
                            float _9385 = _9383.w;
                            if (_9385 <= 0.0)
                            {
                                _11996 = 1.0;
                                break;
                            }
                            float3 _9394 = _9383.xyz / float3(_9385);
                            float _9396 = _9394.x;
                            bool _9397 = _9396 < 0.0;
                            bool _9404;
                            if (!_9397)
                            {
                                _9404 = _9396 > 1.0;
                            }
                            else
                            {
                                _9404 = _9397;
                            }
                            bool _9411;
                            if (!_9404)
                            {
                                _9411 = _9394.y < 0.0;
                            }
                            else
                            {
                                _9411 = _9404;
                            }
                            bool _9418;
                            if (!_9411)
                            {
                                _9418 = _9394.y > 1.0;
                            }
                            else
                            {
                                _9418 = _9411;
                            }
                            bool _9425;
                            if (!_9418)
                            {
                                _9425 = _9394.z > 1.0;
                            }
                            else
                            {
                                _9425 = _9418;
                            }
                            if (_9425)
                            {
                                _11996 = 1.0;
                                break;
                            }
                            float _9431 = _9394.z;
                            float2 _9604 = _255._m26[_9234].xy + (_9394.xy * _255._m23.zw);
                            float2 _9617 = _255._m22.xy * 0.5;
                            float4 _9630 = float4(_255._m26[_9234].xy + _9617, (_255._m26[_9234].xy + _255._m23.zw) - _9617);
                            float _11994;
                            do
                            {
                                int _9647 = int(_255._m25.z);
                                if (_9647 > 0)
                                {
                                    float2 _9681 = _255._m22.xy * _255._m25.w;
                                    float _9683 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9691 = 1.0 / float(_9647);
                                    float _11992;
                                    float _11993;
                                    float2 _11995;
                                    _11995 = float2(cos(_9683), sin(_9683));
                                    _11993 = 0.0;
                                    _11992 = 0.0;
                                    for (int _11991 = 0; _11991 < _9647; )
                                    {
                                        float _9702 = (float(_11991) + 0.5) * _9691;
                                        float2 _9706 = _11995 * sqrt(_9702);
                                        float _9709 = 1.0 - (0.5 * _9702);
                                        _11995 = float2((_11995.x * (-0.7373688220977783203125)) - (_11995.y * 0.675490319728851318359375), (_11995.x * 0.675490319728851318359375) + (_11995.y * (-0.7373688220977783203125)));
                                        _11993 += _9709;
                                        _11992 += (_9709 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9604 + (_9706 * _9681), _9630.xy, _9630.zw), _9431).xy, _9431));
                                        _11991++;
                                        continue;
                                    }
                                    _11994 = _11992 / _11993;
                                    break;
                                }
                                float _11990;
                                do
                                {
                                    int _9788 = int(_255._m22.z);
                                    if (_9788 <= 0)
                                    {
                                        float2 _9798 = fast::clamp(_9604, _9630.xy, _9630.zw);
                                        _11990 = spvDepthCast(_275).sample_compare(_275Smplr, float3(_9798, _9431).xy, _9431);
                                        break;
                                    }
                                    float2 _9811 = (_9604 / _255._m22.xy) + float2(0.5);
                                    float2 _9812 = floor(_9811);
                                    float2 _9817 = _9811 - _9812;
                                    float2 _9820 = _9812 - float2(0.5);
                                    bool _9824 = _9788 == 1;
                                    if (_9824)
                                    {
                                        float2 _9827 = _9817 * 2.0;
                                        _9772[0] = float2(3.0) - _9827;
                                        _9772[1] = float2(1.0) + _9827;
                                        _9773[0] = ((float2(2.0) - _9817) / _9772[0]) - float2(1.0);
                                        _9773[1] = (_9817 / _9772[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9854 = _9817 * 3.0;
                                        _9772[0] = float2(4.0) - _9854;
                                        _9772[1] = float2(7.0);
                                        _9772[2] = float2(1.0) + _9854;
                                        _9773[0] = ((float2(3.0) - (_9817 * 2.0)) / _9772[0]) - float2(2.0);
                                        _9773[1] = (float2(3.0) + _9817) / _9772[1];
                                        _9773[2] = (_9817 / _9772[2]) + float2(2.0);
                                    }
                                    int _12525 = _9824 ? 2 : 3;
                                    int _11980;
                                    float _11983;
                                    _11983 = 0.0;
                                    _11980 = 0;
                                    float _11989;
                                    for (; _11980 < _12525; _11983 = _11989, _11980++)
                                    {
                                        _11989 = _11983;
                                        for (int _11986 = 0; _11986 < _12525; )
                                        {
                                            _11989 += ((_9772[_11986].x * _9772[_11980].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_9820 + float2(_9773[_11986].x, _9773[_11980].y)), _9630.xy, _9630.zw), _9431).xy, _9431));
                                            _11986++;
                                            continue;
                                        }
                                    }
                                    _11990 = _11983 * (_9824 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _11994 = _11990;
                                break;
                            } while(false);
                            _11996 = _11994;
                            break;
                        }
                        uint _9443 = _9234 - _9337;
                        if (_9443 >= uint(_255._m21.w))
                        {
                            _11996 = 1.0;
                            break;
                        }
                        float _9464 = _255._m27[_9443].w * length(in.m_2573 - _255._m27[_9443].xyz);
                        float3 _9482 = ((in.m_2573 + (_3314 * (_9464 * _255._m25.x))) + (_9268 * (_9464 * _255._m25.y))) - _255._m27[_9443].xyz;
                        float3 _9484 = abs(_9482);
                        float _9486 = _9484.x;
                        float _9488 = _9484.y;
                        bool _9489 = _9486 >= _9488;
                        bool _9497;
                        if (_9489)
                        {
                            _9497 = _9486 >= _9484.z;
                        }
                        else
                        {
                            _9497 = _9489;
                        }
                        float _11960;
                        int _11962;
                        if (_9497)
                        {
                            _11962 = (_9482.x > 0.0) ? 0 : 1;
                            _11960 = _9486;
                        }
                        else
                        {
                            float _9509 = _9484.z;
                            bool _9510 = _9488 >= _9509;
                            int _11963;
                            if (_9510)
                            {
                                _11963 = (_9482.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _11963 = (_9482.z > 0.0) ? 4 : 5;
                            }
                            _11962 = _11963;
                            _11960 = _9510 ? _9488 : _9509;
                        }
                        if (_11960 <= 0.0)
                        {
                            _11996 = 1.0;
                            break;
                        }
                        float2 _9547 = float2(dot(_9482, _1167[_11962]), dot(_9482, _1176[_11962])) / float2(_11960 * _255._m24.z);
                        float _9554 = _255._m28[_9443].z + (_255._m28[_9443].w / _11960);
                        if (_9554 > 1.0)
                        {
                            _11996 = 1.0;
                            break;
                        }
                        float2 _9572 = _255._m28[_9443].xy + (float2(float(spvSMod(_11962, 3)), float(_11962 / 3)) * _255._m24.xy);
                        float2 _9960 = _9572 + (float2(0.5 + (0.5 * _9547.x), 0.5 - (0.5 * _9547.y)) * _255._m24.xy);
                        float2 _9973 = _255._m22.xy * 0.5;
                        float4 _9986 = float4(_9572 + _9973, (_9572 + _255._m24.xy) - _9973);
                        float _11978;
                        do
                        {
                            int _10003 = int(_255._m25.z);
                            if (_10003 > 0)
                            {
                                float2 _10037 = _255._m22.xy * _255._m25.w;
                                float _10039 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10047 = 1.0 / float(_10003);
                                float _11976;
                                float _11977;
                                float2 _11979;
                                _11979 = float2(cos(_10039), sin(_10039));
                                _11977 = 0.0;
                                _11976 = 0.0;
                                for (int _11975 = 0; _11975 < _10003; )
                                {
                                    float _10058 = (float(_11975) + 0.5) * _10047;
                                    float2 _10062 = _11979 * sqrt(_10058);
                                    float _10065 = 1.0 - (0.5 * _10058);
                                    _11979 = float2((_11979.x * (-0.7373688220977783203125)) - (_11979.y * 0.675490319728851318359375), (_11979.x * 0.675490319728851318359375) + (_11979.y * (-0.7373688220977783203125)));
                                    _11977 += _10065;
                                    _11976 += (_10065 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9960 + (_10062 * _10037), _9986.xy, _9986.zw), _9554).xy, _9554));
                                    _11975++;
                                    continue;
                                }
                                _11978 = _11976 / _11977;
                                break;
                            }
                            float _11974;
                            do
                            {
                                int _10144 = int(_255._m22.z);
                                if (_10144 <= 0)
                                {
                                    _11974 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9960, _9986.xy, _9986.zw), _9554).xy, _9554);
                                    break;
                                }
                                float2 _10167 = (_9960 / _255._m22.xy) + float2(0.5);
                                float2 _10168 = floor(_10167);
                                float2 _10173 = _10167 - _10168;
                                float2 _10176 = _10168 - float2(0.5);
                                bool _10180 = _10144 == 1;
                                if (_10180)
                                {
                                    float2 _10183 = _10173 * 2.0;
                                    _10128[0] = float2(3.0) - _10183;
                                    _10128[1] = float2(1.0) + _10183;
                                    _10129[0] = ((float2(2.0) - _10173) / _10128[0]) - float2(1.0);
                                    _10129[1] = (_10173 / _10128[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10210 = _10173 * 3.0;
                                    _10128[0] = float2(4.0) - _10210;
                                    _10128[1] = float2(7.0);
                                    _10128[2] = float2(1.0) + _10210;
                                    _10129[0] = ((float2(3.0) - (_10173 * 2.0)) / _10128[0]) - float2(2.0);
                                    _10129[1] = (float2(3.0) + _10173) / _10128[1];
                                    _10129[2] = (_10173 / _10128[2]) + float2(2.0);
                                }
                                int _12528 = _10180 ? 2 : 3;
                                int _11964;
                                float _11967;
                                _11967 = 0.0;
                                _11964 = 0;
                                float _11973;
                                for (; _11964 < _12528; _11967 = _11973, _11964++)
                                {
                                    _11973 = _11967;
                                    for (int _11970 = 0; _11970 < _12528; )
                                    {
                                        _11973 += ((_10128[_11970].x * _10128[_11964].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_10176 + float2(_10129[_11970].x, _10129[_11964].y)), _9986.xy, _9986.zw), _9554).xy, _9554));
                                        _11970++;
                                        continue;
                                    }
                                }
                                _11974 = _11967 * (_10180 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11978 = _11974;
                            break;
                        } while(false);
                        _11996 = _11978;
                        break;
                    } while(false);
                    _12076 = _9299 * _11996;
                }
                else
                {
                    _12076 = _9299;
                }
                float3 _3892 = fast::normalize(_9268 + _3303);
                float _3897 = fast::clamp(dot(_11787, _9268), 0.0, 1.0);
                float _3902 = fast::clamp(dot(_11787, _3892), 0.0, 1.0);
                float3 _10315 = _3616 + (_8338 * powr(1.0 - fast::clamp(dot(_3303, _3892), 0.0, 1.0), 5.0));
                float _10329 = ((_3902 * _3902) * _8353) + 1.0;
                _3940 = _12078 + (((((float3(1.0) - _10315) * _3610) + ((_10315 * ((_8348 / ((3.1415927410125732421875 * _10329) * _10329)) * (0.5 / fast::max((_3897 * _8379) + (_11829 * sqrt(((_3897 * _3897) * _8375) + _8348)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3897) * _12076);
            }
            _12133 = _12078;
        }
        else
        {
            _12133 = _3840;
        }
        _12130 = _12133;
    }
    float4 _3957 = _3952.sample(_1529, _2954);
    float _3978 = -length(_3302);
    float _12179;
    if (_255._m9.w != 0.0)
    {
        float _4002 = _255._m9.w * (in.m_2573 - _255._m6.xyz).y;
        float _12176;
        if (abs(_4002) < 9.9999997473787516355514526367188e-05)
        {
            _12176 = 1.0 - (0.5 * _4002);
        }
        else
        {
            _12176 = (1.0 - exp(fast::min(-_4002, 60.0))) / _4002;
        }
        _12179 = 1.0 - exp((_3978 * (_255._m7.w * exp(fast::min((-_255._m9.w) * (_255._m6.y - _255._m6.w), 30.0)))) * _12176);
    }
    else
    {
        _12179 = 1.0 - exp(_3978 * _255._m7.w);
    }
    float3 _4053 = mix(mix(_12130, _11768, float3(_1879._m1.y)) + (((_1879._m5.xyz * _3957.xyz) * (float3(1.0) + in.m_3316.yzw)) * in.m_3571.z), _255._m7.xyz, float3(_12179));
    float3 _12180;
    if (_255._m33.w > 0.5)
    {
        _12180 = _4053 / (float3(1.0) + _4053);
    }
    else
    {
        _12180 = _4053;
    }
    out.m_4065 = float4(_12180, in.m_2973.w * in.m_3006.w);
    float2 _12296;
    do
    {
        if (in.m_4075.w <= 0.0)
        {
            _12296 = float2(0.0);
            break;
        }
        _12296 = ((in.m_4075.xy / float2(in.m_4075.w)) - (in.m_4074.xy / float2(in.m_4074.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4073 = _12296;
    return out;
}


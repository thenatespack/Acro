// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 2e8e577ee88f3c7d
// glsl-fnv1a64: a46ad71f169736b6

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

constant float3 _10840 = {};
constant float2 _10878 = {};
constant float4 _10893 = {};

constant spvUnsafeArray<float3, 4> _850 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1167 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1176 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1589 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4052 [[color(0)]];
    float2 m_4060 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2573 [[user(locn0)]];
    float3 m_1949 [[user(locn1)]];
    float2 m_2940 [[user(locn2)]];
    float4 m_2973 [[user(locn3)]];
    float3 m_1983 [[user(locn4)]];
    float4 m_3303 [[user(locn5)]];
    float4 m_4061 [[user(locn6)]];
    float4 m_4062 [[user(locn7)]];
    float4 m_1954 [[user(locn8)]];
    float4 m_2993 [[user(locn9)]];
    float4 m_3558 [[user(locn10)]];
    float3 m_2091 [[user(locn11)]];
    float3 m_2093 [[user(locn12)]];
    float3 m_2095 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1877& _1879 [[buffer(2)]], constant _2564& _2566 [[buffer(3)]], constant _2598& _2600 [[buffer(4)]], constant _2606& _2608 [[buffer(5)]], constant _2700& _2702 [[buffer(6)]], constant _2721& _2723 [[buffer(7)]], constant _253& _255 [[buffer(15)]], texture2d<float> _275 [[texture(0)]], texture2d<float> _2964 [[texture(1)]], texture2d<float> _3369 [[texture(2)]], texture2d<float> _2348 [[texture(3)]], texture2d<float> _2887 [[texture(4)]], texture2d<float> _3939 [[texture(5)]], texture2d<float> _1527 [[texture(6)]], texture2d<float> _1633 [[texture(7)]], sampler _275Smplr [[sampler(0)]], sampler _1529 [[sampler(1)]], sampler _1635 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2954 = float2(dot(_1879._m2.xy, in.m_2940) + _1879._m2.z, dot(_1879._m3.xy, in.m_2940) + _1879._m3.z);
    bool _2958 = _1879._m7.x > 0.0;
    float4 _10809;
    float3 _10827;
    float3 _10847;
    float2 _10866;
    float4 _10885;
    float2 _10910;
    float4 _10930;
    float2 _10957;
    float4 _10979;
    if (_2958)
    {
        float3 _4184 = fast::normalize(transpose(float3x3(in.m_2091, in.m_2093, in.m_2095)) * fast::normalize(in.m_1949));
        float3 _4190 = fast::max(abs(_4184) - float3(0.5), float3(0.0));
        float3 _4193 = _4190 * _4190;
        float3 _4205 = _4193 / float3(fast::max((_4193.x + _4193.y) + _4193.z, 9.9999999392252902907785028219223e-09));
        float3 _4208 = in.m_1983 * _1879._m7.x;
        float3 _4210 = dfdx(in.m_1983);
        float3 _4212 = _4210 * _1879._m7.x;
        float3 _4214 = dfdy(in.m_1983);
        float3 _4216 = _4214 * _1879._m7.x;
        bool _4275 = (_1879._m7.y > 0.5) && (_1879._m7.y < 1.5);
        float2 _10797;
        if (_4275)
        {
            _10797 = _4208.yz;
        }
        else
        {
            _10797 = float2(_4208.z, -_4208.y);
        }
        float2 _4224 = _10797 + _1879._m7.zw;
        bool _4292 = _1879._m7.y > 1.5;
        float2 _10798;
        if (_4292)
        {
            _10798 = _4208.zx;
        }
        else
        {
            _10798 = _4208.xz;
        }
        float2 _4229 = _10798 + _1879._m7.zw;
        float2 _10799;
        if (_4275)
        {
            _10799 = _4208.yx;
        }
        else
        {
            _10799 = float2(_4208.x, -_4208.y);
        }
        float2 _4234 = _10799 + _1879._m7.zw;
        float2 _10800;
        if (_4275)
        {
            _10800 = _4212.yz;
        }
        else
        {
            _10800 = float2(_4212.z, -_4212.y);
        }
        float2 _10801;
        if (_4275)
        {
            _10801 = _4216.yz;
        }
        else
        {
            _10801 = float2(_4216.z, -_4216.y);
        }
        float4 _4245 = float4(_10800, _10801);
        float2 _10802;
        if (_4292)
        {
            _10802 = _4212.zx;
        }
        else
        {
            _10802 = _4212.xz;
        }
        float2 _10803;
        if (_4292)
        {
            _10803 = _4216.zx;
        }
        else
        {
            _10803 = _4216.xz;
        }
        float4 _4256 = float4(_10802, _10803);
        float2 _10804;
        if (_4275)
        {
            _10804 = _4212.yx;
        }
        else
        {
            _10804 = float2(_4212.x, -_4212.y);
        }
        float2 _10805;
        if (_4275)
        {
            _10805 = _4216.yx;
        }
        else
        {
            _10805 = float2(_4216.x, -_4216.y);
        }
        float4 _4267 = float4(_10804, _10805);
        float _4431 = _4205.x;
        float4 _10806;
        if (_4431 > 0.0)
        {
            _10806 = _2964.sample(_1529, _4224, gradient2d(_4245.xy, _4245.zw)) * _4431;
        }
        else
        {
            _10806 = float4(0.0);
        }
        float _4450 = _4205.y;
        float4 _10807;
        if (_4450 > 0.0)
        {
            _10807 = _10806 + (_2964.sample(_1529, _4229, gradient2d(_4256.xy, _4256.zw)) * _4450);
        }
        else
        {
            _10807 = _10806;
        }
        float _4469 = _4205.z;
        float4 _10808;
        if (_4469 > 0.0)
        {
            _10808 = _10807 + (_2964.sample(_1529, _4234, gradient2d(_4267.xy, _4267.zw)) * _4469);
        }
        else
        {
            _10808 = _10807;
        }
        _10979 = _4267;
        _10957 = _4234;
        _10930 = _4256;
        _10910 = _4229;
        _10885 = _4245;
        _10866 = _4224;
        _10847 = _4205;
        _10827 = _4184;
        _10809 = _10808;
    }
    else
    {
        _10979 = _10893;
        _10957 = _10878;
        _10930 = _10893;
        _10910 = _10878;
        _10885 = _10893;
        _10866 = _10878;
        _10847 = _10840;
        _10827 = _10840;
        _10809 = _2964.sample(_1529, _2954);
    }
    float3 _2997 = ((in.m_2973.xyz * _1879._m0.xyz) * _10809.xyz) * in.m_2993.xyz;
    float3 _10812;
    if (_1879._m1.x > 0.5)
    {
        float2 _3012 = floor(in.m_2573.xz * float2(0.5));
        _10812 = _2997 * ((mod(abs(_3012.x + _3012.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _10812 = _2997;
    }
    float3 _11122;
    float _11631;
    float2 _11696;
    if (_1879._m3.w > 0.5)
    {
        float3 _4546;
        float2 _4553;
        float _10810;
        do
        {
            float3 _4517 = float4(_1879._m2.w, _1879._m3.w, 0.0, 0.0).xyy;
            float3 _4520 = floor(_4517 * float3(1.52587890625e-05));
            float3 _4525 = _4517 - (_4520 * 65536.0);
            float3 _4528 = floor(_4525 * float3(0.00390625));
            float3 _4536 = _4525 - (_4528 * 256.0);
            _4546 = (float3(_4536.x, _4528.x, _4520.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4553 = float2(_4536.y, _4528.y) * float2(0.0039215688593685626983642578125);
            float _4556 = _4520.y - 128.0;
            float _4562 = floor(_4556 * 0.03125) * 0.3333333432674407958984375;
            float3 _4568 = fast::normalize(in.m_1949);
            float _4572 = dot(_4568, in.m_1954.xyz);
            float _4584 = (_4572 / fast::max(length(in.m_1954.xyz - (_4568 * _4572)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4584) < (-2.0))
            {
                _10810 = 0.0;
                break;
            }
            float3 _4592 = in.m_1983 * (4.0 * exp2(mod(_4556, 32.0) * 0.3333333432674407958984375));
            float3 _4636 = floor(_4592);
            float3 _4639 = _4592 - _4636;
            float3 _4647 = (_4639 * _4639) * (float3(3.0) - (_4639 * 2.0));
            uint3 _4714 = uint3(int3(_4636));
            uint _4727 = (((_4714.x * 1597334677u) ^ (_4714.y * 3812015801u)) ^ (_4714.z * 2798796415u)) * 1597334677u;
            uint3 _4742 = uint3(int3(_4636 + float3(1.0, 0.0, 0.0)));
            uint _4755 = (((_4742.x * 1597334677u) ^ (_4742.y * 3812015801u)) ^ (_4742.z * 2798796415u)) * 1597334677u;
            float _4656 = _4647.x;
            uint3 _4770 = uint3(int3(_4636 + float3(0.0, 1.0, 0.0)));
            uint _4783 = (((_4770.x * 1597334677u) ^ (_4770.y * 3812015801u)) ^ (_4770.z * 2798796415u)) * 1597334677u;
            uint3 _4798 = uint3(int3(_4636 + float3(1.0, 1.0, 0.0)));
            uint _4811 = (((_4798.x * 1597334677u) ^ (_4798.y * 3812015801u)) ^ (_4798.z * 2798796415u)) * 1597334677u;
            float _4672 = _4647.y;
            uint3 _4826 = uint3(int3(_4636 + float3(0.0, 0.0, 1.0)));
            uint _4839 = (((_4826.x * 1597334677u) ^ (_4826.y * 3812015801u)) ^ (_4826.z * 2798796415u)) * 1597334677u;
            uint3 _4854 = uint3(int3(_4636 + float3(1.0, 0.0, 1.0)));
            uint _4867 = (((_4854.x * 1597334677u) ^ (_4854.y * 3812015801u)) ^ (_4854.z * 2798796415u)) * 1597334677u;
            uint3 _4882 = uint3(int3(_4636 + float3(0.0, 1.0, 1.0)));
            uint _4895 = (((_4882.x * 1597334677u) ^ (_4882.y * 3812015801u)) ^ (_4882.z * 2798796415u)) * 1597334677u;
            uint3 _4910 = uint3(int3(_4636 + float3(1.0)));
            uint _4923 = (((_4910.x * 1597334677u) ^ (_4910.y * 3812015801u)) ^ (_4910.z * 2798796415u)) * 1597334677u;
            float3 _4598 = (_4592 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4949 = floor(_4598);
            float3 _4952 = _4598 - _4949;
            float3 _4960 = (_4952 * _4952) * (float3(3.0) - (_4952 * 2.0));
            uint3 _5027 = uint3(int3(_4949));
            uint _5040 = (((_5027.x * 1597334677u) ^ (_5027.y * 3812015801u)) ^ (_5027.z * 2798796415u)) * 1597334677u;
            uint3 _5055 = uint3(int3(_4949 + float3(1.0, 0.0, 0.0)));
            uint _5068 = (((_5055.x * 1597334677u) ^ (_5055.y * 3812015801u)) ^ (_5055.z * 2798796415u)) * 1597334677u;
            float _4969 = _4960.x;
            uint3 _5083 = uint3(int3(_4949 + float3(0.0, 1.0, 0.0)));
            uint _5096 = (((_5083.x * 1597334677u) ^ (_5083.y * 3812015801u)) ^ (_5083.z * 2798796415u)) * 1597334677u;
            uint3 _5111 = uint3(int3(_4949 + float3(1.0, 1.0, 0.0)));
            uint _5124 = (((_5111.x * 1597334677u) ^ (_5111.y * 3812015801u)) ^ (_5111.z * 2798796415u)) * 1597334677u;
            float _4985 = _4960.y;
            uint3 _5139 = uint3(int3(_4949 + float3(0.0, 0.0, 1.0)));
            uint _5152 = (((_5139.x * 1597334677u) ^ (_5139.y * 3812015801u)) ^ (_5139.z * 2798796415u)) * 1597334677u;
            uint3 _5167 = uint3(int3(_4949 + float3(1.0, 0.0, 1.0)));
            uint _5180 = (((_5167.x * 1597334677u) ^ (_5167.y * 3812015801u)) ^ (_5167.z * 2798796415u)) * 1597334677u;
            uint3 _5195 = uint3(int3(_4949 + float3(0.0, 1.0, 1.0)));
            uint _5208 = (((_5195.x * 1597334677u) ^ (_5195.y * 3812015801u)) ^ (_5195.z * 2798796415u)) * 1597334677u;
            uint3 _5223 = uint3(int3(_4949 + float3(1.0)));
            uint _5236 = (((_5223.x * 1597334677u) ^ (_5223.y * 3812015801u)) ^ (_5223.z * 2798796415u)) * 1597334677u;
            float _4603 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4562);
            float _4607 = ((mix(mix(mix(float((_4727 ^ (_4727 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4755 ^ (_4755 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4656), mix(float((_4783 ^ (_4783 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4811 ^ (_4811 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4656), _4672), mix(mix(float((_4839 ^ (_4839 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4867 ^ (_4867 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4656), mix(float((_4895 ^ (_4895 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4923 ^ (_4923 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4656), _4672), _4647.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5040 ^ (_5040 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5068 ^ (_5068 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4969), mix(float((_5096 ^ (_5096 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5124 ^ (_5124 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4969), _4985), mix(mix(float((_5152 ^ (_5152 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5180 ^ (_5180 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4969), mix(float((_5208 ^ (_5208 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5236 ^ (_5236 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4969), _4985), _4960.z) * 0.3499999940395355224609375)) - 0.5;
            _10810 = smoothstep(-_4603, _4603, (_4584 + (-24.450000762939453125)) + (_4607 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4562)));
            break;
        } while(false);
        _11696 = _4553;
        _11631 = _10810;
        _11122 = mix(_10812, (in.m_2973.xyz * _4546) * mix(float3(1.0), _10809.xyz * 2.0, float3(0.5)), float3(_10810));
    }
    else
    {
        _11696 = float2(0.0);
        _11631 = 0.0;
        _11122 = _10812;
    }
    float3 _3054 = fast::normalize(in.m_1949);
    bool _3058 = _1879._m6.w < (-0.5);
    float3 _10816;
    float3 _10824;
    float4 _11523;
    if (_3058)
    {
        float4 _3068 = _2887.sample(_1529, in.m_2940);
        float3 _3078 = in.m_1954.xyz - (_3054 * dot(_3054, in.m_1954.xyz));
        float3 _10815;
        if (dot(_3078, _3078) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3087 = fast::normalize(_3078);
            _10815 = fast::normalize(((_3087 * ((_3068.x * 2.0) - 1.0)) + ((cross(_3054, _3087) * ((in.m_1954.w < 0.0) ? (-1.0) : 1.0)) * ((_3068.y * 2.0) - 1.0))) + (_3054 * ((_3068.z * 2.0) - 1.0)));
        }
        else
        {
            _10815 = _3054;
        }
        float3 _10842;
        if (_2958)
        {
            _10842 = fast::normalize(transpose(float3x3(in.m_2091, in.m_2093, in.m_2095)) * _10815);
        }
        else
        {
            _10842 = _10827;
        }
        _11523 = _3068;
        _10824 = _10842;
        _10816 = _10815;
    }
    else
    {
        _11523 = float4(0.5, 0.5, 1.0, 1.0);
        _10824 = _10827;
        _10816 = _3054;
    }
    bool _3143 = _1879._m6.y > 0.5;
    float3 _11002;
    if (_3143 && _2958)
    {
        bool _5283 = (_1879._m7.y > 0.5) && (_1879._m7.y < 1.5);
        float3 _5286 = sign(_10824 + float3(9.9999999747524270787835121154785e-07));
        float3 _10948;
        if (_10847.x > 0.0)
        {
            bool3 _5292 = bool3(_5283);
            float3 _5293 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5292);
            float3 _5296 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5292);
            float3 _5301 = float3(_5286.x, 0.0, 0.0);
            float4 _5414 = _2348.sample(_1529, _10866, gradient2d(_10885.xy, _10885.zw));
            float3 _10898;
            if (_1879._m6.z > 0.5)
            {
                float2 _10897;
                if (_1879._m6.z > 1.5)
                {
                    _10897 = _5414.xw;
                }
                else
                {
                    _10897 = _5414.xy;
                }
                float2 _5476 = (_10897 * 2.0) - float2(1.0);
                _10898 = float3(_5476, sqrt(fast::clamp(1.0 - dot(_5476, _5476), 0.0, 1.0)));
            }
            else
            {
                _10898 = (_5414.xyz * 2.0) - float3(1.0);
            }
            float2 _5498 = _10898.xy * _1879._m4.z;
            float3 _10521 = _10898;
            _10521.x = _5498.x;
            _10521.y = _5498.y;
            float3 _5426 = float3(dot(_10824, _5293), dot(_10824, _5296), dot(_10824, _5301)) + float3(0.0, 0.0, 1.0);
            float3 _5428 = _10521 * float3(-1.0, -1.0, 1.0);
            float3 _5439 = ((_5426 * dot(_5426, _5428)) / float3(_5426.z)) - _5428;
            _10948 = (((_5293 * _5439.x) + (_5296 * _5439.y)) + (_5301 * _5439.z)) * _10847.x;
        }
        else
        {
            _10948 = float3(0.0);
        }
        float3 _10997;
        if (_10847.y > 0.0)
        {
            bool3 _5317 = bool3(_1879._m7.y > 1.5);
            float3 _5318 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5317);
            float3 _5322 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5317);
            float3 _5327 = float3(0.0, _5286.y, 0.0);
            float4 _5519 = _2348.sample(_1529, _10910, gradient2d(_10930.xy, _10930.zw));
            float3 _10942;
            if (_1879._m6.z > 0.5)
            {
                float2 _10941;
                if (_1879._m6.z > 1.5)
                {
                    _10941 = _5519.xw;
                }
                else
                {
                    _10941 = _5519.xy;
                }
                float2 _5581 = (_10941 * 2.0) - float2(1.0);
                _10942 = float3(_5581, sqrt(fast::clamp(1.0 - dot(_5581, _5581), 0.0, 1.0)));
            }
            else
            {
                _10942 = (_5519.xyz * 2.0) - float3(1.0);
            }
            float2 _5603 = _10942.xy * _1879._m4.z;
            float3 _10532 = _10942;
            _10532.x = _5603.x;
            _10532.y = _5603.y;
            float3 _5531 = float3(dot(_10824, _5318), dot(_10824, _5322), dot(_10824, _5327)) + float3(0.0, 0.0, 1.0);
            float3 _5533 = _10532 * float3(-1.0, -1.0, 1.0);
            float3 _5544 = ((_5531 * dot(_5531, _5533)) / float3(_5531.z)) - _5533;
            _10997 = _10948 + ((((_5318 * _5544.x) + (_5322 * _5544.y)) + (_5327 * _5544.z)) * _10847.y);
        }
        else
        {
            _10997 = _10948;
        }
        float3 _10998;
        if (_10847.z > 0.0)
        {
            bool3 _5342 = bool3(_5283);
            float3 _5343 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5342);
            float3 _5346 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5342);
            float3 _5351 = float3(0.0, 0.0, _5286.z);
            float4 _5624 = _2348.sample(_1529, _10957, gradient2d(_10979.xy, _10979.zw));
            float3 _10991;
            if (_1879._m6.z > 0.5)
            {
                float2 _10990;
                if (_1879._m6.z > 1.5)
                {
                    _10990 = _5624.xw;
                }
                else
                {
                    _10990 = _5624.xy;
                }
                float2 _5686 = (_10990 * 2.0) - float2(1.0);
                _10991 = float3(_5686, sqrt(fast::clamp(1.0 - dot(_5686, _5686), 0.0, 1.0)));
            }
            else
            {
                _10991 = (_5624.xyz * 2.0) - float3(1.0);
            }
            float2 _5708 = _10991.xy * _1879._m4.z;
            float3 _10543 = _10991;
            _10543.x = _5708.x;
            _10543.y = _5708.y;
            float3 _5636 = float3(dot(_10824, _5343), dot(_10824, _5346), dot(_10824, _5351)) + float3(0.0, 0.0, 1.0);
            float3 _5638 = _10543 * float3(-1.0, -1.0, 1.0);
            float3 _5649 = ((_5636 * dot(_5636, _5638)) / float3(_5636.z)) - _5638;
            _10998 = _10997 + ((((_5343 * _5649.x) + (_5346 * _5649.y)) + (_5351 * _5649.z)) * _10847.z);
        }
        else
        {
            _10998 = _10997;
        }
        float3 _5372 = cross(in.m_2091, in.m_2093);
        _11002 = fast::normalize((float3x3(cross(in.m_2093, in.m_2095), cross(in.m_2095, in.m_2091), _5372) * _10998) * ((dot(_5372, in.m_2095) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11003;
        if (_3143)
        {
            float3 _3164 = in.m_1954.xyz - (_10816 * dot(_10816, in.m_1954.xyz));
            float3 _11004;
            if (dot(_3164, _3164) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3172 = fast::normalize(_3164);
                float4 _3187 = _2348.sample(_1529, _2954);
                float3 _10819;
                if (_1879._m6.z > 0.5)
                {
                    float2 _10818;
                    if (_1879._m6.z > 1.5)
                    {
                        _10818 = _3187.xw;
                    }
                    else
                    {
                        _10818 = _3187.xy;
                    }
                    float2 _3208 = (_10818 * 2.0) - float2(1.0);
                    _10819 = float3(_3208, sqrt(fast::clamp(1.0 - dot(_3208, _3208), 0.0, 1.0)));
                }
                else
                {
                    _10819 = (_3187.xyz * 2.0) - float3(1.0);
                }
                float2 _3230 = _10819.xy * _1879._m4.z;
                _11004 = fast::normalize(((_3172 * _3230.x) + ((cross(_10816, _3172) * ((in.m_1954.w < 0.0) ? (-1.0) : 1.0)) * _3230.y)) + (_10816 * _10819.z));
            }
            else
            {
                _11004 = _10816;
            }
            _11003 = _11004;
        }
        else
        {
            _11003 = _10816;
        }
        _11002 = _11003;
    }
    bool _3253 = _1879._m5.w > 0.5;
    float _10999;
    if (_3253)
    {
        _10999 = fast::clamp(_1879._m1.z, 0.0, 1.0);
    }
    else
    {
        _10999 = 0.0;
    }
    bool _3271;
    if (_3253)
    {
        _3271 = !gl_FrontFacing;
    }
    else
    {
        _3271 = _3253;
    }
    float3 _11773;
    if (_3271 && (_10999 <= 0.0))
    {
        _11773 = -_11002;
    }
    else
    {
        _11773 = _11002;
    }
    float3 _3283 = fast::normalize(_255._m4.xyz);
    float3 _3289 = _255._m6.xyz - in.m_2573;
    float3 _3290 = fast::normalize(_3289);
    float3 _3295 = fast::normalize(_3283 + _3290);
    float3 _3301 = _3054 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3306 = in.m_3303.x > 0.5;
    float3 _11754;
    float _11826;
    if ((_255._m5.w > 0.5) && _3306)
    {
        float _11082;
        float3 _11083;
        do
        {
            int _5742 = int(_255._m21.x);
            float _5750 = dot(_255._m20.xyz, in.m_2573) + _255._m20.w;
            int _11005;
            _11005 = 0;
            for (;;)
            {
                bool _5756 = _11005 < (_5742 - 1);
                bool _5764;
                if (_5756)
                {
                    _5764 = _5750 > _255._m16[_11005];
                }
                else
                {
                    _5764 = _5756;
                }
                if (_5764)
                {
                    _11005++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5750 > _255._m16[_11005])
            {
                _11083 = float3(1.0);
                _11082 = 1.0;
                break;
            }
            float _5885;
            bool _5886;
            float _5782 = dot(_3301, _3283);
            float _5788 = sqrt(fast::max(1.0 - (_5782 * _5782), 0.0));
            float _11007;
            do
            {
                _5885 = _255._m25.z;
                _5886 = _5885 <= 0.0;
                if (_5886)
                {
                    _11007 = _255._m22.z;
                    break;
                }
                _11007 = fast::max(_255._m25.w * (length(float3(_255._m14[_11005][0].x, _255._m14[_11005][1].x, _255._m14[_11005][2].x)) / length(float3(_255._m14[0][0].x, _255._m14[0][1].x, _255._m14[0][2].x))), fast::min(_255._m25.w, 1.0));
                break;
            } while(false);
            float _11025;
            do
            {
                float4 _5943 = _255._m14[_11005] * float4(in.m_2573 + (_3301 * (_255._m18[_11005] * (1.0 + (_11007 * _5788)))), 1.0);
                float _5946 = _5943.x;
                bool _5947 = _5946 < 0.0;
                bool _5954;
                if (!_5947)
                {
                    _5954 = _5946 > 1.0;
                }
                else
                {
                    _5954 = _5947;
                }
                bool _5961;
                if (!_5954)
                {
                    _5961 = _5943.y < 0.0;
                }
                else
                {
                    _5961 = _5954;
                }
                bool _5968;
                if (!_5961)
                {
                    _5968 = _5943.y > 1.0;
                }
                else
                {
                    _5968 = _5961;
                }
                if (_5968)
                {
                    _11025 = 1.0;
                    break;
                }
                float2 _5981 = float2(float(_11005 & 1), float(_11005 >> 1)) * _255._m23.xy;
                float _5988 = fast::min(_5943.z, 1.0) - _255._m19[_11005];
                float2 _6011 = _5981 + (_5943.xy * _255._m23.xy);
                float2 _6024 = _255._m22.xy * 0.5;
                float4 _6037 = float4(_5981 + _6024, (_5981 + _255._m23.xy) - _6024);
                float _11023;
                do
                {
                    int _6054 = int(_5885);
                    if (_6054 > 0)
                    {
                        float2 _6088 = _255._m22.xy * _11007;
                        float _6090 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6098 = 1.0 / float(_6054);
                        float _11021;
                        float _11022;
                        float2 _11024;
                        _11024 = float2(cos(_6090), sin(_6090));
                        _11022 = 0.0;
                        _11021 = 0.0;
                        for (int _11020 = 0; _11020 < _6054; )
                        {
                            float _6109 = (float(_11020) + 0.5) * _6098;
                            float _6116 = 1.0 - (0.5 * _6109);
                            float2 _6126 = fast::clamp(_6011 + ((_11024 * sqrt(_6109)) * _6088), _6037.xy, _6037.zw);
                            _11024 = float2((_11024.x * (-0.7373688220977783203125)) - (_11024.y * 0.675490319728851318359375), (_11024.x * 0.675490319728851318359375) + (_11024.y * (-0.7373688220977783203125)));
                            _11022 += _6116;
                            _11021 += (_6116 * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6126, _5988).xy, _5988));
                            _11020++;
                            continue;
                        }
                        _11023 = _11021 / _11022;
                        break;
                    }
                    float _11019;
                    do
                    {
                        int _6195 = int(_255._m22.z);
                        if (_6195 <= 0)
                        {
                            _11019 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_6011, _6037.xy, _6037.zw), _5988).xy, _5988);
                            break;
                        }
                        float2 _6218 = (_6011 / _255._m22.xy) + float2(0.5);
                        float2 _6219 = floor(_6218);
                        float2 _6224 = _6218 - _6219;
                        float2 _6227 = _6219 - float2(0.5);
                        bool _6231 = _6195 == 1;
                        spvUnsafeArray<float2, 3> _6179;
                        spvUnsafeArray<float2, 3> _6180;
                        if (_6231)
                        {
                            float2 _6234 = _6224 * 2.0;
                            _6179[0] = float2(3.0) - _6234;
                            _6179[1] = float2(1.0) + _6234;
                            _6180[0] = ((float2(2.0) - _6224) / _6179[0]) - float2(1.0);
                            _6180[1] = (_6224 / _6179[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6261 = _6224 * 3.0;
                            _6179[0] = float2(4.0) - _6261;
                            _6179[1] = float2(7.0);
                            _6179[2] = float2(1.0) + _6261;
                            _6180[0] = ((float2(3.0) - (_6224 * 2.0)) / _6179[0]) - float2(2.0);
                            _6180[1] = (float2(3.0) + _6224) / _6179[1];
                            _6180[2] = (_6224 / _6179[2]) + float2(2.0);
                        }
                        int _12362 = _6231 ? 2 : 3;
                        int _11009;
                        float _11012;
                        _11012 = 0.0;
                        _11009 = 0;
                        float _11018;
                        for (; _11009 < _12362; _11012 = _11018, _11009++)
                        {
                            _11018 = _11012;
                            for (int _11015 = 0; _11015 < _12362; )
                            {
                                float2 _6323 = fast::clamp(_255._m22.xy * (_6227 + float2(_6180[_11015].x, _6180[_11009].y)), _6037.xy, _6037.zw);
                                _11018 += ((_6179[_11015].x * _6179[_11009].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6323, _5988).xy, _5988));
                                _11015++;
                                continue;
                            }
                        }
                        _11019 = _11012 * (_6231 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11023 = _11019;
                    break;
                } while(false);
                _11025 = _11023;
                break;
            } while(false);
            float3 _11077;
            float _11080;
            if (_5750 > _255._m17[_11005])
            {
                float _5824 = (_5750 - _255._m17[_11005]) / (_255._m16[_11005] - _255._m17[_11005]);
                int _5826 = _11005 + 1;
                float3 _11078;
                float _11081;
                if (_5826 < _5742)
                {
                    float _11036;
                    do
                    {
                        if (_5886)
                        {
                            _11036 = _255._m22.z;
                            break;
                        }
                        _11036 = fast::max(_255._m25.w * (length(float3(_255._m14[_5826][0].x, _255._m14[_5826][1].x, _255._m14[_5826][2].x)) / length(float3(_255._m14[0][0].x, _255._m14[0][1].x, _255._m14[0][2].x))), fast::min(_255._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11055;
                    do
                    {
                        float4 _6422 = _255._m14[_5826] * float4(in.m_2573 + (_3301 * (_255._m18[_5826] * (1.0 + (_11036 * _5788)))), 1.0);
                        float _6425 = _6422.x;
                        bool _6426 = _6425 < 0.0;
                        bool _6433;
                        if (!_6426)
                        {
                            _6433 = _6425 > 1.0;
                        }
                        else
                        {
                            _6433 = _6426;
                        }
                        bool _6440;
                        if (!_6433)
                        {
                            _6440 = _6422.y < 0.0;
                        }
                        else
                        {
                            _6440 = _6433;
                        }
                        bool _6447;
                        if (!_6440)
                        {
                            _6447 = _6422.y > 1.0;
                        }
                        else
                        {
                            _6447 = _6440;
                        }
                        if (_6447)
                        {
                            _11055 = 1.0;
                            break;
                        }
                        float2 _6460 = float2(float(_5826 & 1), float(_5826 >> 1)) * _255._m23.xy;
                        float _6467 = fast::min(_6422.z, 1.0) - _255._m19[_5826];
                        float2 _6490 = _6460 + (_6422.xy * _255._m23.xy);
                        float2 _6503 = _255._m22.xy * 0.5;
                        float4 _6516 = float4(_6460 + _6503, (_6460 + _255._m23.xy) - _6503);
                        float _11053;
                        do
                        {
                            int _6533 = int(_5885);
                            if (_6533 > 0)
                            {
                                float2 _6567 = _255._m22.xy * _11036;
                                float _6569 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6577 = 1.0 / float(_6533);
                                float _11051;
                                float _11052;
                                float2 _11054;
                                _11054 = float2(cos(_6569), sin(_6569));
                                _11052 = 0.0;
                                _11051 = 0.0;
                                for (int _11050 = 0; _11050 < _6533; )
                                {
                                    float _6588 = (float(_11050) + 0.5) * _6577;
                                    float _6595 = 1.0 - (0.5 * _6588);
                                    float2 _6605 = fast::clamp(_6490 + ((_11054 * sqrt(_6588)) * _6567), _6516.xy, _6516.zw);
                                    _11054 = float2((_11054.x * (-0.7373688220977783203125)) - (_11054.y * 0.675490319728851318359375), (_11054.x * 0.675490319728851318359375) + (_11054.y * (-0.7373688220977783203125)));
                                    _11052 += _6595;
                                    _11051 += (_6595 * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6605, _6467).xy, _6467));
                                    _11050++;
                                    continue;
                                }
                                _11053 = _11051 / _11052;
                                break;
                            }
                            float _11049;
                            do
                            {
                                int _6674 = int(_255._m22.z);
                                if (_6674 <= 0)
                                {
                                    _11049 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_6490, _6516.xy, _6516.zw), _6467).xy, _6467);
                                    break;
                                }
                                float2 _6697 = (_6490 / _255._m22.xy) + float2(0.5);
                                float2 _6698 = floor(_6697);
                                float2 _6703 = _6697 - _6698;
                                float2 _6706 = _6698 - float2(0.5);
                                bool _6710 = _6674 == 1;
                                spvUnsafeArray<float2, 3> _6658;
                                spvUnsafeArray<float2, 3> _6659;
                                if (_6710)
                                {
                                    float2 _6713 = _6703 * 2.0;
                                    _6658[0] = float2(3.0) - _6713;
                                    _6658[1] = float2(1.0) + _6713;
                                    _6659[0] = ((float2(2.0) - _6703) / _6658[0]) - float2(1.0);
                                    _6659[1] = (_6703 / _6658[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6740 = _6703 * 3.0;
                                    _6658[0] = float2(4.0) - _6740;
                                    _6658[1] = float2(7.0);
                                    _6658[2] = float2(1.0) + _6740;
                                    _6659[0] = ((float2(3.0) - (_6703 * 2.0)) / _6658[0]) - float2(2.0);
                                    _6659[1] = (float2(3.0) + _6703) / _6658[1];
                                    _6659[2] = (_6703 / _6658[2]) + float2(2.0);
                                }
                                int _12364 = _6710 ? 2 : 3;
                                int _11039;
                                float _11042;
                                _11042 = 0.0;
                                _11039 = 0;
                                float _11048;
                                for (; _11039 < _12364; _11042 = _11048, _11039++)
                                {
                                    _11048 = _11042;
                                    for (int _11045 = 0; _11045 < _12364; )
                                    {
                                        float2 _6802 = fast::clamp(_255._m22.xy * (_6706 + float2(_6659[_11045].x, _6659[_11039].y)), _6516.xy, _6516.zw);
                                        _11048 += ((_6658[_11045].x * _6658[_11039].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6802, _6467).xy, _6467));
                                        _11045++;
                                        continue;
                                    }
                                }
                                _11049 = _11042 * (_6710 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11053 = _11049;
                            break;
                        } while(false);
                        _11055 = _11053;
                        break;
                    } while(false);
                    _11081 = mix(_11025, _11055, _5824);
                    _11078 = mix(_850[_11005], _850[_5826], float3(_5824));
                }
                else
                {
                    _11081 = mix(_11025, 1.0, _5824);
                    _11078 = _850[_11005];
                }
                _11080 = _11081;
                _11077 = _11078;
            }
            else
            {
                _11080 = _11025;
                _11077 = _850[_11005];
            }
            _11083 = select(float3(1.0), _11077, bool3(_255._m22.w > 0.5));
            _11082 = _11080;
            break;
        } while(false);
        _11826 = _11082;
        _11754 = _11122 * _11083;
    }
    else
    {
        _11826 = 1.0;
        _11754 = _11122;
    }
    float3 _3332 = _255._m5.xyz * _255._m4.w;
    bool _3336 = _1879._m6.w > 0.5;
    float _11470;
    if (_3336)
    {
        _11470 = 1.0;
    }
    else
    {
        float4 _11469;
        if (_2958)
        {
            float4 _11381;
            if (_10847.x > 0.0)
            {
                _11381 = _2887.sample(_1529, _10866, gradient2d(_10885.xy, _10885.zw)) * _10847.x;
            }
            else
            {
                _11381 = float4(0.0);
            }
            float4 _11467;
            if (_10847.y > 0.0)
            {
                _11467 = _11381 + (_2887.sample(_1529, _10910, gradient2d(_10930.xy, _10930.zw)) * _10847.y);
            }
            else
            {
                _11467 = _11381;
            }
            float4 _11468;
            if (_10847.z > 0.0)
            {
                _11468 = _11467 + (_2887.sample(_1529, _10957, gradient2d(_10979.xy, _10979.zw)) * _10847.z);
            }
            else
            {
                _11468 = _11467;
            }
            _11469 = _11468;
        }
        else
        {
            _11469 = _2887.sample(_1529, _2954);
        }
        _11470 = 1.0 + (_1879._m4.w * (_11469.x - 1.0));
    }
    float _11568;
    if (_3058)
    {
        float4 _11509;
        if (_2958)
        {
            float4 _11495;
            if (_10847.x > 0.0)
            {
                _11495 = _3369.sample(_1529, _10866, gradient2d(_10885.xy, _10885.zw)) * _10847.x;
            }
            else
            {
                _11495 = float4(0.0);
            }
            float4 _11507;
            if (_10847.y > 0.0)
            {
                _11507 = _11495 + (_3369.sample(_1529, _10910, gradient2d(_10930.xy, _10930.zw)) * _10847.y);
            }
            else
            {
                _11507 = _11495;
            }
            float4 _11508;
            if (_10847.z > 0.0)
            {
                _11508 = _11507 + (_3369.sample(_1529, _10957, gradient2d(_10979.xy, _10979.zw)) * _10847.z);
            }
            else
            {
                _11508 = _11507;
            }
            _11509 = _11508;
        }
        else
        {
            _11509 = _3369.sample(_1529, _2954);
        }
        _11568 = (1.0 + (_1879._m4.w * (_11509.x - 1.0))) * _11523.w;
    }
    else
    {
        _11568 = _11470;
    }
    float _3388 = abs(in.m_1954.w);
    float _11928;
    if (_3388 > 0.0)
    {
        _11928 = _11568 * fast::min(_3388, 1.0);
    }
    else
    {
        _11928 = _11568;
    }
    float3 _12116;
    if (!_3253)
    {
        float _3404 = dot(_11773, _3283);
        float3 _12108;
        if (_255._m29.x > 0.5)
        {
            float _7013 = (_255._m29.z * _11773.x) - (_255._m29.w * _11773.z);
            float _7026 = (_255._m29.w * _11773.x) + (_255._m29.z * _11773.z);
            float _7044 = 1.09254801273345947265625 * _7013;
            spvUnsafeArray<float, 9> _10421 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11773.y, 0.48860299587249755859375 * _7026, 0.48860299587249755859375 * _7013, _7044 * _11773.y, (1.09254801273345947265625 * _11773.y) * _7026, 0.3153919875621795654296875 * (((3.0 * _7026) * _7026) - 1.0), _7044 * _7026, 0.546274006366729736328125 * ((_7013 * _7013) - (_11773.y * _11773.y)) });
            spvUnsafeArray<float, 9> _6958 = _10421;
            float3 _12107;
            _12107 = float3(0.0);
            for (int _12106 = 0; _12106 < 9; )
            {
                _12107 += (_1527.read(uint2((int2(496, 256) + int2(_12106, 0))), 0).xyz * _6958[_12106]);
                _12106++;
                continue;
            }
            _12108 = fast::max(_12107, float3(0.0)) * _255._m29.y;
        }
        else
        {
            _12108 = mix(_255._m9.xyz, _255._m8.xyz, float3((_11773.y * 0.5) + 0.5)) * _255._m8.w;
        }
        float3 _3454 = (_11754 * ((_12108 * _11928) + ((_3332 * fast::max(_3404, 0.0)) * _11826))) + ((_3332 * ((powr(fast::max(dot(_11773, _3295), 0.0), _1879._m1.w) * _1879._m1.z) * step(0.0, _3404))) * _11826);
        float3 _12117;
        if (_255._m13.w > 0.5)
        {
            float2 _7129 = fast::clamp(floor(gl_FragCoord.xy * _255._m12.xy), float2(0.0), _255._m13.xy - float2(1.0));
            uint _7157 = uint((((fast::clamp(floor((log2(fast::max(dot(_255._m11.xyz, in.m_2573) + _255._m11.w, 9.9999999747524270787835121154785e-07)) * _255._m12.z) + _255._m12.w), 0.0, _255._m13.z - 1.0) * _255._m13.y) + _7129.y) * _255._m13.x) + _7129.x);
            uint _7159 = _7157 >> uint(2);
            uint _7161 = _7157 & 3u;
            uint _7165 = _2702._m0[_7159][_7161] & 65535u;
            uint _7167 = _2702._m0[_7159][_7161] >> uint(16);
            float3 _12118;
            _12118 = _3454;
            float3 _3535;
            spvUnsafeArray<float2, 3> _7724;
            spvUnsafeArray<float2, 3> _7725;
            spvUnsafeArray<float2, 3> _8080;
            spvUnsafeArray<float2, 3> _8081;
            for (uint _12115 = _7165; _12115 < (_7165 + _7167); _12118 = _3535, _12115++)
            {
                uint _7173 = _12115 / 3u;
                uint _7186 = (_2723._m0[_7173 >> uint(2)][_7173 & 3u] >> ((_12115 - (_7173 * 3u)) * 10u)) & 1023u;
                float3 _7203 = _2566._m0[_7186].xyz - in.m_2573;
                float _7206 = dot(_7203, _7203);
                float _7210 = _7206 * _2566._m0[_7186].w;
                float _7215 = fast::clamp(1.0 - (_7210 * _7210), 0.0, 1.0);
                float3 _7220 = _7203 * rsqrt(fast::max(_7206, 9.9999999392252902907785028219223e-09));
                float _7238 = fast::clamp((dot(-_7220, _2608._m0[_7186].xyz) * _2600._m0[_7186].w) + _2608._m0[_7186].w, 0.0, 1.0);
                float3 _7251 = _2600._m0[_7186].xyz * ((((_7215 * _7215) * _7238) * _7238) / fast::max(_7206, 9.9999997473787516355514526367188e-05));
                float3 _12270;
                if (_3306)
                {
                    float _12204;
                    do
                    {
                        uint _7289 = uint(_255._m21.z);
                        if (_7186 < _7289)
                        {
                            float _7311 = _255._m26[_7186].z * fast::max((_255._m15[_7186] * float4(in.m_2573, 1.0)).w, 0.0);
                            float4 _7335 = _255._m15[_7186] * float4((in.m_2573 + (_3301 * (_7311 * _255._m25.x))) + (_7220 * (_7311 * _255._m25.y)), 1.0);
                            float _7337 = _7335.w;
                            if (_7337 <= 0.0)
                            {
                                _12204 = 1.0;
                                break;
                            }
                            float3 _7346 = _7335.xyz / float3(_7337);
                            float _7348 = _7346.x;
                            bool _7349 = _7348 < 0.0;
                            bool _7356;
                            if (!_7349)
                            {
                                _7356 = _7348 > 1.0;
                            }
                            else
                            {
                                _7356 = _7349;
                            }
                            bool _7363;
                            if (!_7356)
                            {
                                _7363 = _7346.y < 0.0;
                            }
                            else
                            {
                                _7363 = _7356;
                            }
                            bool _7370;
                            if (!_7363)
                            {
                                _7370 = _7346.y > 1.0;
                            }
                            else
                            {
                                _7370 = _7363;
                            }
                            bool _7377;
                            if (!_7370)
                            {
                                _7377 = _7346.z > 1.0;
                            }
                            else
                            {
                                _7377 = _7370;
                            }
                            if (_7377)
                            {
                                _12204 = 1.0;
                                break;
                            }
                            float _7383 = _7346.z;
                            float2 _7556 = _255._m26[_7186].xy + (_7346.xy * _255._m23.zw);
                            float2 _7569 = _255._m22.xy * 0.5;
                            float4 _7582 = float4(_255._m26[_7186].xy + _7569, (_255._m26[_7186].xy + _255._m23.zw) - _7569);
                            float _12202;
                            do
                            {
                                int _7599 = int(_255._m25.z);
                                if (_7599 > 0)
                                {
                                    float2 _7633 = _255._m22.xy * _255._m25.w;
                                    float _7635 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _7643 = 1.0 / float(_7599);
                                    float _12200;
                                    float _12201;
                                    float2 _12203;
                                    _12203 = float2(cos(_7635), sin(_7635));
                                    _12201 = 0.0;
                                    _12200 = 0.0;
                                    for (int _12199 = 0; _12199 < _7599; )
                                    {
                                        float _7654 = (float(_12199) + 0.5) * _7643;
                                        float2 _7658 = _12203 * sqrt(_7654);
                                        float _7661 = 1.0 - (0.5 * _7654);
                                        _12203 = float2((_12203.x * (-0.7373688220977783203125)) - (_12203.y * 0.675490319728851318359375), (_12203.x * 0.675490319728851318359375) + (_12203.y * (-0.7373688220977783203125)));
                                        _12201 += _7661;
                                        _12200 += (_7661 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7556 + (_7658 * _7633), _7582.xy, _7582.zw), _7383).xy, _7383));
                                        _12199++;
                                        continue;
                                    }
                                    _12202 = _12200 / _12201;
                                    break;
                                }
                                float _12198;
                                do
                                {
                                    int _7740 = int(_255._m22.z);
                                    if (_7740 <= 0)
                                    {
                                        float2 _7750 = fast::clamp(_7556, _7582.xy, _7582.zw);
                                        _12198 = spvDepthCast(_275).sample_compare(_275Smplr, float3(_7750, _7383).xy, _7383);
                                        break;
                                    }
                                    float2 _7763 = (_7556 / _255._m22.xy) + float2(0.5);
                                    float2 _7764 = floor(_7763);
                                    float2 _7769 = _7763 - _7764;
                                    float2 _7772 = _7764 - float2(0.5);
                                    bool _7776 = _7740 == 1;
                                    if (_7776)
                                    {
                                        float2 _7779 = _7769 * 2.0;
                                        _7724[0] = float2(3.0) - _7779;
                                        _7724[1] = float2(1.0) + _7779;
                                        _7725[0] = ((float2(2.0) - _7769) / _7724[0]) - float2(1.0);
                                        _7725[1] = (_7769 / _7724[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _7806 = _7769 * 3.0;
                                        _7724[0] = float2(4.0) - _7806;
                                        _7724[1] = float2(7.0);
                                        _7724[2] = float2(1.0) + _7806;
                                        _7725[0] = ((float2(3.0) - (_7769 * 2.0)) / _7724[0]) - float2(2.0);
                                        _7725[1] = (float2(3.0) + _7769) / _7724[1];
                                        _7725[2] = (_7769 / _7724[2]) + float2(2.0);
                                    }
                                    int _12368 = _7776 ? 2 : 3;
                                    int _12188;
                                    float _12191;
                                    _12191 = 0.0;
                                    _12188 = 0;
                                    float _12197;
                                    for (; _12188 < _12368; _12191 = _12197, _12188++)
                                    {
                                        _12197 = _12191;
                                        for (int _12194 = 0; _12194 < _12368; )
                                        {
                                            _12197 += ((_7724[_12194].x * _7724[_12188].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_7772 + float2(_7725[_12194].x, _7725[_12188].y)), _7582.xy, _7582.zw), _7383).xy, _7383));
                                            _12194++;
                                            continue;
                                        }
                                    }
                                    _12198 = _12191 * (_7776 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12202 = _12198;
                                break;
                            } while(false);
                            _12204 = _12202;
                            break;
                        }
                        uint _7395 = _7186 - _7289;
                        if (_7395 >= uint(_255._m21.w))
                        {
                            _12204 = 1.0;
                            break;
                        }
                        float _7416 = _255._m27[_7395].w * length(in.m_2573 - _255._m27[_7395].xyz);
                        float3 _7434 = ((in.m_2573 + (_3301 * (_7416 * _255._m25.x))) + (_7220 * (_7416 * _255._m25.y))) - _255._m27[_7395].xyz;
                        float3 _7436 = abs(_7434);
                        float _7438 = _7436.x;
                        float _7440 = _7436.y;
                        bool _7441 = _7438 >= _7440;
                        bool _7449;
                        if (_7441)
                        {
                            _7449 = _7438 >= _7436.z;
                        }
                        else
                        {
                            _7449 = _7441;
                        }
                        float _12168;
                        int _12170;
                        if (_7449)
                        {
                            _12170 = (_7434.x > 0.0) ? 0 : 1;
                            _12168 = _7438;
                        }
                        else
                        {
                            float _7461 = _7436.z;
                            bool _7462 = _7440 >= _7461;
                            int _12171;
                            if (_7462)
                            {
                                _12171 = (_7434.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12171 = (_7434.z > 0.0) ? 4 : 5;
                            }
                            _12170 = _12171;
                            _12168 = _7462 ? _7440 : _7461;
                        }
                        if (_12168 <= 0.0)
                        {
                            _12204 = 1.0;
                            break;
                        }
                        float2 _7499 = float2(dot(_7434, _1167[_12170]), dot(_7434, _1176[_12170])) / float2(_12168 * _255._m24.z);
                        float _7506 = _255._m28[_7395].z + (_255._m28[_7395].w / _12168);
                        if (_7506 > 1.0)
                        {
                            _12204 = 1.0;
                            break;
                        }
                        float2 _7524 = _255._m28[_7395].xy + (float2(float(spvSMod(_12170, 3)), float(_12170 / 3)) * _255._m24.xy);
                        float2 _7912 = _7524 + (float2(0.5 + (0.5 * _7499.x), 0.5 - (0.5 * _7499.y)) * _255._m24.xy);
                        float2 _7925 = _255._m22.xy * 0.5;
                        float4 _7938 = float4(_7524 + _7925, (_7524 + _255._m24.xy) - _7925);
                        float _12186;
                        do
                        {
                            int _7955 = int(_255._m25.z);
                            if (_7955 > 0)
                            {
                                float2 _7989 = _255._m22.xy * _255._m25.w;
                                float _7991 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7999 = 1.0 / float(_7955);
                                float _12184;
                                float _12185;
                                float2 _12187;
                                _12187 = float2(cos(_7991), sin(_7991));
                                _12185 = 0.0;
                                _12184 = 0.0;
                                for (int _12183 = 0; _12183 < _7955; )
                                {
                                    float _8010 = (float(_12183) + 0.5) * _7999;
                                    float2 _8014 = _12187 * sqrt(_8010);
                                    float _8017 = 1.0 - (0.5 * _8010);
                                    _12187 = float2((_12187.x * (-0.7373688220977783203125)) - (_12187.y * 0.675490319728851318359375), (_12187.x * 0.675490319728851318359375) + (_12187.y * (-0.7373688220977783203125)));
                                    _12185 += _8017;
                                    _12184 += (_8017 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7912 + (_8014 * _7989), _7938.xy, _7938.zw), _7506).xy, _7506));
                                    _12183++;
                                    continue;
                                }
                                _12186 = _12184 / _12185;
                                break;
                            }
                            float _12182;
                            do
                            {
                                int _8096 = int(_255._m22.z);
                                if (_8096 <= 0)
                                {
                                    _12182 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7912, _7938.xy, _7938.zw), _7506).xy, _7506);
                                    break;
                                }
                                float2 _8119 = (_7912 / _255._m22.xy) + float2(0.5);
                                float2 _8120 = floor(_8119);
                                float2 _8125 = _8119 - _8120;
                                float2 _8128 = _8120 - float2(0.5);
                                bool _8132 = _8096 == 1;
                                if (_8132)
                                {
                                    float2 _8135 = _8125 * 2.0;
                                    _8080[0] = float2(3.0) - _8135;
                                    _8080[1] = float2(1.0) + _8135;
                                    _8081[0] = ((float2(2.0) - _8125) / _8080[0]) - float2(1.0);
                                    _8081[1] = (_8125 / _8080[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8162 = _8125 * 3.0;
                                    _8080[0] = float2(4.0) - _8162;
                                    _8080[1] = float2(7.0);
                                    _8080[2] = float2(1.0) + _8162;
                                    _8081[0] = ((float2(3.0) - (_8125 * 2.0)) / _8080[0]) - float2(2.0);
                                    _8081[1] = (float2(3.0) + _8125) / _8080[1];
                                    _8081[2] = (_8125 / _8080[2]) + float2(2.0);
                                }
                                int _12371 = _8132 ? 2 : 3;
                                int _12172;
                                float _12175;
                                _12175 = 0.0;
                                _12172 = 0;
                                float _12181;
                                for (; _12172 < _12371; _12175 = _12181, _12172++)
                                {
                                    _12181 = _12175;
                                    for (int _12178 = 0; _12178 < _12371; )
                                    {
                                        _12181 += ((_8080[_12178].x * _8080[_12172].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_8128 + float2(_8081[_12178].x, _8081[_12172].y)), _7938.xy, _7938.zw), _7506).xy, _7506));
                                        _12178++;
                                        continue;
                                    }
                                }
                                _12182 = _12175 * (_8132 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12186 = _12182;
                            break;
                        } while(false);
                        _12204 = _12186;
                        break;
                    } while(false);
                    _12270 = _7251 * _12204;
                }
                else
                {
                    _12270 = _7251;
                }
                float _3506 = dot(_11773, _7220);
                _3535 = _12118 + (((_11754 * fast::max(_3506, 0.0)) * _12270) + (_12270 * ((powr(fast::max(dot(_11773, fast::normalize(_7220 + _3290)), 0.0), _1879._m1.w) * _1879._m1.z) * step(0.0, _3506))));
            }
            _12117 = _12118;
        }
        else
        {
            _12117 = _3454;
        }
        _12116 = _12117;
    }
    else
    {
        float4 _11614;
        if (_2958)
        {
            float4 _11598;
            if (_10847.x > 0.0)
            {
                _11598 = _3369.sample(_1529, _10866, gradient2d(_10885.xy, _10885.zw)) * _10847.x;
            }
            else
            {
                _11598 = float4(0.0);
            }
            float4 _11612;
            if (_10847.y > 0.0)
            {
                _11612 = _11598 + (_3369.sample(_1529, _10910, gradient2d(_10930.xy, _10930.zw)) * _10847.y);
            }
            else
            {
                _11612 = _11598;
            }
            float4 _11613;
            if (_10847.z > 0.0)
            {
                _11613 = _11612 + (_3369.sample(_1529, _10957, gradient2d(_10979.xy, _10979.zw)) * _10847.z);
            }
            else
            {
                _11613 = _11612;
            }
            _11614 = _11613;
        }
        else
        {
            _11614 = _3369.sample(_1529, _2954);
        }
        float _3562 = fast::clamp((_1879._m4.x * _11614.z) * in.m_3558.y, 0.0, 1.0);
        float _3573 = fast::clamp((_1879._m4.y * _11614.y) * in.m_3558.x, 0.04500000178813934326171875, 1.0);
        float _11745;
        float _11763;
        if (_11631 > 0.0)
        {
            _11763 = mix(_3562, _11696.y, _11631);
            _11745 = mix(_3573, fast::max(_11696.x, 0.04500000178813934326171875), _11631);
        }
        else
        {
            _11763 = _3562;
            _11745 = _3573;
        }
        float _3592 = _11745 * _11745;
        float3 _3597 = _11754 * (1.0 - _11763);
        float3 _3603 = mix(float3(0.039999999105930328369140625), _11754, float3(_11763));
        bool _3607 = _10999 > 0.0;
        float3 _11810;
        if (_3607)
        {
            float3 _3612 = dfdx(in.m_2573);
            float3 _3614 = dfdy(in.m_2573);
            float3 _3615 = cross(_3612, _3614);
            float3 _11811;
            if (dot(_3615, _3615) > 9.9999996826552253889678874634872e-21)
            {
                _11811 = fast::normalize((fast::normalize(_3615) * ((dot(_3615, _3290) < 0.0) ? (-1.0) : 1.0)) + (_11773 - _3054));
            }
            else
            {
                _11811 = _11773;
            }
            _11810 = _11811;
        }
        else
        {
            _11810 = _11773;
        }
        float _3641 = fast::max(dot(_11810, _3290), 9.9999997473787516355514526367188e-05);
        float _3650 = dot(_11810, _3283);
        float _3651 = fast::clamp(_3650, 0.0, 1.0);
        float _3656 = fast::clamp(dot(_11810, _3295), 0.0, 1.0);
        float _3661 = fast::clamp(dot(_3290, _3295), 0.0, 1.0);
        float _11814;
        float _11815;
        if (_3607)
        {
            _11815 = fast::max(_3641, 0.5);
            _11814 = fast::max(_3661, 0.5);
        }
        else
        {
            _11815 = _3641;
            _11814 = _3661;
        }
        float3 _8325 = float3(1.0) - _3603;
        float3 _8328 = _3603 + (_8325 * powr(1.0 - _11814, 5.0));
        float _8335 = _3592 * _3592;
        float _8340 = _8335 - 1.0;
        float _8342 = ((_3656 * _3656) * _8340) + 1.0;
        float _8362 = 1.0 - _8335;
        float _8366 = sqrt(((_11815 * _11815) * _8362) + _8335);
        float3 _3707 = (((((float3(1.0) - _8328) * _3597) * fast::clamp(dot(_11773, _3283), 0.0, 1.0)) + (((_8328 * ((_8335 / ((3.1415927410125732421875 * _8342) * _8342)) * (0.5 / fast::max((_3651 * _8366) + (_11815 * sqrt(((_3651 * _3651) * _8362) + _8335)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3651)) * _3332) * _11826;
        float3 _11942;
        if (_3607)
        {
            _11942 = _3707 + (((((_3597 * _3332) * _11826) * _10999) * fast::clamp(-_3650, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3290, _3283), 0.0, 1.0), 3.0))));
        }
        else
        {
            _11942 = _3707;
        }
        float3 _11864;
        float2 _11888;
        float3 _11900;
        if (_255._m29.x > 0.5)
        {
            float4 _8399 = _1633.sample(_1635, (((float2(_11815, _11745) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8458 = (_255._m29.z * _11773.x) - (_255._m29.w * _11773.z);
            float _8471 = (_255._m29.w * _11773.x) + (_255._m29.z * _11773.z);
            float _8489 = 1.09254801273345947265625 * _8458;
            spvUnsafeArray<float, 9> _10402 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11773.y, 0.48860299587249755859375 * _8471, 0.48860299587249755859375 * _8458, _8489 * _11773.y, (1.09254801273345947265625 * _11773.y) * _8471, 0.3153919875621795654296875 * (((3.0 * _8471) * _8471) - 1.0), _8489 * _8471, 0.546274006366729736328125 * ((_8458 * _8458) - (_11773.y * _11773.y)) });
            spvUnsafeArray<float, 9> _8403 = _10402;
            float3 _11846;
            _11846 = float3(0.0);
            for (int _11845 = 0; _11845 < 9; )
            {
                _11846 += (_1527.read(uint2((int2(496, 256) + int2(_11845, 0))), 0).xyz * _8403[_11845]);
                _11845++;
                continue;
            }
            float3 _3759 = reflect(-_3290, _11810);
            float _8584 = _3759.x;
            float _8589 = _3759.z;
            float2 _8621 = float2((precise::atan2((_255._m29.z * _8584) - (_255._m29.w * _8589), -((_255._m29.w * _8584) + (_255._m29.z * _8589))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3759.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8553 = _11745 * 5.0;
            int _8556 = min(int(_8553), 4);
            float2 _8642 = (_8621 * float2(_1589[_8556].zw)) - float2(0.5);
            float2 _8644 = floor(_8642);
            float2 _8647 = _8642 - _8644;
            int _8650 = int(_8644.x);
            int _8653 = int(_8644.y);
            int _11849;
            if (_8650 < 0)
            {
                _11849 = _8650 + _1589[_8556].z;
            }
            else
            {
                _11849 = _8650;
            }
            int _11850;
            if (_11849 >= _1589[_8556].z)
            {
                _11850 = _11849 - _1589[_8556].z;
            }
            else
            {
                _11850 = _11849;
            }
            int _8673 = _11850 + 1;
            int _12372 = (_8673 == _1589[_8556].z) ? 0 : _8673;
            int _8688 = min((_8653 + 1), (_1589[_8556].w - 1));
            int _8690 = max(_8653, 0);
            float3 _8743 = float3(_8647.x);
            int _8563 = _8556 + 1;
            float2 _8775 = (_8621 * float2(_1589[_8563].zw)) - float2(0.5);
            float2 _8777 = floor(_8775);
            float2 _8780 = _8775 - _8777;
            int _8783 = int(_8777.x);
            int _8786 = int(_8777.y);
            int _11856;
            if (_8783 < 0)
            {
                _11856 = _8783 + _1589[_8563].z;
            }
            else
            {
                _11856 = _8783;
            }
            int _11857;
            if (_11856 >= _1589[_8563].z)
            {
                _11857 = _11856 - _1589[_8563].z;
            }
            else
            {
                _11857 = _11856;
            }
            int _8806 = _11857 + 1;
            int _12373 = (_8806 == _1589[_8563].z) ? 0 : _8806;
            int _8821 = min((_8786 + 1), (_1589[_8563].w - 1));
            int _8823 = max(_8786, 0);
            float3 _8876 = float3(_8780.x);
            float3 _8578 = mix(mix(mix(_1527.read(uint2((_1589[_8556].xy + int2(_11850, _8690))), 0).xyz, _1527.read(uint2((_1589[_8556].xy + int2(_12372, _8690))), 0).xyz, _8743), mix(_1527.read(uint2((_1589[_8556].xy + int2(_11850, _8688))), 0).xyz, _1527.read(uint2((_1589[_8556].xy + int2(_12372, _8688))), 0).xyz, _8743), float3(_8647.y)), mix(mix(_1527.read(uint2((_1589[_8563].xy + int2(_11857, _8823))), 0).xyz, _1527.read(uint2((_1589[_8563].xy + int2(_12373, _8823))), 0).xyz, _8876), mix(_1527.read(uint2((_1589[_8563].xy + int2(_11857, _8821))), 0).xyz, _1527.read(uint2((_1589[_8563].xy + int2(_12373, _8821))), 0).xyz, _8876), float3(_8780.y)), float3(_8553 - float(_8556))) * _255._m29.y;
            _11900 = fast::max(_11846, float3(0.0)) * _255._m29.y;
            _11888 = _8399.xy;
            _11864 = _8578;
        }
        else
        {
            float4 _8894 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _11745) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _8896 = _8894.x;
            float3 _8931 = mix(_255._m9.xyz, _255._m8.xyz, float3((_11773.y * 0.5) + 0.5)) * _255._m8.w;
            _11900 = _8931;
            _11888 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_8896 * _8896, exp2((-9.27999973297119140625) * _11815)) * _8896) + _8894.y)) + _8894.zw;
            _11864 = mix(mix(_255._m9.xyz, _255._m8.xyz, float3((reflect(-_3290, _11810).y * 0.5) + 0.5)) * _255._m8.w, _8931, float3(_11745));
        }
        bool _3791;
        if (_3336)
        {
            _3791 = _255._m33.z > 0.5;
        }
        else
        {
            _3791 = _3336;
        }
        float3 _11909;
        if (_3791)
        {
            float3 _11885;
            do
            {
                float _9010 = ((_255._m32.x * (1.0 - smoothstep(_255._m33.x * 0.5, _255._m33.x, abs(dot(_255._m31.xyz, in.m_2573) - _255._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3301, _255._m31.xyz))) * (1.0 - smoothstep(_255._m32.y * 0.5, _255._m32.y, _11745));
                if (_9010 <= 0.0)
                {
                    _11885 = _11864;
                    break;
                }
                float4 _9035 = _255._m30 * float4(in.m_2573 + ((_11773 - (_255._m31.xyz * dot(_11773, _255._m31.xyz))) * _255._m32.w), 1.0);
                float2 _9048 = ((float2(_9035.x, -_9035.y) / float2(_9035.w)) * 0.5) + float2(0.5);
                float _9052 = _255._m32.z * _11745;
                float3 _11883;
                float _11884;
                _11884 = 0.0;
                _11883 = float3(0.0);
                for (int _11882 = 0; _11882 < 12; )
                {
                    float _9059 = float(_11882);
                    float _9067 = _9059 * 2.3999631404876708984375;
                    float2 _9079 = _9048 + (float2(cos(_9067) * _255._m33.y, sin(_9067)) * (sqrt((_9059 + 0.5) * 0.083333335816860198974609375) * _9052));
                    float2 _9084 = fast::min(_9079, float2(1.0) - _9079);
                    float _9090 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9084.x, _9084.y));
                    float4 _9098 = _2887.sample(_1529, fast::clamp(_9079, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9100 = _9098.xyz;
                    _11884 += (_9098.w * _9090);
                    _11883 += ((_9100 / (float3(1.0) - fast::min(_9100, float3(0.99500000476837158203125)))) * _9090);
                    _11882++;
                    continue;
                }
                _11885 = mix(_11864, (_11883 * float3(0.083333335816860198974609375)) + (_11864 * (1.0 - (_11884 * 0.083333335816860198974609375))), float3(_9010));
                break;
            } while(false);
            _11909 = _11885;
        }
        else
        {
            _11909 = _11864;
        }
        float3 _3811 = (_3603 * _11888.x) + float3(_11888.y);
        float3 _3827 = _11942 + (((((float3(1.0) - _3811) * _3597) * _11900) + (_3811 * _11909)) * _11928);
        float3 _12119;
        if (_255._m13.w > 0.5)
        {
            float2 _9164 = fast::clamp(floor(gl_FragCoord.xy * _255._m12.xy), float2(0.0), _255._m13.xy - float2(1.0));
            uint _9192 = uint((((fast::clamp(floor((log2(fast::max(dot(_255._m11.xyz, in.m_2573) + _255._m11.w, 9.9999999747524270787835121154785e-07)) * _255._m12.z) + _255._m12.w), 0.0, _255._m13.z - 1.0) * _255._m13.y) + _9164.y) * _255._m13.x) + _9164.x);
            uint _9194 = _9192 >> uint(2);
            uint _9196 = _9192 & 3u;
            uint _9200 = _2702._m0[_9194][_9196] & 65535u;
            uint _9202 = _2702._m0[_9194][_9196] >> uint(16);
            float3 _12064;
            _12064 = _3827;
            float3 _3927;
            spvUnsafeArray<float2, 3> _9759;
            spvUnsafeArray<float2, 3> _9760;
            spvUnsafeArray<float2, 3> _10115;
            spvUnsafeArray<float2, 3> _10116;
            for (uint _11945 = _9200; _11945 < (_9200 + _9202); _12064 = _3927, _11945++)
            {
                uint _9208 = _11945 / 3u;
                uint _9221 = (_2723._m0[_9208 >> uint(2)][_9208 & 3u] >> ((_11945 - (_9208 * 3u)) * 10u)) & 1023u;
                float3 _9238 = _2566._m0[_9221].xyz - in.m_2573;
                float _9241 = dot(_9238, _9238);
                float _9245 = _9241 * _2566._m0[_9221].w;
                float _9250 = fast::clamp(1.0 - (_9245 * _9245), 0.0, 1.0);
                float3 _9255 = _9238 * rsqrt(fast::max(_9241, 9.9999999392252902907785028219223e-09));
                float _9273 = fast::clamp((dot(-_9255, _2608._m0[_9221].xyz) * _2600._m0[_9221].w) + _2608._m0[_9221].w, 0.0, 1.0);
                float3 _9286 = _2600._m0[_9221].xyz * ((((_9250 * _9250) * _9273) * _9273) / fast::max(_9241, 9.9999997473787516355514526367188e-05));
                float3 _12062;
                if (_3306)
                {
                    float _11982;
                    do
                    {
                        uint _9324 = uint(_255._m21.z);
                        if (_9221 < _9324)
                        {
                            float _9346 = _255._m26[_9221].z * fast::max((_255._m15[_9221] * float4(in.m_2573, 1.0)).w, 0.0);
                            float4 _9370 = _255._m15[_9221] * float4((in.m_2573 + (_3301 * (_9346 * _255._m25.x))) + (_9255 * (_9346 * _255._m25.y)), 1.0);
                            float _9372 = _9370.w;
                            if (_9372 <= 0.0)
                            {
                                _11982 = 1.0;
                                break;
                            }
                            float3 _9381 = _9370.xyz / float3(_9372);
                            float _9383 = _9381.x;
                            bool _9384 = _9383 < 0.0;
                            bool _9391;
                            if (!_9384)
                            {
                                _9391 = _9383 > 1.0;
                            }
                            else
                            {
                                _9391 = _9384;
                            }
                            bool _9398;
                            if (!_9391)
                            {
                                _9398 = _9381.y < 0.0;
                            }
                            else
                            {
                                _9398 = _9391;
                            }
                            bool _9405;
                            if (!_9398)
                            {
                                _9405 = _9381.y > 1.0;
                            }
                            else
                            {
                                _9405 = _9398;
                            }
                            bool _9412;
                            if (!_9405)
                            {
                                _9412 = _9381.z > 1.0;
                            }
                            else
                            {
                                _9412 = _9405;
                            }
                            if (_9412)
                            {
                                _11982 = 1.0;
                                break;
                            }
                            float _9418 = _9381.z;
                            float2 _9591 = _255._m26[_9221].xy + (_9381.xy * _255._m23.zw);
                            float2 _9604 = _255._m22.xy * 0.5;
                            float4 _9617 = float4(_255._m26[_9221].xy + _9604, (_255._m26[_9221].xy + _255._m23.zw) - _9604);
                            float _11980;
                            do
                            {
                                int _9634 = int(_255._m25.z);
                                if (_9634 > 0)
                                {
                                    float2 _9668 = _255._m22.xy * _255._m25.w;
                                    float _9670 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9678 = 1.0 / float(_9634);
                                    float _11978;
                                    float _11979;
                                    float2 _11981;
                                    _11981 = float2(cos(_9670), sin(_9670));
                                    _11979 = 0.0;
                                    _11978 = 0.0;
                                    for (int _11977 = 0; _11977 < _9634; )
                                    {
                                        float _9689 = (float(_11977) + 0.5) * _9678;
                                        float2 _9693 = _11981 * sqrt(_9689);
                                        float _9696 = 1.0 - (0.5 * _9689);
                                        _11981 = float2((_11981.x * (-0.7373688220977783203125)) - (_11981.y * 0.675490319728851318359375), (_11981.x * 0.675490319728851318359375) + (_11981.y * (-0.7373688220977783203125)));
                                        _11979 += _9696;
                                        _11978 += (_9696 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9591 + (_9693 * _9668), _9617.xy, _9617.zw), _9418).xy, _9418));
                                        _11977++;
                                        continue;
                                    }
                                    _11980 = _11978 / _11979;
                                    break;
                                }
                                float _11976;
                                do
                                {
                                    int _9775 = int(_255._m22.z);
                                    if (_9775 <= 0)
                                    {
                                        float2 _9785 = fast::clamp(_9591, _9617.xy, _9617.zw);
                                        _11976 = spvDepthCast(_275).sample_compare(_275Smplr, float3(_9785, _9418).xy, _9418);
                                        break;
                                    }
                                    float2 _9798 = (_9591 / _255._m22.xy) + float2(0.5);
                                    float2 _9799 = floor(_9798);
                                    float2 _9804 = _9798 - _9799;
                                    float2 _9807 = _9799 - float2(0.5);
                                    bool _9811 = _9775 == 1;
                                    if (_9811)
                                    {
                                        float2 _9814 = _9804 * 2.0;
                                        _9759[0] = float2(3.0) - _9814;
                                        _9759[1] = float2(1.0) + _9814;
                                        _9760[0] = ((float2(2.0) - _9804) / _9759[0]) - float2(1.0);
                                        _9760[1] = (_9804 / _9759[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9841 = _9804 * 3.0;
                                        _9759[0] = float2(4.0) - _9841;
                                        _9759[1] = float2(7.0);
                                        _9759[2] = float2(1.0) + _9841;
                                        _9760[0] = ((float2(3.0) - (_9804 * 2.0)) / _9759[0]) - float2(2.0);
                                        _9760[1] = (float2(3.0) + _9804) / _9759[1];
                                        _9760[2] = (_9804 / _9759[2]) + float2(2.0);
                                    }
                                    int _12375 = _9811 ? 2 : 3;
                                    int _11966;
                                    float _11969;
                                    _11969 = 0.0;
                                    _11966 = 0;
                                    float _11975;
                                    for (; _11966 < _12375; _11969 = _11975, _11966++)
                                    {
                                        _11975 = _11969;
                                        for (int _11972 = 0; _11972 < _12375; )
                                        {
                                            _11975 += ((_9759[_11972].x * _9759[_11966].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_9807 + float2(_9760[_11972].x, _9760[_11966].y)), _9617.xy, _9617.zw), _9418).xy, _9418));
                                            _11972++;
                                            continue;
                                        }
                                    }
                                    _11976 = _11969 * (_9811 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _11980 = _11976;
                                break;
                            } while(false);
                            _11982 = _11980;
                            break;
                        }
                        uint _9430 = _9221 - _9324;
                        if (_9430 >= uint(_255._m21.w))
                        {
                            _11982 = 1.0;
                            break;
                        }
                        float _9451 = _255._m27[_9430].w * length(in.m_2573 - _255._m27[_9430].xyz);
                        float3 _9469 = ((in.m_2573 + (_3301 * (_9451 * _255._m25.x))) + (_9255 * (_9451 * _255._m25.y))) - _255._m27[_9430].xyz;
                        float3 _9471 = abs(_9469);
                        float _9473 = _9471.x;
                        float _9475 = _9471.y;
                        bool _9476 = _9473 >= _9475;
                        bool _9484;
                        if (_9476)
                        {
                            _9484 = _9473 >= _9471.z;
                        }
                        else
                        {
                            _9484 = _9476;
                        }
                        float _11946;
                        int _11948;
                        if (_9484)
                        {
                            _11948 = (_9469.x > 0.0) ? 0 : 1;
                            _11946 = _9473;
                        }
                        else
                        {
                            float _9496 = _9471.z;
                            bool _9497 = _9475 >= _9496;
                            int _11949;
                            if (_9497)
                            {
                                _11949 = (_9469.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _11949 = (_9469.z > 0.0) ? 4 : 5;
                            }
                            _11948 = _11949;
                            _11946 = _9497 ? _9475 : _9496;
                        }
                        if (_11946 <= 0.0)
                        {
                            _11982 = 1.0;
                            break;
                        }
                        float2 _9534 = float2(dot(_9469, _1167[_11948]), dot(_9469, _1176[_11948])) / float2(_11946 * _255._m24.z);
                        float _9541 = _255._m28[_9430].z + (_255._m28[_9430].w / _11946);
                        if (_9541 > 1.0)
                        {
                            _11982 = 1.0;
                            break;
                        }
                        float2 _9559 = _255._m28[_9430].xy + (float2(float(spvSMod(_11948, 3)), float(_11948 / 3)) * _255._m24.xy);
                        float2 _9947 = _9559 + (float2(0.5 + (0.5 * _9534.x), 0.5 - (0.5 * _9534.y)) * _255._m24.xy);
                        float2 _9960 = _255._m22.xy * 0.5;
                        float4 _9973 = float4(_9559 + _9960, (_9559 + _255._m24.xy) - _9960);
                        float _11964;
                        do
                        {
                            int _9990 = int(_255._m25.z);
                            if (_9990 > 0)
                            {
                                float2 _10024 = _255._m22.xy * _255._m25.w;
                                float _10026 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10034 = 1.0 / float(_9990);
                                float _11962;
                                float _11963;
                                float2 _11965;
                                _11965 = float2(cos(_10026), sin(_10026));
                                _11963 = 0.0;
                                _11962 = 0.0;
                                for (int _11961 = 0; _11961 < _9990; )
                                {
                                    float _10045 = (float(_11961) + 0.5) * _10034;
                                    float2 _10049 = _11965 * sqrt(_10045);
                                    float _10052 = 1.0 - (0.5 * _10045);
                                    _11965 = float2((_11965.x * (-0.7373688220977783203125)) - (_11965.y * 0.675490319728851318359375), (_11965.x * 0.675490319728851318359375) + (_11965.y * (-0.7373688220977783203125)));
                                    _11963 += _10052;
                                    _11962 += (_10052 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9947 + (_10049 * _10024), _9973.xy, _9973.zw), _9541).xy, _9541));
                                    _11961++;
                                    continue;
                                }
                                _11964 = _11962 / _11963;
                                break;
                            }
                            float _11960;
                            do
                            {
                                int _10131 = int(_255._m22.z);
                                if (_10131 <= 0)
                                {
                                    _11960 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9947, _9973.xy, _9973.zw), _9541).xy, _9541);
                                    break;
                                }
                                float2 _10154 = (_9947 / _255._m22.xy) + float2(0.5);
                                float2 _10155 = floor(_10154);
                                float2 _10160 = _10154 - _10155;
                                float2 _10163 = _10155 - float2(0.5);
                                bool _10167 = _10131 == 1;
                                if (_10167)
                                {
                                    float2 _10170 = _10160 * 2.0;
                                    _10115[0] = float2(3.0) - _10170;
                                    _10115[1] = float2(1.0) + _10170;
                                    _10116[0] = ((float2(2.0) - _10160) / _10115[0]) - float2(1.0);
                                    _10116[1] = (_10160 / _10115[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10197 = _10160 * 3.0;
                                    _10115[0] = float2(4.0) - _10197;
                                    _10115[1] = float2(7.0);
                                    _10115[2] = float2(1.0) + _10197;
                                    _10116[0] = ((float2(3.0) - (_10160 * 2.0)) / _10115[0]) - float2(2.0);
                                    _10116[1] = (float2(3.0) + _10160) / _10115[1];
                                    _10116[2] = (_10160 / _10115[2]) + float2(2.0);
                                }
                                int _12378 = _10167 ? 2 : 3;
                                int _11950;
                                float _11953;
                                _11953 = 0.0;
                                _11950 = 0;
                                float _11959;
                                for (; _11950 < _12378; _11953 = _11959, _11950++)
                                {
                                    _11959 = _11953;
                                    for (int _11956 = 0; _11956 < _12378; )
                                    {
                                        _11959 += ((_10115[_11956].x * _10115[_11950].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_10163 + float2(_10116[_11956].x, _10116[_11950].y)), _9973.xy, _9973.zw), _9541).xy, _9541));
                                        _11956++;
                                        continue;
                                    }
                                }
                                _11960 = _11953 * (_10167 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11964 = _11960;
                            break;
                        } while(false);
                        _11982 = _11964;
                        break;
                    } while(false);
                    _12062 = _9286 * _11982;
                }
                else
                {
                    _12062 = _9286;
                }
                float3 _3879 = fast::normalize(_9255 + _3290);
                float _3884 = fast::clamp(dot(_11773, _9255), 0.0, 1.0);
                float _3889 = fast::clamp(dot(_11773, _3879), 0.0, 1.0);
                float3 _10302 = _3603 + (_8325 * powr(1.0 - fast::clamp(dot(_3290, _3879), 0.0, 1.0), 5.0));
                float _10316 = ((_3889 * _3889) * _8340) + 1.0;
                _3927 = _12064 + (((((float3(1.0) - _10302) * _3597) + ((_10302 * ((_8335 / ((3.1415927410125732421875 * _10316) * _10316)) * (0.5 / fast::max((_3884 * _8366) + (_11815 * sqrt(((_3884 * _3884) * _8362) + _8335)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3884) * _12062);
            }
            _12119 = _12064;
        }
        else
        {
            _12119 = _3827;
        }
        _12116 = _12119;
    }
    float4 _3944 = _3939.sample(_1529, _2954);
    float _3965 = -length(_3289);
    float _12165;
    if (_255._m9.w != 0.0)
    {
        float _3989 = _255._m9.w * (in.m_2573 - _255._m6.xyz).y;
        float _12162;
        if (abs(_3989) < 9.9999997473787516355514526367188e-05)
        {
            _12162 = 1.0 - (0.5 * _3989);
        }
        else
        {
            _12162 = (1.0 - exp(fast::min(-_3989, 60.0))) / _3989;
        }
        _12165 = 1.0 - exp((_3965 * (_255._m7.w * exp(fast::min((-_255._m9.w) * (_255._m6.y - _255._m6.w), 30.0)))) * _12162);
    }
    else
    {
        _12165 = 1.0 - exp(_3965 * _255._m7.w);
    }
    float3 _4040 = mix(mix(_12116, _11754, float3(_1879._m1.y)) + (((_1879._m5.xyz * _3944.xyz) * (float3(1.0) + in.m_3303.yzw)) * in.m_3558.z), _255._m7.xyz, float3(_12165));
    float3 _12166;
    if (_255._m33.w > 0.5)
    {
        _12166 = _4040 / (float3(1.0) + _4040);
    }
    else
    {
        _12166 = _4040;
    }
    out.m_4052 = float4(_12166, ((in.m_2973.w * _1879._m0.w) * _10809.w) * in.m_2993.w);
    float2 _12167;
    do
    {
        if (in.m_4062.w <= 0.0)
        {
            _12167 = float2(0.0);
            break;
        }
        _12167 = ((in.m_4062.xy / float2(in.m_4062.w)) - (in.m_4061.xy / float2(in.m_4061.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4060 = _12167;
    return out;
}


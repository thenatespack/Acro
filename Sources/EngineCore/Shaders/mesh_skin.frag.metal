// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 7262456f9c9e1a7c
// glsl-fnv1a64: 5f2e617ff78cfba5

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

struct _323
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

struct _1710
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

struct _2397
{
    float4 _m0[1024];
};

struct _2431
{
    float4 _m0[1024];
};

struct _2439
{
    float4 _m0[1024];
};

struct _2534
{
    uint4 _m0[1024];
};

struct _2555
{
    uint4 _m0[1024];
};

struct _2640
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _20227 = {};
constant float2 _20259 = {};
constant float4 _20271 = {};
constant float _22237 = {};

constant spvUnsafeArray<float3, 4> _699 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1003 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1012 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1422 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _2749 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_5616 [[color(0)]];
    float2 m_5624 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2406 [[user(locn0)]];
    float3 m_1782 [[user(locn1)]];
    float2 m_4343 [[user(locn2)]];
    float4 m_4939 [[user(locn3)]];
    float3 m_1817 [[user(locn4)]];
    float4 m_5172 [[user(locn5)]];
    float4 m_5625 [[user(locn6)]];
    float4 m_5626 [[user(locn7)]];
    float4 m_1788 [[user(locn8)]];
    float3 m_1925 [[user(locn11)]];
    float3 m_1927 [[user(locn12)]];
    float3 m_1929 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1710& _1712 [[buffer(2)]], constant _2397& _2399 [[buffer(3)]], constant _2431& _2433 [[buffer(4)]], constant _2439& _2441 [[buffer(5)]], constant _2534& _2536 [[buffer(6)]], constant _2555& _2557 [[buffer(7)]], constant _323& _325 [[buffer(15)]], constant _2640& _2642 [[buffer(16)]], texture2d<float> _345 [[texture(0)]], texture2d<float> _4930 [[texture(1)]], texture2d<float> _5389 [[texture(2)]], texture2d<float> _2182 [[texture(3)]], texture2d<float> _5216 [[texture(4)]], texture2d<float> _5482 [[texture(5)]], texture2d<float> _1360 [[texture(6)]], texture2d<float> _1466 [[texture(7)]], sampler _345Smplr [[sampler(0)]], sampler _1362 [[sampler(1)]], sampler _1468 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4920 = float2(dot(_1712._m2.xy, in.m_4343) + _1712._m2.z, dot(_1712._m3.xy, in.m_4343) + _1712._m3.z);
    bool _4924 = _1712._m7.x > 0.0;
    float4 _20200;
    float3 _20214;
    float3 _20231;
    float2 _20247;
    float4 _20263;
    float2 _20285;
    float4 _20302;
    float2 _20326;
    float4 _20345;
    if (_4924)
    {
        float3 _5758 = fast::normalize(transpose(float3x3(in.m_1925, in.m_1927, in.m_1929)) * fast::normalize(in.m_1782));
        float3 _5764 = fast::max(abs(_5758) - float3(0.5), float3(0.0));
        float3 _5767 = _5764 * _5764;
        float3 _5779 = _5767 / float3(fast::max((_5767.x + _5767.y) + _5767.z, 9.9999999392252902907785028219223e-09));
        float3 _5782 = in.m_1817 * _1712._m7.x;
        float3 _5784 = dfdx(in.m_1817);
        float3 _5786 = _5784 * _1712._m7.x;
        float3 _5788 = dfdy(in.m_1817);
        float3 _5790 = _5788 * _1712._m7.x;
        bool _5849 = (_1712._m7.y > 0.5) && (_1712._m7.y < 1.5);
        float2 _20188;
        if (_5849)
        {
            _20188 = _5782.yz;
        }
        else
        {
            _20188 = float2(_5782.z, -_5782.y);
        }
        float2 _5798 = _20188 + _1712._m7.zw;
        bool _5866 = _1712._m7.y > 1.5;
        float2 _20189;
        if (_5866)
        {
            _20189 = _5782.zx;
        }
        else
        {
            _20189 = _5782.xz;
        }
        float2 _5803 = _20189 + _1712._m7.zw;
        float2 _20190;
        if (_5849)
        {
            _20190 = _5782.yx;
        }
        else
        {
            _20190 = float2(_5782.x, -_5782.y);
        }
        float2 _5808 = _20190 + _1712._m7.zw;
        float2 _20191;
        if (_5849)
        {
            _20191 = _5786.yz;
        }
        else
        {
            _20191 = float2(_5786.z, -_5786.y);
        }
        float2 _20192;
        if (_5849)
        {
            _20192 = _5790.yz;
        }
        else
        {
            _20192 = float2(_5790.z, -_5790.y);
        }
        float4 _5819 = float4(_20191, _20192);
        float2 _20193;
        if (_5866)
        {
            _20193 = _5786.zx;
        }
        else
        {
            _20193 = _5786.xz;
        }
        float2 _20194;
        if (_5866)
        {
            _20194 = _5790.zx;
        }
        else
        {
            _20194 = _5790.xz;
        }
        float4 _5830 = float4(_20193, _20194);
        float2 _20195;
        if (_5849)
        {
            _20195 = _5786.yx;
        }
        else
        {
            _20195 = float2(_5786.x, -_5786.y);
        }
        float2 _20196;
        if (_5849)
        {
            _20196 = _5790.yx;
        }
        else
        {
            _20196 = float2(_5790.x, -_5790.y);
        }
        float4 _5841 = float4(_20195, _20196);
        float _6005 = _5779.x;
        float4 _20197;
        if (_6005 > 0.0)
        {
            _20197 = _4930.sample(_1362, _5798, gradient2d(_5819.xy, _5819.zw)) * _6005;
        }
        else
        {
            _20197 = float4(0.0);
        }
        float _6024 = _5779.y;
        float4 _20198;
        if (_6024 > 0.0)
        {
            _20198 = _20197 + (_4930.sample(_1362, _5803, gradient2d(_5830.xy, _5830.zw)) * _6024);
        }
        else
        {
            _20198 = _20197;
        }
        float _6043 = _5779.z;
        float4 _20199;
        if (_6043 > 0.0)
        {
            _20199 = _20198 + (_4930.sample(_1362, _5808, gradient2d(_5841.xy, _5841.zw)) * _6043);
        }
        else
        {
            _20199 = _20198;
        }
        _20345 = _5841;
        _20326 = _5808;
        _20302 = _5830;
        _20285 = _5803;
        _20263 = _5819;
        _20247 = _5798;
        _20231 = _5779;
        _20214 = _5758;
        _20200 = _20199;
    }
    else
    {
        _20345 = _20271;
        _20326 = _20259;
        _20302 = _20271;
        _20285 = _20259;
        _20263 = _20271;
        _20247 = _20259;
        _20231 = _20227;
        _20214 = _20227;
        _20200 = _4930.sample(_1362, _4920);
    }
    float3 _4948 = (in.m_4939.xyz * _1712._m0.xyz) * _20200.xyz;
    float3 _20203;
    if (_1712._m1.x > 0.5)
    {
        float2 _4969 = floor(in.m_2406.xz * float2(0.5));
        _20203 = _4948 * ((mod(abs(_4969.x + _4969.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _20203 = _4948;
    }
    float3 _20457;
    float _20816;
    float2 _20867;
    if (_1712._m3.w > 0.5)
    {
        float3 _6120;
        float2 _6127;
        float _20201;
        do
        {
            float3 _6091 = float4(_1712._m2.w, _1712._m3.w, 0.0, 0.0).xyy;
            float3 _6094 = floor(_6091 * float3(1.52587890625e-05));
            float3 _6099 = _6091 - (_6094 * 65536.0);
            float3 _6102 = floor(_6099 * float3(0.00390625));
            float3 _6110 = _6099 - (_6102 * 256.0);
            _6120 = (float3(_6110.x, _6102.x, _6094.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6127 = float2(_6110.y, _6102.y) * float2(0.0039215688593685626983642578125);
            float _6130 = _6094.y - 128.0;
            float _6136 = floor(_6130 * 0.03125) * 0.3333333432674407958984375;
            float3 _6142 = fast::normalize(in.m_1782);
            float _6146 = dot(_6142, in.m_1788.xyz);
            float _6158 = (_6146 / fast::max(length(in.m_1788.xyz - (_6142 * _6146)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6158) < (-2.0))
            {
                _20201 = 0.0;
                break;
            }
            float3 _6166 = in.m_1817 * (4.0 * exp2(mod(_6130, 32.0) * 0.3333333432674407958984375));
            float3 _6210 = floor(_6166);
            float3 _6213 = _6166 - _6210;
            float3 _6221 = (_6213 * _6213) * (float3(3.0) - (_6213 * 2.0));
            uint3 _6288 = uint3(int3(_6210));
            uint _6301 = (((_6288.x * 1597334677u) ^ (_6288.y * 3812015801u)) ^ (_6288.z * 2798796415u)) * 1597334677u;
            uint3 _6316 = uint3(int3(_6210 + float3(1.0, 0.0, 0.0)));
            uint _6329 = (((_6316.x * 1597334677u) ^ (_6316.y * 3812015801u)) ^ (_6316.z * 2798796415u)) * 1597334677u;
            float _6230 = _6221.x;
            uint3 _6344 = uint3(int3(_6210 + float3(0.0, 1.0, 0.0)));
            uint _6357 = (((_6344.x * 1597334677u) ^ (_6344.y * 3812015801u)) ^ (_6344.z * 2798796415u)) * 1597334677u;
            uint3 _6372 = uint3(int3(_6210 + float3(1.0, 1.0, 0.0)));
            uint _6385 = (((_6372.x * 1597334677u) ^ (_6372.y * 3812015801u)) ^ (_6372.z * 2798796415u)) * 1597334677u;
            float _6246 = _6221.y;
            uint3 _6400 = uint3(int3(_6210 + float3(0.0, 0.0, 1.0)));
            uint _6413 = (((_6400.x * 1597334677u) ^ (_6400.y * 3812015801u)) ^ (_6400.z * 2798796415u)) * 1597334677u;
            uint3 _6428 = uint3(int3(_6210 + float3(1.0, 0.0, 1.0)));
            uint _6441 = (((_6428.x * 1597334677u) ^ (_6428.y * 3812015801u)) ^ (_6428.z * 2798796415u)) * 1597334677u;
            uint3 _6456 = uint3(int3(_6210 + float3(0.0, 1.0, 1.0)));
            uint _6469 = (((_6456.x * 1597334677u) ^ (_6456.y * 3812015801u)) ^ (_6456.z * 2798796415u)) * 1597334677u;
            uint3 _6484 = uint3(int3(_6210 + float3(1.0)));
            uint _6497 = (((_6484.x * 1597334677u) ^ (_6484.y * 3812015801u)) ^ (_6484.z * 2798796415u)) * 1597334677u;
            float3 _6172 = (_6166 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6523 = floor(_6172);
            float3 _6526 = _6172 - _6523;
            float3 _6534 = (_6526 * _6526) * (float3(3.0) - (_6526 * 2.0));
            uint3 _6601 = uint3(int3(_6523));
            uint _6614 = (((_6601.x * 1597334677u) ^ (_6601.y * 3812015801u)) ^ (_6601.z * 2798796415u)) * 1597334677u;
            uint3 _6629 = uint3(int3(_6523 + float3(1.0, 0.0, 0.0)));
            uint _6642 = (((_6629.x * 1597334677u) ^ (_6629.y * 3812015801u)) ^ (_6629.z * 2798796415u)) * 1597334677u;
            float _6543 = _6534.x;
            uint3 _6657 = uint3(int3(_6523 + float3(0.0, 1.0, 0.0)));
            uint _6670 = (((_6657.x * 1597334677u) ^ (_6657.y * 3812015801u)) ^ (_6657.z * 2798796415u)) * 1597334677u;
            uint3 _6685 = uint3(int3(_6523 + float3(1.0, 1.0, 0.0)));
            uint _6698 = (((_6685.x * 1597334677u) ^ (_6685.y * 3812015801u)) ^ (_6685.z * 2798796415u)) * 1597334677u;
            float _6559 = _6534.y;
            uint3 _6713 = uint3(int3(_6523 + float3(0.0, 0.0, 1.0)));
            uint _6726 = (((_6713.x * 1597334677u) ^ (_6713.y * 3812015801u)) ^ (_6713.z * 2798796415u)) * 1597334677u;
            uint3 _6741 = uint3(int3(_6523 + float3(1.0, 0.0, 1.0)));
            uint _6754 = (((_6741.x * 1597334677u) ^ (_6741.y * 3812015801u)) ^ (_6741.z * 2798796415u)) * 1597334677u;
            uint3 _6769 = uint3(int3(_6523 + float3(0.0, 1.0, 1.0)));
            uint _6782 = (((_6769.x * 1597334677u) ^ (_6769.y * 3812015801u)) ^ (_6769.z * 2798796415u)) * 1597334677u;
            uint3 _6797 = uint3(int3(_6523 + float3(1.0)));
            uint _6810 = (((_6797.x * 1597334677u) ^ (_6797.y * 3812015801u)) ^ (_6797.z * 2798796415u)) * 1597334677u;
            float _6177 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6136);
            float _6181 = ((mix(mix(mix(float((_6301 ^ (_6301 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6329 ^ (_6329 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6230), mix(float((_6357 ^ (_6357 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6385 ^ (_6385 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6230), _6246), mix(mix(float((_6413 ^ (_6413 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6441 ^ (_6441 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6230), mix(float((_6469 ^ (_6469 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6497 ^ (_6497 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6230), _6246), _6221.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6614 ^ (_6614 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6642 ^ (_6642 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6543), mix(float((_6670 ^ (_6670 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6698 ^ (_6698 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6543), _6559), mix(mix(float((_6726 ^ (_6726 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6754 ^ (_6754 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6543), mix(float((_6782 ^ (_6782 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6810 ^ (_6810 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6543), _6559), _6534.z) * 0.3499999940395355224609375)) - 0.5;
            _20201 = smoothstep(-_6177, _6177, (_6158 + (-24.450000762939453125)) + (_6181 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6136)));
            break;
        } while(false);
        _20867 = _6127;
        _20816 = _20201;
        _20457 = mix(_20203, (in.m_4939.xyz * _6120) * mix(float3(1.0), _20200.xyz * 2.0, float3(0.5)), float3(_20201));
    }
    else
    {
        _20867 = float2(0.0);
        _20816 = 0.0;
        _20457 = _20203;
    }
    float3 _5011 = fast::normalize(in.m_1782);
    bool _5014 = _1712._m6.y > 0.5;
    float3 _20366;
    if (_5014 && _4924)
    {
        bool _6857 = (_1712._m7.y > 0.5) && (_1712._m7.y < 1.5);
        float3 _6860 = sign(_20214 + float3(9.9999999747524270787835121154785e-07));
        float3 _20318;
        if (_20231.x > 0.0)
        {
            bool3 _6866 = bool3(_6857);
            float3 _6867 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6866);
            float3 _6870 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6866);
            float3 _6875 = float3(_6860.x, 0.0, 0.0);
            float4 _6988 = _2182.sample(_1362, _20247, gradient2d(_20263.xy, _20263.zw));
            float3 _20274;
            if (_1712._m6.z > 0.5)
            {
                float2 _20273;
                if (_1712._m6.z > 1.5)
                {
                    _20273 = _6988.xw;
                }
                else
                {
                    _20273 = _6988.xy;
                }
                float2 _7050 = (_20273 * 2.0) - float2(1.0);
                _20274 = float3(_7050, sqrt(fast::clamp(1.0 - dot(_7050, _7050), 0.0, 1.0)));
            }
            else
            {
                _20274 = (_6988.xyz * 2.0) - float3(1.0);
            }
            float2 _7072 = _20274.xy * _1712._m4.z;
            float3 _19490 = _20274;
            _19490.x = _7072.x;
            _19490.y = _7072.y;
            float3 _7000 = float3(dot(_20214, _6867), dot(_20214, _6870), dot(_20214, _6875)) + float3(0.0, 0.0, 1.0);
            float3 _7002 = _19490 * float3(-1.0, -1.0, 1.0);
            float3 _7013 = ((_7000 * dot(_7000, _7002)) / float3(_7000.z)) - _7002;
            _20318 = (((_6867 * _7013.x) + (_6870 * _7013.y)) + (_6875 * _7013.z)) * _20231.x;
        }
        else
        {
            _20318 = float3(0.0);
        }
        float3 _20361;
        if (_20231.y > 0.0)
        {
            bool3 _6891 = bool3(_1712._m7.y > 1.5);
            float3 _6892 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6891);
            float3 _6896 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6891);
            float3 _6901 = float3(0.0, _6860.y, 0.0);
            float4 _7093 = _2182.sample(_1362, _20285, gradient2d(_20302.xy, _20302.zw));
            float3 _20312;
            if (_1712._m6.z > 0.5)
            {
                float2 _20311;
                if (_1712._m6.z > 1.5)
                {
                    _20311 = _7093.xw;
                }
                else
                {
                    _20311 = _7093.xy;
                }
                float2 _7155 = (_20311 * 2.0) - float2(1.0);
                _20312 = float3(_7155, sqrt(fast::clamp(1.0 - dot(_7155, _7155), 0.0, 1.0)));
            }
            else
            {
                _20312 = (_7093.xyz * 2.0) - float3(1.0);
            }
            float2 _7177 = _20312.xy * _1712._m4.z;
            float3 _19501 = _20312;
            _19501.x = _7177.x;
            _19501.y = _7177.y;
            float3 _7105 = float3(dot(_20214, _6892), dot(_20214, _6896), dot(_20214, _6901)) + float3(0.0, 0.0, 1.0);
            float3 _7107 = _19501 * float3(-1.0, -1.0, 1.0);
            float3 _7118 = ((_7105 * dot(_7105, _7107)) / float3(_7105.z)) - _7107;
            _20361 = _20318 + ((((_6892 * _7118.x) + (_6896 * _7118.y)) + (_6901 * _7118.z)) * _20231.y);
        }
        else
        {
            _20361 = _20318;
        }
        float3 _20362;
        if (_20231.z > 0.0)
        {
            bool3 _6916 = bool3(_6857);
            float3 _6917 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6916);
            float3 _6920 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6916);
            float3 _6925 = float3(0.0, 0.0, _6860.z);
            float4 _7198 = _2182.sample(_1362, _20326, gradient2d(_20345.xy, _20345.zw));
            float3 _20355;
            if (_1712._m6.z > 0.5)
            {
                float2 _20354;
                if (_1712._m6.z > 1.5)
                {
                    _20354 = _7198.xw;
                }
                else
                {
                    _20354 = _7198.xy;
                }
                float2 _7260 = (_20354 * 2.0) - float2(1.0);
                _20355 = float3(_7260, sqrt(fast::clamp(1.0 - dot(_7260, _7260), 0.0, 1.0)));
            }
            else
            {
                _20355 = (_7198.xyz * 2.0) - float3(1.0);
            }
            float2 _7282 = _20355.xy * _1712._m4.z;
            float3 _19512 = _20355;
            _19512.x = _7282.x;
            _19512.y = _7282.y;
            float3 _7210 = float3(dot(_20214, _6917), dot(_20214, _6920), dot(_20214, _6925)) + float3(0.0, 0.0, 1.0);
            float3 _7212 = _19512 * float3(-1.0, -1.0, 1.0);
            float3 _7223 = ((_7210 * dot(_7210, _7212)) / float3(_7210.z)) - _7212;
            _20362 = _20361 + ((((_6917 * _7223.x) + (_6920 * _7223.y)) + (_6925 * _7223.z)) * _20231.z);
        }
        else
        {
            _20362 = _20361;
        }
        float3 _6946 = cross(in.m_1925, in.m_1927);
        _20366 = fast::normalize((float3x3(cross(in.m_1927, in.m_1929), cross(in.m_1929, in.m_1925), _6946) * _20362) * ((dot(_6946, in.m_1929) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _20367;
        if (_5014)
        {
            float3 _5035 = in.m_1788.xyz - (_5011 * dot(_5011, in.m_1788.xyz));
            float3 _20368;
            if (dot(_5035, _5035) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5043 = fast::normalize(_5035);
                float4 _5058 = _2182.sample(_1362, _4920);
                float3 _20207;
                if (_1712._m6.z > 0.5)
                {
                    float2 _20206;
                    if (_1712._m6.z > 1.5)
                    {
                        _20206 = _5058.xw;
                    }
                    else
                    {
                        _20206 = _5058.xy;
                    }
                    float2 _5079 = (_20206 * 2.0) - float2(1.0);
                    _20207 = float3(_5079, sqrt(fast::clamp(1.0 - dot(_5079, _5079), 0.0, 1.0)));
                }
                else
                {
                    _20207 = (_5058.xyz * 2.0) - float3(1.0);
                }
                float2 _5101 = _20207.xy * _1712._m4.z;
                _20368 = fast::normalize(((_5043 * _5101.x) + ((cross(_5011, _5043) * ((in.m_1788.w < 0.0) ? (-1.0) : 1.0)) * _5101.y)) + (_5011 * _20207.z));
            }
            else
            {
                _20368 = _5011;
            }
            _20367 = _20368;
        }
        else
        {
            _20367 = _5011;
        }
        _20366 = _20367;
    }
    bool _5124 = _1712._m5.w > 0.5;
    float _20363;
    if (_5124)
    {
        _20363 = fast::clamp(_1712._m1.z, 0.0, 1.0);
    }
    else
    {
        _20363 = 0.0;
    }
    bool _5140;
    if (_5124)
    {
        _5140 = !gl_FrontFacing;
    }
    else
    {
        _5140 = _5124;
    }
    float3 _20924;
    if (_5140 && (_20363 <= 0.0))
    {
        _20924 = -_20366;
    }
    else
    {
        _20924 = _20366;
    }
    float3 _5152 = fast::normalize(_325._m4.xyz);
    float3 _5158 = _325._m6.xyz - in.m_2406;
    float3 _5159 = fast::normalize(_5158);
    float3 _5164 = fast::normalize(_5152 + _5159);
    float3 _5170 = _5011 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5175 = in.m_5172.x > 0.5;
    float3 _20911;
    float _20958;
    if ((_325._m5.w > 0.5) && _5175)
    {
        float _20424;
        float3 _20425;
        do
        {
            int _7308 = int(_325._m21.x);
            float _7316 = dot(_325._m20.xyz, in.m_2406) + _325._m20.w;
            int _20369;
            _20369 = 0;
            for (;;)
            {
                bool _7322 = _20369 < (_7308 - 1);
                bool _7330;
                if (_7322)
                {
                    _7330 = _7316 > _325._m16[_20369];
                }
                else
                {
                    _7330 = _7322;
                }
                if (_7330)
                {
                    _20369++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7316 > _325._m16[_20369])
            {
                _20425 = float3(1.0);
                _20424 = 1.0;
                break;
            }
            float _20382;
            do
            {
                float4 _7432 = _325._m14[_20369] * float4(in.m_2406 + (_5170 * _325._m18[_20369]), 1.0);
                float _7435 = _7432.x;
                bool _7436 = _7435 < 0.0;
                bool _7443;
                if (!_7436)
                {
                    _7443 = _7435 > 1.0;
                }
                else
                {
                    _7443 = _7436;
                }
                bool _7450;
                if (!_7443)
                {
                    _7450 = _7432.y < 0.0;
                }
                else
                {
                    _7450 = _7443;
                }
                bool _7457;
                if (!_7450)
                {
                    _7457 = _7432.y > 1.0;
                }
                else
                {
                    _7457 = _7450;
                }
                if (_7457)
                {
                    _20382 = 1.0;
                    break;
                }
                float2 _7470 = float2(float(_20369 & 1), float(_20369 >> 1)) * _325._m23.xy;
                float _7477 = fast::min(_7432.z, 1.0) - _325._m19[_20369];
                float2 _7496 = _325._m22.xy * 0.5;
                float2 _7501 = _7470 + (_7432.xy * _325._m23.xy);
                float4 _7514 = float4(_7470 + _7496, (_7470 + _325._m23.xy) - _7496);
                float _20381;
                do
                {
                    int _7540 = int(_325._m22.z);
                    if (_7540 <= 0)
                    {
                        _20381 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_7501, _7514.xy, _7514.zw), _7477).xy, _7477);
                        break;
                    }
                    float2 _7563 = (_7501 / _325._m22.xy) + float2(0.5);
                    float2 _7564 = floor(_7563);
                    float2 _7569 = _7563 - _7564;
                    float2 _7572 = _7564 - float2(0.5);
                    bool _7576 = _7540 == 1;
                    spvUnsafeArray<float2, 3> _7524;
                    spvUnsafeArray<float2, 3> _7525;
                    if (_7576)
                    {
                        float2 _7579 = _7569 * 2.0;
                        _7524[0] = float2(3.0) - _7579;
                        _7524[1] = float2(1.0) + _7579;
                        _7525[0] = ((float2(2.0) - _7569) / _7524[0]) - float2(1.0);
                        _7525[1] = (_7569 / _7524[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _7606 = _7569 * 3.0;
                        _7524[0] = float2(4.0) - _7606;
                        _7524[1] = float2(7.0);
                        _7524[2] = float2(1.0) + _7606;
                        _7525[0] = ((float2(3.0) - (_7569 * 2.0)) / _7524[0]) - float2(2.0);
                        _7525[1] = (float2(3.0) + _7569) / _7524[1];
                        _7525[2] = (_7569 / _7524[2]) + float2(2.0);
                    }
                    int _22248 = _7576 ? 2 : 3;
                    int _20371;
                    float _20374;
                    _20374 = 0.0;
                    _20371 = 0;
                    float _20380;
                    for (; _20371 < _22248; _20374 = _20380, _20371++)
                    {
                        _20380 = _20374;
                        for (int _20377 = 0; _20377 < _22248; )
                        {
                            _20380 += ((_7524[_20377].x * _7524[_20371].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_7572 + float2(_7525[_20377].x, _7525[_20371].y)), _7514.xy, _7514.zw), _7477).xy, _7477));
                            _20377++;
                            continue;
                        }
                    }
                    _20381 = _20374 * (_7576 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _20382 = _20381;
                break;
            } while(false);
            float3 _20419;
            float _20422;
            if (_7316 > _325._m17[_20369])
            {
                float _7370 = (_7316 - _325._m17[_20369]) / (_325._m16[_20369] - _325._m17[_20369]);
                int _7372 = _20369 + 1;
                float3 _20420;
                float _20423;
                if (_7372 < _7308)
                {
                    float _20402;
                    do
                    {
                        float4 _7719 = _325._m14[_7372] * float4(in.m_2406 + (_5170 * _325._m18[_7372]), 1.0);
                        float _7722 = _7719.x;
                        bool _7723 = _7722 < 0.0;
                        bool _7730;
                        if (!_7723)
                        {
                            _7730 = _7722 > 1.0;
                        }
                        else
                        {
                            _7730 = _7723;
                        }
                        bool _7737;
                        if (!_7730)
                        {
                            _7737 = _7719.y < 0.0;
                        }
                        else
                        {
                            _7737 = _7730;
                        }
                        bool _7744;
                        if (!_7737)
                        {
                            _7744 = _7719.y > 1.0;
                        }
                        else
                        {
                            _7744 = _7737;
                        }
                        if (_7744)
                        {
                            _20402 = 1.0;
                            break;
                        }
                        float2 _7757 = float2(float(_7372 & 1), float(_7372 >> 1)) * _325._m23.xy;
                        float _7764 = fast::min(_7719.z, 1.0) - _325._m19[_7372];
                        float2 _7783 = _325._m22.xy * 0.5;
                        float2 _7788 = _7757 + (_7719.xy * _325._m23.xy);
                        float4 _7801 = float4(_7757 + _7783, (_7757 + _325._m23.xy) - _7783);
                        float _20401;
                        do
                        {
                            int _7827 = int(_325._m22.z);
                            if (_7827 <= 0)
                            {
                                _20401 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_7788, _7801.xy, _7801.zw), _7764).xy, _7764);
                                break;
                            }
                            float2 _7850 = (_7788 / _325._m22.xy) + float2(0.5);
                            float2 _7851 = floor(_7850);
                            float2 _7856 = _7850 - _7851;
                            float2 _7859 = _7851 - float2(0.5);
                            bool _7863 = _7827 == 1;
                            spvUnsafeArray<float2, 3> _7811;
                            spvUnsafeArray<float2, 3> _7812;
                            if (_7863)
                            {
                                float2 _7866 = _7856 * 2.0;
                                _7811[0] = float2(3.0) - _7866;
                                _7811[1] = float2(1.0) + _7866;
                                _7812[0] = ((float2(2.0) - _7856) / _7811[0]) - float2(1.0);
                                _7812[1] = (_7856 / _7811[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7893 = _7856 * 3.0;
                                _7811[0] = float2(4.0) - _7893;
                                _7811[1] = float2(7.0);
                                _7811[2] = float2(1.0) + _7893;
                                _7812[0] = ((float2(3.0) - (_7856 * 2.0)) / _7811[0]) - float2(2.0);
                                _7812[1] = (float2(3.0) + _7856) / _7811[1];
                                _7812[2] = (_7856 / _7811[2]) + float2(2.0);
                            }
                            int _22250 = _7863 ? 2 : 3;
                            int _20391;
                            float _20394;
                            _20394 = 0.0;
                            _20391 = 0;
                            float _20400;
                            for (; _20391 < _22250; _20394 = _20400, _20391++)
                            {
                                _20400 = _20394;
                                for (int _20397 = 0; _20397 < _22250; )
                                {
                                    _20400 += ((_7811[_20397].x * _7811[_20391].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_7859 + float2(_7812[_20397].x, _7812[_20391].y)), _7801.xy, _7801.zw), _7764).xy, _7764));
                                    _20397++;
                                    continue;
                                }
                            }
                            _20401 = _20394 * (_7863 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _20402 = _20401;
                        break;
                    } while(false);
                    _20423 = mix(_20382, _20402, _7370);
                    _20420 = mix(_699[_20369], _699[_7372], float3(_7370));
                }
                else
                {
                    _20423 = mix(_20382, 1.0, _7370);
                    _20420 = _699[_20369];
                }
                _20422 = _20423;
                _20419 = _20420;
            }
            else
            {
                _20422 = _20382;
                _20419 = _699[_20369];
            }
            _20425 = select(float3(1.0), _20419, bool3(_325._m22.w > 0.5));
            _20424 = _20422;
            break;
        } while(false);
        _20958 = _20424;
        _20911 = _20457 * _20425;
    }
    else
    {
        _20958 = 1.0;
        _20911 = _20457;
    }
    float3 _5201 = _325._m5.xyz * _325._m4.w;
    float _20755;
    if (_1712._m6.w > 0.5)
    {
        _20755 = 1.0;
    }
    else
    {
        float4 _20754;
        if (_4924)
        {
            float4 _20678;
            if (_20231.x > 0.0)
            {
                _20678 = _5216.sample(_1362, _20247, gradient2d(_20263.xy, _20263.zw)) * _20231.x;
            }
            else
            {
                _20678 = float4(0.0);
            }
            float4 _20752;
            if (_20231.y > 0.0)
            {
                _20752 = _20678 + (_5216.sample(_1362, _20285, gradient2d(_20302.xy, _20302.zw)) * _20231.y);
            }
            else
            {
                _20752 = _20678;
            }
            float4 _20753;
            if (_20231.z > 0.0)
            {
                _20753 = _20752 + (_5216.sample(_1362, _20326, gradient2d(_20345.xy, _20345.zw)) * _20231.z);
            }
            else
            {
                _20753 = _20752;
            }
            _20754 = _20753;
        }
        else
        {
            _20754 = _5216.sample(_1362, _4920);
        }
        _20755 = 1.0 + (_1712._m4.w * (_20754.x - 1.0));
    }
    float _5233 = abs(in.m_1788.w);
    float _20968;
    if (_5233 > 0.0)
    {
        _20968 = _20755 * fast::min(_5233, 1.0);
    }
    else
    {
        _20968 = _20755;
    }
    float3 _21568;
    float3 _21708;
    if (!_5124)
    {
        float _5250 = dot(_20924, _5152);
        float3 _21560;
        if (_325._m29.x > 0.5)
        {
            float _8105 = (_325._m29.z * _20924.x) - (_325._m29.w * _20924.z);
            float _8118 = (_325._m29.w * _20924.x) + (_325._m29.z * _20924.z);
            float _8136 = 1.09254801273345947265625 * _8105;
            spvUnsafeArray<float, 9> _19393 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _20924.y, 0.48860299587249755859375 * _8118, 0.48860299587249755859375 * _8105, _8136 * _20924.y, (1.09254801273345947265625 * _20924.y) * _8118, 0.3153919875621795654296875 * (((3.0 * _8118) * _8118) - 1.0), _8136 * _8118, 0.546274006366729736328125 * ((_8105 * _8105) - (_20924.y * _20924.y)) });
            spvUnsafeArray<float, 9> _8050 = _19393;
            float3 _21559;
            _21559 = float3(0.0);
            for (int _21558 = 0; _21558 < 9; )
            {
                _21559 += (_1360.read(uint2((int2(496, 256) + int2(_21558, 0))), 0).xyz * _8050[_21558]);
                _21558++;
                continue;
            }
            _21560 = fast::max(_21559, float3(0.0)) * _325._m29.y;
        }
        else
        {
            _21560 = mix(_325._m9.xyz, _325._m8.xyz, float3((_20924.y * 0.5) + 0.5)) * _325._m8.w;
        }
        float3 _5300 = (_20911 * ((_21560 * _20968) + ((_5201 * fast::max(_5250, 0.0)) * _20958))) + ((_5201 * ((powr(fast::max(dot(_20924, _5164), 0.0), _1712._m1.w) * _1712._m1.z) * step(0.0, _5250))) * _20958);
        float3 _21569;
        if (_325._m13.w > 0.5)
        {
            float2 _8221 = fast::clamp(floor(gl_FragCoord.xy * _325._m12.xy), float2(0.0), _325._m13.xy - float2(1.0));
            uint _8249 = uint((((fast::clamp(floor((log2(fast::max(dot(_325._m11.xyz, in.m_2406) + _325._m11.w, 9.9999999747524270787835121154785e-07)) * _325._m12.z) + _325._m12.w), 0.0, _325._m13.z - 1.0) * _325._m13.y) + _8221.y) * _325._m13.x) + _8221.x);
            uint _8251 = _8249 >> uint(2);
            uint _8253 = _8249 & 3u;
            uint _8257 = _2536._m0[_8251][_8253] & 65535u;
            uint _8259 = _2536._m0[_8251][_8253] >> uint(16);
            float3 _21570;
            _21570 = _5300;
            float3 _5380;
            spvUnsafeArray<float2, 3> _8667;
            spvUnsafeArray<float2, 3> _8668;
            spvUnsafeArray<float2, 3> _8880;
            spvUnsafeArray<float2, 3> _8881;
            for (uint _21567 = _8257; _21567 < (_8257 + _8259); _21570 = _5380, _21567++)
            {
                uint _8265 = _21567 / 3u;
                uint _8278 = (_2557._m0[_8265 >> uint(2)][_8265 & 3u] >> ((_21567 - (_8265 * 3u)) * 10u)) & 1023u;
                float3 _8295 = _2399._m0[_8278].xyz - in.m_2406;
                float _8298 = dot(_8295, _8295);
                float _8302 = _8298 * _2399._m0[_8278].w;
                float _8307 = fast::clamp(1.0 - (_8302 * _8302), 0.0, 1.0);
                float3 _8312 = _8295 * rsqrt(fast::max(_8298, 9.9999999392252902907785028219223e-09));
                float _8330 = fast::clamp((dot(-_8312, _2441._m0[_8278].xyz) * _2433._m0[_8278].w) + _2441._m0[_8278].w, 0.0, 1.0);
                float3 _8343 = _2433._m0[_8278].xyz * ((((_8307 * _8307) * _8330) * _8330) / fast::max(_8298, 9.9999997473787516355514526367188e-05));
                float3 _21991;
                if (_5175)
                {
                    float _21937;
                    do
                    {
                        uint _8379 = uint(_325._m21.z);
                        if (_8278 < _8379)
                        {
                            float _8401 = _325._m26[_8278].z * fast::max((_325._m15[_8278] * float4(in.m_2406, 1.0)).w, 0.0);
                            float4 _8425 = _325._m15[_8278] * float4((in.m_2406 + (_5170 * (_8401 * _325._m25.x))) + (_8312 * (_8401 * _325._m25.y)), 1.0);
                            float _8427 = _8425.w;
                            if (_8427 <= 0.0)
                            {
                                _21937 = 1.0;
                                break;
                            }
                            float3 _8436 = _8425.xyz / float3(_8427);
                            float _8438 = _8436.x;
                            bool _8439 = _8438 < 0.0;
                            bool _8446;
                            if (!_8439)
                            {
                                _8446 = _8438 > 1.0;
                            }
                            else
                            {
                                _8446 = _8439;
                            }
                            bool _8453;
                            if (!_8446)
                            {
                                _8453 = _8436.y < 0.0;
                            }
                            else
                            {
                                _8453 = _8446;
                            }
                            bool _8460;
                            if (!_8453)
                            {
                                _8460 = _8436.y > 1.0;
                            }
                            else
                            {
                                _8460 = _8453;
                            }
                            bool _8467;
                            if (!_8460)
                            {
                                _8467 = _8436.z > 1.0;
                            }
                            else
                            {
                                _8467 = _8460;
                            }
                            if (_8467)
                            {
                                _21937 = 1.0;
                                break;
                            }
                            float _8473 = _8436.z;
                            float2 _8639 = _325._m22.xy * 0.5;
                            float2 _8644 = _325._m26[_8278].xy + (_8436.xy * _325._m23.zw);
                            float4 _8657 = float4(_325._m26[_8278].xy + _8639, (_325._m26[_8278].xy + _325._m23.zw) - _8639);
                            float _21936;
                            do
                            {
                                int _8683 = int(_325._m22.z);
                                if (_8683 <= 0)
                                {
                                    float2 _8693 = fast::clamp(_8644, _8657.xy, _8657.zw);
                                    _21936 = spvDepthCast(_345).sample_compare(_345Smplr, float3(_8693, _8473).xy, _8473);
                                    break;
                                }
                                float2 _8706 = (_8644 / _325._m22.xy) + float2(0.5);
                                float2 _8707 = floor(_8706);
                                float2 _8712 = _8706 - _8707;
                                float2 _8715 = _8707 - float2(0.5);
                                bool _8719 = _8683 == 1;
                                if (_8719)
                                {
                                    float2 _8722 = _8712 * 2.0;
                                    _8667[0] = float2(3.0) - _8722;
                                    _8667[1] = float2(1.0) + _8722;
                                    _8668[0] = ((float2(2.0) - _8712) / _8667[0]) - float2(1.0);
                                    _8668[1] = (_8712 / _8667[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8749 = _8712 * 3.0;
                                    _8667[0] = float2(4.0) - _8749;
                                    _8667[1] = float2(7.0);
                                    _8667[2] = float2(1.0) + _8749;
                                    _8668[0] = ((float2(3.0) - (_8712 * 2.0)) / _8667[0]) - float2(2.0);
                                    _8668[1] = (float2(3.0) + _8712) / _8667[1];
                                    _8668[2] = (_8712 / _8667[2]) + float2(2.0);
                                }
                                int _22254 = _8719 ? 2 : 3;
                                int _21926;
                                float _21929;
                                _21929 = 0.0;
                                _21926 = 0;
                                float _21935;
                                for (; _21926 < _22254; _21929 = _21935, _21926++)
                                {
                                    _21935 = _21929;
                                    for (int _21932 = 0; _21932 < _22254; )
                                    {
                                        _21935 += ((_8667[_21932].x * _8667[_21926].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_8715 + float2(_8668[_21932].x, _8668[_21926].y)), _8657.xy, _8657.zw), _8473).xy, _8473));
                                        _21932++;
                                        continue;
                                    }
                                }
                                _21936 = _21929 * (_8719 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _21937 = _21936;
                            break;
                        }
                        uint _8483 = _8278 - _8379;
                        if (_8483 >= uint(_325._m21.w))
                        {
                            _21937 = 1.0;
                            break;
                        }
                        float _8504 = _325._m27[_8483].w * length(in.m_2406 - _325._m27[_8483].xyz);
                        float3 _8522 = ((in.m_2406 + (_5170 * (_8504 * _325._m25.x))) + (_8312 * (_8504 * _325._m25.y))) - _325._m27[_8483].xyz;
                        float3 _8524 = abs(_8522);
                        float _8526 = _8524.x;
                        float _8528 = _8524.y;
                        bool _8529 = _8526 >= _8528;
                        bool _8537;
                        if (_8529)
                        {
                            _8537 = _8526 >= _8524.z;
                        }
                        else
                        {
                            _8537 = _8529;
                        }
                        float _21911;
                        int _21913;
                        if (_8537)
                        {
                            _21913 = (_8522.x > 0.0) ? 0 : 1;
                            _21911 = _8526;
                        }
                        else
                        {
                            float _8549 = _8524.z;
                            bool _8550 = _8528 >= _8549;
                            int _21914;
                            if (_8550)
                            {
                                _21914 = (_8522.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _21914 = (_8522.z > 0.0) ? 4 : 5;
                            }
                            _21913 = _21914;
                            _21911 = _8550 ? _8528 : _8549;
                        }
                        if (_21911 <= 0.0)
                        {
                            _21937 = 1.0;
                            break;
                        }
                        float2 _8587 = float2(dot(_8522, _1003[_21913]), dot(_8522, _1012[_21913])) / float2(_21911 * _325._m24.z);
                        float _8594 = _325._m28[_8483].z + (_325._m28[_8483].w / _21911);
                        if (_8594 > 1.0)
                        {
                            _21937 = 1.0;
                            break;
                        }
                        float2 _8612 = _325._m28[_8483].xy + (float2(float(spvSMod(_21913, 3)), float(_21913 / 3)) * _325._m24.xy);
                        float2 _8852 = _325._m22.xy * 0.5;
                        float2 _8857 = _8612 + (float2(0.5 + (0.5 * _8587.x), 0.5 - (0.5 * _8587.y)) * _325._m24.xy);
                        float4 _8870 = float4(_8612 + _8852, (_8612 + _325._m24.xy) - _8852);
                        float _21925;
                        do
                        {
                            int _8896 = int(_325._m22.z);
                            if (_8896 <= 0)
                            {
                                _21925 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_8857, _8870.xy, _8870.zw), _8594).xy, _8594);
                                break;
                            }
                            float2 _8919 = (_8857 / _325._m22.xy) + float2(0.5);
                            float2 _8920 = floor(_8919);
                            float2 _8925 = _8919 - _8920;
                            float2 _8928 = _8920 - float2(0.5);
                            bool _8932 = _8896 == 1;
                            if (_8932)
                            {
                                float2 _8935 = _8925 * 2.0;
                                _8880[0] = float2(3.0) - _8935;
                                _8880[1] = float2(1.0) + _8935;
                                _8881[0] = ((float2(2.0) - _8925) / _8880[0]) - float2(1.0);
                                _8881[1] = (_8925 / _8880[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _8962 = _8925 * 3.0;
                                _8880[0] = float2(4.0) - _8962;
                                _8880[1] = float2(7.0);
                                _8880[2] = float2(1.0) + _8962;
                                _8881[0] = ((float2(3.0) - (_8925 * 2.0)) / _8880[0]) - float2(2.0);
                                _8881[1] = (float2(3.0) + _8925) / _8880[1];
                                _8881[2] = (_8925 / _8880[2]) + float2(2.0);
                            }
                            int _22257 = _8932 ? 2 : 3;
                            int _21915;
                            float _21918;
                            _21918 = 0.0;
                            _21915 = 0;
                            float _21924;
                            for (; _21915 < _22257; _21918 = _21924, _21915++)
                            {
                                _21924 = _21918;
                                for (int _21921 = 0; _21921 < _22257; )
                                {
                                    _21924 += ((_8880[_21921].x * _8880[_21915].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_8928 + float2(_8881[_21921].x, _8881[_21915].y)), _8870.xy, _8870.zw), _8594).xy, _8594));
                                    _21921++;
                                    continue;
                                }
                            }
                            _21925 = _21918 * (_8932 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _21937 = _21925;
                        break;
                    } while(false);
                    _21991 = _8343 * _21937;
                }
                else
                {
                    _21991 = _8343;
                }
                float _5351 = dot(_20924, _8312);
                _5380 = _21570 + (((_20911 * fast::max(_5351, 0.0)) * _21991) + (_21991 * ((powr(fast::max(dot(_20924, fast::normalize(_8312 + _5159)), 0.0), _1712._m1.w) * _1712._m1.z) * step(0.0, _5351))));
            }
            _21569 = _21570;
        }
        else
        {
            _21569 = _5300;
        }
        _21708 = float3(0.0);
        _21568 = _21569;
    }
    else
    {
        float4 _20801;
        if (_4924)
        {
            float4 _20785;
            if (_20231.x > 0.0)
            {
                _20785 = _5389.sample(_1362, _20247, gradient2d(_20263.xy, _20263.zw)) * _20231.x;
            }
            else
            {
                _20785 = float4(0.0);
            }
            float4 _20799;
            if (_20231.y > 0.0)
            {
                _20799 = _20785 + (_5389.sample(_1362, _20285, gradient2d(_20302.xy, _20302.zw)) * _20231.y);
            }
            else
            {
                _20799 = _20785;
            }
            float4 _20800;
            if (_20231.z > 0.0)
            {
                _20800 = _20799 + (_5389.sample(_1362, _20326, gradient2d(_20345.xy, _20345.zw)) * _20231.z);
            }
            else
            {
                _20800 = _20799;
            }
            _20801 = _20800;
        }
        else
        {
            _20801 = _5389.sample(_1362, _4920);
        }
        float _5404 = fast::clamp(_1712._m4.x * _20801.z, 0.0, 1.0);
        float _5411 = fast::clamp(_1712._m4.y * _20801.y, 0.04500000178813934326171875, 1.0);
        float _20969;
        float _20970;
        if (_20816 > 0.0)
        {
            _20970 = mix(_5404, _20867.y, _20816);
            _20969 = mix(_5411, fast::max(_20867.x, 0.04500000178813934326171875), _20816);
        }
        else
        {
            _20970 = _5404;
            _20969 = _5411;
        }
        float3 _21571;
        float3 _21713;
        if (_2642._m1.z > 0.5)
        {
            float2 _9226 = (in.m_4343 - float2(0.5)) * 2.0;
            float _9228 = length(_9226);
            bool _9234 = _9228 > 1.0;
            float2 _21460;
            if (_9234)
            {
                _21460 = _9226 / float2(_9228);
            }
            else
            {
                _21460 = _9226;
            }
            float3 _9733;
            float3 _21461;
            do
            {
                float _9693 = asin(fast::min(length(_21460), 1.0));
                float _9696 = asin(fast::clamp(_2642._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _9700 = fast::min(_9693 / _9696, 1.0);
                float _9704 = 1.0 - (_9700 * _9700);
                float _9716 = precise::atan2(_21460.y, _21460.x + 9.999999717180685365747194737196e-10);
                float _9718 = sin(_9693);
                float _9720 = cos(_9716);
                float _9725 = sin(_9716);
                float _9728 = cos(_9693);
                float3 _9729 = float3(_9718 * _9720, _9718 * _9725, _9728);
                float _9732 = 1.0 + ((0.07999999821186065673828125 * _9704) * _9704);
                _9733 = _9729 * _9732;
                if (_9693 >= _9696)
                {
                    _21461 = _9729;
                    break;
                }
                _21461 = fast::normalize(_9729 + ((float3(_9728 * _9720, _9728 * _9725, -_9718) * (((0.319999992847442626953125 * _9700) * _9704) / _9696)) / float3(_9732)));
                break;
            } while(false);
            float3 _21462;
            if (_9234)
            {
                _21462 = float3(_21461.xy, -_21461.z);
            }
            else
            {
                _21462 = _21461;
            }
            float3 _21465;
            float3 _21466;
            float3 _21467;
            if (dot(in.m_1788.xyz, in.m_1788.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _9270 = fast::normalize(cross(_5170, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _21467 = _5170;
                _21466 = _9270;
                _21465 = cross(_9270, _5170);
            }
            else
            {
                float3 _9276 = fast::normalize(in.m_1788.xyz);
                float3 _9282 = _5170 - (_9276 * _21462.x);
                float _9284 = length(_9282);
                float2 _9292 = _21462.yz / float2(fast::max(length(_21462.yz), 9.9999999747524270787835121154785e-07));
                float3 _21463;
                if (_9284 > 9.9999999747524270787835121154785e-07)
                {
                    _21463 = _9282 / float3(_9284);
                }
                else
                {
                    _21463 = _5170;
                }
                float3 _9306 = cross(_9276, _21463);
                float _9308 = _9292.x;
                float _9312 = _9292.y;
                _21467 = (_21463 * _9312) + (_9306 * _9308);
                _21466 = (_21463 * _9308) - (_9306 * _9312);
                _21465 = _9276;
            }
            float _9338 = 1.08000004291534423828125 - _2642._m6.z;
            bool _9340 = _9228 < 1.0;
            bool _9347;
            if (_9340)
            {
                _9347 = _9733.z > _9338;
            }
            else
            {
                _9347 = _9340;
            }
            float3 _21472;
            float _21476;
            float _21478;
            if (_9347)
            {
                float3 _9352 = refract(-float3(dot(_5159, _21465), dot(_5159, _21466), dot(_5159, _21467)), _21462, 0.7485029697418212890625);
                float _9355 = _9352.z;
                float2 _21471;
                if (_9355 < (-0.001000000047497451305389404296875))
                {
                    _21471 = _9733.xy + (_9352.xy * ((_9338 - _9733.z) / _9355));
                }
                else
                {
                    _21471 = _9226;
                }
                float _9377 = length(_21471);
                float _9378 = smoothstep(_2642._m4.w - 0.0350000001490116119384765625, _2642._m4.w + 0.014999999664723873138427734375, _9377);
                float _9790 = _9377 / _2642._m4.w;
                float _9796 = precise::atan2(_21471.y, _21471.x + 9.999999717180685365747194737196e-10);
                float2 _9801 = float2(cos(_9796), sin(_9796));
                float3 _9808 = float3(_9801 * 26.0, _9790 * 2.2000000476837158203125);
                float3 _9893 = floor(_9808);
                float3 _9896 = _9808 - _9893;
                float3 _9904 = (_9896 * _9896) * (float3(3.0) - (_9896 * 2.0));
                uint3 _9971 = uint3(int3(_9893));
                uint _9984 = (((_9971.x * 1597334677u) ^ (_9971.y * 3812015801u)) ^ (_9971.z * 2798796415u)) * 1597334677u;
                uint3 _9999 = uint3(int3(_9893 + float3(1.0, 0.0, 0.0)));
                uint _10012 = (((_9999.x * 1597334677u) ^ (_9999.y * 3812015801u)) ^ (_9999.z * 2798796415u)) * 1597334677u;
                float _9913 = _9904.x;
                uint3 _10027 = uint3(int3(_9893 + float3(0.0, 1.0, 0.0)));
                uint _10040 = (((_10027.x * 1597334677u) ^ (_10027.y * 3812015801u)) ^ (_10027.z * 2798796415u)) * 1597334677u;
                uint3 _10055 = uint3(int3(_9893 + float3(1.0, 1.0, 0.0)));
                uint _10068 = (((_10055.x * 1597334677u) ^ (_10055.y * 3812015801u)) ^ (_10055.z * 2798796415u)) * 1597334677u;
                float _9929 = _9904.y;
                uint3 _10083 = uint3(int3(_9893 + float3(0.0, 0.0, 1.0)));
                uint _10096 = (((_10083.x * 1597334677u) ^ (_10083.y * 3812015801u)) ^ (_10083.z * 2798796415u)) * 1597334677u;
                uint3 _10111 = uint3(int3(_9893 + float3(1.0, 0.0, 1.0)));
                uint _10124 = (((_10111.x * 1597334677u) ^ (_10111.y * 3812015801u)) ^ (_10111.z * 2798796415u)) * 1597334677u;
                uint3 _10139 = uint3(int3(_9893 + float3(0.0, 1.0, 1.0)));
                uint _10152 = (((_10139.x * 1597334677u) ^ (_10139.y * 3812015801u)) ^ (_10139.z * 2798796415u)) * 1597334677u;
                uint3 _10167 = uint3(int3(_9893 + float3(1.0)));
                uint _10180 = (((_10167.x * 1597334677u) ^ (_10167.y * 3812015801u)) ^ (_10167.z * 2798796415u)) * 1597334677u;
                float3 _9818 = float3(_9801 * 61.0, (_9790 * 4.0) + 7.0);
                float3 _10206 = floor(_9818);
                float3 _10209 = _9818 - _10206;
                float3 _10217 = (_10209 * _10209) * (float3(3.0) - (_10209 * 2.0));
                uint3 _10284 = uint3(int3(_10206));
                uint _10297 = (((_10284.x * 1597334677u) ^ (_10284.y * 3812015801u)) ^ (_10284.z * 2798796415u)) * 1597334677u;
                uint3 _10312 = uint3(int3(_10206 + float3(1.0, 0.0, 0.0)));
                uint _10325 = (((_10312.x * 1597334677u) ^ (_10312.y * 3812015801u)) ^ (_10312.z * 2798796415u)) * 1597334677u;
                float _10226 = _10217.x;
                uint3 _10340 = uint3(int3(_10206 + float3(0.0, 1.0, 0.0)));
                uint _10353 = (((_10340.x * 1597334677u) ^ (_10340.y * 3812015801u)) ^ (_10340.z * 2798796415u)) * 1597334677u;
                uint3 _10368 = uint3(int3(_10206 + float3(1.0, 1.0, 0.0)));
                uint _10381 = (((_10368.x * 1597334677u) ^ (_10368.y * 3812015801u)) ^ (_10368.z * 2798796415u)) * 1597334677u;
                float _10242 = _10217.y;
                uint3 _10396 = uint3(int3(_10206 + float3(0.0, 0.0, 1.0)));
                uint _10409 = (((_10396.x * 1597334677u) ^ (_10396.y * 3812015801u)) ^ (_10396.z * 2798796415u)) * 1597334677u;
                uint3 _10424 = uint3(int3(_10206 + float3(1.0, 0.0, 1.0)));
                uint _10437 = (((_10424.x * 1597334677u) ^ (_10424.y * 3812015801u)) ^ (_10424.z * 2798796415u)) * 1597334677u;
                uint3 _10452 = uint3(int3(_10206 + float3(0.0, 1.0, 1.0)));
                uint _10465 = (((_10452.x * 1597334677u) ^ (_10452.y * 3812015801u)) ^ (_10452.z * 2798796415u)) * 1597334677u;
                uint3 _10480 = uint3(int3(_10206 + float3(1.0)));
                uint _10493 = (((_10480.x * 1597334677u) ^ (_10480.y * 3812015801u)) ^ (_10480.z * 2798796415u)) * 1597334677u;
                float3 _9829 = float3(_9801 * 9.0, (_9790 * 7.0) + 3.0);
                float3 _10519 = floor(_9829);
                float3 _10522 = _9829 - _10519;
                float3 _10530 = (_10522 * _10522) * (float3(3.0) - (_10522 * 2.0));
                uint3 _10597 = uint3(int3(_10519));
                uint _10610 = (((_10597.x * 1597334677u) ^ (_10597.y * 3812015801u)) ^ (_10597.z * 2798796415u)) * 1597334677u;
                uint3 _10625 = uint3(int3(_10519 + float3(1.0, 0.0, 0.0)));
                uint _10638 = (((_10625.x * 1597334677u) ^ (_10625.y * 3812015801u)) ^ (_10625.z * 2798796415u)) * 1597334677u;
                float _10539 = _10530.x;
                uint3 _10653 = uint3(int3(_10519 + float3(0.0, 1.0, 0.0)));
                uint _10666 = (((_10653.x * 1597334677u) ^ (_10653.y * 3812015801u)) ^ (_10653.z * 2798796415u)) * 1597334677u;
                uint3 _10681 = uint3(int3(_10519 + float3(1.0, 1.0, 0.0)));
                uint _10694 = (((_10681.x * 1597334677u) ^ (_10681.y * 3812015801u)) ^ (_10681.z * 2798796415u)) * 1597334677u;
                float _10555 = _10530.y;
                uint3 _10709 = uint3(int3(_10519 + float3(0.0, 0.0, 1.0)));
                uint _10722 = (((_10709.x * 1597334677u) ^ (_10709.y * 3812015801u)) ^ (_10709.z * 2798796415u)) * 1597334677u;
                uint3 _10737 = uint3(int3(_10519 + float3(1.0, 0.0, 1.0)));
                uint _10750 = (((_10737.x * 1597334677u) ^ (_10737.y * 3812015801u)) ^ (_10737.z * 2798796415u)) * 1597334677u;
                uint3 _10765 = uint3(int3(_10519 + float3(0.0, 1.0, 1.0)));
                uint _10778 = (((_10765.x * 1597334677u) ^ (_10765.y * 3812015801u)) ^ (_10765.z * 2798796415u)) * 1597334677u;
                uint3 _10793 = uint3(int3(_10519 + float3(1.0)));
                uint _10806 = (((_10793.x * 1597334677u) ^ (_10793.y * 3812015801u)) ^ (_10793.z * 2798796415u)) * 1597334677u;
                float _9833 = 1.10000002384185791015625 * ((mix(mix(mix(float((_9984 ^ (_9984 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10012 ^ (_10012 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9913), mix(float((_10040 ^ (_10040 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10068 ^ (_10068 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9913), _9929), mix(mix(float((_10096 ^ (_10096 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10124 ^ (_10124 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9913), mix(float((_10152 ^ (_10152 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10180 ^ (_10180 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9913), _9929), _9904.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_10297 ^ (_10297 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10325 ^ (_10325 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10226), mix(float((_10353 ^ (_10353 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10381 ^ (_10381 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10226), _10242), mix(mix(float((_10409 ^ (_10409 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10437 ^ (_10437 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10226), mix(float((_10465 ^ (_10465 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10493 ^ (_10493 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10226), _10242), _10217.z) * 0.3499999940395355224609375));
                float3 _9856 = mix((_2642._m4.xyz * (0.449999988079071044921875 + _9833)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_10610 ^ (_10610 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10638 ^ (_10638 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10539), mix(float((_10666 ^ (_10666 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10694 ^ (_10694 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10539), _10555), mix(mix(float((_10722 ^ (_10722 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10750 ^ (_10750 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10539), mix(float((_10778 ^ (_10778 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10806 ^ (_10806 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10539), _10555), _10530.z))), (_2642._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_9790 - (_2642._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _10836 = _9226 / float2(fast::max(_9228, 9.9999997473787516355514526367188e-05));
                float3 _10844 = float3(_10836 * 6.0, (_9228 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _10905 = floor(_10844);
                float3 _10908 = _10844 - _10905;
                float3 _10916 = (_10908 * _10908) * (float3(3.0) - (_10908 * 2.0));
                uint3 _10983 = uint3(int3(_10905));
                uint _10996 = (((_10983.x * 1597334677u) ^ (_10983.y * 3812015801u)) ^ (_10983.z * 2798796415u)) * 1597334677u;
                uint3 _11011 = uint3(int3(_10905 + float3(1.0, 0.0, 0.0)));
                uint _11024 = (((_11011.x * 1597334677u) ^ (_11011.y * 3812015801u)) ^ (_11011.z * 2798796415u)) * 1597334677u;
                float _10925 = _10916.x;
                uint3 _11039 = uint3(int3(_10905 + float3(0.0, 1.0, 0.0)));
                uint _11052 = (((_11039.x * 1597334677u) ^ (_11039.y * 3812015801u)) ^ (_11039.z * 2798796415u)) * 1597334677u;
                uint3 _11067 = uint3(int3(_10905 + float3(1.0, 1.0, 0.0)));
                uint _11080 = (((_11067.x * 1597334677u) ^ (_11067.y * 3812015801u)) ^ (_11067.z * 2798796415u)) * 1597334677u;
                float _10941 = _10916.y;
                uint3 _11095 = uint3(int3(_10905 + float3(0.0, 0.0, 1.0)));
                uint _11108 = (((_11095.x * 1597334677u) ^ (_11095.y * 3812015801u)) ^ (_11095.z * 2798796415u)) * 1597334677u;
                uint3 _11123 = uint3(int3(_10905 + float3(1.0, 0.0, 1.0)));
                uint _11136 = (((_11123.x * 1597334677u) ^ (_11123.y * 3812015801u)) ^ (_11123.z * 2798796415u)) * 1597334677u;
                uint3 _11151 = uint3(int3(_10905 + float3(0.0, 1.0, 1.0)));
                uint _11164 = (((_11151.x * 1597334677u) ^ (_11151.y * 3812015801u)) ^ (_11151.z * 2798796415u)) * 1597334677u;
                uint3 _11179 = uint3(int3(_10905 + float3(1.0)));
                uint _11192 = (((_11179.x * 1597334677u) ^ (_11179.y * 3812015801u)) ^ (_11179.z * 2798796415u)) * 1597334677u;
                float3 _10853 = float3(_10836 * 15.0, (_9228 * 5.0) + 9.30000019073486328125);
                float3 _11218 = floor(_10853);
                float3 _11221 = _10853 - _11218;
                float3 _11229 = (_11221 * _11221) * (float3(3.0) - (_11221 * 2.0));
                uint3 _11296 = uint3(int3(_11218));
                uint _11309 = (((_11296.x * 1597334677u) ^ (_11296.y * 3812015801u)) ^ (_11296.z * 2798796415u)) * 1597334677u;
                uint3 _11324 = uint3(int3(_11218 + float3(1.0, 0.0, 0.0)));
                uint _11337 = (((_11324.x * 1597334677u) ^ (_11324.y * 3812015801u)) ^ (_11324.z * 2798796415u)) * 1597334677u;
                float _11238 = _11229.x;
                uint3 _11352 = uint3(int3(_11218 + float3(0.0, 1.0, 0.0)));
                uint _11365 = (((_11352.x * 1597334677u) ^ (_11352.y * 3812015801u)) ^ (_11352.z * 2798796415u)) * 1597334677u;
                uint3 _11380 = uint3(int3(_11218 + float3(1.0, 1.0, 0.0)));
                uint _11393 = (((_11380.x * 1597334677u) ^ (_11380.y * 3812015801u)) ^ (_11380.z * 2798796415u)) * 1597334677u;
                float _11254 = _11229.y;
                uint3 _11408 = uint3(int3(_11218 + float3(0.0, 0.0, 1.0)));
                uint _11421 = (((_11408.x * 1597334677u) ^ (_11408.y * 3812015801u)) ^ (_11408.z * 2798796415u)) * 1597334677u;
                uint3 _11436 = uint3(int3(_11218 + float3(1.0, 0.0, 1.0)));
                uint _11449 = (((_11436.x * 1597334677u) ^ (_11436.y * 3812015801u)) ^ (_11436.z * 2798796415u)) * 1597334677u;
                uint3 _11464 = uint3(int3(_11218 + float3(0.0, 1.0, 1.0)));
                uint _11477 = (((_11464.x * 1597334677u) ^ (_11464.y * 3812015801u)) ^ (_11464.z * 2798796415u)) * 1597334677u;
                uint3 _11492 = uint3(int3(_11218 + float3(1.0)));
                uint _11505 = (((_11492.x * 1597334677u) ^ (_11492.y * 3812015801u)) ^ (_11492.z * 2798796415u)) * 1597334677u;
                float _10870 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_11309 ^ (_11309 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11337 ^ (_11337 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11238), mix(float((_11365 ^ (_11365 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11393 ^ (_11393 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11238), _11254), mix(mix(float((_11421 ^ (_11421 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11449 ^ (_11449 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11238), mix(float((_11477 ^ (_11477 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11505 ^ (_11505 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11238), _11254), _11229.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _9228);
                float _10879 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_10996 ^ (_10996 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11024 ^ (_11024 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10925), mix(float((_11052 ^ (_11052 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11080 ^ (_11080 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10925), _10941), mix(mix(float((_11108 ^ (_11108 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11136 ^ (_11136 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10925), mix(float((_11164 ^ (_11164 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11192 ^ (_11192 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10925), _10941), _10916.z)) - 1.0), 24.0) + _10870) * smoothstep(_2642._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _9228);
                _21478 = _9378;
                _21476 = 1.0 - _9378;
                _21472 = mix(mix(float3(0.0040000001899898052215576171875), _9856 * (1.0 - ((_2642._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _9790))), float3(smoothstep(_2642._m5.w - 0.02500000037252902984619140625, _2642._m5.w + 0.02500000037252902984619140625, _9790))), mix(_2642._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _9228))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_10879 * _2642._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _2642._m6.x)), float3(_9378));
            }
            else
            {
                float2 _11535 = _9226 / float2(fast::max(_9228, 9.9999997473787516355514526367188e-05));
                float3 _11543 = float3(_11535 * 6.0, (_9228 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _11604 = floor(_11543);
                float3 _11607 = _11543 - _11604;
                float3 _11615 = (_11607 * _11607) * (float3(3.0) - (_11607 * 2.0));
                uint3 _11682 = uint3(int3(_11604));
                uint _11695 = (((_11682.x * 1597334677u) ^ (_11682.y * 3812015801u)) ^ (_11682.z * 2798796415u)) * 1597334677u;
                uint3 _11710 = uint3(int3(_11604 + float3(1.0, 0.0, 0.0)));
                uint _11723 = (((_11710.x * 1597334677u) ^ (_11710.y * 3812015801u)) ^ (_11710.z * 2798796415u)) * 1597334677u;
                float _11624 = _11615.x;
                uint3 _11738 = uint3(int3(_11604 + float3(0.0, 1.0, 0.0)));
                uint _11751 = (((_11738.x * 1597334677u) ^ (_11738.y * 3812015801u)) ^ (_11738.z * 2798796415u)) * 1597334677u;
                uint3 _11766 = uint3(int3(_11604 + float3(1.0, 1.0, 0.0)));
                uint _11779 = (((_11766.x * 1597334677u) ^ (_11766.y * 3812015801u)) ^ (_11766.z * 2798796415u)) * 1597334677u;
                float _11640 = _11615.y;
                uint3 _11794 = uint3(int3(_11604 + float3(0.0, 0.0, 1.0)));
                uint _11807 = (((_11794.x * 1597334677u) ^ (_11794.y * 3812015801u)) ^ (_11794.z * 2798796415u)) * 1597334677u;
                uint3 _11822 = uint3(int3(_11604 + float3(1.0, 0.0, 1.0)));
                uint _11835 = (((_11822.x * 1597334677u) ^ (_11822.y * 3812015801u)) ^ (_11822.z * 2798796415u)) * 1597334677u;
                uint3 _11850 = uint3(int3(_11604 + float3(0.0, 1.0, 1.0)));
                uint _11863 = (((_11850.x * 1597334677u) ^ (_11850.y * 3812015801u)) ^ (_11850.z * 2798796415u)) * 1597334677u;
                uint3 _11878 = uint3(int3(_11604 + float3(1.0)));
                uint _11891 = (((_11878.x * 1597334677u) ^ (_11878.y * 3812015801u)) ^ (_11878.z * 2798796415u)) * 1597334677u;
                float3 _11552 = float3(_11535 * 15.0, (_9228 * 5.0) + 9.30000019073486328125);
                float3 _11917 = floor(_11552);
                float3 _11920 = _11552 - _11917;
                float3 _11928 = (_11920 * _11920) * (float3(3.0) - (_11920 * 2.0));
                uint3 _11995 = uint3(int3(_11917));
                uint _12008 = (((_11995.x * 1597334677u) ^ (_11995.y * 3812015801u)) ^ (_11995.z * 2798796415u)) * 1597334677u;
                uint3 _12023 = uint3(int3(_11917 + float3(1.0, 0.0, 0.0)));
                uint _12036 = (((_12023.x * 1597334677u) ^ (_12023.y * 3812015801u)) ^ (_12023.z * 2798796415u)) * 1597334677u;
                float _11937 = _11928.x;
                uint3 _12051 = uint3(int3(_11917 + float3(0.0, 1.0, 0.0)));
                uint _12064 = (((_12051.x * 1597334677u) ^ (_12051.y * 3812015801u)) ^ (_12051.z * 2798796415u)) * 1597334677u;
                uint3 _12079 = uint3(int3(_11917 + float3(1.0, 1.0, 0.0)));
                uint _12092 = (((_12079.x * 1597334677u) ^ (_12079.y * 3812015801u)) ^ (_12079.z * 2798796415u)) * 1597334677u;
                float _11953 = _11928.y;
                uint3 _12107 = uint3(int3(_11917 + float3(0.0, 0.0, 1.0)));
                uint _12120 = (((_12107.x * 1597334677u) ^ (_12107.y * 3812015801u)) ^ (_12107.z * 2798796415u)) * 1597334677u;
                uint3 _12135 = uint3(int3(_11917 + float3(1.0, 0.0, 1.0)));
                uint _12148 = (((_12135.x * 1597334677u) ^ (_12135.y * 3812015801u)) ^ (_12135.z * 2798796415u)) * 1597334677u;
                uint3 _12163 = uint3(int3(_11917 + float3(0.0, 1.0, 1.0)));
                uint _12176 = (((_12163.x * 1597334677u) ^ (_12163.y * 3812015801u)) ^ (_12163.z * 2798796415u)) * 1597334677u;
                uint3 _12191 = uint3(int3(_11917 + float3(1.0)));
                uint _12204 = (((_12191.x * 1597334677u) ^ (_12191.y * 3812015801u)) ^ (_12191.z * 2798796415u)) * 1597334677u;
                float _11569 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_12008 ^ (_12008 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12036 ^ (_12036 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11937), mix(float((_12064 ^ (_12064 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12092 ^ (_12092 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11937), _11953), mix(mix(float((_12120 ^ (_12120 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12148 ^ (_12148 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11937), mix(float((_12176 ^ (_12176 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12204 ^ (_12204 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11937), _11953), _11928.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _9228);
                float _11578 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_11695 ^ (_11695 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11723 ^ (_11723 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11624), mix(float((_11751 ^ (_11751 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11779 ^ (_11779 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11624), _11640), mix(mix(float((_11807 ^ (_11807 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11835 ^ (_11835 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11624), mix(float((_11863 ^ (_11863 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11891 ^ (_11891 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11624), _11640), _11615.z)) - 1.0), 24.0) + _11569) * smoothstep(_2642._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _9228);
                _21478 = 1.0;
                _21476 = 0.0;
                _21472 = mix(_2642._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _9228))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_11578 * _2642._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_2642._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_2642._m4.w, _2642._m4.w + 0.070000000298023223876953125, _9228))));
            }
            float _9438 = _9226.y;
            float _9453 = _9234 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_9226.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _9438)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_9438))));
            float _9455 = mix(1.0, _9453, 0.60000002384185791015625);
            float _9458 = dot(_5170, _5152);
            float3 _9492 = mix(_5170, _21467, float3(_21476));
            float3 _9496 = reflect(-_5159, _5170);
            bool _12221 = _325._m29.x > 0.5;
            float3 _21496;
            float3 _21503;
            if (_12221)
            {
                float _12288 = _9492.x;
                float _12293 = _9492.z;
                float _12295 = (_325._m29.z * _12288) - (_325._m29.w * _12293);
                float _12297 = _9492.y;
                float _12308 = (_325._m29.w * _12288) + (_325._m29.z * _12293);
                float _12326 = 1.09254801273345947265625 * _12295;
                spvUnsafeArray<float, 9> _19374 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12297, 0.48860299587249755859375 * _12308, 0.48860299587249755859375 * _12295, _12326 * _12297, (1.09254801273345947265625 * _12297) * _12308, 0.3153919875621795654296875 * (((3.0 * _12308) * _12308) - 1.0), _12326 * _12308, 0.546274006366729736328125 * ((_12295 * _12295) - (_12297 * _12297)) });
                spvUnsafeArray<float, 9> _12240 = _19374;
                float3 _21481;
                _21481 = float3(0.0);
                for (int _21480 = 0; _21480 < 9; )
                {
                    _21481 += (_1360.read(uint2((int2(496, 256) + int2(_21480, 0))), 0).xyz * _12240[_21480]);
                    _21480++;
                    continue;
                }
                float _12421 = _9496.x;
                float _12426 = _9496.z;
                float2 _12458 = float2((precise::atan2((_325._m29.z * _12421) - (_325._m29.w * _12426), -((_325._m29.w * _12421) + (_325._m29.z * _12426))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_9496.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _12479 = (_12458 * float2(512.0, 256.0)) - float2(0.5);
                float2 _12481 = floor(_12479);
                float2 _12484 = _12479 - _12481;
                int _12487 = int(_12481.x);
                int _12490 = int(_12481.y);
                int _21482;
                if (_12487 < 0)
                {
                    _21482 = _12487 + 512;
                }
                else
                {
                    _21482 = _12487;
                }
                int _21483;
                if (_21482 >= 512)
                {
                    _21483 = _21482 - 512;
                }
                else
                {
                    _21483 = _21482;
                }
                int _12510 = _21483 + 1;
                int _22258 = (_12510 == 512) ? 0 : _12510;
                int _12525 = min((_12490 + 1), 255);
                int _12527 = max(_12490, 0);
                float3 _12580 = float3(_12484.x);
                float2 _12612 = (_12458 * float2(256.0, 128.0)) - float2(0.5);
                float2 _12614 = floor(_12612);
                float2 _12617 = _12612 - _12614;
                int _12620 = int(_12614.x);
                int _12623 = int(_12614.y);
                int _21489;
                if (_12620 < 0)
                {
                    _21489 = _12620 + 256;
                }
                else
                {
                    _21489 = _12620;
                }
                int _21490;
                if (_21489 >= 256)
                {
                    _21490 = _21489 - 256;
                }
                else
                {
                    _21490 = _21489;
                }
                int _12643 = _21490 + 1;
                int _22259 = (_12643 == 256) ? 0 : _12643;
                int _12658 = min((_12623 + 1), 127);
                int _12660 = max(_12623, 0);
                float3 _12713 = float3(_12617.x);
                _21503 = mix(mix(mix(_1360.read(uint2(int2(_21483, _12527)), 0).xyz, _1360.read(uint2(int2(_22258, _12527)), 0).xyz, _12580), mix(_1360.read(uint2(int2(_21483, _12525)), 0).xyz, _1360.read(uint2(int2(_22258, _12525)), 0).xyz, _12580), float3(_12484.y)), mix(mix(_1360.read(uint2((int2(0, 256) + int2(_21490, _12660))), 0).xyz, _1360.read(uint2((int2(0, 256) + int2(_22259, _12660))), 0).xyz, _12713), mix(_1360.read(uint2((int2(0, 256) + int2(_21490, _12658))), 0).xyz, _1360.read(uint2((int2(0, 256) + int2(_22259, _12658))), 0).xyz, _12713), float3(_12617.y)), float3(0.3499999940395355224609375)) * _325._m29.y;
                _21496 = fast::max(_21481, float3(0.0)) * _325._m29.y;
            }
            else
            {
                float3 _12741 = mix(_325._m9.xyz, _325._m8.xyz, float3((_9492.y * 0.5) + 0.5)) * _325._m8.w;
                _21503 = mix(mix(_325._m9.xyz, _325._m8.xyz, float3((_9496.y * 0.5) + 0.5)) * _325._m8.w, _12741, float3(0.070000000298023223876953125));
                _21496 = _12741;
            }
            float3 _9508 = (((float3((fast::max((dot(_21467, _5152) * 0.64999997615814208984375) + (_9458 * 0.3499999940395355224609375), 0.0) * _21476) + (fast::max((_9458 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _21478)) * _5201) * _20958) * _9455) + ((_21496 * _20968) * _9453);
            float _9512 = fast::max(dot(_5170, _5159), 9.9999997473787516355514526367188e-05);
            float _9518 = fast::clamp(_9458, 0.0, 1.0);
            float _9531 = fast::clamp(dot(_5170, _5164), 0.0, 1.0);
            float _12784 = ((_9531 * _9531) * (-0.999975979328155517578125)) + 1.0;
            float _12808 = sqrt(((_9512 * _9512) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _9549 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5159, _5164), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _12784) * _12784) * fast::max((_9518 * _12808) + (_9512 * sqrt(((_9518 * _9518) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _9518) * _5201) * _20958) * _9455;
            float3 _21515;
            float3 _21529;
            if (_325._m13.w > 0.5)
            {
                float2 _12853 = fast::clamp(floor(gl_FragCoord.xy * _325._m12.xy), float2(0.0), _325._m13.xy - float2(1.0));
                uint _12881 = uint((((fast::clamp(floor((log2(fast::max(dot(_325._m11.xyz, in.m_2406) + _325._m11.w, 9.9999999747524270787835121154785e-07)) * _325._m12.z) + _325._m12.w), 0.0, _325._m13.z - 1.0) * _325._m13.y) + _12853.y) * _325._m13.x) + _12853.x);
                uint _12883 = _12881 >> uint(2);
                uint _12885 = _12881 & 3u;
                uint _12889 = _2536._m0[_12883][_12885] & 65535u;
                uint _12891 = _2536._m0[_12883][_12885] >> uint(16);
                float3 _21516;
                float3 _21530;
                _21530 = _9508;
                _21516 = _9549;
                for (uint _21512 = _12889; _21512 < (_12889 + _12891); )
                {
                    uint _12897 = _21512 / 3u;
                    uint _12910 = (_2557._m0[_12897 >> uint(2)][_12897 & 3u] >> ((_21512 - (_12897 * 3u)) * 10u)) & 1023u;
                    float3 _12927 = _2399._m0[_12910].xyz - in.m_2406;
                    float _12930 = dot(_12927, _12927);
                    float _12934 = _12930 * _2399._m0[_12910].w;
                    float _12939 = fast::clamp(1.0 - (_12934 * _12934), 0.0, 1.0);
                    float3 _12944 = _12927 * rsqrt(fast::max(_12930, 9.9999999392252902907785028219223e-09));
                    float _12962 = fast::clamp((dot(-_12944, _2441._m0[_12910].xyz) * _2433._m0[_12910].w) + _2441._m0[_12910].w, 0.0, 1.0);
                    float3 _9575 = (_2433._m0[_12910].xyz * ((((_12939 * _12939) * _12962) * _12962) / fast::max(_12930, 9.9999997473787516355514526367188e-05))) * _9455;
                    float _9579 = dot(_5170, _12944);
                    float3 _9610 = fast::normalize(_12944 + _5159);
                    float _9612 = fast::clamp(_9579, 0.0, 1.0);
                    float _9625 = fast::clamp(dot(_5170, _9610), 0.0, 1.0);
                    float _13001 = ((_9625 * _9625) * (-0.999975979328155517578125)) + 1.0;
                    _21530 += (float3((fast::max((dot(_21467, _12944) * 0.64999997615814208984375) + (_9579 * 0.3499999940395355224609375), 0.0) * _21476) + (fast::max((_9579 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _21478)) * _9575);
                    _21516 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5159, _9610), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _13001) * _13001) * fast::max((_9612 * _12808) + (_9512 * sqrt(((_9612 * _9612) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _9612) * _9575);
                    _21512++;
                    continue;
                }
                _21529 = _21530;
                _21515 = _21516;
            }
            else
            {
                _21529 = _9508;
                _21515 = _9549;
            }
            float2 _21513;
            if (_12221)
            {
                _21513 = _1466.sample(_1468, (((float2(_9512, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _21513 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _9512)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _9657 = (float3(0.02500000037252902984619140625) * _21513.x) + float3(_21513.y);
            float3 _9665 = _21515 + ((_9657 * _21503) * mix(1.0, _9453, 0.699999988079071044921875));
            _21713 = _9665;
            _21571 = (((_21472 * _20911) * _21529) * (float3(1.0) - _9657)) + _9665;
        }
        else
        {
            float3 _20971;
            do
            {
                if ((_2642._m3.x <= 0.0) || (_2642._m3.y <= 0.0))
                {
                    _20971 = _20924;
                    break;
                }
                float3 _13611 = dfdx(in.m_1817);
                float3 _13613 = dfdy(in.m_1817);
                float _13620 = fast::max(length(_13611), length(_13613)) * _2642._m3.y;
                float _13623 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _13620);
                if (_13623 <= 0.0)
                {
                    _20971 = _20924;
                    break;
                }
                float3 _13631 = in.m_1817 * _2642._m3.y;
                float3 _13742 = floor(_13631);
                float3 _13745 = _13631 - _13742;
                float3 _13753 = (_13745 * _13745) * (float3(3.0) - (_13745 * 2.0));
                uint3 _13952 = uint3(int3(_13742));
                uint _13965 = (((_13952.x * 1597334677u) ^ (_13952.y * 3812015801u)) ^ (_13952.z * 2798796415u)) * 1597334677u;
                float _13972 = float((_13965 ^ (_13965 >> uint(16))) & 65535u);
                float _13973 = _13972 * 1.525902189314365386962890625e-05;
                uint3 _13980 = uint3(int3(_13742 + float3(1.0, 0.0, 0.0)));
                uint _13993 = (((_13980.x * 1597334677u) ^ (_13980.y * 3812015801u)) ^ (_13980.z * 2798796415u)) * 1597334677u;
                float _14001 = float((_13993 ^ (_13993 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14008 = uint3(int3(_13742 + float3(0.0, 1.0, 0.0)));
                uint _14021 = (((_14008.x * 1597334677u) ^ (_14008.y * 3812015801u)) ^ (_14008.z * 2798796415u)) * 1597334677u;
                float _14029 = float((_14021 ^ (_14021 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14036 = uint3(int3(_13742 + float3(1.0, 1.0, 0.0)));
                uint _14049 = (((_14036.x * 1597334677u) ^ (_14036.y * 3812015801u)) ^ (_14036.z * 2798796415u)) * 1597334677u;
                float _14057 = float((_14049 ^ (_14049 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14064 = uint3(int3(_13742 + float3(0.0, 0.0, 1.0)));
                uint _14077 = (((_14064.x * 1597334677u) ^ (_14064.y * 3812015801u)) ^ (_14064.z * 2798796415u)) * 1597334677u;
                float _14085 = float((_14077 ^ (_14077 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14092 = uint3(int3(_13742 + float3(1.0, 0.0, 1.0)));
                uint _14105 = (((_14092.x * 1597334677u) ^ (_14092.y * 3812015801u)) ^ (_14092.z * 2798796415u)) * 1597334677u;
                float _14113 = float((_14105 ^ (_14105 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14120 = uint3(int3(_13742 + float3(0.0, 1.0, 1.0)));
                uint _14133 = (((_14120.x * 1597334677u) ^ (_14120.y * 3812015801u)) ^ (_14120.z * 2798796415u)) * 1597334677u;
                float _14141 = float((_14133 ^ (_14133 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14148 = uint3(int3(_13742 + float3(1.0)));
                uint _14161 = (((_14148.x * 1597334677u) ^ (_14148.y * 3812015801u)) ^ (_14148.z * 2798796415u)) * 1597334677u;
                float _13785 = _14001 - _13973;
                float _13788 = _14029 - _13973;
                float _13791 = _14085 - _13973;
                float _13794 = _13973 - _14001;
                float _13798 = (_13794 - _14029) + _14057;
                float _13805 = ((_13973 - _14029) - _14085) + _14141;
                float _13812 = (_13794 - _14085) + _14113;
                float _13828 = (((((((_13972 * (-1.525902189314365386962890625e-05)) + _14001) + _14029) - _14057) + _14085) - _14113) - _14141) + (float((_14161 ^ (_14161 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _13832 = _13753.x;
                float _13837 = _13753.y;
                float _13842 = _13753.z;
                float _13848 = _13798 * _13832;
                float _13856 = _13805 * _13837;
                float _13864 = _13812 * _13842;
                float _13875 = (_13828 * _13832) * _13837;
                float _13879 = ((((((_13973 + (_13785 * _13832)) + (_13788 * _13837)) + (_13791 * _13842)) + (_13848 * _13837)) + (_13856 * _13842)) + (_13864 * _13832)) + (_13875 * _13842);
                float _13636 = 1.0 - _13879;
                float3 _13648 = (_13631 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _14202 = floor(_13648);
                float3 _14205 = _13648 - _14202;
                float3 _14213 = (_14205 * _14205) * (float3(3.0) - (_14205 * 2.0));
                uint3 _14412 = uint3(int3(_14202));
                uint _14425 = (((_14412.x * 1597334677u) ^ (_14412.y * 3812015801u)) ^ (_14412.z * 2798796415u)) * 1597334677u;
                float _14432 = float((_14425 ^ (_14425 >> uint(16))) & 65535u);
                float _14433 = _14432 * 1.525902189314365386962890625e-05;
                uint3 _14440 = uint3(int3(_14202 + float3(1.0, 0.0, 0.0)));
                uint _14453 = (((_14440.x * 1597334677u) ^ (_14440.y * 3812015801u)) ^ (_14440.z * 2798796415u)) * 1597334677u;
                float _14461 = float((_14453 ^ (_14453 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14468 = uint3(int3(_14202 + float3(0.0, 1.0, 0.0)));
                uint _14481 = (((_14468.x * 1597334677u) ^ (_14468.y * 3812015801u)) ^ (_14468.z * 2798796415u)) * 1597334677u;
                float _14489 = float((_14481 ^ (_14481 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14496 = uint3(int3(_14202 + float3(1.0, 1.0, 0.0)));
                uint _14509 = (((_14496.x * 1597334677u) ^ (_14496.y * 3812015801u)) ^ (_14496.z * 2798796415u)) * 1597334677u;
                float _14517 = float((_14509 ^ (_14509 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14524 = uint3(int3(_14202 + float3(0.0, 0.0, 1.0)));
                uint _14537 = (((_14524.x * 1597334677u) ^ (_14524.y * 3812015801u)) ^ (_14524.z * 2798796415u)) * 1597334677u;
                float _14545 = float((_14537 ^ (_14537 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14552 = uint3(int3(_14202 + float3(1.0, 0.0, 1.0)));
                uint _14565 = (((_14552.x * 1597334677u) ^ (_14552.y * 3812015801u)) ^ (_14552.z * 2798796415u)) * 1597334677u;
                float _14573 = float((_14565 ^ (_14565 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14580 = uint3(int3(_14202 + float3(0.0, 1.0, 1.0)));
                uint _14593 = (((_14580.x * 1597334677u) ^ (_14580.y * 3812015801u)) ^ (_14580.z * 2798796415u)) * 1597334677u;
                float _14601 = float((_14593 ^ (_14593 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14608 = uint3(int3(_14202 + float3(1.0)));
                uint _14621 = (((_14608.x * 1597334677u) ^ (_14608.y * 3812015801u)) ^ (_14608.z * 2798796415u)) * 1597334677u;
                float _14254 = _14433 - _14461;
                float _14258 = (_14254 - _14489) + _14517;
                float _14265 = ((_14433 - _14489) - _14545) + _14601;
                float _14272 = (_14254 - _14545) + _14573;
                float _14288 = (((((((_14432 * (-1.525902189314365386962890625e-05)) + _14461) + _14489) - _14517) + _14545) - _14573) - _14601) + (float((_14621 ^ (_14621 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _14292 = _14213.x;
                float _14297 = _14213.y;
                float _14302 = _14213.z;
                float3 _13665 = ((float4(_13879, ((_13745 * 6.0) * (float3(1.0) - _13745)) * float3(((_13785 + (_13798 * _13837)) + _13864) + ((_13828 * _13837) * _13842), ((_13788 + (_13805 * _13842)) + _13848) + ((_13828 * _13842) * _13832), ((_13791 + (_13812 * _13832)) + _13856) + _13875)).yzw * (((4.0 * _13636) * _13636) * _13636)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_22237, ((_14205 * 6.0) * (float3(1.0) - _14205)) * float3((((_14461 - _14433) + (_14258 * _14297)) + (_14272 * _14302)) + ((_14288 * _14297) * _14302), (((_14489 - _14433) + (_14265 * _14302)) + (_14258 * _14292)) + ((_14288 * _14302) * _14292), (((_14545 - _14433) + (_14272 * _14292)) + (_14265 * _14297)) + ((_14288 * _14292) * _14297))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _13620 * 2.900000095367431640625)))) * ((0.25 * _2642._m3.x) * _13623);
                float3 _13673 = dfdx(in.m_2406);
                float3 _13675 = dfdy(in.m_2406);
                float3 _13678 = cross(_13675, _20924);
                float _13684 = dot(_13673, _13678);
                float _13686 = abs(_13684);
                if (_13686 < 9.9999996826552253889678874634872e-21)
                {
                    _20971 = _20924;
                    break;
                }
                _20971 = fast::normalize((_20924 * _13686) - (((_13678 * dot(_13665, _13611)) + (cross(_20924, _13673) * dot(_13665, _13613))) * sign(_13684)));
                break;
            } while(false);
            float _13209 = fast::max(dot(_20971, _5159), 9.9999997473787516355514526367188e-05);
            float3 _13217 = mix(float3(0.0280000008642673492431640625), _20911, float3(_20970));
            float3 _13223 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _2642._m0.w, float3(0.0), float3(1.0));
            bool _13226 = _2642._m0.w > 0.0;
            bool _13232;
            if (_13226)
            {
                _13232 = _2642._m1.x > 0.0;
            }
            else
            {
                _13232 = _13226;
            }
            bool _13239 = _13232 && (isunordered(_2642._m1.w, 0.5) || _2642._m1.w <= 0.5);
            float _20972;
            if (_13232)
            {
                _20972 = _2642._m1.y;
            }
            else
            {
                _20972 = 0.0;
            }
            bool _13249 = _20972 > 0.0;
            float _20973;
            if (_13239 || _13249)
            {
                _20973 = fast::clamp(length(fwidth(_5170)) / fast::max(length(fwidth(in.m_2406)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _20973 = 0.0;
            }
            float _13263 = fast::max(_20973, 2.0);
            spvUnsafeArray<float3, 2> _2896;
            spvUnsafeArray<float3, 2> _2903;
            spvUnsafeArray<float3, 2> _2909;
            spvUnsafeArray<float3, 2> _2916;
            if (_13239)
            {
                float3 _14642 = (_2642._m0.xyz * (_2642._m1.x * 0.5)) * _20973;
                for (int _20974 = 0; _20974 < 2; )
                {
                    float3 _14652 = _14642 * ((_20974 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _14655 = _14652 * 1.35562622547149658203125;
                    _2896[_20974] = cos(_14655);
                    _2903[_20974] = sin(_14655);
                    float3 _14665 = _14652 * 2.8569700717926025390625;
                    _2909[_20974] = cos(_14665);
                    _2916[_20974] = sin(_14665);
                    _20974++;
                    continue;
                }
            }
            float3 _20980;
            if (_13239)
            {
                _20980 = fast::normalize(mix(_20971, _5170, float3(_13223.x)));
            }
            else
            {
                _20980 = _20971;
            }
            float3 _20982;
            if (_13239)
            {
                _20982 = fast::normalize(mix(_20971, _5170, float3(_13223.y * 0.60000002384185791015625)));
            }
            else
            {
                _20982 = _20971;
            }
            float3 _20984;
            if (_13239)
            {
                _20984 = fast::normalize(mix(_20971, _5170, float3(_13223.z * 0.4000000059604644775390625)));
            }
            else
            {
                _20984 = _20971;
            }
            float _13316 = dot(_20982, _5152);
            float3 _13320 = float3(dot(_20980, _5152), _13316, dot(_20984, _5152));
            float3 _20987;
            if (_13239)
            {
                float3 _14687 = fast::clamp(_13320, float3(-1.0), float3(1.0));
                float3 _14694 = sqrt(fast::max(float3(1.0) - (_14687 * _14687), float3(0.0)));
                float3 _20986;
                _20986 = float3(0.0);
                for (int _20985 = 0; _20985 < 2; )
                {
                    _20986 += ((((fast::max(_14687, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_14687 * _2896[_20985]) - (_14694 * _2903[_20985]), float3(0.0)) + fast::max((_14687 * _2896[_20985]) + (_14694 * _2903[_20985]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_14687 * _2909[_20985]) - (_14694 * _2916[_20985]), float3(0.0)) + fast::max((_14687 * _2909[_20985]) + (_14694 * _2916[_20985]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_20985 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _20985++;
                    continue;
                }
                _20987 = mix(fast::max(_13320, float3(0.0)), _20986, _13223);
            }
            else
            {
                _20987 = float3(fast::max(_13316, 0.0));
            }
            float3 _13337 = (_20987 * _5201) * _20958;
            float3 _20994;
            do
            {
                float _14808 = fast::clamp(dot(_20971, _5152), 0.0, 1.0);
                if (_14808 <= 0.0)
                {
                    _20994 = float3(0.0);
                    break;
                }
                float _14816 = fast::clamp(dot(_20971, _5164), 0.0, 1.0);
                float _14827 = fast::clamp(_20969 * _2642._m2.x, 0.04500000178813934326171875, 1.0);
                float _14830 = _14827 * _14827;
                float _14890 = _14830 * _14830;
                float _14893 = _14816 * _14816;
                float _14897 = (_14893 * (_14890 - 1.0)) + 1.0;
                float _14915 = _13209 * _13209;
                float _14917 = 1.0 - _14890;
                float _14926 = _14808 * _14808;
                float _14838 = (_14890 / ((3.1415927410125732421875 * _14897) * _14897)) * (0.5 / fast::max((_14808 * sqrt((_14915 * _14917) + _14890)) + (_13209 * sqrt((_14926 * _14917) + _14890)), 9.9999997473787516355514526367188e-06));
                float _20993;
                if (_2642._m2.w > 0.5)
                {
                    float _14847 = fast::clamp(_20969 * _2642._m2.y, 0.04500000178813934326171875, 1.0);
                    float _14850 = _14847 * _14847;
                    float _14945 = _14850 * _14850;
                    float _14952 = (_14893 * (_14945 - 1.0)) + 1.0;
                    float _14972 = 1.0 - _14945;
                    _20993 = mix(_14838, (_14945 / ((3.1415927410125732421875 * _14952) * _14952)) * (0.5 / fast::max((_14808 * sqrt((_14915 * _14972) + _14945)) + (_13209 * sqrt((_14926 * _14972) + _14945)), 9.9999997473787516355514526367188e-06)), _2642._m2.z);
                }
                else
                {
                    _20993 = _14838;
                }
                _20994 = (_13217 + ((float3(1.0) - _13217) * powr(1.0 - fast::clamp(dot(_5159, _5164), 0.0, 1.0), 5.0))) * ((_20993 * 3.1415927410125732421875) * _14808);
                break;
            } while(false);
            float3 _13350 = (_20994 * _5201) * _20958;
            bool _13361;
            if (_13249)
            {
                _13361 = dot(_5170, _5152) < 0.3499999940395355224609375;
            }
            else
            {
                _13361 = _13249;
            }
            bool _13367;
            if (_13361)
            {
                _13367 = _325._m4.w > 0.0;
            }
            else
            {
                _13367 = _13361;
            }
            float3 _21144;
            if (_13367)
            {
                float3 _21054;
                if (_5175)
                {
                    float3 _21053;
                    do
                    {
                        int _15021 = int(_325._m21.x);
                        if ((_325._m5.w < 0.5) || (_15021 == 0))
                        {
                            float _15129 = (1200.0 / _13263) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                            float _15136 = (-_15129) * _15129;
                            _21053 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_15136 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_15136 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_15136 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_15136 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_15136 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_15136 * 0.13495276868343353271484375));
                            break;
                        }
                        float _15040 = dot(_325._m20.xyz, in.m_2406) + _325._m20.w;
                        int _20999;
                        _20999 = 0;
                        for (;;)
                        {
                            bool _15046 = _20999 < (_15021 - 1);
                            bool _15054;
                            if (_15046)
                            {
                                _15054 = _15040 > _325._m16[_20999];
                            }
                            else
                            {
                                _15054 = _15046;
                            }
                            if (_15054)
                            {
                                _20999++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_15040 > _325._m16[_20999])
                        {
                            float _15174 = (1200.0 / _13263) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                            float _15181 = (-_15174) * _15174;
                            _21053 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_15181 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_15181 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_15181 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_15181 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_15181 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_15181 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _15224;
                        float3 _15078 = in.m_2406 - (_5170 * fast::max(_325._m18[_20999] * 2.0, 0.0040000001899898052215576171875));
                        float _21012;
                        do
                        {
                            _15224 = _325._m14[_20999];
                            float4 _15230 = _15224 * float4(_15078 + (_5152 * 0.0199999995529651641845703125), 1.0);
                            float _15233 = _15230.x;
                            bool _15234 = _15233 < 0.0;
                            bool _15241;
                            if (!_15234)
                            {
                                _15241 = _15233 > 1.0;
                            }
                            else
                            {
                                _15241 = _15234;
                            }
                            bool _15248;
                            if (!_15241)
                            {
                                _15248 = _15230.y < 0.0;
                            }
                            else
                            {
                                _15248 = _15241;
                            }
                            bool _15255;
                            if (!_15248)
                            {
                                _15255 = _15230.y > 1.0;
                            }
                            else
                            {
                                _15255 = _15248;
                            }
                            if (_15255)
                            {
                                _21012 = 1.0;
                                break;
                            }
                            float2 _15268 = float2(float(_20999 & 1), float(_20999 >> 1)) * _325._m23.xy;
                            float _15275 = fast::min(_15230.z, 1.0) - _325._m19[_20999];
                            float2 _15294 = _325._m22.xy * 0.5;
                            float2 _15299 = _15268 + (_15230.xy * _325._m23.xy);
                            float4 _15312 = float4(_15268 + _15294, (_15268 + _325._m23.xy) - _15294);
                            float _21011;
                            do
                            {
                                int _15338 = int(_325._m22.z);
                                if (_15338 <= 0)
                                {
                                    _21011 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_15299, _15312.xy, _15312.zw), _15275).xy, _15275);
                                    break;
                                }
                                float2 _15361 = (_15299 / _325._m22.xy) + float2(0.5);
                                float2 _15362 = floor(_15361);
                                float2 _15367 = _15361 - _15362;
                                float2 _15370 = _15362 - float2(0.5);
                                bool _15374 = _15338 == 1;
                                spvUnsafeArray<float2, 3> _15322;
                                spvUnsafeArray<float2, 3> _15323;
                                if (_15374)
                                {
                                    float2 _15377 = _15367 * 2.0;
                                    _15322[0] = float2(3.0) - _15377;
                                    _15322[1] = float2(1.0) + _15377;
                                    _15323[0] = ((float2(2.0) - _15367) / _15322[0]) - float2(1.0);
                                    _15323[1] = (_15367 / _15322[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _15404 = _15367 * 3.0;
                                    _15322[0] = float2(4.0) - _15404;
                                    _15322[1] = float2(7.0);
                                    _15322[2] = float2(1.0) + _15404;
                                    _15323[0] = ((float2(3.0) - (_15367 * 2.0)) / _15322[0]) - float2(2.0);
                                    _15323[1] = (float2(3.0) + _15367) / _15322[1];
                                    _15323[2] = (_15367 / _15322[2]) + float2(2.0);
                                }
                                int _22261 = _15374 ? 2 : 3;
                                int _21001;
                                float _21004;
                                _21004 = 0.0;
                                _21001 = 0;
                                float _21010;
                                for (; _21001 < _22261; _21004 = _21010, _21001++)
                                {
                                    _21010 = _21004;
                                    for (int _21007 = 0; _21007 < _22261; )
                                    {
                                        _21010 += ((_15322[_21007].x * _15322[_21001].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_15370 + float2(_15323[_21007].x, _15323[_21001].y)), _15312.xy, _15312.zw), _15275).xy, _15275));
                                        _21007++;
                                        continue;
                                    }
                                }
                                _21011 = _21004 * (_15374 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _21012 = _21011;
                            break;
                        } while(false);
                        if (_21012 <= 0.0)
                        {
                            _21053 = float3(0.0);
                            break;
                        }
                        float3 _21014;
                        float3 _21015;
                        _21015 = float3(1.0);
                        _21014 = float3(0.0);
                        float3 _15112;
                        float3 _15542;
                        spvUnsafeArray<float2, 3> _15654;
                        spvUnsafeArray<float2, 3> _15655;
                        for (int _21013 = 0; _21013 < 4; _21015 = _15542, _21014 = _15112, _21013++)
                        {
                            float _15506 = (_2749[_21013] * 1000.0) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                            float _15513 = (-_15506) * _15506;
                            _15542 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_15513 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_15513 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_15513 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_15513 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_15513 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_15513 * 0.13495276868343353271484375));
                            float _21036;
                            do
                            {
                                float4 _15562 = _15224 * float4(_15078 + (_5152 * _2749[_21013]), 1.0);
                                float _15565 = _15562.x;
                                bool _15566 = _15565 < 0.0;
                                bool _15573;
                                if (!_15566)
                                {
                                    _15573 = _15565 > 1.0;
                                }
                                else
                                {
                                    _15573 = _15566;
                                }
                                bool _15580;
                                if (!_15573)
                                {
                                    _15580 = _15562.y < 0.0;
                                }
                                else
                                {
                                    _15580 = _15573;
                                }
                                bool _15587;
                                if (!_15580)
                                {
                                    _15587 = _15562.y > 1.0;
                                }
                                else
                                {
                                    _15587 = _15580;
                                }
                                if (_15587)
                                {
                                    _21036 = 1.0;
                                    break;
                                }
                                float2 _15600 = float2(float(_20999 & 1), float(_20999 >> 1)) * _325._m23.xy;
                                float _15607 = fast::min(_15562.z, 1.0) - _325._m19[_20999];
                                float2 _15626 = _325._m22.xy * 0.5;
                                float2 _15631 = _15600 + (_15562.xy * _325._m23.xy);
                                float4 _15644 = float4(_15600 + _15626, (_15600 + _325._m23.xy) - _15626);
                                float _21035;
                                do
                                {
                                    int _15670 = int(_325._m22.z);
                                    if (_15670 <= 0)
                                    {
                                        _21035 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_15631, _15644.xy, _15644.zw), _15607).xy, _15607);
                                        break;
                                    }
                                    float2 _15693 = (_15631 / _325._m22.xy) + float2(0.5);
                                    float2 _15694 = floor(_15693);
                                    float2 _15699 = _15693 - _15694;
                                    float2 _15702 = _15694 - float2(0.5);
                                    bool _15706 = _15670 == 1;
                                    if (_15706)
                                    {
                                        float2 _15709 = _15699 * 2.0;
                                        _15654[0] = float2(3.0) - _15709;
                                        _15654[1] = float2(1.0) + _15709;
                                        _15655[0] = ((float2(2.0) - _15699) / _15654[0]) - float2(1.0);
                                        _15655[1] = (_15699 / _15654[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _15736 = _15699 * 3.0;
                                        _15654[0] = float2(4.0) - _15736;
                                        _15654[1] = float2(7.0);
                                        _15654[2] = float2(1.0) + _15736;
                                        _15655[0] = ((float2(3.0) - (_15699 * 2.0)) / _15654[0]) - float2(2.0);
                                        _15655[1] = (float2(3.0) + _15699) / _15654[1];
                                        _15655[2] = (_15699 / _15654[2]) + float2(2.0);
                                    }
                                    int _22263 = _15706 ? 2 : 3;
                                    int _21025;
                                    float _21028;
                                    _21028 = 0.0;
                                    _21025 = 0;
                                    float _21034;
                                    for (; _21025 < _22263; _21028 = _21034, _21025++)
                                    {
                                        _21034 = _21028;
                                        for (int _21031 = 0; _21031 < _22263; )
                                        {
                                            _21034 += ((_15654[_21031].x * _15654[_21025].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_15702 + float2(_15655[_21031].x, _15655[_21025].y)), _15644.xy, _15644.zw), _15607).xy, _15607));
                                            _21031++;
                                            continue;
                                        }
                                    }
                                    _21035 = _21028 * (_15706 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _21036 = _21035;
                                break;
                            } while(false);
                            _15112 = _21014 + ((_21015 - _15542) * _21036);
                        }
                        _21053 = _21014;
                        break;
                    } while(false);
                    _21054 = _21053;
                }
                else
                {
                    float _15838 = (1200.0 / _13263) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                    float _15845 = (-_15838) * _15838;
                    _21054 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_15845 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_15845 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_15845 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_15845 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_15845 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_15845 * 0.13495276868343353271484375));
                }
                _21144 = _13337 + ((_21054 * _5201) * ((fast::clamp(0.300000011920928955078125 - dot(_5170, _5152), 0.0, 1.0) * _20972) * 2.0));
            }
            else
            {
                _21144 = _13337;
            }
            float3 _21143;
            float3 _21155;
            if (_325._m13.w > 0.5)
            {
                float2 _15902 = fast::clamp(floor(gl_FragCoord.xy * _325._m12.xy), float2(0.0), _325._m13.xy - float2(1.0));
                uint _15930 = uint((((fast::clamp(floor((log2(fast::max(dot(_325._m11.xyz, in.m_2406) + _325._m11.w, 9.9999999747524270787835121154785e-07)) * _325._m12.z) + _325._m12.w), 0.0, _325._m13.z - 1.0) * _325._m13.y) + _15902.y) * _325._m13.x) + _15902.x);
                uint _15932 = _15930 >> uint(2);
                uint _15934 = _15930 & 3u;
                uint _15938 = _2536._m0[_15932][_15934] & 65535u;
                uint _15940 = _2536._m0[_15932][_15934] >> uint(16);
                float3 _21145;
                float3 _21180;
                _21180 = _13350;
                _21145 = _21144;
                float3 _13471;
                spvUnsafeArray<float2, 3> _16348;
                spvUnsafeArray<float2, 3> _16349;
                spvUnsafeArray<float2, 3> _16561;
                spvUnsafeArray<float2, 3> _16562;
                spvUnsafeArray<float2, 3> _17509;
                spvUnsafeArray<float2, 3> _17510;
                spvUnsafeArray<float2, 3> _17722;
                spvUnsafeArray<float2, 3> _17723;
                spvUnsafeArray<float2, 3> _18266;
                spvUnsafeArray<float2, 3> _18267;
                spvUnsafeArray<float2, 3> _18479;
                spvUnsafeArray<float2, 3> _18480;
                float3 _22077;
                for (uint _21080 = _15938; _21080 < (_15938 + _15940); _21180 = _13471, _21145 = _22077, _21080++)
                {
                    uint _15946 = _21080 / 3u;
                    uint _15959 = (_2557._m0[_15946 >> uint(2)][_15946 & 3u] >> ((_21080 - (_15946 * 3u)) * 10u)) & 1023u;
                    float3 _15976 = _2399._m0[_15959].xyz - in.m_2406;
                    float _15979 = dot(_15976, _15976);
                    float _15983 = _15979 * _2399._m0[_15959].w;
                    float _15988 = fast::clamp(1.0 - (_15983 * _15983), 0.0, 1.0);
                    float3 _15993 = _15976 * rsqrt(fast::max(_15979, 9.9999999392252902907785028219223e-09));
                    float _16011 = fast::clamp((dot(-_15993, _2441._m0[_15959].xyz) * _2433._m0[_15959].w) + _2441._m0[_15959].w, 0.0, 1.0);
                    float3 _16024 = _2433._m0[_15959].xyz * ((((_15988 * _15988) * _16011) * _16011) / fast::max(_15979, 9.9999997473787516355514526367188e-05));
                    float _21208;
                    if (_5175)
                    {
                        float _21207;
                        do
                        {
                            uint _16060 = uint(_325._m21.z);
                            if (_15959 < _16060)
                            {
                                float _16082 = _325._m26[_15959].z * fast::max((_325._m15[_15959] * float4(in.m_2406, 1.0)).w, 0.0);
                                float4 _16106 = _325._m15[_15959] * float4((in.m_2406 + (_5170 * (_16082 * _325._m25.x))) + (_15993 * (_16082 * _325._m25.y)), 1.0);
                                float _16108 = _16106.w;
                                if (_16108 <= 0.0)
                                {
                                    _21207 = 1.0;
                                    break;
                                }
                                float3 _16117 = _16106.xyz / float3(_16108);
                                float _16119 = _16117.x;
                                bool _16120 = _16119 < 0.0;
                                bool _16127;
                                if (!_16120)
                                {
                                    _16127 = _16119 > 1.0;
                                }
                                else
                                {
                                    _16127 = _16120;
                                }
                                bool _16134;
                                if (!_16127)
                                {
                                    _16134 = _16117.y < 0.0;
                                }
                                else
                                {
                                    _16134 = _16127;
                                }
                                bool _16141;
                                if (!_16134)
                                {
                                    _16141 = _16117.y > 1.0;
                                }
                                else
                                {
                                    _16141 = _16134;
                                }
                                bool _16148;
                                if (!_16141)
                                {
                                    _16148 = _16117.z > 1.0;
                                }
                                else
                                {
                                    _16148 = _16141;
                                }
                                if (_16148)
                                {
                                    _21207 = 1.0;
                                    break;
                                }
                                float _16154 = _16117.z;
                                float2 _16320 = _325._m22.xy * 0.5;
                                float2 _16325 = _325._m26[_15959].xy + (_16117.xy * _325._m23.zw);
                                float4 _16338 = float4(_325._m26[_15959].xy + _16320, (_325._m26[_15959].xy + _325._m23.zw) - _16320);
                                float _21206;
                                do
                                {
                                    int _16364 = int(_325._m22.z);
                                    if (_16364 <= 0)
                                    {
                                        float2 _16374 = fast::clamp(_16325, _16338.xy, _16338.zw);
                                        _21206 = spvDepthCast(_345).sample_compare(_345Smplr, float3(_16374, _16154).xy, _16154);
                                        break;
                                    }
                                    float2 _16387 = (_16325 / _325._m22.xy) + float2(0.5);
                                    float2 _16388 = floor(_16387);
                                    float2 _16393 = _16387 - _16388;
                                    float2 _16396 = _16388 - float2(0.5);
                                    bool _16400 = _16364 == 1;
                                    if (_16400)
                                    {
                                        float2 _16403 = _16393 * 2.0;
                                        _16348[0] = float2(3.0) - _16403;
                                        _16348[1] = float2(1.0) + _16403;
                                        _16349[0] = ((float2(2.0) - _16393) / _16348[0]) - float2(1.0);
                                        _16349[1] = (_16393 / _16348[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _16430 = _16393 * 3.0;
                                        _16348[0] = float2(4.0) - _16430;
                                        _16348[1] = float2(7.0);
                                        _16348[2] = float2(1.0) + _16430;
                                        _16349[0] = ((float2(3.0) - (_16393 * 2.0)) / _16348[0]) - float2(2.0);
                                        _16349[1] = (float2(3.0) + _16393) / _16348[1];
                                        _16349[2] = (_16393 / _16348[2]) + float2(2.0);
                                    }
                                    int _22265 = _16400 ? 2 : 3;
                                    int _21196;
                                    float _21199;
                                    _21199 = 0.0;
                                    _21196 = 0;
                                    float _21205;
                                    for (; _21196 < _22265; _21199 = _21205, _21196++)
                                    {
                                        _21205 = _21199;
                                        for (int _21202 = 0; _21202 < _22265; )
                                        {
                                            _21205 += ((_16348[_21202].x * _16348[_21196].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_16396 + float2(_16349[_21202].x, _16349[_21196].y)), _16338.xy, _16338.zw), _16154).xy, _16154));
                                            _21202++;
                                            continue;
                                        }
                                    }
                                    _21206 = _21199 * (_16400 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _21207 = _21206;
                                break;
                            }
                            uint _16164 = _15959 - _16060;
                            if (_16164 >= uint(_325._m21.w))
                            {
                                _21207 = 1.0;
                                break;
                            }
                            float _16185 = _325._m27[_16164].w * length(in.m_2406 - _325._m27[_16164].xyz);
                            float3 _16203 = ((in.m_2406 + (_5170 * (_16185 * _325._m25.x))) + (_15993 * (_16185 * _325._m25.y))) - _325._m27[_16164].xyz;
                            float3 _16205 = abs(_16203);
                            float _16207 = _16205.x;
                            float _16209 = _16205.y;
                            bool _16210 = _16207 >= _16209;
                            bool _16218;
                            if (_16210)
                            {
                                _16218 = _16207 >= _16205.z;
                            }
                            else
                            {
                                _16218 = _16210;
                            }
                            float _21181;
                            int _21183;
                            if (_16218)
                            {
                                _21183 = (_16203.x > 0.0) ? 0 : 1;
                                _21181 = _16207;
                            }
                            else
                            {
                                float _16230 = _16205.z;
                                bool _16231 = _16209 >= _16230;
                                int _21184;
                                if (_16231)
                                {
                                    _21184 = (_16203.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _21184 = (_16203.z > 0.0) ? 4 : 5;
                                }
                                _21183 = _21184;
                                _21181 = _16231 ? _16209 : _16230;
                            }
                            if (_21181 <= 0.0)
                            {
                                _21207 = 1.0;
                                break;
                            }
                            float2 _16268 = float2(dot(_16203, _1003[_21183]), dot(_16203, _1012[_21183])) / float2(_21181 * _325._m24.z);
                            float _16275 = _325._m28[_16164].z + (_325._m28[_16164].w / _21181);
                            if (_16275 > 1.0)
                            {
                                _21207 = 1.0;
                                break;
                            }
                            float2 _16293 = _325._m28[_16164].xy + (float2(float(spvSMod(_21183, 3)), float(_21183 / 3)) * _325._m24.xy);
                            float2 _16533 = _325._m22.xy * 0.5;
                            float2 _16538 = _16293 + (float2(0.5 + (0.5 * _16268.x), 0.5 - (0.5 * _16268.y)) * _325._m24.xy);
                            float4 _16551 = float4(_16293 + _16533, (_16293 + _325._m24.xy) - _16533);
                            float _21195;
                            do
                            {
                                int _16577 = int(_325._m22.z);
                                if (_16577 <= 0)
                                {
                                    _21195 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_16538, _16551.xy, _16551.zw), _16275).xy, _16275);
                                    break;
                                }
                                float2 _16600 = (_16538 / _325._m22.xy) + float2(0.5);
                                float2 _16601 = floor(_16600);
                                float2 _16606 = _16600 - _16601;
                                float2 _16609 = _16601 - float2(0.5);
                                bool _16613 = _16577 == 1;
                                if (_16613)
                                {
                                    float2 _16616 = _16606 * 2.0;
                                    _16561[0] = float2(3.0) - _16616;
                                    _16561[1] = float2(1.0) + _16616;
                                    _16562[0] = ((float2(2.0) - _16606) / _16561[0]) - float2(1.0);
                                    _16562[1] = (_16606 / _16561[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _16643 = _16606 * 3.0;
                                    _16561[0] = float2(4.0) - _16643;
                                    _16561[1] = float2(7.0);
                                    _16561[2] = float2(1.0) + _16643;
                                    _16562[0] = ((float2(3.0) - (_16606 * 2.0)) / _16561[0]) - float2(2.0);
                                    _16562[1] = (float2(3.0) + _16606) / _16561[1];
                                    _16562[2] = (_16606 / _16561[2]) + float2(2.0);
                                }
                                int _22268 = _16613 ? 2 : 3;
                                int _21185;
                                float _21188;
                                _21188 = 0.0;
                                _21185 = 0;
                                float _21194;
                                for (; _21185 < _22268; _21188 = _21194, _21185++)
                                {
                                    _21194 = _21188;
                                    for (int _21191 = 0; _21191 < _22268; )
                                    {
                                        _21194 += ((_16561[_21191].x * _16561[_21185].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_16609 + float2(_16562[_21191].x, _16562[_21185].y)), _16551.xy, _16551.zw), _16275).xy, _16275));
                                        _21191++;
                                        continue;
                                    }
                                }
                                _21195 = _21188 * (_16613 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _21207 = _21195;
                            break;
                        } while(false);
                        _21208 = _21207;
                    }
                    else
                    {
                        _21208 = 1.0;
                    }
                    float _13435 = dot(_20982, _15993);
                    float3 _13439 = float3(dot(_20980, _15993), _13435, dot(_20984, _15993));
                    float3 _21211;
                    if (_13239)
                    {
                        float3 _16747 = fast::clamp(_13439, float3(-1.0), float3(1.0));
                        float3 _16754 = sqrt(fast::max(float3(1.0) - (_16747 * _16747), float3(0.0)));
                        float3 _21210;
                        _21210 = float3(0.0);
                        for (int _21209 = 0; _21209 < 2; )
                        {
                            _21210 += ((((fast::max(_16747, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_16747 * _2896[_21209]) - (_16754 * _2903[_21209]), float3(0.0)) + fast::max((_16747 * _2896[_21209]) + (_16754 * _2903[_21209]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_16747 * _2909[_21209]) - (_16754 * _2916[_21209]), float3(0.0)) + fast::max((_16747 * _2909[_21209]) + (_16754 * _2916[_21209]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_21209 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _21209++;
                            continue;
                        }
                        _21211 = mix(fast::max(_13439, float3(0.0)), _21210, _13223);
                    }
                    else
                    {
                        _21211 = float3(fast::max(_13435, 0.0));
                    }
                    float3 _13458 = _21145 + ((_21211 * _16024) * _21208);
                    float3 _21251;
                    do
                    {
                        float3 _16864 = fast::normalize(_15993 + _5159);
                        float _16868 = fast::clamp(dot(_20971, _15993), 0.0, 1.0);
                        if (_16868 <= 0.0)
                        {
                            _21251 = float3(0.0);
                            break;
                        }
                        float _16876 = fast::clamp(dot(_20971, _16864), 0.0, 1.0);
                        float _16887 = fast::clamp(_20969 * _2642._m2.x, 0.04500000178813934326171875, 1.0);
                        float _16890 = _16887 * _16887;
                        float _16950 = _16890 * _16890;
                        float _16953 = _16876 * _16876;
                        float _16957 = (_16953 * (_16950 - 1.0)) + 1.0;
                        float _16975 = _13209 * _13209;
                        float _16977 = 1.0 - _16950;
                        float _16986 = _16868 * _16868;
                        float _16898 = (_16950 / ((3.1415927410125732421875 * _16957) * _16957)) * (0.5 / fast::max((_16868 * sqrt((_16975 * _16977) + _16950)) + (_13209 * sqrt((_16986 * _16977) + _16950)), 9.9999997473787516355514526367188e-06));
                        float _21250;
                        if (_2642._m2.w > 0.5)
                        {
                            float _16907 = fast::clamp(_20969 * _2642._m2.y, 0.04500000178813934326171875, 1.0);
                            float _16910 = _16907 * _16907;
                            float _17005 = _16910 * _16910;
                            float _17012 = (_16953 * (_17005 - 1.0)) + 1.0;
                            float _17032 = 1.0 - _17005;
                            _21250 = mix(_16898, (_17005 / ((3.1415927410125732421875 * _17012) * _17012)) * (0.5 / fast::max((_16868 * sqrt((_16975 * _17032) + _17005)) + (_13209 * sqrt((_16986 * _17032) + _17005)), 9.9999997473787516355514526367188e-06)), _2642._m2.z);
                        }
                        else
                        {
                            _21250 = _16898;
                        }
                        _21251 = (_13217 + ((float3(1.0) - _13217) * powr(1.0 - fast::clamp(dot(_5159, _16864), 0.0, 1.0), 5.0))) * ((_21250 * 3.1415927410125732421875) * _16868);
                        break;
                    } while(false);
                    _13471 = _21180 + ((_21251 * _16024) * _21208);
                    bool _13480;
                    if (_13249)
                    {
                        _13480 = dot(_5170, _15993) < 0.3499999940395355224609375;
                    }
                    else
                    {
                        _13480 = _13249;
                    }
                    if (_13480)
                    {
                        float3 _21363;
                        if (_5175)
                        {
                            float3 _21362;
                            do
                            {
                                if (_15959 >= uint(_325._m21.z + _325._m21.w))
                                {
                                    float _17149 = (1200.0 / _13263) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                                    float _17156 = (-_17149) * _17149;
                                    _21362 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17156 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17156 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17156 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17156 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17156 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17156 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _17221;
                                bool _17224;
                                float3 _17094 = in.m_2406 - (_5170 * 0.0040000001899898052215576171875);
                                float3 _17098 = _17094 + (_15993 * 0.0199999995529651641845703125);
                                float _21299;
                                do
                                {
                                    _17221 = uint(_325._m21.z);
                                    _17224 = _15959 < _17221;
                                    if (_17224)
                                    {
                                        float _17243 = _325._m26[_15959].z * fast::max((_325._m15[_15959] * float4(_17098, 1.0)).w, 0.0);
                                        float4 _17267 = _325._m15[_15959] * float4((_17098 + (_5170 * (_17243 * _325._m25.x))) + (_15993 * (_17243 * _325._m25.y)), 1.0);
                                        float _17269 = _17267.w;
                                        if (_17269 <= 0.0)
                                        {
                                            _21299 = 1.0;
                                            break;
                                        }
                                        float3 _17278 = _17267.xyz / float3(_17269);
                                        float _17280 = _17278.x;
                                        bool _17281 = _17280 < 0.0;
                                        bool _17288;
                                        if (!_17281)
                                        {
                                            _17288 = _17280 > 1.0;
                                        }
                                        else
                                        {
                                            _17288 = _17281;
                                        }
                                        bool _17295;
                                        if (!_17288)
                                        {
                                            _17295 = _17278.y < 0.0;
                                        }
                                        else
                                        {
                                            _17295 = _17288;
                                        }
                                        bool _17302;
                                        if (!_17295)
                                        {
                                            _17302 = _17278.y > 1.0;
                                        }
                                        else
                                        {
                                            _17302 = _17295;
                                        }
                                        bool _17309;
                                        if (!_17302)
                                        {
                                            _17309 = _17278.z > 1.0;
                                        }
                                        else
                                        {
                                            _17309 = _17302;
                                        }
                                        if (_17309)
                                        {
                                            _21299 = 1.0;
                                            break;
                                        }
                                        float _17315 = _17278.z;
                                        float2 _17481 = _325._m22.xy * 0.5;
                                        float2 _17486 = _325._m26[_15959].xy + (_17278.xy * _325._m23.zw);
                                        float4 _17499 = float4(_325._m26[_15959].xy + _17481, (_325._m26[_15959].xy + _325._m23.zw) - _17481);
                                        float _21298;
                                        do
                                        {
                                            int _17525 = int(_325._m22.z);
                                            if (_17525 <= 0)
                                            {
                                                _21298 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_17486, _17499.xy, _17499.zw), _17315).xy, _17315);
                                                break;
                                            }
                                            float2 _17548 = (_17486 / _325._m22.xy) + float2(0.5);
                                            float2 _17549 = floor(_17548);
                                            float2 _17554 = _17548 - _17549;
                                            float2 _17557 = _17549 - float2(0.5);
                                            bool _17561 = _17525 == 1;
                                            if (_17561)
                                            {
                                                float2 _17564 = _17554 * 2.0;
                                                _17509[0] = float2(3.0) - _17564;
                                                _17509[1] = float2(1.0) + _17564;
                                                _17510[0] = ((float2(2.0) - _17554) / _17509[0]) - float2(1.0);
                                                _17510[1] = (_17554 / _17509[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _17591 = _17554 * 3.0;
                                                _17509[0] = float2(4.0) - _17591;
                                                _17509[1] = float2(7.0);
                                                _17509[2] = float2(1.0) + _17591;
                                                _17510[0] = ((float2(3.0) - (_17554 * 2.0)) / _17509[0]) - float2(2.0);
                                                _17510[1] = (float2(3.0) + _17554) / _17509[1];
                                                _17510[2] = (_17554 / _17509[2]) + float2(2.0);
                                            }
                                            int _22270 = _17561 ? 2 : 3;
                                            int _21288;
                                            float _21291;
                                            _21291 = 0.0;
                                            _21288 = 0;
                                            float _21297;
                                            for (; _21288 < _22270; _21291 = _21297, _21288++)
                                            {
                                                _21297 = _21291;
                                                for (int _21294 = 0; _21294 < _22270; )
                                                {
                                                    _21297 += ((_17509[_21294].x * _17509[_21288].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_17557 + float2(_17510[_21294].x, _17510[_21288].y)), _17499.xy, _17499.zw), _17315).xy, _17315));
                                                    _21294++;
                                                    continue;
                                                }
                                            }
                                            _21298 = _21291 * (_17561 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _21299 = _21298;
                                        break;
                                    }
                                    uint _17325 = _15959 - _17221;
                                    if (_17325 >= uint(_325._m21.w))
                                    {
                                        _21299 = 1.0;
                                        break;
                                    }
                                    float _17346 = _325._m27[_17325].w * length(_17098 - _325._m27[_17325].xyz);
                                    float3 _17364 = ((_17098 + (_5170 * (_17346 * _325._m25.x))) + (_15993 * (_17346 * _325._m25.y))) - _325._m27[_17325].xyz;
                                    float3 _17366 = abs(_17364);
                                    float _17368 = _17366.x;
                                    float _17370 = _17366.y;
                                    bool _17371 = _17368 >= _17370;
                                    bool _17379;
                                    if (_17371)
                                    {
                                        _17379 = _17368 >= _17366.z;
                                    }
                                    else
                                    {
                                        _17379 = _17371;
                                    }
                                    float _21273;
                                    int _21275;
                                    if (_17379)
                                    {
                                        _21275 = (_17364.x > 0.0) ? 0 : 1;
                                        _21273 = _17368;
                                    }
                                    else
                                    {
                                        float _17391 = _17366.z;
                                        bool _17392 = _17370 >= _17391;
                                        int _21276;
                                        if (_17392)
                                        {
                                            _21276 = (_17364.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _21276 = (_17364.z > 0.0) ? 4 : 5;
                                        }
                                        _21275 = _21276;
                                        _21273 = _17392 ? _17370 : _17391;
                                    }
                                    if (_21273 <= 0.0)
                                    {
                                        _21299 = 1.0;
                                        break;
                                    }
                                    float2 _17429 = float2(dot(_17364, _1003[_21275]), dot(_17364, _1012[_21275])) / float2(_21273 * _325._m24.z);
                                    float _17436 = _325._m28[_17325].z + (_325._m28[_17325].w / _21273);
                                    if (_17436 > 1.0)
                                    {
                                        _21299 = 1.0;
                                        break;
                                    }
                                    float2 _17454 = _325._m28[_17325].xy + (float2(float(spvSMod(_21275, 3)), float(_21275 / 3)) * _325._m24.xy);
                                    float2 _17694 = _325._m22.xy * 0.5;
                                    float2 _17699 = _17454 + (float2(0.5 + (0.5 * _17429.x), 0.5 - (0.5 * _17429.y)) * _325._m24.xy);
                                    float4 _17712 = float4(_17454 + _17694, (_17454 + _325._m24.xy) - _17694);
                                    float _21287;
                                    do
                                    {
                                        int _17738 = int(_325._m22.z);
                                        if (_17738 <= 0)
                                        {
                                            _21287 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_17699, _17712.xy, _17712.zw), _17436).xy, _17436);
                                            break;
                                        }
                                        float2 _17761 = (_17699 / _325._m22.xy) + float2(0.5);
                                        float2 _17762 = floor(_17761);
                                        float2 _17767 = _17761 - _17762;
                                        float2 _17770 = _17762 - float2(0.5);
                                        bool _17774 = _17738 == 1;
                                        if (_17774)
                                        {
                                            float2 _17777 = _17767 * 2.0;
                                            _17722[0] = float2(3.0) - _17777;
                                            _17722[1] = float2(1.0) + _17777;
                                            _17723[0] = ((float2(2.0) - _17767) / _17722[0]) - float2(1.0);
                                            _17723[1] = (_17767 / _17722[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _17804 = _17767 * 3.0;
                                            _17722[0] = float2(4.0) - _17804;
                                            _17722[1] = float2(7.0);
                                            _17722[2] = float2(1.0) + _17804;
                                            _17723[0] = ((float2(3.0) - (_17767 * 2.0)) / _17722[0]) - float2(2.0);
                                            _17723[1] = (float2(3.0) + _17767) / _17722[1];
                                            _17723[2] = (_17767 / _17722[2]) + float2(2.0);
                                        }
                                        int _22273 = _17774 ? 2 : 3;
                                        int _21277;
                                        float _21280;
                                        _21280 = 0.0;
                                        _21277 = 0;
                                        float _21286;
                                        for (; _21277 < _22273; _21280 = _21286, _21277++)
                                        {
                                            _21286 = _21280;
                                            for (int _21283 = 0; _21283 < _22273; )
                                            {
                                                _21286 += ((_17722[_21283].x * _17722[_21277].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_17770 + float2(_17723[_21283].x, _17723[_21277].y)), _17712.xy, _17712.zw), _17436).xy, _17436));
                                                _21283++;
                                                continue;
                                            }
                                        }
                                        _21287 = _21280 * (_17774 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _21299 = _21287;
                                    break;
                                } while(false);
                                if (_21299 <= 0.0)
                                {
                                    _21362 = float3(0.0);
                                    break;
                                }
                                float3 _21301;
                                float3 _21302;
                                _21302 = float3(1.0);
                                _21301 = float3(0.0);
                                float3 _17132;
                                float3 _17942;
                                for (int _21300 = 0; _21300 < 4; _21302 = _17942, _21301 = _17132, _21300++)
                                {
                                    float _17906 = (_2749[_21300] * 1000.0) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                                    float _17913 = (-_17906) * _17906;
                                    _17942 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17913 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17913 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17913 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17913 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17913 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17913 * 0.13495276868343353271484375));
                                    float3 _17125 = _17094 + (_15993 * _2749[_21300]);
                                    float _21329;
                                    do
                                    {
                                        if (_17224)
                                        {
                                            float _18000 = _325._m26[_15959].z * fast::max((_325._m15[_15959] * float4(_17125, 1.0)).w, 0.0);
                                            float4 _18024 = _325._m15[_15959] * float4((_17125 + (_5170 * (_18000 * _325._m25.x))) + (_15993 * (_18000 * _325._m25.y)), 1.0);
                                            float _18026 = _18024.w;
                                            if (_18026 <= 0.0)
                                            {
                                                _21329 = 1.0;
                                                break;
                                            }
                                            float3 _18035 = _18024.xyz / float3(_18026);
                                            float _18037 = _18035.x;
                                            bool _18038 = _18037 < 0.0;
                                            bool _18045;
                                            if (!_18038)
                                            {
                                                _18045 = _18037 > 1.0;
                                            }
                                            else
                                            {
                                                _18045 = _18038;
                                            }
                                            bool _18052;
                                            if (!_18045)
                                            {
                                                _18052 = _18035.y < 0.0;
                                            }
                                            else
                                            {
                                                _18052 = _18045;
                                            }
                                            bool _18059;
                                            if (!_18052)
                                            {
                                                _18059 = _18035.y > 1.0;
                                            }
                                            else
                                            {
                                                _18059 = _18052;
                                            }
                                            bool _18066;
                                            if (!_18059)
                                            {
                                                _18066 = _18035.z > 1.0;
                                            }
                                            else
                                            {
                                                _18066 = _18059;
                                            }
                                            if (_18066)
                                            {
                                                _21329 = 1.0;
                                                break;
                                            }
                                            float _18072 = _18035.z;
                                            float2 _18238 = _325._m22.xy * 0.5;
                                            float2 _18243 = _325._m26[_15959].xy + (_18035.xy * _325._m23.zw);
                                            float4 _18256 = float4(_325._m26[_15959].xy + _18238, (_325._m26[_15959].xy + _325._m23.zw) - _18238);
                                            float _21328;
                                            do
                                            {
                                                int _18282 = int(_325._m22.z);
                                                if (_18282 <= 0)
                                                {
                                                    _21328 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_18243, _18256.xy, _18256.zw), _18072).xy, _18072);
                                                    break;
                                                }
                                                float2 _18305 = (_18243 / _325._m22.xy) + float2(0.5);
                                                float2 _18306 = floor(_18305);
                                                float2 _18311 = _18305 - _18306;
                                                float2 _18314 = _18306 - float2(0.5);
                                                bool _18318 = _18282 == 1;
                                                if (_18318)
                                                {
                                                    float2 _18321 = _18311 * 2.0;
                                                    _18266[0] = float2(3.0) - _18321;
                                                    _18266[1] = float2(1.0) + _18321;
                                                    _18267[0] = ((float2(2.0) - _18311) / _18266[0]) - float2(1.0);
                                                    _18267[1] = (_18311 / _18266[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _18348 = _18311 * 3.0;
                                                    _18266[0] = float2(4.0) - _18348;
                                                    _18266[1] = float2(7.0);
                                                    _18266[2] = float2(1.0) + _18348;
                                                    _18267[0] = ((float2(3.0) - (_18311 * 2.0)) / _18266[0]) - float2(2.0);
                                                    _18267[1] = (float2(3.0) + _18311) / _18266[1];
                                                    _18267[2] = (_18311 / _18266[2]) + float2(2.0);
                                                }
                                                int _22275 = _18318 ? 2 : 3;
                                                int _21318;
                                                float _21321;
                                                _21321 = 0.0;
                                                _21318 = 0;
                                                float _21327;
                                                for (; _21318 < _22275; _21321 = _21327, _21318++)
                                                {
                                                    _21327 = _21321;
                                                    for (int _21324 = 0; _21324 < _22275; )
                                                    {
                                                        _21327 += ((_18266[_21324].x * _18266[_21318].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_18314 + float2(_18267[_21324].x, _18267[_21318].y)), _18256.xy, _18256.zw), _18072).xy, _18072));
                                                        _21324++;
                                                        continue;
                                                    }
                                                }
                                                _21328 = _21321 * (_18318 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _21329 = _21328;
                                            break;
                                        }
                                        uint _18082 = _15959 - _17221;
                                        if (_18082 >= uint(_325._m21.w))
                                        {
                                            _21329 = 1.0;
                                            break;
                                        }
                                        float _18103 = _325._m27[_18082].w * length(_17125 - _325._m27[_18082].xyz);
                                        float3 _18121 = ((_17125 + (_5170 * (_18103 * _325._m25.x))) + (_15993 * (_18103 * _325._m25.y))) - _325._m27[_18082].xyz;
                                        float3 _18123 = abs(_18121);
                                        float _18125 = _18123.x;
                                        float _18127 = _18123.y;
                                        bool _18128 = _18125 >= _18127;
                                        bool _18136;
                                        if (_18128)
                                        {
                                            _18136 = _18125 >= _18123.z;
                                        }
                                        else
                                        {
                                            _18136 = _18128;
                                        }
                                        float _21303;
                                        int _21305;
                                        if (_18136)
                                        {
                                            _21305 = (_18121.x > 0.0) ? 0 : 1;
                                            _21303 = _18125;
                                        }
                                        else
                                        {
                                            float _18148 = _18123.z;
                                            bool _18149 = _18127 >= _18148;
                                            int _21306;
                                            if (_18149)
                                            {
                                                _21306 = (_18121.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _21306 = (_18121.z > 0.0) ? 4 : 5;
                                            }
                                            _21305 = _21306;
                                            _21303 = _18149 ? _18127 : _18148;
                                        }
                                        if (_21303 <= 0.0)
                                        {
                                            _21329 = 1.0;
                                            break;
                                        }
                                        float2 _18186 = float2(dot(_18121, _1003[_21305]), dot(_18121, _1012[_21305])) / float2(_21303 * _325._m24.z);
                                        float _18193 = _325._m28[_18082].z + (_325._m28[_18082].w / _21303);
                                        if (_18193 > 1.0)
                                        {
                                            _21329 = 1.0;
                                            break;
                                        }
                                        float2 _18211 = _325._m28[_18082].xy + (float2(float(spvSMod(_21305, 3)), float(_21305 / 3)) * _325._m24.xy);
                                        float2 _18451 = _325._m22.xy * 0.5;
                                        float2 _18456 = _18211 + (float2(0.5 + (0.5 * _18186.x), 0.5 - (0.5 * _18186.y)) * _325._m24.xy);
                                        float4 _18469 = float4(_18211 + _18451, (_18211 + _325._m24.xy) - _18451);
                                        float _21317;
                                        do
                                        {
                                            int _18495 = int(_325._m22.z);
                                            if (_18495 <= 0)
                                            {
                                                _21317 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_18456, _18469.xy, _18469.zw), _18193).xy, _18193);
                                                break;
                                            }
                                            float2 _18518 = (_18456 / _325._m22.xy) + float2(0.5);
                                            float2 _18519 = floor(_18518);
                                            float2 _18524 = _18518 - _18519;
                                            float2 _18527 = _18519 - float2(0.5);
                                            bool _18531 = _18495 == 1;
                                            if (_18531)
                                            {
                                                float2 _18534 = _18524 * 2.0;
                                                _18479[0] = float2(3.0) - _18534;
                                                _18479[1] = float2(1.0) + _18534;
                                                _18480[0] = ((float2(2.0) - _18524) / _18479[0]) - float2(1.0);
                                                _18480[1] = (_18524 / _18479[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _18561 = _18524 * 3.0;
                                                _18479[0] = float2(4.0) - _18561;
                                                _18479[1] = float2(7.0);
                                                _18479[2] = float2(1.0) + _18561;
                                                _18480[0] = ((float2(3.0) - (_18524 * 2.0)) / _18479[0]) - float2(2.0);
                                                _18480[1] = (float2(3.0) + _18524) / _18479[1];
                                                _18480[2] = (_18524 / _18479[2]) + float2(2.0);
                                            }
                                            int _22278 = _18531 ? 2 : 3;
                                            int _21307;
                                            float _21310;
                                            _21310 = 0.0;
                                            _21307 = 0;
                                            float _21316;
                                            for (; _21307 < _22278; _21310 = _21316, _21307++)
                                            {
                                                _21316 = _21310;
                                                for (int _21313 = 0; _21313 < _22278; )
                                                {
                                                    _21316 += ((_18479[_21313].x * _18479[_21307].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_18527 + float2(_18480[_21313].x, _18480[_21307].y)), _18469.xy, _18469.zw), _18193).xy, _18193));
                                                    _21313++;
                                                    continue;
                                                }
                                            }
                                            _21317 = _21310 * (_18531 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _21329 = _21317;
                                        break;
                                    } while(false);
                                    _17132 = _21301 + ((_21302 - _17942) * _21329);
                                }
                                _21362 = _21301;
                                break;
                            } while(false);
                            _21363 = _21362;
                        }
                        else
                        {
                            float _18663 = (1200.0 / _13263) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                            float _18670 = (-_18663) * _18663;
                            _21363 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_18670 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_18670 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_18670 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_18670 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_18670 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_18670 * 0.13495276868343353271484375));
                        }
                        _22077 = _13458 + ((_21363 * _16024) * ((fast::clamp(0.300000011920928955078125 - dot(_5170, _15993), 0.0, 1.0) * _20972) * 2.0));
                    }
                    else
                    {
                        _22077 = _13458;
                    }
                }
                _21155 = _21180;
                _21143 = _21145;
            }
            else
            {
                _21155 = _13350;
                _21143 = _21144;
            }
            float _13526 = fast::clamp(_20969 * mix(_2642._m2.x, _2642._m2.y, _2642._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _13530 = reflect(-_5159, _20971);
            bool _18708 = _325._m29.x > 0.5;
            float3 _21125;
            float3 _21132;
            if (_18708)
            {
                float _18782 = (_325._m29.z * _20971.x) - (_325._m29.w * _20971.z);
                float _18795 = (_325._m29.w * _20971.x) + (_325._m29.z * _20971.z);
                float _18813 = 1.09254801273345947265625 * _18782;
                spvUnsafeArray<float, 9> _19355 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _20971.y, 0.48860299587249755859375 * _18795, 0.48860299587249755859375 * _18782, _18813 * _20971.y, (1.09254801273345947265625 * _20971.y) * _18795, 0.3153919875621795654296875 * (((3.0 * _18795) * _18795) - 1.0), _18813 * _18795, 0.546274006366729736328125 * ((_18782 * _18782) - (_20971.y * _20971.y)) });
                spvUnsafeArray<float, 9> _18727 = _19355;
                float3 _21110;
                _21110 = float3(0.0);
                for (int _21109 = 0; _21109 < 9; )
                {
                    _21110 += (_1360.read(uint2((int2(496, 256) + int2(_21109, 0))), 0).xyz * _18727[_21109]);
                    _21109++;
                    continue;
                }
                float _18908 = _13530.x;
                float _18913 = _13530.z;
                float2 _18945 = float2((precise::atan2((_325._m29.z * _18908) - (_325._m29.w * _18913), -((_325._m29.w * _18908) + (_325._m29.z * _18913))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_13530.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _18877 = _13526 * 5.0;
                int _18880 = min(int(_18877), 4);
                float2 _18966 = (_18945 * float2(_1422[_18880].zw)) - float2(0.5);
                float2 _18968 = floor(_18966);
                float2 _18971 = _18966 - _18968;
                int _18974 = int(_18968.x);
                int _18977 = int(_18968.y);
                int _21111;
                if (_18974 < 0)
                {
                    _21111 = _18974 + _1422[_18880].z;
                }
                else
                {
                    _21111 = _18974;
                }
                int _21112;
                if (_21111 >= _1422[_18880].z)
                {
                    _21112 = _21111 - _1422[_18880].z;
                }
                else
                {
                    _21112 = _21111;
                }
                int _18997 = _21112 + 1;
                int _22279 = (_18997 == _1422[_18880].z) ? 0 : _18997;
                int _19012 = min((_18977 + 1), (_1422[_18880].w - 1));
                int _19014 = max(_18977, 0);
                float3 _19067 = float3(_18971.x);
                int _18887 = _18880 + 1;
                float2 _19099 = (_18945 * float2(_1422[_18887].zw)) - float2(0.5);
                float2 _19101 = floor(_19099);
                float2 _19104 = _19099 - _19101;
                int _19107 = int(_19101.x);
                int _19110 = int(_19101.y);
                int _21118;
                if (_19107 < 0)
                {
                    _21118 = _19107 + _1422[_18887].z;
                }
                else
                {
                    _21118 = _19107;
                }
                int _21119;
                if (_21118 >= _1422[_18887].z)
                {
                    _21119 = _21118 - _1422[_18887].z;
                }
                else
                {
                    _21119 = _21118;
                }
                int _19130 = _21119 + 1;
                int _22280 = (_19130 == _1422[_18887].z) ? 0 : _19130;
                int _19145 = min((_19110 + 1), (_1422[_18887].w - 1));
                int _19147 = max(_19110, 0);
                float3 _19200 = float3(_19104.x);
                float3 _18902 = mix(mix(mix(_1360.read(uint2((_1422[_18880].xy + int2(_21112, _19014))), 0).xyz, _1360.read(uint2((_1422[_18880].xy + int2(_22279, _19014))), 0).xyz, _19067), mix(_1360.read(uint2((_1422[_18880].xy + int2(_21112, _19012))), 0).xyz, _1360.read(uint2((_1422[_18880].xy + int2(_22279, _19012))), 0).xyz, _19067), float3(_18971.y)), mix(mix(_1360.read(uint2((_1422[_18887].xy + int2(_21119, _19147))), 0).xyz, _1360.read(uint2((_1422[_18887].xy + int2(_22280, _19147))), 0).xyz, _19200), mix(_1360.read(uint2((_1422[_18887].xy + int2(_21119, _19145))), 0).xyz, _1360.read(uint2((_1422[_18887].xy + int2(_22280, _19145))), 0).xyz, _19200), float3(_19104.y)), float3(_18877 - float(_18880))) * _325._m29.y;
                _21132 = _18902;
                _21125 = fast::max(_21110, float3(0.0)) * _325._m29.y;
            }
            else
            {
                float3 _19228 = mix(_325._m9.xyz, _325._m8.xyz, float3((_20971.y * 0.5) + 0.5)) * _325._m8.w;
                _21132 = mix(mix(_325._m9.xyz, _325._m8.xyz, float3((_13530.y * 0.5) + 0.5)) * _325._m8.w, _19228, float3(_13526));
                _21125 = _19228;
            }
            float2 _21133;
            if (_18708)
            {
                _21133 = _1466.sample(_1468, (((float2(_13209, _13526) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _19289 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _13526) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _19291 = _19289.x;
                _21133 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_19291 * _19291, exp2((-9.27999973297119140625) * _13209)) * _19291) + _19289.y)) + _19289.zw;
            }
            float3 _13547 = (_13217 * _21133.x) + float3(_21133.y);
            float3 _13565 = _21155 + ((_13547 * _21132) * _20968);
            _21713 = _13565;
            _21571 = ((_20911 * (1.0 - _20970)) * ((_21143 * (float3(1.0) - _13217)) + (((float3(1.0) - _13547) * _21125) * _20968))) + _13565;
        }
        _21708 = _21713;
        _21568 = _21571;
    }
    float4 _5487 = _5482.sample(_1362, _4920);
    float _5505 = -length(_5158);
    float _21704;
    if (_325._m9.w != 0.0)
    {
        float _5529 = _325._m9.w * (in.m_2406 - _325._m6.xyz).y;
        float _21701;
        if (abs(_5529) < 9.9999997473787516355514526367188e-05)
        {
            _21701 = 1.0 - (0.5 * _5529);
        }
        else
        {
            _21701 = (1.0 - exp(fast::min(-_5529, 60.0))) / _5529;
        }
        _21704 = 1.0 - exp((_5505 * (_325._m7.w * exp(fast::min((-_325._m9.w) * (_325._m6.y - _325._m6.w), 30.0)))) * _21701);
    }
    else
    {
        _21704 = 1.0 - exp(_5505 * _325._m7.w);
    }
    float3 _5579 = mix(mix(_21568, _20911, float3(_1712._m1.y)) + ((_1712._m5.xyz * _5487.xyz) * (float3(1.0) + in.m_5172.yzw)), _325._m7.xyz, float3(_21704));
    float3 _21719;
    if (_325._m33.w > 0.5)
    {
        _21719 = _5579 / (float3(1.0) + _5579);
    }
    else
    {
        _21719 = _5579;
    }
    bool _5593 = _2642._m1.w > 0.5;
    bool _5599;
    if (_5593)
    {
        _5599 = _325._m33.w < 0.5;
    }
    else
    {
        _5599 = _5593;
    }
    float _21720;
    if (_5599)
    {
        _21720 = (-1.0) - fast::max(dot(_21708 * (1.0 - _21704), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _21720 = (in.m_4939.w * _1712._m0.w) * _20200.w;
    }
    out.m_5616 = float4(_21719, _21720);
    float2 _21910;
    do
    {
        if (in.m_5626.w <= 0.0)
        {
            _21910 = float2(0.0);
            break;
        }
        _21910 = ((in.m_5626.xy / float2(in.m_5626.w)) - (in.m_5625.xy / float2(in.m_5625.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5624 = _21910;
    return out;
}


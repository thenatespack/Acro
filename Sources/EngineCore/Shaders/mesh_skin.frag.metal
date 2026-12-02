// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: ec207c5ab37e6cd1
// glsl-fnv1a64: 89e3300a019dae6b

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

struct _365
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

struct _1554
{
    uint _m0[1];
};

struct _2250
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

struct _2934
{
    float4 _m0[1024];
};

struct _2968
{
    float4 _m0[1024];
};

struct _2976
{
    float4 _m0[1024];
};

struct _3070
{
    uint4 _m0[1024];
};

struct _3091
{
    uint4 _m0[1024];
};

struct _3185
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _23303 = {};
constant float2 _23341 = {};
constant float4 _23356 = {};
constant float _25916 = {};

constant spvUnsafeArray<float3, 4> _1041 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1358 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1367 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1962 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _3292 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_6280 [[color(0)]];
    float2 m_6288 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2943 [[user(locn0)]];
    float3 m_2321 [[user(locn1)]];
    float2 m_4885 [[user(locn2)]];
    float4 m_5481 [[user(locn3)]];
    float3 m_2355 [[user(locn4)]];
    float4 m_5800 [[user(locn5)]];
    float4 m_6289 [[user(locn6)]];
    float4 m_6290 [[user(locn7)]];
    float4 m_2326 [[user(locn8)]];
    float3 m_2462 [[user(locn11)]];
    float3 m_2464 [[user(locn12)]];
    float3 m_2466 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2250& _2252 [[buffer(2)]], constant _2934& _2936 [[buffer(3)]], constant _2968& _2970 [[buffer(4)]], constant _2976& _2978 [[buffer(5)]], constant _3070& _3072 [[buffer(6)]], constant _3091& _3093 [[buffer(7)]], constant _365& _367 [[buffer(15)]], constant _3185& _3187 [[buffer(16)]], const device _1554& _1556 [[buffer(22)]], texture2d<float> _387 [[texture(0)]], texture2d<float> _5472 [[texture(1)]], texture2d<float> _5879 [[texture(2)]], texture2d<float> _2719 [[texture(3)]], texture2d<float> _5563 [[texture(4)]], texture2d<float> _6146 [[texture(5)]], texture2d<float> _1900 [[texture(6)]], texture2d<float> _2006 [[texture(7)]], sampler _387Smplr [[sampler(0)]], sampler _1902 [[sampler(1)]], sampler _2008 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5462 = float2(dot(_2252._m2.xy, in.m_4885) + _2252._m2.z, dot(_2252._m3.xy, in.m_4885) + _2252._m3.z);
    bool _5466 = _2252._m7.x > 0.0;
    float4 _23272;
    float3 _23290;
    float3 _23310;
    float2 _23329;
    float4 _23348;
    float2 _23373;
    float4 _23393;
    float2 _23420;
    float4 _23442;
    if (_5466)
    {
        float3 _6442 = fast::normalize(transpose(float3x3(in.m_2462, in.m_2464, in.m_2466)) * fast::normalize(in.m_2321));
        float3 _6448 = fast::max(abs(_6442) - float3(0.5), float3(0.0));
        float3 _6451 = _6448 * _6448;
        float3 _6463 = _6451 / float3(fast::max((_6451.x + _6451.y) + _6451.z, 9.9999999392252902907785028219223e-09));
        float3 _6466 = in.m_2355 * _2252._m7.x;
        float3 _6468 = dfdx(in.m_2355);
        float3 _6470 = _6468 * _2252._m7.x;
        float3 _6472 = dfdy(in.m_2355);
        float3 _6474 = _6472 * _2252._m7.x;
        bool _6533 = (_2252._m7.y > 0.5) && (_2252._m7.y < 1.5);
        float2 _23260;
        if (_6533)
        {
            _23260 = _6466.yz;
        }
        else
        {
            _23260 = float2(_6466.z, -_6466.y);
        }
        float2 _6482 = _23260 + _2252._m7.zw;
        bool _6550 = _2252._m7.y > 1.5;
        float2 _23261;
        if (_6550)
        {
            _23261 = _6466.zx;
        }
        else
        {
            _23261 = _6466.xz;
        }
        float2 _6487 = _23261 + _2252._m7.zw;
        float2 _23262;
        if (_6533)
        {
            _23262 = _6466.yx;
        }
        else
        {
            _23262 = float2(_6466.x, -_6466.y);
        }
        float2 _6492 = _23262 + _2252._m7.zw;
        float2 _23263;
        if (_6533)
        {
            _23263 = _6470.yz;
        }
        else
        {
            _23263 = float2(_6470.z, -_6470.y);
        }
        float2 _23264;
        if (_6533)
        {
            _23264 = _6474.yz;
        }
        else
        {
            _23264 = float2(_6474.z, -_6474.y);
        }
        float4 _6503 = float4(_23263, _23264);
        float2 _23265;
        if (_6550)
        {
            _23265 = _6470.zx;
        }
        else
        {
            _23265 = _6470.xz;
        }
        float2 _23266;
        if (_6550)
        {
            _23266 = _6474.zx;
        }
        else
        {
            _23266 = _6474.xz;
        }
        float4 _6514 = float4(_23265, _23266);
        float2 _23267;
        if (_6533)
        {
            _23267 = _6470.yx;
        }
        else
        {
            _23267 = float2(_6470.x, -_6470.y);
        }
        float2 _23268;
        if (_6533)
        {
            _23268 = _6474.yx;
        }
        else
        {
            _23268 = float2(_6474.x, -_6474.y);
        }
        float4 _6525 = float4(_23267, _23268);
        float _6689 = _6463.x;
        float4 _23269;
        if (_6689 > 0.0)
        {
            _23269 = _5472.sample(_1902, _6482, gradient2d(_6503.xy, _6503.zw)) * _6689;
        }
        else
        {
            _23269 = float4(0.0);
        }
        float _6708 = _6463.y;
        float4 _23270;
        if (_6708 > 0.0)
        {
            _23270 = _23269 + (_5472.sample(_1902, _6487, gradient2d(_6514.xy, _6514.zw)) * _6708);
        }
        else
        {
            _23270 = _23269;
        }
        float _6727 = _6463.z;
        float4 _23271;
        if (_6727 > 0.0)
        {
            _23271 = _23270 + (_5472.sample(_1902, _6492, gradient2d(_6525.xy, _6525.zw)) * _6727);
        }
        else
        {
            _23271 = _23270;
        }
        _23442 = _6525;
        _23420 = _6492;
        _23393 = _6514;
        _23373 = _6487;
        _23348 = _6503;
        _23329 = _6482;
        _23310 = _6463;
        _23290 = _6442;
        _23272 = _23271;
    }
    else
    {
        _23442 = _23356;
        _23420 = _23341;
        _23393 = _23356;
        _23373 = _23341;
        _23348 = _23356;
        _23329 = _23341;
        _23310 = _23303;
        _23290 = _23303;
        _23272 = _5472.sample(_1902, _5462);
    }
    float3 _5490 = (in.m_5481.xyz * _2252._m0.xyz) * _23272.xyz;
    float3 _23275;
    if (_2252._m1.x > 0.5)
    {
        float2 _5511 = floor(in.m_2943.xz * float2(0.5));
        _23275 = _5490 * ((mod(abs(_5511.x + _5511.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _23275 = _5490;
    }
    float3 _23611;
    float _24191;
    float2 _24264;
    if (_2252._m3.w > 0.5)
    {
        float3 _6804;
        float2 _6811;
        float _23273;
        do
        {
            float3 _6775 = float4(_2252._m2.w, _2252._m3.w, 0.0, 0.0).xyy;
            float3 _6778 = floor(_6775 * float3(1.52587890625e-05));
            float3 _6783 = _6775 - (_6778 * 65536.0);
            float3 _6786 = floor(_6783 * float3(0.00390625));
            float3 _6794 = _6783 - (_6786 * 256.0);
            _6804 = (float3(_6794.x, _6786.x, _6778.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6811 = float2(_6794.y, _6786.y) * float2(0.0039215688593685626983642578125);
            float _6814 = _6778.y - 128.0;
            float _6820 = floor(_6814 * 0.03125) * 0.3333333432674407958984375;
            float3 _6826 = fast::normalize(in.m_2321);
            float _6830 = dot(_6826, in.m_2326.xyz);
            float _6842 = (_6830 / fast::max(length(in.m_2326.xyz - (_6826 * _6830)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6842) < (-2.0))
            {
                _23273 = 0.0;
                break;
            }
            float3 _6850 = in.m_2355 * (4.0 * exp2(mod(_6814, 32.0) * 0.3333333432674407958984375));
            float3 _6894 = floor(_6850);
            float3 _6897 = _6850 - _6894;
            float3 _6905 = (_6897 * _6897) * (float3(3.0) - (_6897 * 2.0));
            uint3 _6972 = uint3(int3(_6894));
            uint _6985 = (((_6972.x * 1597334677u) ^ (_6972.y * 3812015801u)) ^ (_6972.z * 2798796415u)) * 1597334677u;
            uint3 _7000 = uint3(int3(_6894 + float3(1.0, 0.0, 0.0)));
            uint _7013 = (((_7000.x * 1597334677u) ^ (_7000.y * 3812015801u)) ^ (_7000.z * 2798796415u)) * 1597334677u;
            float _6914 = _6905.x;
            uint3 _7028 = uint3(int3(_6894 + float3(0.0, 1.0, 0.0)));
            uint _7041 = (((_7028.x * 1597334677u) ^ (_7028.y * 3812015801u)) ^ (_7028.z * 2798796415u)) * 1597334677u;
            uint3 _7056 = uint3(int3(_6894 + float3(1.0, 1.0, 0.0)));
            uint _7069 = (((_7056.x * 1597334677u) ^ (_7056.y * 3812015801u)) ^ (_7056.z * 2798796415u)) * 1597334677u;
            float _6930 = _6905.y;
            uint3 _7084 = uint3(int3(_6894 + float3(0.0, 0.0, 1.0)));
            uint _7097 = (((_7084.x * 1597334677u) ^ (_7084.y * 3812015801u)) ^ (_7084.z * 2798796415u)) * 1597334677u;
            uint3 _7112 = uint3(int3(_6894 + float3(1.0, 0.0, 1.0)));
            uint _7125 = (((_7112.x * 1597334677u) ^ (_7112.y * 3812015801u)) ^ (_7112.z * 2798796415u)) * 1597334677u;
            uint3 _7140 = uint3(int3(_6894 + float3(0.0, 1.0, 1.0)));
            uint _7153 = (((_7140.x * 1597334677u) ^ (_7140.y * 3812015801u)) ^ (_7140.z * 2798796415u)) * 1597334677u;
            uint3 _7168 = uint3(int3(_6894 + float3(1.0)));
            uint _7181 = (((_7168.x * 1597334677u) ^ (_7168.y * 3812015801u)) ^ (_7168.z * 2798796415u)) * 1597334677u;
            float3 _6856 = (_6850 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7207 = floor(_6856);
            float3 _7210 = _6856 - _7207;
            float3 _7218 = (_7210 * _7210) * (float3(3.0) - (_7210 * 2.0));
            uint3 _7285 = uint3(int3(_7207));
            uint _7298 = (((_7285.x * 1597334677u) ^ (_7285.y * 3812015801u)) ^ (_7285.z * 2798796415u)) * 1597334677u;
            uint3 _7313 = uint3(int3(_7207 + float3(1.0, 0.0, 0.0)));
            uint _7326 = (((_7313.x * 1597334677u) ^ (_7313.y * 3812015801u)) ^ (_7313.z * 2798796415u)) * 1597334677u;
            float _7227 = _7218.x;
            uint3 _7341 = uint3(int3(_7207 + float3(0.0, 1.0, 0.0)));
            uint _7354 = (((_7341.x * 1597334677u) ^ (_7341.y * 3812015801u)) ^ (_7341.z * 2798796415u)) * 1597334677u;
            uint3 _7369 = uint3(int3(_7207 + float3(1.0, 1.0, 0.0)));
            uint _7382 = (((_7369.x * 1597334677u) ^ (_7369.y * 3812015801u)) ^ (_7369.z * 2798796415u)) * 1597334677u;
            float _7243 = _7218.y;
            uint3 _7397 = uint3(int3(_7207 + float3(0.0, 0.0, 1.0)));
            uint _7410 = (((_7397.x * 1597334677u) ^ (_7397.y * 3812015801u)) ^ (_7397.z * 2798796415u)) * 1597334677u;
            uint3 _7425 = uint3(int3(_7207 + float3(1.0, 0.0, 1.0)));
            uint _7438 = (((_7425.x * 1597334677u) ^ (_7425.y * 3812015801u)) ^ (_7425.z * 2798796415u)) * 1597334677u;
            uint3 _7453 = uint3(int3(_7207 + float3(0.0, 1.0, 1.0)));
            uint _7466 = (((_7453.x * 1597334677u) ^ (_7453.y * 3812015801u)) ^ (_7453.z * 2798796415u)) * 1597334677u;
            uint3 _7481 = uint3(int3(_7207 + float3(1.0)));
            uint _7494 = (((_7481.x * 1597334677u) ^ (_7481.y * 3812015801u)) ^ (_7481.z * 2798796415u)) * 1597334677u;
            float _6861 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6820);
            float _6865 = ((mix(mix(mix(float((_6985 ^ (_6985 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7013 ^ (_7013 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6914), mix(float((_7041 ^ (_7041 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7069 ^ (_7069 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6914), _6930), mix(mix(float((_7097 ^ (_7097 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7125 ^ (_7125 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6914), mix(float((_7153 ^ (_7153 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7181 ^ (_7181 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6914), _6930), _6905.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7298 ^ (_7298 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7326 ^ (_7326 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7227), mix(float((_7354 ^ (_7354 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7382 ^ (_7382 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7227), _7243), mix(mix(float((_7410 ^ (_7410 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7438 ^ (_7438 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7227), mix(float((_7466 ^ (_7466 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7494 ^ (_7494 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7227), _7243), _7218.z) * 0.3499999940395355224609375)) - 0.5;
            _23273 = smoothstep(-_6861, _6861, (_6842 + (-24.450000762939453125)) + (_6865 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6820)));
            break;
        } while(false);
        _24264 = _6811;
        _24191 = _23273;
        _23611 = mix(_23275, (in.m_5481.xyz * _6804) * mix(float3(1.0), _23272.xyz * 2.0, float3(0.5)), float3(_23273));
    }
    else
    {
        _24264 = float2(0.0);
        _24191 = 0.0;
        _23611 = _23275;
    }
    float3 _5553 = fast::normalize(in.m_2321);
    bool _5557 = _2252._m6.w < (-0.5);
    float3 _23279;
    float3 _23287;
    float4 _24075;
    if (_5557)
    {
        float4 _5568 = _5563.sample(_1902, in.m_4885);
        float3 _5578 = in.m_2326.xyz - (_5553 * dot(_5553, in.m_2326.xyz));
        float3 _23278;
        if (dot(_5578, _5578) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5586 = fast::normalize(_5578);
            _23278 = fast::normalize(((_5586 * ((_5568.x * 2.0) - 1.0)) + ((cross(_5553, _5586) * ((in.m_2326.w < 0.0) ? (-1.0) : 1.0)) * ((_5568.y * 2.0) - 1.0))) + (_5553 * ((_5568.z * 2.0) - 1.0)));
        }
        else
        {
            _23278 = _5553;
        }
        float3 _23305;
        if (_5466)
        {
            _23305 = fast::normalize(transpose(float3x3(in.m_2462, in.m_2464, in.m_2466)) * _23278);
        }
        else
        {
            _23305 = _23290;
        }
        _24075 = _5568;
        _23287 = _23305;
        _23279 = _23278;
    }
    else
    {
        _24075 = float4(0.5, 0.5, 1.0, 1.0);
        _23287 = _23290;
        _23279 = _5553;
    }
    bool _5642 = _2252._m6.y > 0.5;
    float3 _23465;
    if (_5642 && _5466)
    {
        bool _7541 = (_2252._m7.y > 0.5) && (_2252._m7.y < 1.5);
        float3 _7544 = sign(_23287 + float3(9.9999999747524270787835121154785e-07));
        float3 _23411;
        if (_23310.x > 0.0)
        {
            bool3 _7550 = bool3(_7541);
            float3 _7551 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _7550);
            float3 _7554 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _7550);
            float3 _7559 = float3(_7544.x, 0.0, 0.0);
            float4 _7672 = _2719.sample(_1902, _23329, gradient2d(_23348.xy, _23348.zw));
            float3 _23361;
            if (_2252._m6.z > 0.5)
            {
                float2 _23360;
                if (_2252._m6.z > 1.5)
                {
                    _23360 = _7672.xw;
                }
                else
                {
                    _23360 = _7672.xy;
                }
                float2 _7734 = (_23360 * 2.0) - float2(1.0);
                _23361 = float3(_7734, sqrt(fast::clamp(1.0 - dot(_7734, _7734), 0.0, 1.0)));
            }
            else
            {
                _23361 = (_7672.xyz * 2.0) - float3(1.0);
            }
            float2 _7756 = _23361.xy * _2252._m4.z;
            float3 _22475 = _23361;
            _22475.x = _7756.x;
            _22475.y = _7756.y;
            float3 _7684 = float3(dot(_23287, _7551), dot(_23287, _7554), dot(_23287, _7559)) + float3(0.0, 0.0, 1.0);
            float3 _7686 = _22475 * float3(-1.0, -1.0, 1.0);
            float3 _7697 = ((_7684 * dot(_7684, _7686)) / float3(_7684.z)) - _7686;
            _23411 = (((_7551 * _7697.x) + (_7554 * _7697.y)) + (_7559 * _7697.z)) * _23310.x;
        }
        else
        {
            _23411 = float3(0.0);
        }
        float3 _23460;
        if (_23310.y > 0.0)
        {
            bool3 _7575 = bool3(_2252._m7.y > 1.5);
            float3 _7576 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7575);
            float3 _7580 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7575);
            float3 _7585 = float3(0.0, _7544.y, 0.0);
            float4 _7777 = _2719.sample(_1902, _23373, gradient2d(_23393.xy, _23393.zw));
            float3 _23405;
            if (_2252._m6.z > 0.5)
            {
                float2 _23404;
                if (_2252._m6.z > 1.5)
                {
                    _23404 = _7777.xw;
                }
                else
                {
                    _23404 = _7777.xy;
                }
                float2 _7839 = (_23404 * 2.0) - float2(1.0);
                _23405 = float3(_7839, sqrt(fast::clamp(1.0 - dot(_7839, _7839), 0.0, 1.0)));
            }
            else
            {
                _23405 = (_7777.xyz * 2.0) - float3(1.0);
            }
            float2 _7861 = _23405.xy * _2252._m4.z;
            float3 _22486 = _23405;
            _22486.x = _7861.x;
            _22486.y = _7861.y;
            float3 _7789 = float3(dot(_23287, _7576), dot(_23287, _7580), dot(_23287, _7585)) + float3(0.0, 0.0, 1.0);
            float3 _7791 = _22486 * float3(-1.0, -1.0, 1.0);
            float3 _7802 = ((_7789 * dot(_7789, _7791)) / float3(_7789.z)) - _7791;
            _23460 = _23411 + ((((_7576 * _7802.x) + (_7580 * _7802.y)) + (_7585 * _7802.z)) * _23310.y);
        }
        else
        {
            _23460 = _23411;
        }
        float3 _23461;
        if (_23310.z > 0.0)
        {
            bool3 _7600 = bool3(_7541);
            float3 _7601 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7600);
            float3 _7604 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7600);
            float3 _7609 = float3(0.0, 0.0, _7544.z);
            float4 _7882 = _2719.sample(_1902, _23420, gradient2d(_23442.xy, _23442.zw));
            float3 _23454;
            if (_2252._m6.z > 0.5)
            {
                float2 _23453;
                if (_2252._m6.z > 1.5)
                {
                    _23453 = _7882.xw;
                }
                else
                {
                    _23453 = _7882.xy;
                }
                float2 _7944 = (_23453 * 2.0) - float2(1.0);
                _23454 = float3(_7944, sqrt(fast::clamp(1.0 - dot(_7944, _7944), 0.0, 1.0)));
            }
            else
            {
                _23454 = (_7882.xyz * 2.0) - float3(1.0);
            }
            float2 _7966 = _23454.xy * _2252._m4.z;
            float3 _22497 = _23454;
            _22497.x = _7966.x;
            _22497.y = _7966.y;
            float3 _7894 = float3(dot(_23287, _7601), dot(_23287, _7604), dot(_23287, _7609)) + float3(0.0, 0.0, 1.0);
            float3 _7896 = _22497 * float3(-1.0, -1.0, 1.0);
            float3 _7907 = ((_7894 * dot(_7894, _7896)) / float3(_7894.z)) - _7896;
            _23461 = _23460 + ((((_7601 * _7907.x) + (_7604 * _7907.y)) + (_7609 * _7907.z)) * _23310.z);
        }
        else
        {
            _23461 = _23460;
        }
        float3 _7630 = cross(in.m_2462, in.m_2464);
        _23465 = fast::normalize((float3x3(cross(in.m_2464, in.m_2466), cross(in.m_2466, in.m_2462), _7630) * _23461) * ((dot(_7630, in.m_2466) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _23466;
        if (_5642)
        {
            float3 _5663 = in.m_2326.xyz - (_23279 * dot(_23279, in.m_2326.xyz));
            float3 _23467;
            if (dot(_5663, _5663) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5671 = fast::normalize(_5663);
                float4 _5686 = _2719.sample(_1902, _5462);
                float3 _23282;
                if (_2252._m6.z > 0.5)
                {
                    float2 _23281;
                    if (_2252._m6.z > 1.5)
                    {
                        _23281 = _5686.xw;
                    }
                    else
                    {
                        _23281 = _5686.xy;
                    }
                    float2 _5707 = (_23281 * 2.0) - float2(1.0);
                    _23282 = float3(_5707, sqrt(fast::clamp(1.0 - dot(_5707, _5707), 0.0, 1.0)));
                }
                else
                {
                    _23282 = (_5686.xyz * 2.0) - float3(1.0);
                }
                float2 _5729 = _23282.xy * _2252._m4.z;
                _23467 = fast::normalize(((_5671 * _5729.x) + ((cross(_23279, _5671) * ((in.m_2326.w < 0.0) ? (-1.0) : 1.0)) * _5729.y)) + (_23279 * _23282.z));
            }
            else
            {
                _23467 = _23279;
            }
            _23466 = _23467;
        }
        else
        {
            _23466 = _23279;
        }
        _23465 = _23466;
    }
    bool _5752 = _2252._m5.w > 0.5;
    float _23462;
    if (_5752)
    {
        _23462 = fast::clamp(_2252._m1.z, 0.0, 1.0);
    }
    else
    {
        _23462 = 0.0;
    }
    bool _5768;
    if (_5752)
    {
        _5768 = !gl_FrontFacing;
    }
    else
    {
        _5768 = _5752;
    }
    float3 _24347;
    if (_5768 && (_23462 <= 0.0))
    {
        _24347 = -_23465;
    }
    else
    {
        _24347 = _23465;
    }
    float3 _5780 = fast::normalize(_367._m4.xyz);
    float3 _5786 = _367._m6.xyz - in.m_2943;
    float3 _5787 = fast::normalize(_5786);
    float3 _5792 = fast::normalize(_5780 + _5787);
    float3 _5798 = _5553 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5803 = in.m_5800.x > 0.5;
    float3 _24329;
    float _24400;
    if ((_367._m5.w > 0.5) && _5803)
    {
        float _8008;
        float _23545;
        float3 _23546;
        do
        {
            int _8000 = int(_367._m21.x);
            _8008 = dot(_367._m20.xyz, in.m_2943) + _367._m20.w;
            int _23468;
            _23468 = 0;
            for (;;)
            {
                bool _8014 = _23468 < (_8000 - 1);
                bool _8022;
                if (_8014)
                {
                    _8022 = _8008 > _367._m16[_23468];
                }
                else
                {
                    _8022 = _8014;
                }
                if (_8022)
                {
                    _23468++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8008 > _367._m16[_23468])
            {
                _23546 = float3(1.0);
                _23545 = 1.0;
                break;
            }
            float _8143;
            bool _8144;
            float _8040 = dot(_5798, _5780);
            float _8046 = sqrt(fast::max(1.0 - (_8040 * _8040), 0.0));
            float _23470;
            do
            {
                _8143 = _367._m25.z;
                _8144 = _8143 <= 0.0;
                if (_8144)
                {
                    _23470 = _367._m22.z;
                    break;
                }
                _23470 = fast::max(_367._m25.w * (length(float3(_367._m14[_23468][0].x, _367._m14[_23468][1].x, _367._m14[_23468][2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                break;
            } while(false);
            float _23488;
            do
            {
                float4 _8201 = _367._m14[_23468] * float4(in.m_2943 + (_5798 * (_367._m18[_23468] * (1.0 + (_23470 * _8046)))), 1.0);
                float _8204 = _8201.x;
                bool _8205 = _8204 < 0.0;
                bool _8212;
                if (!_8205)
                {
                    _8212 = _8204 > 1.0;
                }
                else
                {
                    _8212 = _8205;
                }
                bool _8219;
                if (!_8212)
                {
                    _8219 = _8201.y < 0.0;
                }
                else
                {
                    _8219 = _8212;
                }
                bool _8226;
                if (!_8219)
                {
                    _8226 = _8201.y > 1.0;
                }
                else
                {
                    _8226 = _8219;
                }
                if (_8226)
                {
                    _23488 = 1.0;
                    break;
                }
                float2 _8239 = float2(float(_23468 & 1), float(_23468 >> 1)) * _367._m23.xy;
                float _8246 = fast::min(_8201.z, 1.0) - _367._m19[_23468];
                float2 _8269 = _8239 + (_8201.xy * _367._m23.xy);
                float2 _8282 = _367._m22.xy * 0.5;
                float4 _8295 = float4(_8239 + _8282, (_8239 + _367._m23.xy) - _8282);
                float _23486;
                do
                {
                    int _8312 = int(_8143);
                    if (_8312 > 0)
                    {
                        float2 _8346 = _367._m22.xy * _23470;
                        float _8348 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8356 = 1.0 / float(_8312);
                        float _23484;
                        float _23485;
                        float2 _23487;
                        _23487 = float2(cos(_8348), sin(_8348));
                        _23485 = 0.0;
                        _23484 = 0.0;
                        for (int _23483 = 0; _23483 < _8312; )
                        {
                            float _8367 = (float(_23483) + 0.5) * _8356;
                            float _8374 = 1.0 - (0.5 * _8367);
                            float2 _8384 = fast::clamp(_8269 + ((_23487 * sqrt(_8367)) * _8346), _8295.xy, _8295.zw);
                            _23487 = float2((_23487.x * (-0.7373688220977783203125)) - (_23487.y * 0.675490319728851318359375), (_23487.x * 0.675490319728851318359375) + (_23487.y * (-0.7373688220977783203125)));
                            _23485 += _8374;
                            _23484 += (_8374 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8384, _8246).xy, _8246));
                            _23483++;
                            continue;
                        }
                        _23486 = _23484 / _23485;
                        break;
                    }
                    float _23482;
                    do
                    {
                        int _8460 = int(_367._m22.z);
                        if (_8460 <= 0)
                        {
                            _23482 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_8269, _8295.xy, _8295.zw), _8246).xy, _8246);
                            break;
                        }
                        float2 _8483 = (_8269 / _367._m22.xy) + float2(0.5);
                        float2 _8484 = floor(_8483);
                        float2 _8489 = _8483 - _8484;
                        float2 _8492 = _8484 - float2(0.5);
                        bool _8496 = _8460 == 1;
                        spvUnsafeArray<float2, 3> _8444;
                        spvUnsafeArray<float2, 3> _8445;
                        if (_8496)
                        {
                            float2 _8499 = _8489 * 2.0;
                            _8444[0] = float2(3.0) - _8499;
                            _8444[1] = float2(1.0) + _8499;
                            _8445[0] = ((float2(2.0) - _8489) / _8444[0]) - float2(1.0);
                            _8445[1] = (_8489 / _8444[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _8526 = _8489 * 3.0;
                            _8444[0] = float2(4.0) - _8526;
                            _8444[1] = float2(7.0);
                            _8444[2] = float2(1.0) + _8526;
                            _8445[0] = ((float2(3.0) - (_8489 * 2.0)) / _8444[0]) - float2(2.0);
                            _8445[1] = (float2(3.0) + _8489) / _8444[1];
                            _8445[2] = (_8489 / _8444[2]) + float2(2.0);
                        }
                        int _25927 = _8496 ? 2 : 3;
                        int _23472;
                        float _23475;
                        _23475 = 0.0;
                        _23472 = 0;
                        float _23481;
                        for (; _23472 < _25927; _23475 = _23481, _23472++)
                        {
                            _23481 = _23475;
                            for (int _23478 = 0; _23478 < _25927; )
                            {
                                float2 _8588 = fast::clamp(_367._m22.xy * (_8492 + float2(_8445[_23478].x, _8445[_23472].y)), _8295.xy, _8295.zw);
                                _23481 += ((_8444[_23478].x * _8444[_23472].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8588, _8246).xy, _8246));
                                _23478++;
                                continue;
                            }
                        }
                        _23482 = _23475 * (_8496 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _23486 = _23482;
                    break;
                } while(false);
                _23488 = _23486;
                break;
            } while(false);
            float3 _23540;
            float _23543;
            if (_8008 > _367._m17[_23468])
            {
                float _8082 = (_8008 - _367._m17[_23468]) / (_367._m16[_23468] - _367._m17[_23468]);
                int _8084 = _23468 + 1;
                float3 _23541;
                float _23544;
                if (_8084 < _8000)
                {
                    float _23499;
                    do
                    {
                        if (_8144)
                        {
                            _23499 = _367._m22.z;
                            break;
                        }
                        _23499 = fast::max(_367._m25.w * (length(float3(_367._m14[_8084][0].x, _367._m14[_8084][1].x, _367._m14[_8084][2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                        break;
                    } while(false);
                    float _23518;
                    do
                    {
                        float4 _8687 = _367._m14[_8084] * float4(in.m_2943 + (_5798 * (_367._m18[_8084] * (1.0 + (_23499 * _8046)))), 1.0);
                        float _8690 = _8687.x;
                        bool _8691 = _8690 < 0.0;
                        bool _8698;
                        if (!_8691)
                        {
                            _8698 = _8690 > 1.0;
                        }
                        else
                        {
                            _8698 = _8691;
                        }
                        bool _8705;
                        if (!_8698)
                        {
                            _8705 = _8687.y < 0.0;
                        }
                        else
                        {
                            _8705 = _8698;
                        }
                        bool _8712;
                        if (!_8705)
                        {
                            _8712 = _8687.y > 1.0;
                        }
                        else
                        {
                            _8712 = _8705;
                        }
                        if (_8712)
                        {
                            _23518 = 1.0;
                            break;
                        }
                        float2 _8725 = float2(float(_8084 & 1), float(_8084 >> 1)) * _367._m23.xy;
                        float _8732 = fast::min(_8687.z, 1.0) - _367._m19[_8084];
                        float2 _8755 = _8725 + (_8687.xy * _367._m23.xy);
                        float2 _8768 = _367._m22.xy * 0.5;
                        float4 _8781 = float4(_8725 + _8768, (_8725 + _367._m23.xy) - _8768);
                        float _23516;
                        do
                        {
                            int _8798 = int(_8143);
                            if (_8798 > 0)
                            {
                                float2 _8832 = _367._m22.xy * _23499;
                                float _8834 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8842 = 1.0 / float(_8798);
                                float _23514;
                                float _23515;
                                float2 _23517;
                                _23517 = float2(cos(_8834), sin(_8834));
                                _23515 = 0.0;
                                _23514 = 0.0;
                                for (int _23513 = 0; _23513 < _8798; )
                                {
                                    float _8853 = (float(_23513) + 0.5) * _8842;
                                    float _8860 = 1.0 - (0.5 * _8853);
                                    float2 _8870 = fast::clamp(_8755 + ((_23517 * sqrt(_8853)) * _8832), _8781.xy, _8781.zw);
                                    _23517 = float2((_23517.x * (-0.7373688220977783203125)) - (_23517.y * 0.675490319728851318359375), (_23517.x * 0.675490319728851318359375) + (_23517.y * (-0.7373688220977783203125)));
                                    _23515 += _8860;
                                    _23514 += (_8860 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8870, _8732).xy, _8732));
                                    _23513++;
                                    continue;
                                }
                                _23516 = _23514 / _23515;
                                break;
                            }
                            float _23512;
                            do
                            {
                                int _8946 = int(_367._m22.z);
                                if (_8946 <= 0)
                                {
                                    _23512 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_8755, _8781.xy, _8781.zw), _8732).xy, _8732);
                                    break;
                                }
                                float2 _8969 = (_8755 / _367._m22.xy) + float2(0.5);
                                float2 _8970 = floor(_8969);
                                float2 _8975 = _8969 - _8970;
                                float2 _8978 = _8970 - float2(0.5);
                                bool _8982 = _8946 == 1;
                                spvUnsafeArray<float2, 3> _8930;
                                spvUnsafeArray<float2, 3> _8931;
                                if (_8982)
                                {
                                    float2 _8985 = _8975 * 2.0;
                                    _8930[0] = float2(3.0) - _8985;
                                    _8930[1] = float2(1.0) + _8985;
                                    _8931[0] = ((float2(2.0) - _8975) / _8930[0]) - float2(1.0);
                                    _8931[1] = (_8975 / _8930[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9012 = _8975 * 3.0;
                                    _8930[0] = float2(4.0) - _9012;
                                    _8930[1] = float2(7.0);
                                    _8930[2] = float2(1.0) + _9012;
                                    _8931[0] = ((float2(3.0) - (_8975 * 2.0)) / _8930[0]) - float2(2.0);
                                    _8931[1] = (float2(3.0) + _8975) / _8930[1];
                                    _8931[2] = (_8975 / _8930[2]) + float2(2.0);
                                }
                                int _25929 = _8982 ? 2 : 3;
                                int _23502;
                                float _23505;
                                _23505 = 0.0;
                                _23502 = 0;
                                float _23511;
                                for (; _23502 < _25929; _23505 = _23511, _23502++)
                                {
                                    _23511 = _23505;
                                    for (int _23508 = 0; _23508 < _25929; )
                                    {
                                        float2 _9074 = fast::clamp(_367._m22.xy * (_8978 + float2(_8931[_23508].x, _8931[_23502].y)), _8781.xy, _8781.zw);
                                        _23511 += ((_8930[_23508].x * _8930[_23502].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(_9074, _8732).xy, _8732));
                                        _23508++;
                                        continue;
                                    }
                                }
                                _23512 = _23505 * (_8982 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _23516 = _23512;
                            break;
                        } while(false);
                        _23518 = _23516;
                        break;
                    } while(false);
                    _23544 = mix(_23488, _23518, _8082);
                    _23541 = mix(_1041[_23468], _1041[_8084], float3(_8082));
                }
                else
                {
                    _23544 = mix(_23488, 1.0, _8082);
                    _23541 = _1041[_23468];
                }
                _23543 = _23544;
                _23540 = _23541;
            }
            else
            {
                _23543 = _23488;
                _23540 = _1041[_23468];
            }
            _23546 = select(float3(1.0), _23540, bool3(_367._m22.w > 0.5));
            _23545 = _23543;
            break;
        } while(false);
        float _24401;
        if (_23545 > 0.0)
        {
            float _23591;
            do
            {
                float _9131 = smoothstep(0.0, 0.100000001490116119384765625, dot(_5798, _5780));
                if ((_367._m21.y < 0.5) || (_9131 <= 0.0))
                {
                    _23591 = 1.0;
                    break;
                }
                int _9142 = int(_367._m24.w);
                int2 _9145 = int2(gl_FragCoord.xy);
                float2 _9152 = float2(_9145) / float2(float(1 << _9142));
                int2 _9156 = _9145 >> int2(_9142);
                int _9159 = int(_367._m21.y);
                float _9170 = (0.00999999977648258209228515625 * _8008) + 0.00200000009499490261077880859375;
                float _23575;
                float _23576;
                _23576 = 0.0;
                _23575 = 0.0;
                float _23582;
                float _23586;
                for (int _23574 = -1; _23574 <= 1; _23576 = _23582, _23575 = _23586, _23574++)
                {
                    _23586 = _23575;
                    _23582 = _23576;
                    float _25676;
                    float _25677;
                    for (int _23577 = -1; _23577 <= 1; _23586 = _25677, _23582 = _25676, _23577++)
                    {
                        int2 _9185 = _9156 + int2(_23577, _23574);
                        int _9187 = _9185.x;
                        bool _9188 = _9187 < 0;
                        bool _9195;
                        if (!_9188)
                        {
                            _9195 = _9185.y < 0;
                        }
                        else
                        {
                            _9195 = _9188;
                        }
                        bool _9203;
                        if (!_9195)
                        {
                            _9203 = _9187 >= _9159;
                        }
                        else
                        {
                            _9203 = _9195;
                        }
                        if (_9203)
                        {
                            _25677 = _23586;
                            _25676 = _23582;
                            continue;
                        }
                        float2 _9212 = fast::max(float2(1.5) - abs(_9152 - float2(_9185)), float2(0.0));
                        float _9217 = _9212.x * _9212.y;
                        int _9224 = (_9185.y * _9159) + _9187;
                        bool _9228 = _9217 <= 0.0;
                        bool _9240;
                        if (!_9228)
                        {
                            _9240 = abs(as_type<float>(_1556._m0[_9224] & 4294967040u) - _8008) > _9170;
                        }
                        else
                        {
                            _9240 = _9228;
                        }
                        if (_9240)
                        {
                            _25677 = _23586;
                            _25676 = _23582;
                            continue;
                        }
                        _25677 = _23586 + _9217;
                        _25676 = _23582 + (_9217 * float(_1556._m0[_9224] & 255u));
                    }
                }
                if (_23575 <= 0.0)
                {
                    _23591 = 1.0;
                    break;
                }
                _23591 = mix(1.0, _23576 / (255.0 * _23575), _9131);
                break;
            } while(false);
            _24401 = _23545 * _23591;
        }
        else
        {
            _24401 = _23545;
        }
        _24400 = _24401;
        _24329 = _23611 * _23546;
    }
    else
    {
        _24400 = 1.0;
        _24329 = _23611;
    }
    float3 _5842 = _367._m5.xyz * _367._m4.w;
    float _24022;
    if (_2252._m6.w > 0.5)
    {
        _24022 = 1.0;
    }
    else
    {
        float4 _24021;
        if (_5466)
        {
            float4 _23917;
            if (_23310.x > 0.0)
            {
                _23917 = _5563.sample(_1902, _23329, gradient2d(_23348.xy, _23348.zw)) * _23310.x;
            }
            else
            {
                _23917 = float4(0.0);
            }
            float4 _24019;
            if (_23310.y > 0.0)
            {
                _24019 = _23917 + (_5563.sample(_1902, _23373, gradient2d(_23393.xy, _23393.zw)) * _23310.y);
            }
            else
            {
                _24019 = _23917;
            }
            float4 _24020;
            if (_23310.z > 0.0)
            {
                _24020 = _24019 + (_5563.sample(_1902, _23420, gradient2d(_23442.xy, _23442.zw)) * _23310.z);
            }
            else
            {
                _24020 = _24019;
            }
            _24021 = _24020;
        }
        else
        {
            _24021 = _5563.sample(_1902, _5462);
        }
        _24022 = 1.0 + (_2252._m4.w * (_24021.x - 1.0));
    }
    float _24128;
    if (_5557)
    {
        float4 _24061;
        if (_5466)
        {
            float4 _24047;
            if (_23310.x > 0.0)
            {
                _24047 = _5879.sample(_1902, _23329, gradient2d(_23348.xy, _23348.zw)) * _23310.x;
            }
            else
            {
                _24047 = float4(0.0);
            }
            float4 _24059;
            if (_23310.y > 0.0)
            {
                _24059 = _24047 + (_5879.sample(_1902, _23373, gradient2d(_23393.xy, _23393.zw)) * _23310.y);
            }
            else
            {
                _24059 = _24047;
            }
            float4 _24060;
            if (_23310.z > 0.0)
            {
                _24060 = _24059 + (_5879.sample(_1902, _23420, gradient2d(_23442.xy, _23442.zw)) * _23310.z);
            }
            else
            {
                _24060 = _24059;
            }
            _24061 = _24060;
        }
        else
        {
            _24061 = _5879.sample(_1902, _5462);
        }
        _24128 = (1.0 + (_2252._m4.w * (_24061.x - 1.0))) * _24075.w;
    }
    else
    {
        _24128 = _24022;
    }
    float _5898 = abs(in.m_2326.w);
    float _24415;
    if (_5898 > 0.0)
    {
        _24415 = _24128 * fast::min(_5898, 1.0);
    }
    else
    {
        _24415 = _24128;
    }
    float3 _25124;
    float3 _25282;
    if (!_5752)
    {
        float _5915 = dot(_24347, _5780);
        float3 _25116;
        if (_367._m29.x > 0.5)
        {
            float _9453 = (_367._m29.z * _24347.x) - (_367._m29.w * _24347.z);
            float _9466 = (_367._m29.w * _24347.x) + (_367._m29.z * _24347.z);
            float _9484 = 1.09254801273345947265625 * _9453;
            spvUnsafeArray<float, 9> _22375 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24347.y, 0.48860299587249755859375 * _9466, 0.48860299587249755859375 * _9453, _9484 * _24347.y, (1.09254801273345947265625 * _24347.y) * _9466, 0.3153919875621795654296875 * (((3.0 * _9466) * _9466) - 1.0), _9484 * _9466, 0.546274006366729736328125 * ((_9453 * _9453) - (_24347.y * _24347.y)) });
            spvUnsafeArray<float, 9> _9398 = _22375;
            float3 _25115;
            _25115 = float3(0.0);
            for (int _25114 = 0; _25114 < 9; )
            {
                _25115 += (_1900.read(uint2((int2(496, 256) + int2(_25114, 0))), 0).xyz * _9398[_25114]);
                _25114++;
                continue;
            }
            _25116 = fast::max(_25115, float3(0.0)) * _367._m29.y;
        }
        else
        {
            _25116 = mix(_367._m9.xyz, _367._m8.xyz, float3((_24347.y * 0.5) + 0.5)) * _367._m8.w;
        }
        float3 _5965 = (_24329 * ((_25116 * _24415) + ((_5842 * fast::max(_5915, 0.0)) * _24400))) + ((_5842 * ((powr(fast::max(dot(_24347, _5792), 0.0), _2252._m1.w) * _2252._m1.z) * step(0.0, _5915))) * _24400);
        float3 _25125;
        if (_367._m13.w > 0.5)
        {
            float2 _9569 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
            uint _9597 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2943) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _9569.y) * _367._m13.x) + _9569.x);
            uint _9599 = _9597 >> uint(2);
            uint _9601 = _9597 & 3u;
            uint _9605 = _3072._m0[_9599][_9601] & 65535u;
            uint _9607 = _3072._m0[_9599][_9601] >> uint(16);
            float3 _25126;
            _25126 = _5965;
            float3 _6045;
            spvUnsafeArray<float2, 3> _10171;
            spvUnsafeArray<float2, 3> _10172;
            spvUnsafeArray<float2, 3> _10534;
            spvUnsafeArray<float2, 3> _10535;
            for (uint _25123 = _9605; _25123 < (_9605 + _9607); _25126 = _6045, _25123++)
            {
                uint _9613 = _25123 / 3u;
                uint _9626 = (_3093._m0[_9613 >> uint(2)][_9613 & 3u] >> ((_25123 - (_9613 * 3u)) * 10u)) & 1023u;
                float3 _9643 = _2936._m0[_9626].xyz - in.m_2943;
                float _9646 = dot(_9643, _9643);
                float _9650 = _9646 * _2936._m0[_9626].w;
                float _9655 = fast::clamp(1.0 - (_9650 * _9650), 0.0, 1.0);
                float3 _9660 = _9643 * rsqrt(fast::max(_9646, 9.9999999392252902907785028219223e-09));
                float _9678 = fast::clamp((dot(-_9660, _2978._m0[_9626].xyz) * _2970._m0[_9626].w) + _2978._m0[_9626].w, 0.0, 1.0);
                float3 _9691 = _2970._m0[_9626].xyz * ((((_9655 * _9655) * _9678) * _9678) / fast::max(_9646, 9.9999997473787516355514526367188e-05));
                float3 _25627;
                if (_5803)
                {
                    float _25561;
                    do
                    {
                        uint _9729 = uint(_367._m21.z);
                        if (_9626 < _9729)
                        {
                            float _9751 = _367._m26[_9626].z * fast::max((_367._m15[_9626] * float4(in.m_2943, 1.0)).w, 0.0);
                            float4 _9775 = _367._m15[_9626] * float4((in.m_2943 + (_5798 * (_9751 * _367._m25.x))) + (_9660 * (_9751 * _367._m25.y)), 1.0);
                            float _9777 = _9775.w;
                            if (_9777 <= 0.0)
                            {
                                _25561 = 1.0;
                                break;
                            }
                            float3 _9786 = _9775.xyz / float3(_9777);
                            float _9788 = _9786.x;
                            bool _9789 = _9788 < 0.0;
                            bool _9796;
                            if (!_9789)
                            {
                                _9796 = _9788 > 1.0;
                            }
                            else
                            {
                                _9796 = _9789;
                            }
                            bool _9803;
                            if (!_9796)
                            {
                                _9803 = _9786.y < 0.0;
                            }
                            else
                            {
                                _9803 = _9796;
                            }
                            bool _9810;
                            if (!_9803)
                            {
                                _9810 = _9786.y > 1.0;
                            }
                            else
                            {
                                _9810 = _9803;
                            }
                            bool _9817;
                            if (!_9810)
                            {
                                _9817 = _9786.z > 1.0;
                            }
                            else
                            {
                                _9817 = _9810;
                            }
                            if (_9817)
                            {
                                _25561 = 1.0;
                                break;
                            }
                            float _9823 = _9786.z;
                            float2 _9996 = _367._m26[_9626].xy + (_9786.xy * _367._m23.zw);
                            float2 _10009 = _367._m22.xy * 0.5;
                            float4 _10022 = float4(_367._m26[_9626].xy + _10009, (_367._m26[_9626].xy + _367._m23.zw) - _10009);
                            float _25559;
                            do
                            {
                                int _10039 = int(_367._m25.z);
                                if (_10039 > 0)
                                {
                                    float2 _10073 = _367._m22.xy * _367._m25.w;
                                    float _10075 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10083 = 1.0 / float(_10039);
                                    float _25557;
                                    float _25558;
                                    float2 _25560;
                                    _25560 = float2(cos(_10075), sin(_10075));
                                    _25558 = 0.0;
                                    _25557 = 0.0;
                                    for (int _25556 = 0; _25556 < _10039; )
                                    {
                                        float _10094 = (float(_25556) + 0.5) * _10083;
                                        float2 _10098 = _25560 * sqrt(_10094);
                                        float _10101 = 1.0 - (0.5 * _10094);
                                        _25560 = float2((_25560.x * (-0.7373688220977783203125)) - (_25560.y * 0.675490319728851318359375), (_25560.x * 0.675490319728851318359375) + (_25560.y * (-0.7373688220977783203125)));
                                        _25558 += _10101;
                                        _25557 += (_10101 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_9996 + (_10098 * _10073), _10022.xy, _10022.zw), _9823).xy, _9823));
                                        _25556++;
                                        continue;
                                    }
                                    _25559 = _25557 / _25558;
                                    break;
                                }
                                float _25555;
                                do
                                {
                                    int _10187 = int(_367._m22.z);
                                    if (_10187 <= 0)
                                    {
                                        float2 _10197 = fast::clamp(_9996, _10022.xy, _10022.zw);
                                        _25555 = spvDepthCast(_387).sample_compare(_387Smplr, float3(_10197, _9823).xy, _9823);
                                        break;
                                    }
                                    float2 _10210 = (_9996 / _367._m22.xy) + float2(0.5);
                                    float2 _10211 = floor(_10210);
                                    float2 _10216 = _10210 - _10211;
                                    float2 _10219 = _10211 - float2(0.5);
                                    bool _10223 = _10187 == 1;
                                    if (_10223)
                                    {
                                        float2 _10226 = _10216 * 2.0;
                                        _10171[0] = float2(3.0) - _10226;
                                        _10171[1] = float2(1.0) + _10226;
                                        _10172[0] = ((float2(2.0) - _10216) / _10171[0]) - float2(1.0);
                                        _10172[1] = (_10216 / _10171[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10253 = _10216 * 3.0;
                                        _10171[0] = float2(4.0) - _10253;
                                        _10171[1] = float2(7.0);
                                        _10171[2] = float2(1.0) + _10253;
                                        _10172[0] = ((float2(3.0) - (_10216 * 2.0)) / _10171[0]) - float2(2.0);
                                        _10172[1] = (float2(3.0) + _10216) / _10171[1];
                                        _10172[2] = (_10216 / _10171[2]) + float2(2.0);
                                    }
                                    int _25933 = _10223 ? 2 : 3;
                                    int _25545;
                                    float _25548;
                                    _25548 = 0.0;
                                    _25545 = 0;
                                    float _25554;
                                    for (; _25545 < _25933; _25548 = _25554, _25545++)
                                    {
                                        _25554 = _25548;
                                        for (int _25551 = 0; _25551 < _25933; )
                                        {
                                            _25554 += ((_10171[_25551].x * _10171[_25545].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_10219 + float2(_10172[_25551].x, _10172[_25545].y)), _10022.xy, _10022.zw), _9823).xy, _9823));
                                            _25551++;
                                            continue;
                                        }
                                    }
                                    _25555 = _25548 * (_10223 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25559 = _25555;
                                break;
                            } while(false);
                            _25561 = _25559;
                            break;
                        }
                        uint _9835 = _9626 - _9729;
                        if (_9835 >= uint(_367._m21.w))
                        {
                            _25561 = 1.0;
                            break;
                        }
                        float _9856 = _367._m27[_9835].w * length(in.m_2943 - _367._m27[_9835].xyz);
                        float3 _9874 = ((in.m_2943 + (_5798 * (_9856 * _367._m25.x))) + (_9660 * (_9856 * _367._m25.y))) - _367._m27[_9835].xyz;
                        float3 _9876 = abs(_9874);
                        float _9878 = _9876.x;
                        float _9880 = _9876.y;
                        bool _9881 = _9878 >= _9880;
                        bool _9889;
                        if (_9881)
                        {
                            _9889 = _9878 >= _9876.z;
                        }
                        else
                        {
                            _9889 = _9881;
                        }
                        float _25525;
                        int _25527;
                        if (_9889)
                        {
                            _25527 = (_9874.x > 0.0) ? 0 : 1;
                            _25525 = _9878;
                        }
                        else
                        {
                            float _9901 = _9876.z;
                            bool _9902 = _9880 >= _9901;
                            int _25528;
                            if (_9902)
                            {
                                _25528 = (_9874.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25528 = (_9874.z > 0.0) ? 4 : 5;
                            }
                            _25527 = _25528;
                            _25525 = _9902 ? _9880 : _9901;
                        }
                        if (_25525 <= 0.0)
                        {
                            _25561 = 1.0;
                            break;
                        }
                        float2 _9939 = float2(dot(_9874, _1358[_25527]), dot(_9874, _1367[_25527])) / float2(_25525 * _367._m24.z);
                        float _9946 = _367._m28[_9835].z + (_367._m28[_9835].w / _25525);
                        if (_9946 > 1.0)
                        {
                            _25561 = 1.0;
                            break;
                        }
                        float2 _9964 = _367._m28[_9835].xy + (float2(float(spvSMod(_25527, 3)), float(_25527 / 3)) * _367._m24.xy);
                        float2 _10359 = _9964 + (float2(0.5 + (0.5 * _9939.x), 0.5 - (0.5 * _9939.y)) * _367._m24.xy);
                        float2 _10372 = _367._m22.xy * 0.5;
                        float4 _10385 = float4(_9964 + _10372, (_9964 + _367._m24.xy) - _10372);
                        float _25543;
                        do
                        {
                            int _10402 = int(_367._m25.z);
                            if (_10402 > 0)
                            {
                                float2 _10436 = _367._m22.xy * _367._m25.w;
                                float _10438 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10446 = 1.0 / float(_10402);
                                float _25541;
                                float _25542;
                                float2 _25544;
                                _25544 = float2(cos(_10438), sin(_10438));
                                _25542 = 0.0;
                                _25541 = 0.0;
                                for (int _25540 = 0; _25540 < _10402; )
                                {
                                    float _10457 = (float(_25540) + 0.5) * _10446;
                                    float2 _10461 = _25544 * sqrt(_10457);
                                    float _10464 = 1.0 - (0.5 * _10457);
                                    _25544 = float2((_25544.x * (-0.7373688220977783203125)) - (_25544.y * 0.675490319728851318359375), (_25544.x * 0.675490319728851318359375) + (_25544.y * (-0.7373688220977783203125)));
                                    _25542 += _10464;
                                    _25541 += (_10464 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10359 + (_10461 * _10436), _10385.xy, _10385.zw), _9946).xy, _9946));
                                    _25540++;
                                    continue;
                                }
                                _25543 = _25541 / _25542;
                                break;
                            }
                            float _25539;
                            do
                            {
                                int _10550 = int(_367._m22.z);
                                if (_10550 <= 0)
                                {
                                    _25539 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10359, _10385.xy, _10385.zw), _9946).xy, _9946);
                                    break;
                                }
                                float2 _10573 = (_10359 / _367._m22.xy) + float2(0.5);
                                float2 _10574 = floor(_10573);
                                float2 _10579 = _10573 - _10574;
                                float2 _10582 = _10574 - float2(0.5);
                                bool _10586 = _10550 == 1;
                                if (_10586)
                                {
                                    float2 _10589 = _10579 * 2.0;
                                    _10534[0] = float2(3.0) - _10589;
                                    _10534[1] = float2(1.0) + _10589;
                                    _10535[0] = ((float2(2.0) - _10579) / _10534[0]) - float2(1.0);
                                    _10535[1] = (_10579 / _10534[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10616 = _10579 * 3.0;
                                    _10534[0] = float2(4.0) - _10616;
                                    _10534[1] = float2(7.0);
                                    _10534[2] = float2(1.0) + _10616;
                                    _10535[0] = ((float2(3.0) - (_10579 * 2.0)) / _10534[0]) - float2(2.0);
                                    _10535[1] = (float2(3.0) + _10579) / _10534[1];
                                    _10535[2] = (_10579 / _10534[2]) + float2(2.0);
                                }
                                int _25936 = _10586 ? 2 : 3;
                                int _25529;
                                float _25532;
                                _25532 = 0.0;
                                _25529 = 0;
                                float _25538;
                                for (; _25529 < _25936; _25532 = _25538, _25529++)
                                {
                                    _25538 = _25532;
                                    for (int _25535 = 0; _25535 < _25936; )
                                    {
                                        _25538 += ((_10534[_25535].x * _10534[_25529].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_10582 + float2(_10535[_25535].x, _10535[_25529].y)), _10385.xy, _10385.zw), _9946).xy, _9946));
                                        _25535++;
                                        continue;
                                    }
                                }
                                _25539 = _25532 * (_10586 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25543 = _25539;
                            break;
                        } while(false);
                        _25561 = _25543;
                        break;
                    } while(false);
                    _25627 = _9691 * _25561;
                }
                else
                {
                    _25627 = _9691;
                }
                float _6016 = dot(_24347, _9660);
                _6045 = _25126 + (((_24329 * fast::max(_6016, 0.0)) * _25627) + (_25627 * ((powr(fast::max(dot(_24347, fast::normalize(_9660 + _5787)), 0.0), _2252._m1.w) * _2252._m1.z) * step(0.0, _6016))));
            }
            _25125 = _25126;
        }
        else
        {
            _25125 = _5965;
        }
        _25282 = float3(0.0);
        _25124 = _25125;
    }
    else
    {
        float4 _24174;
        if (_5466)
        {
            float4 _24158;
            if (_23310.x > 0.0)
            {
                _24158 = _5879.sample(_1902, _23329, gradient2d(_23348.xy, _23348.zw)) * _23310.x;
            }
            else
            {
                _24158 = float4(0.0);
            }
            float4 _24172;
            if (_23310.y > 0.0)
            {
                _24172 = _24158 + (_5879.sample(_1902, _23373, gradient2d(_23393.xy, _23393.zw)) * _23310.y);
            }
            else
            {
                _24172 = _24158;
            }
            float4 _24173;
            if (_23310.z > 0.0)
            {
                _24173 = _24172 + (_5879.sample(_1902, _23420, gradient2d(_23442.xy, _23442.zw)) * _23310.z);
            }
            else
            {
                _24173 = _24172;
            }
            _24174 = _24173;
        }
        else
        {
            _24174 = _5879.sample(_1902, _5462);
        }
        float _6068 = fast::clamp(_2252._m4.x * _24174.z, 0.0, 1.0);
        float _6075 = fast::clamp(_2252._m4.y * _24174.y, 0.04500000178813934326171875, 1.0);
        float _24416;
        float _24417;
        if (_24191 > 0.0)
        {
            _24417 = mix(_6068, _24264.y, _24191);
            _24416 = mix(_6075, fast::max(_24264.x, 0.04500000178813934326171875), _24191);
        }
        else
        {
            _24417 = _6068;
            _24416 = _6075;
        }
        float3 _25127;
        float3 _25287;
        if (_3187._m1.z > 0.5)
        {
            float2 _10880 = (in.m_4885 - float2(0.5)) * 2.0;
            float _10882 = length(_10880);
            bool _10888 = _10882 > 1.0;
            float2 _25016;
            if (_10888)
            {
                _25016 = _10880 / float2(_10882);
            }
            else
            {
                _25016 = _10880;
            }
            float3 _11387;
            float3 _25017;
            do
            {
                float _11347 = asin(fast::min(length(_25016), 1.0));
                float _11350 = asin(fast::clamp(_3187._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _11354 = fast::min(_11347 / _11350, 1.0);
                float _11358 = 1.0 - (_11354 * _11354);
                float _11370 = precise::atan2(_25016.y, _25016.x + 9.999999717180685365747194737196e-10);
                float _11372 = sin(_11347);
                float _11374 = cos(_11370);
                float _11379 = sin(_11370);
                float _11382 = cos(_11347);
                float3 _11383 = float3(_11372 * _11374, _11372 * _11379, _11382);
                float _11386 = 1.0 + ((0.07999999821186065673828125 * _11358) * _11358);
                _11387 = _11383 * _11386;
                if (_11347 >= _11350)
                {
                    _25017 = _11383;
                    break;
                }
                _25017 = fast::normalize(_11383 + ((float3(_11382 * _11374, _11382 * _11379, -_11372) * (((0.319999992847442626953125 * _11354) * _11358) / _11350)) / float3(_11386)));
                break;
            } while(false);
            float3 _25018;
            if (_10888)
            {
                _25018 = float3(_25017.xy, -_25017.z);
            }
            else
            {
                _25018 = _25017;
            }
            float3 _25021;
            float3 _25022;
            float3 _25023;
            if (dot(in.m_2326.xyz, in.m_2326.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _10924 = fast::normalize(cross(_5798, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _25023 = _5798;
                _25022 = _10924;
                _25021 = cross(_10924, _5798);
            }
            else
            {
                float3 _10930 = fast::normalize(in.m_2326.xyz);
                float3 _10936 = _5798 - (_10930 * _25018.x);
                float _10938 = length(_10936);
                float2 _10946 = _25018.yz / float2(fast::max(length(_25018.yz), 9.9999999747524270787835121154785e-07));
                float3 _25019;
                if (_10938 > 9.9999999747524270787835121154785e-07)
                {
                    _25019 = _10936 / float3(_10938);
                }
                else
                {
                    _25019 = _5798;
                }
                float3 _10960 = cross(_10930, _25019);
                float _10962 = _10946.x;
                float _10966 = _10946.y;
                _25023 = (_25019 * _10966) + (_10960 * _10962);
                _25022 = (_25019 * _10962) - (_10960 * _10966);
                _25021 = _10930;
            }
            float _10992 = 1.08000004291534423828125 - _3187._m6.z;
            bool _10994 = _10882 < 1.0;
            bool _11001;
            if (_10994)
            {
                _11001 = _11387.z > _10992;
            }
            else
            {
                _11001 = _10994;
            }
            float3 _25028;
            float _25032;
            float _25034;
            if (_11001)
            {
                float3 _11006 = refract(-float3(dot(_5787, _25021), dot(_5787, _25022), dot(_5787, _25023)), _25018, 0.7485029697418212890625);
                float _11009 = _11006.z;
                float2 _25027;
                if (_11009 < (-0.001000000047497451305389404296875))
                {
                    _25027 = _11387.xy + (_11006.xy * ((_10992 - _11387.z) / _11009));
                }
                else
                {
                    _25027 = _10880;
                }
                float _11031 = length(_25027);
                float _11032 = smoothstep(_3187._m4.w - 0.0350000001490116119384765625, _3187._m4.w + 0.014999999664723873138427734375, _11031);
                float _11444 = _11031 / _3187._m4.w;
                float _11450 = precise::atan2(_25027.y, _25027.x + 9.999999717180685365747194737196e-10);
                float2 _11455 = float2(cos(_11450), sin(_11450));
                float3 _11462 = float3(_11455 * 26.0, _11444 * 2.2000000476837158203125);
                float3 _11547 = floor(_11462);
                float3 _11550 = _11462 - _11547;
                float3 _11558 = (_11550 * _11550) * (float3(3.0) - (_11550 * 2.0));
                uint3 _11625 = uint3(int3(_11547));
                uint _11638 = (((_11625.x * 1597334677u) ^ (_11625.y * 3812015801u)) ^ (_11625.z * 2798796415u)) * 1597334677u;
                uint3 _11653 = uint3(int3(_11547 + float3(1.0, 0.0, 0.0)));
                uint _11666 = (((_11653.x * 1597334677u) ^ (_11653.y * 3812015801u)) ^ (_11653.z * 2798796415u)) * 1597334677u;
                float _11567 = _11558.x;
                uint3 _11681 = uint3(int3(_11547 + float3(0.0, 1.0, 0.0)));
                uint _11694 = (((_11681.x * 1597334677u) ^ (_11681.y * 3812015801u)) ^ (_11681.z * 2798796415u)) * 1597334677u;
                uint3 _11709 = uint3(int3(_11547 + float3(1.0, 1.0, 0.0)));
                uint _11722 = (((_11709.x * 1597334677u) ^ (_11709.y * 3812015801u)) ^ (_11709.z * 2798796415u)) * 1597334677u;
                float _11583 = _11558.y;
                uint3 _11737 = uint3(int3(_11547 + float3(0.0, 0.0, 1.0)));
                uint _11750 = (((_11737.x * 1597334677u) ^ (_11737.y * 3812015801u)) ^ (_11737.z * 2798796415u)) * 1597334677u;
                uint3 _11765 = uint3(int3(_11547 + float3(1.0, 0.0, 1.0)));
                uint _11778 = (((_11765.x * 1597334677u) ^ (_11765.y * 3812015801u)) ^ (_11765.z * 2798796415u)) * 1597334677u;
                uint3 _11793 = uint3(int3(_11547 + float3(0.0, 1.0, 1.0)));
                uint _11806 = (((_11793.x * 1597334677u) ^ (_11793.y * 3812015801u)) ^ (_11793.z * 2798796415u)) * 1597334677u;
                uint3 _11821 = uint3(int3(_11547 + float3(1.0)));
                uint _11834 = (((_11821.x * 1597334677u) ^ (_11821.y * 3812015801u)) ^ (_11821.z * 2798796415u)) * 1597334677u;
                float3 _11472 = float3(_11455 * 61.0, (_11444 * 4.0) + 7.0);
                float3 _11860 = floor(_11472);
                float3 _11863 = _11472 - _11860;
                float3 _11871 = (_11863 * _11863) * (float3(3.0) - (_11863 * 2.0));
                uint3 _11938 = uint3(int3(_11860));
                uint _11951 = (((_11938.x * 1597334677u) ^ (_11938.y * 3812015801u)) ^ (_11938.z * 2798796415u)) * 1597334677u;
                uint3 _11966 = uint3(int3(_11860 + float3(1.0, 0.0, 0.0)));
                uint _11979 = (((_11966.x * 1597334677u) ^ (_11966.y * 3812015801u)) ^ (_11966.z * 2798796415u)) * 1597334677u;
                float _11880 = _11871.x;
                uint3 _11994 = uint3(int3(_11860 + float3(0.0, 1.0, 0.0)));
                uint _12007 = (((_11994.x * 1597334677u) ^ (_11994.y * 3812015801u)) ^ (_11994.z * 2798796415u)) * 1597334677u;
                uint3 _12022 = uint3(int3(_11860 + float3(1.0, 1.0, 0.0)));
                uint _12035 = (((_12022.x * 1597334677u) ^ (_12022.y * 3812015801u)) ^ (_12022.z * 2798796415u)) * 1597334677u;
                float _11896 = _11871.y;
                uint3 _12050 = uint3(int3(_11860 + float3(0.0, 0.0, 1.0)));
                uint _12063 = (((_12050.x * 1597334677u) ^ (_12050.y * 3812015801u)) ^ (_12050.z * 2798796415u)) * 1597334677u;
                uint3 _12078 = uint3(int3(_11860 + float3(1.0, 0.0, 1.0)));
                uint _12091 = (((_12078.x * 1597334677u) ^ (_12078.y * 3812015801u)) ^ (_12078.z * 2798796415u)) * 1597334677u;
                uint3 _12106 = uint3(int3(_11860 + float3(0.0, 1.0, 1.0)));
                uint _12119 = (((_12106.x * 1597334677u) ^ (_12106.y * 3812015801u)) ^ (_12106.z * 2798796415u)) * 1597334677u;
                uint3 _12134 = uint3(int3(_11860 + float3(1.0)));
                uint _12147 = (((_12134.x * 1597334677u) ^ (_12134.y * 3812015801u)) ^ (_12134.z * 2798796415u)) * 1597334677u;
                float3 _11483 = float3(_11455 * 9.0, (_11444 * 7.0) + 3.0);
                float3 _12173 = floor(_11483);
                float3 _12176 = _11483 - _12173;
                float3 _12184 = (_12176 * _12176) * (float3(3.0) - (_12176 * 2.0));
                uint3 _12251 = uint3(int3(_12173));
                uint _12264 = (((_12251.x * 1597334677u) ^ (_12251.y * 3812015801u)) ^ (_12251.z * 2798796415u)) * 1597334677u;
                uint3 _12279 = uint3(int3(_12173 + float3(1.0, 0.0, 0.0)));
                uint _12292 = (((_12279.x * 1597334677u) ^ (_12279.y * 3812015801u)) ^ (_12279.z * 2798796415u)) * 1597334677u;
                float _12193 = _12184.x;
                uint3 _12307 = uint3(int3(_12173 + float3(0.0, 1.0, 0.0)));
                uint _12320 = (((_12307.x * 1597334677u) ^ (_12307.y * 3812015801u)) ^ (_12307.z * 2798796415u)) * 1597334677u;
                uint3 _12335 = uint3(int3(_12173 + float3(1.0, 1.0, 0.0)));
                uint _12348 = (((_12335.x * 1597334677u) ^ (_12335.y * 3812015801u)) ^ (_12335.z * 2798796415u)) * 1597334677u;
                float _12209 = _12184.y;
                uint3 _12363 = uint3(int3(_12173 + float3(0.0, 0.0, 1.0)));
                uint _12376 = (((_12363.x * 1597334677u) ^ (_12363.y * 3812015801u)) ^ (_12363.z * 2798796415u)) * 1597334677u;
                uint3 _12391 = uint3(int3(_12173 + float3(1.0, 0.0, 1.0)));
                uint _12404 = (((_12391.x * 1597334677u) ^ (_12391.y * 3812015801u)) ^ (_12391.z * 2798796415u)) * 1597334677u;
                uint3 _12419 = uint3(int3(_12173 + float3(0.0, 1.0, 1.0)));
                uint _12432 = (((_12419.x * 1597334677u) ^ (_12419.y * 3812015801u)) ^ (_12419.z * 2798796415u)) * 1597334677u;
                uint3 _12447 = uint3(int3(_12173 + float3(1.0)));
                uint _12460 = (((_12447.x * 1597334677u) ^ (_12447.y * 3812015801u)) ^ (_12447.z * 2798796415u)) * 1597334677u;
                float _11487 = 1.10000002384185791015625 * ((mix(mix(mix(float((_11638 ^ (_11638 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11666 ^ (_11666 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11567), mix(float((_11694 ^ (_11694 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11722 ^ (_11722 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11567), _11583), mix(mix(float((_11750 ^ (_11750 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11778 ^ (_11778 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11567), mix(float((_11806 ^ (_11806 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11834 ^ (_11834 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11567), _11583), _11558.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_11951 ^ (_11951 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11979 ^ (_11979 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11880), mix(float((_12007 ^ (_12007 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12035 ^ (_12035 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11880), _11896), mix(mix(float((_12063 ^ (_12063 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12091 ^ (_12091 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11880), mix(float((_12119 ^ (_12119 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12147 ^ (_12147 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11880), _11896), _11871.z) * 0.3499999940395355224609375));
                float3 _11510 = mix((_3187._m4.xyz * (0.449999988079071044921875 + _11487)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_12264 ^ (_12264 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12292 ^ (_12292 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12193), mix(float((_12320 ^ (_12320 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12348 ^ (_12348 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12193), _12209), mix(mix(float((_12376 ^ (_12376 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12404 ^ (_12404 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12193), mix(float((_12432 ^ (_12432 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12460 ^ (_12460 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12193), _12209), _12184.z))), (_3187._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_11444 - (_3187._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _12490 = _10880 / float2(fast::max(_10882, 9.9999997473787516355514526367188e-05));
                float3 _12498 = float3(_12490 * 6.0, (_10882 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _12559 = floor(_12498);
                float3 _12562 = _12498 - _12559;
                float3 _12570 = (_12562 * _12562) * (float3(3.0) - (_12562 * 2.0));
                uint3 _12637 = uint3(int3(_12559));
                uint _12650 = (((_12637.x * 1597334677u) ^ (_12637.y * 3812015801u)) ^ (_12637.z * 2798796415u)) * 1597334677u;
                uint3 _12665 = uint3(int3(_12559 + float3(1.0, 0.0, 0.0)));
                uint _12678 = (((_12665.x * 1597334677u) ^ (_12665.y * 3812015801u)) ^ (_12665.z * 2798796415u)) * 1597334677u;
                float _12579 = _12570.x;
                uint3 _12693 = uint3(int3(_12559 + float3(0.0, 1.0, 0.0)));
                uint _12706 = (((_12693.x * 1597334677u) ^ (_12693.y * 3812015801u)) ^ (_12693.z * 2798796415u)) * 1597334677u;
                uint3 _12721 = uint3(int3(_12559 + float3(1.0, 1.0, 0.0)));
                uint _12734 = (((_12721.x * 1597334677u) ^ (_12721.y * 3812015801u)) ^ (_12721.z * 2798796415u)) * 1597334677u;
                float _12595 = _12570.y;
                uint3 _12749 = uint3(int3(_12559 + float3(0.0, 0.0, 1.0)));
                uint _12762 = (((_12749.x * 1597334677u) ^ (_12749.y * 3812015801u)) ^ (_12749.z * 2798796415u)) * 1597334677u;
                uint3 _12777 = uint3(int3(_12559 + float3(1.0, 0.0, 1.0)));
                uint _12790 = (((_12777.x * 1597334677u) ^ (_12777.y * 3812015801u)) ^ (_12777.z * 2798796415u)) * 1597334677u;
                uint3 _12805 = uint3(int3(_12559 + float3(0.0, 1.0, 1.0)));
                uint _12818 = (((_12805.x * 1597334677u) ^ (_12805.y * 3812015801u)) ^ (_12805.z * 2798796415u)) * 1597334677u;
                uint3 _12833 = uint3(int3(_12559 + float3(1.0)));
                uint _12846 = (((_12833.x * 1597334677u) ^ (_12833.y * 3812015801u)) ^ (_12833.z * 2798796415u)) * 1597334677u;
                float3 _12507 = float3(_12490 * 15.0, (_10882 * 5.0) + 9.30000019073486328125);
                float3 _12872 = floor(_12507);
                float3 _12875 = _12507 - _12872;
                float3 _12883 = (_12875 * _12875) * (float3(3.0) - (_12875 * 2.0));
                uint3 _12950 = uint3(int3(_12872));
                uint _12963 = (((_12950.x * 1597334677u) ^ (_12950.y * 3812015801u)) ^ (_12950.z * 2798796415u)) * 1597334677u;
                uint3 _12978 = uint3(int3(_12872 + float3(1.0, 0.0, 0.0)));
                uint _12991 = (((_12978.x * 1597334677u) ^ (_12978.y * 3812015801u)) ^ (_12978.z * 2798796415u)) * 1597334677u;
                float _12892 = _12883.x;
                uint3 _13006 = uint3(int3(_12872 + float3(0.0, 1.0, 0.0)));
                uint _13019 = (((_13006.x * 1597334677u) ^ (_13006.y * 3812015801u)) ^ (_13006.z * 2798796415u)) * 1597334677u;
                uint3 _13034 = uint3(int3(_12872 + float3(1.0, 1.0, 0.0)));
                uint _13047 = (((_13034.x * 1597334677u) ^ (_13034.y * 3812015801u)) ^ (_13034.z * 2798796415u)) * 1597334677u;
                float _12908 = _12883.y;
                uint3 _13062 = uint3(int3(_12872 + float3(0.0, 0.0, 1.0)));
                uint _13075 = (((_13062.x * 1597334677u) ^ (_13062.y * 3812015801u)) ^ (_13062.z * 2798796415u)) * 1597334677u;
                uint3 _13090 = uint3(int3(_12872 + float3(1.0, 0.0, 1.0)));
                uint _13103 = (((_13090.x * 1597334677u) ^ (_13090.y * 3812015801u)) ^ (_13090.z * 2798796415u)) * 1597334677u;
                uint3 _13118 = uint3(int3(_12872 + float3(0.0, 1.0, 1.0)));
                uint _13131 = (((_13118.x * 1597334677u) ^ (_13118.y * 3812015801u)) ^ (_13118.z * 2798796415u)) * 1597334677u;
                uint3 _13146 = uint3(int3(_12872 + float3(1.0)));
                uint _13159 = (((_13146.x * 1597334677u) ^ (_13146.y * 3812015801u)) ^ (_13146.z * 2798796415u)) * 1597334677u;
                float _12524 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_12963 ^ (_12963 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12991 ^ (_12991 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12892), mix(float((_13019 ^ (_13019 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13047 ^ (_13047 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12892), _12908), mix(mix(float((_13075 ^ (_13075 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13103 ^ (_13103 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12892), mix(float((_13131 ^ (_13131 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13159 ^ (_13159 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12892), _12908), _12883.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10882);
                float _12533 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_12650 ^ (_12650 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12678 ^ (_12678 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12579), mix(float((_12706 ^ (_12706 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12734 ^ (_12734 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12579), _12595), mix(mix(float((_12762 ^ (_12762 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12790 ^ (_12790 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12579), mix(float((_12818 ^ (_12818 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12846 ^ (_12846 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12579), _12595), _12570.z)) - 1.0), 24.0) + _12524) * smoothstep(_3187._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10882);
                _25034 = _11032;
                _25032 = 1.0 - _11032;
                _25028 = mix(mix(float3(0.0040000001899898052215576171875), _11510 * (1.0 - ((_3187._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _11444))), float3(smoothstep(_3187._m5.w - 0.02500000037252902984619140625, _3187._m5.w + 0.02500000037252902984619140625, _11444))), mix(_3187._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10882))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_12533 * _3187._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _3187._m6.x)), float3(_11032));
            }
            else
            {
                float2 _13189 = _10880 / float2(fast::max(_10882, 9.9999997473787516355514526367188e-05));
                float3 _13197 = float3(_13189 * 6.0, (_10882 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _13258 = floor(_13197);
                float3 _13261 = _13197 - _13258;
                float3 _13269 = (_13261 * _13261) * (float3(3.0) - (_13261 * 2.0));
                uint3 _13336 = uint3(int3(_13258));
                uint _13349 = (((_13336.x * 1597334677u) ^ (_13336.y * 3812015801u)) ^ (_13336.z * 2798796415u)) * 1597334677u;
                uint3 _13364 = uint3(int3(_13258 + float3(1.0, 0.0, 0.0)));
                uint _13377 = (((_13364.x * 1597334677u) ^ (_13364.y * 3812015801u)) ^ (_13364.z * 2798796415u)) * 1597334677u;
                float _13278 = _13269.x;
                uint3 _13392 = uint3(int3(_13258 + float3(0.0, 1.0, 0.0)));
                uint _13405 = (((_13392.x * 1597334677u) ^ (_13392.y * 3812015801u)) ^ (_13392.z * 2798796415u)) * 1597334677u;
                uint3 _13420 = uint3(int3(_13258 + float3(1.0, 1.0, 0.0)));
                uint _13433 = (((_13420.x * 1597334677u) ^ (_13420.y * 3812015801u)) ^ (_13420.z * 2798796415u)) * 1597334677u;
                float _13294 = _13269.y;
                uint3 _13448 = uint3(int3(_13258 + float3(0.0, 0.0, 1.0)));
                uint _13461 = (((_13448.x * 1597334677u) ^ (_13448.y * 3812015801u)) ^ (_13448.z * 2798796415u)) * 1597334677u;
                uint3 _13476 = uint3(int3(_13258 + float3(1.0, 0.0, 1.0)));
                uint _13489 = (((_13476.x * 1597334677u) ^ (_13476.y * 3812015801u)) ^ (_13476.z * 2798796415u)) * 1597334677u;
                uint3 _13504 = uint3(int3(_13258 + float3(0.0, 1.0, 1.0)));
                uint _13517 = (((_13504.x * 1597334677u) ^ (_13504.y * 3812015801u)) ^ (_13504.z * 2798796415u)) * 1597334677u;
                uint3 _13532 = uint3(int3(_13258 + float3(1.0)));
                uint _13545 = (((_13532.x * 1597334677u) ^ (_13532.y * 3812015801u)) ^ (_13532.z * 2798796415u)) * 1597334677u;
                float3 _13206 = float3(_13189 * 15.0, (_10882 * 5.0) + 9.30000019073486328125);
                float3 _13571 = floor(_13206);
                float3 _13574 = _13206 - _13571;
                float3 _13582 = (_13574 * _13574) * (float3(3.0) - (_13574 * 2.0));
                uint3 _13649 = uint3(int3(_13571));
                uint _13662 = (((_13649.x * 1597334677u) ^ (_13649.y * 3812015801u)) ^ (_13649.z * 2798796415u)) * 1597334677u;
                uint3 _13677 = uint3(int3(_13571 + float3(1.0, 0.0, 0.0)));
                uint _13690 = (((_13677.x * 1597334677u) ^ (_13677.y * 3812015801u)) ^ (_13677.z * 2798796415u)) * 1597334677u;
                float _13591 = _13582.x;
                uint3 _13705 = uint3(int3(_13571 + float3(0.0, 1.0, 0.0)));
                uint _13718 = (((_13705.x * 1597334677u) ^ (_13705.y * 3812015801u)) ^ (_13705.z * 2798796415u)) * 1597334677u;
                uint3 _13733 = uint3(int3(_13571 + float3(1.0, 1.0, 0.0)));
                uint _13746 = (((_13733.x * 1597334677u) ^ (_13733.y * 3812015801u)) ^ (_13733.z * 2798796415u)) * 1597334677u;
                float _13607 = _13582.y;
                uint3 _13761 = uint3(int3(_13571 + float3(0.0, 0.0, 1.0)));
                uint _13774 = (((_13761.x * 1597334677u) ^ (_13761.y * 3812015801u)) ^ (_13761.z * 2798796415u)) * 1597334677u;
                uint3 _13789 = uint3(int3(_13571 + float3(1.0, 0.0, 1.0)));
                uint _13802 = (((_13789.x * 1597334677u) ^ (_13789.y * 3812015801u)) ^ (_13789.z * 2798796415u)) * 1597334677u;
                uint3 _13817 = uint3(int3(_13571 + float3(0.0, 1.0, 1.0)));
                uint _13830 = (((_13817.x * 1597334677u) ^ (_13817.y * 3812015801u)) ^ (_13817.z * 2798796415u)) * 1597334677u;
                uint3 _13845 = uint3(int3(_13571 + float3(1.0)));
                uint _13858 = (((_13845.x * 1597334677u) ^ (_13845.y * 3812015801u)) ^ (_13845.z * 2798796415u)) * 1597334677u;
                float _13223 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_13662 ^ (_13662 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13690 ^ (_13690 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13591), mix(float((_13718 ^ (_13718 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13746 ^ (_13746 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13591), _13607), mix(mix(float((_13774 ^ (_13774 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13802 ^ (_13802 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13591), mix(float((_13830 ^ (_13830 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13858 ^ (_13858 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13591), _13607), _13582.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10882);
                float _13232 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_13349 ^ (_13349 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13377 ^ (_13377 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13278), mix(float((_13405 ^ (_13405 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13433 ^ (_13433 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13278), _13294), mix(mix(float((_13461 ^ (_13461 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13489 ^ (_13489 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13278), mix(float((_13517 ^ (_13517 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13545 ^ (_13545 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13278), _13294), _13269.z)) - 1.0), 24.0) + _13223) * smoothstep(_3187._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10882);
                _25034 = 1.0;
                _25032 = 0.0;
                _25028 = mix(_3187._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10882))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_13232 * _3187._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_3187._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_3187._m4.w, _3187._m4.w + 0.070000000298023223876953125, _10882))));
            }
            float _11092 = _10880.y;
            float _11107 = _10888 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_10880.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _11092)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_11092))));
            float _11109 = mix(1.0, _11107, 0.60000002384185791015625);
            float _11112 = dot(_5798, _5780);
            float3 _11146 = mix(_5798, _25023, float3(_25032));
            float3 _11150 = reflect(-_5787, _5798);
            bool _13875 = _367._m29.x > 0.5;
            float3 _25052;
            float3 _25059;
            if (_13875)
            {
                float _13942 = _11146.x;
                float _13947 = _11146.z;
                float _13949 = (_367._m29.z * _13942) - (_367._m29.w * _13947);
                float _13951 = _11146.y;
                float _13962 = (_367._m29.w * _13942) + (_367._m29.z * _13947);
                float _13980 = 1.09254801273345947265625 * _13949;
                spvUnsafeArray<float, 9> _22356 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13951, 0.48860299587249755859375 * _13962, 0.48860299587249755859375 * _13949, _13980 * _13951, (1.09254801273345947265625 * _13951) * _13962, 0.3153919875621795654296875 * (((3.0 * _13962) * _13962) - 1.0), _13980 * _13962, 0.546274006366729736328125 * ((_13949 * _13949) - (_13951 * _13951)) });
                spvUnsafeArray<float, 9> _13894 = _22356;
                float3 _25037;
                _25037 = float3(0.0);
                for (int _25036 = 0; _25036 < 9; )
                {
                    _25037 += (_1900.read(uint2((int2(496, 256) + int2(_25036, 0))), 0).xyz * _13894[_25036]);
                    _25036++;
                    continue;
                }
                float _14075 = _11150.x;
                float _14080 = _11150.z;
                float2 _14112 = float2((precise::atan2((_367._m29.z * _14075) - (_367._m29.w * _14080), -((_367._m29.w * _14075) + (_367._m29.z * _14080))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_11150.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _14133 = (_14112 * float2(512.0, 256.0)) - float2(0.5);
                float2 _14135 = floor(_14133);
                float2 _14138 = _14133 - _14135;
                int _14141 = int(_14135.x);
                int _14144 = int(_14135.y);
                int _25038;
                if (_14141 < 0)
                {
                    _25038 = _14141 + 512;
                }
                else
                {
                    _25038 = _14141;
                }
                int _25039;
                if (_25038 >= 512)
                {
                    _25039 = _25038 - 512;
                }
                else
                {
                    _25039 = _25038;
                }
                int _14164 = _25039 + 1;
                int _25937 = (_14164 == 512) ? 0 : _14164;
                int _14179 = min((_14144 + 1), 255);
                int _14181 = max(_14144, 0);
                float3 _14234 = float3(_14138.x);
                float2 _14266 = (_14112 * float2(256.0, 128.0)) - float2(0.5);
                float2 _14268 = floor(_14266);
                float2 _14271 = _14266 - _14268;
                int _14274 = int(_14268.x);
                int _14277 = int(_14268.y);
                int _25045;
                if (_14274 < 0)
                {
                    _25045 = _14274 + 256;
                }
                else
                {
                    _25045 = _14274;
                }
                int _25046;
                if (_25045 >= 256)
                {
                    _25046 = _25045 - 256;
                }
                else
                {
                    _25046 = _25045;
                }
                int _14297 = _25046 + 1;
                int _25938 = (_14297 == 256) ? 0 : _14297;
                int _14312 = min((_14277 + 1), 127);
                int _14314 = max(_14277, 0);
                float3 _14367 = float3(_14271.x);
                _25059 = mix(mix(mix(_1900.read(uint2(int2(_25039, _14181)), 0).xyz, _1900.read(uint2(int2(_25937, _14181)), 0).xyz, _14234), mix(_1900.read(uint2(int2(_25039, _14179)), 0).xyz, _1900.read(uint2(int2(_25937, _14179)), 0).xyz, _14234), float3(_14138.y)), mix(mix(_1900.read(uint2((int2(0, 256) + int2(_25046, _14314))), 0).xyz, _1900.read(uint2((int2(0, 256) + int2(_25938, _14314))), 0).xyz, _14367), mix(_1900.read(uint2((int2(0, 256) + int2(_25046, _14312))), 0).xyz, _1900.read(uint2((int2(0, 256) + int2(_25938, _14312))), 0).xyz, _14367), float3(_14271.y)), float3(0.3499999940395355224609375)) * _367._m29.y;
                _25052 = fast::max(_25037, float3(0.0)) * _367._m29.y;
            }
            else
            {
                float3 _14395 = mix(_367._m9.xyz, _367._m8.xyz, float3((_11146.y * 0.5) + 0.5)) * _367._m8.w;
                _25059 = mix(mix(_367._m9.xyz, _367._m8.xyz, float3((_11150.y * 0.5) + 0.5)) * _367._m8.w, _14395, float3(0.070000000298023223876953125));
                _25052 = _14395;
            }
            float3 _11162 = (((float3((fast::max((dot(_25023, _5780) * 0.64999997615814208984375) + (_11112 * 0.3499999940395355224609375), 0.0) * _25032) + (fast::max((_11112 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _25034)) * _5842) * _24400) * _11109) + ((_25052 * _24415) * _11107);
            float _11166 = fast::max(dot(_5798, _5787), 9.9999997473787516355514526367188e-05);
            float _11172 = fast::clamp(_11112, 0.0, 1.0);
            float _11185 = fast::clamp(dot(_5798, _5792), 0.0, 1.0);
            float _14438 = ((_11185 * _11185) * (-0.999975979328155517578125)) + 1.0;
            float _14462 = sqrt(((_11166 * _11166) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _11203 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5787, _5792), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14438) * _14438) * fast::max((_11172 * _14462) + (_11166 * sqrt(((_11172 * _11172) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _11172) * _5842) * _24400) * _11109;
            float3 _25071;
            float3 _25085;
            if (_367._m13.w > 0.5)
            {
                float2 _14507 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
                uint _14535 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2943) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _14507.y) * _367._m13.x) + _14507.x);
                uint _14537 = _14535 >> uint(2);
                uint _14539 = _14535 & 3u;
                uint _14543 = _3072._m0[_14537][_14539] & 65535u;
                uint _14545 = _3072._m0[_14537][_14539] >> uint(16);
                float3 _25072;
                float3 _25086;
                _25086 = _11162;
                _25072 = _11203;
                for (uint _25068 = _14543; _25068 < (_14543 + _14545); )
                {
                    uint _14551 = _25068 / 3u;
                    uint _14564 = (_3093._m0[_14551 >> uint(2)][_14551 & 3u] >> ((_25068 - (_14551 * 3u)) * 10u)) & 1023u;
                    float3 _14581 = _2936._m0[_14564].xyz - in.m_2943;
                    float _14584 = dot(_14581, _14581);
                    float _14588 = _14584 * _2936._m0[_14564].w;
                    float _14593 = fast::clamp(1.0 - (_14588 * _14588), 0.0, 1.0);
                    float3 _14598 = _14581 * rsqrt(fast::max(_14584, 9.9999999392252902907785028219223e-09));
                    float _14616 = fast::clamp((dot(-_14598, _2978._m0[_14564].xyz) * _2970._m0[_14564].w) + _2978._m0[_14564].w, 0.0, 1.0);
                    float3 _11229 = (_2970._m0[_14564].xyz * ((((_14593 * _14593) * _14616) * _14616) / fast::max(_14584, 9.9999997473787516355514526367188e-05))) * _11109;
                    float _11233 = dot(_5798, _14598);
                    float3 _11264 = fast::normalize(_14598 + _5787);
                    float _11266 = fast::clamp(_11233, 0.0, 1.0);
                    float _11279 = fast::clamp(dot(_5798, _11264), 0.0, 1.0);
                    float _14655 = ((_11279 * _11279) * (-0.999975979328155517578125)) + 1.0;
                    _25086 += (float3((fast::max((dot(_25023, _14598) * 0.64999997615814208984375) + (_11233 * 0.3499999940395355224609375), 0.0) * _25032) + (fast::max((_11233 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _25034)) * _11229);
                    _25072 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5787, _11264), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14655) * _14655) * fast::max((_11266 * _14462) + (_11166 * sqrt(((_11266 * _11266) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _11266) * _11229);
                    _25068++;
                    continue;
                }
                _25085 = _25086;
                _25071 = _25072;
            }
            else
            {
                _25085 = _11162;
                _25071 = _11203;
            }
            float2 _25069;
            if (_13875)
            {
                _25069 = _2006.sample(_2008, (((float2(_11166, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _25069 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _11166)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _11311 = (float3(0.02500000037252902984619140625) * _25069.x) + float3(_25069.y);
            float3 _11319 = _25071 + ((_11311 * _25059) * mix(1.0, _11107, 0.699999988079071044921875));
            _25287 = _11319;
            _25127 = (((_25028 * _24329) * _25085) * (float3(1.0) - _11311)) + _11319;
        }
        else
        {
            float3 _24418;
            do
            {
                if ((_3187._m3.x <= 0.0) || (_3187._m3.y <= 0.0))
                {
                    _24418 = _24347;
                    break;
                }
                float3 _15265 = dfdx(in.m_2355);
                float3 _15267 = dfdy(in.m_2355);
                float _15274 = fast::max(length(_15265), length(_15267)) * _3187._m3.y;
                float _15277 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _15274);
                if (_15277 <= 0.0)
                {
                    _24418 = _24347;
                    break;
                }
                float3 _15285 = in.m_2355 * _3187._m3.y;
                float3 _15396 = floor(_15285);
                float3 _15399 = _15285 - _15396;
                float3 _15407 = (_15399 * _15399) * (float3(3.0) - (_15399 * 2.0));
                uint3 _15606 = uint3(int3(_15396));
                uint _15619 = (((_15606.x * 1597334677u) ^ (_15606.y * 3812015801u)) ^ (_15606.z * 2798796415u)) * 1597334677u;
                float _15626 = float((_15619 ^ (_15619 >> uint(16))) & 65535u);
                float _15627 = _15626 * 1.525902189314365386962890625e-05;
                uint3 _15634 = uint3(int3(_15396 + float3(1.0, 0.0, 0.0)));
                uint _15647 = (((_15634.x * 1597334677u) ^ (_15634.y * 3812015801u)) ^ (_15634.z * 2798796415u)) * 1597334677u;
                float _15655 = float((_15647 ^ (_15647 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15662 = uint3(int3(_15396 + float3(0.0, 1.0, 0.0)));
                uint _15675 = (((_15662.x * 1597334677u) ^ (_15662.y * 3812015801u)) ^ (_15662.z * 2798796415u)) * 1597334677u;
                float _15683 = float((_15675 ^ (_15675 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15690 = uint3(int3(_15396 + float3(1.0, 1.0, 0.0)));
                uint _15703 = (((_15690.x * 1597334677u) ^ (_15690.y * 3812015801u)) ^ (_15690.z * 2798796415u)) * 1597334677u;
                float _15711 = float((_15703 ^ (_15703 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15718 = uint3(int3(_15396 + float3(0.0, 0.0, 1.0)));
                uint _15731 = (((_15718.x * 1597334677u) ^ (_15718.y * 3812015801u)) ^ (_15718.z * 2798796415u)) * 1597334677u;
                float _15739 = float((_15731 ^ (_15731 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15746 = uint3(int3(_15396 + float3(1.0, 0.0, 1.0)));
                uint _15759 = (((_15746.x * 1597334677u) ^ (_15746.y * 3812015801u)) ^ (_15746.z * 2798796415u)) * 1597334677u;
                float _15767 = float((_15759 ^ (_15759 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15774 = uint3(int3(_15396 + float3(0.0, 1.0, 1.0)));
                uint _15787 = (((_15774.x * 1597334677u) ^ (_15774.y * 3812015801u)) ^ (_15774.z * 2798796415u)) * 1597334677u;
                float _15795 = float((_15787 ^ (_15787 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15802 = uint3(int3(_15396 + float3(1.0)));
                uint _15815 = (((_15802.x * 1597334677u) ^ (_15802.y * 3812015801u)) ^ (_15802.z * 2798796415u)) * 1597334677u;
                float _15439 = _15655 - _15627;
                float _15442 = _15683 - _15627;
                float _15445 = _15739 - _15627;
                float _15448 = _15627 - _15655;
                float _15452 = (_15448 - _15683) + _15711;
                float _15459 = ((_15627 - _15683) - _15739) + _15795;
                float _15466 = (_15448 - _15739) + _15767;
                float _15482 = (((((((_15626 * (-1.525902189314365386962890625e-05)) + _15655) + _15683) - _15711) + _15739) - _15767) - _15795) + (float((_15815 ^ (_15815 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15486 = _15407.x;
                float _15491 = _15407.y;
                float _15496 = _15407.z;
                float _15502 = _15452 * _15486;
                float _15510 = _15459 * _15491;
                float _15518 = _15466 * _15496;
                float _15529 = (_15482 * _15486) * _15491;
                float _15533 = ((((((_15627 + (_15439 * _15486)) + (_15442 * _15491)) + (_15445 * _15496)) + (_15502 * _15491)) + (_15510 * _15496)) + (_15518 * _15486)) + (_15529 * _15496);
                float _15290 = 1.0 - _15533;
                float3 _15302 = (_15285 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _15856 = floor(_15302);
                float3 _15859 = _15302 - _15856;
                float3 _15867 = (_15859 * _15859) * (float3(3.0) - (_15859 * 2.0));
                uint3 _16066 = uint3(int3(_15856));
                uint _16079 = (((_16066.x * 1597334677u) ^ (_16066.y * 3812015801u)) ^ (_16066.z * 2798796415u)) * 1597334677u;
                float _16086 = float((_16079 ^ (_16079 >> uint(16))) & 65535u);
                float _16087 = _16086 * 1.525902189314365386962890625e-05;
                uint3 _16094 = uint3(int3(_15856 + float3(1.0, 0.0, 0.0)));
                uint _16107 = (((_16094.x * 1597334677u) ^ (_16094.y * 3812015801u)) ^ (_16094.z * 2798796415u)) * 1597334677u;
                float _16115 = float((_16107 ^ (_16107 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16122 = uint3(int3(_15856 + float3(0.0, 1.0, 0.0)));
                uint _16135 = (((_16122.x * 1597334677u) ^ (_16122.y * 3812015801u)) ^ (_16122.z * 2798796415u)) * 1597334677u;
                float _16143 = float((_16135 ^ (_16135 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16150 = uint3(int3(_15856 + float3(1.0, 1.0, 0.0)));
                uint _16163 = (((_16150.x * 1597334677u) ^ (_16150.y * 3812015801u)) ^ (_16150.z * 2798796415u)) * 1597334677u;
                float _16171 = float((_16163 ^ (_16163 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16178 = uint3(int3(_15856 + float3(0.0, 0.0, 1.0)));
                uint _16191 = (((_16178.x * 1597334677u) ^ (_16178.y * 3812015801u)) ^ (_16178.z * 2798796415u)) * 1597334677u;
                float _16199 = float((_16191 ^ (_16191 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16206 = uint3(int3(_15856 + float3(1.0, 0.0, 1.0)));
                uint _16219 = (((_16206.x * 1597334677u) ^ (_16206.y * 3812015801u)) ^ (_16206.z * 2798796415u)) * 1597334677u;
                float _16227 = float((_16219 ^ (_16219 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16234 = uint3(int3(_15856 + float3(0.0, 1.0, 1.0)));
                uint _16247 = (((_16234.x * 1597334677u) ^ (_16234.y * 3812015801u)) ^ (_16234.z * 2798796415u)) * 1597334677u;
                float _16255 = float((_16247 ^ (_16247 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16262 = uint3(int3(_15856 + float3(1.0)));
                uint _16275 = (((_16262.x * 1597334677u) ^ (_16262.y * 3812015801u)) ^ (_16262.z * 2798796415u)) * 1597334677u;
                float _15908 = _16087 - _16115;
                float _15912 = (_15908 - _16143) + _16171;
                float _15919 = ((_16087 - _16143) - _16199) + _16255;
                float _15926 = (_15908 - _16199) + _16227;
                float _15942 = (((((((_16086 * (-1.525902189314365386962890625e-05)) + _16115) + _16143) - _16171) + _16199) - _16227) - _16255) + (float((_16275 ^ (_16275 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15946 = _15867.x;
                float _15951 = _15867.y;
                float _15956 = _15867.z;
                float3 _15319 = ((float4(_15533, ((_15399 * 6.0) * (float3(1.0) - _15399)) * float3(((_15439 + (_15452 * _15491)) + _15518) + ((_15482 * _15491) * _15496), ((_15442 + (_15459 * _15496)) + _15502) + ((_15482 * _15496) * _15486), ((_15445 + (_15466 * _15486)) + _15510) + _15529)).yzw * (((4.0 * _15290) * _15290) * _15290)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_25916, ((_15859 * 6.0) * (float3(1.0) - _15859)) * float3((((_16115 - _16087) + (_15912 * _15951)) + (_15926 * _15956)) + ((_15942 * _15951) * _15956), (((_16143 - _16087) + (_15919 * _15956)) + (_15912 * _15946)) + ((_15942 * _15956) * _15946), (((_16199 - _16087) + (_15926 * _15946)) + (_15919 * _15951)) + ((_15942 * _15946) * _15951))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _15274 * 2.900000095367431640625)))) * ((0.25 * _3187._m3.x) * _15277);
                float3 _15327 = dfdx(in.m_2943);
                float3 _15329 = dfdy(in.m_2943);
                float3 _15332 = cross(_15329, _24347);
                float _15338 = dot(_15327, _15332);
                float _15340 = abs(_15338);
                if (_15340 < 9.9999996826552253889678874634872e-21)
                {
                    _24418 = _24347;
                    break;
                }
                _24418 = fast::normalize((_24347 * _15340) - (((_15332 * dot(_15319, _15265)) + (cross(_24347, _15327) * dot(_15319, _15267))) * sign(_15338)));
                break;
            } while(false);
            float _14865 = fast::max(dot(_24418, _5787), 9.9999997473787516355514526367188e-05);
            float3 _14873 = mix(float3(0.0280000008642673492431640625), _24329, float3(_24417));
            float3 _14879 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _3187._m0.w, float3(0.0), float3(1.0));
            bool _14882 = _3187._m0.w > 0.0;
            bool _14888;
            if (_14882)
            {
                _14888 = _3187._m1.x > 0.0;
            }
            else
            {
                _14888 = _14882;
            }
            bool _14895 = _14888 && (isunordered(_3187._m1.w, 0.5) || _3187._m1.w <= 0.5);
            float _24419;
            if (_14888)
            {
                _24419 = _3187._m1.y;
            }
            else
            {
                _24419 = 0.0;
            }
            bool _14905 = _24419 > 0.0;
            float _24420;
            if (_14895 || _14905)
            {
                _24420 = fast::clamp(length(fwidth(_5798)) / fast::max(length(fwidth(in.m_2943)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _24420 = 0.0;
            }
            float _14919 = fast::max(_24420, 2.0);
            spvUnsafeArray<float3, 2> _3439;
            spvUnsafeArray<float3, 2> _3446;
            spvUnsafeArray<float3, 2> _3452;
            spvUnsafeArray<float3, 2> _3459;
            if (_14895)
            {
                float3 _16296 = (_3187._m0.xyz * (_3187._m1.x * 0.5)) * _24420;
                for (int _24421 = 0; _24421 < 2; )
                {
                    float3 _16306 = _16296 * ((_24421 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _16309 = _16306 * 1.35562622547149658203125;
                    _3439[_24421] = cos(_16309);
                    _3446[_24421] = sin(_16309);
                    float3 _16319 = _16306 * 2.8569700717926025390625;
                    _3452[_24421] = cos(_16319);
                    _3459[_24421] = sin(_16319);
                    _24421++;
                    continue;
                }
            }
            float3 _24427;
            if (_14895)
            {
                _24427 = fast::normalize(mix(_24418, _5798, float3(_14879.x)));
            }
            else
            {
                _24427 = _24418;
            }
            float3 _24429;
            if (_14895)
            {
                _24429 = fast::normalize(mix(_24418, _5798, float3(_14879.y * 0.60000002384185791015625)));
            }
            else
            {
                _24429 = _24418;
            }
            float3 _24431;
            if (_14895)
            {
                _24431 = fast::normalize(mix(_24418, _5798, float3(_14879.z * 0.4000000059604644775390625)));
            }
            else
            {
                _24431 = _24418;
            }
            float _14972 = dot(_24429, _5780);
            float3 _14976 = float3(dot(_24427, _5780), _14972, dot(_24431, _5780));
            float3 _24434;
            if (_14895)
            {
                float3 _16341 = fast::clamp(_14976, float3(-1.0), float3(1.0));
                float3 _16348 = sqrt(fast::max(float3(1.0) - (_16341 * _16341), float3(0.0)));
                float3 _24433;
                _24433 = float3(0.0);
                for (int _24432 = 0; _24432 < 2; )
                {
                    _24433 += ((((fast::max(_16341, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_16341 * _3439[_24432]) - (_16348 * _3446[_24432]), float3(0.0)) + fast::max((_16341 * _3439[_24432]) + (_16348 * _3446[_24432]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_16341 * _3452[_24432]) - (_16348 * _3459[_24432]), float3(0.0)) + fast::max((_16341 * _3452[_24432]) + (_16348 * _3459[_24432]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_24432 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _24432++;
                    continue;
                }
                _24434 = mix(fast::max(_14976, float3(0.0)), _24433, _14879);
            }
            else
            {
                _24434 = float3(fast::max(_14972, 0.0));
            }
            float3 _14993 = (_24434 * _5842) * _24400;
            float3 _24441;
            do
            {
                float _16462 = fast::clamp(dot(_24418, _5780), 0.0, 1.0);
                if (_16462 <= 0.0)
                {
                    _24441 = float3(0.0);
                    break;
                }
                float _16470 = fast::clamp(dot(_24418, _5792), 0.0, 1.0);
                float _16481 = fast::clamp(_24416 * _3187._m2.x, 0.04500000178813934326171875, 1.0);
                float _16484 = _16481 * _16481;
                float _16544 = _16484 * _16484;
                float _16547 = _16470 * _16470;
                float _16551 = (_16547 * (_16544 - 1.0)) + 1.0;
                float _16569 = _14865 * _14865;
                float _16571 = 1.0 - _16544;
                float _16580 = _16462 * _16462;
                float _16492 = (_16544 / ((3.1415927410125732421875 * _16551) * _16551)) * (0.5 / fast::max((_16462 * sqrt((_16569 * _16571) + _16544)) + (_14865 * sqrt((_16580 * _16571) + _16544)), 9.9999997473787516355514526367188e-06));
                float _24440;
                if (_3187._m2.w > 0.5)
                {
                    float _16501 = fast::clamp(_24416 * _3187._m2.y, 0.04500000178813934326171875, 1.0);
                    float _16504 = _16501 * _16501;
                    float _16599 = _16504 * _16504;
                    float _16606 = (_16547 * (_16599 - 1.0)) + 1.0;
                    float _16626 = 1.0 - _16599;
                    _24440 = mix(_16492, (_16599 / ((3.1415927410125732421875 * _16606) * _16606)) * (0.5 / fast::max((_16462 * sqrt((_16569 * _16626) + _16599)) + (_14865 * sqrt((_16580 * _16626) + _16599)), 9.9999997473787516355514526367188e-06)), _3187._m2.z);
                }
                else
                {
                    _24440 = _16492;
                }
                _24441 = (_14873 + ((float3(1.0) - _14873) * powr(1.0 - fast::clamp(dot(_5787, _5792), 0.0, 1.0), 5.0))) * ((_24440 * 3.1415927410125732421875) * _16462);
                break;
            } while(false);
            float3 _15006 = (_24441 * _5842) * _24400;
            bool _15017;
            if (_14905)
            {
                _15017 = dot(_5798, _5780) < 0.100000001490116119384765625;
            }
            else
            {
                _15017 = _14905;
            }
            bool _15023;
            if (_15017)
            {
                _15023 = _367._m4.w > 0.0;
            }
            else
            {
                _15023 = _15017;
            }
            float3 _24624;
            if (_15023)
            {
                float3 _24522;
                if (_5803)
                {
                    float3 _24521;
                    do
                    {
                        int _16675 = int(_367._m21.x);
                        if ((_367._m5.w < 0.5) || (_16675 == 0))
                        {
                            float _16783 = (1200.0 / _14919) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                            float _16790 = (-_16783) * _16783;
                            _24521 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16790 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16790 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16790 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16790 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16790 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16790 * 0.13495276868343353271484375));
                            break;
                        }
                        float _16694 = dot(_367._m20.xyz, in.m_2943) + _367._m20.w;
                        int _24446;
                        _24446 = 0;
                        for (;;)
                        {
                            bool _16700 = _24446 < (_16675 - 1);
                            bool _16708;
                            if (_16700)
                            {
                                _16708 = _16694 > _367._m16[_24446];
                            }
                            else
                            {
                                _16708 = _16700;
                            }
                            if (_16708)
                            {
                                _24446++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_16694 > _367._m16[_24446])
                        {
                            float _16828 = (1200.0 / _14919) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                            float _16835 = (-_16828) * _16828;
                            _24521 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16835 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16835 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16835 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16835 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16835 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16835 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _16880;
                        float3 _16732 = in.m_2943 - (_5798 * fast::max(_367._m18[_24446] * 2.0, 0.0040000001899898052215576171875));
                        float _24465;
                        do
                        {
                            _16880 = _367._m14[_24446];
                            float4 _16886 = _16880 * float4(_16732 + (_5780 * 0.0199999995529651641845703125), 1.0);
                            float _16889 = _16886.x;
                            bool _16890 = _16889 < 0.0;
                            bool _16897;
                            if (!_16890)
                            {
                                _16897 = _16889 > 1.0;
                            }
                            else
                            {
                                _16897 = _16890;
                            }
                            bool _16904;
                            if (!_16897)
                            {
                                _16904 = _16886.y < 0.0;
                            }
                            else
                            {
                                _16904 = _16897;
                            }
                            bool _16911;
                            if (!_16904)
                            {
                                _16911 = _16886.y > 1.0;
                            }
                            else
                            {
                                _16911 = _16904;
                            }
                            if (_16911)
                            {
                                _24465 = 1.0;
                                break;
                            }
                            float _16948;
                            float2 _16924 = float2(float(_24446 & 1), float(_24446 >> 1)) * _367._m23.xy;
                            float _16927 = fast::min(_16886.z, 1.0);
                            float _24448;
                            do
                            {
                                _16948 = _367._m25.z;
                                if (_16948 <= 0.0)
                                {
                                    _24448 = _367._m22.z;
                                    break;
                                }
                                _24448 = fast::max(_367._m25.w * (length(float3(_16880[0].x, _16880[1].x, _16880[2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _16998 = _16924 + (_16886.xy * _367._m23.xy);
                            float2 _17011 = _367._m22.xy * 0.5;
                            float4 _17024 = float4(_16924 + _17011, (_16924 + _367._m23.xy) - _17011);
                            float _24463;
                            do
                            {
                                int _17041 = int(_16948);
                                if (_17041 > 0)
                                {
                                    float2 _17075 = _367._m22.xy * _24448;
                                    float _17077 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _17085 = 1.0 / float(_17041);
                                    float _24461;
                                    float _24462;
                                    float2 _24464;
                                    _24464 = float2(cos(_17077), sin(_17077));
                                    _24462 = 0.0;
                                    _24461 = 0.0;
                                    for (int _24460 = 0; _24460 < _17041; )
                                    {
                                        float _17096 = (float(_24460) + 0.5) * _17085;
                                        float2 _17100 = _24464 * sqrt(_17096);
                                        float _17103 = 1.0 - (0.5 * _17096);
                                        _24464 = float2((_24464.x * (-0.7373688220977783203125)) - (_24464.y * 0.675490319728851318359375), (_24464.x * 0.675490319728851318359375) + (_24464.y * (-0.7373688220977783203125)));
                                        _24462 += _17103;
                                        _24461 += (_17103 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_16998 + (_17100 * _17075), _17024.xy, _17024.zw), _16927).xy, _16927));
                                        _24460++;
                                        continue;
                                    }
                                    _24463 = _24461 / _24462;
                                    break;
                                }
                                float _24459;
                                do
                                {
                                    int _17189 = int(_367._m22.z);
                                    if (_17189 <= 0)
                                    {
                                        _24459 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_16998, _17024.xy, _17024.zw), _16927).xy, _16927);
                                        break;
                                    }
                                    float2 _17212 = (_16998 / _367._m22.xy) + float2(0.5);
                                    float2 _17213 = floor(_17212);
                                    float2 _17218 = _17212 - _17213;
                                    float2 _17221 = _17213 - float2(0.5);
                                    bool _17225 = _17189 == 1;
                                    spvUnsafeArray<float2, 3> _17173;
                                    spvUnsafeArray<float2, 3> _17174;
                                    if (_17225)
                                    {
                                        float2 _17228 = _17218 * 2.0;
                                        _17173[0] = float2(3.0) - _17228;
                                        _17173[1] = float2(1.0) + _17228;
                                        _17174[0] = ((float2(2.0) - _17218) / _17173[0]) - float2(1.0);
                                        _17174[1] = (_17218 / _17173[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _17255 = _17218 * 3.0;
                                        _17173[0] = float2(4.0) - _17255;
                                        _17173[1] = float2(7.0);
                                        _17173[2] = float2(1.0) + _17255;
                                        _17174[0] = ((float2(3.0) - (_17218 * 2.0)) / _17173[0]) - float2(2.0);
                                        _17174[1] = (float2(3.0) + _17218) / _17173[1];
                                        _17174[2] = (_17218 / _17173[2]) + float2(2.0);
                                    }
                                    int _25940 = _17225 ? 2 : 3;
                                    int _24449;
                                    float _24452;
                                    _24452 = 0.0;
                                    _24449 = 0;
                                    float _24458;
                                    for (; _24449 < _25940; _24452 = _24458, _24449++)
                                    {
                                        _24458 = _24452;
                                        for (int _24455 = 0; _24455 < _25940; )
                                        {
                                            _24458 += ((_17173[_24455].x * _17173[_24449].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_17221 + float2(_17174[_24455].x, _17174[_24449].y)), _17024.xy, _17024.zw), _16927).xy, _16927));
                                            _24455++;
                                            continue;
                                        }
                                    }
                                    _24459 = _24452 * (_17225 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24463 = _24459;
                                break;
                            } while(false);
                            _24465 = _24463;
                            break;
                        } while(false);
                        if (_24465 <= 0.0)
                        {
                            _24521 = float3(0.0);
                            break;
                        }
                        float3 _24467;
                        float3 _24468;
                        _24468 = float3(1.0);
                        _24467 = float3(0.0);
                        float3 _16766;
                        float3 _17393;
                        spvUnsafeArray<float2, 3> _17702;
                        spvUnsafeArray<float2, 3> _17703;
                        for (int _24466 = 0; _24466 < 4; _24468 = _17393, _24467 = _16766, _24466++)
                        {
                            float _17357 = (_3292[_24466] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                            float _17364 = (-_17357) * _17357;
                            _17393 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17364 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17364 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17364 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17364 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17364 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17364 * 0.13495276868343353271484375));
                            float _24498;
                            do
                            {
                                float4 _17415 = _16880 * float4(_16732 + (_5780 * _3292[_24466]), 1.0);
                                float _17418 = _17415.x;
                                bool _17419 = _17418 < 0.0;
                                bool _17426;
                                if (!_17419)
                                {
                                    _17426 = _17418 > 1.0;
                                }
                                else
                                {
                                    _17426 = _17419;
                                }
                                bool _17433;
                                if (!_17426)
                                {
                                    _17433 = _17415.y < 0.0;
                                }
                                else
                                {
                                    _17433 = _17426;
                                }
                                bool _17440;
                                if (!_17433)
                                {
                                    _17440 = _17415.y > 1.0;
                                }
                                else
                                {
                                    _17440 = _17433;
                                }
                                if (_17440)
                                {
                                    _24498 = 1.0;
                                    break;
                                }
                                float _17477;
                                float2 _17453 = float2(float(_24446 & 1), float(_24446 >> 1)) * _367._m23.xy;
                                float _17456 = fast::min(_17415.z, 1.0);
                                float _24481;
                                do
                                {
                                    _17477 = _367._m25.z;
                                    if (_17477 <= 0.0)
                                    {
                                        _24481 = _367._m22.z;
                                        break;
                                    }
                                    _24481 = fast::max(_367._m25.w * (length(float3(_16880[0].x, _16880[1].x, _16880[2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _17527 = _17453 + (_17415.xy * _367._m23.xy);
                                float2 _17540 = _367._m22.xy * 0.5;
                                float4 _17553 = float4(_17453 + _17540, (_17453 + _367._m23.xy) - _17540);
                                float _24496;
                                do
                                {
                                    int _17570 = int(_17477);
                                    if (_17570 > 0)
                                    {
                                        float2 _17604 = _367._m22.xy * _24481;
                                        float _17606 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _17614 = 1.0 / float(_17570);
                                        float _24494;
                                        float _24495;
                                        float2 _24497;
                                        _24497 = float2(cos(_17606), sin(_17606));
                                        _24495 = 0.0;
                                        _24494 = 0.0;
                                        for (int _24493 = 0; _24493 < _17570; )
                                        {
                                            float _17625 = (float(_24493) + 0.5) * _17614;
                                            float _17632 = 1.0 - (0.5 * _17625);
                                            float2 _17642 = fast::clamp(_17527 + ((_24497 * sqrt(_17625)) * _17604), _17553.xy, _17553.zw);
                                            _24497 = float2((_24497.x * (-0.7373688220977783203125)) - (_24497.y * 0.675490319728851318359375), (_24497.x * 0.675490319728851318359375) + (_24497.y * (-0.7373688220977783203125)));
                                            _24495 += _17632;
                                            _24494 += (_17632 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_17642, _17456).xy, _17456));
                                            _24493++;
                                            continue;
                                        }
                                        _24496 = _24494 / _24495;
                                        break;
                                    }
                                    float _24492;
                                    do
                                    {
                                        int _17718 = int(_367._m22.z);
                                        if (_17718 <= 0)
                                        {
                                            _24492 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_17527, _17553.xy, _17553.zw), _17456).xy, _17456);
                                            break;
                                        }
                                        float2 _17741 = (_17527 / _367._m22.xy) + float2(0.5);
                                        float2 _17742 = floor(_17741);
                                        float2 _17747 = _17741 - _17742;
                                        float2 _17750 = _17742 - float2(0.5);
                                        bool _17754 = _17718 == 1;
                                        if (_17754)
                                        {
                                            float2 _17757 = _17747 * 2.0;
                                            _17702[0] = float2(3.0) - _17757;
                                            _17702[1] = float2(1.0) + _17757;
                                            _17703[0] = ((float2(2.0) - _17747) / _17702[0]) - float2(1.0);
                                            _17703[1] = (_17747 / _17702[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _17784 = _17747 * 3.0;
                                            _17702[0] = float2(4.0) - _17784;
                                            _17702[1] = float2(7.0);
                                            _17702[2] = float2(1.0) + _17784;
                                            _17703[0] = ((float2(3.0) - (_17747 * 2.0)) / _17702[0]) - float2(2.0);
                                            _17703[1] = (float2(3.0) + _17747) / _17702[1];
                                            _17703[2] = (_17747 / _17702[2]) + float2(2.0);
                                        }
                                        int _25942 = _17754 ? 2 : 3;
                                        int _24482;
                                        float _24485;
                                        _24485 = 0.0;
                                        _24482 = 0;
                                        float _24491;
                                        for (; _24482 < _25942; _24485 = _24491, _24482++)
                                        {
                                            _24491 = _24485;
                                            for (int _24488 = 0; _24488 < _25942; )
                                            {
                                                _24491 += ((_17702[_24488].x * _17702[_24482].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_17750 + float2(_17703[_24488].x, _17703[_24482].y)), _17553.xy, _17553.zw), _17456).xy, _17456));
                                                _24488++;
                                                continue;
                                            }
                                        }
                                        _24492 = _24485 * (_17754 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _24496 = _24492;
                                    break;
                                } while(false);
                                _24498 = _24496;
                                break;
                            } while(false);
                            _16766 = _24467 + ((_24468 - _17393) * _24498);
                        }
                        _24521 = _24467;
                        break;
                    } while(false);
                    _24522 = _24521;
                }
                else
                {
                    float _17886 = (1200.0 / _14919) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                    float _17893 = (-_17886) * _17886;
                    _24522 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17893 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17893 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17893 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17893 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17893 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17893 * 0.13495276868343353271484375));
                }
                float _15040 = dot(_5798, _5780);
                _24624 = _14993 + ((_24522 * _5842) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _15040) * fast::clamp(0.300000011920928955078125 - _15040, 0.0, 1.0)) * _24419) * 2.0));
            }
            else
            {
                _24624 = _14993;
            }
            float3 _24623;
            float3 _24635;
            if (_367._m13.w > 0.5)
            {
                float2 _17958 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
                uint _17986 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2943) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _17958.y) * _367._m13.x) + _17958.x);
                uint _17988 = _17986 >> uint(2);
                uint _17990 = _17986 & 3u;
                uint _17994 = _3072._m0[_17988][_17990] & 65535u;
                uint _17996 = _3072._m0[_17988][_17990] >> uint(16);
                float3 _24625;
                float3 _24666;
                _24666 = _15006;
                _24625 = _24624;
                float3 _15126;
                spvUnsafeArray<float2, 3> _18560;
                spvUnsafeArray<float2, 3> _18561;
                spvUnsafeArray<float2, 3> _18923;
                spvUnsafeArray<float2, 3> _18924;
                spvUnsafeArray<float2, 3> _20027;
                spvUnsafeArray<float2, 3> _20028;
                spvUnsafeArray<float2, 3> _20390;
                spvUnsafeArray<float2, 3> _20391;
                spvUnsafeArray<float2, 3> _21090;
                spvUnsafeArray<float2, 3> _21091;
                spvUnsafeArray<float2, 3> _21453;
                spvUnsafeArray<float2, 3> _21454;
                float3 _25738;
                for (uint _24554 = _17994; _24554 < (_17994 + _17996); _24666 = _15126, _24625 = _25738, _24554++)
                {
                    uint _18002 = _24554 / 3u;
                    uint _18015 = (_3093._m0[_18002 >> uint(2)][_18002 & 3u] >> ((_24554 - (_18002 * 3u)) * 10u)) & 1023u;
                    float3 _18032 = _2936._m0[_18015].xyz - in.m_2943;
                    float _18035 = dot(_18032, _18032);
                    float _18039 = _18035 * _2936._m0[_18015].w;
                    float _18044 = fast::clamp(1.0 - (_18039 * _18039), 0.0, 1.0);
                    float3 _18049 = _18032 * rsqrt(fast::max(_18035, 9.9999999392252902907785028219223e-09));
                    float _18067 = fast::clamp((dot(-_18049, _2978._m0[_18015].xyz) * _2970._m0[_18015].w) + _2978._m0[_18015].w, 0.0, 1.0);
                    float3 _18080 = _2970._m0[_18015].xyz * ((((_18044 * _18044) * _18067) * _18067) / fast::max(_18035, 9.9999997473787516355514526367188e-05));
                    float _24704;
                    if (_5803)
                    {
                        float _24703;
                        do
                        {
                            uint _18118 = uint(_367._m21.z);
                            if (_18015 < _18118)
                            {
                                float _18140 = _367._m26[_18015].z * fast::max((_367._m15[_18015] * float4(in.m_2943, 1.0)).w, 0.0);
                                float4 _18164 = _367._m15[_18015] * float4((in.m_2943 + (_5798 * (_18140 * _367._m25.x))) + (_18049 * (_18140 * _367._m25.y)), 1.0);
                                float _18166 = _18164.w;
                                if (_18166 <= 0.0)
                                {
                                    _24703 = 1.0;
                                    break;
                                }
                                float3 _18175 = _18164.xyz / float3(_18166);
                                float _18177 = _18175.x;
                                bool _18178 = _18177 < 0.0;
                                bool _18185;
                                if (!_18178)
                                {
                                    _18185 = _18177 > 1.0;
                                }
                                else
                                {
                                    _18185 = _18178;
                                }
                                bool _18192;
                                if (!_18185)
                                {
                                    _18192 = _18175.y < 0.0;
                                }
                                else
                                {
                                    _18192 = _18185;
                                }
                                bool _18199;
                                if (!_18192)
                                {
                                    _18199 = _18175.y > 1.0;
                                }
                                else
                                {
                                    _18199 = _18192;
                                }
                                bool _18206;
                                if (!_18199)
                                {
                                    _18206 = _18175.z > 1.0;
                                }
                                else
                                {
                                    _18206 = _18199;
                                }
                                if (_18206)
                                {
                                    _24703 = 1.0;
                                    break;
                                }
                                float _18212 = _18175.z;
                                float2 _18385 = _367._m26[_18015].xy + (_18175.xy * _367._m23.zw);
                                float2 _18398 = _367._m22.xy * 0.5;
                                float4 _18411 = float4(_367._m26[_18015].xy + _18398, (_367._m26[_18015].xy + _367._m23.zw) - _18398);
                                float _24701;
                                do
                                {
                                    int _18428 = int(_367._m25.z);
                                    if (_18428 > 0)
                                    {
                                        float2 _18462 = _367._m22.xy * _367._m25.w;
                                        float _18464 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _18472 = 1.0 / float(_18428);
                                        float _24699;
                                        float _24700;
                                        float2 _24702;
                                        _24702 = float2(cos(_18464), sin(_18464));
                                        _24700 = 0.0;
                                        _24699 = 0.0;
                                        for (int _24698 = 0; _24698 < _18428; )
                                        {
                                            float _18483 = (float(_24698) + 0.5) * _18472;
                                            float2 _18487 = _24702 * sqrt(_18483);
                                            float _18490 = 1.0 - (0.5 * _18483);
                                            _24702 = float2((_24702.x * (-0.7373688220977783203125)) - (_24702.y * 0.675490319728851318359375), (_24702.x * 0.675490319728851318359375) + (_24702.y * (-0.7373688220977783203125)));
                                            _24700 += _18490;
                                            _24699 += (_18490 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18385 + (_18487 * _18462), _18411.xy, _18411.zw), _18212).xy, _18212));
                                            _24698++;
                                            continue;
                                        }
                                        _24701 = _24699 / _24700;
                                        break;
                                    }
                                    float _24697;
                                    do
                                    {
                                        int _18576 = int(_367._m22.z);
                                        if (_18576 <= 0)
                                        {
                                            float2 _18586 = fast::clamp(_18385, _18411.xy, _18411.zw);
                                            _24697 = spvDepthCast(_387).sample_compare(_387Smplr, float3(_18586, _18212).xy, _18212);
                                            break;
                                        }
                                        float2 _18599 = (_18385 / _367._m22.xy) + float2(0.5);
                                        float2 _18600 = floor(_18599);
                                        float2 _18605 = _18599 - _18600;
                                        float2 _18608 = _18600 - float2(0.5);
                                        bool _18612 = _18576 == 1;
                                        if (_18612)
                                        {
                                            float2 _18615 = _18605 * 2.0;
                                            _18560[0] = float2(3.0) - _18615;
                                            _18560[1] = float2(1.0) + _18615;
                                            _18561[0] = ((float2(2.0) - _18605) / _18560[0]) - float2(1.0);
                                            _18561[1] = (_18605 / _18560[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _18642 = _18605 * 3.0;
                                            _18560[0] = float2(4.0) - _18642;
                                            _18560[1] = float2(7.0);
                                            _18560[2] = float2(1.0) + _18642;
                                            _18561[0] = ((float2(3.0) - (_18605 * 2.0)) / _18560[0]) - float2(2.0);
                                            _18561[1] = (float2(3.0) + _18605) / _18560[1];
                                            _18561[2] = (_18605 / _18560[2]) + float2(2.0);
                                        }
                                        int _25944 = _18612 ? 2 : 3;
                                        int _24687;
                                        float _24690;
                                        _24690 = 0.0;
                                        _24687 = 0;
                                        float _24696;
                                        for (; _24687 < _25944; _24690 = _24696, _24687++)
                                        {
                                            _24696 = _24690;
                                            for (int _24693 = 0; _24693 < _25944; )
                                            {
                                                _24696 += ((_18560[_24693].x * _18560[_24687].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_18608 + float2(_18561[_24693].x, _18561[_24687].y)), _18411.xy, _18411.zw), _18212).xy, _18212));
                                                _24693++;
                                                continue;
                                            }
                                        }
                                        _24697 = _24690 * (_18612 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _24701 = _24697;
                                    break;
                                } while(false);
                                _24703 = _24701;
                                break;
                            }
                            uint _18224 = _18015 - _18118;
                            if (_18224 >= uint(_367._m21.w))
                            {
                                _24703 = 1.0;
                                break;
                            }
                            float _18245 = _367._m27[_18224].w * length(in.m_2943 - _367._m27[_18224].xyz);
                            float3 _18263 = ((in.m_2943 + (_5798 * (_18245 * _367._m25.x))) + (_18049 * (_18245 * _367._m25.y))) - _367._m27[_18224].xyz;
                            float3 _18265 = abs(_18263);
                            float _18267 = _18265.x;
                            float _18269 = _18265.y;
                            bool _18270 = _18267 >= _18269;
                            bool _18278;
                            if (_18270)
                            {
                                _18278 = _18267 >= _18265.z;
                            }
                            else
                            {
                                _18278 = _18270;
                            }
                            float _24667;
                            int _24669;
                            if (_18278)
                            {
                                _24669 = (_18263.x > 0.0) ? 0 : 1;
                                _24667 = _18267;
                            }
                            else
                            {
                                float _18290 = _18265.z;
                                bool _18291 = _18269 >= _18290;
                                int _24670;
                                if (_18291)
                                {
                                    _24670 = (_18263.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _24670 = (_18263.z > 0.0) ? 4 : 5;
                                }
                                _24669 = _24670;
                                _24667 = _18291 ? _18269 : _18290;
                            }
                            if (_24667 <= 0.0)
                            {
                                _24703 = 1.0;
                                break;
                            }
                            float2 _18328 = float2(dot(_18263, _1358[_24669]), dot(_18263, _1367[_24669])) / float2(_24667 * _367._m24.z);
                            float _18335 = _367._m28[_18224].z + (_367._m28[_18224].w / _24667);
                            if (_18335 > 1.0)
                            {
                                _24703 = 1.0;
                                break;
                            }
                            float2 _18353 = _367._m28[_18224].xy + (float2(float(spvSMod(_24669, 3)), float(_24669 / 3)) * _367._m24.xy);
                            float2 _18748 = _18353 + (float2(0.5 + (0.5 * _18328.x), 0.5 - (0.5 * _18328.y)) * _367._m24.xy);
                            float2 _18761 = _367._m22.xy * 0.5;
                            float4 _18774 = float4(_18353 + _18761, (_18353 + _367._m24.xy) - _18761);
                            float _24685;
                            do
                            {
                                int _18791 = int(_367._m25.z);
                                if (_18791 > 0)
                                {
                                    float2 _18825 = _367._m22.xy * _367._m25.w;
                                    float _18827 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18835 = 1.0 / float(_18791);
                                    float _24683;
                                    float _24684;
                                    float2 _24686;
                                    _24686 = float2(cos(_18827), sin(_18827));
                                    _24684 = 0.0;
                                    _24683 = 0.0;
                                    for (int _24682 = 0; _24682 < _18791; )
                                    {
                                        float _18846 = (float(_24682) + 0.5) * _18835;
                                        float2 _18850 = _24686 * sqrt(_18846);
                                        float _18853 = 1.0 - (0.5 * _18846);
                                        _24686 = float2((_24686.x * (-0.7373688220977783203125)) - (_24686.y * 0.675490319728851318359375), (_24686.x * 0.675490319728851318359375) + (_24686.y * (-0.7373688220977783203125)));
                                        _24684 += _18853;
                                        _24683 += (_18853 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18748 + (_18850 * _18825), _18774.xy, _18774.zw), _18335).xy, _18335));
                                        _24682++;
                                        continue;
                                    }
                                    _24685 = _24683 / _24684;
                                    break;
                                }
                                float _24681;
                                do
                                {
                                    int _18939 = int(_367._m22.z);
                                    if (_18939 <= 0)
                                    {
                                        _24681 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18748, _18774.xy, _18774.zw), _18335).xy, _18335);
                                        break;
                                    }
                                    float2 _18962 = (_18748 / _367._m22.xy) + float2(0.5);
                                    float2 _18963 = floor(_18962);
                                    float2 _18968 = _18962 - _18963;
                                    float2 _18971 = _18963 - float2(0.5);
                                    bool _18975 = _18939 == 1;
                                    if (_18975)
                                    {
                                        float2 _18978 = _18968 * 2.0;
                                        _18923[0] = float2(3.0) - _18978;
                                        _18923[1] = float2(1.0) + _18978;
                                        _18924[0] = ((float2(2.0) - _18968) / _18923[0]) - float2(1.0);
                                        _18924[1] = (_18968 / _18923[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _19005 = _18968 * 3.0;
                                        _18923[0] = float2(4.0) - _19005;
                                        _18923[1] = float2(7.0);
                                        _18923[2] = float2(1.0) + _19005;
                                        _18924[0] = ((float2(3.0) - (_18968 * 2.0)) / _18923[0]) - float2(2.0);
                                        _18924[1] = (float2(3.0) + _18968) / _18923[1];
                                        _18924[2] = (_18968 / _18923[2]) + float2(2.0);
                                    }
                                    int _25947 = _18975 ? 2 : 3;
                                    int _24671;
                                    float _24674;
                                    _24674 = 0.0;
                                    _24671 = 0;
                                    float _24680;
                                    for (; _24671 < _25947; _24674 = _24680, _24671++)
                                    {
                                        _24680 = _24674;
                                        for (int _24677 = 0; _24677 < _25947; )
                                        {
                                            _24680 += ((_18923[_24677].x * _18923[_24671].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_18971 + float2(_18924[_24677].x, _18924[_24671].y)), _18774.xy, _18774.zw), _18335).xy, _18335));
                                            _24677++;
                                            continue;
                                        }
                                    }
                                    _24681 = _24674 * (_18975 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24685 = _24681;
                                break;
                            } while(false);
                            _24703 = _24685;
                            break;
                        } while(false);
                        _24704 = _24703;
                    }
                    else
                    {
                        _24704 = 1.0;
                    }
                    float _15090 = dot(_24429, _18049);
                    float3 _15094 = float3(dot(_24427, _18049), _15090, dot(_24431, _18049));
                    float3 _24707;
                    if (_14895)
                    {
                        float3 _19109 = fast::clamp(_15094, float3(-1.0), float3(1.0));
                        float3 _19116 = sqrt(fast::max(float3(1.0) - (_19109 * _19109), float3(0.0)));
                        float3 _24706;
                        _24706 = float3(0.0);
                        for (int _24705 = 0; _24705 < 2; )
                        {
                            _24706 += ((((fast::max(_19109, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_19109 * _3439[_24705]) - (_19116 * _3446[_24705]), float3(0.0)) + fast::max((_19109 * _3439[_24705]) + (_19116 * _3446[_24705]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_19109 * _3452[_24705]) - (_19116 * _3459[_24705]), float3(0.0)) + fast::max((_19109 * _3452[_24705]) + (_19116 * _3459[_24705]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_24705 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _24705++;
                            continue;
                        }
                        _24707 = mix(fast::max(_15094, float3(0.0)), _24706, _14879);
                    }
                    else
                    {
                        _24707 = float3(fast::max(_15090, 0.0));
                    }
                    float3 _15113 = _24625 + ((_24707 * _18080) * _24704);
                    float3 _24755;
                    do
                    {
                        float3 _19226 = fast::normalize(_18049 + _5787);
                        float _19230 = fast::clamp(dot(_24418, _18049), 0.0, 1.0);
                        if (_19230 <= 0.0)
                        {
                            _24755 = float3(0.0);
                            break;
                        }
                        float _19238 = fast::clamp(dot(_24418, _19226), 0.0, 1.0);
                        float _19249 = fast::clamp(_24416 * _3187._m2.x, 0.04500000178813934326171875, 1.0);
                        float _19252 = _19249 * _19249;
                        float _19312 = _19252 * _19252;
                        float _19315 = _19238 * _19238;
                        float _19319 = (_19315 * (_19312 - 1.0)) + 1.0;
                        float _19337 = _14865 * _14865;
                        float _19339 = 1.0 - _19312;
                        float _19348 = _19230 * _19230;
                        float _19260 = (_19312 / ((3.1415927410125732421875 * _19319) * _19319)) * (0.5 / fast::max((_19230 * sqrt((_19337 * _19339) + _19312)) + (_14865 * sqrt((_19348 * _19339) + _19312)), 9.9999997473787516355514526367188e-06));
                        float _24754;
                        if (_3187._m2.w > 0.5)
                        {
                            float _19269 = fast::clamp(_24416 * _3187._m2.y, 0.04500000178813934326171875, 1.0);
                            float _19272 = _19269 * _19269;
                            float _19367 = _19272 * _19272;
                            float _19374 = (_19315 * (_19367 - 1.0)) + 1.0;
                            float _19394 = 1.0 - _19367;
                            _24754 = mix(_19260, (_19367 / ((3.1415927410125732421875 * _19374) * _19374)) * (0.5 / fast::max((_19230 * sqrt((_19337 * _19394) + _19367)) + (_14865 * sqrt((_19348 * _19394) + _19367)), 9.9999997473787516355514526367188e-06)), _3187._m2.z);
                        }
                        else
                        {
                            _24754 = _19260;
                        }
                        _24755 = (_14873 + ((float3(1.0) - _14873) * powr(1.0 - fast::clamp(dot(_5787, _19226), 0.0, 1.0), 5.0))) * ((_24754 * 3.1415927410125732421875) * _19230);
                        break;
                    } while(false);
                    _15126 = _24666 + ((_24755 * _18080) * _24704);
                    bool _15135;
                    if (_14905)
                    {
                        _15135 = dot(_5798, _18049) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _15135 = _14905;
                    }
                    if (_15135)
                    {
                        float3 _24899;
                        if (_5803)
                        {
                            float3 _24898;
                            do
                            {
                                if (_18015 >= uint(_367._m21.z + _367._m21.w))
                                {
                                    float _19511 = (1200.0 / _14919) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                                    float _19518 = (-_19511) * _19511;
                                    _24898 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_19518 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_19518 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_19518 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_19518 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_19518 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_19518 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _19585;
                                bool _19588;
                                float3 _19456 = in.m_2943 - (_5798 * 0.0040000001899898052215576171875);
                                float3 _19460 = _19456 + (_18049 * 0.0199999995529651641845703125);
                                float _24817;
                                do
                                {
                                    _19585 = uint(_367._m21.z);
                                    _19588 = _18015 < _19585;
                                    if (_19588)
                                    {
                                        float _19607 = _367._m26[_18015].z * fast::max((_367._m15[_18015] * float4(_19460, 1.0)).w, 0.0);
                                        float4 _19631 = _367._m15[_18015] * float4((_19460 + (_5798 * (_19607 * _367._m25.x))) + (_18049 * (_19607 * _367._m25.y)), 1.0);
                                        float _19633 = _19631.w;
                                        if (_19633 <= 0.0)
                                        {
                                            _24817 = 1.0;
                                            break;
                                        }
                                        float3 _19642 = _19631.xyz / float3(_19633);
                                        float _19644 = _19642.x;
                                        bool _19645 = _19644 < 0.0;
                                        bool _19652;
                                        if (!_19645)
                                        {
                                            _19652 = _19644 > 1.0;
                                        }
                                        else
                                        {
                                            _19652 = _19645;
                                        }
                                        bool _19659;
                                        if (!_19652)
                                        {
                                            _19659 = _19642.y < 0.0;
                                        }
                                        else
                                        {
                                            _19659 = _19652;
                                        }
                                        bool _19666;
                                        if (!_19659)
                                        {
                                            _19666 = _19642.y > 1.0;
                                        }
                                        else
                                        {
                                            _19666 = _19659;
                                        }
                                        bool _19673;
                                        if (!_19666)
                                        {
                                            _19673 = _19642.z > 1.0;
                                        }
                                        else
                                        {
                                            _19673 = _19666;
                                        }
                                        if (_19673)
                                        {
                                            _24817 = 1.0;
                                            break;
                                        }
                                        float _19679 = _19642.z;
                                        float2 _19852 = _367._m26[_18015].xy + (_19642.xy * _367._m23.zw);
                                        float2 _19865 = _367._m22.xy * 0.5;
                                        float4 _19878 = float4(_367._m26[_18015].xy + _19865, (_367._m26[_18015].xy + _367._m23.zw) - _19865);
                                        float _24815;
                                        do
                                        {
                                            int _19895 = int(_367._m25.z);
                                            if (_19895 > 0)
                                            {
                                                float2 _19929 = _367._m22.xy * _367._m25.w;
                                                float _19931 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _19939 = 1.0 / float(_19895);
                                                float _24813;
                                                float _24814;
                                                float2 _24816;
                                                _24816 = float2(cos(_19931), sin(_19931));
                                                _24814 = 0.0;
                                                _24813 = 0.0;
                                                for (int _24812 = 0; _24812 < _19895; )
                                                {
                                                    float _19950 = (float(_24812) + 0.5) * _19939;
                                                    float2 _19954 = _24816 * sqrt(_19950);
                                                    float _19957 = 1.0 - (0.5 * _19950);
                                                    _24816 = float2((_24816.x * (-0.7373688220977783203125)) - (_24816.y * 0.675490319728851318359375), (_24816.x * 0.675490319728851318359375) + (_24816.y * (-0.7373688220977783203125)));
                                                    _24814 += _19957;
                                                    _24813 += (_19957 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_19852 + (_19954 * _19929), _19878.xy, _19878.zw), _19679).xy, _19679));
                                                    _24812++;
                                                    continue;
                                                }
                                                _24815 = _24813 / _24814;
                                                break;
                                            }
                                            float _24811;
                                            do
                                            {
                                                int _20043 = int(_367._m22.z);
                                                if (_20043 <= 0)
                                                {
                                                    _24811 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_19852, _19878.xy, _19878.zw), _19679).xy, _19679);
                                                    break;
                                                }
                                                float2 _20066 = (_19852 / _367._m22.xy) + float2(0.5);
                                                float2 _20067 = floor(_20066);
                                                float2 _20072 = _20066 - _20067;
                                                float2 _20075 = _20067 - float2(0.5);
                                                bool _20079 = _20043 == 1;
                                                if (_20079)
                                                {
                                                    float2 _20082 = _20072 * 2.0;
                                                    _20027[0] = float2(3.0) - _20082;
                                                    _20027[1] = float2(1.0) + _20082;
                                                    _20028[0] = ((float2(2.0) - _20072) / _20027[0]) - float2(1.0);
                                                    _20028[1] = (_20072 / _20027[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _20109 = _20072 * 3.0;
                                                    _20027[0] = float2(4.0) - _20109;
                                                    _20027[1] = float2(7.0);
                                                    _20027[2] = float2(1.0) + _20109;
                                                    _20028[0] = ((float2(3.0) - (_20072 * 2.0)) / _20027[0]) - float2(2.0);
                                                    _20028[1] = (float2(3.0) + _20072) / _20027[1];
                                                    _20028[2] = (_20072 / _20027[2]) + float2(2.0);
                                                }
                                                int _25949 = _20079 ? 2 : 3;
                                                int _24801;
                                                float _24804;
                                                _24804 = 0.0;
                                                _24801 = 0;
                                                float _24810;
                                                for (; _24801 < _25949; _24804 = _24810, _24801++)
                                                {
                                                    _24810 = _24804;
                                                    for (int _24807 = 0; _24807 < _25949; )
                                                    {
                                                        _24810 += ((_20027[_24807].x * _20027[_24801].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_20075 + float2(_20028[_24807].x, _20028[_24801].y)), _19878.xy, _19878.zw), _19679).xy, _19679));
                                                        _24807++;
                                                        continue;
                                                    }
                                                }
                                                _24811 = _24804 * (_20079 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24815 = _24811;
                                            break;
                                        } while(false);
                                        _24817 = _24815;
                                        break;
                                    }
                                    uint _19691 = _18015 - _19585;
                                    if (_19691 >= uint(_367._m21.w))
                                    {
                                        _24817 = 1.0;
                                        break;
                                    }
                                    float _19712 = _367._m27[_19691].w * length(_19460 - _367._m27[_19691].xyz);
                                    float3 _19730 = ((_19460 + (_5798 * (_19712 * _367._m25.x))) + (_18049 * (_19712 * _367._m25.y))) - _367._m27[_19691].xyz;
                                    float3 _19732 = abs(_19730);
                                    float _19734 = _19732.x;
                                    float _19736 = _19732.y;
                                    bool _19737 = _19734 >= _19736;
                                    bool _19745;
                                    if (_19737)
                                    {
                                        _19745 = _19734 >= _19732.z;
                                    }
                                    else
                                    {
                                        _19745 = _19737;
                                    }
                                    float _24781;
                                    int _24783;
                                    if (_19745)
                                    {
                                        _24783 = (_19730.x > 0.0) ? 0 : 1;
                                        _24781 = _19734;
                                    }
                                    else
                                    {
                                        float _19757 = _19732.z;
                                        bool _19758 = _19736 >= _19757;
                                        int _24784;
                                        if (_19758)
                                        {
                                            _24784 = (_19730.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _24784 = (_19730.z > 0.0) ? 4 : 5;
                                        }
                                        _24783 = _24784;
                                        _24781 = _19758 ? _19736 : _19757;
                                    }
                                    if (_24781 <= 0.0)
                                    {
                                        _24817 = 1.0;
                                        break;
                                    }
                                    float2 _19795 = float2(dot(_19730, _1358[_24783]), dot(_19730, _1367[_24783])) / float2(_24781 * _367._m24.z);
                                    float _19802 = _367._m28[_19691].z + (_367._m28[_19691].w / _24781);
                                    if (_19802 > 1.0)
                                    {
                                        _24817 = 1.0;
                                        break;
                                    }
                                    float2 _19820 = _367._m28[_19691].xy + (float2(float(spvSMod(_24783, 3)), float(_24783 / 3)) * _367._m24.xy);
                                    float2 _20215 = _19820 + (float2(0.5 + (0.5 * _19795.x), 0.5 - (0.5 * _19795.y)) * _367._m24.xy);
                                    float2 _20228 = _367._m22.xy * 0.5;
                                    float4 _20241 = float4(_19820 + _20228, (_19820 + _367._m24.xy) - _20228);
                                    float _24799;
                                    do
                                    {
                                        int _20258 = int(_367._m25.z);
                                        if (_20258 > 0)
                                        {
                                            float2 _20292 = _367._m22.xy * _367._m25.w;
                                            float _20294 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _20302 = 1.0 / float(_20258);
                                            float _24797;
                                            float _24798;
                                            float2 _24800;
                                            _24800 = float2(cos(_20294), sin(_20294));
                                            _24798 = 0.0;
                                            _24797 = 0.0;
                                            for (int _24796 = 0; _24796 < _20258; )
                                            {
                                                float _20313 = (float(_24796) + 0.5) * _20302;
                                                float2 _20317 = _24800 * sqrt(_20313);
                                                float _20320 = 1.0 - (0.5 * _20313);
                                                _24800 = float2((_24800.x * (-0.7373688220977783203125)) - (_24800.y * 0.675490319728851318359375), (_24800.x * 0.675490319728851318359375) + (_24800.y * (-0.7373688220977783203125)));
                                                _24798 += _20320;
                                                _24797 += (_20320 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20215 + (_20317 * _20292), _20241.xy, _20241.zw), _19802).xy, _19802));
                                                _24796++;
                                                continue;
                                            }
                                            _24799 = _24797 / _24798;
                                            break;
                                        }
                                        float _24795;
                                        do
                                        {
                                            int _20406 = int(_367._m22.z);
                                            if (_20406 <= 0)
                                            {
                                                _24795 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20215, _20241.xy, _20241.zw), _19802).xy, _19802);
                                                break;
                                            }
                                            float2 _20429 = (_20215 / _367._m22.xy) + float2(0.5);
                                            float2 _20430 = floor(_20429);
                                            float2 _20435 = _20429 - _20430;
                                            float2 _20438 = _20430 - float2(0.5);
                                            bool _20442 = _20406 == 1;
                                            if (_20442)
                                            {
                                                float2 _20445 = _20435 * 2.0;
                                                _20390[0] = float2(3.0) - _20445;
                                                _20390[1] = float2(1.0) + _20445;
                                                _20391[0] = ((float2(2.0) - _20435) / _20390[0]) - float2(1.0);
                                                _20391[1] = (_20435 / _20390[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _20472 = _20435 * 3.0;
                                                _20390[0] = float2(4.0) - _20472;
                                                _20390[1] = float2(7.0);
                                                _20390[2] = float2(1.0) + _20472;
                                                _20391[0] = ((float2(3.0) - (_20435 * 2.0)) / _20390[0]) - float2(2.0);
                                                _20391[1] = (float2(3.0) + _20435) / _20390[1];
                                                _20391[2] = (_20435 / _20390[2]) + float2(2.0);
                                            }
                                            int _25952 = _20442 ? 2 : 3;
                                            int _24785;
                                            float _24788;
                                            _24788 = 0.0;
                                            _24785 = 0;
                                            float _24794;
                                            for (; _24785 < _25952; _24788 = _24794, _24785++)
                                            {
                                                _24794 = _24788;
                                                for (int _24791 = 0; _24791 < _25952; )
                                                {
                                                    _24794 += ((_20390[_24791].x * _20390[_24785].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_20438 + float2(_20391[_24791].x, _20391[_24785].y)), _20241.xy, _20241.zw), _19802).xy, _19802));
                                                    _24791++;
                                                    continue;
                                                }
                                            }
                                            _24795 = _24788 * (_20442 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _24799 = _24795;
                                        break;
                                    } while(false);
                                    _24817 = _24799;
                                    break;
                                } while(false);
                                if (_24817 <= 0.0)
                                {
                                    _24898 = float3(0.0);
                                    break;
                                }
                                float3 _24819;
                                float3 _24820;
                                _24820 = float3(1.0);
                                _24819 = float3(0.0);
                                float3 _19494;
                                float3 _20610;
                                for (int _24818 = 0; _24818 < 4; _24820 = _20610, _24819 = _19494, _24818++)
                                {
                                    float _20574 = (_3292[_24818] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                                    float _20581 = (-_20574) * _20574;
                                    _20610 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_20581 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_20581 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_20581 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_20581 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_20581 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_20581 * 0.13495276868343353271484375));
                                    float3 _19487 = _19456 + (_18049 * _3292[_24818]);
                                    float _24857;
                                    do
                                    {
                                        if (_19588)
                                        {
                                            float _20670 = _367._m26[_18015].z * fast::max((_367._m15[_18015] * float4(_19487, 1.0)).w, 0.0);
                                            float4 _20694 = _367._m15[_18015] * float4((_19487 + (_5798 * (_20670 * _367._m25.x))) + (_18049 * (_20670 * _367._m25.y)), 1.0);
                                            float _20696 = _20694.w;
                                            if (_20696 <= 0.0)
                                            {
                                                _24857 = 1.0;
                                                break;
                                            }
                                            float3 _20705 = _20694.xyz / float3(_20696);
                                            float _20707 = _20705.x;
                                            bool _20708 = _20707 < 0.0;
                                            bool _20715;
                                            if (!_20708)
                                            {
                                                _20715 = _20707 > 1.0;
                                            }
                                            else
                                            {
                                                _20715 = _20708;
                                            }
                                            bool _20722;
                                            if (!_20715)
                                            {
                                                _20722 = _20705.y < 0.0;
                                            }
                                            else
                                            {
                                                _20722 = _20715;
                                            }
                                            bool _20729;
                                            if (!_20722)
                                            {
                                                _20729 = _20705.y > 1.0;
                                            }
                                            else
                                            {
                                                _20729 = _20722;
                                            }
                                            bool _20736;
                                            if (!_20729)
                                            {
                                                _20736 = _20705.z > 1.0;
                                            }
                                            else
                                            {
                                                _20736 = _20729;
                                            }
                                            if (_20736)
                                            {
                                                _24857 = 1.0;
                                                break;
                                            }
                                            float _20742 = _20705.z;
                                            float2 _20915 = _367._m26[_18015].xy + (_20705.xy * _367._m23.zw);
                                            float2 _20928 = _367._m22.xy * 0.5;
                                            float4 _20941 = float4(_367._m26[_18015].xy + _20928, (_367._m26[_18015].xy + _367._m23.zw) - _20928);
                                            float _24855;
                                            do
                                            {
                                                int _20958 = int(_367._m25.z);
                                                if (_20958 > 0)
                                                {
                                                    float2 _20992 = _367._m22.xy * _367._m25.w;
                                                    float _20994 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _21002 = 1.0 / float(_20958);
                                                    float _24853;
                                                    float _24854;
                                                    float2 _24856;
                                                    _24856 = float2(cos(_20994), sin(_20994));
                                                    _24854 = 0.0;
                                                    _24853 = 0.0;
                                                    for (int _24852 = 0; _24852 < _20958; )
                                                    {
                                                        float _21013 = (float(_24852) + 0.5) * _21002;
                                                        float2 _21017 = _24856 * sqrt(_21013);
                                                        float _21020 = 1.0 - (0.5 * _21013);
                                                        _24856 = float2((_24856.x * (-0.7373688220977783203125)) - (_24856.y * 0.675490319728851318359375), (_24856.x * 0.675490319728851318359375) + (_24856.y * (-0.7373688220977783203125)));
                                                        _24854 += _21020;
                                                        _24853 += (_21020 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20915 + (_21017 * _20992), _20941.xy, _20941.zw), _20742).xy, _20742));
                                                        _24852++;
                                                        continue;
                                                    }
                                                    _24855 = _24853 / _24854;
                                                    break;
                                                }
                                                float _24851;
                                                do
                                                {
                                                    int _21106 = int(_367._m22.z);
                                                    if (_21106 <= 0)
                                                    {
                                                        _24851 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20915, _20941.xy, _20941.zw), _20742).xy, _20742);
                                                        break;
                                                    }
                                                    float2 _21129 = (_20915 / _367._m22.xy) + float2(0.5);
                                                    float2 _21130 = floor(_21129);
                                                    float2 _21135 = _21129 - _21130;
                                                    float2 _21138 = _21130 - float2(0.5);
                                                    bool _21142 = _21106 == 1;
                                                    if (_21142)
                                                    {
                                                        float2 _21145 = _21135 * 2.0;
                                                        _21090[0] = float2(3.0) - _21145;
                                                        _21090[1] = float2(1.0) + _21145;
                                                        _21091[0] = ((float2(2.0) - _21135) / _21090[0]) - float2(1.0);
                                                        _21091[1] = (_21135 / _21090[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _21172 = _21135 * 3.0;
                                                        _21090[0] = float2(4.0) - _21172;
                                                        _21090[1] = float2(7.0);
                                                        _21090[2] = float2(1.0) + _21172;
                                                        _21091[0] = ((float2(3.0) - (_21135 * 2.0)) / _21090[0]) - float2(2.0);
                                                        _21091[1] = (float2(3.0) + _21135) / _21090[1];
                                                        _21091[2] = (_21135 / _21090[2]) + float2(2.0);
                                                    }
                                                    int _25954 = _21142 ? 2 : 3;
                                                    int _24841;
                                                    float _24844;
                                                    _24844 = 0.0;
                                                    _24841 = 0;
                                                    float _24850;
                                                    for (; _24841 < _25954; _24844 = _24850, _24841++)
                                                    {
                                                        _24850 = _24844;
                                                        for (int _24847 = 0; _24847 < _25954; )
                                                        {
                                                            _24850 += ((_21090[_24847].x * _21090[_24841].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_21138 + float2(_21091[_24847].x, _21091[_24841].y)), _20941.xy, _20941.zw), _20742).xy, _20742));
                                                            _24847++;
                                                            continue;
                                                        }
                                                    }
                                                    _24851 = _24844 * (_21142 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _24855 = _24851;
                                                break;
                                            } while(false);
                                            _24857 = _24855;
                                            break;
                                        }
                                        uint _20754 = _18015 - _19585;
                                        if (_20754 >= uint(_367._m21.w))
                                        {
                                            _24857 = 1.0;
                                            break;
                                        }
                                        float _20775 = _367._m27[_20754].w * length(_19487 - _367._m27[_20754].xyz);
                                        float3 _20793 = ((_19487 + (_5798 * (_20775 * _367._m25.x))) + (_18049 * (_20775 * _367._m25.y))) - _367._m27[_20754].xyz;
                                        float3 _20795 = abs(_20793);
                                        float _20797 = _20795.x;
                                        float _20799 = _20795.y;
                                        bool _20800 = _20797 >= _20799;
                                        bool _20808;
                                        if (_20800)
                                        {
                                            _20808 = _20797 >= _20795.z;
                                        }
                                        else
                                        {
                                            _20808 = _20800;
                                        }
                                        float _24821;
                                        int _24823;
                                        if (_20808)
                                        {
                                            _24823 = (_20793.x > 0.0) ? 0 : 1;
                                            _24821 = _20797;
                                        }
                                        else
                                        {
                                            float _20820 = _20795.z;
                                            bool _20821 = _20799 >= _20820;
                                            int _24824;
                                            if (_20821)
                                            {
                                                _24824 = (_20793.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _24824 = (_20793.z > 0.0) ? 4 : 5;
                                            }
                                            _24823 = _24824;
                                            _24821 = _20821 ? _20799 : _20820;
                                        }
                                        if (_24821 <= 0.0)
                                        {
                                            _24857 = 1.0;
                                            break;
                                        }
                                        float2 _20858 = float2(dot(_20793, _1358[_24823]), dot(_20793, _1367[_24823])) / float2(_24821 * _367._m24.z);
                                        float _20865 = _367._m28[_20754].z + (_367._m28[_20754].w / _24821);
                                        if (_20865 > 1.0)
                                        {
                                            _24857 = 1.0;
                                            break;
                                        }
                                        float2 _20883 = _367._m28[_20754].xy + (float2(float(spvSMod(_24823, 3)), float(_24823 / 3)) * _367._m24.xy);
                                        float2 _21278 = _20883 + (float2(0.5 + (0.5 * _20858.x), 0.5 - (0.5 * _20858.y)) * _367._m24.xy);
                                        float2 _21291 = _367._m22.xy * 0.5;
                                        float4 _21304 = float4(_20883 + _21291, (_20883 + _367._m24.xy) - _21291);
                                        float _24839;
                                        do
                                        {
                                            int _21321 = int(_367._m25.z);
                                            if (_21321 > 0)
                                            {
                                                float2 _21355 = _367._m22.xy * _367._m25.w;
                                                float _21357 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _21365 = 1.0 / float(_21321);
                                                float _24837;
                                                float _24838;
                                                float2 _24840;
                                                _24840 = float2(cos(_21357), sin(_21357));
                                                _24838 = 0.0;
                                                _24837 = 0.0;
                                                for (int _24836 = 0; _24836 < _21321; )
                                                {
                                                    float _21376 = (float(_24836) + 0.5) * _21365;
                                                    float2 _21380 = _24840 * sqrt(_21376);
                                                    float _21383 = 1.0 - (0.5 * _21376);
                                                    _24840 = float2((_24840.x * (-0.7373688220977783203125)) - (_24840.y * 0.675490319728851318359375), (_24840.x * 0.675490319728851318359375) + (_24840.y * (-0.7373688220977783203125)));
                                                    _24838 += _21383;
                                                    _24837 += (_21383 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_21278 + (_21380 * _21355), _21304.xy, _21304.zw), _20865).xy, _20865));
                                                    _24836++;
                                                    continue;
                                                }
                                                _24839 = _24837 / _24838;
                                                break;
                                            }
                                            float _24835;
                                            do
                                            {
                                                int _21469 = int(_367._m22.z);
                                                if (_21469 <= 0)
                                                {
                                                    _24835 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_21278, _21304.xy, _21304.zw), _20865).xy, _20865);
                                                    break;
                                                }
                                                float2 _21492 = (_21278 / _367._m22.xy) + float2(0.5);
                                                float2 _21493 = floor(_21492);
                                                float2 _21498 = _21492 - _21493;
                                                float2 _21501 = _21493 - float2(0.5);
                                                bool _21505 = _21469 == 1;
                                                if (_21505)
                                                {
                                                    float2 _21508 = _21498 * 2.0;
                                                    _21453[0] = float2(3.0) - _21508;
                                                    _21453[1] = float2(1.0) + _21508;
                                                    _21454[0] = ((float2(2.0) - _21498) / _21453[0]) - float2(1.0);
                                                    _21454[1] = (_21498 / _21453[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _21535 = _21498 * 3.0;
                                                    _21453[0] = float2(4.0) - _21535;
                                                    _21453[1] = float2(7.0);
                                                    _21453[2] = float2(1.0) + _21535;
                                                    _21454[0] = ((float2(3.0) - (_21498 * 2.0)) / _21453[0]) - float2(2.0);
                                                    _21454[1] = (float2(3.0) + _21498) / _21453[1];
                                                    _21454[2] = (_21498 / _21453[2]) + float2(2.0);
                                                }
                                                int _25957 = _21505 ? 2 : 3;
                                                int _24825;
                                                float _24828;
                                                _24828 = 0.0;
                                                _24825 = 0;
                                                float _24834;
                                                for (; _24825 < _25957; _24828 = _24834, _24825++)
                                                {
                                                    _24834 = _24828;
                                                    for (int _24831 = 0; _24831 < _25957; )
                                                    {
                                                        _24834 += ((_21453[_24831].x * _21453[_24825].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_21501 + float2(_21454[_24831].x, _21454[_24825].y)), _21304.xy, _21304.zw), _20865).xy, _20865));
                                                        _24831++;
                                                        continue;
                                                    }
                                                }
                                                _24835 = _24828 * (_21505 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24839 = _24835;
                                            break;
                                        } while(false);
                                        _24857 = _24839;
                                        break;
                                    } while(false);
                                    _19494 = _24819 + ((_24820 - _20610) * _24857);
                                }
                                _24898 = _24819;
                                break;
                            } while(false);
                            _24899 = _24898;
                        }
                        else
                        {
                            float _21637 = (1200.0 / _14919) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                            float _21644 = (-_21637) * _21637;
                            _24899 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_21644 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_21644 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_21644 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_21644 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_21644 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_21644 * 0.13495276868343353271484375));
                        }
                        float _15153 = dot(_5798, _18049);
                        _25738 = _15113 + ((_24899 * _18080) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _15153) * fast::clamp(0.300000011920928955078125 - _15153, 0.0, 1.0)) * _24419) * 2.0));
                    }
                    else
                    {
                        _25738 = _15113;
                    }
                }
                _24635 = _24666;
                _24623 = _24625;
            }
            else
            {
                _24635 = _15006;
                _24623 = _24624;
            }
            float _15180 = fast::clamp(_24416 * mix(_3187._m2.x, _3187._m2.y, _3187._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _15184 = reflect(-_5787, _24418);
            bool _21690 = _367._m29.x > 0.5;
            float3 _24605;
            float3 _24612;
            if (_21690)
            {
                float _21764 = (_367._m29.z * _24418.x) - (_367._m29.w * _24418.z);
                float _21777 = (_367._m29.w * _24418.x) + (_367._m29.z * _24418.z);
                float _21795 = 1.09254801273345947265625 * _21764;
                spvUnsafeArray<float, 9> _22337 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24418.y, 0.48860299587249755859375 * _21777, 0.48860299587249755859375 * _21764, _21795 * _24418.y, (1.09254801273345947265625 * _24418.y) * _21777, 0.3153919875621795654296875 * (((3.0 * _21777) * _21777) - 1.0), _21795 * _21777, 0.546274006366729736328125 * ((_21764 * _21764) - (_24418.y * _24418.y)) });
                spvUnsafeArray<float, 9> _21709 = _22337;
                float3 _24590;
                _24590 = float3(0.0);
                for (int _24589 = 0; _24589 < 9; )
                {
                    _24590 += (_1900.read(uint2((int2(496, 256) + int2(_24589, 0))), 0).xyz * _21709[_24589]);
                    _24589++;
                    continue;
                }
                float _21890 = _15184.x;
                float _21895 = _15184.z;
                float2 _21927 = float2((precise::atan2((_367._m29.z * _21890) - (_367._m29.w * _21895), -((_367._m29.w * _21890) + (_367._m29.z * _21895))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_15184.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _21859 = _15180 * 5.0;
                int _21862 = min(int(_21859), 4);
                float2 _21948 = (_21927 * float2(_1962[_21862].zw)) - float2(0.5);
                float2 _21950 = floor(_21948);
                float2 _21953 = _21948 - _21950;
                int _21956 = int(_21950.x);
                int _21959 = int(_21950.y);
                int _24591;
                if (_21956 < 0)
                {
                    _24591 = _21956 + _1962[_21862].z;
                }
                else
                {
                    _24591 = _21956;
                }
                int _24592;
                if (_24591 >= _1962[_21862].z)
                {
                    _24592 = _24591 - _1962[_21862].z;
                }
                else
                {
                    _24592 = _24591;
                }
                int _21979 = _24592 + 1;
                int _25958 = (_21979 == _1962[_21862].z) ? 0 : _21979;
                int _21994 = min((_21959 + 1), (_1962[_21862].w - 1));
                int _21996 = max(_21959, 0);
                float3 _22049 = float3(_21953.x);
                int _21869 = _21862 + 1;
                float2 _22081 = (_21927 * float2(_1962[_21869].zw)) - float2(0.5);
                float2 _22083 = floor(_22081);
                float2 _22086 = _22081 - _22083;
                int _22089 = int(_22083.x);
                int _22092 = int(_22083.y);
                int _24598;
                if (_22089 < 0)
                {
                    _24598 = _22089 + _1962[_21869].z;
                }
                else
                {
                    _24598 = _22089;
                }
                int _24599;
                if (_24598 >= _1962[_21869].z)
                {
                    _24599 = _24598 - _1962[_21869].z;
                }
                else
                {
                    _24599 = _24598;
                }
                int _22112 = _24599 + 1;
                int _25959 = (_22112 == _1962[_21869].z) ? 0 : _22112;
                int _22127 = min((_22092 + 1), (_1962[_21869].w - 1));
                int _22129 = max(_22092, 0);
                float3 _22182 = float3(_22086.x);
                float3 _21884 = mix(mix(mix(_1900.read(uint2((_1962[_21862].xy + int2(_24592, _21996))), 0).xyz, _1900.read(uint2((_1962[_21862].xy + int2(_25958, _21996))), 0).xyz, _22049), mix(_1900.read(uint2((_1962[_21862].xy + int2(_24592, _21994))), 0).xyz, _1900.read(uint2((_1962[_21862].xy + int2(_25958, _21994))), 0).xyz, _22049), float3(_21953.y)), mix(mix(_1900.read(uint2((_1962[_21869].xy + int2(_24599, _22129))), 0).xyz, _1900.read(uint2((_1962[_21869].xy + int2(_25959, _22129))), 0).xyz, _22182), mix(_1900.read(uint2((_1962[_21869].xy + int2(_24599, _22127))), 0).xyz, _1900.read(uint2((_1962[_21869].xy + int2(_25959, _22127))), 0).xyz, _22182), float3(_22086.y)), float3(_21859 - float(_21862))) * _367._m29.y;
                _24612 = _21884;
                _24605 = fast::max(_24590, float3(0.0)) * _367._m29.y;
            }
            else
            {
                float3 _22210 = mix(_367._m9.xyz, _367._m8.xyz, float3((_24418.y * 0.5) + 0.5)) * _367._m8.w;
                _24612 = mix(mix(_367._m9.xyz, _367._m8.xyz, float3((_15184.y * 0.5) + 0.5)) * _367._m8.w, _22210, float3(_15180));
                _24605 = _22210;
            }
            float2 _24613;
            if (_21690)
            {
                _24613 = _2006.sample(_2008, (((float2(_14865, _15180) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _22271 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _15180) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _22273 = _22271.x;
                _24613 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_22273 * _22273, exp2((-9.27999973297119140625) * _14865)) * _22273) + _22271.y)) + _22271.zw;
            }
            float3 _15201 = (_14873 * _24613.x) + float3(_24613.y);
            float3 _15219 = _24635 + ((_15201 * _24612) * _24415);
            _25287 = _15219;
            _25127 = ((_24329 * (1.0 - _24417)) * ((_24623 * (float3(1.0) - _14873)) + (((float3(1.0) - _15201) * _24605) * _24415))) + _15219;
        }
        _25282 = _25287;
        _25124 = _25127;
    }
    float4 _6151 = _6146.sample(_1902, _5462);
    float _6169 = -length(_5786);
    float _25278;
    if (_367._m9.w != 0.0)
    {
        float _6193 = _367._m9.w * (in.m_2943 - _367._m6.xyz).y;
        float _25275;
        if (abs(_6193) < 9.9999997473787516355514526367188e-05)
        {
            _25275 = 1.0 - (0.5 * _6193);
        }
        else
        {
            _25275 = (1.0 - exp(fast::min(-_6193, 60.0))) / _6193;
        }
        _25278 = 1.0 - exp((_6169 * (_367._m7.w * exp(fast::min((-_367._m9.w) * (_367._m6.y - _367._m6.w), 30.0)))) * _25275);
    }
    else
    {
        _25278 = 1.0 - exp(_6169 * _367._m7.w);
    }
    float3 _6243 = mix(mix(_25124, _24329, float3(_2252._m1.y)) + ((_2252._m5.xyz * _6151.xyz) * (float3(1.0) + in.m_5800.yzw)), _367._m7.xyz, float3(_25278));
    float3 _25293;
    if (_367._m33.w > 0.5)
    {
        _25293 = _6243 / (float3(1.0) + _6243);
    }
    else
    {
        _25293 = _6243;
    }
    bool _6257 = _3187._m1.w > 0.5;
    bool _6263;
    if (_6257)
    {
        _6263 = _367._m33.w < 0.5;
    }
    else
    {
        _6263 = _6257;
    }
    float _25294;
    if (_6263)
    {
        _25294 = (-1.0) - fast::max(dot(_25282 * (1.0 - _25278), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _25294 = (in.m_5481.w * _2252._m0.w) * _23272.w;
    }
    out.m_6280 = float4(_25293, _25294);
    float2 _25524;
    do
    {
        if (in.m_6290.w <= 0.0)
        {
            _25524 = float2(0.0);
            break;
        }
        _25524 = ((in.m_6290.xy / float2(in.m_6290.w)) - (in.m_6289.xy / float2(in.m_6289.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6288 = _25524;
    return out;
}


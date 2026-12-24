// stencil: a standalone module, the whole shader for Borealis.Vulkan (docs/reference/borealis-standalone-modules.md).
// Ideally you wouldn't need half these includes for an unlit shader
// But it's stupiod

#include "sbox/pass.slangh"

Mode( Forward );
Mode( Depth );
#include "common/features.hlsl"

#include "common/shared.hlsl"

struct VertexInput
{
#include "common/vertexinput.hlsl"
};

struct PixelInput
{
#include "common/pixelinput.hlsl"
};

#if ( PROGRAM == VFX_PROGRAM_VS )
#include "common/vertex.hlsl"

    [shader( "vertex" )] PixelInput MainVs(VertexInput i)
    {
        PixelInput o = ProcessVertex(i);
        return FinalizeVertex(o);
    }

#endif // VS

#if ( PROGRAM == VFX_PROGRAM_PS )
#include "common/pixel.hlsl"

    RenderState(ColorWriteEnable0, false);
    RenderState(StencilEnable, true);
    RenderState(StencilRef, 1);

    RenderState(StencilFunc, ALWAYS);

    RenderState(StencilPassOp, REPLACE);
    RenderState(StencilFailOp, REPLACE);
    RenderState(StencilDepthFailOp, REPLACE);
    RenderState(StencilWriteMask, 1);


    [shader( "pixel" )] float4 MainPs(PixelInput i) : SV_Target0
    {
        return float4(0, 0, 0, 0);
    }

#endif // PS


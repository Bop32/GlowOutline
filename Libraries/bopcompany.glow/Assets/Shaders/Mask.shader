// mask: a standalone module, the whole shader for Borealis.Vulkan (docs/reference/borealis-standalone-modules.md).
// Ideally you wouldn't need half these includes for an unlit shader
// But it's stupiod

// clang-format off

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

[shader( "vertex" )] PixelInput MainVs( VertexInput i )
{
	PixelInput o = ProcessVertex( i );
	// Add your vertex manipulation functions here
	return FinalizeVertex( o );
}

#endif // VS

#if ( PROGRAM == VFX_PROGRAM_PS )
    #include "common/pixel.hlsl"

    // clang-format off
   RenderState(StencilEnable, true);
   RenderState(StencilRef, 1);

   RenderState(StencilFunc, ALWAYS);

   RenderState(StencilPassOp, REPLACE);
   RenderState(StencilFailOp, REPLACE);
   RenderState(StencilDepthFailOp, REPLACE);
   RenderState(BackStencilFunc, ALWAYS);
   RenderState(StencilWriteMask, 1);
    
	float4 color < Attribute("GlowColor"); >;
    
	[shader( "pixel" )] float4 MainPs( PixelInput i ) : SV_Target0
	{
		float alpha = saturate(color.a); 
		return float4(SrgbGammaToLinear(color.rgb), alpha);
	}

#endif // PS


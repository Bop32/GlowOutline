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
    
	float4 color < Attribute("GlowColor"); >;
    static const int VISIBILITY_ALWAYS = 0;
    static const int VISIBILITY_BEHIND_WALLS = 1;
    static const int VISIBILITY_VISIBILE = 2;

    int Visiblity < Attribute( "Visiblity" ); Default( 0 ); >;

    float FarthestSceneDist( float2 ss )
    {
        float farthest = 0;
        // If you want to make it more accurate increase 4 to something higher.
        for ( int x = -4; x <= 4; x++ )
        {
            for ( int y = -4; y <= 4; y++ )
            {
                farthest = max( farthest, Depth::GetLinear( ss + float2( x, y ) ) );
            }
        }

        return farthest;
    }

	[shader( "pixel" )] float4 MainPs( PixelInput i ) : SV_Target0
    {
        float sceneDist = FarthestSceneDist(i.vPositionSs.xy);
        float objectDist = Depth::Linearize( i.vPositionSs.z );

        if(Visiblity == VISIBILITY_BEHIND_WALLS)
        {
            if ( sceneDist > objectDist - 1.0 )
                discard;
        }
        else if(Visiblity == VISIBILITY_VISIBILE)
        {
            if ( sceneDist <= objectDist - 1.0 )
                discard;
        }

        return float4( SrgbGammaToLinear( color.rgb ), saturate( color.a ) );
    }

#endif // PS


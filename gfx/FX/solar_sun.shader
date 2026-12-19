Includes = {
	"buttonstate.fxh"
}

PixelShader =
{
	Samplers = { }
}

VertexStruct VS_OUTPUT
{
	float4 vPosition : PDX_POSITION;
	float2 vTexCoord : TEXCOORD0;
};

VertexShader =
{
	MainCode VertexShader
	[[
		VS_OUTPUT main( const VS_INPUT v )
		{
			VS_OUTPUT Out;
			Out.vPosition = mul( WorldViewProjectionMatrix, float4( v.vPosition.xyz, 1.0 ) );
			Out.vTexCoord = v.vTexCoord;
			return Out;
		}
	]]
}

PixelShader =
{
	MainCode PixelShaderMain
	[[
float hash21( float2 p )
{
	return frac( sin( dot( p, float2( 127.1, 311.7 ) ) ) * 43758.5453 );
}

float vnoise( float2 p )
{
	float2 i = floor( p );
	float2 f = frac( p );
	f = f * f * ( 3.0 - 2.0 * f );
	float a = hash21( i );
	float b = hash21( i + float2( 1.0, 0.0 ) );
	float c = hash21( i + float2( 0.0, 1.0 ) );
	float d = hash21( i + float2( 1.0, 1.0 ) );
	return lerp( lerp( a, b, f.x ), lerp( c, d, f.x ), f.y );
}

		float4 main( VS_OUTPUT v ) : PDX_COLOR
		{
			float2 uv = v.vTexCoord * 2.0 - 1.0;
			float r2 = dot( uv, uv );
			if ( r2 > 1.0 )
			{
				return float4( 0.0, 0.0, 0.0, 0.0 );
			}

			float r = sqrt( r2 );
			float2 q = uv * 3.0 + float2( Time * 0.05, Time * 0.03 );
			float g = vnoise( q * 8.0 ) * 0.5 + vnoise( q * 21.0 ) * 0.28 + vnoise( q * 47.0 ) * 0.12;

			float core = pow( saturate( 1.0 - r ), 0.55 );
			float3 hot = float3( 1.0, 0.92, 0.55 );
			float3 cool = float3( 1.0, 0.62, 0.16 );
			float3 col = lerp( cool, hot, saturate( core * 0.85 + g * 0.55 ) );
			col *= ( 0.85 + 0.55 * g );

			float limb = pow( saturate( 1.0 - r ), 0.35 );
			col *= ( 0.55 + 0.65 * limb );

			float corona = pow( saturate( 1.0 - r ), 6.0 );
			col += float3( 1.0, 0.55, 0.18 ) * corona * 0.9;

			return float4( col, 1.0 );
		}
	]]
}

BlendState BlendState
{
	BlendEnable = yes
	SourceBlend = "src_alpha"
	DestBlend = "inv_src_alpha"
}

Effect Up
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShaderMain"
}

Effect Down
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShaderMain"
}

Effect Disable
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShaderMain"
}

Effect Over
{
	VertexShader = "VertexShader"
	PixelShader = "PixelShaderMain"
}

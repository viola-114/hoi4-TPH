Includes = {
	"buttonstate.fxh"
}

PixelShader =
{
	Samplers =
	{
		MapTexture =
		{
			Index = 0
			MagFilter = "Linear"
			MinFilter = "Linear"
			MipFilter = "Linear"
			AddressU = "Wrap"
			AddressV = "Clamp"
		}
	}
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
		float4 main( VS_OUTPUT v ) : PDX_COLOR
		{
			float2 uv = v.vTexCoord * 2.0 - 1.0;

			float3 origin = float3( 0.0, 0.0, -1.32 );
			float3 dir = normalize( float3( uv.x, -uv.y, 0.95 ) );

			float b = dot( origin, dir );
			float c = dot( origin, origin ) - 1.0;
			float disc = b * b - c;
			if ( disc < 0.0 )
			{
				return float4( 0.0, 0.0, 0.0, 0.0 );
			}

			float t = -b - sqrt( disc );
			float3 n = normalize( origin + dir * t );

			float lon = atan2( n.x, n.z ) + Time * 0.32;
			float lat = asin( clamp( n.y, -1.0, 1.0 ) );
			float2 tuv = float2( lon / 6.2831853 + 0.5, 0.25 + 0.5 * ( 0.5 - lat / 3.14159265 ) );
			float4 tex = tex2D( MapTexture, tuv );

			float3 L = normalize( float3( -0.25, 0.22, 0.95 ) );
			float dif = saturate( dot( n, L ) );
			float3 col = tex.rgb * ( 0.30 + 0.95 * dif );

			float rim = pow( 1.0 - saturate( dot( n, -dir ) ), 3.0 );
			col += float3( 0.30, 0.46, 0.86 ) * rim * 0.55;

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

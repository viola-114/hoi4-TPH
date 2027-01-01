Includes = {
	"buttonstate.fxh"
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
	Samplers =
	{
		MapTexture =
		{
			Index = 0
			MagFilter = "Linear"
			MinFilter = "Linear"
			MipFilter = "None"
			AddressU = "Wrap"
			AddressV = "Clamp"
		}
	}
	MainCode PixelShaderMain
	[[
		float4 main( VS_OUTPUT v ) : PDX_COLOR
		{
			float2 uv = v.vTexCoord * 2.0 - 1.0;

			float3 origin = float3( 0.0, 0.0, -1.34 );
			float3 dir = normalize( float3( uv.x, -uv.y, 0.92 ) );

			float b = dot( origin, dir );
			float c = dot( origin, origin ) - 1.0;
			float disc = b * b - c;
			if ( disc < 0.0 )
			{
				return float4( 0.0, 0.0, 0.0, 0.0 );
			}

			float t = -b - sqrt( disc );
			float3 n = normalize( origin + dir * t );

			float lon = atan2( n.x, n.z ) + Time * 0.045;
			float lat = asin( clamp( n.y, -1.0, 1.0 ) );
			float2 tuv = float2( lon / 6.2831853 + 0.5, 0.25 + 0.5 * ( 0.5 - lat / 3.14159265 ) );
			float4 tex = tex2D( MapTexture, tuv );

			float3 L1 = normalize( float3( -0.42, 0.28, 0.86 ) );
			float3 L2 = normalize( float3( 0.35, -0.20, 0.35 ) );
			float d1 = saturate( dot( n, L1 ) );
			float d2 = saturate( dot( n, L2 ) );
			float3 col = tex.rgb * ( 0.06 + 0.92 * d1 + 0.12 * d2 );

			float3 H = normalize( L1 - dir );
			float spec = pow( saturate( dot( n, H ) ), 12.0 ) * 0.05;
			col += float3( 1.0, 0.97, 0.92 ) * spec;

			float rim = pow( 1.0 - saturate( dot( n, -dir ) ), 3.2 );
			col += float3( 0.95, 0.85, 0.55 ) * rim * 0.32;

			float term = smoothstep( -0.25, 0.25, d1 - 0.5 );
			col *= ( 0.55 + 0.45 * term );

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

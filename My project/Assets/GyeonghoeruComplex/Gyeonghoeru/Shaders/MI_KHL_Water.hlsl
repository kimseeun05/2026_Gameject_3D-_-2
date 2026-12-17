#define NUM_TEX_COORD_INTERPOLATORS 1
#define NUM_MATERIAL_TEXCOORDS_VERTEX 0
#define NUM_CUSTOM_VERTEX_INTERPOLATORS 1
#define VERTEX_INTERPOLATOR_0_TEXCOORDS_X	0
#define VERTEX_INTERPOLATOR_0_TEXCOORDS_Y	0

struct Input
{
	//float3 Normal;
	float2 uv_MainTex : TEXCOORD0;
	float2 uv2_Material_Texture2D_0 : TEXCOORD1;
	float4 color : COLOR;
	float4 tangent;
	//float4 normal;
	float3 viewDir;
	float4 screenPos;
	float3 worldPos;
	//float3 worldNormal;
	float3 normal2;
};
struct SurfaceOutputStandard
{
	float3 Albedo;		// base (diffuse or specular) color
	float3 Normal;		// tangent space normal, if written
	half3 Emission;
	half Metallic;		// 0=non-metal, 1=metal
	// Smoothness is the user facing name, it should be perceptual smoothness but user should not have to deal with it.
	// Everywhere in the code you meet smoothness it is perceptual smoothness
	half Smoothness;	// 0=rough, 1=smooth
	half Occlusion;		// occlusion (default 1)
	float Alpha;		// alpha for transparencies
};

//#define HDRP 1
#define URP 1
#define UE5
//#define HAS_CUSTOMIZED_UVS 1
#define MATERIAL_TANGENTSPACENORMAL 1
//struct Material
//{
	//samplers start
SAMPLER( SamplerState_Linear_Repeat );
SAMPLER( SamplerState_Linear_Clamp );
TEXTURE2D(       Material_Texture2D_0 );
SAMPLER(  samplerMaterial_Texture2D_0 );
float4 Material_Texture2D_0_TexelSize;
float4 Material_Texture2D_0_ST;
TEXTURE2D(       Material_Texture2D_1 );
SAMPLER(  samplerMaterial_Texture2D_1 );
float4 Material_Texture2D_1_TexelSize;
float4 Material_Texture2D_1_ST;
TEXTURE2D(       Material_Texture2D_2 );
SAMPLER(  samplerMaterial_Texture2D_2 );
float4 Material_Texture2D_2_TexelSize;
float4 Material_Texture2D_2_ST;
TEXTURE2D(       Material_Texture2D_3 );
SAMPLER(  samplerMaterial_Texture2D_3 );
float4 Material_Texture2D_3_TexelSize;
float4 Material_Texture2D_3_ST;
TEXTURE2D(       Material_Texture2D_4 );
SAMPLER(  samplerMaterial_Texture2D_4 );
float4 Material_Texture2D_4_TexelSize;
float4 Material_Texture2D_4_ST;
TEXTURE2D(       Material_Texture2D_5 );
SAMPLER(  samplerMaterial_Texture2D_5 );
float4 Material_Texture2D_5_TexelSize;
float4 Material_Texture2D_5_ST;
TEXTURE2D(       Material_Texture2D_6 );
SAMPLER(  samplerMaterial_Texture2D_6 );
float4 Material_Texture2D_6_TexelSize;
float4 Material_Texture2D_6_ST;

//};

#ifdef UE5
	#define UE_LWC_RENDER_TILE_SIZE			2097152.0
	#define UE_LWC_RENDER_TILE_SIZE_SQRT	1448.15466
	#define UE_LWC_RENDER_TILE_SIZE_RSQRT	0.000690533954
	#define UE_LWC_RENDER_TILE_SIZE_RCP		4.76837158e-07
	#define UE_LWC_RENDER_TILE_SIZE_FMOD_PI		0.673652053
	#define UE_LWC_RENDER_TILE_SIZE_FMOD_2PI	0.673652053
	#define INVARIANT(X) X
	#define PI 					(3.1415926535897932)

	#include "LargeWorldCoordinates.hlsl"
#endif
struct MaterialStruct
{
	float4 PreshaderBuffer[26];
	float4 ScalarExpressions[1];
	float VTPackedPageTableUniform[2];
	float VTPackedUniform[1];
};
static SamplerState View_MaterialTextureBilinearWrapedSampler;
static SamplerState View_MaterialTextureBilinearClampedSampler;
struct ViewStruct
{
	float GameTime;
	float RealTime;
	float DeltaTime;
	float PrevFrameGameTime;
	float PrevFrameRealTime;
	float MaterialTextureMipBias;	
	float4 PrimitiveSceneData[ 40 ];
	float4 TemporalAAParams;
	float2 ViewRectMin;
	float4 ViewSizeAndInvSize;
	float MaterialTextureDerivativeMultiply;
	uint StateFrameIndexMod8;
	float FrameNumber;
	float2 FieldOfViewWideAngles;
	float4 RuntimeVirtualTextureMipLevel;
	float PreExposure;
	float4 BufferBilinearUVMinMax;
};
struct ResolvedViewStruct
{
	#ifdef UE5
		FLWCVector3 WorldCameraOrigin;
		FLWCVector3 PrevWorldCameraOrigin;
		FLWCVector3 PreViewTranslation;
		FLWCVector3 WorldViewOrigin;
	#else
		float3 WorldCameraOrigin;
		float3 PrevWorldCameraOrigin;
		float3 PreViewTranslation;
		float3 WorldViewOrigin;
	#endif
	float4 ScreenPositionScaleBias;
	float4x4 TranslatedWorldToView;
	float4x4 TranslatedWorldToCameraView;
	float4x4 TranslatedWorldToClip;
	float4x4 ViewToTranslatedWorld;
	float4x4 PrevViewToTranslatedWorld;
	float4x4 CameraViewToTranslatedWorld;
	float4 BufferBilinearUVMinMax;
	float4 XRPassthroughCameraUVs[ 2 ];
};
struct PrimitiveStruct
{
	float4x4 WorldToLocal;
	float4x4 LocalToWorld;
};

static ViewStruct View;
static ResolvedViewStruct ResolvedView;
static PrimitiveStruct Primitive;
uniform float4 View_BufferSizeAndInvSize;
uniform float4 LocalObjectBoundsMin;
uniform float4 LocalObjectBoundsMax;
static SamplerState Material_Wrap_WorldGroupSettings;
static SamplerState Material_Clamp_WorldGroupSettings;

#include "UnrealCommon.cginc"

static MaterialStruct Material;
void InitializeExpressions()
{
	Material.PreshaderBuffer[0] = float4(1000.000000,0.001000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[1] = float4(0.000000,0.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[2] = float4(0.000000,0.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[3] = float4(1.000000,1.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[4] = float4(1.000000,0.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[5] = float4(1.000000,0.000000,0.000000,0.100000);//(Unknown)
	Material.PreshaderBuffer[6] = float4(0.020000,1.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[7] = float4(0.020000,0.000000,0.020000,0.000000);//(Unknown)
	Material.PreshaderBuffer[8] = float4(0.002000,0.000000,0.002000,0.000000);//(Unknown)
	Material.PreshaderBuffer[9] = float4(1.000000,1.000000,-0.000000,-0.000000);//(Unknown)
	Material.PreshaderBuffer[10] = float4(-0.000000,0.000000,1.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[11] = float4(1.000000,0.000000,0.100000,0.000000);//(Unknown)
	Material.PreshaderBuffer[12] = float4(0.100000,0.000000,0.110000,0.000000);//(Unknown)
	Material.PreshaderBuffer[13] = float4(0.110000,0.000000,500.000000,0.002000);//(Unknown)
	Material.PreshaderBuffer[14] = float4(-0.000000,1.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[15] = float4(1.000000,0.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[16] = float4(-0.000000,1.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[17] = float4(0.011000,0.000000,0.011000,0.000000);//(Unknown)
	Material.PreshaderBuffer[18] = float4(0.000000,0.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[19] = float4(0.023580,0.124905,0.177083,1.000000);//(Unknown)
	Material.PreshaderBuffer[20] = float4(0.023580,0.124905,0.177083,200.000000);//(Unknown)
	Material.PreshaderBuffer[21] = float4(50.000000,0.020000,10.000000,0.005000);//(Unknown)
	Material.PreshaderBuffer[22] = float4(1.000000,0.100000,0.100000,0.000000);//(Unknown)
	Material.PreshaderBuffer[23] = float4(0.070740,0.374715,0.531249,0.010000);//(Unknown)
	Material.PreshaderBuffer[24] = float4(0.070740,0.374715,0.531249,0.000000);//(Unknown)
	Material.PreshaderBuffer[25] = float4(0.000000,0.000000,0.000000,0.000000);//(Unknown)
}
MaterialFloat CustomExpression1(FMaterialPixelParameters Parameters,Texture2D Tex, SamplerState TexSampler ,MaterialFloat2 UV,MaterialFloat2 UV1)
{
return Texture2DSampleGrad( Tex, TexSampler,UV,DDX(UV1),DDY(UV1)).x;
}

MaterialFloat CustomExpression0(FMaterialPixelParameters Parameters,MaterialFloat3 CamRay,MaterialFloat FOVcos,MaterialFloat PxDepth,MaterialFloat ScDepth,MaterialFloat maxDepth,float3 CamPos, FLWCVector3 LWCCamPos,float3 SurfacePos, FLWCVector3 LWCSurfacePos, inout MaterialFloat3 BottomPos, inout MaterialFloat TraversalLength, inout MaterialFloat NormalizedDepth)
{
//corrected entry and end depths
float entryDepth = PxDepth/FOVcos;
float endDepth = min( ScDepth/FOVcos , entryDepth + maxDepth );

// Bottom Pos
BottomPos = CamPos + (CamRay*(ScDepth/FOVcos));

// Density == 1 at max depth
TraversalLength = endDepth - entryDepth;
float density = saturate( TraversalLength / maxDepth ) ;

// Depth
NormalizedDepth = saturate((SurfacePos-BottomPos).z / maxDepth) ;

// OUT
return density ;
}
float3 GetMaterialWorldPositionOffset(FMaterialVertexParameters Parameters)
{
	return MaterialFloat3(0.00000000,0.00000000,0.00000000);;
}
void CalcPixelMaterialInputs(in out FMaterialPixelParameters Parameters, in out FPixelMaterialInputs PixelMaterialInputs)
{
	//WorldAligned texturing & others use normals & stuff that think Z is up
	Parameters.TangentToWorld[0] = Parameters.TangentToWorld[0].xzy;
	Parameters.TangentToWorld[1] = Parameters.TangentToWorld[1].xzy;
	Parameters.TangentToWorld[2] = Parameters.TangentToWorld[2].xzy;

	float3 WorldNormalCopy = Parameters.WorldNormal;

	// Initial calculations (required for Normal)
	MaterialFloat Local4 = (0.20000000 * View.GameTime);
	MaterialFloat Local5 = (Local4 * 0.10000000);
	MaterialFloat Local6 = (View.GameTime * Material.PreshaderBuffer[7].z);
	MaterialFloat Local7 = (View.GameTime * Material.PreshaderBuffer[7].w);
	MaterialFloat2 Local8 = MaterialFloat2(Parameters.TexCoords[VERTEX_INTERPOLATOR_0_TEXCOORDS_X].x, Parameters.TexCoords[VERTEX_INTERPOLATOR_0_TEXCOORDS_Y].y);
	MaterialFloat2 Local9 = (MaterialFloat2(Local6,Local7) + DERIV_BASE_VALUE(Local8));
	MaterialFloat2 Local10 = (MaterialFloat2(Local5,Local5) + DERIV_BASE_VALUE(Local9));
	MaterialFloat Local11 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local10), 1);
	MaterialFloat4 Local12 = UnpackNormalMap(Texture2DSample(Material_Texture2D_0,GetMaterialSharedSampler(samplerMaterial_Texture2D_0,View_MaterialTextureBilinearWrapedSampler),DERIV_BASE_VALUE(Local10)));
	MaterialFloat Local13 = MaterialStoreTexSample(Parameters, Local12, 1);
	MaterialFloat Local14 = (Local4 * -0.10000000);
	MaterialFloat2 Local15 = (DERIV_BASE_VALUE(Local9) + MaterialFloat2(0.41810000,0.35479999));
	MaterialFloat2 Local16 = (MaterialFloat2(Local14,Local14) + DERIV_BASE_VALUE(Local15));
	MaterialFloat Local17 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local16), 1);
	MaterialFloat4 Local18 = UnpackNormalMap(Texture2DSample(Material_Texture2D_0,GetMaterialSharedSampler(samplerMaterial_Texture2D_0,View_MaterialTextureBilinearWrapedSampler),DERIV_BASE_VALUE(Local16)));
	MaterialFloat Local19 = MaterialStoreTexSample(Parameters, Local18, 1);
	MaterialFloat3 Local20 = (Local12.rgb + Local18.rgb);
	MaterialFloat3 Local21 = (Local20 * ((MaterialFloat3)0.50000000));
	MaterialFloat3 Local22 = normalize(Local21);
	MaterialFloat2 Local23 = (DERIV_BASE_VALUE(Local9) + MaterialFloat2(0.86486101,0.14838400));
	MaterialFloat2 Local24 = (MaterialFloat2(Local14,Local5) + DERIV_BASE_VALUE(Local23));
	MaterialFloat Local25 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local24), 1);
	MaterialFloat4 Local26 = UnpackNormalMap(Texture2DSample(Material_Texture2D_0,GetMaterialSharedSampler(samplerMaterial_Texture2D_0,View_MaterialTextureBilinearWrapedSampler),DERIV_BASE_VALUE(Local24)));
	MaterialFloat Local27 = MaterialStoreTexSample(Parameters, Local26, 1);
	MaterialFloat2 Local28 = (DERIV_BASE_VALUE(Local9) + MaterialFloat2(0.65134001,0.75163800));
	MaterialFloat2 Local29 = (MaterialFloat2(Local5,Local14) + DERIV_BASE_VALUE(Local28));
	MaterialFloat Local30 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local29), 1);
	MaterialFloat4 Local31 = UnpackNormalMap(Texture2DSample(Material_Texture2D_0,GetMaterialSharedSampler(samplerMaterial_Texture2D_0,View_MaterialTextureBilinearWrapedSampler),DERIV_BASE_VALUE(Local29)));
	MaterialFloat Local32 = MaterialStoreTexSample(Parameters, Local31, 1);
	MaterialFloat3 Local33 = (Local26.rgb + Local31.rgb);
	MaterialFloat3 Local34 = (Local33 * ((MaterialFloat3)0.50000000));
	MaterialFloat3 Local35 = normalize(Local34);
	MaterialFloat3 Local36 = (Local22 + Local35);
	MaterialFloat3 Local37 = (Local36 * ((MaterialFloat3)0.50000000));
	MaterialFloat3 Local38 = normalize(Local37);
	MaterialFloat Local39 = (0.05000000 * View.GameTime);
	MaterialFloat Local40 = (Local39 * 0.10000000);
	MaterialFloat2 Local41 = (DERIV_BASE_VALUE(Local9) * ((MaterialFloat2)0.20000000));
	MaterialFloat2 Local42 = (MaterialFloat2(Local40,Local40) + DERIV_BASE_VALUE(Local41));
	MaterialFloat Local43 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local42), 2);
	MaterialFloat4 Local44 = UnpackNormalMap(Texture2DSample(Material_Texture2D_1,GetMaterialSharedSampler(samplerMaterial_Texture2D_1,View_MaterialTextureBilinearWrapedSampler),DERIV_BASE_VALUE(Local42)));
	MaterialFloat Local45 = MaterialStoreTexSample(Parameters, Local44, 2);
	MaterialFloat Local46 = (Local39 * -0.10000000);
	MaterialFloat2 Local47 = (DERIV_BASE_VALUE(Local41) + MaterialFloat2(0.41810000,0.35479999));
	MaterialFloat2 Local48 = (MaterialFloat2(Local46,Local46) + DERIV_BASE_VALUE(Local47));
	MaterialFloat Local49 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local48), 2);
	MaterialFloat4 Local50 = UnpackNormalMap(Texture2DSample(Material_Texture2D_1,GetMaterialSharedSampler(samplerMaterial_Texture2D_1,View_MaterialTextureBilinearWrapedSampler),DERIV_BASE_VALUE(Local48)));
	MaterialFloat Local51 = MaterialStoreTexSample(Parameters, Local50, 2);
	MaterialFloat3 Local52 = (Local44.rgb + Local50.rgb);
	MaterialFloat3 Local53 = (Local52 * ((MaterialFloat3)0.50000000));
	MaterialFloat3 Local54 = normalize(Local53);
	MaterialFloat2 Local55 = (DERIV_BASE_VALUE(Local41) + MaterialFloat2(0.86486101,0.14838400));
	MaterialFloat2 Local56 = (MaterialFloat2(Local46,Local40) + DERIV_BASE_VALUE(Local55));
	MaterialFloat Local57 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local56), 2);
	MaterialFloat4 Local58 = UnpackNormalMap(Texture2DSample(Material_Texture2D_1,GetMaterialSharedSampler(samplerMaterial_Texture2D_1,View_MaterialTextureBilinearWrapedSampler),DERIV_BASE_VALUE(Local56)));
	MaterialFloat Local59 = MaterialStoreTexSample(Parameters, Local58, 2);
	MaterialFloat2 Local60 = (DERIV_BASE_VALUE(Local41) + MaterialFloat2(0.65134001,0.75163800));
	MaterialFloat2 Local61 = (MaterialFloat2(Local40,Local46) + DERIV_BASE_VALUE(Local60));
	MaterialFloat Local62 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local61), 2);
	MaterialFloat4 Local63 = UnpackNormalMap(Texture2DSample(Material_Texture2D_1,GetMaterialSharedSampler(samplerMaterial_Texture2D_1,View_MaterialTextureBilinearWrapedSampler),DERIV_BASE_VALUE(Local61)));
	MaterialFloat Local64 = MaterialStoreTexSample(Parameters, Local63, 2);
	MaterialFloat3 Local65 = (Local58.rgb + Local63.rgb);
	MaterialFloat3 Local66 = (Local65 * ((MaterialFloat3)0.50000000));
	MaterialFloat3 Local67 = normalize(Local66);
	MaterialFloat3 Local68 = (Local54 + Local67);
	MaterialFloat3 Local69 = (Local68 * ((MaterialFloat3)0.50000000));
	MaterialFloat3 Local70 = normalize(Local69);
	FLWCVector3 Local71 = GetWorldPosition(Parameters);
	FLWCVector3 Local72 = ResolvedView.WorldCameraOrigin;
	FLWCVector3 Local73 = LWCSubtract(DERIV_BASE_VALUE(Local71), Local72);
	MaterialFloat3 Local74 = LWCToFloat(DERIV_BASE_VALUE(Local73));
	MaterialFloat Local75 = length(DERIV_BASE_VALUE(Local74));
	MaterialFloat Local76 = (DERIV_BASE_VALUE(Local75) / 10000.00000000);
	MaterialFloat Local77 = saturate(DERIV_BASE_VALUE(Local76));
	MaterialFloat3 Local78 = lerp(Local38,Local70,DERIV_BASE_VALUE(Local77));
	MaterialFloat Local79 = (View.GameTime * Material.PreshaderBuffer[8].z);
	MaterialFloat Local80 = (View.GameTime * Material.PreshaderBuffer[8].w);
	MaterialFloat2 Local81 = (DERIV_BASE_VALUE(Local9) * ((MaterialFloat2)0.05000000));
	MaterialFloat2 Local82 = (MaterialFloat2(Local79,Local80) + DERIV_BASE_VALUE(Local81));
	MaterialFloat Local83 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local82), 3);
	MaterialFloat4 Local84 = UnpackNormalMap(Texture2DSample(Material_Texture2D_2,GetMaterialSharedSampler(samplerMaterial_Texture2D_2,View_MaterialTextureBilinearWrapedSampler),DERIV_BASE_VALUE(Local82)));
	MaterialFloat Local85 = MaterialStoreTexSample(Parameters, Local84, 3);
	MaterialFloat Local86 = (DERIV_BASE_VALUE(Local75) / 100000.00000000);
	MaterialFloat Local87 = saturate(DERIV_BASE_VALUE(Local86));
	MaterialFloat Local88 = min(DERIV_BASE_VALUE(Local87),0.89999998);
	MaterialFloat3 Local89 = lerp(Local84.rgb,Parameters.TangentToWorld[2],DERIV_BASE_VALUE(Local88));
	MaterialFloat Local90 = (DERIV_BASE_VALUE(Local75) / 200000.00000000);
	MaterialFloat Local91 = saturate(DERIV_BASE_VALUE(Local90));
	MaterialFloat Local92 = (DERIV_BASE_VALUE(Local91) * 2.00000000);
	MaterialFloat Local93 = saturate(DERIV_BASE_VALUE(Local92));
	MaterialFloat3 Local94 = lerp(Local78,Local89,DERIV_BASE_VALUE(Local93));
	MaterialFloat Local95 = (DERIV_BASE_VALUE(Local92) - 1.00000000);
	MaterialFloat Local96 = saturate(DERIV_BASE_VALUE(Local95));
	MaterialFloat3 Local97 = lerp(Local94,Parameters.TangentToWorld[2],DERIV_BASE_VALUE(Local96));
	MaterialFloat3 Local98 = normalize(Local97);
	MaterialFloat3 Local99 = lerp(Parameters.TangentToWorld[2],Local98,Material.PreshaderBuffer[9].y);
	MaterialFloat3 Local100 = normalize(Local99);
	MaterialFloat Local101 = (0.25000000 * View.GameTime);
	MaterialFloat Local102 = (Local101 * 0.10000000);
	MaterialFloat Local103 = (View.GameTime * Material.PreshaderBuffer[13].x);
	MaterialFloat Local104 = (View.GameTime * Material.PreshaderBuffer[13].y);
	FLWCVector3 Local105 = LWCMultiply(DERIV_BASE_VALUE(Local71), LWCPromote(((MaterialFloat3)Material.PreshaderBuffer[13].w)));
	FLWCVector2 Local106 = MakeLWCVector(LWCGetX(DERIV_BASE_VALUE(Local105)), LWCGetY(DERIV_BASE_VALUE(Local105)));
	FLWCVector2 Local107 = LWCAdd(LWCPromote(MaterialFloat2(Local103,Local104)), DERIV_BASE_VALUE(Local106));
	FLWCVector2 Local108 = LWCAdd(LWCPromote((MaterialFloat2(0.50000000,0.50000000) * -1.00000000)), DERIV_BASE_VALUE(Local107));
	FLWCScalar Local109 = LWCDot(DERIV_BASE_VALUE(Local108), LWCPromote(Material.PreshaderBuffer[11].xy));
	FLWCScalar Local110 = LWCDot(DERIV_BASE_VALUE(Local108), LWCPromote(Material.PreshaderBuffer[14].xy));
	FLWCVector2 Local111 = MakeLWCVector(LWCPromote(DERIV_BASE_VALUE(Local109)),LWCPromote(DERIV_BASE_VALUE(Local110)));
	FLWCVector2 Local112 = LWCAdd(LWCPromote(MaterialFloat2(0.50000000,0.50000000)), DERIV_BASE_VALUE(Local111));
	FLWCVector2 Local113 = LWCAdd(LWCPromote(MaterialFloat2(Local102,Local102)), DERIV_BASE_VALUE(Local112));
	MaterialFloat2 Local114 = LWCApplyAddressMode(DERIV_BASE_VALUE(Local113), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local115 = MaterialStoreTexCoordScale(Parameters, Local114, 4);
	MaterialFloat4 Local116 = UnpackNormalMap(Texture2DSample(Material_Texture2D_3,GetMaterialSharedSampler(samplerMaterial_Texture2D_3,View_MaterialTextureBilinearWrapedSampler),Local114));
	MaterialFloat Local117 = MaterialStoreTexSample(Parameters, Local116, 4);
	MaterialFloat Local118 = (Local101 * -0.10000000);
	FLWCVector2 Local119 = LWCAdd(DERIV_BASE_VALUE(Local112), LWCPromote(MaterialFloat2(0.41810000,0.35479999)));
	FLWCVector2 Local120 = LWCAdd(LWCPromote(MaterialFloat2(Local118,Local118)), DERIV_BASE_VALUE(Local119));
	MaterialFloat2 Local121 = LWCApplyAddressMode(DERIV_BASE_VALUE(Local120), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local122 = MaterialStoreTexCoordScale(Parameters, Local121, 4);
	MaterialFloat4 Local123 = UnpackNormalMap(Texture2DSample(Material_Texture2D_3,GetMaterialSharedSampler(samplerMaterial_Texture2D_3,View_MaterialTextureBilinearWrapedSampler),Local121));
	MaterialFloat Local124 = MaterialStoreTexSample(Parameters, Local123, 4);
	MaterialFloat3 Local125 = (Local116.rgb + Local123.rgb);
	MaterialFloat3 Local126 = (Local125 * ((MaterialFloat3)0.50000000));
	MaterialFloat3 Local127 = normalize(Local126);
	FLWCVector2 Local128 = LWCAdd(DERIV_BASE_VALUE(Local112), LWCPromote(MaterialFloat2(0.86486101,0.14838400)));
	FLWCVector2 Local129 = LWCAdd(LWCPromote(MaterialFloat2(Local118,Local102)), DERIV_BASE_VALUE(Local128));
	MaterialFloat2 Local130 = LWCApplyAddressMode(DERIV_BASE_VALUE(Local129), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local131 = MaterialStoreTexCoordScale(Parameters, Local130, 4);
	MaterialFloat4 Local132 = UnpackNormalMap(Texture2DSample(Material_Texture2D_3,GetMaterialSharedSampler(samplerMaterial_Texture2D_3,View_MaterialTextureBilinearWrapedSampler),Local130));
	MaterialFloat Local133 = MaterialStoreTexSample(Parameters, Local132, 4);
	FLWCVector2 Local134 = LWCAdd(DERIV_BASE_VALUE(Local112), LWCPromote(MaterialFloat2(0.65134001,0.75163800)));
	FLWCVector2 Local135 = LWCAdd(LWCPromote(MaterialFloat2(Local102,Local118)), DERIV_BASE_VALUE(Local134));
	MaterialFloat2 Local136 = LWCApplyAddressMode(DERIV_BASE_VALUE(Local135), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local137 = MaterialStoreTexCoordScale(Parameters, Local136, 4);
	MaterialFloat4 Local138 = UnpackNormalMap(Texture2DSample(Material_Texture2D_3,GetMaterialSharedSampler(samplerMaterial_Texture2D_3,View_MaterialTextureBilinearWrapedSampler),Local136));
	MaterialFloat Local139 = MaterialStoreTexSample(Parameters, Local138, 4);
	MaterialFloat3 Local140 = (Local132.rgb + Local138.rgb);
	MaterialFloat3 Local141 = (Local140 * ((MaterialFloat3)0.50000000));
	MaterialFloat3 Local142 = normalize(Local141);
	MaterialFloat3 Local143 = (Local127 + Local142);
	MaterialFloat3 Local144 = (Local143 * ((MaterialFloat3)0.50000000));
	MaterialFloat3 Local145 = normalize(Local144);
	MaterialFloat3 Local146 = (Material.PreshaderBuffer[15].xyz * ((MaterialFloat3)Local145.r));
	MaterialFloat3 Local147 = (Material.PreshaderBuffer[16].xyz * ((MaterialFloat3)Local145.g));
	MaterialFloat3 Local148 = (Local146 + Local147);
	MaterialFloat3 Local149 = (Parameters.TangentToWorld[2] * ((MaterialFloat3)Local145.b));
	MaterialFloat3 Local150 = (Local149 + MaterialFloat3(0.00000000,0.00000000,0.00000000));
	MaterialFloat3 Local151 = (Local148 + Local150);
	MaterialFloat Local152 = (View.GameTime / 40.00000000);
	MaterialFloat Local153 = (Local152 * 6.28318548);
	MaterialFloat Local154 = sin(Local153);
	MaterialFloat Local155 = saturate(DERIV_BASE_VALUE(Local154));
	MaterialFloat Local156 = (View.GameTime * Material.PreshaderBuffer[17].z);
	MaterialFloat Local157 = (View.GameTime * Material.PreshaderBuffer[17].w);
	FLWCVector2 Local158 = LWCMultiply(DERIV_BASE_VALUE(Local107), LWCPromote(((MaterialFloat2)0.05000000)));
	FLWCVector2 Local159 = LWCAdd(LWCPromote(MaterialFloat2(Local156,Local157)), DERIV_BASE_VALUE(Local158));
	MaterialFloat2 Local160 = LWCApplyAddressMode(DERIV_BASE_VALUE(Local159), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local161 = MaterialStoreTexCoordScale(Parameters, Local160, 5);
	MaterialFloat4 Local162 = ProcessMaterialLinearGreyscaleTextureLookup(Texture2DSample(Material_Texture2D_4,GetMaterialSharedSampler(samplerMaterial_Texture2D_4,View_MaterialTextureBilinearWrapedSampler),Local160));
	MaterialFloat Local163 = MaterialStoreTexSample(Parameters, Local162, 5);
	MaterialFloat Local164 = PositiveClampedPow(Local162.r,2.00000000);
	MaterialFloat Local165 = saturate(Local164);
	MaterialFloat Local166 = (DERIV_BASE_VALUE(Local155) * Local165);
	FLWCVector3 Local167 = LWCDivide(DERIV_BASE_VALUE(Local71), ((MaterialFloat3)20000.00000000));
	FLWCVector2 Local168 = MakeLWCVector(LWCGetX(DERIV_BASE_VALUE(Local167)), LWCGetY(DERIV_BASE_VALUE(Local167)));
	FLWCVector2 Local169 = LWCAdd(LWCPromote(MaterialFloat2(Local103,Local104)), DERIV_BASE_VALUE(Local168));
	MaterialFloat2 Local170 = LWCApplyAddressMode(DERIV_BASE_VALUE(Local169), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local171 = MaterialStoreTexCoordScale(Parameters, Local170, 6);
	MaterialFloat4 Local172 = ProcessMaterialLinearGreyscaleTextureLookup(Texture2DSample(Material_Texture2D_5,GetMaterialSharedSampler(samplerMaterial_Texture2D_5,View_MaterialTextureBilinearWrapedSampler),Local170));
	MaterialFloat Local173 = MaterialStoreTexSample(Parameters, Local172, 6);
	MaterialFloat Local174 = lerp((0.00000000 - 1.00000000),(1.00000000 + 1.00000000),Local172.r);
	MaterialFloat Local175 = saturate(Local174);
	MaterialFloat Local176 = (Local166 * Local175.r);
	MaterialFloat Local177 = (1.00000000 - DERIV_BASE_VALUE(Local87));
	MaterialFloat Local178 = (Local176 * DERIV_BASE_VALUE(Local177));
	MaterialFloat Local179 = (Local178 * Material.PreshaderBuffer[18].x);
	MaterialFloat Local180 = saturate(Local179);
	MaterialFloat3 Local181 = lerp(Parameters.TangentToWorld[2],Local151,Local180);
	MaterialFloat3 Local182 = normalize(Local181);
	MaterialFloat3 Local183 = (Local100 + Local182);
	MaterialFloat3 Local184 = (Local183 * ((MaterialFloat3)0.50000000));
	MaterialFloat3 Local185 = normalize(Local184);
	MaterialFloat Local186 = GetPixelDepth(Parameters);
	MaterialFloat Local187 = CalcSceneDepth(ScreenAlignedPosition(GetScreenPosition(Parameters)));
	MaterialFloat Local188 = (Local187 - DERIV_BASE_VALUE(Local186));
	MaterialFloat Local189 = (Local188 / max(10.00000000,0.00001000));
	MaterialFloat Local190 = saturate(Local189);
	MaterialFloat Local191 = (1.00000000 * Local190);
	MaterialFloat Local192 = (Local191 * Local191);
	MaterialFloat Local193 = saturate(Local192);
	MaterialFloat Local194 = (1.00000000 - Local193);
	MaterialFloat3 Local195 = lerp(Local185,Parameters.TangentToWorld[2],Local194);
	MaterialFloat3 Local196 = normalize(Local195);
	MaterialFloat Local197 = saturate(Parameters.TangentToWorld[2].b);
	MaterialFloat3 Local198 = lerp(Parameters.TangentToWorld[2],Local196,Local197);
	MaterialFloat3 Local199 = normalize(Local198);

	// The Normal is a special case as it might have its own expressions and also be used to calculate other inputs, so perform the assignment here
	PixelMaterialInputs.Normal = Local199;


#if TEMPLATE_USES_STRATA
	Parameters.StrataPixelFootprint = StrataGetPixelFootprint(Parameters.WorldPosition_CamRelative, GetRoughnessFromNormalCurvature(Parameters));
	Parameters.SharedLocalBases = StrataInitialiseSharedLocalBases();
	Parameters.StrataTree = GetInitialisedStrataTree();
#endif

	// Note that here MaterialNormal can be in world space or tangent space
	float3 MaterialNormal = GetMaterialNormal(Parameters, PixelMaterialInputs);

#if MATERIAL_TANGENTSPACENORMAL

#if FEATURE_LEVEL >= FEATURE_LEVEL_SM4
	// Mobile will rely on only the final normalize for performance
	MaterialNormal = normalize(MaterialNormal);
#endif

	// normalizing after the tangent space to world space conversion improves quality with sheared bases (UV layout to WS causes shrearing)
	// use full precision normalize to avoid overflows
	Parameters.WorldNormal = TransformTangentNormalToWorld(Parameters.TangentToWorld, MaterialNormal);

#else //MATERIAL_TANGENTSPACENORMAL

	Parameters.WorldNormal = normalize(MaterialNormal);

#endif //MATERIAL_TANGENTSPACENORMAL

#if MATERIAL_TANGENTSPACENORMAL
	// flip the normal for backfaces being rendered with a two-sided material
	Parameters.WorldNormal *= Parameters.TwoSidedSign;
#endif

	Parameters.ReflectionVector = ReflectionAboutCustomWorldNormal(Parameters, Parameters.WorldNormal, false);

#if !PARTICLE_SPRITE_FACTORY
	Parameters.Particle.MotionBlurFade = 1.0f;
#endif // !PARTICLE_SPRITE_FACTORY

	// Now the rest of the inputs
	MaterialFloat3 Local200 = PositiveClampedPow(Material.PreshaderBuffer[20].xyz,((MaterialFloat3)2.20000005));
	MaterialFloat Local201 = (DERIV_BASE_VALUE(Local75) / 3000.00000000);
	MaterialFloat Local202 = saturate(DERIV_BASE_VALUE(Local201));
	MaterialFloat Local203 = (1.00000000 - DERIV_BASE_VALUE(Local202));
	MaterialFloat Local204 = (DERIV_BASE_VALUE(Local75) / 1500.00000000);
	MaterialFloat Local205 = saturate(DERIV_BASE_VALUE(Local204));
	MaterialFloat Local206 = lerp(0.00000000,35.00000000,DERIV_BASE_VALUE(Local205));
	MaterialFloat2 Local207 = (Local199.rg * ((MaterialFloat2)DERIV_BASE_VALUE(Local206)));
	MaterialFloat3 Local208 = (Parameters.CameraVector * ((MaterialFloat3)-1.00000000));
	MaterialFloat3 Local209 = mul(MaterialFloat3(0.00000000,0.00000000,1.00000000), (MaterialFloat3x3)(ResolvedView.ViewToTranslatedWorld));
	MaterialFloat3 Local210 = Local209;
	MaterialFloat Local211 = dot(Local208,Local210);
	MaterialFloat Local212 = DERIV_BASE_VALUE(Local186).r;
	MaterialFloat3 Local213 = MaterialFloat3(0.0f, 0.0f, 0.0f);
	MaterialFloat Local214 = 0.0f;
	MaterialFloat Local215 = 0.0f;
	MaterialFloat Local216 = CustomExpression0(Parameters,Local208,Local211,DERIV_BASE_VALUE(Local212),Local187.r,Material.PreshaderBuffer[20].w,LWCToFloat(Local72),Local72,LWCToFloat(DERIV_BASE_VALUE(Local71)),DERIV_BASE_VALUE(Local71),Local213,Local214,Local215);
	FLWCVector3 Local217 = LWCAdd(GetObjectWorldPosition(Parameters), LWCPromote(MaterialFloat3(MaterialFloat2(0.00000000,0.00000000),GetPrimitiveData(Parameters).ObjectRadius)));
	FLWCVector3 Local218 = LWCSubtract(LWCPromote(Local213), Local217);
	MaterialFloat3 Local219 = LWCNormalize(Local218);
	MaterialFloat Local220 = atan2Fast(Local219.b,Local219.g);
	MaterialFloat Local221 = (Local220 / (3.14159203 * 1.00000000));
	MaterialFloat Local222 = asinFast(Local219.r);
	MaterialFloat Local223 = (Local222 / ((3.14159203 * 1.00000000) * 0.50000000));
	MaterialFloat2 Local224 = (MaterialFloat2(Local221,Local223) + ((MaterialFloat2)1.00000000));
	MaterialFloat2 Local225 = (Local224 * ((MaterialFloat2)0.50000000));
	MaterialFloat2 Local226 = (Local225 * ((MaterialFloat2)GetPrimitiveData(Parameters).ObjectRadius));
	MaterialFloat2 Local227 = (Local207 + Local226);
	MaterialFloat2 Local228 = (Local227 * ((MaterialFloat2)Material.PreshaderBuffer[21].y));
	MaterialFloat2 Local229 = frac(Local228);
	MaterialFloat2 Local230 = (Local229 / MaterialFloat2(10.00000000,10.00000000));
	MaterialFloat Local231 = frac(View.GameTime);
	MaterialFloat2 Local232 = MaterialFloat2(DERIV_BASE_VALUE(Local231),DERIV_BASE_VALUE(Local231));
	MaterialFloat2 Local233 = (MaterialFloat2((10.00000000 * 10.00000000),10.00000000) * DERIV_BASE_VALUE(Local232));
	MaterialFloat2 Local234 = floor(DERIV_BASE_VALUE(Local233));
	MaterialFloat2 Local235 = (Local234 / MaterialFloat2(10.00000000,10.00000000));
	MaterialFloat2 Local236 = (Local230 + Local235);
	MaterialFloat2 Local237 = (MaterialFloat2(10.00000000,10.00000000) * Local236);
	MaterialFloat2 Local238 = frac(Local237);
	MaterialFloat2 Local239 = ((MaterialFloat2(1.00000000,1.00000000) - ((MaterialFloat2(4.00000000,4.00000000) / ((MaterialFloat2(4.00000000,4.00000000) * 2.00000000) + MaterialFloat2(256.00000000,256.00000000))) * 2.00000000)) * Local238);
	MaterialFloat2 Local240 = ((MaterialFloat2(4.00000000,4.00000000) / ((MaterialFloat2(4.00000000,4.00000000) * 2.00000000) + MaterialFloat2(256.00000000,256.00000000))) + Local239);
	MaterialFloat2 Local241 = floor(Local237);
	MaterialFloat2 Local242 = (Local240 + Local241);
	MaterialFloat2 Local243 = (Local242 / MaterialFloat2(10.00000000,10.00000000));
	MaterialFloat Local244 = CustomExpression1(Parameters,Material_Texture2D_6,samplerMaterial_Texture2D_6,Local243,Local228);
	MaterialFloat Local245 = (DERIV_BASE_VALUE(Local203) * Local244);
	MaterialFloat Local246 = (Local215 * Local215);
	MaterialFloat Local247 = (1.00000000 - Local215);
	MaterialFloat Local248 = (Local246 * Local247);
	MaterialFloat Local249 = saturate(Local248);
	MaterialFloat Local250 = (Local245 * Local249);
	MaterialFloat Local251 = (Local214 / 1500.00000000);
	MaterialFloat Local252 = saturate(Local251);
	MaterialFloat Local253 = (1.00000000 - Local252);
	MaterialFloat Local254 = (Local250 * Local253);
	MaterialFloat Local255 = (Local254 * Material.PreshaderBuffer[21].z);
	MaterialFloat2 Local256 = GetViewportUV(Parameters);
	MaterialFloat2 Local257 = DERIV_BASE_VALUE(Local256).rg;
	MaterialFloat Local258 = dot(Local210,Local208);
	MaterialFloat Local259 = (Local187.r / Local258);
	MaterialFloat3 Local260 = (Local208 * ((MaterialFloat3)Local259));
	FLWCVector3 Local261 = LWCAdd(LWCPromote(Local260), Local72);
	FLWCVector3 Local262 = LWCSubtract(DERIV_BASE_VALUE(Local71), Local261);
	MaterialFloat Local263 = (LWCToFloat(Local262).b * Material.PreshaderBuffer[21].w);
	MaterialFloat Local264 = saturate(Local263);
	MaterialFloat Local265 = lerp(0.02000000,0.15000001,Local264);
	MaterialFloat2 Local266 = (((MaterialFloat2)Local265) * Local199.rg);
	MaterialFloat2 Local267 = (DERIV_BASE_VALUE(Local257) + Local266);
	MaterialFloat2 Local268 = MaterialFloat2(ViewportUVToBufferUV(Local267));
	MaterialFloat2 Local269 = max(Local268,ResolvedView.BufferBilinearUVMinMax.xy);
	MaterialFloat2 Local270 = min(Local269,ResolvedView.BufferBilinearUVMinMax.zw);
	MaterialFloat Local271 = CalcSceneDepth(Local270);
	MaterialFloat2 Local272 = select((abs(DERIV_BASE_VALUE(Local212) - Local271.r) > 0.00001000), select((DERIV_BASE_VALUE(Local212) >= Local271.r), MaterialFloat2(0.00000000,0.00000000), Local266), MaterialFloat2(0.00000000,0.00000000));
	MaterialFloat2 Local273 = (Local272 + DERIV_BASE_VALUE(Local257));
	MaterialFloat2 Local274 = MaterialFloat2(ViewportUVToBufferUV(Local273));
	MaterialFloat2 Local275 = max(Local274,ResolvedView.BufferBilinearUVMinMax.xy);
	MaterialFloat2 Local276 = min(Local275,ResolvedView.BufferBilinearUVMinMax.zw);
	MaterialFloat3 Local277 = DecodeSceneColorForMaterialNode(Local276);
	MaterialFloat2 Local278 = View.ViewSizeAndInvSize.zw;
	MaterialFloat Local279 = lerp(0.00000000,3.00000000,Material.PreshaderBuffer[22].z);
	MaterialFloat Local280 = floor(Local279);
	MaterialFloat2 Local281 = (Local278 * ((MaterialFloat2)Local280));
	MaterialFloat Local282 = (Local281.g * -1.00000000);
	MaterialFloat2 Local283 = (MaterialFloat2(0.00000000,Local282) + Local273);
	MaterialFloat2 Local284 = MaterialFloat2(ViewportUVToBufferUV(Local283));
	MaterialFloat2 Local285 = max(Local284,ResolvedView.BufferBilinearUVMinMax.xy);
	MaterialFloat2 Local286 = min(Local285,ResolvedView.BufferBilinearUVMinMax.zw);
	MaterialFloat3 Local287 = DecodeSceneColorForMaterialNode(Local286);
	MaterialFloat2 Local288 = (MaterialFloat2(0.00000000,Local281.g) + Local273);
	MaterialFloat2 Local289 = MaterialFloat2(ViewportUVToBufferUV(Local288));
	MaterialFloat2 Local290 = max(Local289,ResolvedView.BufferBilinearUVMinMax.xy);
	MaterialFloat2 Local291 = min(Local290,ResolvedView.BufferBilinearUVMinMax.zw);
	MaterialFloat3 Local292 = DecodeSceneColorForMaterialNode(Local291);
	MaterialFloat3 Local293 = (Local287 + Local292);
	MaterialFloat Local294 = (Local281.r * -1.00000000);
	MaterialFloat2 Local295 = (MaterialFloat2(Local294,0.00000000) + Local273);
	MaterialFloat2 Local296 = MaterialFloat2(ViewportUVToBufferUV(Local295));
	MaterialFloat2 Local297 = max(Local296,ResolvedView.BufferBilinearUVMinMax.xy);
	MaterialFloat2 Local298 = min(Local297,ResolvedView.BufferBilinearUVMinMax.zw);
	MaterialFloat3 Local299 = DecodeSceneColorForMaterialNode(Local298);
	MaterialFloat2 Local300 = (MaterialFloat2(Local281.r,0.00000000) + Local273);
	MaterialFloat2 Local301 = MaterialFloat2(ViewportUVToBufferUV(Local300));
	MaterialFloat2 Local302 = max(Local301,ResolvedView.BufferBilinearUVMinMax.xy);
	MaterialFloat2 Local303 = min(Local302,ResolvedView.BufferBilinearUVMinMax.zw);
	MaterialFloat3 Local304 = DecodeSceneColorForMaterialNode(Local303);
	MaterialFloat3 Local305 = (Local299 + Local304);
	MaterialFloat3 Local306 = (Local293 + Local305);
	MaterialFloat3 Local307 = (Local306 / ((MaterialFloat3)4.00000000));
	MaterialFloat3 Local308 = (Local277 + Local307);
	MaterialFloat3 Local309 = (Local308 / ((MaterialFloat3)2.00000000));
	MaterialFloat Local310 = (Local216 + Material.PreshaderBuffer[23].w);
	MaterialFloat Local311 = saturate(Local310);
	MaterialFloat3 Local312 = lerp(Material.PreshaderBuffer[24].xyz,Material.PreshaderBuffer[20].xyz,Local311);
	MaterialFloat3 Local313 = (Local309.rgb * Local312);
	MaterialFloat3 Local314 = (((MaterialFloat3)Local255) * Local313);
	MaterialFloat3 Local315 = (Local314 + Local313);
	MaterialFloat Local316 = (Local216 * Material.PreshaderBuffer[22].x);
	MaterialFloat Local317 = PositiveClampedPow(0.50000000,Local316);
	MaterialFloat Local318 = saturate(Local317);
	MaterialFloat3 Local319 = lerp(Local200,Local315,Local318);
	MaterialFloat Local320 = dot(Local199,Parameters.CameraVector);
	MaterialFloat Local321 = max(0.00000000,Local320);
	MaterialFloat Local322 = (1.00000000 - Local321);
	MaterialFloat Local323 = abs(Local322);
	MaterialFloat Local324 = max(Local323,0.00010000);
	MaterialFloat Local325 = PositiveClampedPow(Local324,5.00000000);
	MaterialFloat Local326 = (Local325 * (1.00000000 - (0.25500000 * 0.08000000)));
	MaterialFloat Local327 = (Local326 + (0.25500000 * 0.08000000));
	MaterialFloat Local328 = (1.00000000 - Local327);
	MaterialFloat3 Local329 = (Local319 * ((MaterialFloat3)Local328));
	MaterialFloat3 Local330 = lerp(Local329,Material.PreshaderBuffer[25].xyz,Material.PreshaderBuffer[24].w);

	PixelMaterialInputs.EmissiveColor = Local330;
	PixelMaterialInputs.Opacity = 1.00000000;
	PixelMaterialInputs.OpacityMask = 1.00000000;
	PixelMaterialInputs.BaseColor = MaterialFloat3(0.00200000,0.00200000,0.00200000);
	PixelMaterialInputs.Metallic = 0.00000000;
	PixelMaterialInputs.Specular = 0.25500000;
	PixelMaterialInputs.Roughness = 0.10000000;
	PixelMaterialInputs.Anisotropy = 0.00000000;
	PixelMaterialInputs.Normal = Local199;
	PixelMaterialInputs.Tangent = Parameters.TangentToWorld[0];
	PixelMaterialInputs.Subsurface = 0;
	PixelMaterialInputs.AmbientOcclusion = 1.00000000;
	PixelMaterialInputs.Refraction = MaterialFloat3(MaterialFloat3(1.00000000,0.00000000,0.00000000).xy,Material.PreshaderBuffer[25].w);
	PixelMaterialInputs.PixelDepthOffset = 0.00000000;
	PixelMaterialInputs.ShadingModel = 1;
	PixelMaterialInputs.FrontMaterial = GetInitialisedStrataData();
	PixelMaterialInputs.SurfaceThickness = 0.01000000;


#if MATERIAL_USES_ANISOTROPY
	Parameters.WorldTangent = CalculateAnisotropyTangent(Parameters, PixelMaterialInputs);
#else
	Parameters.WorldTangent = 0;
#endif
}

#define UnityObjectToWorldDir TransformObjectToWorld

void SetupCommonData( int Parameters_PrimitiveId )
{
	View_MaterialTextureBilinearWrapedSampler = SamplerState_Linear_Repeat;
	View_MaterialTextureBilinearClampedSampler = SamplerState_Linear_Clamp;

	Material_Wrap_WorldGroupSettings = SamplerState_Linear_Repeat;
	Material_Clamp_WorldGroupSettings = SamplerState_Linear_Clamp;

	View.GameTime = View.RealTime = _Time.y;// _Time is (t/20, t, t*2, t*3)
	View.PrevFrameGameTime = View.GameTime - unity_DeltaTime.x;//(dt, 1/dt, smoothDt, 1/smoothDt)
	View.PrevFrameRealTime = View.RealTime;
	View.DeltaTime = unity_DeltaTime.x;
	View.MaterialTextureMipBias = 0.0;
	View.TemporalAAParams = float4( 0, 0, 0, 0 );
	View.ViewRectMin = float2( 0, 0 );
	View.ViewSizeAndInvSize = View_BufferSizeAndInvSize;
	View.MaterialTextureDerivativeMultiply = 1.0f;
	View.StateFrameIndexMod8 = 0;
	View.FrameNumber = (int)_Time.y;
	View.FieldOfViewWideAngles = float2( PI * 0.42f, PI * 0.42f );//75degrees, default unity
	View.RuntimeVirtualTextureMipLevel = float4( 0, 0, 0, 0 );
	View.PreExposure = 0;
	View.BufferBilinearUVMinMax = float4(
		View_BufferSizeAndInvSize.z * ( 0 + 0.5 ),//EffectiveViewRect.Min.X
		View_BufferSizeAndInvSize.w * ( 0 + 0.5 ),//EffectiveViewRect.Min.Y
		View_BufferSizeAndInvSize.z * ( View_BufferSizeAndInvSize.x - 0.5 ),//EffectiveViewRect.Max.X
		View_BufferSizeAndInvSize.w * ( View_BufferSizeAndInvSize.y - 0.5 ) );//EffectiveViewRect.Max.Y

	for( int i2 = 0; i2 < 40; i2++ )
		View.PrimitiveSceneData[ i2 ] = float4( 0, 0, 0, 0 );

	float4x4 LocalToWorld = transpose( UNITY_MATRIX_M );
    LocalToWorld[3] = float4(ToUnrealPos(LocalToWorld[3]), LocalToWorld[3].w);
	float4x4 WorldToLocal = transpose( UNITY_MATRIX_I_M );
	float4x4 ViewMatrix = transpose( UNITY_MATRIX_V );
	float4x4 InverseViewMatrix = transpose( UNITY_MATRIX_I_V );
	float4x4 ViewProjectionMatrix = transpose( UNITY_MATRIX_VP );
	uint PrimitiveBaseOffset = Parameters_PrimitiveId * PRIMITIVE_SCENE_DATA_STRIDE;
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 0 ] = LocalToWorld[ 0 ];//LocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 1 ] = LocalToWorld[ 1 ];//LocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 2 ] = LocalToWorld[ 2 ];//LocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 3 ] = LocalToWorld[ 3 ];//LocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 5 ] = float4( ToUnrealPos( SHADERGRAPH_OBJECT_POSITION ), 100.0 );//ObjectWorldPosition
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 6 ] = WorldToLocal[ 0 ];//WorldToLocal
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 7 ] = WorldToLocal[ 1 ];//WorldToLocal
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 8 ] = WorldToLocal[ 2 ];//WorldToLocal
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 9 ] = WorldToLocal[ 3 ];//WorldToLocal
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 10 ] = LocalToWorld[ 0 ];//PreviousLocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 11 ] = LocalToWorld[ 1 ];//PreviousLocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 12 ] = LocalToWorld[ 2 ];//PreviousLocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 13 ] = LocalToWorld[ 3 ];//PreviousLocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 18 ] = float4( ToUnrealPos( SHADERGRAPH_OBJECT_POSITION ), 0 );//ActorWorldPosition
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 19 ] = LocalObjectBoundsMax - LocalObjectBoundsMin;//ObjectBounds
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 21 ] = mul( LocalToWorld, float3( 1, 0, 0 ) );
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 23 ] = LocalObjectBoundsMin;//LocalObjectBoundsMin 
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 24 ] = LocalObjectBoundsMax;//LocalObjectBoundsMax

#ifdef UE5
	ResolvedView.WorldCameraOrigin = LWCPromote( ToUnrealPos( _WorldSpaceCameraPos.xyz ) );
	ResolvedView.PreViewTranslation = LWCPromote( float3( 0, 0, 0 ) );
	ResolvedView.WorldViewOrigin = LWCPromote( float3( 0, 0, 0 ) );
#else
	ResolvedView.WorldCameraOrigin = ToUnrealPos( _WorldSpaceCameraPos.xyz );
	ResolvedView.PreViewTranslation = float3( 0, 0, 0 );
	ResolvedView.WorldViewOrigin = float3( 0, 0, 0 );
#endif
	ResolvedView.PrevWorldCameraOrigin = ResolvedView.WorldCameraOrigin;
	ResolvedView.ScreenPositionScaleBias = float4( 1, 1, 0, 0 );
	ResolvedView.TranslatedWorldToView		 = ViewMatrix;
	ResolvedView.TranslatedWorldToCameraView = ViewMatrix;
	ResolvedView.TranslatedWorldToClip		 = ViewProjectionMatrix;
	ResolvedView.ViewToTranslatedWorld		 = InverseViewMatrix;
	ResolvedView.PrevViewToTranslatedWorld = ResolvedView.ViewToTranslatedWorld;
	ResolvedView.CameraViewToTranslatedWorld = InverseViewMatrix;
	ResolvedView.BufferBilinearUVMinMax = View.BufferBilinearUVMinMax;
	Primitive.WorldToLocal = WorldToLocal;
	Primitive.LocalToWorld = LocalToWorld;
}
#define VS_USES_UNREAL_SPACE 1
float3 PrepareAndGetWPO( float4 VertexColor, float3 UnrealWorldPos, float3 UnrealNormal, float4 InTangent,
						 float4 UV0, float4 UV1 )
{
	InitializeExpressions();
	FMaterialVertexParameters Parameters = (FMaterialVertexParameters)0;

	float3 InWorldNormal = UnrealNormal;
	float4 tangentWorld = InTangent;
	tangentWorld.xyz = normalize( tangentWorld.xyz );
	//float3x3 tangentToWorld = CreateTangentToWorldPerVertex( InWorldNormal, tangentWorld.xyz, tangentWorld.w );
	Parameters.TangentToWorld = float3x3( normalize( cross( InWorldNormal, tangentWorld.xyz ) * tangentWorld.w ), tangentWorld.xyz, InWorldNormal );

	
	#ifdef VS_USES_UNREAL_SPACE
		UnrealWorldPos = ToUnrealPos( UnrealWorldPos );
	#endif
	Parameters.WorldPosition = UnrealWorldPos;
	#ifdef VS_USES_UNREAL_SPACE
		Parameters.TangentToWorld[ 0 ] = Parameters.TangentToWorld[ 0 ].xzy;
		Parameters.TangentToWorld[ 1 ] = Parameters.TangentToWorld[ 1 ].xzy;
		Parameters.TangentToWorld[ 2 ] = Parameters.TangentToWorld[ 2 ].xzy;//WorldAligned texturing uses normals that think Z is up
	#endif

	Parameters.VertexColor = VertexColor;

#if NUM_MATERIAL_TEXCOORDS_VERTEX > 0			
	Parameters.TexCoords[ 0 ] = float2( UV0.x, UV0.y );
#endif
#if NUM_MATERIAL_TEXCOORDS_VERTEX > 1
	Parameters.TexCoords[ 1 ] = float2( UV1.x, UV1.y );
#endif
#if NUM_MATERIAL_TEXCOORDS_VERTEX > 2
	for( int i = 2; i < NUM_TEX_COORD_INTERPOLATORS; i++ )
	{
		Parameters.TexCoords[ i ] = float2( UV0.x, UV0.y );
	}
#endif

	Parameters.PrimitiveId = 0;

	SetupCommonData( Parameters.PrimitiveId );

#ifdef UE5
	Parameters.PrevFrameLocalToWorld = MakeLWCMatrix( float3( 0, 0, 0 ), Primitive.LocalToWorld );
#else
	Parameters.PrevFrameLocalToWorld = Primitive.LocalToWorld;
#endif
	
	float3 Offset = float3( 0, 0, 0 );
	Offset = GetMaterialWorldPositionOffset( Parameters );
	#ifdef VS_USES_UNREAL_SPACE
		//Convert from unreal units to unity
		Offset /= float3( 100, 100, 100 );
		Offset = Offset.xzy;
	#endif
	return Offset;
}

void SurfaceReplacement( Input In, out SurfaceOutputStandard o )
{
	InitializeExpressions();

	float3 Z3 = float3( 0, 0, 0 );
	float4 Z4 = float4( 0, 0, 0, 0 );

	float3 UnrealWorldPos = float3( In.worldPos.x, In.worldPos.y, In.worldPos.z );

	float3 UnrealNormal = In.normal2;	

	FMaterialPixelParameters Parameters = (FMaterialPixelParameters)0;
#if NUM_TEX_COORD_INTERPOLATORS > 0			
	Parameters.TexCoords[ 0 ] = float2( In.uv_MainTex.x, 1.0 - In.uv_MainTex.y );
#endif
#if NUM_TEX_COORD_INTERPOLATORS > 1
	Parameters.TexCoords[ 1 ] = float2( In.uv2_Material_Texture2D_0.x, 1.0 - In.uv2_Material_Texture2D_0.y );
#endif
#if NUM_TEX_COORD_INTERPOLATORS > 2
	for( int i = 2; i < NUM_TEX_COORD_INTERPOLATORS; i++ )
	{
		Parameters.TexCoords[ i ] = float2( In.uv_MainTex.x, 1.0 - In.uv_MainTex.y );
	}
#endif
	Parameters.PostProcessUV = In.uv_MainTex;
	Parameters.VertexColor = In.color;
	Parameters.WorldNormal = UnrealNormal;
	Parameters.ReflectionVector = half3( 0, 0, 1 );
	//Parameters.CameraVector = normalize( _WorldSpaceCameraPos.xyz - UnrealWorldPos.xyz );
	//Parameters.CameraVector = mul( ( float3x3 )unity_CameraToWorld, float3( 0, 0, 1 ) ) * -1;	
	float3 CameraDirection = (-1 * mul((float3x3)UNITY_MATRIX_M, transpose(mul(UNITY_MATRIX_I_M, UNITY_MATRIX_I_V)) [2].xyz));//From ShaderGraph
	Parameters.CameraVector = CameraDirection;
	Parameters.LightVector = half3( 0, 0, 0 );
	//float4 screenpos = In.screenPos;
	//screenpos /= screenpos.w;
	Parameters.SvPosition = In.screenPos;
	Parameters.ScreenPosition = Parameters.SvPosition;

	Parameters.UnMirrored = 1;

	Parameters.TwoSidedSign = 1;


	float3 InWorldNormal = UnrealNormal;	
	float4 tangentWorld = In.tangent;
	tangentWorld.xyz = normalize( tangentWorld.xyz );
	//float3x3 tangentToWorld = CreateTangentToWorldPerVertex( InWorldNormal, tangentWorld.xyz, tangentWorld.w );
	Parameters.TangentToWorld = float3x3( normalize( cross( InWorldNormal, tangentWorld.xyz ) * tangentWorld.w ), tangentWorld.xyz, InWorldNormal );

	//WorldAlignedTexturing in UE relies on the fact that coords there are 100x larger, prepare values for that
	//but watch out for any computation that might get skewed as a side effect
	UnrealWorldPos = ToUnrealPos( UnrealWorldPos );
	
	Parameters.AbsoluteWorldPosition = UnrealWorldPos;
	Parameters.WorldPosition_CamRelative = UnrealWorldPos;
	Parameters.WorldPosition_NoOffsets = UnrealWorldPos;

	Parameters.WorldPosition_NoOffsets_CamRelative = Parameters.WorldPosition_CamRelative;
	Parameters.LightingPositionOffset = float3( 0, 0, 0 );

	Parameters.AOMaterialMask = 0;

	Parameters.Particle.RelativeTime = 0;
	Parameters.Particle.MotionBlurFade;
	Parameters.Particle.Random = 0;
	Parameters.Particle.Velocity = half4( 1, 1, 1, 1 );
	Parameters.Particle.Color = half4( 1, 1, 1, 1 );
	Parameters.Particle.TranslatedWorldPositionAndSize = float4( UnrealWorldPos, 0 );
	Parameters.Particle.MacroUV = half4( 0, 0, 1, 1 );
	Parameters.Particle.DynamicParameter = half4( 0, 0, 0, 0 );
	Parameters.Particle.LocalToWorld = float4x4( Z4, Z4, Z4, Z4 );
	Parameters.Particle.Size = float2( 1, 1 );
	Parameters.Particle.SubUVCoords[ 0 ] = Parameters.Particle.SubUVCoords[ 1 ] = float2( 0, 0 );
	Parameters.Particle.SubUVLerp = 0.0;
	Parameters.TexCoordScalesParams = float2( 0, 0 );
	Parameters.PrimitiveId = 0;
	Parameters.VirtualTextureFeedback = 0;

	FPixelMaterialInputs PixelMaterialInputs = (FPixelMaterialInputs)0;
	PixelMaterialInputs.Normal = float3( 0, 0, 1 );
	PixelMaterialInputs.ShadingModel = 0;
	//PixelMaterialInputs.FrontMaterial = GetStrataUnlitBSDF( float3( 0, 0, 0 ), float3( 0, 0, 0 ) );

	SetupCommonData( Parameters.PrimitiveId );
	//CustomizedUVs
	#if NUM_TEX_COORD_INTERPOLATORS > 0 && HAS_CUSTOMIZED_UVS
		float2 OutTexCoords[ NUM_TEX_COORD_INTERPOLATORS ];
		//Prevent uninitialized reads
		for( int i = 0; i < NUM_TEX_COORD_INTERPOLATORS; i++ )
		{
			OutTexCoords[ i ] = float2( 0, 0 );
		}
		GetMaterialCustomizedUVs( Parameters, OutTexCoords );
		for( int i = 0; i < NUM_TEX_COORD_INTERPOLATORS; i++ )
		{
			Parameters.TexCoords[ i ] = OutTexCoords[ i ];
		}
	#endif
	//<-
	CalcPixelMaterialInputs( Parameters, PixelMaterialInputs );

	#define HAS_WORLDSPACE_NORMAL 1
	#if HAS_WORLDSPACE_NORMAL
		PixelMaterialInputs.Normal = mul( PixelMaterialInputs.Normal, (MaterialFloat3x3)( transpose( Parameters.TangentToWorld ) ) );
	#endif

	o.Albedo = PixelMaterialInputs.BaseColor.rgb;
	o.Alpha = PixelMaterialInputs.Opacity;
	//if( PixelMaterialInputs.OpacityMask < 0.333 ) discard;

	o.Metallic = PixelMaterialInputs.Metallic;
	o.Smoothness = 1.0 - PixelMaterialInputs.Roughness;
	o.Normal = normalize( PixelMaterialInputs.Normal );
	o.Emission = PixelMaterialInputs.EmissiveColor.rgb;
	o.Occlusion = PixelMaterialInputs.AmbientOcclusion;

	//BLEND_ADDITIVE o.Alpha = ( o.Emission.r + o.Emission.g + o.Emission.b ) / 3;
}
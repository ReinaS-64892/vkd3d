" Vim syntax file
" Language:     vkd3d shader tests
" Last Change:  2026-12-07
" Maintainer:   Henri Verbeet <hverbeet@locutus.nl>
" URL:          https://codeberg.org/vkd3d/vkd3d/raw/branch/main/syntax/vim/shader_test.vim

if exists("b:current_syntax")
  finish
endif

let s:cpo_save = &cpo
set cpo&vim

syn match   shaderTestComment               /%.*/ contains=@spell

syn match   shaderTestByteCode              contained /\<[0-9a-f]\{8\}\>/

syn match   shaderTestFloat                 contained /\<[0-9]\+\.\?[0-9]*\(e[+-]\?[0-9]\+\)\?\>/
syn match   shaderTestFloat                 contained /\.[0-9]\+\(e[+-]\?[0-9]\+\)\?\>/
syn match   shaderTestFloat                 contained /\<\(nan\|inf\)\>/

syn match   shaderTestNumber                contained /\<[0-9]\+\>/
syn match   shaderTestNumber                contained /\<0x[0-9a-f]\+\>/

syn match   shaderTestShaderModel           contained /\<[0-9]\.[0-9]\>/

syn match   shaderTestSwizzle               contained /\<[rgba01]\{4\}\>/

syn match   shaderTestTagValue              contained /\<[0-9]\+\(\.[0-9]\+\)\{0,2\}\>/

syn match   shaderTestClipPlaneDisable      contained /\<disable\>/

syn match   shaderTestComparisonFunction    contained /\<always\>/
syn match   shaderTestComparisonFunction    contained /\<never\>/
syn match   shaderTestComparisonFunction    contained /\<less\>/
syn match   shaderTestComparisonFunction    contained /\<equal\>/
syn match   shaderTestComparisonFunction    contained /\<greater\>/
syn match   shaderTestComparisonFunction    contained /\<less equal\>/
syn match   shaderTestComparisonFunction    contained /\<not equal\>/
syn match   shaderTestComparisonFunction    contained /\<greater equal\>/

syn match   shaderTestConditional           contained /\<bug\>/     nextgroup=shaderTestCondition
syn match   shaderTestConditional           contained /\<fail\>/    nextgroup=shaderTestCondition
syn match   shaderTestConditional           contained /\<if\>/      nextgroup=shaderTestCondition
syn match   shaderTestConditional           contained /\<todo\>/    nextgroup=shaderTestCondition
syn match   shaderTestConditional           contained /\<winbug\>/  nextgroup=shaderTestCondition

syn match   shaderTestDenormMode            contained /\<any\>/
syn match   shaderTestDenormMode            contained /\<ftz\>/
syn match   shaderTestDenormMode            contained /\<preserve\>/

syn match   shaderTestDescriptorObject      contained /\<srv [0-9]\+\>/
syn match   shaderTestDescriptorObject      contained /\<uav [0-9]\+\>/

syn match   shaderTestDescriptorSpace       contained /\<space [0-9]\+\>/

syn match   shaderTestFogMode               contained /\<disable\>/
syn match   shaderTestFogMode               contained /\<none\>/
syn match   shaderTestFogMode               contained /\<linear\>/
syn match   shaderTestFogMode               contained /\<exp\>/
syn match   shaderTestFogMode               contained /\<exp2\>/

syn match   shaderTestFogOrthoMode          contained /\<ortho\>/
syn match   shaderTestFogOrthoMode          contained /\<non-ortho\>/

syn match   shaderTestFormat                contained /\<unknown\>/
syn match   shaderTestFormat                contained /\<r32g32b32a32-float\>/
syn match   shaderTestFormat                contained /\<r32g32b32a32-uint\>/
syn match   shaderTestFormat                contained /\<r32g32b32a32-sint\>/
syn match   shaderTestFormat                contained /\<r32g32b32-float\>/
syn match   shaderTestFormat                contained /\<r32g32-float\>/
syn match   shaderTestFormat                contained /\<r32g32-uint\>/
syn match   shaderTestFormat                contained /\<r32g32-sint\>/
syn match   shaderTestFormat                contained /\<d32-float-s8x24-uint\>/
syn match   shaderTestFormat                contained /\<x32-typeless-g8x24-uint\>/
syn match   shaderTestFormat                contained /\<r8g8b8a8-unorm\>/
syn match   shaderTestFormat                contained /\<r8g8b8a8-uint\>/
syn match   shaderTestFormat                contained /\<r32-typeless\>/
syn match   shaderTestFormat                contained /\<r32-float\>/
syn match   shaderTestFormat                contained /\<r32-float-shadow\>/
syn match   shaderTestFormat                contained /\<r32-uint\>/
syn match   shaderTestFormat                contained /\<r32-sint\>/
syn match   shaderTestFormat                contained /\<r8-uint\>/
syn match   shaderTestFormat                contained /\<b8g8r8a8-unorm\>/

syn match   shaderTestFormatCap             contained /\<uav-load\>/

syn match   shaderTestObjectIdentifier      contained /\<cbv-\([0-9]\+\|bool\|[fi]32\)\>/
syn match   shaderTestObjectIdentifier      contained /\<dsv\>/
syn match   shaderTestObjectIdentifier      contained /\<rtv-[0-9]\+\>/
syn match   shaderTestObjectIdentifier      contained /\<srv-[0-9]\+\>/
syn match   shaderTestObjectIdentifier      contained /\<uav-[0-9]\+\>/
syn match   shaderTestObjectIdentifier      contained /\<vb-[0-9]\+\>/

syn match   shaderTestPointSprite           contained /\<off\>/
syn match   shaderTestPointSprite           contained /\<on\>/

syn match   shaderTestPrimitiveType         contained /\<point list\>/
syn match   shaderTestPrimitiveType         contained /\<triangle list\>/
syn match   shaderTestPrimitiveType         contained /\<triangle strip\>/
syn match   shaderTestPrimitiveType         contained /\<[1-4] control point patch list\>/

syn match   shaderTestProjectedEnable       contained /\<disable\>/
syn match   shaderTestProjectedEnable       contained /\<enable\>/

syn match   shaderTestRequireOptions        contained /\<backcompat\>/
syn match   shaderTestRequireOptions        contained /\<column-major\>/
syn match   shaderTestRequireOptions        contained /\<ieee-strictness\>/
syn match   shaderTestRequireOptions        contained /\<none\>/
syn match   shaderTestRequireOptions        contained /\<row-major\>/
syn match   shaderTestRequireOptions        contained /\<unbounded-descriptor-arrays\>/

syn match   shaderTestResourceDimension     contained /\<2d\>/
syn match   shaderTestResourceDimension     contained /\<2darray\>/
syn match   shaderTestResourceDimension     contained /\<2dms\>/
syn match   shaderTestResourceDimension     contained /\<3d\>/
syn match   shaderTestResourceDimension     contained /\<buffer\>/
syn match   shaderTestResourceDimension     contained /\<counter_buffer\>/
syn match   shaderTestResourceDimension     contained /\<cube\>/
syn match   shaderTestResourceDimension     contained /\<raw_buffer\>/

syn match   shaderTestSamplerAddressMode    contained /\<border\>/
syn match   shaderTestSamplerAddressMode    contained /\<clamp\>/
syn match   shaderTestSamplerAddressMode    contained /\<mirror_once\>/
syn match   shaderTestSamplerAddressMode    contained /\<mirror\>/
syn match   shaderTestSamplerAddressMode    contained /\<wrap\>/

syn match   shaderTestSamplerFilter         contained /\<maximum\>/
syn match   shaderTestSamplerFilter         contained /\<minimum\>/
syn match   shaderTestSamplerFilter         contained /\<linear\>/
syn match   shaderTestSamplerFilter         contained /\<point\>/

syn match   shaderTestShaderCap             contained /\<barycentrics\>/
syn match   shaderTestShaderCap             contained /\<clip-planes\>/
syn match   shaderTestShaderCap             contained /\<cull-distance\>/
syn match   shaderTestShaderCap             contained /\<depth-bounds\>/
syn match   shaderTestShaderCap             contained /\<derivatives-in-mesh-shaders\>/
syn match   shaderTestShaderCap             contained /\<descriptor-indexing\>/
syn match   shaderTestShaderCap             contained /\<descriptors\>/
syn match   shaderTestShaderCap             contained /\<filter-minmax\>/
syn match   shaderTestShaderCap             contained /\<float64\>/
syn match   shaderTestShaderCap             contained /\<fog\>/
syn match   shaderTestShaderCap             contained /\<geometry-shader\>/
syn match   shaderTestShaderCap             contained /\<int64\>/
syn match   shaderTestShaderCap             contained /\<mesh-shader\>/
syn match   shaderTestShaderCap             contained /\<min-lod-clamp\>/
syn match   shaderTestShaderCap             contained /\<native-16-bit\>/
syn match   shaderTestShaderCap             contained /\<no-refactoring\>/
syn match   shaderTestShaderCap             contained /\<point-size\>/
syn match   shaderTestShaderCap             contained /\<rov\>/
syn match   shaderTestShaderCap             contained /\<rt-vp-array-index\>/
syn match   shaderTestShaderCap             contained /\<stencil-export\>/
syn match   shaderTestShaderCap             contained /\<tessellation-shader\>/
syn match   shaderTestShaderCap             contained /\<texture-swizzle\>/
syn match   shaderTestShaderCap             contained /\<wave-ops\>/

syn match   shaderTestShadeMode             contained /\<flat\>/
syn match   shaderTestShadeMode             contained /\<linear\>/

syn match   shaderTestShaderModelCondition  contained /\<sm\>/

syn match   shaderTestStencilOp             contained /\<keep\>/
syn match   shaderTestStencilOp             contained /\<zero\>/
syn match   shaderTestStencilOp             contained /\<replace\>/
syn match   shaderTestStencilOp             contained /\<increment-clamp\>/
syn match   shaderTestStencilOp             contained /\<decrement-clamp\>/
syn match   shaderTestStencilOp             contained /\<invert\>/
syn match   shaderTestStencilOp             contained /\<increment-wrap\>/
syn match   shaderTestStencilOp             contained /\<decrement-wrap\>/

syn match   shaderTestTag                   contained /\<amd\>/
syn match   shaderTestTag                   contained /\<d3d11\>/
syn match   shaderTestTag                   contained /\<d3d12\>/
syn match   shaderTestTag                   contained /\<d3d9\>/
syn match   shaderTestTag                   contained /\<d3dbc\>/
syn match   shaderTestTag                   contained /\<glsl\>/
syn match   shaderTestTag                   contained /\<intel\>/
syn match   shaderTestTag                   contained /\<llvm\>/
syn match   shaderTestTag                   contained /\<llvmpipe\>/
syn match   shaderTestTag                   contained /\<mesa\>/
syn match   shaderTestTag                   contained /\<metal-paravirtual\>/
syn match   shaderTestTag                   contained /\<msl\>/
syn match   shaderTestTag                   contained /\<mvk\>/
syn match   shaderTestTag                   contained /\<nvidia\>/
syn match   shaderTestTag                   contained /\<opengl\>/
syn match   shaderTestTag                   contained /\<radeonsi\>/
syn match   shaderTestTag                   contained /\<radv\>/
syn match   shaderTestTag                   contained /\<spirv\>/
syn match   shaderTestTag                   contained /\<tpf\>/
syn match   shaderTestTag                   contained /\<vulkan\>/
syn match   shaderTestTag                   contained /\<warp\>/
syn match   shaderTestTag                   contained /\<windows\>/

syn region  shaderTestCoordinate            contained start=/(/ end=/)/ contains=shaderTestNumber

syn region  shaderTestCondition             contained start=/(/ end=/)/ contains=shaderTestCondition,shaderTestShaderModelCondition,shaderTestTag,shaderTestTagValue

syn region  shaderTestDescriptorRange       contained matchgroup=shaderTestDescriptorRegister start=/[tu]\[/rs=e-1 end=/\]/re=s+1 contains=shaderTestNumber

syn region  shaderTestLiteral               contained matchgroup=shaderTestDataType start=/\<f\(8\|16\|32\|64\)(/rs=e-1 end=/)/re=s+1 contains=shaderTestFloat
syn region  shaderTestLiteral               contained matchgroup=shaderTestDataType start=/\<[ui]\(8\|16\|32\|64\)(/rs=e-1 end=/)/re=s+1 contains=shaderTestNumber

syn region  shaderTestResourceSize          contained start=/(/ end=/)/ contains=shaderTestResourceDimension,shaderTestNumber

syn region  shaderTestResourceStatement     contained matchgroup=shaderTestStatement start=/\<format\>/ end=/$/ contains=shaderTestComment,shaderTestFormat
syn region  shaderTestResourceStatement     contained matchgroup=shaderTestStatement start=/\<levels\>/ end=/$/ contains=shaderTestComment,shaderTestNumber
syn region  shaderTestResourceStatement     contained matchgroup=shaderTestStatement start=/\<min-lod-clamp\>/ end=/$/ contains=shaderTestComment,shaderTestFloat
syn region  shaderTestResourceStatement     contained matchgroup=shaderTestStatement start=/\<size\>/ end=/$/ contains=shaderTestComment,shaderTestResourceSize
syn region  shaderTestResourceStatement     contained matchgroup=shaderTestStatement start=/\<stride\>/ end=/$/ contains=shaderTestComment,shaderTestNumber
syn region  shaderTestResourceStatement     contained matchgroup=shaderTestStatement start=/\<swizzle\>/ end=/$/ contains=shaderTestComment,shaderTestSwizzle

syn region  shaderTestShaderModelList       contained start=/(/ end=/)/ contains=shaderTestShaderModel

syn region  shaderTestStencil               contained start=/(/ end=/)/ contains=shaderTestComparisonFunction,shaderTestStencilOp

syn region  shaderTestDescriptors           matchgroup=shaderTestSection start="^\[descriptors.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestDescriptorRange,shaderTestDescriptorSpace,shaderTestDescriptorObject

syn region  shaderTestDsv                   matchgroup=shaderTestSection start="^\[dsv.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestResourceStatement,shaderTestFloat,shaderTestNumber
syn region  shaderTestRtv                   matchgroup=shaderTestSection start="^\[rtv-[0-9]\+\>.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestResourceStatement,shaderTestFloat,shaderTestNumber
syn region  shaderTestSrv                   matchgroup=shaderTestSection start="^\[srv-[0-9]\+\>.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestResourceStatement,shaderTestFloat,shaderTestNumber
syn region  shaderTestUav                   matchgroup=shaderTestSection start="^\[uav-[0-9]\+\>.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestResourceStatement,shaderTestFloat,shaderTestNumber
syn region  shaderTestVb                    matchgroup=shaderTestSection start="^\[vb-[0-9]\+\>.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestResourceStatement,shaderTestFloat,shaderTestNumber

syn region  shaderTestHeader                matchgroup=shaderTestSection start="^\[header.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestHeaderStatement
syn region  shaderTestHeaderStatement       contained matchgroup=shaderTestStatement start=/\<test-shader-models\>/ end=/$/ contains=shaderTestComment,shaderTestShaderModelList

syn region  shaderTestInputLayout           matchgroup=shaderTestSection start="^\[input-layout.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestNumber,shaderTestFormat

syn region  shaderTestRequire               matchgroup=shaderTestSection start="^\[require.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestRequireStatement,shaderTestShaderCap,shaderTestTag,shaderTestTagValue
syn region  shaderTestRequireStatement      contained matchgroup=shaderTestStatement start=/\<format\>/ end=/$/ contains=shaderTestComment,shaderTestFormat,shaderTestFormatCap
syn region  shaderTestRequireStatement      contained matchgroup=shaderTestStatement start=/\<options:/ end=/$/ contains=shaderTestComment,shaderTestRequireOptions
syn region  shaderTestRequireStatement      contained matchgroup=shaderTestStatement start=/\<shader model\>/ end=/$/ contains=shaderTestComment,shaderTestShaderModel

syn region  shaderTestSampler               matchgroup=shaderTestSection start="^\[sampler-[0-9]\+\>.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestSamplerStatement
syn region  shaderTestSamplerStatement      contained matchgroup=shaderTestStatement start=/\<address\>/ end=/$/ contains=shaderTestComment,shaderTestSamplerAddressMode
syn region  shaderTestSamplerStatement      contained matchgroup=shaderTestStatement start=/\<comparison\>/ end=/$/ contains=shaderTestComment,shaderTestComparisonFunction
syn region  shaderTestSamplerStatement      contained matchgroup=shaderTestStatement start=/\<filter\>/ end=/$/ contains=shaderTestComment,shaderTestSamplerFilter

syn include @HLSL syntax/hlsl.vim
syn region  shaderTestShader                matchgroup=shaderTestSection start="^\[\(amplification-shader\|compute-shader\|domain-shader\|geometry-shader\|hull-shader\|mesh-shader\|pixel-shader\|vertex-shader\|effect\|preproc\).*\]" end="^\["me=s-1 contains=shaderTestComment,@HLSL
syn region  shaderTestShader                matchgroup=shaderTestSection start="^\[\(amplification-shader\|compute-shader\|domain-shader\|geometry-shader\|hull-shader\|mesh-shader\|pixel-shader\|vertex-shader\|effect\).*\(d3dbc\|dxbc-tpf\|dxbc-dxil\)-hex.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestByteCode

syn region  shaderTestTest                  matchgroup=shaderTestSection start="^\[test.*\]" end="^\["me=s-1 contains=shaderTestComment,shaderTestConditional,shaderTestTestStatement
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<alpha test\>/ end=/$/ contains=shaderTestComment,shaderTestComparisonFunction,shaderTestFloat
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<bump\>/ end=/$/ contains=shaderTestComment,shaderTestNumber,shaderTestLiteral,shaderTestFloat
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<clear\>/ end=/$/ contains=shaderTestComment,shaderTestObjectIdentifier,shaderTestLiteral
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<clip-plane\>/ end=/$/ contains=shaderTestComment,shaderTestNumber,shaderTestFloat,shaderTestClipPlaneDisable
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<copy\>/ end=/$/ contains=shaderTestComment,shaderTestObjectIdentifier
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<denorm\>/ end=/$/ contains=shaderTestComment,shaderTestDenormMode
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<depth\>/ end=/$/ contains=shaderTestComment,shaderTestComparisonFunction
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<depth-bounds\>/ end=/$/ contains=shaderTestComment,shaderTestFloat
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<dispatch\>/ end=/$/ contains=shaderTestComment,shaderTestNumber
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<dispatch-mesh\>/ end=/$/ contains=shaderTestComment,shaderTestNumber
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<draw\>/ end=/$/ contains=shaderTestComment,shaderTestPrimitiveType,shaderTestNumber
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<draw quad\>/ end=/$/ contains=shaderTestComment
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<fog\>/ end=/$/ contains=shaderTestComment,shaderTestFogMode,shaderTestFogOrthoMode,shaderTestFloat
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<fog-colour\>/ end=/$/ contains=shaderTestComment,shaderTestFloat
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<point-size\>/ end=/$/ contains=shaderTestComment,shaderTestFloat
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<point-sprite\>/ end=/$/ contains=shaderTestComment,shaderTestPointSprite
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<probe\>/ end=/$/ contains=shaderTestComment,shaderTestObjectIdentifier,shaderTestCoordinate,shaderTestLiteral,shaderTestNumber
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<projected\>/ end=/$/ contains=shaderTestComment,shaderTestNumber,shaderTestProjectedEnable
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<sample mask\>/ end=/$/ contains=shaderTestComment,shaderTestNumber
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<shade mode\>/ end=/$/ contains=shaderTestComment,shaderTestShadeMode
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<stencil\>/ end=/$/ contains=shaderTestComment,shaderTestStencil
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<stencil-ref\>/ end=/$/ contains=shaderTestComment,shaderTestLiteral
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<viewport\>/ end=/$/ contains=shaderTestComment,shaderTestNumber,shaderTestFloat
syn region  shaderTestTestStatement         contained matchgroup=shaderTestStatement start=/\<write\>/ end=/$/ contains=shaderTestComment,shaderTestObjectIdentifier,shaderTestCoordinate,shaderTestLiteral

hi def link shaderTestByteCode              Number
hi def link shaderTestClipPlaneDisable      Constant
hi def link shaderTestComment               Comment
hi def link shaderTestComparisonFunction    Constant
hi def link shaderTestConditional           Conditional
hi def link shaderTestDataType              Type
hi def link shaderTestDenormMode            Constant
hi def link shaderTestDescriptorObject      Constant
hi def link shaderTestDescriptorRegister    Constant
hi def link shaderTestDescriptorSpace       Constant
hi def link shaderTestFloat                 Float
hi def link shaderTestFogMode               Constant
hi def link shaderTestFogOrthoMode          Constant
hi def link shaderTestFormat                Type
hi def link shaderTestFormatCap             Constant
hi def link shaderTestNumber                Number
hi def link shaderTestObjectIdentifier      Constant
hi def link shaderTestPointSprite           Constant
hi def link shaderTestPrimitiveType         Constant
hi def link shaderTestProjectedEnable       Constant
hi def link shaderTestRequireOptions        Constant
hi def link shaderTestResourceDimension     Constant
hi def link shaderTestSamplerAddressMode    Constant
hi def link shaderTestSamplerFilter         Constant
hi def link shaderTestSection               Special
hi def link shaderTestShadeMode             Constant
hi def link shaderTestShaderCap             Statement
hi def link shaderTestShaderModel           Constant
hi def link shaderTestShaderModelCondition  PreProc
hi def link shaderTestStatement             Statement
hi def link shaderTestStencilOp             Constant
hi def link shaderTestSwizzle               Constant
hi def link shaderTestTag                   PreProc
hi def link shaderTestTagValue              Number

let b:current_syntax = "shader_test"
let &cpo = s:cpo_save
unlet s:cpo_save

-- =============================================================================
-- ROOT_PATH/code/external
-- =============================================================================

local EXTERNAL_PATH = path.join(ROOT_PATH, "code", "external", "build")

local WINDOWS = (os.target() == "windows")
local LINUX = (os.target() == "linux")

function MakePathPerConfig(p)

	return {
		DEBUG = path.join("Debug", p),
		RELEASE = path.join("Release", p)
	}

end

--------------------------------------------------------------------
-- GLM
--------------------------------------------------------------------

local lib_glm = {}
if WINDOWS then
	lib_glm.PATH = "glm"
	lib_glm.INC_PATH = MakePathPerConfig("include")
end
build:DeclareExternalLib("GLM", lib_glm, EXTERNAL_PATH)

--------------------------------------------------------------------
-- TINYXML2
--------------------------------------------------------------------

local lib_tiny_xml2 = {}
if WINDOWS then
	lib_tiny_xml2.PATH = "tinyxml2"
	lib_tiny_xml2.INC_PATH = MakePathPerConfig("include")
	lib_tiny_xml2.LIB_NAME = "tinyxml2.lib"
	lib_tiny_xml2.LIB_PATH = MakePathPerConfig("lib")
end
if LINUX then
	lib_tiny_xml2.LIB_NAME = "tinyxml2"
end
build:DeclareExternalLib("TINYXML2", lib_tiny_xml2, EXTERNAL_PATH)

--------------------------------------------------------------------
-- JSON
--------------------------------------------------------------------

local lib_json = {}
if WINDOWS then
	lib_json.PATH     = "json"
	lib_json.INC_PATH = MakePathPerConfig(path.join("include"))
end
if LINUX then
	lib_json.BASE_PATH = path.join("/","usr", "include")
	lib_json.INC_PATH = "nlohmann"
end
build:DeclareExternalLib("JSON", lib_json, EXTERNAL_PATH)

--------------------------------------------------------------------
-- GLFW
--------------------------------------------------------------------

local lib_glfw = {}
if WINDOWS then
	lib_glfw.PATH = "glfw"
	lib_glfw.INC_PATH = MakePathPerConfig("include")
	lib_glfw.LIB_PATH = MakePathPerConfig("lib")
	lib_glfw.LIB_NAME = "glfw3.lib"
end
if LINUX then
	lib_glfw.LIB_NAME = "glfw"
end
build:DeclareExternalLib("GLFW", lib_glfw, EXTERNAL_PATH)

--------------------------------------------------------------------
-- OPENGL
--------------------------------------------------------------------

--[[

local lib_opengl = {}
if WINDOWS then
	lib_opengl.PATH = "openGL"
	lib_opengl.INC_PATH = ""
	lib_opengl.LIB_NAME = "OpenGL32"
end
if LINUX then
	lib_opengl.LIB_NAME = "GL"
end
build:DeclareExternalLib("OPENGL", lib_opengl, EXTERNAL_PATH)

]]--

--------------------------------------------------------------------
-- FREEIMAGE
--------------------------------------------------------------------

local lib_freeimage = {}
if WINDOWS then
	lib_freeimage.PATH       = "FreeImage"
	lib_freeimage.DIST_PATH  = path.join("Dist", "x64")
	lib_freeimage.INC_PATH = FREEIMAGE_DIST_PATH
	lib_freeimage.LIB_PATH = FREEIMAGE_DIST_PATH
	lib_freeimage.LIB_NAME = "FreeImage.lib"
	lib_freeimage.TOCOPY  = path.join(lib_freeimage.LIB_PATH, "FreeImage.dll")
end
if LINUX then
	lib_freeimage.LIB_NAME = "freeimage"
end
build:DeclareExternalLib("FREEIMAGE", lib_freeimage, EXTERNAL_PATH)

--------------------------------------------------------------------
-- GLEW
--------------------------------------------------------------------

--[[

local lib_glew = {}
if WINDOWS then
	lib_glew.PATH     = "glew-2.2.0"
	lib_glew.INC_PATH = "include"
	lib_glew.LIB_PATH = path.join("lib", RELEASE, x64)
	lib_glew.LIB_NAME = "glew32.lib"
	lib_glew.TOCOPY  = path.join("bin", RELEASE, x64, "glew32.dll")  
end
if LINUX then
	lib_glew.LIB_NAME = "GLEW"
end
build:DeclareExternalLib("GLEW", lib_glew, EXTERNAL_PATH)

]]--

--------------------------------------------------------------------
-- LUA
--------------------------------------------------------------------

local lib_lua = {}
if WINDOWS then
	lib_lua.PATH     = "lua-5.4.2"
	lib_lua.INC_PATH = "include"
	lib_lua.LIB_PATH = ""
	lib_lua.LIB_NAME  = "lua54.lib"
end
if LINUX then
	lib_lua.BASE_PATH = path.join("/","usr", "include")
	lib_lua.INC_PATH = "lua5.4"
	lib_lua.LIB_NAME  = "lua5.4"
end
build:DeclareExternalLib("LUA", lib_lua, EXTERNAL_PATH)

--------------------------------------------------------------------
-- FREETYPE2
--------------------------------------------------------------------

local lib_freetype2 = {}
if WINDOWS then
	lib_freetype2.PATH = "freetype2"
	lib_freetype2.INC_PATH = MakePathPerConfig(path.join("include", "freetype2"))
	lib_freetype2.LIB_PATH = MakePathPerConfig("lib")
	lib_freetype2.LIB_NAME =
	{
		DEBUG = "freetyped.lib",
		RELEASE = "freetype.lib",
	}
end
if LINUX then
	lib_freetype2.BASE_PATH = path.join("/","usr", "include")
	lib_freetype2.INC_PATH = "freetype2"
	lib_freetype2.LIB_NAME = "freetype"
end
local freetype2 = build:DeclareExternalLib("FREETYPE2", lib_freetype2, EXTERNAL_PATH)
freetype2:DependOnLib("ZLIB")

--------------------------------------------------------------------
-- ASSIMP
--------------------------------------------------------------------

local lib_assimp = {}
if WINDOWS then
	lib_assimp.PATH     = "assimp"
	lib_assimp.INC_PATH = MakePathPerConfig("include")
	lib_assimp.LIB_PATH = MakePathPerConfig("lib")
	lib_assimp.LIB_NAME = {
		DEBUG = "assimp-vc143-mtd.lib",
		RELEASE = "assimp-vc143-mt.lib"
	}
	lib_assimp.TOCOPY   = {
		DEBUG = path.join("Debug", "bin", "assimp-vc143-mtd.dll"),
		RELEASE = path.join("Release", "bin", "assimp-vc143-mt.dll")
	}
end
if LINUX then
	lib_assimp.BASE_PATH = path.join("/","usr", "include")
	lib_assimp.INC_PATH = "assimp"
	lib_assimp.LIB_NAME = "assimp"
end
build:DeclareExternalLib("ASSIMP", lib_assimp, EXTERNAL_PATH)

--------------------------------------------------------------------
-- GLSLANG
--------------------------------------------------------------------

local lib_glslang = {}
if WINDOWS then

	VULKAN_PATH = os.getenv("VULKAN_SDK")

	lib_glslang.PATH = VULKAN_PATH
	lib_glslang.INC_PATH = "include"
	lib_glslang.LIB_PATH = "lib"
	lib_glslang.LIB_NAME = {
		DEBUG = {
			"glslangd.lib",
			"MachineIndependentd.lib",
			"GenericCodeGend.lib",
			"glslang-default-resource-limitsd.lib",
			--"HLSLd.lib",
			--"OGLCompilerd.lib",
			"OSDependentd.lib",
			"SPIRVd.lib",
			"SPIRV-Toolsd.lib",
			"SPIRV-Tools-diffd.lib",
			"SPIRV-Tools-linkd.lib",
			"SPIRV-Tools-lintd.lib",
			"SPIRV-Tools-optd.lib",
			"SPIRV-Tools-reduced.lib",
			"SPIRV-Tools-sharedd.lib",
			"SPVRemapperd.lib"
		},
		RELEASE = {
			"glslang.lib",
			"MachineIndependent.lib",
			"GenericCodeGen.lib",
			"glslang-default-resource-limits.lib",
		--	"HLSL.lib",
		--	"OGLCompiler.lib",
			"OSDependent.lib",
			"SPIRV.lib",
			"SPIRV-Tools.lib",
			"SPIRV-Tools-diff.lib",
			"SPIRV-Tools-link.lib",
			"SPIRV-Tools-lint.lib",
			"SPIRV-Tools-opt.lib",
			"SPIRV-Tools-reduce.lib",
			"SPIRV-Tools-shared.lib",
			"SPVRemapper.lib"
		}
	}
end
if LINUX then
	lib_glslang.BASE_PATH = path.join("/","usr", "include")
	lib_glslang.INC_PATH = "glslang"
	--lib_glslang.LIB_NAME = {"glslang", "MachineIndependent", "OSDependent", "HLSL", "OGLCompiler", "GenericCodeGen", "SPVRemapper", "pthread"}
    lib_glslang.LIB_NAME = {"glslang", "MachineIndependent", "OSDependent", "GenericCodeGen", "pthread"}
end
build:DeclareExternalLib("GLSLANG", lib_glslang, EXTERNAL_PATH)

--------------------------------------------------------------------
-- VULKAN
--------------------------------------------------------------------

local lib_vulkan = {}
if WINDOWS then
	VULKAN_PATH = os.getenv("VULKAN_SDK")

	lib_vulkan.INC_PATH = "Include"
	lib_vulkan.LIB_PATH = "Lib"
	lib_vulkan.BIN_PATH = "Bin"
	lib_vulkan.LIB_NAME = {"vulkan-1.lib"} --, "VkLayer_utils.lib"}
	lib_vulkan.TOCOPY  = {
		path.join(lib_vulkan.BIN_PATH, "VkLayer_api_dump.dll"),
		path.join(lib_vulkan.BIN_PATH, "VkLayer_khronos_validation.dll")
	} 
end
if LINUX then
	lib_vulkan.BASE_PATH = path.join("/","usr", "include")
	lib_vulkan.INC_PATH = "vulkan"
	lib_vulkan.LIB_NAME = "vulkan"
end
build:DeclareExternalLib("VULKAN", lib_vulkan, EXTERNAL_PATH)

--------------------------------------------------------------------
-- ZLIB
--------------------------------------------------------------------

local lib_zlib = {}
if WINDOWS then
	lib_zlib.PATH     = "zlib-1.3"
	lib_zlib.INC_PATH = MakePathPerConfig("include")
	lib_zlib.LIB_PATH = MakePathPerConfig("lib")
	lib_zlib.LIB_NAME = {
		DEBUG = "zlibstaticd.lib",
		RELEASE = "zlibstatic.lib"
	}
end
if LINUX then
	lib_zlib.BASE_PATH = path.join("/","usr", "include")
	lib_zlib.INC_PATH = "zlib"
	lib_zlib.LIB_NAME = "z"
end
build:DeclareExternalLib("ZLIB", lib_zlib, EXTERNAL_PATH)

--------------------------------------------------------------------
-- BOOST
--------------------------------------------------------------------

local lib_boost = {}
if WINDOWS then
	lib_boost.PATH     = "boost_1_88_0"
	lib_boost.INC_PATH = path.join("include", "boost-1_88")
	lib_boost.LIB_PATH = "lib"
end
if LINUX then
    lib_boost.LIB_NAME = {"boost_thread", "boost_chrono", "boost_atomic", "boost_filesystem", "boost_timer", "boost_program_options", "boost_log"}
end

build:DeclareExternalLib("BOOST", lib_boost, EXTERNAL_PATH)

--------------------------------------------------------------------
-- VISUAL STUDIO REDISTRIBUABLE
--------------------------------------------------------------------

local lib_msvc = {}
if WINDOWS then
	lib_msvc.PATH = "MSVC_Redist"  
	lib_msvc.BASELIB_PATH = "14.23.27820"
	
	local MSVC_LIB_PATH_X64_RELEASE = path.join(lib_msvc.BASELIB_PATH, "x64", "Microsoft.VC142.CRT") 
	local MSVC_LIB_PATH_X64_DEBUG = path.join(lib_msvc.BASELIB_PATH, "debug_nonredist", "x64", "Microsoft.VC142.DebugCRT") 

	local MSVC_DLL_DEBUG = {
		"concrt140d.dll",
		"msvcp140d.dll",
		"msvcp140_1d.dll",
		"msvcp140_2d.dll",
		"msvcp140d_codecvt_ids.dll",
		"vccorlib140d.dll",
		"vcruntime140d.dll",
		"vcruntime140_1d.dll" -- not for x32, but copy should be ignored
	}

	local MSVC_DLL_RELEASE = {
		"concrt140.dll",
		"msvcp140.dll",
		"msvcp140_1.dll",
		"msvcp140_2.dll",
		"msvcp140_codecvt_ids.dll",
		"vccorlib140.dll",
		"vcruntime140.dll",
		"vcruntime140_1.dll"
	}

	local function GenerateMSVCDLLs(base_path, dlls)

	  local result = {}
	  for k, v in ipairs(dlls) do
	    table.insert(result, path.join(base_path, v))
	  end
	  return result
	end

	lib_msvc.TOCOPY  = {
	   DEBUG = GenerateMSVCDLLs(MSVC_LIB_PATH_X64_DEBUG, MSVC_DLL_DEBUG),
	   RELEASE = GenerateMSVCDLLs(MSVC_LIB_PATH_X64_RELEASE, MSVC_DLL_RELEASE)
	}
	build:DeclareExternalLib("MSVC", lib_msvc, EXTERNAL_PATH)
end

--------------------------------------------------------------------
-- IRRKLANG
--------------------------------------------------------------------

local lib_irrklang = {}
if WINDOWS then
	lib_irrklang.PATH = "irrKlang-64bit-1.6.0"
	lib_irrklang.INC_PATH = "include"
	lib_irrklang.LIB_PATH = path.join("lib", "Winx64-visualStudio")
	lib_irrklang.LIB_NAME = "irrKlang.lib"
	lib_irrklang.TOCOPY  = path.join("bin", "winx64-visualStudio" , "irrKlang.dll")  
end
if LINUX then
	lib_irrklang.PATH = "irrKlang-64bit-1.6.0"
	lib_irrklang.INC_PATH = "include"
	lib_irrklang.LINKOPTIONS = path.join(EXTERNAL_PATH, "irrKlang-64bit-1.6.0", "bin", "linux-gcc-64", "libIrrKlang.so")
end

build:DeclareExternalLib("IRRKLANG", lib_irrklang, EXTERNAL_PATH)

--------------------------------------------------------------------
-- IMGUI
--------------------------------------------------------------------

--[[

local lib_imgui = {}
if WINDOWS then
	lib_imgui.PATH     = "imgui"
	lib_imgui.INC_PATH = MakePathPerConfig(path.join("include", "imgui"))
	lib_imgui.LIB_PATH = MakePathPerConfig("lib")
	lib_imgui.LIB_NAME = "ImGui.lib"
end

if LINUX then
	lib_imgui.PATH     = "imgui"
	lib_imgui.INC_PATH = MakePathPerConfig(path.join("include", "imgui"))
	lib_imgui.LIB_PATH = MakePathPerConfig("lib")
	lib_imgui.LIB_NAME = "ImGui"
end

build:DeclareExternalLib("IMGUI", lib_imgui, EXTERNAL_PATH)

]]--

--------------------------------------------------------------------
-- IMPLOT
--------------------------------------------------------------------

--[[

local lib_implot = {}
if WINDOWS then
	lib_implot.PATH     = "implot"
	lib_implot.INC_PATH = MakePathPerConfig(path.join("include", "implot"))
	lib_implot.LIB_PATH = MakePathPerConfig("lib")
	lib_implot.LIB_NAME = "ImPlot.lib"
end

if LINUX then
	lib_implot.PATH     = "implot"
	lib_implot.INC_PATH = MakePathPerConfig(path.join("include", "implot"))
	lib_implot.LIB_PATH = MakePathPerConfig("lib")
	lib_implot.LIB_NAME = "ImPlot"
end

build:DeclareExternalLib("IMPLOT", lib_implot, EXTERNAL_PATH)

]]--
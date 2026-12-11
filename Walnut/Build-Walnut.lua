project "Walnut"
   kind "StaticLib"
   language "C++"
   cppdialect "C++20"
   targetdir "bin/%{cfg.buildcfg}"
   staticruntime "off"

   files
   {
       "Source/**.h",
       "Source/**.cpp",

       "Platform/GUI/**.h",
       "Platform/GUI/**.cpp",
   }

   includedirs
   {
      "Source",
      "Platform/GUI",

      "../vendor/imgui",
      "../vendor/implot",
      "../vendor/imnodes",
      "../vendor/glfw/include",
      "../vendor/stb_image",

      "../../vendor/IconFontCppHeaders", --kill me
      "../../vendor/VulkanMemoryAllocator/include",

      "%{IncludeDir.VulkanSDK}",
      "%{IncludeDir.glm}",
      "%{IncludeDir.spdlog}",
   }

   libdirs
   {
       "%{LibraryDir.VulkanSDK}"
   }

   links
   {
       "ImGui",
       "GLFW",
       "ImPlot",
       "ImNodes",

       "%{Library.Vulkan}",
   }

   targetdir ("../../bin/" .. outputdir .. "/%{prj.name}")
   objdir ("../../bin-int/" .. outputdir .. "/%{prj.name}")

   filter "system:windows"
      systemversion "latest"
      defines { "WL_PLATFORM_WINDOWS" }

   filter "configurations:Debug"
      defines { "WL_DEBUG" }
      runtime "Debug"
      symbols "On"
      
      links
      {
          "glslang-default-resource-limitsd",
          "glslangd",
          "MachineIndependentd",
          "GenericCodeGend",
          "HLSLd",          
          "OGLCompilerd",   
          "OSDependentd",
          "SPIRVd",
          "glslang-default-resource-limitsd",
          "SPIRV-Tools-optd", 
          "SPIRV-Toolsd",
          "SPIRVd",
          "Version"
      }

   filter "configurations:Release"
      defines { "WL_RELEASE" }
      runtime "Release"
      optimize "On"
      symbols "On"
      
      links
      {
          "glslang-default-resource-limits",
          "glslang",
          "MachineIndependent",
          "GenericCodeGen",
          "HLSL",          -- Auch hier hinzufügen
          "OGLCompiler",   -- Auch hier hinzufügen
          "OSDependent",
          "SPIRV-Tools-opt",
          "SPIRV-Tools",
          "SPIRV",
          "Version"
      }

   filter "configurations:Dist"
      defines { "WL_DIST" }
      runtime "Release"
      optimize "On"
      symbols "Off"
      
      links
      {
          "glslang-default-resource-limits",
          "glslang",
          "MachineIndependent",
          "GenericCodeGen",
          "HLSL",
          "OGLCompiler",
          "OSDependent",
          "SPIRV-Tools-opt",
          "SPIRV-Tools",
          "SPIRV",
          "Version"
      }


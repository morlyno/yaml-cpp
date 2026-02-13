project "yaml-cpp"
    kind "StaticLib"
	language "c++"
	cppdialect "c++17"
	warnings "Off"

	targetdir ("%{wks.location}/bin/" .. outputdir .. "/%{prj.name}")
	objdir ("%{wks.location}/bin-int/" .. outputdir .. "/%{prj.name}")

    files {
        "src/**.h",
        "src/**.cpp",

        "include/**.h"
    }

	includedirs {
		"include"
	}
    
    defines {
        "YAML_CPP_STATIC_DEFINE"
    }

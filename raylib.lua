project "Raylib"
    kind "StaticLib"
    language "C"
    staticruntime "off"

    targetdir (output_bin)
    objdir (output_int)

    files {
        "src/**.h",
        "src/rcore.c",
        "src/rglfw.c",
        "src/rtext.c",
        "src/raudio.c",
        "src/rmodels.c",
        "src/rshapes.c",
        "src/rtextures.c",
    }

    includedirs {
        "src",
        "src/external/glfw/include"
    }

    defines {
        "PLATFORM_DESKTOP"
    }

    filter "system:windows"
        systemversion "latest"
        defines {
            "_CRT_SECURE_NO_WARNINGS"
        }
        links {
            "opengl32",
            "winmm",
            "gdi32",
            "kernel32",
            "shell32"
        }

    -- TODO: Add linux support later 

    filter "configurations:Debug"
        runtime "Debug"
        symbols "on"

    filter "configurations:Release"
        runtime "Release"
        optimize "on"
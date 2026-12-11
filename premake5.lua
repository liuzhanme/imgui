project "imgui"
    kind "StaticLib"          -- 编译成静态库，最后并进引擎
    language "C++" 
    staticruntime "on"             

    targetdir ("bin/" .. outputdir .. "/%{prj.name}")
    objdir    ("bin-int/" .. outputdir .. "/%{prj.name}")

    files
        {

            "imconfig.h",
            "imgui.h",
            "imgui.cpp",
            "imgui_draw.cpp",
            "imgui_internal.h",
            "imgui_widgets.cpp",
            "imstb_rectpack.h",
            "imstb_textedit.h",
            "imstb_truetype.h",
            "imgui_tables.cpp",
            "imgui_demo.cpp",
            "backends/imgui_impl_opengl3.cpp",
            "backends/imgui_impl_glfw.cpp"
        }

    includedirs { ".", "../GLFW/include" }

    buildoptions
    {
        "/utf-8"
    }

    filter "system:windows"
        systemversion "latest"

    filter "configurations:Debug"
        runtime "Debug"
        symbols "on"
        staticruntime "off"

    filter "configurations:Release"
        runtime "Release"
        optimize "on"
        staticruntime "off"

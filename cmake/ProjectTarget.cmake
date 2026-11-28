# ============================================================================
# Project Target Setup
# ============================================================================

function(project_setup_target target)
    if(NOT TARGET ${target})
        message(FATAL_ERROR
            "project_setup_target: target '${target}' does not exist."
        )
    endif()

    target_link_libraries(${target}
        PRIVATE
            Project::Warnings
            Project::Options
    )

    project_enable_clang_tidy(${target})
endfunction()

# 设置目标在 IDE 中的文件夹分组
function(project_set_ide_folder target)
    if(NOT TARGET "${target}")
        message(FATAL_ERROR "project_set_ide_folder: target '${target}' does not exist.")
    endif()

    cmake_parse_arguments(PARSE_ARGV 1 IDE "" "FOLDER" "")
    if(IDE_UNPARSED_ARGUMENTS OR IDE_KEYWORDS_MISSING_VALUES)
        message(FATAL_ERROR "project_set_ide_folder: expected '${target} [FOLDER <folder>]'.")
    endif()

    if(DEFINED IDE_FOLDER)
        set_target_properties("${target}" PROPERTIES FOLDER "${IDE_FOLDER}")
    endif()
endfunction()

# 设置可执行目标在 VS 调试时的工作目录（默认为输出目录）
function(project_set_debug_working_dir target)
    if(NOT TARGET "${target}")
        message(FATAL_ERROR "project_set_debug_working_dir: target '${target}' does not exist.")
    endif()

    get_target_property(target_type "${target}" TYPE)
    if(target_type STREQUAL "EXECUTABLE")
        set_target_properties("${target}" PROPERTIES
            VS_DEBUGGER_WORKING_DIRECTORY "$<TARGET_FILE_DIR:${target}>"
        )
    endif()
endfunction()

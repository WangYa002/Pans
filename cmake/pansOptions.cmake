add_library(pans_options INTERFACE)

target_compile_options(pans_options INTERFACE
    #GCC/CLang 通用选项
    $<$<OR:$<CXX_COMPILER_ID:GNU>,$<CXX_COMPILER_ID:Clang>>:
        -Wall
        -Wextra #额外警告。比 -Wall 更严格
        -Wpedantic #启用所有的ISO C 和 C++ 标准要求的警告
        -fno-strict-aliasing #关闭严格别名规则
        >
    )

target_compile_options(pans_options INTERFACE
    $<$<AND:$<PLATFORM_ID:Linux>,$<OR:$<CXX_COMPILER_ID:GNU>,$<CXX_COMPILER_ID:Clang>>>:
        -fPIC  #编译位置无关代码
        >
    )

target_link_options(pans_options INTERFACE
    $<$<AND:$<PLATFORM_ID:Linux>,$<OR:$<CXX_COMPILER_ID:GNU>,$<CXX_COMPILER_ID:Clang>>>:
        -rdynamic #栈回溯时，显示所有符号
    >)  

target_compile_definitions(pans_options INTERFACE 
    $<$<CONFIG:Debug>:PANS_DEBUG
    >)

target_compile_options(pans_options INTERFACE
    $<$<CONFIG:Debug>:-O0>
    $<$<CONFIG:Debug>:-g3>
    $<$<CONFIG:Debug>:-ggdb>
)

# ============= Release/RelWithDebInfo 共用选项 =====
target_compile_options(pans_options INTERFACE
    $<$<CONFIG:Release>:-DNDEBUG>
    $<$<CONFIG:Release>:-O2>
    $<$<CONFIG:Release>:-fno -omit -frame -pointer>
    
    $<$<CONFIG:RelWithDebInfo>:-DNDEBUG>
    $<$<CONFIG:RelWithDebInfo>:-O2>
    $<$<CONFIG:RelWithDebInfo>:-g>
    $<$<CONFIG:RelWithDebInfo>:-fno -omit -frame -pointer>
    )

option(ENABLE_COVERAGE "Enable code coverage instrumentation" OFF)
if(ENABLE_COVERAGE)
    target_compile_options(pans_options INTERFACE
        $<$<CONFIG:Debug>:-coverage>)
    target_link_options(pans_options INTERFACE
        $<$<CONFIG:Debug>:-coverage>)
endif()



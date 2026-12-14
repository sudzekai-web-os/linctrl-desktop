# Imported content
if (EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(importedcontent)
endif()

qt_add_executable(applinctrl_desktop
    main.cpp
)

if(WIN32)
    set(APP_VERSION_SUFFIX "-win")
    set(APP_ICON "${CMAKE_CURRENT_SOURCE_DIR}/resources/icons/favicon.ico")
    configure_file(resources/application.rc.in application.rc @ONLY)
    target_sources(applinctrl_desktop PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/application.rc")
endif()

target_compile_definitions(applinctrl_desktop PRIVATE APP_VERSION="${PROJECT_VERSION}${APP_VERSION_SUFFIX}")

qt_add_qml_module(applinctrl_desktop
    URI linctrl_desktop
    OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/linctrl_desktop

    QML_FILES
        Main.qml
)

add_subdirectory(cpp)
add_subdirectory(qml)
add_subdirectory(resources)

target_compile_definitions(applinctrl_desktop PRIVATE
    $<$<CONFIG:Debug>:QT_QML_DEBUG>
)

set_target_properties(applinctrl_desktop PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(applinctrl_desktop PRIVATE
    Qt6::Quick
    Qt6::Network
)

install(TARGETS applinctrl_desktop
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

add_custom_command(TARGET applinctrl_desktop POST_BUILD
    COMMAND ${CMAKE_COMMAND}
        "-DSOURCE=${CMAKE_CURRENT_SOURCE_DIR}/copy"
        "-DDESTINATION=$<TARGET_FILE_DIR:applinctrl_desktop>"
        -P "${CMAKE_CURRENT_SOURCE_DIR}/CopyRuntimeData.cmake"
    VERBATIM
)

set(resource_files
        svg/favicon.svg
        icons/favicon.ico
        fonts/bootstrap-icons.ttf
)

foreach(file IN LISTS resource_files)
    set_source_files_properties(${file}
        DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
        TARGET_DIRECTORY applinctrl_desktop
        PROPERTIES QT_RESOURCE_ALIAS "resources/${file}"
    )
endforeach()

qt_target_qml_sources(applinctrl_desktop RESOURCES ${resource_files})

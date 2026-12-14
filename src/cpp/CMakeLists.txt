# src/cpp

if(MSVC)
    target_compile_options(applinctrl_desktop PRIVATE /utf-8)
endif()

target_sources(applinctrl_desktop PRIVATE
    services/network/DeleteTransport.h
    services/network/DeleteTransport.cpp
    services/file/File.h
    services/file/File.cpp

    services/directory/Directory.h
    services/directory/Directory.cpp

    services/application/ApplicationService.h
    services/application/ApplicationService.cpp

    types/appdata/AppData.h
    types/appdata/AppData.cpp

    types/appdata/theme/Theme.h
    types/appdata/theme/Theme.cpp

    types/appdata/server/Session.h
    types/appdata/server/Session.cpp
    types/appdata/server/Server.h
    types/appdata/server/Server.cpp
    types/appdata/server/ServerListModel.h
    types/appdata/server/ServerListModel.cpp

    types/appdata/plugin/Plugin.h
    types/appdata/plugin/Plugin.cpp
    types/appdata/plugin/PluginListModel.h
    types/appdata/plugin/PluginListModel.cpp
)

target_include_directories(applinctrl_desktop PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${CMAKE_CURRENT_SOURCE_DIR}/services/application
    ${CMAKE_CURRENT_SOURCE_DIR}/services/file
    ${CMAKE_CURRENT_SOURCE_DIR}/services/network
    ${CMAKE_CURRENT_SOURCE_DIR}/services/directory
    ${CMAKE_CURRENT_SOURCE_DIR}/types/appdata
    ${CMAKE_CURRENT_SOURCE_DIR}/types/appdata/theme
    ${CMAKE_CURRENT_SOURCE_DIR}/types/appdata/server
    ${CMAKE_CURRENT_SOURCE_DIR}/types/appdata/plugin
)

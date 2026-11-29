cmake_minimum_required(VERSION 3.16)

project(linctrl_desktop VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if (EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

set_source_files_properties(
    qml/styles/Styles.qml
    qml/services/FileService.qml
    qml/services/DirectoryService.qml
    qml/services/MainLayoutPagesService.qml
    qml/services/AppDataService.qml
    qml/services/PluginService.qml
    PROPERTIES QT_QML_SINGLETON_TYPE TRUE
)

qt_add_executable(applinctrl_desktop
    main.cpp
)

qt_add_qml_module(applinctrl_desktop
    URI linctrl_desktop
    SOURCES
        cpp/File.h
        cpp/File.cpp
        cpp/Directory.h
        cpp/Directory.cpp
    
    QML_FILES
        qml/Main.qml

        qml/styles/Styles.qml
        qml/styles/Theme.qml

        qml/styles/types/BorderStyle.qml
        qml/styles/types/FrameStyle.qml
        qml/styles/types/Padding.qml
        qml/styles/types/StateStyle.qml
        qml/styles/types/TextStyle.qml

        qml/styles/elements/AppButtonStyle.qml
        qml/styles/elements/AppCardStyle.qml
        qml/styles/elements/AppComboBoxStyle.qml
        qml/styles/elements/AppIconTextStyle.qml
        qml/styles/elements/AppPopupStyle.qml
        qml/styles/elements/AppTextFieldStyle.qml
        qml/styles/elements/AppTextStyle.qml
        qml/styles/elements/FrameBasedElementStyle.qml
        qml/styles/elements/StateBasedElementStyle.qml
        
        qml/elements/AppButton.qml
        qml/elements/AppCard.qml
        qml/elements/AppCheckBox.qml
        qml/elements/AppContent.qml
        qml/elements/AppComboBox.qml
        qml/elements/AppDialog.qml
        qml/elements/AppHeading.qml
        qml/elements/AppIconButton.qml
        qml/elements/AppIconText.qml
        qml/elements/AppPopup.qml
        qml/elements/AppRadioButton.qml
        qml/elements/AppSeparator.qml
        qml/elements/AppSubHeading.qml
        qml/elements/AppText.qml
        qml/elements/AppTextInput.qml

        qml/services/AppWebClient.qml
        qml/services/FileService.qml
        qml/services/DirectoryService.qml
        qml/services/MainLayoutPagesService.qml
        qml/services/AppDataService.qml
        qml/services/PluginService.qml

        qml/dialogs/AddServerDialog.qml
        qml/dialogs/ServersListDialog.qml

        qml/pages/ServerPluginsPage.qml

        qml/pages/HomePage.qml
        qml/pages/home/ServersListSection.qml

        qml/pages/LoginPage.qml

        qml/pages/OptionsPage.qml
        qml/pages/options/ThemesSection.qml
        
        qml/pages/PluginsPage.qml
        qml/pages/plugins/PluginsListSection.qml
        
        qml/roots/MainRoot.qml
        qml/roots/AuthorizationRoot.qml

        qml/layouts/MainLayout.qml
        qml/layouts/PluginLayout.qml
        qml/layouts/ServerLayout.qml

        qml/icons/FavIcon.qml

    RESOURCES
        qml/styles/qmldir
        qml/services/qmldir

        resources/svg/favicon.v1.svg
        resources/svg/favicon.v2.svg
        
        resources/icons/favicon.v2.ico

        resources/fonts/bootstrap-icons.ttf
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(applinctrl_desktop PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.applinctrl_desktop
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(applinctrl_desktop
    PRIVATE 
        Qt6::Quick
)

target_include_directories(applinctrl_desktop
    PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/cpp
)

install(TARGETS applinctrl_desktop
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

add_custom_command(TARGET applinctrl_desktop POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_directory
        "${CMAKE_CURRENT_SOURCE_DIR}/copy"
        "$<TARGET_FILE_DIR:applinctrl_desktop>/"
)
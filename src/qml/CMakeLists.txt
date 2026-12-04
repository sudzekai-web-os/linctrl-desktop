# src/qml
set_source_files_properties(
    styles/Styles.qml
    services/FileService.qml
    services/DirectoryService.qml
    services/PluginService.qml
    DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
    TARGET_DIRECTORY applinctrl_desktop
    PROPERTIES QT_QML_SINGLETON_TYPE TRUE
)

set(qml_files
        styles/Styles.qml
        styles/Theme.qml

        styles/types/BorderStyle.qml
        styles/types/FrameStyle.qml
        styles/types/Padding.qml
        styles/types/StateStyle.qml
        styles/types/TextStyle.qml

        styles/elements/AppButtonStyle.qml
        styles/elements/AppCardStyle.qml
        styles/elements/AppComboBoxStyle.qml
        styles/elements/AppIconTextStyle.qml
        styles/elements/AppPopupStyle.qml
        styles/elements/AppTextFieldStyle.qml
        styles/elements/AppTextStyle.qml
        styles/elements/FrameBasedElementStyle.qml
        styles/elements/StateBasedElementStyle.qml

        elements/AppButton.qml
        elements/AppCard.qml
        elements/AppContent.qml
        elements/AppComboBox.qml
        elements/AppDialog.qml
        elements/AppHeading.qml
        elements/AppIconButton.qml
        elements/AppIconText.qml
        elements/AppPopup.qml
        elements/AppSeparator.qml
        elements/AppSubHeading.qml
        elements/AppText.qml
        elements/AppTextInput.qml

        services/AppRequest.qml
        services/AppWebClient.qml
        services/FileService.qml
        services/DirectoryService.qml
        services/PluginService.qml

        dialogs/AddServerDialog.qml

        pages/sever/ServerPluginsPage.qml

        pages/home/HomePage.qml
        pages/home/ServersListSection.qml

        pages/sever/LoginPage.qml

        pages/options/OptionsPage.qml
        pages/options/ThemesSection.qml

        pages/plugins/PluginsPage.qml

        layouts/MainLayout.qml
        layouts/ServerLayout.qml

        icons/FavIcon.qml

)

set(qml_resources styles/qmldir services/qmldir)

foreach(file IN LISTS qml_files qml_resources)
    set_source_files_properties(${file}
        DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
        TARGET_DIRECTORY applinctrl_desktop
        PROPERTIES QT_RESOURCE_ALIAS "qml/${file}"
    )
endforeach()

qt_target_qml_sources(applinctrl_desktop
    QML_FILES ${qml_files}
    RESOURCES ${qml_resources}
)

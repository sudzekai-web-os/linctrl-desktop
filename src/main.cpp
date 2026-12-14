#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QFontDatabase>
#include <QDebug>
#include <QIcon>
#include <QDir>
#include <QFontDatabase>

void loadFonts(const QString &path)
{
    QDir directory(path);

    QStringList filters = {
        "*.ttf",
        "*.otf",
        "*.ttc"};

    for (const QString &file : directory.entryList(filters, QDir::Files))
    {
        int id = QFontDatabase::addApplicationFont(
            directory.filePath(file));

        if (id == -1)
            continue;
    }
}

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setApplicationName("LinCtrl");
    app.setApplicationVersion(QStringLiteral(APP_VERSION));
    app.setDesktopFileName("linctrl");

    loadFonts(":/qt/qml/linctrl_desktop/resources/fonts");

    loadFonts(QGuiApplication::applicationDirPath() + "/fonts");

    app.setWindowIcon(QIcon(
        ":/qt/qml/linctrl_desktop/resources/icons/favicon.ico"));

    QQmlApplicationEngine engine;

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::warnings,
        [](const QList<QQmlError> &warnings)
        {
            for (const auto &warning : warnings)
                qDebug() << warning.toString();
        });

    engine.loadFromModule("linctrl_desktop", "Main");

    if (engine.rootObjects().isEmpty())
    {
        qCritical() << "Failed to load Main.qml";
        return -1;
    }

    return app.exec();
}

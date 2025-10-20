#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QLoggingCategory>

int main(int argc, char *argv[])
{
    QLoggingCategory::setFilterRules("*.multimedia.*=false");

    qputenv("QT_QUICK_CONTROLS_STYLE", QByteArray("Universal"));
    qputenv("QT_QUICK_CONTROLS_UNIVERSAL_ACCENT", QByteArray("#ffa400"));

    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("StreamsManager", "Main");

    return app.exec();
}

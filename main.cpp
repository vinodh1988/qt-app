#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "backend.h"
#include "myhandler.h"
#include "Notifier.h"
#include "shapechanger.h"
#include "quotemanager.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    Backend backend;
    MyHandler myHandler;
    Notifier notifier;
    ShapeChanger changer;
    QuoteManager quoteManager;
    engine.rootContext()->setContextProperty("backend", &backend);
    engine.rootContext()->setContextProperty("myHandler",&myHandler);
    engine.rootContext()->setContextProperty("notifier",&notifier);
    engine.rootContext()->setContextProperty("shapeChanger",&changer);
    engine.rootContext()->setContextProperty("quoteManager",&quoteManager);
    engine.loadFromModule("DesktopApp", "Navigate");

    return app.exec();
}

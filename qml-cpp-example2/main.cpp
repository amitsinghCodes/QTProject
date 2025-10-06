#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QString>
using namespace Qt::StringLiterals;


int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    const QUrl url = QUrl::fromLocalFile("C:/Users/333am/Documents/qml-cpp-example2/Main.qml");
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
                         if (!obj && url == objUrl)
                             QCoreApplication::exit(-1);
                     }, Qt::QueuedConnection);
    engine.load(url);

    return app.exec();
}

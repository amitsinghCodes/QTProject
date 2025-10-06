#ifndef LUMBERSAWCONTROLLER_H
#define LUMBERSAWCONTROLLER_H

#include <QObject>
#include<qqml.h>

class LumberSawController : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool isworking READ isworking NOTIFY isworkingChanged FINAL)
    Q_PROPERTY(int sawspeed READ sawspeed WRITE setsawspeed NOTIFY sawspeedChanged FINAL)
    QML_ELEMENT

public:
    explicit LumberSawController(QObject *parent = nullptr);

    bool isworking() const;

    int sawspeed() const;
    void setsawspeed(int newSawspeed);

public slots:
    void start();
    void stop();

signals:
    void isworkingChanged();

    void sawspeedChanged();

private:
    void setisworking(bool newIsworking);

private:
    bool m_isworking;
    int m_sawspeed = 1;
};

#endif // LUMBERSAWCONTROLLER_H

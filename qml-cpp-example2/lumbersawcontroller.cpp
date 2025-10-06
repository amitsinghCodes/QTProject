#include "lumbersawcontroller.h"

LumberSawController::LumberSawController(QObject *parent)
    : QObject{parent}
{}

bool LumberSawController::isworking() const
{
    return m_isworking;
}

void LumberSawController::setisworking(bool newIsworking)
{
    if (m_isworking == newIsworking)
        return;
    m_isworking = newIsworking;
    emit isworkingChanged();
}

void LumberSawController::start()
{
    setisworking(true);
}

void LumberSawController::stop()
{
    setisworking(false);
}

int LumberSawController::sawspeed() const
{
    return m_sawspeed;
}

void LumberSawController::setsawspeed(int newSawspeed)
{
    if (m_sawspeed == newSawspeed)
        return;
    m_sawspeed = newSawspeed;
    emit sawspeedChanged();
}

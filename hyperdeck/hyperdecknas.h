#pragma once

#include <QObject>
#include <QQmlEngine>

#include "nashyperdeckapi.h"

#include "../bminterface.h"

class HyperdeckNAS : public BMHyperdeck::NASHyperdeckApi, public BMInterface
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit HyperdeckNAS(QObject *parent = nullptr);

    bool onPropertyChange(QString property, QJsonValue value);

};


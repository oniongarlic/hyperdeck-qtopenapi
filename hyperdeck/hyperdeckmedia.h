#pragma once

#include <QObject>
#include <QQmlEngine>

#include "mediahyperdeckapi.h"
#include "mediahyperdeckapi.h"

#include "../bminterface.h"

class HyperdeckMedia : public BMHyperdeck::MediaHyperdeckApi, public BMInterface
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit HyperdeckMedia(QObject *parent = nullptr);

    bool onPropertyChange(QString property, QJsonValue value);

    Q_INVOKABLE QString getActiveDevice() const;
    Q_INVOKABLE int getActiveWorkingset() const;

    Q_INVOKABLE QVariantMap getWorkingset(int i) const;

signals:
    void activeChanged();
    void workingsetChanged();

private:
    QString m_active_device;
    int m_active_workingset;
    QVariantList m_workingset;
};


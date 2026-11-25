
#include "hyperdeckmedia.h"

HyperdeckMedia::HyperdeckMedia(QObject *parent) : BMHyperdeck::MediaHyperdeckApi{parent}
{

}

bool HyperdeckMedia::onPropertyChange(QString property, QJsonValue value)
{
    auto o=value.toObject();

    if (property=="/media/active") {
        if (value.isNull()) {
            m_active_device="";
            m_active_workingset=-1;
        } else {
            m_active_workingset=o.value("workingsetIndex").toInt();
            m_active_device=o.value("deviceName").toString();
        }
        emit activeChanged();
        return true;
    }

    // {"size":3,"workingset":[
    // {"activeDisk":true,"clipCount":11,"deviceName":"sd1","index":0,"remainingRecordTime":8903,"remainingSpace":30674776064,"totalSpace":63847792640,"volume":"UNTITLED"}
    // ,null,null]}
    if (property=="/media/workingset") {
        m_workingset.clear();
        auto ws=o.value("workingset").toArray();
        for (auto dev : std::as_const(ws)) {
            m_workingset.append(dev.toVariant());
        }
        emit workingsetChanged();
        return true;
    }

    return false;
}

QString HyperdeckMedia::getActiveDevice() const
{
    return m_active_device;
}

int HyperdeckMedia::getActiveWorkingset() const
{
    return m_active_workingset;
}

QVariantMap HyperdeckMedia::getWorkingset(int i) const
{
    QVariantMap tmp;

    if (i<0 || i>m_workingset.size())
        return tmp;

    return m_workingset.at(i).toMap();
}

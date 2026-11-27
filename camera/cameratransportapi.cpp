#include "cameratransportapi.h"

CameraTransportApi::CameraTransportApi(QObject *parent)
    : BMCamera::DefaultCameraTransportApi{parent}
{

}

void CameraTransportApi::record()
{
    transports0RecordPut();
}

void CameraTransportApi::play()
{
    transports0PlayPut();
}

void CameraTransportApi::stop()
{
    transports0StopPut();
}

void CameraTransportApi::setTimecode(long tc)
{
    m_timecode=tc;

    emit timecodeChanged();
}

bool CameraTransportApi::onPropertyChange(QString property, QJsonValue value)
{
    auto o=value.toObject();

    if (property=="/transports/0/timecode") {
        setTimecode(o.value("timecode").toInteger());
        return true;
    }

    return false;
}


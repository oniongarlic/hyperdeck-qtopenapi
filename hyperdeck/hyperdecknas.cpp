
#include "hyperdecknas.h"

HyperdeckNAS::HyperdeckNAS(QObject *parent) : BMHyperdeck::NASHyperdeckApi{parent}
{

}

bool HyperdeckNAS::onPropertyChange(QString property, QJsonValue value)
{
    return false;
}

#include "videostream.h"
#include <QUuid>

VideoStream::VideoStream(const QString &name, const QString &source, QObject *parent)
    : QObject(parent),
    m_id(QUuid::createUuid().toString(QUuid::WithoutBraces)),
    m_name(name),
    m_source(source)
{

    m_detectionModel = new DetectionModel(this);
}

QString VideoStream::id() const
{
    return m_id;
}

QString VideoStream::name() const
{
    return m_name;
}

void VideoStream::setName(const QString &name)
{
    if (m_name != name) {
        m_name = name;
        emit nameChanged();
    }
}

QString VideoStream::source() const
{
    return m_source;
}

void VideoStream::setSource(const QString &source)
{
    if (m_source != source) {
        m_source = source;
        emit sourceChanged();
    }
}

DetectionModel* VideoStream::detectionModel() const
{
    return m_detectionModel;
}

bool VideoStream::isDetecting() const{
    return m_isDetecting;
}

void VideoStream::setIsDetecting(bool status){
    if(m_isDetecting != status){
        m_isDetecting = status;
        emit isDetectingChanged();

        if(status) {
            m_detectionModel->startSimulation();
        } else {
            m_detectionModel->stopSimulation();
        }
    }
}

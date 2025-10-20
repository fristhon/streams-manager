#include "videostream.h"
#include <QUuid>

VideoStream::VideoStream(const QString &name, const QString &source, QObject *parent)
    : QObject(parent),
    m_id(QUuid::createUuid().toString(QUuid::WithoutBraces)),
    m_name(name),
    m_source(source)
{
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


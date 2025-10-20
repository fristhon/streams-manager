#include "videocontroller.h"

VideoController::VideoController(QObject *parent)
    : QObject{parent}
{
    addStream("Stream 1","file:f1.mp4");
    addStream("Camera","file:f2.mp4");
    addStream("Radar","file:f3.mp4");
    addStream("Drone","file:f4.mp4");
}

QList<VideoStream*> VideoController::streams() const
{
    return m_streams;
}

void VideoController::addStream(const QString &name,const QString &source)
{
    m_streams.append(new VideoStream(name, source, this));
    emit streamsChanged();
}

void VideoController::removeStream(const VideoStream* stream)
{

    m_streams.removeOne(stream);
    emit streamsChanged();
}



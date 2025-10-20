#include "videocontroller.h"

VideoController::VideoController(QObject *parent)
    : QObject{parent}
{
    addStream("f1","file:C:\\Users\\fristhon\\Downloads\\f1.mp4");
    addStream("f2","file:C:\\Users\\fristhon\\Downloads\\f2.mp4");
    addStream("f3","file:C:\\Users\\fristhon\\Downloads\\f3.mp4");
    addStream("f4","file:C:\\Users\\fristhon\\Downloads\\f4.mp4");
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


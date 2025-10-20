#ifndef VIDEOCONTROLLER_H
#define VIDEOCONTROLLER_H

#include <QObject>
#include <QQmlEngine>
#include "videostream.h"

class VideoController : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(QList<VideoStream*> streams READ streams NOTIFY streamsChanged FINAL)

public:
    explicit VideoController(QObject *parent = nullptr);

    QList<VideoStream*> streams() const;

public slots:
    void addStream(const QString &name,const QString &source);
    void removeStream(const VideoStream* stream);

private:
    QList<VideoStream*> m_streams;


signals:
    void streamsChanged();
};

#endif

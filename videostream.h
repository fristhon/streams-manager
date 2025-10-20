#ifndef VIDEOSTREAM_H
#define VIDEOSTREAM_H

#include <QObject>
#include "detectionmodel.h"

class VideoStream : public QObject
{
    Q_OBJECT

    Q_PROPERTY(QString id READ id CONSTANT FINAL)
    Q_PROPERTY(QString name READ name WRITE setName NOTIFY nameChanged)
    Q_PROPERTY(QString source READ source WRITE setSource NOTIFY sourceChanged)

    Q_PROPERTY(DetectionModel* detectionModel READ detectionModel CONSTANT)
    Q_PROPERTY(bool isDetecting READ isDetecting WRITE setIsDetecting NOTIFY isDetectingChanged)



public:
    explicit VideoStream(const QString& name, const QString& source, QObject *parent = nullptr);

    QString id() const;
    QString name() const;
    QString source() const;
    bool isDetecting() const;
    DetectionModel* detectionModel() const;


public slots:
    void setName(const QString &name);
    void setSource(const QString &source);
    void setIsDetecting(bool status);

private:
    QString m_id;
    QString m_name;
    QString m_source;
    DetectionModel* m_detectionModel = nullptr;
    bool m_isDetecting = false;

signals:
    void nameChanged();
    void sourceChanged();
    void isDetectingChanged();

};

#endif // VIDEOSTREAM_H

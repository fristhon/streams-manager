#ifndef VIDEOSTREAM_H
#define VIDEOSTREAM_H

#include <QObject>

class VideoStream : public QObject
{
    Q_OBJECT

    Q_PROPERTY(QString id READ id CONSTANT)
    Q_PROPERTY(QString name READ name WRITE setName NOTIFY nameChanged)
    Q_PROPERTY(QString source READ source WRITE setSource NOTIFY sourceChanged)

public:
    explicit VideoStream(const QString& name, const QString& source, QObject *parent = nullptr);

    QString id() const;
    QString name() const;
    QString source() const;

public slots:
    void setName(const QString &name);
    void setSource(const QString &source);

private:
    QString m_id;
    QString m_name;
    QString m_source;

signals:
    void nameChanged();
    void sourceChanged();

};

#endif // VIDEOSTREAM_H

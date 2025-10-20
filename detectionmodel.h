#ifndef DETECTIONMODEL_H
#define DETECTIONMODEL_H

#include <QAbstractListModel>
#include <QTimer>
#include <QRectF>

struct DetectedObject
{
    int id;
    QString type;
    float confidence;
    QRectF boundingBox;
};

class DetectionModel : public QAbstractListModel
{
    Q_OBJECT
public:
    explicit DetectionModel(QObject *parent = nullptr);

    enum DetectionRoles {
        ObjectIdRole = Qt::UserRole + 1,
        ObjectTypeRole,
        ConfidenceRole,
        BoundingBoxRole
    };

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;


public slots:
    void startSimulation();
    void stopSimulation();

private slots:
    void updateDetections();

private:
    QList<DetectedObject> m_detections;
    QTimer* m_simulationTimer;

};

#endif // DETECTIONMODEL_H

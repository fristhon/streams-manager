#include "detectionmodel.h"
#include <QRandomGenerator>

DetectionModel::DetectionModel(QObject *parent)
    : QAbstractListModel(parent)
{
    m_simulationTimer = new QTimer();
    connect(m_simulationTimer, &QTimer::timeout, this, &DetectionModel::updateDetections);
}

int DetectionModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid())
        return 0;
    return m_detections.count();
}

QVariant DetectionModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_detections.count())
        return QVariant();

    const DetectedObject &detection = m_detections[index.row()];

    switch (role) {
    case ObjectIdRole:
        return detection.id;
    case ObjectTypeRole:
        return detection.type;
    case ConfidenceRole:
        return detection.confidence;
    case BoundingBoxRole:
        return detection.boundingBox;
    }

    return QVariant();
}

QHash<int, QByteArray> DetectionModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[ObjectIdRole] = "objectId";
    roles[ObjectTypeRole] = "objectType";
    roles[ConfidenceRole] = "confidence";
    roles[BoundingBoxRole] = "box";
    return roles;
}

void DetectionModel::startSimulation()
{
    if (!m_simulationTimer->isActive()) {
        m_simulationTimer->start(1000);
    }
}

void DetectionModel::stopSimulation()
{
    m_simulationTimer->stop();
    beginResetModel();
    m_detections.clear();
    endResetModel();
}

void DetectionModel::updateDetections()
{
    beginResetModel();
    m_detections.clear();

    int objectCount = QRandomGenerator::global()->bounded(1,5);
    for (int i = 1; i < objectCount; ++i) {
        DetectedObject obj;
        obj.id = i;
        obj.confidence = QRandomGenerator::global()->generateDouble();
        qreal x = QRandomGenerator::global()->bounded(500);
        qreal y = QRandomGenerator::global()->bounded(200);

        QString type;
        qreal w;
        qreal h;
        if(i % 2 == 0){
            obj.type = "Ball";
            w = 30;
            h = w;
        }else{
            obj.type = "Person";
            w = QRandomGenerator::global()->bounded(40,80);
            h = QRandomGenerator::global()->bounded(50,100);
        }


        obj.boundingBox = QRectF(x, y, w, h);
        m_detections.append(obj);
    }
    endResetModel();
}

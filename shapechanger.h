#ifndef SHAPECHANGER_H
#define SHAPECHANGER_H

#include <QObject>
#include <QTimer>

class ShapeChanger : public QObject
{
    Q_OBJECT
public:
    explicit ShapeChanger(QObject *parent = nullptr);

signals:
    void shapeChanged(const QString &newShape);

private slots:
    void updateShape();

private:
    QTimer m_timer;
    int m_index;
};

#endif // SHAPECHANGER_H

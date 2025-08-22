#include "shapechanger.h"

ShapeChanger::ShapeChanger(QObject *parent)
    : QObject(parent), m_index(0)
{
    connect(&m_timer, &QTimer::timeout, this, &ShapeChanger::updateShape);
    m_timer.start(2000); // 2 seconds
}

void ShapeChanger::updateShape()
{
    QStringList shapes = {"Rectangle", "Ellipse", "Triangle"};
    emit shapeChanged(shapes[m_index % shapes.size()]);
    m_index++;
}

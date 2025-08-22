#pragma once
#include <QObject>
#include <QTimer>

class Notifier : public QObject {
    Q_OBJECT

public:
    explicit Notifier(QObject *parent = nullptr) : QObject(parent) {
        // Setup timer inside the header itself
        QTimer *timer = new QTimer(this);
        connect(timer, &QTimer::timeout, this, &Notifier::sendMessage);
        timer->start(2000); // every 2 seconds
    }

signals:
    void messageChanged(const QString &message);

private slots:
    void sendMessage() {
        static int counter = 0;
        QString msg = QString("Message %1").arg(++counter);
        emit messageChanged(msg);
    }
};

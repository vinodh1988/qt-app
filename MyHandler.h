#ifndef MYHANDLER_H
#define MYHANDLER_H

#include <QObject>
#include <QDebug>

class MyHandler : public QObject {
    Q_OBJECT
public:
    explicit MyHandler(QObject *parent = nullptr) {}

public slots:
    void handleButtonClicked() {
        qDebug() << "✅ Button clicked signal received in MyHandler!";
    }
};

#endif // MYHANDLER_H

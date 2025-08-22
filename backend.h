#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>
#include <QString>
#include <QVector>
#include <QRandomGenerator>

class Backend : public QObject
{
    Q_OBJECT
public:
    explicit Backend(QObject *parent = nullptr) : QObject(parent)
    {
        messages = {
            "Hello, World!",
            "Qt + QML + C++ 🚀",
            "Random message here!",
            "Coding is fun 😎",
            "Welcome to QML integration",
            "C++ power + QML beauty"
        };
    }

    Q_INVOKABLE QString randomMessage()
    {
        int index = QRandomGenerator::global()->bounded(messages.size());
        return messages.at(index);
    }

private:
    QVector<QString> messages;
};

#endif // BACKEND_H

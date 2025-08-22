#ifndef QUOTEMANAGER_H
#define QUOTEMANAGER_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QTimer>

class QuoteManager : public QObject {
    Q_OBJECT
public:
    explicit QuoteManager(QObject *parent = nullptr);

signals:
    void newQuote(QString content, QString author);

public slots:
    void fetchQuote();

private slots:
    void onReplyFinished(QNetworkReply* reply);

private:
    QNetworkAccessManager m_manager;
    QTimer m_timer;
};

#endif // QUOTEMANAGER_H

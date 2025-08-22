#include "QuoteManager.h"
#include <QJsonDocument>
#include <QJsonObject>
#include <QDebug>

QuoteManager::QuoteManager(QObject *parent) : QObject(parent) {
    connect(&m_manager, &QNetworkAccessManager::finished,
            this, &QuoteManager::onReplyFinished);

    // Fetch every 5 seconds
    m_timer.setInterval(5000);
    connect(&m_timer, &QTimer::timeout, this, &QuoteManager::fetchQuote);
    m_timer.start();

    // Fetch immediately at startup
    fetchQuote();
}

void QuoteManager::fetchQuote() {
    QNetworkRequest request(QUrl("http://api.quotable.io/random"));
    m_manager.get(request);
}

void QuoteManager::onReplyFinished(QNetworkReply* reply) {
    if (reply->error() == QNetworkReply::NoError) {
        QByteArray response = reply->readAll();
        QJsonDocument doc = QJsonDocument::fromJson(response);
        if (doc.isObject()) {
            QJsonObject obj = doc.object();
            QString content = obj.value("content").toString();
            QString author = obj.value("author").toString();

            emit newQuote(content, author);
        }
    } else {
        qWarning() << "API Error:" << reply->errorString();
    }
    reply->deleteLater();
}

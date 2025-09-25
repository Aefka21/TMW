/****************************************************************************
** Generated QML type registration code
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include <QtQml/qqml.h>
#include <QtQml/qqmlmoduleregistration.h>

#include <C:/Users/CongBinh/Desktop/QtProject/TMW/MultiPlayer.py>


#if !defined(QT_STATIC)
#define Q_QMLTYPE_EXPORT Q_DECL_EXPORT
#else
#define Q_QMLTYPE_EXPORT
#endif
Q_QMLTYPE_EXPORT void qml_register_types_Player()
{
    qmlRegisterTypesAndRevisions<MultiPlayer>("Player", 1);
    QMetaType::fromType<QObject *>().id();
    qmlRegisterModule("Player", 1, 0);
}

static const QQmlModuleRegistration playerRegistration("Player", qml_register_types_Player);

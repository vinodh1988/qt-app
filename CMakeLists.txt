cmake_minimum_required(VERSION 3.16)

project(DesktopApp VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)
find_package(Qt6 REQUIRED COMPONENTS Widgets)
find_package(Qt6 REQUIRED COMPONENTS Core)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appDesktopApp
    Main.cpp
)

qt_add_qml_module(appDesktopApp
    URI DesktopApp
    VERSION 1.0
    QML_FILES
    Old.qml
        QML_FILES function.js
        QML_FILES MyRectangle.qml
        QML_FILES callables.js
        SOURCES
        QML_FILES CPPBackend.qml
        SOURCES backend.h
        QML_FILES Buttons.qml
        QML_FILES Glossy.qml
        QML_FILES Anchors.qml
        QML_FILES Relative.qml
        SOURCES myhandler.h
        QML_FILES MyHandler.qml
        QML_FILES Signal.qml
        SOURCES Notifier.h
        QML_FILES SlotSignal.qml
        QML_FILES TextInput.qml
        QML_FILES Images.qml
        QML_FILES DynamicShape.qml
        SOURCES
        SOURCES shapechanger.h shapechanger.cpp
        QML_FILES ShapeChange.qml
        SOURCES quotemanager.h quotemanager.cpp
        QML_FILES Quote.qml
        QML_FILES Glossy2.qml
        QML_FILES AppStyle.qml
        QML_FILES ReferredResource.qml
        RESOURCES
        RESOURCES
        QML_FILES HomePage.qml
        QML_FILES SecondPage.qml
        QML_FILES Navigate.qml



)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appDesktopApp PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appDesktopApp
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appDesktopApp
    PRIVATE Qt6::Quick
)
target_link_libraries(appDesktopApp PRIVATE Qt6::Widgets)
target_link_libraries(appDesktopApp PRIVATE Qt6::Core)

include(GNUInstallDirs)
install(TARGETS appDesktopApp
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

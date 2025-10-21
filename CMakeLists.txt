cmake_minimum_required(VERSION 3.16)

project(StreamsManager VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS
    Quick
    Core
)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appStreamsManager
    main.cpp
)

qt_add_qml_module(appStreamsManager
    URI StreamsManager
    VERSION 1.0
    QML_FILES
        presentation/Main.qml
        presentation/Dashboard.qml
        presentation/DetectionOverlay.qml
    SOURCES
        videocontroller.h videocontroller.cpp
        videostream.h videostream.cpp
        detectionmodel.h detectionmodel.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appStreamsManager PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appStreamsManager
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appStreamsManager
    PRIVATE
    Qt6::Quick
    Qt6::Core
)

include(GNUInstallDirs)
install(TARGETS appStreamsManager
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

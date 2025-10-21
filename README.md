


https://github.com/user-attachments/assets/5218435f-a6f0-4d5a-9056-18e437893d60



# How to run?
Build the project and just put 4 sample video files f1.mp4, f2.mp4, f3.mp4, f4.mp4 beside the binary.

<br>

## Dashboard.qml
Arranges multiple video streams in a scrollable Flow.
Displays videos, controls (start/stop detection, rename), and hosts the detection overlay.

## DetectionOverlay.qml
Renders detected objects (rectangles) on top of the video by reading data from a C++ model.

## VideoController.cpp
The main controller exposed to QML. It manages the lifecycle of streams (add, remove, rename) and provides the list of streams to the UI.
I've used QML_ELEMENT here to expose the class to QML instead of the old and outdated way using context property.

## VideoStream.h
A data class representing a single video stream, holding its state (ID, name, detection status)

## DetectionModel.cpp
A QAbstractListModel subclass representing the dynamic list of detected objects for a single video stream. It fetches data from a simulated source and notifies the QML view.

## DetectedObject
Simple struct that represents a single detected object with properties like ID, bounding box, confidence score, and type.


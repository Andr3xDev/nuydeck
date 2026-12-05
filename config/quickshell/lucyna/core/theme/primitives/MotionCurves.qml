pragma Singleton

import QtQuick

/*!
    MotionCurves — layer 1 non-color primitive: bezier control-point
    arrays (Qt Easing.BezierSpline format, flat [x1,y1, x2,y2, ..., 1,1])
    and their durations.
*/
QtObject {
    readonly property QtObject expressiveEffects: QtObject {
        readonly property QtObject default_: QtObject {
            readonly property var points: [0.34, 0.80, 0.34, 1.00, 1, 1]
            readonly property int duration: 200
        }
    }

    readonly property QtObject standard: QtObject {
        readonly property var points: [0.2, 0, 0, 1, 1, 1]
        readonly property int duration: 300
    }
    readonly property QtObject fastOutSlowIn: QtObject {
        readonly property var points: [0.4, 0, 0.2, 1, 1, 1]
        readonly property int duration: 300
    }
}

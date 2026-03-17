package com.example.document_scanner_plugin

import org.opencv.core.*
import org.opencv.imgproc.Imgproc
import kotlin.math.hypot
import kotlin.math.max

object DocumentDetector {

    fun detectEdges(src: Mat): Mat {

        val gray = Mat()
        Imgproc.cvtColor(src, gray, Imgproc.COLOR_BGR2GRAY)

        val blurred = Mat()
        Imgproc.GaussianBlur(gray, blurred, Size(5.0, 5.0), 0.0)

        val thresh = Mat()
        Imgproc.adaptiveThreshold(
            blurred,
            thresh,
            255.0,
            Imgproc.ADAPTIVE_THRESH_GAUSSIAN_C,
            Imgproc.THRESH_BINARY,
            11,
            2.0
        )

        val kernel = Imgproc.getStructuringElement(
            Imgproc.MORPH_RECT,
            Size(15.0, 15.0)
        )

        Imgproc.morphologyEx(
            thresh,
            thresh,
            Imgproc.MORPH_CLOSE,
            kernel
        )

        val contours = ArrayList<MatOfPoint>()
        val hierarchy = Mat()

        Imgproc.findContours(
            thresh,
            contours,
            hierarchy,
            Imgproc.RETR_EXTERNAL,
            Imgproc.CHAIN_APPROX_SIMPLE
        )

        var biggestContour: MatOfPoint? = null
        var maxArea = 0.0

        for (contour in contours) {
            val area = Imgproc.contourArea(contour)
            if (area > maxArea) {
                maxArea = area
                biggestContour = contour
            }
        }

        if (biggestContour != null) {

            val contour2f = MatOfPoint2f(*biggestContour.toArray())
            val peri = Imgproc.arcLength(contour2f, true)

            val approx = MatOfPoint2f()
            Imgproc.approxPolyDP(contour2f, approx, 0.02 * peri, true)

            if (approx.total() == 4L) {
                return warp(src, approx.toArray())
            } else {

                val rect = Imgproc.boundingRect(biggestContour)

                val points = arrayOf(
                    Point(rect.x.toDouble(), rect.y.toDouble()),
                    Point((rect.x + rect.width).toDouble(), rect.y.toDouble()),
                    Point((rect.x + rect.width).toDouble(), (rect.y + rect.height).toDouble()),
                    Point(rect.x.toDouble(), (rect.y + rect.height).toDouble())
                )

                return warp(src, points)
            }
        }

        Imgproc.cvtColor(thresh, src, Imgproc.COLOR_GRAY2BGR)

        for (contour in contours) {
            Imgproc.drawContours(
                src,
                listOf(contour),
                -1,
                Scalar(255.0, 0.0, 0.0),
                2
            )
        }

        return src
    }

    private fun orderPoints(points: Array<Point>): Array<Point> {

        val sorted = points.sortedBy { it.x + it.y }

        val topLeft = sorted[0]
        val bottomRight = sorted[3]

        val diffSorted = points.sortedBy { it.y - it.x }

        val topRight = diffSorted[0]
        val bottomLeft = diffSorted[3]

        return arrayOf(topLeft, topRight, bottomRight, bottomLeft)
    }

    private fun warp(src: Mat, points: Array<Point>): Mat {

        val ordered = orderPoints(points)

        val (tl, tr, br, bl) = ordered

        val widthA = hypot(br.x - bl.x, br.y - bl.y)
        val widthB = hypot(tr.x - tl.x, tr.y - tl.y)
        val maxWidth = max(widthA, widthB).toInt()

        val heightA = hypot(tr.x - br.x, tr.y - br.y)
        val heightB = hypot(tl.x - bl.x, tl.y - bl.y)
        val maxHeight = max(heightA, heightB).toInt()

        val srcMat = MatOfPoint2f(tl, tr, br, bl)

        val dstMat = MatOfPoint2f(
            Point(0.0, 0.0),
            Point(maxWidth.toDouble(), 0.0),
            Point(maxWidth.toDouble(), maxHeight.toDouble()),
            Point(0.0, maxHeight.toDouble())
        )

        val transform = Imgproc.getPerspectiveTransform(srcMat, dstMat)

        val output = Mat()
        Imgproc.warpPerspective(
            src,
            output,
            transform,
            Size(maxWidth.toDouble(), maxHeight.toDouble())
        )

// DEBUG: aumenta contrasto
        val gray = Mat()
        Imgproc.cvtColor(output, gray, Imgproc.COLOR_BGR2GRAY)

        val finalImg = Mat()
        Imgproc.adaptiveThreshold(
            gray,
            finalImg,
            255.0,
            Imgproc.ADAPTIVE_THRESH_MEAN_C,
            Imgproc.THRESH_BINARY,
            15,
            10.0
        )

        return finalImg
    }
}
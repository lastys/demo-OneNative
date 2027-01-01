import SwiftUI

struct HomeScreenDrawerView: View {
    @State private var drawerState = DrawerState.Closed
    @State private var screenState = Screen.Home
    @StateObject private var translationX = Animatable(0)
    var windowSizeClass: WindowSizeClass

    @State private var clip = false

    var body: some View {
        // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
        // .updateBounds(0f, drawerWidth)
        // 
        //         val coroutineScope = rememberCoroutineScope()
        // 
        //         suspend fun closeDrawer(velocity: Float = 0f) {
        //             translationX.animateTo(targetValue = 0f, initialVelocity = velocity)
        //             drawerState = DrawerState.Closed
        //         }
        //         suspend fun openDrawer(velocity: Float = 0f) {
        //             translationX.animateTo(targetValue = drawerWidth, initialVelocity = velocity)
        //             drawerState = DrawerState.Open
        //         }
        //         fun toggleDrawerState() {
        //             coroutineScope.launch {
        //                 if (drawerState == DrawerState.Open) {
        //                     closeDrawer()
        //                 } else {
        //                     openDrawer()
        //                 }
        //             }
        //         }
        //         val velocityTracker = remember {
        //             VelocityTracker()
        //         }
        //         PredictiveBackHandler(drawerState == DrawerState.Open) { progress ->
        //             try {
        //                 progress.collect { backEvent ->
        //                     val targetSize = (drawerWidth - (drawerWidth * backEvent.progress))
        //                     translationX.snapTo(targetSize)
        //                     velocityTracker.addPosition(
        //                         SystemClock.uptimeMillis(),
        //                         Offset(backEvent.touchX, backEvent.touchY),
        //                     )
        //                 }
        //                 closeDrawer(velocityTracker.calculateVelocity().x)
        //             } catch (_: CancellationException) {
        //                 openDrawer(velocityTracker.calculateVelocity().x)
        //             }
        //             velocityTracker.resetTracking()
        //         }
        // 
        //         HomeScreenDrawerContents(
        //             selectedScreen = screenState,
        //             onScreenSelected = { screen ->
        //                 screenState = screen
        //             },
        //         )
        // 
        //         val draggableState = rememberDraggableState(onDelta = { dragAmount ->
        //             coroutineScope.launch {
        //                 translationX.snapTo(translationX.value + dragAmount)
        //             }
        //         })
        //         val decay = rememberSplineBasedDecay<Float>()
        //         ScreenContents(
        //             windowWidthSizeClass = windowSizeClass.widthSizeClass,
        //             selectedScreen = screenState,
        //             onDrawerClicked = ::toggleDrawerState,
        //             modifier = Modifier
        //                 .graphicsLayer {
        //                     this.translationX = translationX.value
        //                     val scale = lerp(1f, 0.8f, translationX.value / drawerWidth)
        //                     this.scaleX = scale
        //                     this.scaleY = scale
        //                     val roundedCorners = lerp(0f, 32.dp.toPx(), translationX.value / drawerWidth)
        //                     this.shape = RoundedCornerShape(roundedCorners)
        //                     this.clip = true
        //                     this.shadowElevation = 32f
        //                 }
        //                 // This example is showing how to use draggable with custom logic on stop to snap to the edges
        //                 // You can also use `anchoredDraggable()` to set up anchors and not need to worry about more calculations.
        //                 .draggable(
        //                     draggableState, Orientation.Horizontal,
        //                     onDragStopped = { velocity ->
        //                         val targetOffsetX = decay.calculateTargetValue(
        //                             translationX.value,
        //                             velocity,
        //                         )
        //                         coroutineScope.launch {
        //                             val actualTargetX = if (targetOffsetX > drawerWidth * 0.5) {
        //                                 drawerWidth
        //                             } else {
        //                                 0f
        //                             }
        //                             // checking if the difference between the target and actual is + or -
        //                             val targetDifference = (actualTargetX - targetOffsetX)
        //                             val canReachTargetWithDecay =
        //                                 (
        //                                     targetOffsetX > actualTargetX &&
        //                                         velocity > 0f &&
        //                                         targetDifference > 0f
        //                                     ) ||
        //                                     (
        //                                         targetOffsetX < actualTargetX &&
        //                                             velocity < 0 &&
        //                                             targetDifference < 0f
        //                                         )
        //                             if (canReachTargetWithDecay) {
        //                                 translationX.animateDecay(
        //                                     initialVelocity = velocity,
        //                                     animationSpec = decay,
        //                                 )
        //                             } else {
        //                                 translationX.animateTo(actualTargetX, initialVelocity = velocity)
        //                             }
        //                             drawerState = if (actualTargetX == drawerWidth) {
        //                                 DrawerState.Open
        //                             } else {
        //                                 DrawerState.Closed
        //                             }
        //                         }
        //                     },
        //                 ),
        //         )
        EmptyView()
    }
}

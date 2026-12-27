// onenative:generated-runtime
package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectHorizontalDragGestures
import androidx.compose.foundation.gestures.detectVerticalDragGestures
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicText
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.key
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

// remaining-issues 261: controls and controllers of an app built in code that UIKit has and the rest of this runtime does not: a segmented control, a page view controller and the photo picker.
// Not carried: a segment's image and width, a page curl (a page turns at once, with no animation), a picker's editing, its camera overlay and video.

/** `UISegmentedControl`: a row of segments, one of them chosen. A tap chooses it and sends `valueChanged`. */
open class UISegmentedControl(items: List<Any>? = null) : UIControl(), HostedContent {
    private val titles = mutableStateListOf<String?>().also { list -> items?.forEach { list += it as? String } }

    var selectedSegmentIndex: Int by mutableStateOf(noSegment)
    var selectedSegmentTintColor: UIColor? by mutableStateOf(null)
    var isMomentary: Boolean = false
    val numberOfSegments: Int get() = titles.size

    fun titleForSegment(at: Int): String? = titles.getOrNull(at)
    fun setTitle(title: String?, forSegmentAt: Int) { if (forSegmentAt in titles.indices) titles[forSegmentAt] = title }
    fun insertSegment(withTitle: String?, at: Int, animated: Boolean = false) { titles.add(at.coerceIn(0, titles.size), withTitle) }
    fun removeSegment(at: Int, animated: Boolean = false) { if (at in titles.indices) titles.removeAt(at); if (selectedSegmentIndex >= titles.size) selectedSegmentIndex = noSegment }
    fun removeAllSegments() { titles.clear(); selectedSegmentIndex = noSegment }

    companion object { const val noSegment : Int = -1 }

    override val naturalSize: CGSize get() = CGSize(maxOf(1, titles.size) * 72f, 32f)


    @Composable override fun Content(size: CGSize) {
        val tint = (tintColor ?: UIColor.systemBlue).toCompose()
        val shape = RoundedCornerShape(8.dp)
        Row(Modifier.fillMaxSize().clip(shape).border(1.dp, tint, shape)) {
            titles.forEachIndexed { index, title ->
                val chosen = index == selectedSegmentIndex
                Box(
                    Modifier.weight(1f).fillMaxHeight().background(if (chosen) (selectedSegmentTintColor?.toCompose() ?: tint) else UIColor.clear.toCompose())
                        .clickable(enabled = isEnabled) {
                            if (!isMomentary) selectedSegmentIndex = index
                            sendActions(UIControl.Event.valueChanged)
                        },
                    contentAlignment = Alignment.Center,
                ) {
                    BasicText(title ?: "", style = TextStyle(fontSize = 13.sp, color = if (chosen) UIColor.white.toCompose() else tint), maxLines = 1, overflow = TextOverflow.Ellipsis)
                }
            }
        }
    }
}

interface UIPageViewControllerDataSource {
    fun pageViewControllerViewControllerBefore(pageViewController: UIPageViewController, viewController: UIViewController): UIViewController?
    fun pageViewControllerViewControllerAfter(pageViewController: UIPageViewController, viewController: UIViewController): UIViewController?
}

interface UIPageViewControllerDelegate {
    fun pageViewControllerWillTransitionTo(pageViewController: UIPageViewController, pendingViewControllers: List<UIViewController>) {}
    fun pageViewControllerDidFinishAnimatingPreviousViewControllersTransitionCompleted(pageViewController: UIPageViewController, finished: Boolean, previousViewControllers: List<UIViewController>, completed: Boolean) {}
}

/** `UIPageViewController`: one page at a time, the controllers its data source gives before and after the one shown; a drag across turns the page. */
open class UIPageViewController(
    val transitionStyle: TransitionStyle = TransitionStyle.pageCurl,
    val navigationOrientation: NavigationOrientation = NavigationOrientation.horizontal,
    @Suppress("UNUSED_PARAMETER") options: Map<Any, Any>? = null,
) : UIViewController() {
    enum class TransitionStyle { pageCurl, scroll }
    enum class NavigationOrientation { horizontal, vertical }
    enum class NavigationDirection { forward, reverse }

    var dataSource: UIPageViewControllerDataSource? = null
    var delegate: UIPageViewControllerDelegate? = null
    private var shownPages: List<UIViewController> by mutableStateOf(emptyList())
    val viewControllers: List<UIViewController>? get() = shownPages
    private val pageView: UIView by lazy { PageView(this) }

    override val view: UIView get() { loadIfNeeded(); return pageView }

    fun setViewControllers(viewControllers: List<UIViewController>?, direction: NavigationDirection, animated: Boolean, completion: ((Boolean) -> Unit)? = null) {
        val next = viewControllers.orEmpty()
        shownPages.filter { it !in next }.forEach { it.removeFromParent() }
        next.forEach { if (it.parent !== this) addChild(it); it.loadIfNeeded() }
        shownPages = next
        completion?.invoke(true)
    }

    /** A drag across: the page after (or before) the one shown, if the data source has one. */
    internal fun turn(forward: Boolean) {
        val now = shownPages.firstOrNull() ?: return
        val source = dataSource ?: return
        val next = (if (forward) source.pageViewControllerViewControllerAfter(this, now) else source.pageViewControllerViewControllerBefore(this, now)) ?: return
        val previous = shownPages
        delegate?.pageViewControllerWillTransitionTo(this, listOf(next))
        previous.forEach { it.disappear() }
        setViewControllers(listOf(next), if (forward) NavigationDirection.forward else NavigationDirection.reverse, true)
        next.appear()
        delegate?.pageViewControllerDidFinishAnimatingPreviousViewControllersTransitionCompleted(this, true, previous, true)
    }

    internal val page: UIViewController? get() = shownPages.firstOrNull()
}

/** The view of a page view controller: the page shown, which a drag across turns. */
private class PageView(private val owner: UIPageViewController) : UIView(UIWindow.screen()), HostedContent {

    @Composable override fun Content(size: CGSize) {
        val page = owner.page ?: return
        val across = owner.navigationOrientation == UIPageViewController.NavigationOrientation.horizontal
        val turns = Modifier.pointerInput(owner, across) {
            var moved = 0f
            val end = {
                if (moved < -60f) owner.turn(true) else if (moved > 60f) owner.turn(false)
                moved = 0f
            }
            if (across) detectHorizontalDragGestures(onDragEnd = end, onDragCancel = { moved = 0f }) { change, amount -> moved += amount / density; change.consume() }
            else detectVerticalDragGestures(onDragEnd = end, onDragCancel = { moved = 0f }) { change, amount -> moved += amount / density; change.consume() }
        }
        Box(Modifier.fillMaxSize().then(turns)) {
            key(page) { UIViewHost(page.view, Modifier.fillMaxSize()) }
        }
    }
}

interface UINavigationControllerDelegate

interface UIImagePickerControllerDelegate {
    fun imagePickerControllerDidFinishPickingMediaWithInfo(picker: UIImagePickerController, info: Map<UIImagePickerController.InfoKey, Any>) {}
    fun imagePickerControllerDidCancel(picker: UIImagePickerController) {}
}

/**
 * `UIImagePickerController`: presenting it opens Android's photo picker (or, for `.camera`, the camera app's picture); the delegate is told what was picked, or that it was cancelled. A camera that the
 * manifest's `CAMERA` permission keeps closed is a cancel.
 */
open class UIImagePickerController  : UINavigationController() {
    enum class SourceType { photoLibrary, camera, savedPhotosAlbum }
    enum class InfoKey { originalImage, editedImage, imageURL, mediaType, cropRect }

    var sourceType: SourceType = SourceType.photoLibrary
    var allowsEditing: Boolean = false
    var mediaTypes: List<String> = listOf("public.image")
    var delegate: UIImagePickerControllerDelegate? = null

    override fun presentsBySystem(): Boolean {
        val launch = launcher ?: return false
        current = this
        launch(sourceType)
        return true
    }

    companion object {
        fun isSourceTypeAvailable(sourceType: SourceType): Boolean =
            sourceType != SourceType.camera || OneNativeAppContext.application.packageManager.hasSystemFeature(android.content.pm.PackageManager.FEATURE_CAMERA_ANY)

        internal var launcher: ((SourceType) -> Unit)? = null
        private var current: UIImagePickerController? = null

        internal fun finish(bitmap: Bitmap?) {
            val picker = current ?: return
            current = null
            if (bitmap == null) picker.delegate?.imagePickerControllerDidCancel(picker)
            else picker.delegate?.imagePickerControllerDidFinishPickingMediaWithInfo(picker, mapOf(InfoKey.originalImage to UIImage(bitmap)))
        }
    }
}

/** What opens the photo picker and the camera for [UIImagePickerController]; each controller's screen has one. */

@Composable internal fun ImagePickerHost() {
    val context = LocalContext.current
    val library = rememberLauncherForActivityResult(ActivityResultContracts.PickVisualMedia()) { uri -> untilNotTranslated {
        UIImagePickerController.finish(uri?.let { picked -> runCatching { context.contentResolver.openInputStream(picked)?.use { BitmapFactory.decodeStream(it) } }.getOrNull() })
    } }
    val camera = rememberLauncherForActivityResult(ActivityResultContracts.TakePicturePreview()) { bitmap -> untilNotTranslated { UIImagePickerController.finish(bitmap) } }
    DisposableEffect(library, camera) {
        val launch: (UIImagePickerController.SourceType) -> Unit = { type ->
            try {
                if (type == UIImagePickerController.SourceType.camera) camera.launch(null)
                else library.launch(PickVisualMediaRequest(ActivityResultContracts.PickVisualMedia.ImageOnly))
            } catch (e: Exception) {
                UIImagePickerController.finish(null)
            }
        }
        UIImagePickerController.launcher = launch
        onDispose { untilNotTranslated { if (UIImagePickerController.launcher === launch) UIImagePickerController.launcher = null } }
    }
}

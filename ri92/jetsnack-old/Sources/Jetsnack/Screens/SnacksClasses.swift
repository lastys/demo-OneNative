import Foundation

import SwiftUI

struct SnackItem: View {
    var snack: Snack
    var snackCollectionId: Int64
    var onSnackClick: (Int64, String) -> ()

    var body: some View {
        JetsnackSurfaceView(shape: MaterialTheme.shapes.medium) {
            // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // ?: throw IllegalStateException("No sharedTransitionScope found")
            //         val animatedVisibilityScope = LocalNavAnimatedVisibilityScope.current
            //             ?: throw IllegalStateException("No animatedVisibilityScope found")
            // 
            //         with(sharedTransitionScope) {
            //             Column(
            //                 horizontalAlignment = Alignment.CenterHorizontally,
            //                 modifier = Modifier
            //                     .clickable(onClick = {
            //                         onSnackClick(snack.id, String(describing: snackCollectionId))
            //                     })
            //                     .padding(8.dp),
            //             ) {
            //                 SnackImage(
            //                     imageRes = snack.imageRes,
            //                     elevation = 1.dp,
            //                     contentDescription = null,
            //                     modifier = Modifier
            //                         .size(120.dp)
            //                         .sharedBounds(
            //                             rememberSharedContentState(
            //                                 key = SnackSharedElementKey(
            //                                     snackId = snack.id,
            //                                     origin = String(describing: snackCollectionId),
            //                                     type = SnackSharedElementType.Image,
            //                                 ),
            //                             ),
            //                             animatedVisibilityScope = animatedVisibilityScope,
            //                             boundsTransform = snackDetailBoundsTransform,
            //                         ),
            //                 )
            //                 Text(
            //                     text = snack.name,
            //                     style = MaterialTheme.typography.titleMedium,
            //                     color = JetsnackTheme.colors.textSecondary,
            //                     modifier = Modifier
            //                         .padding(top = 8.dp)
            //                         .wrapContentWidth()
            //                         .sharedBounds(
            //                             rememberSharedContentState(
            //                                 key = SnackSharedElementKey(
            //                                     snackId = snack.id,
            //                                     origin = String(describing: snackCollectionId),
            //                                     type = SnackSharedElementType.Title,
            //                                 ),
            //                             ),
            //                             animatedVisibilityScope = animatedVisibilityScope,
            //                             enter = fadeIn(nonSpatialExpressiveSpring()),
            //                             exit = fadeOut(nonSpatialExpressiveSpring()),
            //                             resizeMode = SharedTransitionScope.ResizeMode.scaleToBounds(),
            //                             boundsTransform = snackDetailBoundsTransform,
            //                         ),
            //                 )
            //             }
            //         }
            EmptyView()
        }
            .padding(.leading, 4)
            .padding(.trailing, 4)
            .padding(.bottom, 8)
    }
}

import SwiftUI

struct SnackImage: View {
    var imageRes: Int
    var contentDescription: String?
    var elevation: CGFloat = 0

    var body: some View {
        JetsnackSurfaceView(shape: CircleShape, elevation: elevation) {
            // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // AsyncImage(model = ImageRequest.Builder(LocalContext.current)
            //                 .data(imageRes)
            //                 .crossfade(true)
            //                 .build(), placeholder = debugPlaceholder(debugPreview = R.drawable.placeholder), contentDescription = contentDescription, contentScale = ContentScale.Crop)
            EmptyView()
        }
    }
}


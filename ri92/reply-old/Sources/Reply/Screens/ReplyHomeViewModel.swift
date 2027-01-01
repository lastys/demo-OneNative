import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `ReplyHomeViewModel` (app/src/main/java/com/example/reply/ui/ReplyHomeViewModel.kt).
final class ReplyHomeViewModel: ObservableObject {
    private let emailsRepository: any EmailsRepository
    @Published private(set) var uiState: ReplyHomeUIState = ReplyHomeUIState(loading: true)

    init(emailsRepository: any EmailsRepository) {
        self.emailsRepository = emailsRepository
        observeEmails()
    }

    // TODO(OneNative): `observeEmails` was not translated — the member call `.catch(…)` on `Flow<List<Email>>` isn't in the supported subset. The Kotlin it came from:
    //   private fun observeEmails() {
    //           viewModelScope.launch {
    //               emailsRepository.getAllEmails()
    //                   .catch { ex ->
    //                       _uiState.value = ReplyHomeUIState(error = ex.message)
    //                   }
    //                   .collect { emails ->
    //                       // We set first email selected by default for first App launch in large-screens
    //                       _uiState.value = ReplyHomeUIState(
    //                           emails = emails,
    //                           openedEmail = emails.first(),
    //                       )
    //                   }
    //           }
    //       }
    private func observeEmails() {
        fatalError("TODO: port observeEmails from Kotlin")
    }

    // TODO(OneNative): `setOpenedEmail` was not translated — the member call `.find(…)` on `List<Email>` isn't in the supported subset. The Kotlin it came from:
    //   fun setOpenedEmail(emailId: Long, contentType: ReplyContentType) {
    //           /**
    //            * We only set isDetailOnlyOpen to true when it's only single pane layout
    //            */
    //           val email = uiState.value.emails.find { it.id == emailId }
    //           _uiState.value = _uiState.value.copy(
    //               openedEmail = email,
    //               isDetailOnlyOpen = contentType == ReplyContentType.SINGLE_PANE,
    //           )
    //       }
    func setOpenedEmail(_ emailId: Int64, _ contentType: ReplyContentType) {
        fatalError("TODO: port setOpenedEmail from Kotlin")
    }

    // TODO(OneNative): `toggleSelectedEmail` was not translated — the member call `.minus(…)` on `Set<Long>` isn't in the supported subset. The Kotlin it came from:
    //   fun toggleSelectedEmail(emailId: Long) {
    //           val currentSelection = uiState.value.selectedEmails
    //           _uiState.value = _uiState.value.copy(
    //               selectedEmails = if (currentSelection.contains(emailId))
    //                   currentSelection.minus(emailId) else currentSelection.plus(emailId),
    //           )
    //       }
    func toggleSelectedEmail(_ emailId: Int64) {
        fatalError("TODO: port toggleSelectedEmail from Kotlin")
    }

    // TODO(OneNative): `closeDetailScreen` was not translated — the member call `.first(…)` on `List<Email>` isn't in the supported subset. The Kotlin it came from:
    //   fun closeDetailScreen() {
    //           _uiState.value = _uiState
    //               .value.copy(
    //                   isDetailOnlyOpen = false,
    //                   openedEmail = _uiState.value.emails.first(),
    //               )
    //       }
    func closeDetailScreen() {
        fatalError("TODO: port closeDetailScreen from Kotlin")
    }
}

extension ReplyHomeViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> ReplyHomeViewModel {
        ReplyHomeViewModel(emailsRepository: AppDependencies.emailsRepository)
    }
}

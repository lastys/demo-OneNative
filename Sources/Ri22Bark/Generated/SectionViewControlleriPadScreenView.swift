import SwiftUI
import RxDataSources
import RxRelay
import RxSwift

struct SectionViewControlleriPadScreenView: View {
    @State var disposeBag = DisposeBag()
    @StateObject var viewModel = SectionViewModel.make()
    @State var snackbar = SnackbarHostState()
    @State var tableViewSelected = PublishRelay<Any?>()
    @State var tableViewSections: [SectionModel<Any?, Any?>] = []
    @Binding var onBack: () -> ()
    // declined (no iOS form): `String`
    // @Binding var navigate: (String) -> ()

    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                ZStack {
                    VStack(alignment: .leading, spacing: 0) {
                        List {
                            Group {
                                ForEach(Array(tableViewSections.enumerated()), id: \.offset) { (_, section) in
                                    // declined (no iOS form): `String`
                                    // let header = section.model as? String
                                    // declined (no iOS form): `header`
                                    // if let header, !header.isEmpty {
                                    // Text(header)
                                    // .padding(16)
                                    // .font(.subheadline)
                                    // }
                                    ForEach(Array(section.items.enumerated()), id: \.offset) { (_, item) in
                                        ZStack(alignment: .topLeading) {
                                            tableViewRow_SectionViewControlleriPadScreen(item: item)
                                        }
                                            .onTapGesture { tableViewSelected.accept(item)  }
                                    }
                                }
                            }
                            .listRowInsets(EdgeInsets())
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                        }
                        .listStyle(.plain)
                            .frame(maxHeight: .infinity)
                            .frame(maxWidth: .infinity)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .safeAreaInset(edge: .top, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        HStack(alignment: .top, spacing: 0) {
                            Text("")
                        }
                            .padding(.horizontal, 12)
                        Spacer()
                    }
                        .frame(height: 64)
                        .padding(.horizontal, 4)
                        .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
                }
                SnackbarHost(hostState: snackbar)
            }
        }
            .task {
                let output = viewModel.transform(input: SectionViewModel.Input())
        output.items.asObservable().subscribe(onNext: { tableViewSections = $0.map { section in SectionModel<Any?, Any?>(model: section.model, items: section.items.map { $0 as Any? }) } }).disposed(by: disposeBag)
            }
    }
}

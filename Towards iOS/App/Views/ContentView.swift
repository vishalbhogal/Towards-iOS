//
//  ContentView.swift
//  Towards iOS
//
//  Created by Vishal Bhogal on 11/11/26.
//

import SwiftUI

enum LoadState {
    case loading
    case loaded([Lesson])
    case error(String)
}

struct ContentView: View {
    @State private var viewModel: LessonCatalogViewable
    init(viewModel: LessonCatalogViewable) {
        self.viewModel = viewModel
    }
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 0) {
                    CardView()
                        .padding(.bottom, 24)

                    switch viewModel.loadState {
                    case .loading:
                        ProgressView()
                            .tint(Color.ink)
                            .padding(.vertical, 24)

                    case .loaded(let lessons):
                        ForEach(lessons) { lessonValue in
                            NavigationLink(value: lessonValue) {
                                HStack(alignment: .center, spacing: 16) {
                                    Text(lessonValue.number.formatted(.number.precision(.integerLength(2))))
                                        .foregroundStyle(.ink)
                                        .font(.spRowNumber)
                                        .frame(width: 36, alignment: .leading)
                                    VStack(alignment: .leading) {
                                        Text(lessonValue.title)
                                            .font(.spButton)
                                            .foregroundStyle(.ink)
                                            .padding(.bottom, 2)

                                        Text(lessonValue.meta)
                                            .foregroundStyle(.muted)
                                            .font(.spSubhead)
                                    }
                                }
                                .padding(.vertical, 16)
                                .padding(.horizontal, 20)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .contentShape(Rectangle())
                                .background(Color.paper)
                            }
                            .buttonStyle(.plain)

                            if lessonValue.id != lessons.last?.id {
                                Rectangle()
                                    .fill(Color.line)
                                    .frame(height: 1)
                                    .padding(.horizontal, 20)
                            }
                        }

                    case .error(let error):
                        Text(error)
                            .foregroundStyle(Color.signalText)
                            .padding(20)
                    }
                }
            }
            .background(Color.paper.ignoresSafeArea())
            .navigationTitle("All Lessons")
            .toolbarBackground(Color.paper, for: .navigationBar)
            .navigationDestination(for: Lesson.self) { lesson in
                destination(for: lesson)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.paper.ignoresSafeArea())
            }
            .task {
                await viewModel.getLessons()
            }
        }
    }

    /// Picks the screen each lesson row opens.
    @ViewBuilder
    private func destination(for lesson: Lesson) -> some View {
        switch lesson.number {
        // Add one case per lesson screen as you build them, e.g.
        // case 1: ViewsAndModifiersView(lesson: lesson)
        case 2: CardView()   // Stacks and layout demo
        default: CardView()  // placeholder until that lesson's screen exists
        }
    }
}

struct CardView: View {
    var body: some View {
            VStack(spacing: 22) {
                HStack {
                    Text("Try it")
                        .font(.spRowNumber)
                        .foregroundStyle(Color.cardText)

                    Spacer()
                    Text("HStack")
                        .font(.spHeadline)
                        .foregroundStyle(Color.cardText)
                        .padding(10)
                        .background(Color.cardTrack)
                        .cornerRadius(24)
                }

                HStack {
                    Text("HStack")
                        .font(.spHeadline)
                        .foregroundStyle(Color.cardInk) // Dark text on the white pill
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(
                            Capsule()
                                .fill(Color.cardText)
                        )

                    Text("VStack")
                        .font(.spHeadline)
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(Color.cardMuted)
                        .padding(.vertical, 12)

                    Text("ZStack")
                        .font(.spHeadline)
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(Color.cardMuted)
                        .padding(.vertical, 12)
                }
                .padding(4) // Gap between the track and the white pill
                .background(
                    Capsule()
                        .fill(Color.cardTrack)
                )

                HStack(spacing: 12) {
                    Rectangle()
                        .fill(Color.cardText)
                        .frame(width: 56, height: 56)
                        .cornerRadius(8)
                    
                    Rectangle()
                        .fill(Color.signal)
                        .frame(width: 56, height: 56)
                        .cornerRadius(8)
                    
                    Rectangle()
                        .fill(Color.muted)
                        .frame(width: 56, height: 56)
                        .cornerRadius(8)
                }
                .padding(12)
                .frame(maxWidth: .infinity)
                .frame(height: 210)
                .background(Color.cardInset)
                .cornerRadius(16)

                Text("HStack places children side by side, left to right.")
                    .lineLimit(nil)
                    .font(.spHeadline)
                    .foregroundStyle(Color.cardMuted)

            }
            .padding(22)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 24))
            .padding(.horizontal, 20)
    }
}

#Preview {
    ContentView(viewModel: LessonCatalogViewModel(service: LessonCatalogService()))
}

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            WantTennisView()
                .tabItem {
                    Label("想发言", systemImage: "sportscourt")
                }

            GoPlayView()
                .tabItem {
                    Label("去打球", systemImage: "list.bullet.rectangle")
                }

            FriendsView()
                .tabItem {
                    Label("球友", systemImage: "person.2")
                }

            MeView()
                .tabItem {
                    Label("我", systemImage: "person.crop.circle")
                }
        }
    }
}

#Preview {
    ContentView()
}

struct WelcomeView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("欢迎使用")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("want_tennis")
                .font(.title3)
                .foregroundColor(.secondary)
        }
        .padding()
    }
}

struct FriendsView: View {
    private let friendUsers = FriendUser.seedData
    private let chatThreads = ChatThread.seedData

    var body: some View {
        NavigationView {
            List {
                NavigationLink(destination: FollowingListView(users: friendUsers)) {
                    Label("关注列表", systemImage: "star")
                }

                NavigationLink(destination: ChatListView(threads: chatThreads)) {
                    Label("聊天列表", systemImage: "message")
                }
            }
            .navigationTitle("球友")
        }
    }
}

struct FollowingListView: View {
    let users: [FriendUser]

    var body: some View {
        List(users) { user in
            HStack(spacing: 12) {
                Circle()
                    .fill(
                        LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .frame(width: 40, height: 40)
                    .overlay {
                        Text(String(user.name.prefix(1)))
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                    }

                VStack(alignment: .leading, spacing: 3) {
                    Text(user.name)
                        .fontWeight(.semibold)
                    Text("水平 \(user.level) · \(user.city)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Text("已关注")
                    .font(.caption)
                    .foregroundStyle(.green)
            }
            .padding(.vertical, 4)
        }
        .navigationTitle("关注列表")
    }
}

struct ChatListView: View {
    let threads: [ChatThread]

    var body: some View {
        List(threads) { thread in
            NavigationLink(destination: ChatDetailView(thread: thread)) {
                HStack(spacing: 12) {
                    Circle()
                        .fill(
                            LinearGradient(colors: [.orange, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                        .frame(width: 42, height: 42)
                        .overlay {
                            Text(String(thread.friendName.prefix(1)))
                                .foregroundColor(.white)
                                .fontWeight(.bold)
                        }

                    VStack(alignment: .leading, spacing: 4) {
                        Text(thread.friendName)
                            .fontWeight(.semibold)
                        Text(thread.messages.last?.text ?? "")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                    Spacer()
                    VStack(alignment: .trailing, spacing: 6) {
                        Text(thread.lastTime)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                        if thread.unreadCount > 0 {
                            Text("\(thread.unreadCount)")
                                .font(.caption2)
                                .foregroundColor(.white)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(Color.red)
                                .clipShape(Capsule())
                        }
                    }
                }
                .padding(.vertical, 4)
            }
        }
        .navigationTitle("聊天列表")
    }
}

struct ChatDetailView: View {
    let thread: ChatThread

    var body: some View {
        List(thread.messages) { message in
            HStack {
                if message.isMe { Spacer() }
                Text(message.text)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(message.isMe ? Color.blue.opacity(0.2) : Color.gray.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                if !message.isMe { Spacer() }
            }
            .listRowSeparator(.hidden)
            .listRowInsets(EdgeInsets(top: 4, leading: 12, bottom: 4, trailing: 12))
        }
        .listStyle(.plain)
        .navigationTitle(thread.friendName)
    }
}

struct FriendUser: Identifiable {
    let id = UUID()
    let name: String
    let level: String
    let city: String

    static let seedData: [FriendUser] = [
        FriendUser(name: "阿泽", level: "2.5", city: "北京朝阳"),
        FriendUser(name: "Mia", level: "3.0", city: "北京海淀"),
        FriendUser(name: "Leo", level: "3.5", city: "北京通州"),
        FriendUser(name: "小林", level: "2.5-3.0", city: "北京丰台"),
        FriendUser(name: "安然", level: "3.0-3.5", city: "北京西城")
    ]
}

struct ChatThread: Identifiable {
    let id = UUID()
    let friendName: String
    let lastTime: String
    let unreadCount: Int
    let messages: [ChatMessage]

    static let seedData: [ChatThread] = [
        ChatThread(
            friendName: "阿泽",
            lastTime: "09:20",
            unreadCount: 1,
            messages: [
                ChatMessage(isMe: false, text: "今晚朝阳约一局吗？"),
                ChatMessage(isMe: true, text: "可以，19:30我到。"),
                ChatMessage(isMe: false, text: "好，我先去占场。")
            ]
        ),
        ChatThread(
            friendName: "Mia",
            lastTime: "昨天",
            unreadCount: 0,
            messages: [
                ChatMessage(isMe: true, text: "你最近发球练得怎么样？"),
                ChatMessage(isMe: false, text: "上旋稳定多了，周末一起练？"),
                ChatMessage(isMe: true, text: "行，我带新球。")
            ]
        ),
        ChatThread(
            friendName: "Leo",
            lastTime: "周日",
            unreadCount: 2,
            messages: [
                ChatMessage(isMe: false, text: "我在望京这边新发现一个场地。"),
                ChatMessage(isMe: true, text: "不错，费用大概多少？"),
                ChatMessage(isMe: false, text: "工作日100，周末120。")
            ]
        )
    ]
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let isMe: Bool
    let text: String
}

struct WantTennisView: View {
    @State private var inputText = ""
    @State private var floatingWishes: [FloatingWish] = []
    @State private var canvasWidth: CGFloat = UIScreen.main.bounds.width
    @State private var selectedProfile = UserProfile.randomProfile()
    @State private var isShowingProfile = false
    private let autoMessageTimer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()
    private let fakeMessages = [
        "想打球啦，来一局！",
        "今天发球手感不错",
        "约个傍晚场打网球",
        "刚练完反手，开心！",
        "有人想双打吗？",
        "希望今天别下雨，想去打球",
        "想练练截击和步伐",
        "这周末一起去球场吧",
        "打球后整个人都轻松了",
        "想把正手稳定性再提一提",
        "今天也要快乐挥拍",
        "来点网球搭子，一起坚持"
    ]

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                USOpenHardCourtBackground()
                .ignoresSafeArea()

                GeometryReader { proxy in
                    ZStack {
                        VStack {
                            Text("点击消息气泡可查看用户资料")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.9))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.black.opacity(0.3))
                                .clipShape(Capsule())
                                .padding(.top, 12)
                            Spacer()
                        }
                        .allowsHitTesting(false)

                        ForEach(floatingWishes) { wish in
                            FloatingWishView(wish: wish, height: proxy.size.height) {
                                selectedProfile = wish.authorProfile
                                isShowingProfile = true
                            } onFinished: {
                                floatingWishes.removeAll { $0.id == wish.id }
                            }
                        }
                    }
                    .onAppear {
                        canvasWidth = proxy.size.width
                    }
                    .onChange(of: proxy.size.width) { width in
                        canvasWidth = width
                    }
                }
            }

            HStack(spacing: 10) {
                TextField("输入你现在想说的话...", text: $inputText)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit {
                        addWish()
                    }

                Button("发送") {
                    addWish()
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .background(.ultraThinMaterial)
        }
        .onReceive(autoMessageTimer) { _ in
            addAutoWish()
        }
        .sheet(isPresented: $isShowingProfile) {
            UserProfileView(profile: selectedProfile, title: "球友资料")
        }
    }

    private func addWish() {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }

        inputText = ""
        addFloatingWish(text: text)
    }

    private func addAutoWish() {
        guard let message = fakeMessages.randomElement() else { return }
        addFloatingWish(text: message)
    }

    private func addFloatingWish(text: String) {
        let wish = FloatingWish(
            text: text,
            xPosition: .random(in: 70...max(70, canvasWidth - 70)),
            style: .randomStyle(),
            authorProfile: UserProfile.randomProfile()
        )
        floatingWishes.append(wish)
    }
}

struct USOpenHardCourtBackground: View {
    private let usOpenCourtImageURL = URL(string: "https://upload.wikimedia.org/wikipedia/commons/7/7d/Arthur_Ashe_Stadium_%28US_Open%29.jpg")

    var body: some View {
        ZStack {
            AsyncImage(url: usOpenCourtImageURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                default:
                    hardCourtFallback
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            Color.black.opacity(0.25)
        }
    }

    private var hardCourtFallback: some View {
        GeometryReader { proxy in
            let width = proxy.size.width
            let height = proxy.size.height
            let courtWidth = width * 0.82
            let courtHeight = min(height * 0.78, courtWidth * 2.05)
            let x = (width - courtWidth) / 2
            let y = (height - courtHeight) / 2

            ZStack {
                LinearGradient(
                    colors: [Color(red: 0.05, green: 0.16, blue: 0.42), Color(red: 0.03, green: 0.11, blue: 0.33)],
                    startPoint: .top,
                    endPoint: .bottom
                )

                Rectangle()
                    .fill(Color(red: 0.04, green: 0.40, blue: 0.80))
                    .frame(width: courtWidth, height: courtHeight)
                    .position(x: width / 2, y: height / 2)

                Path { path in
                    let centerX = x + courtWidth / 2
                    let centerY = y + courtHeight / 2
                    let singleSide = courtWidth * 0.78
                    let singleX = x + (courtWidth - singleSide) / 2
                    let serviceY1 = y + courtHeight * 0.30
                    let serviceY2 = y + courtHeight * 0.70

                    path.addRect(CGRect(x: x, y: y, width: courtWidth, height: courtHeight))
                    path.move(to: CGPoint(x: x, y: centerY))
                    path.addLine(to: CGPoint(x: x + courtWidth, y: centerY))
                    path.move(to: CGPoint(x: centerX, y: serviceY1))
                    path.addLine(to: CGPoint(x: centerX, y: serviceY2))
                    path.addRect(CGRect(x: singleX, y: y, width: singleSide, height: courtHeight))
                    path.move(to: CGPoint(x: x, y: serviceY1))
                    path.addLine(to: CGPoint(x: x + courtWidth, y: serviceY1))
                    path.move(to: CGPoint(x: x, y: serviceY2))
                    path.addLine(to: CGPoint(x: x + courtWidth, y: serviceY2))
                }
                .stroke(.white.opacity(0.96), lineWidth: max(2, courtWidth * 0.009))
            }
        }
    }
}

struct FloatingWish: Identifiable {
    let id = UUID()
    let text: String
    let xPosition: CGFloat
    let style: WishStyle
    let authorProfile: UserProfile
}

struct WishStyle {
    let gradient: LinearGradient
    let textColor: Color

    static func randomStyle() -> WishStyle {
        let hue1 = Double.random(in: 0...1)
        let hue2 = (hue1 + Double.random(in: 0.08...0.28)).truncatingRemainder(dividingBy: 1)
        let c1 = Color(hue: hue1, saturation: 0.85, brightness: 0.95)
        let c2 = Color(hue: hue2, saturation: 0.90, brightness: 0.90)
        let textColor: Color = Bool.random() ? .white : .black

        return WishStyle(
            gradient: LinearGradient(colors: [c1, c2], startPoint: .leading, endPoint: .trailing),
            textColor: textColor
        )
    }
}

struct FloatingWishView: View {
    let wish: FloatingWish
    let height: CGFloat
    let onTap: () -> Void
    var onFinished: (() -> Void)? = nil
    @State private var progress: CGFloat = 0
    @State private var lastTick = Date()
    @State private var isHovering = false
    @State private var hasFinished = false

    private let duration: TimeInterval = 5.0
    private let ticker = Timer.publish(every: 1.0 / 30.0, on: .main, in: .common).autoconnect()

    var body: some View {
        Button {
            onTap()
        } label: {
            Text(wish.text)
                .font(.headline)
                .foregroundColor(wish.style.textColor)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(wish.style.gradient)
                .clipShape(Capsule())
                .shadow(color: .black.opacity(0.25), radius: 10, y: 4)
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .position(x: wish.xPosition, y: currentY)
        .opacity(Double(max(CGFloat(0), CGFloat(1) - progress * CGFloat(1.1))))
        .onAppear {
            lastTick = Date()
        }
        .onReceive(ticker) { now in
            guard !hasFinished else { return }
            let delta = now.timeIntervalSince(lastTick)
            lastTick = now
            guard !isHovering else { return }
            guard delta > 0 else { return }

            let step = CGFloat(delta / duration)
            progress = min(1, progress + step)
            if progress >= 1 {
                hasFinished = true
                onFinished?()
            }
        }
        .onHover { hovering in
            isHovering = hovering
        }
    }

    private var currentY: CGFloat {
        let startY = max(40, height - 50)
        let endY: CGFloat = -20
        return startY + (endY - startY) * progress
    }
}

struct GoPlayView: View {
    @State private var events: [PlayEvent] = PlayEvent.seedData
    @State private var isPresentingAddSheet = false

    var body: some View {
        NavigationView {
            List {
                Section {
                    NavigationLink(destination: MyCreatedEventsView(events: $events)) {
                        HStack {
                            Label("我创建的", systemImage: "person.crop.circle.badge.plus")
                            Spacer()
                            Text("\(events.filter { $0.isCreatedByMe }.count)")
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                Section("全部约球") {
                    ForEach($events) { $event in
                        NavigationLink(destination: PlayEventDetailView(event: $event)) {
                            PlayEventListRow(event: event)
                        }
                    }
                }
            }
            .navigationTitle("去打球")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        isPresentingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("新增约球")
                }
            }
            .sheet(isPresented: $isPresentingAddSheet) {
                AddPlayEventView { newEvent in
                    events.insert(newEvent, at: 0)
                }
            }
        }
    }
}

struct PlayEvent: Identifiable {
    let id: UUID
    let time: String
    let location: String
    let capacity: Int
    var participants: [EventParticipant]
    var pendingApplicants: [EventParticipant]
    var hasAppliedByMe: Bool
    let fee: String
    let level: String
    let isCreatedByMe: Bool

    var playersDisplay: String {
        "\(participants.count)/\(capacity)"
    }

    static let seedData: [PlayEvent] = [
        .build(time: "2026-06-10 19:00", location: "北京朝阳金盏网球中心", playersText: "1/4", fee: "100元", level: "2.5-3.0", isCreatedByMe: true),
        .build(time: "2026-06-11 20:00", location: "北京朝阳青年路网球场", playersText: "2/4", fee: "80元", level: "2.5", isCreatedByMe: true),
        .build(time: "2026-06-12 18:30", location: "北京海淀五道口网球馆", playersText: "3/4", fee: "120元", level: "3.0", isCreatedByMe: true),
        .build(time: "2026-06-13 09:30", location: "北京朝阳奥森南园网球场", playersText: "1/4", fee: "90元", level: "2.5-3.0"),
        .build(time: "2026-06-14 10:00", location: "北京朝阳团结湖网球场", playersText: "2/4", fee: "100元", level: "2.5"),
        .build(time: "2026-06-15 19:30", location: "北京通州运河公园网球场", playersText: "1/4", fee: "70元", level: "2.0-2.5"),
        .build(time: "2026-06-16 20:30", location: "北京丰台丽泽体育公园网球场", playersText: "3/4", fee: "110元", level: "3.0-3.5"),
        .build(time: "2026-06-17 18:00", location: "北京朝阳三里屯网球场", playersText: "1/4", fee: "130元", level: "3.0"),
        .build(time: "2026-06-18 19:00", location: "北京西城月坛体育中心网球场", playersText: "2/4", fee: "95元", level: "2.5-3.0"),
        .build(time: "2026-06-19 19:30", location: "北京朝阳望京网球中心", playersText: "1/4", fee: "100元", level: "2.5")
    ]

    static func build(time: String, location: String, playersText: String, fee: String, level: String, isCreatedByMe: Bool = false) -> PlayEvent {
        let (current, capacity) = parsePlayers(playersText)
        return PlayEvent(
            id: UUID(),
            time: time,
            location: location,
            capacity: capacity,
            participants: (0..<current).map { _ in EventParticipant(profile: UserProfile.randomProfile()) },
            pendingApplicants: [],
            hasAppliedByMe: false,
            fee: fee,
            level: level,
            isCreatedByMe: isCreatedByMe
        )
    }

    private static func parsePlayers(_ playersText: String) -> (Int, Int) {
        let parts = playersText.split(separator: "/")
        guard parts.count == 2,
              let current = Int(parts[0]),
              let capacity = Int(parts[1]),
              capacity > 0 else {
            return (1, 4)
        }
        return (max(0, min(current, capacity)), capacity)
    }
}

struct EventParticipant: Identifiable {
    let id = UUID()
    let profile: UserProfile
}

struct PlayEventListRow: View {
    let event: PlayEvent

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(event.time)
                    .font(.headline)
                Spacer()
                Text(event.playersDisplay)
                    .font(.subheadline)
                    .foregroundStyle(.blue)
            }

            Text(event.location)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack(spacing: 14) {
                Label(event.fee, systemImage: "yensign.circle")
                Label("级别 \(event.level)", systemImage: "chart.bar")
            }
            .font(.footnote)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 6)
    }
}

struct PlayEventCardView: View {
    let event: PlayEvent
    let onTapParticipant: (UserProfile) -> Void
    var onApply: (() -> Void)? = nil
    var onOpenDetail: (() -> Void)? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(event.time)
                        .font(.headline)
                    Spacer()
                    Text(event.playersDisplay)
                        .font(.subheadline)
                        .foregroundStyle(.blue)
                }

                Text(event.location)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 14) {
                    Label(event.fee, systemImage: "yensign.circle")
                    Label("级别 \(event.level)", systemImage: "chart.bar")
                }
                .font(.footnote)
                .foregroundStyle(.secondary)

                if let onOpenDetail = onOpenDetail {
                    HStack {
                        Spacer()
                        Button("查看详情") {
                            onOpenDetail()
                        }
                        .font(.footnote)
                        .buttonStyle(.bordered)
                    }
                }
            }
            .padding(.vertical, 6)

            if !event.participants.isEmpty {
                VStack(alignment: .leading, spacing: 6) {
                    Text("已加入用户")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(event.participants) { participant in
                                Button(participant.profile.name) {
                                    onTapParticipant(participant.profile)
                                }
                                .font(.caption)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.blue.opacity(0.12))
                                .clipShape(Capsule())
                            }
                        }
                    }
                }
            }

            if let onApply = onApply {
                HStack {
                    Button(action: onApply) {
                        Text(applyButtonTitle)
                            .font(.footnote)
                            .fontWeight(.semibold)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(isApplyDisabled)
                    Spacer()
                }
            }
        }
    }

    private var isApplyDisabled: Bool {
        event.participants.count + event.pendingApplicants.count >= event.capacity || event.hasAppliedByMe
    }

    private var applyButtonTitle: String {
        if event.hasAppliedByMe {
            return "已申请"
        }
        if event.participants.count + event.pendingApplicants.count >= event.capacity {
            return "名额已满"
        }
        return "申请加入"
    }
}

struct PlayEventDetailView: View {
    @Binding var event: PlayEvent
    @State private var selectedProfile = UserProfile.randomProfile()
    @State private var isShowingProfile = false

    var body: some View {
        Form {
            Section("时间") {
                DetailRow(title: "时间", value: event.time)
            }

            Section("地点与人数") {
                DetailRow(title: "位置", value: event.location)
                DetailRow(title: "人数", value: event.playersDisplay)
            }

            Section("费用与级别") {
                DetailRow(title: "费用", value: event.fee)
                DetailRow(title: "级别", value: event.level)
            }

            Section {
                Button(applyButtonTitle) {
                    applyToEvent()
                }
                .disabled(isApplyDisabled)
            }

            if event.isCreatedByMe {
                Section("申请列表") {
                    if event.pendingApplicants.isEmpty {
                        Text("暂无申请")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(event.pendingApplicants) { applicant in
                            Button(applicant.profile.name) {
                                selectedProfile = applicant.profile
                                isShowingProfile = true
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }

            Section("已加入用户") {
                if event.participants.isEmpty {
                    Text("暂无用户")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(event.participants) { participant in
                        Button(participant.profile.name) {
                            selectedProfile = participant.profile
                            isShowingProfile = true
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .navigationTitle("约球详情")
        .sheet(isPresented: $isShowingProfile) {
            UserProfileView(profile: selectedProfile, title: "球友资料")
        }
    }

    private var isApplyDisabled: Bool {
        event.hasAppliedByMe || event.participants.count + event.pendingApplicants.count >= event.capacity
    }

    private var applyButtonTitle: String {
        if event.hasAppliedByMe {
            return "已申请"
        }
        if event.participants.count + event.pendingApplicants.count >= event.capacity {
            return "名额已满"
        }
        return "申请加入"
    }

    private func applyToEvent() {
        guard !isApplyDisabled else { return }
        event.pendingApplicants.append(EventParticipant(profile: UserProfile.randomProfile()))
        event.hasAppliedByMe = true
    }
}

struct DetailRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack(alignment: .top) {
            Text(title)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .multilineTextAlignment(.trailing)
        }
    }
}

struct AddPlayEventView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var dateTime = Date()
    @State private var location = ""
    @State private var players = ""
    @State private var fee = ""
    @State private var level = ""

    let onAdd: (PlayEvent) -> Void

    var body: some View {
        NavigationView {
            Form {
                Section("填写约球信息") {
                    DatePicker("去打球时间", selection: $dateTime, displayedComponents: [.date, .hourAndMinute])
                    TextField("位置（如 北京朝阳xxx球场）", text: $location)
                    TextField("人数（如 1/4）", text: $players)
                    TextField("费用（如 100元）", text: $fee)
                    TextField("级别（如 2.5-3.0 或 2.5）", text: $level)
                }
            }
            .navigationTitle("新增去打球")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("保存") {
                        let newEvent = PlayEvent.build(
                            time: Self.timeFormatter.string(from: dateTime),
                            location: location.trimmingCharacters(in: .whitespacesAndNewlines),
                            playersText: players.trimmingCharacters(in: .whitespacesAndNewlines),
                            fee: fee.trimmingCharacters(in: .whitespacesAndNewlines),
                            level: level.trimmingCharacters(in: .whitespacesAndNewlines),
                            isCreatedByMe: true
                        )
                        onAdd(newEvent)
                        dismiss()
                    }
                    .disabled(!isValidInput)
                }
            }
        }
    }

    private var isValidInput: Bool {
        !location.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !players.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !fee.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !level.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private static let timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        return formatter
    }()
}

struct MyCreatedEventsView: View {
    @Binding var events: [PlayEvent]
    @State private var selectedProfile = UserProfile.randomProfile()
    @State private var isShowingProfile = false

    var body: some View {
        List {
            ForEach(createdEventIDs, id: \.self) { id in
                if let event = events.first(where: { $0.id == id }) {
                    NavigationLink(destination: ManageCreatedEventView(event: bindingForEvent(id))) {
                        PlayEventCardView(event: event) { profile in
                            selectedProfile = profile
                            isShowingProfile = true
                        }
                    }
                }
            }
        }
        .navigationTitle("我创建的")
        .sheet(isPresented: $isShowingProfile) {
            UserProfileView(profile: selectedProfile, title: "球友资料")
        }
    }

    private var createdEventIDs: [UUID] {
        events.filter { $0.isCreatedByMe }.map { $0.id }
    }

    private func bindingForEvent(_ id: UUID) -> Binding<PlayEvent> {
        guard let idx = events.firstIndex(where: { $0.id == id }) else {
            fatalError("找不到对应活动")
        }
        return $events[idx]
    }
}

struct ManageCreatedEventView: View {
    @Binding var event: PlayEvent
    @State private var selectedProfile = UserProfile.randomProfile()
    @State private var isShowingProfile = false

    var body: some View {
        Form {
            Section("活动信息") {
                DetailRow(title: "时间", value: event.time)
                DetailRow(title: "地点", value: event.location)
                DetailRow(title: "人数", value: event.playersDisplay)
                DetailRow(title: "费用", value: event.fee)
                DetailRow(title: "级别", value: event.level)
            }

            Section("申请列表") {
                if event.pendingApplicants.isEmpty {
                    Text("暂无申请")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(event.pendingApplicants) { applicant in
                        HStack {
                            Button(applicant.profile.name) {
                                selectedProfile = applicant.profile
                                isShowingProfile = true
                            }
                            .buttonStyle(.plain)

                            Spacer()

                            Button("通过") {
                                approve(applicant)
                            }
                            .buttonStyle(.borderedProminent)
                            .disabled(event.participants.count >= event.capacity)
                        }
                    }
                }
            }

            Section("已加入用户") {
                if event.participants.isEmpty {
                    Text("暂无用户")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(event.participants) { participant in
                        Button(participant.profile.name) {
                            selectedProfile = participant.profile
                            isShowingProfile = true
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .navigationTitle("管理申请")
        .sheet(isPresented: $isShowingProfile) {
            UserProfileView(profile: selectedProfile, title: "球友资料")
        }
    }

    private func approve(_ applicant: EventParticipant) {
        guard event.participants.count < event.capacity else { return }
        event.pendingApplicants.removeAll { $0.id == applicant.id }
        event.participants.append(applicant)
    }
}

struct MeView: View {
    @State private var profile = UserProfile.randomProfile()
    @State private var draftProfile = UserProfile.randomProfile()
    @State private var isPresentingEditor = false

    var body: some View {
        NavigationView {
            Form {
                Section {
                    VStack(spacing: 10) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.orange, Color.pink],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 84, height: 84)

                            Text(profile.avatarText)
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.white)
                        }

                        Text(profile.name)
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }

                Section("基础信息") {
                    DetailRow(title: "性别", value: profile.gender)
                    DetailRow(title: "网球水平", value: profile.level)
                    DetailRow(
                        title: "出生日期/年龄",
                        value: "\(Self.dateFormatter.string(from: profile.birthDate))（\(profile.age)岁）"
                    )
                    DetailRow(title: "第一次打球", value: Self.dateFormatter.string(from: profile.firstPlayDate))
                    DetailRow(title: "球龄", value: "\(profile.playYears)年")
                    DetailRow(title: "实际投入时间", value: profile.practiceTime)
                    DetailRow(title: "常用球拍", value: profile.rackets.joined(separator: "、"))
                }

                Section("打球方式") {
                    DetailRow(title: "正手", value: profile.forehandStyles.joined(separator: "、"))
                    DetailRow(title: "反手", value: profile.backhandStyles.joined(separator: "、"))
                    DetailRow(title: "发球", value: profile.serveStyles.joined(separator: "、"))
                }

            }
            .navigationTitle("我")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("编辑") {
                        draftProfile = profile
                        isPresentingEditor = true
                    }
                }
            }
            .sheet(isPresented: $isPresentingEditor) {
                EditProfileView(profile: $draftProfile) {
                    profile = draftProfile
                }
            }
        }
    }

    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()
}

struct UserProfileView: View {
    let profile: UserProfile
    var title: String = "用户资料"

    var body: some View {
        NavigationView {
            Form {
                Section {
                    VStack(spacing: 10) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.orange, Color.pink],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 84, height: 84)
                            Text(profile.avatarText)
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.white)
                        }

                        Text(profile.name)
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }

                Section("基础信息") {
                    DetailRow(title: "性别", value: profile.gender)
                    DetailRow(title: "网球水平", value: profile.level)
                    DetailRow(
                        title: "出生日期/年龄",
                        value: "\(Self.dateFormatter.string(from: profile.birthDate))（\(profile.age)岁）"
                    )
                    DetailRow(title: "第一次打球", value: Self.dateFormatter.string(from: profile.firstPlayDate))
                    DetailRow(title: "球龄", value: "\(profile.playYears)年")
                    DetailRow(title: "实际投入时间", value: profile.practiceTime)
                    DetailRow(title: "常用球拍", value: profile.rackets.joined(separator: "、"))
                }

                Section("打球方式") {
                    DetailRow(title: "正手", value: profile.forehandStyles.joined(separator: "、"))
                    DetailRow(title: "反手", value: profile.backhandStyles.joined(separator: "、"))
                    DetailRow(title: "发球", value: profile.serveStyles.joined(separator: "、"))
                }
            }
            .navigationTitle(title)
        }
    }

    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()
}

struct UserProfile {
    var name: String
    var gender: String
    var level: String
    var birthDate: Date
    var firstPlayDate: Date
    var practiceTime: String
    var rackets: [String]
    var forehandStyles: [String]
    var backhandStyles: [String]
    var serveStyles: [String]

    var age: Int {
        max(0, Calendar.current.dateComponents([.year], from: birthDate, to: Date()).year ?? 0)
    }

    var playYears: Int {
        max(0, Calendar.current.dateComponents([.year], from: firstPlayDate, to: Date()).year ?? 0)
    }

    var avatarText: String {
        String(name.prefix(1))
    }

    static func randomProfile() -> UserProfile {
        let names = ["小王", "阿泽", "小林", "子涵", "Mia", "Leo", "Kimi", "安然"]
        let genders = ["男", "女"]
        let levels = ["2.5", "3.0", "3.5", "2.5-3.0", "3.0-3.5"]
        let practiceTimes = ["每周2小时", "每周4小时", "每周6小时", "每周8小时", "每周10小时"]
        let rackets = ["Wilson Blade", "Babolat Pure Drive", "Head Speed MP", "Yonex EZONE 98", "Tecnifibre T-Fight"]
        let forehandPool = ["平击", "上旋", "月亮球", "放短", "切削"]
        let backhandPool = ["单反", "双反", "上旋", "平击", "月亮球", "放短", "切削"]
        let servePool = ["平击", "侧旋", "上旋", "下手"]

        let birthDate = randomDate(startYear: 1988, endYear: 2007)
        let firstPlayDate = randomDate(startYear: 2012, endYear: 2025)

        return UserProfile(
            name: names.randomElement() ?? "球友",
            gender: genders.randomElement() ?? "男",
            level: levels.randomElement() ?? "2.5",
            birthDate: birthDate,
            firstPlayDate: min(firstPlayDate, Date()),
            practiceTime: practiceTimes.randomElement() ?? "每周4小时",
            rackets: randomSubset(from: rackets, minCount: 1, maxCount: 2),
            forehandStyles: randomSubset(from: forehandPool, minCount: 1, maxCount: 3),
            backhandStyles: randomSubset(from: backhandPool, minCount: 1, maxCount: 3),
            serveStyles: randomSubset(from: servePool, minCount: 1, maxCount: 3)
        )
    }

    private static func randomDate(startYear: Int, endYear: Int) -> Date {
        var components = DateComponents()
        components.year = Int.random(in: startYear...endYear)
        components.month = Int.random(in: 1...12)
        components.day = Int.random(in: 1...28)
        return Calendar.current.date(from: components) ?? Date()
    }

    private static func randomSubset(from source: [String], minCount: Int, maxCount: Int) -> [String] {
        let count = Int.random(in: minCount...maxCount)
        return Array(source.shuffled().prefix(count))
    }
}

struct EditProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var profile: UserProfile
    let onSave: () -> Void

    private let forehandPool = ["平击", "上旋", "月亮球", "放短", "切削"]
    private let backhandPool = ["单反", "双反", "上旋", "平击", "月亮球", "放短", "切削"]
    private let servePool = ["平击", "侧旋", "上旋", "下手"]
    private let racketPool = ["Wilson Blade", "Babolat Pure Drive", "Head Speed MP", "Yonex EZONE 98", "Tecnifibre T-Fight"]

    var body: some View {
        NavigationView {
            Form {
                Section("基础信息") {
                    TextField("名称", text: $profile.name)
                    Picker("性别", selection: $profile.gender) {
                        Text("男").tag("男")
                        Text("女").tag("女")
                    }
                    TextField("网球水平", text: $profile.level)
                    DatePicker("出生日期", selection: $profile.birthDate, displayedComponents: .date)
                    DatePicker("第一次打球", selection: $profile.firstPlayDate, displayedComponents: .date)
                    TextField("实际投入时间（如 每周6小时）", text: $profile.practiceTime)
                }

                MultiSelectSection(title: "常用球拍（最多2个）", options: racketPool, selected: $profile.rackets, maxSelection: 2)
                MultiSelectSection(title: "正手（多选）", options: forehandPool, selected: $profile.forehandStyles)
                MultiSelectSection(title: "反手（多选）", options: backhandPool, selected: $profile.backhandStyles)
                MultiSelectSection(title: "发球（多选）", options: servePool, selected: $profile.serveStyles)
            }
            .navigationTitle("编辑资料")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("保存") {
                        if profile.rackets.isEmpty {
                            profile.rackets = ["Wilson Blade"]
                        }
                        if profile.forehandStyles.isEmpty {
                            profile.forehandStyles = ["平击"]
                        }
                        if profile.backhandStyles.isEmpty {
                            profile.backhandStyles = ["双反"]
                        }
                        if profile.serveStyles.isEmpty {
                            profile.serveStyles = ["平击"]
                        }
                        onSave()
                        dismiss()
                    }
                }
            }
        }
    }
}

struct MultiSelectSection: View {
    let title: String
    let options: [String]
    @Binding var selected: [String]
    var maxSelection: Int? = nil

    var body: some View {
        Section(title) {
            ForEach(options, id: \.self) { option in
                Button {
                    toggle(option)
                } label: {
                    HStack {
                        Text(option)
                            .foregroundColor(.primary)
                        Spacer()
                        if selected.contains(option) {
                            Image(systemName: "checkmark")
                                .foregroundColor(.blue)
                        }
                    }
                }
            }
        }
    }

    private func toggle(_ option: String) {
        if let idx = selected.firstIndex(of: option) {
            selected.remove(at: idx)
            return
        }
        if let maxSelection = maxSelection, selected.count >= maxSelection {
            return
        }
        selected.append(option)
    }
}

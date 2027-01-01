
import SwiftUI

struct ContentView: View {
    @AppStorage("videoStarLicenseKey") private var savedKey = ""
    @State private var enteredKey = ""
    @State private var isActivated = false
    @State private var showAlert = false
    @State private var alertMessage = ""

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    private let tools: [(String, String, String)] = [
        ("Auto nhập ảnh vào các lớp", "photo.on.rectangle.angled", "Tự hỗ trợ sắp xếp ảnh vào lớp."),
        ("Hiển thị code gần nhất", "clock.arrow.circlepath", "Hiển thị mã gần đây."),
        ("Auto chia beat", "waveform", "Công cụ hỗ trợ chia nhịp."),
        ("Auto nhập code + ảnh phân cảnh", "film.stack", "Quản lý code và ảnh phân cảnh."),
        ("Auto nhập Edit Wall", "square.grid.3x3", "Hỗ trợ quản lý Edit Wall."),
        ("Kho gói Preset", "square.stack.3d.up", "Kho lưu preset."),
        ("Auto Bóng Cube", "cube", "Công cụ hiệu ứng Cube."),
        ("Auto Viền", "square.dashed", "Công cụ hiệu ứng viền."),
        ("Auto Shake", "camera.macro", "Công cụ hiệu ứng Shake."),
        ("Auto Mix Cube", "square.3.layers.3d", "Công cụ Mix Cube."),
        ("Chế độ Delay", "timer", "Thiết lập chế độ Delay."),
        ("Quản lý Key", "key.fill", "Xem trạng thái key trên thiết bị.")
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.05, blue: 0.20),
                    Color(red: 0.20, green: 0.10, blue: 0.38),
                    Color(red: 0.04, green: 0.08, blue: 0.18)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            if isActivated {
                toolScreen
            } else {
                loginScreen
            }
        }
        .preferredColorScheme(.dark)
        .onAppear {
            isActivated = false
        }
        .alert("VideoStarTool", isPresented: $showAlert) {
            Button("Đóng", role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
    }

    private var loginScreen: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "sparkles")
                .font(.system(size: 75))
                .foregroundStyle(.white)

            Text("VIDEO STAR")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text("12 công cụ hỗ trợ chỉnh sửa")
                .foregroundStyle(.white.opacity(0.7))

            VStack(alignment: .leading, spacing: 12) {
                Text("LICENSE KEY")
                    .font(.caption.bold())
                    .foregroundStyle(.white.opacity(0.8))

                TextField("Nhập key của bạn...", text: $enteredKey)
                    .textInputAutocapitalization(.characters)
                    .autocorrectionDisabled()
                    .padding()
                    .background(.white.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                Button {
                    alertMessage = "Chưa kết nối máy chủ xác thực License Key. Key chưa được xác minh."
                    showAlert = true
                } label: {
                    Text("KÍCH HOẠT")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.purple, .blue],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding(22)
            .background(.white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 22))
            .padding(.horizontal, 24)

            Text("SECURE LICENSE SYSTEM")
                .font(.caption2)
                .tracking(2)
                .foregroundStyle(.white.opacity(0.5))

            Spacer()
        }
    }

    private var toolScreen: some View {
        VStack(spacing: 18) {
            HStack {
                VStack(alignment: .leading) {
                    Text("VIDEO STAR")
                        .font(.title2.bold())
                    Text("TOOL CENTER · 12 FEATURES")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.6))
                }

                Spacer()

                Button("ĐĂNG XUẤT") {
                    isActivated = false
                    enteredKey = ""
                    savedKey = ""
                }
                .font(.caption.bold())
                .padding(10)
                .background(.white.opacity(0.12))
                .clipShape(Capsule())
            }
            .padding(.horizontal)

            ScrollView {
                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(Array(tools.enumerated()), id: \.offset) { index, tool in
                        Button {
                            alertMessage = "\(tool.0)\n\n\(tool.2)\n\nTính năng đang trong giai đoạn phát triển."
                            showAlert = true
                        } label: {
                            VStack(alignment: .leading, spacing: 12) {
                                Image(systemName: tool.1)
                                    .font(.system(size: 27))
                                    .foregroundStyle(.cyan)

                                Text(String(format: "%02d", index + 1))
                                    .font(.caption2)
                                    .foregroundStyle(.white.opacity(0.5))

                                Text(tool.0)
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundStyle(.white)
                                    .multilineTextAlignment(.leading)

                                Spacer(minLength: 0)
                            }
                            .frame(maxWidth: .infinity, minHeight: 125, alignment: .leading)
                            .padding(15)
                            .background(.white.opacity(0.09))
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }

            Text("VIDEO STAR TOOL · PRIVATE BUILD")
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.4))
                .padding(.bottom, 8)
        }
        .padding(.top, 12)
    }
}

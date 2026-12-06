import XCTest
@testable import TestBase

final class LanguageTests: XCTestCase {
    func testPreferredMatchesLanguageAndRegion() {
        XCTAssertEqual(Language.preferred(from: ["pt-BR"]), .ptBR)
        XCTAssertEqual(Language.preferred(from: ["pt-PT"]), .ptPT)
        XCTAssertEqual(Language.preferred(from: ["ar-OM"]), .arOM)
        XCTAssertEqual(Language.preferred(from: ["de-AT"]), .deAT)
    }

    func testPreferredFallsBackToLanguageOnly() {
        XCTAssertEqual(Language.preferred(from: ["vi-VN"]), .vi)
        XCTAssertEqual(Language.preferred(from: ["de-CH"]), .de)
        XCTAssertEqual(Language.preferred(from: ["ar-EG"]), .arTN)
    }

    func testPreferredSkipsUnsupportedThenFallsBack() {
        XCTAssertEqual(Language.preferred(from: ["sw-KE", "ja-JP"]), .ja)
        XCTAssertEqual(Language.preferred(from: ["sw-KE"]), .en)
    }

    func testCodes() {
        XCTAssertEqual(Language.arTN.lprojCode, "ar-TN")
        XCTAssertEqual(Language.arTN.languageCode, "ar")
        XCTAssertTrue(Language.arOM.isRTL)
        XCTAssertFalse(Language.vi.isRTL)
    }

    /// Mỗi ngôn ngữ phải có thư mục .lproj trong app (String Catalog đã được build cho ngôn ngữ đó).
    func testEveryLanguageHasLprojInAppBundle() {
        for language in Language.allCases {
            XCTAssertNotNil(Bundle.bundle(for: language), "Thiếu \(language.lprojCode).lproj")
        }
    }
}

import UIKit

public struct DeviceVersion {
    let major: Int
    let minor: Int
}

public struct OSVersion {
    let major: Int
    let minor: Int
    let patch: Int
}

public enum DeviceFamily: Int, CaseIterable {
    case unknown
    case iPhone
    case iPad
    case iPod
    case Mac
    case simulator
    
    var stringValue: String {
        return String(describing: self).lowercased()
    }
    
    init?(stringValue: String) {
        for status in DeviceFamily.allCases {
            if status.stringValue == stringValue.lowercased() {
                self = status
                return
            }
        }
        return nil
    }
}

enum DeviceModel: Int {
    case unknown
    
    // Simulator
    case simulatoriPhone
    case simulatoriPad
    
    // iPhone
    case iPhone1, iPhone3G, iPhone3GS, iPhone4, iPhone4S
    case iPhone5, iPhone5c, iPhone5s
    case iPhone6, iPhone6Plus
    case iPhone6s, iPhone6sPlus
    case iPhoneSE, iPhoneSE2, iPhoneSE3
    case iPhone7, iPhone7Plus
    case iPhone8, iPhone8Plus
    case iPhoneX, iPhoneXR, iPhoneXS, iPhoneXSMax
    case iPhone11, iPhone11Pro, iPhone11ProMax
    case iPhone12Mini, iPhone12, iPhone12Pro, iPhone12ProMax
    case iPhone13Mini, iPhone13, iPhone13Pro, iPhone13ProMax
    case iPhone14, iPhone14Plus, iPhone14Pro, iPhone14ProMax
    case iPhone15, iPhone15Plus, iPhone15Pro, iPhone15ProMax
    case iPhone16, iPhone16Plus, iPhone16Pro, iPhone16ProMax, iPhone16e
    case iPhone17, iPhone17Air, iPhone17Pro, iPhone17ProMax
    
    // iPad
    case iPad1, iPad2, iPad3, iPad4
    case iPad5, iPad6, iPad7, iPad8, iPad9, iPad10, iPad11
    case iPadAir1, iPadAir2, iPadAir3, iPadAir4, iPadAir5
    case iPadMini1, iPadMini2, iPadMini3, iPadMini4, iPadMini5, iPadMini6, iPadMini7
    case iPadPro9p7Inch, iPadPro10p5Inch
    case iPadPro11Inch, iPadPro11Inch2, iPadPro11Inch3
    case iPadPro11Inch4, iPadPro11Inch5
    case iPadPro12p9Inch, iPadPro12p9Inch2, iPadPro12p9Inch3
    case iPadPro12p9Inch4, iPadPro12p9Inch5, iPadPro12p9Inch6
    case iPadPro13Inch7
    case iPadAir11Inch6, iPadAir13Inch6
    case iPadAir11Inch7, iPadAir13Inch7
    
    // iPod touch
    case iPod1, iPod2, iPod3, iPod4, iPod5, iPod6, iPod7
}

enum DeviceDisplay: Int {
    case unknown
    case inch3p5
    case inch4
    case inch4p7
    case inch5p4
    case inch5p5
    case inch5p8
    case inch6p1
    case inch6p3
    case inch6p5
    case inch6p7
    case inch6p9
    case inch7p9
    case inch8p3
    case inch9p7
    case inch10p2
    case inch10p5
    case inch10p9
    case inch11
    case inch12p9
}

struct DisplayInfo {
    let display: DeviceDisplay
    let pixelsPerInch: Double
}

public final class ESDeviceInfo: CustomStringConvertible {
    
    let rawSystemInfoString: String
    let deviceVersion: DeviceVersion
    
    public let family: DeviceFamily
    let model: DeviceModel
    public let modelString: String
    
    let displayInfo: DisplayInfo
    var osVersion: OSVersion?
    let physicalMemory: Double // in bytes
    
    @available(iOS 13.0.0, *)
    public init() {
        self.rawSystemInfoString = ESDeviceInfo._rawSystemInfoString()
        self.deviceVersion = ESDeviceInfo._deviceVersion(from: rawSystemInfoString)
        
        let nuances = ESDeviceInfo._modelNuances(from: rawSystemInfoString, version: deviceVersion)
        self.family = nuances.family
        self.model = nuances.model
        self.modelString = nuances.modelString
        self.displayInfo = DisplayInfo(display: nuances.display, pixelsPerInch: nuances.ppi)
        
        self.osVersion = ESDeviceInfo._osVersion()
        self.physicalMemory = Double(ProcessInfo.processInfo.physicalMemory)
    }
    
    public var description: String {
        """
        \(modelString)
        rawSystemInfoString: \(rawSystemInfoString)
        model: \(model.rawValue)
        family: \(family.rawValue)
        display: \(displayInfo.display.rawValue)
        ppi: \(displayInfo.pixelsPerInch)
        deviceVersion.major: \(deviceVersion.major)
        deviceVersion.minor: \(deviceVersion.minor)
        osVersion.major: \(osVersion?.major)
        osVersion.minor: \(osVersion?.minor)
        osVersion.patch: \(osVersion?.patch)
        physicalMemory: \(physicalMemory)
        """
    }
}

// MARK: - Private Helpers
extension ESDeviceInfo {
    
    static func _rawSystemInfoString() -> String {
        var systemInfo = utsname()
        uname(&systemInfo)
        let machineMirror = Mirror(reflecting: systemInfo.machine)
        let identifier = machineMirror.children.reduce("") { identifier, element in
            guard let value = element.value as? Int8, value != 0 else { return identifier }
            return identifier + String(UnicodeScalar(UInt8(value)))
        }
        return identifier
    }
    
    static func _deviceVersion(from identifier: String) -> DeviceVersion {
        if let firstDigitRange = identifier.rangeOfCharacter(from: .decimalDigits) {
            let remainder = identifier[firstDigitRange.lowerBound...]
            let comps = remainder.split(separator: ",").map { Int($0) ?? 0 }
            if comps.count >= 2 {
                return DeviceVersion(major: comps[0], minor: comps[1])
            }
        }
        return DeviceVersion(major: 0, minor: 0)
    }
    
    static func _modelNuances(from identifier: String, version: DeviceVersion) -> (
        family: DeviceFamily,
        model: DeviceModel,
        modelString: String,
        display: DeviceDisplay,
        ppi: Double
    ) {
        #if targetEnvironment(simulator)
        if UIDevice.current.userInterfaceIdiom == .pad {
            return (.simulator, .simulatoriPad, "iPad Simulator", .unknown, 0)
        } else {
            return (.simulator, .simulatoriPhone, "iPhone Simulator", .unknown, 0)
        }
        #else
        if
            let familyName = familyNameByIdentifier(identifier),
            let familyModelData = modelManifest[familyName],
            let family = DeviceFamily(stringValue: familyName),
            let modelData = familyModelData.first(where: {$0.key == [version.major,version.minor]})
        {
            return (family, modelData.value.0, modelData.value.1, modelData.value.2, modelData.value.3)
        }
        
        return (.unknown, .unknown, "Unknown Device", .unknown, 0)
        #endif
    }
    
    static func familyNameByIdentifier(_ identifier: String) -> String? {
        let familyName = identifier.replacingOccurrences(
            of: "[,0-9]",
            with: "",
            options: .regularExpression
        )
        return familyName
    }
    
    static func _osVersion() -> OSVersion {
        let comps = ProcessInfo.processInfo.operatingSystemVersion
        return OSVersion(major: comps.majorVersion, minor: comps.minorVersion, patch: comps.patchVersion)
    }
}




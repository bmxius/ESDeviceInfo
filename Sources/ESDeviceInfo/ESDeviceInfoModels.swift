extension ESDeviceInfo {
    static let modelManifest: [String: [ [Int]: (DeviceModel, String, DeviceDisplay, Double) ]] = [
        "iPhone": [
            [1,1]: (.iPhone1, "iPhone 1", .inch3p5, 163),
            [1,2]: (.iPhone3G, "iPhone 3G", .inch3p5, 163),
            [2,1]: (.iPhone3GS, "iPhone 3GS", .inch3p5, 163),
            [3,1]: (.iPhone4, "iPhone 4", .inch3p5, 326),
            [3,2]: (.iPhone4, "iPhone 4", .inch3p5, 326),
            [3,3]: (.iPhone4, "iPhone 4", .inch3p5, 326),
            [4,1]: (.iPhone4S, "iPhone 4S", .inch3p5, 326),
            [5,1]: (.iPhone5, "iPhone 5", .inch4, 326),
            [5,2]: (.iPhone5, "iPhone 5", .inch4, 326),
            [5,3]: (.iPhone5c, "iPhone 5c", .inch4, 326),
            [5,4]: (.iPhone5c, "iPhone 5c", .inch4, 326),
            [6,1]: (.iPhone5s, "iPhone 5s", .inch4, 326),
            [6,2]: (.iPhone5s, "iPhone 5s", .inch4, 326),
            [7,1]: (.iPhone6Plus, "iPhone 6 Plus", .inch5p5, 401),
            [7,2]: (.iPhone6, "iPhone 6", .inch4p7, 326),
            [8,1]: (.iPhone6s, "iPhone 6s", .inch4p7, 326),
            [8,2]: (.iPhone6sPlus, "iPhone 6s Plus", .inch5p5, 401),
            [8,4]: (.iPhoneSE, "iPhone SE", .inch4, 326),
            [9,1]: (.iPhone7, "iPhone 7", .inch4p7, 326),
            [9,3]: (.iPhone7, "iPhone 7", .inch4p7, 326),
            [9,2]: (.iPhone7Plus, "iPhone 7 Plus", .inch5p5, 401),
            [9,4]: (.iPhone7Plus, "iPhone 7 Plus", .inch5p5, 401),
            [10,1]: (.iPhone8, "iPhone 8", .inch4p7, 326),
            [10,4]: (.iPhone8, "iPhone 8", .inch4p7, 326),
            [10,2]: (.iPhone8Plus, "iPhone 8 Plus", .inch5p5, 401),
            [10,5]: (.iPhone8Plus, "iPhone 8 Plus", .inch5p5, 401),
            [10,3]: (.iPhoneX, "iPhone X", .inch5p8, 458),
            [10,6]: (.iPhoneX, "iPhone X", .inch5p8, 458),
            [11,8]: (.iPhoneXR, "iPhone XR", .inch6p1, 326),
            [11,2]: (.iPhoneXS, "iPhone XS", .inch5p8, 458),
            [11,4]: (.iPhoneXSMax, "iPhone XS Max", .inch6p5, 458),
            [11,6]: (.iPhoneXSMax, "iPhone XS Max", .inch6p5, 458),
            [12,1]: (.iPhone11, "iPhone 11", .inch6p1, 326),
            [12,3]: (.iPhone11Pro, "iPhone 11 Pro", .inch5p8, 458),
            [12,5]: (.iPhone11ProMax, "iPhone 11 Pro Max", .inch6p5, 458),
            [12,8]: (.iPhoneSE2, "iPhone SE 2", .inch4p7, 326),
            [13,1]: (.iPhone12Mini, "iPhone 12 mini", .inch5p4, 476),
            [13,2]: (.iPhone12, "iPhone 12", .inch6p1, 460),
            [13,3]: (.iPhone12Pro, "iPhone 12 Pro", .inch6p1, 460),
            [13,4]: (.iPhone12ProMax, "iPhone 12 Pro Max", .inch6p7, 458),
            
            [14,4]: (.iPhone13Mini, "iPhone 13 mini", .inch5p4, 476),
            [14,5]: (.iPhone13, "iPhone 13", .inch6p1, 460),
            [14,2]: (.iPhone13Pro, "iPhone 13 Pro", .inch6p1, 460),
            [14,3]: (.iPhone13ProMax, "iPhone 13 Pro Max", .inch6p7, 458),
            [14,6]: (.iPhoneSE3, "iPhone SE 3rd Gen", .inch4p7, 326),
            
            [14,7]: (.iPhone14, "iPhone 14", .inch6p1, 460),
            [14,8]: (.iPhone14Plus, "iPhone 14 Plus", .inch6p7, 458),
            [15,2]: (.iPhone14Pro, "iPhone 14 Pro", .inch6p1, 460),
            [15,3]: (.iPhone14ProMax, "iPhone 14 Pro Max", .inch6p7, 460),
            
            [15,4]: (.iPhone15, "iPhone 15", .inch6p1, 460),
            [15,5]: (.iPhone15Plus, "iPhone 15 Plus", .inch6p7, 458),
            [16,1]: (.iPhone15Pro, "iPhone 15 Pro", .inch6p1, 460),
            [16,2]: (.iPhone15ProMax, "iPhone 15 Pro Max", .inch6p7, 460),
            
            [16,3]: (.iPhone16, "iPhone 16", .inch6p1, 460),
            [16,4]: (.iPhone16Plus, "iPhone 16 Plus", .inch6p7, 458),
            [17,1]: (.iPhone16Pro, "iPhone 16 Pro", .inch6p3, 460),
            [17,2]: (.iPhone16ProMax, "iPhone 16 Pro Max", .inch6p9, 460),
            [17,5]: (.iPhone16, "iPhone 16e", .inch6p1, 460),
            
            [18,3]: (.iPhone17, "iPhone 17", .inch6p1, 460),
            [18,4]: (.iPhone17Air, "iPhone Air", .inch6p7, 458),
            [18,1]: (.iPhone17Pro, "iPhone 17 Pro", .inch6p3, 460),
            [18,2]: (.iPhone17ProMax, "iPhone 17 Pro Max", .inch6p9, 460),
            
            
        ],
        "iPad": [
            [1,1]: (.iPad1,          "iPad 1",               .inch9p7, 132),

            [2,1]: (.iPad2,          "iPad 2",               .inch9p7, 132),
            [2,2]: (.iPad2,          "iPad 2",               .inch9p7, 132),
            [2,3]: (.iPad2,          "iPad 2",               .inch9p7, 132),
            [2,4]: (.iPad2,          "iPad 2",               .inch9p7, 132),

            [2,5]: (.iPadMini1,      "iPad mini 1",          .inch7p9, 163),
            [2,6]: (.iPadMini1,      "iPad mini 1",          .inch7p9, 163),
            [2,7]: (.iPadMini1,      "iPad mini 1",          .inch7p9, 163),

            [3,1]: (.iPad3,          "iPad 3",               .inch9p7, 264),
            [3,2]: (.iPad3,          "iPad 3",               .inch9p7, 264),
            [3,3]: (.iPad3,          "iPad 3",               .inch9p7, 264),

            [3,4]: (.iPad4,          "iPad 4",               .inch9p7, 264),
            [3,5]: (.iPad4,          "iPad 4",               .inch9p7, 264),
            [3,6]: (.iPad4,          "iPad 4",               .inch9p7, 264),

            [4,1]: (.iPadAir1,       "iPad Air 1",           .inch9p7, 264),
            [4,2]: (.iPadAir1,       "iPad Air 1",           .inch9p7, 264),
            [4,3]: (.iPadAir1,       "iPad Air 1",           .inch9p7, 264),

            [4,4]: (.iPadMini2,      "iPad mini 2",          .inch7p9, 326),
            [4,5]: (.iPadMini2,      "iPad mini 2",          .inch7p9, 326),
            [4,6]: (.iPadMini2,      "iPad mini 2",          .inch7p9, 326),

            [4,7]: (.iPadMini3,      "iPad mini 3",          .inch7p9, 326),
            [4,8]: (.iPadMini3,      "iPad mini 3",          .inch7p9, 326),
            [4,9]: (.iPadMini3,      "iPad mini 3",          .inch7p9, 326),

            [5,1]: (.iPadMini4,      "iPad mini 4",          .inch7p9, 326),
            [5,2]: (.iPadMini4,      "iPad mini 4",          .inch7p9, 326),

            [5,3]: (.iPadAir2,       "iPad Air 2",           .inch9p7, 264),
            [5,4]: (.iPadAir2,       "iPad Air 2",           .inch9p7, 264),

            [6,3]: (.iPadPro9p7Inch, "iPad Pro 9.7-inch",    .inch9p7, 264),
            [6,4]: (.iPadPro9p7Inch, "iPad Pro 9.7-inch",    .inch9p7, 264),

            [6,7]: (.iPadPro12p9Inch,"iPad Pro 12.9-inch",   .inch12p9, 264),
            [6,8]: (.iPadPro12p9Inch,"iPad Pro 12.9-inch",   .inch12p9, 264),

            [6,11]:(.iPad5,          "iPad 2017",            .inch9p7, 264),
            [6,12]:(.iPad5,          "iPad 2017",            .inch9p7, 264),

            [7,1]: (.iPadPro12p9Inch2,"iPad Pro 12.9-inch 2017", .inch12p9, 264),
            [7,2]: (.iPadPro12p9Inch2,"iPad Pro 12.9-inch 2017", .inch12p9, 264),
            [7,3]: (.iPadPro10p5Inch,"iPad Pro 10.5-inch 2017",  .inch10p5, 264),
            [7,4]: (.iPadPro10p5Inch,"iPad Pro 10.5-inch 2017",  .inch10p5, 264),

            [7,5]: (.iPad6,          "iPad 2018",            .inch9p7, 264),
            [7,6]: (.iPad6,          "iPad 2018",            .inch9p7, 264),

            [7,11]:(.iPad7,          "iPad 2019",            .inch10p2, 264),
            [7,12]:(.iPad7,          "iPad 2019",            .inch10p2, 264),

            [8,1]: (.iPadPro11Inch,  "iPad Pro (11 inch, WiFi)",          .inch11, 264),
            [8,2]: (.iPadPro11Inch,  "iPad Pro (11 inch, 1TB, WiFi)",     .inch11, 264),
            [8,3]: (.iPadPro11Inch,  "iPad Pro (11 inch, WiFi+Cellular)", .inch11, 264),
            [8,4]: (.iPadPro11Inch,  "iPad Pro (11 inch, 1TB, WiFi+Cellular)", .inch11, 264),

            [8,5]: (.iPadPro12p9Inch3,"iPad Pro 3rd Gen (12.9 inch, WiFi)",    .inch12p9, 264),
            [8,6]: (.iPadPro12p9Inch3,"iPad Pro 3rd Gen (12.9 inch, 1TB, WiFi)", .inch12p9, 264),
            [8,7]: (.iPadPro12p9Inch3,"iPad Pro 3rd Gen (12.9 inch, WiFi+Cellular)", .inch12p9, 264),
            [8,8]: (.iPadPro12p9Inch3,"iPad Pro 3rd Gen (12.9 inch, 1TB, WiFi+Cellular)", .inch12p9, 264),

            [8,9]: (.iPadPro11Inch2, "iPad Pro 2nd Gen (11 inch, WiFi)",          .inch11, 264),
            [8,10]:(.iPadPro11Inch2, "iPad Pro 2nd Gen (11 inch, WiFi+Cellular)", .inch11, 264),
            [8,11]:(.iPadPro12p9Inch4,"iPad Pro 4th Gen (12.9 inch, WiFi)",      .inch12p9, 264),
            [8,12]:(.iPadPro12p9Inch4,"iPad Pro 4th Gen (12.9 inch, WiFi+Cellular)", .inch12p9, 264),

            [11,1]:(.iPadMini5,      "iPad mini 5",          .inch7p9, 326),
            [11,2]:(.iPadMini5,      "iPad mini 5",          .inch7p9, 326),

            [11,3]:(.iPadAir3,       "iPad Air 3",           .inch10p5, 264),
            [11,4]:(.iPadAir3,       "iPad Air 3",           .inch10p5, 264),

            [11,6]:(.iPad8,          "iPad 2020",            .inch10p2, 264),
            [11,7]:(.iPad8,          "iPad 2020",            .inch10p2, 264),

            [13,1]:(.iPadAir4,       "iPad Air 4",           .inch10p9, 264),
            [13,2]:(.iPadAir4,       "iPad Air 4",           .inch10p9, 264),

            [13,4]:(.iPadPro11Inch3, "iPad Pro 3rd Gen (11 inch, WiFi)", .inch11, 264),
            [13,5]:(.iPadPro11Inch3, "iPad Pro 3rd Gen (11 inch, WiFi+Cellular)", .inch11, 264),
            [13,6]:(.iPadPro11Inch3, "iPad Pro 3rd Gen (11 inch, WiFi+Cellular)", .inch11, 264),
            [13,7]:(.iPadPro11Inch3, "iPad Pro 3rd Gen (11 inch, WiFi+Cellular)", .inch11, 264),

            [13,8]:(.iPadPro12p9Inch5, "iPad Pro 5th Gen (12.9 inch, WiFi)", .inch12p9, 264),
            [13,9]:(.iPadPro12p9Inch5, "iPad Pro 5th Gen (12.9 inch, WiFi+Cellular)", .inch12p9, 264),
            [13,10]:(.iPadPro12p9Inch5, "iPad Pro 5th Gen (12.9 inch, WiFi+Cellular)", .inch12p9, 264),
            [13,11]:(.iPadPro12p9Inch5, "iPad Pro 5th Gen (12.9 inch, WiFi+Cellular)", .inch12p9, 264),

            [13,16]:(.iPadAir5,      "iPad Air 5th Gen (WiFi)",         .inch10p9, 264),
            [13,17]:(.iPadAir5,      "iPad Air 5th Gen (WiFi+Cellular)",.inch10p9, 264),

            [14,1]:(.iPadMini6,      "iPad mini 6",          .inch8p3, 326),
            [14,2]:(.iPadMini6,      "iPad mini 6",          .inch8p3, 326),

            [12,1]:(.iPad9,          "iPad 2021",            .inch10p2, 264),
            [12,2]:(.iPad9,          "iPad 2021",            .inch10p2, 264),

            [13,18]:(.iPad10,        "iPad 2022",            .inch10p9, 264),
            [13,19]:(.iPad10,        "iPad 2022",            .inch10p9, 264),

            [14,3]:(.iPadPro11Inch4, "iPad Pro 4th Gen (11 inch, WiFi)", .inch11, 264),
            [14,4]:(.iPadPro11Inch4, "iPad Pro 4th Gen (11 inch, WiFi+Cellular)", .inch11, 264),

            [14,5]:(.iPadPro12p9Inch6, "iPad Pro 6th Gen (12.9 inch, WiFi)", .inch12p9, 264),
            [14,6]:(.iPadPro12p9Inch6, "iPad Pro 6th Gen (12.9 inch, WiFi+Cellular)", .inch12p9, 264),
            
            [15,7]:(.iPad10,        "iPad (A16)",            .inch10p9, 264),
            [16,1]:(.iPadMini6,     "iPad mini (A17 Pro)",   .inch8p3, 326),

            [16,2]:(.iPadPro11Inch5, "iPad Pro M4 (11 inch)", .inch11, 264),
            [15,3]:(.iPadAir11Inch7, "iPad Air M3 (11 inch)", .inch11, 264),

            [16,6]:(.iPadPro13Inch7, "iPad Pro M4 (12.9 inch)", .inch12p9, 264),
            [15,5]:(.iPadAir13Inch7, "iPad Air M3 (12.9 inch)", .inch12p9, 264)
            
        ],
        "iPod": [
            [1,1]: (.iPod1,   "iPod Touch 1",   .inch3p5, 163),
            [2,1]: (.iPod2,   "iPod Touch 2",   .inch3p5, 163),
            [3,1]: (.iPod3,   "iPod Touch 3",   .inch3p5, 163),
            [4,1]: (.iPod4,   "iPod Touch 4",   .inch3p5, 326),
            [5,1]: (.iPod5,   "iPod Touch 5",   .inch4,   326),
            [7,1]: (.iPod6,   "iPod Touch 6",   .inch4,   326),
            [9,1]: (.iPod7,   "iPod Touch 7",   .inch4,   326)
        ]
    ]
}

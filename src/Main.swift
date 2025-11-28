@main
struct Main {
    static func main() {
        let display = mb_display_get()

        // Helper to mimic the C macro MB_IMAGE
        func MB_IMAGE(_ r0: [Int], _ r1: [Int], _ r2: [Int], _ r3: [Int], _ r4: [Int]) -> mb_image {
            func pack(_ row: [Int]) -> UInt8 {
                var val: UInt8 = 0
                for (i, bit) in row.enumerated() {
                    if i < 5 && bit != 0 {
                        val |= (1 << UInt8(i))
                    }
                }
                return val
            }
            var img = mb_image()
            img.row.0 = pack(r0)
            img.row.1 = pack(r1)
            img.row.2 = pack(r2)
            img.row.3 = pack(r3)
            img.row.4 = pack(r4)
            return img
        }
        
        func BIT(_ x: UInt8) -> UInt8 {
            return 1 << x
        }

        let smiley = MB_IMAGE(
            [0, 1, 0, 1, 0],
            [0, 1, 0, 1, 0],
            [0, 0, 0, 0, 0],
            [1, 0, 0, 0, 1],
            [0, 1, 1, 1, 0]
        )

        let scroll: [mb_image] = [
            MB_IMAGE(
                [1, 0, 0, 0, 0],
                [1, 0, 0, 0, 1],
                [1, 0, 0, 1, 0],
                [1, 0, 1, 0, 0],
                [1, 1, 0, 0, 0]
            ),
            MB_IMAGE(
                [1, 0, 0, 0, 0],
                [0, 1, 0, 0, 0],
                [0, 0, 1, 0, 0],
                [0, 0, 0, 1, 0],
                [0, 0, 0, 0, 1]
            ),
            MB_IMAGE(
                [0, 0, 0, 0, 1],
                [0, 0, 1, 0, 1],
                [0, 1, 0, 1, 1],
                [1, 0, 0, 0, 1],
                [0, 0, 0, 0, 1]
            )
        ]

        let animation: [mb_image] = [
            MB_IMAGE(
                [0, 0, 0, 0, 0],
                [0, 0, 0, 0, 0],
                [0, 0, 1, 0, 0],
                [0, 0, 0, 0, 0],
                [0, 0, 0, 0, 0]
            ),
            MB_IMAGE(
                [0, 0, 0, 0, 0],
                [0, 1, 1, 1, 0],
                [0, 1, 1, 1, 0],
                [0, 1, 1, 1, 0],
                [0, 0, 0, 0, 0]
            ),
            MB_IMAGE(
                [1, 1, 1, 1, 1],
                [1, 1, 1, 1, 1],
                [1, 1, 0, 1, 1],
                [1, 1, 1, 1, 1],
                [1, 1, 1, 1, 1]
            ),
            MB_IMAGE(
                [1, 1, 1, 1, 1],
                [1, 0, 0, 0, 1],
                [1, 0, 0, 0, 1],
                [1, 0, 0, 0, 1],
                [1, 1, 1, 1, 1]
            )
        ]

        if init_buttons() != 0 {
            mb_display_print_wrapper(display, MB_DISPLAY_MODE_SINGLE.rawValue, 1000, "BTN ERR")
        }

        while true {
            if is_button_a_pressed() != 0 {
                // Button A: Show Smiley
                var smileyVar = smiley
                mb_display_image(display, MB_DISPLAY_MODE_SINGLE.rawValue, 1000, &smileyVar, 1)
                k_msleep(1000)
            } else if is_button_b_pressed() != 0 {
                // Button B: Show Text
                mb_display_print_wrapper(display, MB_DISPLAY_MODE_DEFAULT.rawValue | MB_DISPLAY_FLAG_LOOP.rawValue, 500, "Hiya Swift!")
                k_msleep(5000)
            } else {
                // Idle: Show a dot or clear
                 var dot = MB_IMAGE(
                    [0,0,0,0,0],
                    [0,0,0,0,0],
                    [0,0,1,0,0],
                    [0,0,0,0,0],
                    [0,0,0,0,0]
                )
                mb_display_image(display, MB_DISPLAY_MODE_SINGLE.rawValue, 100, &dot, 1)
                k_msleep(100)
            }
        }
    }
}

import AppKit
let image=NSImage(size:NSSize(width:1200,height:630))
image.lockFocus()
func rect(_ x:CGFloat,_ y:CGFloat,_ w:CGFloat,_ h:CGFloat,_ c:NSColor){c.setFill();NSBezierPath(rect:NSRect(x:x,y:y,width:w,height:h)).fill()}
func label(_ text:String,_ x:CGFloat,_ y:CGFloat,_ size:CGFloat,_ color:NSColor,_ bold:Bool=true){(text as NSString).draw(at:NSPoint(x:x,y:y),withAttributes:[.font:bold ? NSFont.boldSystemFont(ofSize:size):NSFont.systemFont(ofSize:size),.foregroundColor:color])}
let cream=NSColor(calibratedRed:1,green:0.95,blue:0.83,alpha:1)
let gold=NSColor(calibratedRed:0.98,green:0.77,blue:0.39,alpha:1)
rect(0,0,1200,630,NSColor(calibratedRed:0.03,green:0.13,blue:0.20,alpha:1))
rect(0,0,1200,10,gold)
label("CRICKETDREAM RESEARCH  /  IPL 2026",65,565,25,gold)
label("KL RAHUL",65,455,68,cream)
label("The 152* stress test",65,390,48,cream)
rect(65,172,510,165,NSColor(calibratedRed:0.15,green:0.28,blue:0.52,alpha:1))
rect(625,172,510,165,NSColor(calibratedRed:0.45,green:0.19,blue:0.16,alpha:1))
label("174.4",90,215,88,cream)
label("161.5",650,215,88,cream)
label("FULL SEASON SR • 340 BALLS",90,185,19,cream)
label("EXCLUDING 152* • 273 BALLS",650,185,19,cream)
label("Faster than 2025, but the benchmark verdict flips",65,100,27,cream,false)
label("ORIGINAL ANALYSIS  •  cricketdream.in/research",65,38,25,gold)
image.unlockFocus()
let bmp=NSBitmapImageRep(data:image.tiffRepresentation!)!
try bmp.representation(using:.jpeg,properties:[.compressionFactor:0.9])!.write(to:URL(fileURLWithPath:CommandLine.arguments[1]))

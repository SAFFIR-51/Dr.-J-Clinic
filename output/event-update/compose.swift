import Foundation
import AppKit
import CoreGraphics
import ImageIO
func load(_ p:String)->CGImage { CGImageSourceCreateImageAtIndex(CGImageSourceCreateWithURL(URL(fileURLWithPath:p) as CFURL,nil)!,0,nil)! }
func save(_ im:CGImage,_ p:String){let d=CGImageDestinationCreateWithURL(URL(fileURLWithPath:p) as CFURL,"public.png" as CFString,1,nil)!;CGImageDestinationAddImage(d,im,nil);CGImageDestinationFinalize(d)}
let base="/Users/joungmac/develop/Dr.-J-Clinic/"
let gen="/Users/joungmac/.codex/generated_images/01a19ac7-0f85-7cf0-be95-060a2fbb1c94/"
let jobs:[(String,String,String,CGRect)] = [
("1.2","exec-9f831d83-6c5e-4119-a9a7-1c5f9f7d9970.png","1.2-nov2026",CGRect(x:0.17,y:0.14,width:0.75,height:0.095)),
("4.1","exec-1f17e348-c28e-4476-b7dc-7d6865e71517.png","4.1-nov2026",CGRect(x:0.06,y:0.543,width:0.875,height:0.18)),
("9.1","exec-6ae91a56-f6ac-4050-8c46-777cff3ebb81.png","9.1-ongoing",CGRect(x:0.225,y:0.394,width:0.545,height:0.024))]
for (name,g,out,r) in jobs {
 let original=load(base+"public/이벤트/"+name+".png"), edited=load(gen+g)
 let w=original.width,h=original.height
 let ctx=CGContext(data:nil,width:w,height:h,bitsPerComponent:8,bytesPerRow:w*4,space:CGColorSpaceCreateDeviceRGB(),bitmapInfo:CGImageAlphaInfo.premultipliedLast.rawValue)!
 ctx.draw(original,in:CGRect(x:0,y:0,width:w,height:h))
 let src=CGRect(x:r.minX*CGFloat(edited.width),y:r.minY*CGFloat(edited.height),width:r.width*CGFloat(edited.width),height:r.height*CGFloat(edited.height)).integral
 let patch=edited.cropping(to:src)!
 let target=CGRect(x:r.minX*CGFloat(w),y:(1-r.maxY)*CGFloat(h),width:r.width*CGFloat(w),height:r.height*CGFloat(h))
 ctx.draw(patch,in:target)
 save(ctx.makeImage()!,base+"public/이벤트/"+out+".png")
 try FileManager.default.copyItem(atPath:base+"public/이벤트/"+name+".png",toPath:base+"output/event-update/before-"+name+".png")
}

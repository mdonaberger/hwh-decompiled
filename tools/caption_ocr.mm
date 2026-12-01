// caption_ocr.mm — the caption band's text, one image per line.
//
//   clang -O1 -fobjc-arc -o work/caption_ocr tools/caption_ocr.mm \
//       -framework Foundation -framework AppKit -framework Vision -lc++
//   work/caption_ocr IMG [IMG ...]      -> "file<TAB>text" per image
//
// tools/caption_ocr.py crops the band and calls this: the letters come out
// with errors ("scertet" for "secret"), enough to tell one caption from the
// next and to pair a recording's captions with the lifted app's by text.
#import <Foundation/Foundation.h>
#import <AppKit/AppKit.h>
#import <Vision/Vision.h>

int main(int argc, char **argv) {
    @autoreleasepool {
        for (int i = 1; i < argc; i++) {
            @autoreleasepool {
                NSImage *ns = [[NSImage alloc] initWithContentsOfFile:[NSString stringWithUTF8String:argv[i]]];
                CGImageRef cg = ns ? [ns CGImageForProposedRect:NULL context:nil hints:nil] : NULL;
                if (!cg) { printf("%s\t\n", argv[i]); continue; }
                VNRecognizeTextRequest *req = [[VNRecognizeTextRequest alloc] init];
                req.recognitionLevel = VNRequestTextRecognitionLevelAccurate;
                req.usesLanguageCorrection = NO;
                VNImageRequestHandler *h = [[VNImageRequestHandler alloc] initWithCGImage:cg options:@{}];
                NSError *err = nil;
                [h performRequests:@[req] error:&err];
                NSMutableString *out = [NSMutableString string];
                for (VNRecognizedTextObservation *o in req.results) {
                    VNRecognizedText *t = [[o topCandidates:1] firstObject];
                    if (t) [out appendFormat:@"%@ ", t.string];
                }
                printf("%s\t%s\n", argv[i], out.UTF8String ?: "");
            }
        }
    }
    return 0;
}

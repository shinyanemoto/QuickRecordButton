#import <Cocoa/Cocoa.h>
#import <ApplicationServices/ApplicationServices.h>

@interface AppDelegate : NSObject <NSApplicationDelegate>
@property (strong) NSStatusItem *statusItem;
@end

@implementation AppDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)notification {
    self.statusItem = [[NSStatusBar systemStatusBar] statusItemWithLength:NSVariableStatusItemLength];
    NSStatusBarButton *button = self.statusItem.button;
    
    // Use system symbol for recording, fallback to text if not available
    if (@available(macOS 11.0, *)) {
        button.image = [NSImage imageWithSystemSymbolName:@"record.circle" accessibilityDescription:@"Record"];
    }
    
    if (!button.image) {
        button.title = @"Rec";
    }
    
    button.title = @""; // Ensure no title if we have an image
    button.target = self;
    button.action = @selector(statusBarButtonClicked:);
}

- (void)statusBarButtonClicked:(id)sender {
    NSDictionary *options = @{(__bridge id)kAXTrustedCheckOptionPrompt: @YES};
    if (AXIsProcessTrustedWithOptions((__bridge CFDictionaryRef)options)) {
        [self triggerShortcut];
    }
}

- (void)triggerShortcut {
    CGKeyCode fiveKey = 0x17; // '5'
    CGEventSourceRef src = CGEventSourceCreate(kCGEventSourceStateHIDSystemState);
    CGEventFlags flags = kCGEventFlagMaskCommand | kCGEventFlagMaskShift;
    
    CGEventRef keyDown = CGEventCreateKeyboardEvent(src, fiveKey, true);
    CGEventSetFlags(keyDown, flags);
    CGEventRef keyUp = CGEventCreateKeyboardEvent(src, fiveKey, false);
    CGEventSetFlags(keyUp, flags);
    
    CGEventPost(kCGHIDEventTap, keyDown);
    CGEventPost(kCGHIDEventTap, keyUp);
    
    CFRelease(keyDown);
    CFRelease(keyUp);
    CFRelease(src);
}

@end

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        NSApplication *app = [NSApplication sharedApplication];
        AppDelegate *delegate = [[AppDelegate alloc] init];
        app.delegate = delegate;
        [app run];
    }
    return 0;
}

// Godot iOS plugin: asks StoreKit for the system review dialog. The system decides whether to show it.
// The consuming game compiles this against the headers of its own Godot version (see README).
#import <StoreKit/StoreKit.h>
#import <UIKit/UIKit.h>

#include "core/config/engine.h"
#include "core/object/class_db.h"
#include "core/object/object.h"
#include "register_types.h"

class SyntaxCircusStoreReview : public Object {
    GDCLASS(SyntaxCircusStoreReview, Object);
protected:
    static void _bind_methods() {
        ClassDB::bind_method(D_METHOD("request_review"), &SyntaxCircusStoreReview::request_review);
    }
public:
    bool request_review() {
        @autoreleasepool {
            for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
                if (scene.activationState != UISceneActivationStateForegroundActive || ![scene isKindOfClass:UIWindowScene.class]) {
                    continue;
                }
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
                // The replacement (AppStore.requestReview) is Swift only; this still works.
                [SKStoreReviewController requestReviewInScene:(UIWindowScene *)scene];
#pragma clang diagnostic pop
                return true;
            }
            return false;
        }
    }
};

static SyntaxCircusStoreReview *store_review = nullptr;

// Godot's iOS export invokes these entry points from the .gdip descriptor.
void syntaxcircus_store_review_init() {
    if (store_review != nullptr) {
        return;
    }
    ClassDB::register_class<SyntaxCircusStoreReview>();
    store_review = memnew(SyntaxCircusStoreReview);
    Engine::get_singleton()->add_singleton(Engine::Singleton("SyntaxCircusStoreReview", store_review));
}

void syntaxcircus_store_review_deinit() {
    if (store_review != nullptr) {
        Engine::get_singleton()->remove_singleton("SyntaxCircusStoreReview");
        memdelete(store_review);
        store_review = nullptr;
    }
}

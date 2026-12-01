#import <Preferences/PSListController.h>
#import <ContactsUI/ContactsUI.h>

@interface CCBGRootListController : PSListController <CNContactPickerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>
@property (nonatomic, strong) NSString *selectedNumber;
@property (nonatomic, assign) BOOL pickingDefault;
@end

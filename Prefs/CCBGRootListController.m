#import "CCBGRootListController.h"

@implementation CCBGRootListController

- (NSArray *)specifiers {
	if (!_specifiers) {
		_specifiers = [self loadSpecifiersFromPlistName:@"Root" target:self];
	}
	return _specifiers;
}

- (void)pickContactAndPhoto {
    self.pickingDefault = NO;
    CNContactPickerViewController *picker = [[CNContactPickerViewController alloc] init];
    picker.delegate = self;
    picker.displayedPropertyKeys = @[CNContactPhoneNumbersKey];
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)pickDefaultPhoto {
    self.pickingDefault = YES;
    self.selectedNumber = @"default";
    [self openPhotoGallery];
}

- (void)contactPicker:(CNContactPickerViewController *)picker didSelectContactProperty:(CNContactProperty *)contactProperty {
    CNPhoneNumber *phone = contactProperty.value;
    NSString *raw = phone.stringValue;
    NSString *digits = [[raw componentsSeparatedByCharactersInSet:[[NSCharacterSet decimalDigitCharacterSet] invertedSet]] componentsJoinedByString:@""];
    if (digits.length >= 7) {
        self.selectedNumber = [digits substringFromIndex:digits.length - 7];
    } else {
        self.selectedNumber = digits;
    }
    
    [picker dismissViewControllerAnimated:YES completion:^{
        [self openPhotoGallery];
    }];
}

- (void)openPhotoGallery {
    UIImagePickerController *imgPicker = [[UIImagePickerController alloc] init];
    imgPicker.delegate = self;
    imgPicker.sourceType = UIImagePickerControllerSourceTypePhotoLibrary;
    [self presentViewController:imgPicker animated:YES completion:nil];
}

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey, id> *)info {
    UIImage *chosenImage = info[UIImagePickerControllerOriginalImage];
    if (chosenImage && self.selectedNumber.length > 0) {
        NSString *folder = @"/var/mobile/Media/CallBG";
        [[NSFileManager defaultManager] createDirectoryAtPath:folder withIntermediateDirectories:YES attributes:nil error:nil];
        
        NSString *savePath = [NSString stringWithFormat:@"%@/%@.jpg", folder, self.selectedNumber];
        NSData *jpgData = UIImageJPEGRepresentation(chosenImage, 0.85);
        [jpgData writeToFile:savePath atomically:YES];
    }
    
    [picker dismissViewControllerAnimated:YES completion:^{
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Готово!" message:@"Фон успешно сохранен." preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"ОК" style:UIAlertActionStyleDefault handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
    }];
}

- (void)clearAllBackgrounds {
    NSString *folder = @"/var/mobile/Media/CallBG";
    [[NSFileManager defaultManager] removeItemAtPath:folder error:nil];
    
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Очищено" message:@"Все установленные фоны удалены." preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"ОК" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

@end

#import <UIKit/UIKit.h>

// Standalone information page registered with WeChat's plugin manager.
// Uses only public UIKit classes so it works regardless of WeChat private APIs.

@interface WCDuoStyleInfoViewController : UIViewController <UITableViewDataSource, UITableViewDelegate>
@end

@implementation WCDuoStyleInfoViewController

static NSString * const kWCDSiteURL = @"https://ppq.ppqm.cc/";

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"WCDuoStyle";
    self.view.backgroundColor = [UIColor systemGroupedBackgroundColor];

    UITableView *tableView = [[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStyleInsetGrouped];
    tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:@"WCDInfoCell"];
    [self.view addSubview:tableView];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 2;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return section == 0 ? 2 : 1;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return section == 0 ? @"插件信息" : @"相关链接";
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"WCDInfoCell" forIndexPath:indexPath];
    cell.textLabel.text = nil;
    cell.detailTextLabel.text = nil;
    cell.accessoryType = UITableViewCellAccessoryNone;
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.textLabel.textColor = [UIColor labelColor];

    if (indexPath.section == 0) {
        if (indexPath.row == 0) {
            cell.textLabel.text = @"名称";
            UILabel *value = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 180, 44)];
            value.text = @"WCDuoStyle";
            value.textColor = [UIColor secondaryLabelColor];
            value.textAlignment = NSTextAlignmentRight;
            cell.accessoryView = value;
        } else {
            cell.textLabel.text = @"版本";
            UILabel *value = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 180, 44)];
            value.text = @"1.3.0";
            value.textColor = [UIColor secondaryLabelColor];
            value.textAlignment = NSTextAlignmentRight;
            cell.accessoryView = value;
        }
    } else {
        cell.textLabel.text = @"访问网站";
        cell.textLabel.textColor = [UIColor systemBlueColor];
        cell.selectionStyle = UITableViewCellSelectionStyleDefault;
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        cell.accessoryView = nil;
    }
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    if (indexPath.section == 1 && indexPath.row == 0) {
        NSURL *url = [NSURL URLWithString:kWCDSiteURL];
        if (url) {
            UIApplication *app = UIApplication.sharedApplication;
            if ([app canOpenURL:url]) {
                [app openURL:url options:@{} completionHandler:nil];
            }
        }
    }
}

@end

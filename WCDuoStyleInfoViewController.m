#import <UIKit/UIKit.h>

// Standalone information + enable/disable page registered with WeChat's plugin manager.
// Uses only public UIKit classes so it works regardless of WeChat private APIs.

static NSString * const kWCDSiteURL = @"https://ppq.ppqm.cc/";
static NSString * const kWCDEnabledKey = @"WCDuoStyle.Enabled";

@interface WCDuoStyleInfoViewController : UIViewController <UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, strong) UISwitch *enableSwitch;
@end

@implementation WCDuoStyleInfoViewController

+ (BOOL)isEnabled {
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    if ([defaults objectForKey:kWCDEnabledKey] == nil) {
        return YES; // enabled by default
    }
    return [defaults boolForKey:kWCDEnabledKey];
}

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

    self.enableSwitch = [[UISwitch alloc] init];
    [self.enableSwitch setOn:[WCDuoStyleInfoViewController isEnabled] animated:NO];
    [self.enableSwitch addTarget:self action:@selector(switchChanged:) forControlEvents:UIControlEventValueChanged];
}

- (void)switchChanged:(UISwitch *)sender {
    [[NSUserDefaults standardUserDefaults] setBool:sender.isOn forKey:kWCDEnabledKey];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 3;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) return 3;
    return 1;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    if (section == 0) return @"开关";
    if (section == 1) return @"插件信息";
    return @"相关链接";
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    if (section == 0) return @"关闭后请重启微信生效。";
    return nil;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"WCDInfoCell" forIndexPath:indexPath];
    cell.textLabel.text = nil;
    cell.detailTextLabel.text = nil;
    cell.accessoryType = UITableViewCellAccessoryNone;
    cell.accessoryView = nil;
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.textLabel.textColor = [UIColor labelColor];

    if (indexPath.section == 0) {
        if (indexPath.row == 0) {
            cell.textLabel.text = @"启用 WCDuoStyle";
            cell.accessoryView = self.enableSwitch;
        } else if (indexPath.row == 1) {
            cell.textLabel.text = @"状态";
            UILabel *value = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 180, 44)];
            value.text = self.enableSwitch.isOn ? @"开启（重启后生效）" : @"已关闭（重启后生效）";
            value.textColor = [UIColor secondaryLabelColor];
            value.textAlignment = NSTextAlignmentRight;
            cell.accessoryView = value;
        } else {
            cell.textLabel.text = @"⚠️ 关闭后需重启微信";
            cell.textLabel.font = [UIFont systemFontOfSize:13];
            cell.textLabel.textColor = [UIColor secondaryLabelColor];
        }
    } else if (indexPath.section == 1) {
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
    }
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    if (indexPath.section == 2 && indexPath.row == 0) {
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

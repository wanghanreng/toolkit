import { DateUtils } from './src/main/ets/utils/DateUtils';

@Entry
@Component
@Preview
struct Index {
  // 字符串工具使用
  // @State uuid: string = StringUtils.generateUUID();
  // @State isValid: boolean = StringUtils.isEmail('test@example.com');
  // @State masked: string = StringUtils.maskPhone("13812345678");
  // 日期工具使用
  @State now: string = DateUtils.format(new Date(), 'yyyy-MM-dd HH:mm:ss');
  @State relative: string = DateUtils.fromNow(new Date(Date.now() - 3600000)); // "1小时前"
  // 数学工具使用
  // @State percent: number = MathKit.percentage(45, 100); // 45
  // @State formatted: string = MathKit.formatNumber(1234567); // "1,234,567"
  // 设备信息工具使用
  // @State model: string = DeviceInfo.getModel();
  // @State osVersion: string = DeviceInfo.getOSVersion();

  build() {
    Column({ space: 20 }) {
      // Text(this.uuid)
      // Text(this.isValid ? '是' : '否')
      // Text(this.masked)
      Text(this.now)
      Text(this.relative)
      // Text(`${this.percent}`)
      // Text(this.formatted)
      // Text(this.model)
      // Text(this.osVersion)
    }
    .height('100%')
    .width('100%')
    .padding(20)
  }
}
import { UIContext } from '@kit.ArkUI';

@Entry
@Component
export struct HydrationWave {
  @State currentMl: number = 0;
  @State dailyGoal: number = 2000;
  @State dropScale: number = 1.0;
  @State showCelebration: boolean = false;
  private ui!: UIContext;

  aboutToAppear(): void {
    this.ui = this.getUIContext();
  }

  private animateProgress(target: number): void {
    const step = 5;
    const timer = setInterval(() => {
      if (this.currentMl >= target) {
        clearInterval(timer);
        return;
      }
      this.currentMl += step;
    }, 16);
  }

  private onDropTap(): void {
    if (this.currentMl >= this.dailyGoal) {
      return;
    }

    const target = Math.min(this.currentMl + 250, this.dailyGoal);
    this.animateProgress(target);

    this.dropScale = 1.15;
    setTimeout(() => {
      this.dropScale = 1.0;
    }, 250);

    if (target >= this.dailyGoal) {
      this.showCelebration = true;
    }
  }

  build(): void {
    Column() {
      Text('Hydration Wave')
        .fontSize(12)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 6 });

      Stack({ alignContent: Alignment.Center }) {
        Image($r('app.media.drop'))
          .width(70 * this.dropScale)
          .height(70 * this.dropScale)
          .animation({
            duration: 50,
            curve: Curve.EaseOut
          })
          .onClick(() => {
            this.onDropTap();
          })
      }
      .width(80)
      .height(80)
      .margin({ bottom: 6 })

      Text(`${this.currentMl} / ${this.dailyGoal} ml`)
        .fontSize(8)
        .fontWeight(FontWeight.Medium)
        .fontColor(Color.White)
        .margin({ top: 12 });

      if (this.showCelebration) {
        Text('🎉 Goal Achieved! Great job!')
          .fontSize(12)
          .fontWeight(FontWeight.Bold)
          .fontColor('#00d0ff')
          .margin({ top: 10 });
      }
    }
    .height('100%')
    .width('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .backgroundColor('#101820');
  }
}

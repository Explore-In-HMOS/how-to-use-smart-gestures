@Entry
@Component
struct Index {
  aboutToAppear(): void {
    this.getUIContext().getFocusController().activate(true, false);
  }

  aboutToDisappear(): void {
    this.getUIContext().getFocusController().activate(false);
  }

  build() {
    Row({ space: 32 }) {
      Button('<')
        .onClick(() => {
          console.info('Left')
        })
        .layoutWeight(1)
        .defaultFocus(true)

      Button('>')
        .onClick(() => {
          console.info('Right')
        })
        .layoutWeight(1)
    }
    .size({ width: '100%', height: '100%' })
    .padding('10%')
  }
}
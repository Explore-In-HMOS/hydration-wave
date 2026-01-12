@Entry
@Component
struct Scene2 {
  text: string = '';
  controller: TextInputController = new TextInputController();
  color: string = '#fdecc949';

  build() {
    Column() {
      TextInput({
        text: this.text,
        placeholder: 'input your word...',
        controller: this.controller
      })
        .placeholderColor(Color.Grey)
        .placeholderFont({ size: 14, weight: 400 })
        .caretColor(Color.Blue)
        .width('95%')
        .height(40)
        .margin(20)
        .fontSize(14)
        .fontColor(Color.Black)
        .backgroundColor(this.color)
        .onChange((value: string) => {
          this.text = value;
          if (this.text.length >
            0) { // Check if there is any input; if length is greater than zero, then there is input, otherwise not
            this.color = '#ff0fe7d5';
          } else {
            this.color = '#fdecc949';
          }
        })
    }
  }
}
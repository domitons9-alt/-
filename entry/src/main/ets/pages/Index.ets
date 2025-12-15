@Entry
@Component
struct Index {

  @State playerX: number = 150;


  @State obstaclesX: number[] = [50, 150, 250];
  @State obstaclesY: number[] = [-100, -300, -500];

  @State speed: number = 4;
  @State isGameOver: boolean = false;
  @State score: number = 0;

  onPageShow() {
    this.gameLoop();
  }

  gameLoop() {
    if (this.isGameOver) {
      return;
    }


    for (let i = 0; i < 3; i++) {
      this.obstaclesY[i] += this.speed;


      if (Math.abs(this.playerX - this.obstaclesX[i]) < 40 &&
        this.obstaclesY[i] > 360) {
        this.isGameOver = true;
        return;
      }


      if (this.obstaclesY[i] > 600) {
        this.obstaclesY[i] = -100 - Math.random() * 300;
        this.obstaclesX[i] = 30 + Math.random() * 280;


        this.score += 1;
        if (this.speed < 15) {
          this.speed += 0.3;
        }
      }
    }


    setTimeout(() => {
      this.gameLoop();
    }, 16);
  }

  build() {
    Column() {

      if (this.isGameOver) {
        Text("GAME OVER")
          .fontSize(40)
          .fontColor(Color.Red)
          .margin({ top: 150 });

        Text("得分：" + this.score)
          .fontSize(20)
          .margin({ top: 10 });

        Button("重新开始")
          .margin({ top: 40 })
          .onClick(() => {
            this.resetGame();
          });

      } else {


        Text("得分：" + this.score + "   速度：" + this.speed.toFixed(1))
          .fontSize(16)
          .margin({ top: 10 });


        Stack() {


          Image($r('app.media.bullet'))
            .width(20)
            .height(20)
            .position({ x: this.obstaclesX[0], y: this.obstaclesY[0] });

          Image($r('app.media.bullet'))
            .width(20)
            .height(20)
            .position({ x: this.obstaclesX[1], y: this.obstaclesY[1] });

          Image($r('app.media.bullet'))
            .width(20)
            .height(20)
            .position({ x: this.obstaclesX[2], y: this.obstaclesY[2] });


          Image($r('app.media.player'))
            .width(60)
            .height(60)
            .position({ x: this.playerX, y: 380 });

        }
        .width("100%")
        .height(450)
        .backgroundColor("#eeeeee");

        // 控制按钮
        Row() {
          Button("<")
            .onClick(() => {
              if (this.playerX > 10) {
                this.playerX -= 20;
              }
            })
            .margin(20);

          Button(">")
            .onClick(() => {
              if (this.playerX < 300) {
                this.playerX += 20;
              }
            })
            .margin(20);
        }
        .justifyContent(FlexAlign.Center);
      }
    }
    .width("100%")
    .height("100%");
  }

  resetGame() {
    this.isGameOver = false;
    this.score = 0;
    this.speed = 4;

    // 障碍物重置
    for (let i = 0; i < 3; i++) {
      this.obstaclesY[i] = -100 - i * 200;
      this.obstaclesX[i] = 30 + Math.random() * 280;
    }

    this.gameLoop();
  }
}
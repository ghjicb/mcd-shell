.class Lcom/ghjicb/mcd/DriverPicker$4;
.super Ljava/lang/Object;
.source "DriverPicker.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ghjicb/mcd/DriverPicker;->showDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$sel:[I

.field final synthetic val$values:[Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;[Ljava/lang/String;[I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lcom/ghjicb/mcd/DriverPicker$4;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/ghjicb/mcd/DriverPicker$4;->val$values:[Ljava/lang/String;

    iput-object p3, p0, Lcom/ghjicb/mcd/DriverPicker$4;->val$sel:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 104
    iget-object p1, p0, Lcom/ghjicb/mcd/DriverPicker$4;->val$c:Landroid/content/Context;

    iget-object p2, p0, Lcom/ghjicb/mcd/DriverPicker$4;->val$values:[Ljava/lang/String;

    iget-object v0, p0, Lcom/ghjicb/mcd/DriverPicker$4;->val$sel:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    aget-object p2, p2, v0

    invoke-static {p1, p2}, Lcom/ghjicb/mcd/DriverPicker;->setChoice(Landroid/content/Context;Ljava/lang/String;)V

    .line 105
    iget-object p0, p0, Lcom/ghjicb/mcd/DriverPicker$4;->val$c:Landroid/content/Context;

    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_17

    const-string p1, "\u9a71\u52a8\u5df2\u9009\u62e9\uff0c\u4e0b\u6b21\u542f\u52a8\u6e38\u620f\u751f\u6548"

    goto :goto_19

    :cond_17
    const-string p1, "Driver selected, takes effect on next game launch"

    :goto_19
    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

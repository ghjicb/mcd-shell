.class Lcom/ghjicb/mcd/DriverPicker$5;
.super Ljava/lang/Object;
.source "DriverPicker.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ghjicb/mcd/DriverPicker;->deleteFlow(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 216
    iput-object p1, p0, Lcom/ghjicb/mcd/DriverPicker$5;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 218
    iget-object p1, p0, Lcom/ghjicb/mcd/DriverPicker$5;->val$c:Landroid/content/Context;

    invoke-static {p1}, Lcom/ghjicb/mcd/DriverPicker;->customDriver(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    .line 219
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    .line 220
    iget-object p2, p0, Lcom/ghjicb/mcd/DriverPicker$5;->val$c:Landroid/content/Context;

    invoke-static {p2}, Lcom/ghjicb/mcd/DriverPicker;->choice(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "custom"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1f

    iget-object p2, p0, Lcom/ghjicb/mcd/DriverPicker$5;->val$c:Landroid/content/Context;

    const-string v0, "builtin"

    invoke-static {p2, v0}, Lcom/ghjicb/mcd/DriverPicker;->setChoice(Landroid/content/Context;Ljava/lang/String;)V

    .line 221
    :cond_1f
    iget-object p0, p0, Lcom/ghjicb/mcd/DriverPicker$5;->val$c:Landroid/content/Context;

    if-eqz p1, :cond_2d

    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_2a

    const-string p1, "\u5df2\u5220\u9664\u7528\u6237\u9a71\u52a8"

    goto :goto_2c

    :cond_2a
    const-string p1, "User driver deleted"

    :goto_2c
    goto :goto_36

    :cond_2d
    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_34

    const-string p1, "\u5220\u9664\u5931\u8d25"

    goto :goto_36

    :cond_34
    const-string p1, "Delete failed"

    :goto_36
    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

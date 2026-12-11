.class Lcom/ghjicb/mcd/GameActivity$8;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ghjicb/mcd/GameActivity;->startCopy(Ljava/io/File;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ghjicb/mcd/GameActivity;

.field final synthetic val$source:Ljava/io/File;

.field final synthetic val$target:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/ghjicb/mcd/GameActivity;Ljava/io/File;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1093
    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$8;->this$0:Lcom/ghjicb/mcd/GameActivity;

    iput-object p2, p0, Lcom/ghjicb/mcd/GameActivity$8;->val$source:Ljava/io/File;

    iput-object p3, p0, Lcom/ghjicb/mcd/GameActivity$8;->val$target:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1096
    new-instance v0, Lcom/ghjicb/mcd/GameActivity$8$1;

    invoke-direct {v0, p0}, Lcom/ghjicb/mcd/GameActivity$8$1;-><init>(Lcom/ghjicb/mcd/GameActivity$8;)V

    .line 1118
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity$8;->this$0:Lcom/ghjicb/mcd/GameActivity;

    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity$8;->val$target:Ljava/io/File;

    invoke-static {v1, v2, v0}, Lcom/ghjicb/mcd/BundledPackInstaller;->install(Landroid/content/Context;Ljava/io/File;Lcom/ghjicb/mcd/PackInstaller$Listener;)Lcom/ghjicb/mcd/PackInstaller$Result;

    move-result-object v0

    .line 1119
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity$8;->val$target:Ljava/io/File;

    invoke-static {v2}, Lcom/ghjicb/mcd/PackInstaller;->describe(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "pack install -> "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "McdShell"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1121
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity$8;->this$0:Lcom/ghjicb/mcd/GameActivity;

    new-instance v2, Lcom/ghjicb/mcd/GameActivity$8$2;

    invoke-direct {v2, p0, v0}, Lcom/ghjicb/mcd/GameActivity$8$2;-><init>(Lcom/ghjicb/mcd/GameActivity$8;Lcom/ghjicb/mcd/PackInstaller$Result;)V

    invoke-virtual {v1, v2}, Lcom/ghjicb/mcd/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

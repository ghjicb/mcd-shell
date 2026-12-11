.class Lcom/ghjicb/mcd/DriverPicker$3;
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


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/ghjicb/mcd/DriverPicker$3;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 100
    iget-object p0, p0, Lcom/ghjicb/mcd/DriverPicker$3;->val$c:Landroid/content/Context;

    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->-$$Nest$smdeleteFlow(Landroid/content/Context;)V

    return-void
.end method

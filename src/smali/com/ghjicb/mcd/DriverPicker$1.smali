.class Lcom/ghjicb/mcd/DriverPicker$1;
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
.field final synthetic val$sel:[I


# direct methods
.method constructor <init>([I)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lcom/ghjicb/mcd/DriverPicker$1;->val$sel:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 94
    iget-object p0, p0, Lcom/ghjicb/mcd/DriverPicker$1;->val$sel:[I

    const/4 p1, 0x0

    aput p2, p0, p1

    return-void
.end method

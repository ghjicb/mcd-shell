.class final Lcom/ghjicb/mcd/PadOverlay$Ctl;
.super Ljava/lang/Object;
.source "PadOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ghjicb/mcd/PadOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Ctl"
.end annotation


# instance fields
.field final bit:J

.field final defFx:F

.field final defFy:F

.field final defScale:F

.field fx:F

.field fy:F

.field final kind:I

.field final name:Ljava/lang/String;

.field pic:Landroid/graphics/Bitmap;

.field final png:Ljava/lang/String;

.field scale:F

.field skinScale:F


# direct methods
.method constructor <init>(Ljava/lang/String;JFFILandroid/graphics/Bitmap;FLjava/lang/String;)V
    .registers 11

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 90
    iput v0, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->skinScale:F

    .line 93
    iput-object p1, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    .line 94
    iput-wide p2, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->bit:J

    .line 95
    iput p4, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->defFx:F

    .line 96
    iput p5, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->defFy:F

    .line 97
    iput p4, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->fx:F

    .line 98
    iput p5, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->fy:F

    .line 99
    iput p6, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    .line 100
    iput-object p9, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->png:Ljava/lang/String;

    .line 101
    iput-object p7, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->pic:Landroid/graphics/Bitmap;

    .line 102
    iput p8, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->defScale:F

    .line 103
    iput p8, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->scale:F

    return-void
.end method

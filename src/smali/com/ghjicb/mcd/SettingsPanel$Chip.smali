.class final Lcom/ghjicb/mcd/SettingsPanel$Chip;
.super Ljava/lang/Object;
.source "SettingsPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ghjicb/mcd/SettingsPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Chip"
.end annotation


# instance fields
.field enabled:Z

.field index:I

.field final rect:Landroid/graphics/RectF;

.field row:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->rect:Landroid/graphics/RectF;

    return-void
.end method

.method synthetic constructor <init>(Lcom/ghjicb/mcd/SettingsPanel-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel$Chip;-><init>()V

    return-void
.end method

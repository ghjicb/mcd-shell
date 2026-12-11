.class final Lcom/ghjicb/mcd/SettingsPanel$Row;
.super Ljava/lang/Object;
.source "SettingsPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ghjicb/mcd/SettingsPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Row"
.end annotation


# instance fields
.field current:I

.field final enabled:[Z

.field final kind:I

.field final note:Ljava/lang/String;

.field final opts:[Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V
    .registers 7

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel$Row;->kind:I

    .line 89
    iput-object p2, p0, Lcom/ghjicb/mcd/SettingsPanel$Row;->title:Ljava/lang/String;

    .line 90
    iput-object p3, p0, Lcom/ghjicb/mcd/SettingsPanel$Row;->opts:[Ljava/lang/String;

    .line 91
    iput-object p4, p0, Lcom/ghjicb/mcd/SettingsPanel$Row;->enabled:[Z

    .line 92
    iput p5, p0, Lcom/ghjicb/mcd/SettingsPanel$Row;->current:I

    .line 93
    iput-object p6, p0, Lcom/ghjicb/mcd/SettingsPanel$Row;->note:Ljava/lang/String;

    return-void
.end method

.class public final Lcom/nx/android/game/Native;
.super Ljava/lang/Object;
.source "Native.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native audioGet()I
.end method

.method public static native audioSet(I)V
.end method

.method public static native externalSurface(Landroid/view/Surface;)V
.end method

.method public static native frontCaps()I
.end method

.method public static native hold(Z)V
.end method

.method public static native key(IIIIII)Z
.end method

.method public static native keyScan(IIIIIII)Z
.end method

.method public static native lifecycle(I)V
.end method

.method public static native menuGet(I)I
.end method

.method public static native menuSet(ID)V
.end method

.method public static native padDevices(I)V
.end method

.method public static native padInput(JIIII[I[F[F)V
.end method

.method public static native perfGameMode(I)V
.end method

.method public static native perfPinGet()I
.end method

.method public static native perfPinSet(I)V
.end method

.method public static native perfSample()[J
.end method

.method public static native setEnv(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public static native setSurface(Landroid/view/Surface;)V
.end method

.method public static native start(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;Landroid/content/Context;)Z
.end method

.method public static native textRequest()Ljava/lang/String;
.end method

.method public static native textResult(ZLjava/lang/String;)V
.end method

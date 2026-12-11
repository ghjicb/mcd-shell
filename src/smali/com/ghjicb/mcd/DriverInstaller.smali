.class final Lcom/ghjicb/mcd/DriverInstaller;
.super Ljava/lang/Object;
.source "DriverInstaller.java"


# static fields
.field static final ASSET:Ljava/lang/String; = "drivers/Turnip_Gen8_V39/libvulkan_freedreno.so"

.field static final DIR:Ljava/lang/String; = "Turnip_Gen8_V39"

.field static final EXPECTED_BYTES:J = 0xd594b0L

.field static final NAME:Ljava/lang/String; = "libvulkan_freedreno.so"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static ensure(Ljava/io/InputStream;Ljava/io/File;J)Ljava/io/File;
    .registers 12

    .line 59
    invoke-static {p1, p2, p3}, Lcom/ghjicb/mcd/DriverInstaller;->ready(Ljava/io/File;J)Z

    move-result v0

    if-nez v0, :cond_80

    const/4 v0, 0x0

    if-eqz p0, :cond_8f

    if-eqz p1, :cond_8f

    .line 61
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 62
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_24

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_24

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_24

    return-object v0

    .line 63
    :cond_24
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".partial"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 65
    :try_start_40
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_45
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_45} :catch_8c

    const/high16 v3, 0x10000

    .line 66
    :try_start_47
    new-array v3, v3, [B

    const-wide/16 v4, 0x0

    .line 68
    :goto_4b
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, 0x0

    if-lez v6, :cond_58

    .line 69
    invoke-virtual {v2, v3, v7, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_55
    .catchall {:try_start_47 .. :try_end_55} :catchall_82

    int-to-long v6, v6

    add-long/2addr v4, v6

    goto :goto_4b

    .line 72
    :cond_58
    :try_start_58
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5b} :catch_8c

    cmp-long p0, v4, p2

    if-eqz p0, :cond_63

    .line 79
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return-object v0

    .line 82
    :cond_63
    invoke-virtual {v1, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_76

    .line 84
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 85
    invoke-virtual {v1, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_76

    .line 87
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return-object v0

    :cond_76
    const/4 p0, 0x1

    .line 93
    invoke-virtual {p1, p0, v7}, Ljava/io/File;->setReadable(ZZ)Z

    .line 94
    invoke-static {p1, p2, p3}, Lcom/ghjicb/mcd/DriverInstaller;->ready(Ljava/io/File;J)Z

    move-result p0

    if-eqz p0, :cond_81

    :cond_80
    return-object p1

    :cond_81
    return-object v0

    :catchall_82
    move-exception p0

    .line 65
    :try_start_83
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_87

    goto :goto_8b

    :catchall_87
    move-exception p1

    :try_start_88
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8b
    throw p0
    :try_end_8c
    .catch Ljava/io/IOException; {:try_start_88 .. :try_end_8c} :catch_8c

    .line 74
    :catch_8c
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_8f
    return-object v0
.end method

.method static ready(Ljava/io/File;J)Z
    .registers 5

    if-eqz p0, :cond_12

    .line 48
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long p0, v0, p1

    if-nez p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method static target(Ljava/io/File;)Ljava/io/File;
    .registers 5

    .line 43
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    const-string v3, "drivers"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "Turnip_Gen8_V39"

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "libvulkan_freedreno.so"

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

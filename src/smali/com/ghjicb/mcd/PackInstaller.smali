.class public final Lcom/ghjicb/mcd/PackInstaller;
.super Ljava/lang/Object;
.source "PackInstaller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ghjicb/mcd/PackInstaller$Listener;,
        Lcom/ghjicb/mcd/PackInstaller$Result;
    }
.end annotation


# static fields
.field public static final PARTIAL:Ljava/lang/String; = ".partial"

.field public static final RESERVE_BYTES:J = 0x10000000L


# instance fields
.field private copied:J

.field private lastPercent:I

.field private final listener:Lcom/ghjicb/mcd/PackInstaller$Listener;

.field private final source:Ljava/io/File;

.field private final target:Ljava/io/File;

.field private total:J


# direct methods
.method public constructor <init>(Ljava/io/File;Ljava/io/File;Lcom/ghjicb/mcd/PackInstaller$Listener;)V
    .registers 5

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 78
    iput v0, p0, Lcom/ghjicb/mcd/PackInstaller;->lastPercent:I

    .line 81
    iput-object p1, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    .line 82
    iput-object p2, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    .line 83
    iput-object p3, p0, Lcom/ghjicb/mcd/PackInstaller;->listener:Lcom/ghjicb/mcd/PackInstaller$Listener;

    return-void
.end method

.method private copyFile(Ljava/io/File;Ljava/io/File;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 269
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 270
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-nez v2, :cond_1f

    .line 271
    iget-wide v2, p0, Lcom/ghjicb/mcd/PackInstaller;->copied:J

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/ghjicb/mcd/PackInstaller;->copied:J

    .line 272
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PackInstaller;->progress(Ljava/lang/String;)V

    return-void

    .line 275
    :cond_1f
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_44

    .line 277
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_44

    .line 278
    new-instance p0, Ljava/io/IOException;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "cannot replace "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 281
    :cond_44
    new-instance v2, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".partial"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 282
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    const-wide/16 v4, 0x0

    if-eqz v3, :cond_6d

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v6

    goto :goto_6e

    :cond_6d
    move-wide v6, v4

    :goto_6e
    cmp-long v3, v6, v0

    if-lez v3, :cond_91

    .line 284
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_92

    .line 285
    new-instance p0, Ljava/io/IOException;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "cannot reset "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_91
    move-wide v4, v6

    .line 289
    :cond_92
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_c3

    .line 290
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_c3

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v6

    if-nez v6, :cond_c3

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_c3

    .line 291
    new-instance p0, Ljava/io/IOException;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "cannot create "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 293
    :cond_c3
    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v6, "r"

    invoke-direct {v3, p1, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 294
    :try_start_ca
    new-instance v6, Ljava/io/RandomAccessFile;

    const-string v7, "rw"

    invoke-direct {v6, v2, v7}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_d1
    .catchall {:try_start_ca .. :try_end_d1} :catchall_187

    .line 295
    :try_start_d1
    invoke-virtual {v3, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 296
    invoke-virtual {v6, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    const/high16 v7, 0x100000

    .line 297
    new-array v7, v7, [B

    .line 300
    :goto_db
    invoke-virtual {v3, v7}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v8

    if-lez v8, :cond_f4

    const/4 v9, 0x0

    .line 301
    invoke-virtual {v6, v7, v9, v8}, Ljava/io/RandomAccessFile;->write([BII)V

    int-to-long v8, v8

    add-long/2addr v4, v8

    .line 303
    iget-wide v10, p0, Lcom/ghjicb/mcd/PackInstaller;->copied:J

    add-long/2addr v10, v8

    iput-wide v10, p0, Lcom/ghjicb/mcd/PackInstaller;->copied:J

    .line 304
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/ghjicb/mcd/PackInstaller;->progress(Ljava/lang/String;)V
    :try_end_f3
    .catchall {:try_start_d1 .. :try_end_f3} :catchall_17d

    goto :goto_db

    :cond_f4
    cmp-long v7, v4, v0

    if-nez v7, :cond_146

    .line 309
    :try_start_f8
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V
    :try_end_fb
    .catchall {:try_start_f8 .. :try_end_fb} :catchall_187

    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    .line 310
    invoke-virtual {v2, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_137

    .line 312
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_110

    invoke-virtual {v2, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_137

    .line 313
    :cond_110
    new-instance p0, Ljava/io/IOException;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cannot rename "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " to "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 316
    :cond_137
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/io/File;->setLastModified(J)Z

    .line 319
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PackInstaller;->progress(Ljava/lang/String;)V

    return-void

    .line 307
    :cond_146
    :try_start_146
    new-instance p0, Ljava/io/IOException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "short copy "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " ("

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_17d
    .catchall {:try_start_146 .. :try_end_17d} :catchall_17d

    :catchall_17d
    move-exception p0

    .line 293
    :try_start_17e
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V
    :try_end_181
    .catchall {:try_start_17e .. :try_end_181} :catchall_182

    goto :goto_186

    :catchall_182
    move-exception p1

    :try_start_183
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_186
    throw p0
    :try_end_187
    .catchall {:try_start_183 .. :try_end_187} :catchall_187

    :catchall_187
    move-exception p0

    :try_start_188
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_18b
    .catchall {:try_start_188 .. :try_end_18b} :catchall_18c

    goto :goto_190

    :catchall_18c
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_190
    throw p0
.end method

.method private copyTree(Ljava/io/File;Ljava/io/File;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 252
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_31

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_31

    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_31

    .line 253
    new-instance p0, Ljava/io/IOException;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "cannot create "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 255
    :cond_31
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_55

    .line 259
    new-instance p1, Lcom/ghjicb/mcd/PackInstaller$0;

    invoke-direct {p1}, Lcom/ghjicb/mcd/PackInstaller$0;-><init>()V

    invoke-static {v0, p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 260
    array-length p1, v0

    const/4 v1, 0x0

    :goto_41
    if-ge v1, p1, :cond_54

    aget-object v2, v0, v1

    .line 261
    new-instance v3, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v2, v3}, Lcom/ghjicb/mcd/PackInstaller;->copyTree(Ljava/io/File;Ljava/io/File;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    :cond_54
    return-void

    .line 257
    :cond_55
    new-instance p0, Ljava/io/IOException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "cannot list "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 265
    :cond_6e
    invoke-direct {p0, p1, p2}, Lcom/ghjicb/mcd/PackInstaller;->copyFile(Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

.method public static describe(Ljava/io/File;)Ljava/lang/String;
    .registers 8

    .line 239
    new-instance v0, Ljava/io/File;

    const-string v1, ".mcd_pack_state"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 240
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_17

    .line 241
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_14

    const-string p0, "\u65e0\u6807\u8bb0"

    goto :goto_16

    :cond_14
    const-string p0, "No marking"

    :goto_16
    return-object p0

    .line 243
    :cond_17
    invoke-static {v0}, Lcom/ghjicb/mcd/PackInstaller;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ghjicb/mcd/PackState;->parse(Ljava/lang/String;)Lcom/ghjicb/mcd/PackState;

    move-result-object p0

    .line 244
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackState;->state()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackState;->bytes()J

    move-result-wide v1

    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackState;->entries()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 245
    const-string v4, "finished"

    const-string v5, ""

    invoke-virtual {p0, v4, v5}, Lcom/ghjicb/mcd/PackState;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_50

    invoke-virtual {p0, v4, v5}, Lcom/ghjicb/mcd/PackState;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, " finished="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_50
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "state="

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " bytes="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " entries="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static dropStalePartials(Ljava/io/File;)V
    .registers 6

    .line 323
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_28

    .line 327
    array-length v0, p0

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_28

    aget-object v2, p0, v1

    .line 328
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_16

    .line 329
    invoke-static {v2}, Lcom/ghjicb/mcd/PackInstaller;->dropStalePartials(Ljava/io/File;)V

    goto :goto_25

    .line 330
    :cond_16
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".partial"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 331
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_25
    :goto_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_28
    return-void
.end method

.method static gb(J)Ljava/lang/String;
    .registers 5

    const-wide/32 v0, 0x40000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1c

    .line 439
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f GB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1c
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_38

    .line 442
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.0f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 444
    :cond_38
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.0f KB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hasPlayableAssets(Ljava/io/File;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2e

    .line 213
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 216
    new-instance v1, Ljava/io/File;

    const-string v2, "RomFS"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 217
    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    .line 218
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_2e

    if-eqz v2, :cond_2e

    array-length v1, v2

    if-lez v1, :cond_2e

    new-instance v1, Ljava/io/File;

    const-string v2, "nx2a-data.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 219
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_2e

    const/4 p0, 0x1

    return p0

    :cond_2e
    return v0
.end method

.method public static isComplete(Ljava/io/File;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2a

    .line 227
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 230
    new-instance v1, Ljava/io/File;

    const-string v2, ".mcd_pack_state"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 231
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_17

    return v0

    .line 234
    :cond_17
    new-instance v0, Lcom/ghjicb/mcd/PackInstaller;

    const/4 v2, 0x0

    invoke-direct {v0, v2, p0, v2}, Lcom/ghjicb/mcd/PackInstaller;-><init>(Ljava/io/File;Ljava/io/File;Lcom/ghjicb/mcd/PackInstaller$Listener;)V

    invoke-static {v1}, Lcom/ghjicb/mcd/PackInstaller;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ghjicb/mcd/PackState;->parse(Ljava/lang/String;)Lcom/ghjicb/mcd/PackState;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/ghjicb/mcd/PackInstaller;->looksComplete(Lcom/ghjicb/mcd/PackState;)Z

    move-result p0

    return p0

    :cond_2a
    return v0
.end method

.method static synthetic lambda$copyTree$1(Ljava/io/File;Ljava/io/File;)I
    .registers 2

    .line 259
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$install$0(Ljava/io/File;Ljava/io/File;)I
    .registers 2

    .line 148
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private message(Ljava/lang/String;)V
    .registers 2

    .line 373
    iget-object p0, p0, Lcom/ghjicb/mcd/PackInstaller;->listener:Lcom/ghjicb/mcd/PackInstaller$Listener;

    if-eqz p0, :cond_7

    .line 374
    invoke-interface {p0, p1}, Lcom/ghjicb/mcd/PackInstaller$Listener;->onMessage(Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method private progress(Ljava/lang/String;)V
    .registers 9

    .line 360
    iget-object v0, p0, Lcom/ghjicb/mcd/PackInstaller;->listener:Lcom/ghjicb/mcd/PackInstaller$Listener;

    if-eqz v0, :cond_1a

    .line 363
    iget-wide v3, p0, Lcom/ghjicb/mcd/PackInstaller;->total:J

    const-wide/16 v1, 0x0

    cmp-long v1, v3, v1

    if-gtz v1, :cond_f

    const/16 v1, 0x64

    goto :goto_16

    :cond_f
    iget-wide v1, p0, Lcom/ghjicb/mcd/PackInstaller;->copied:J

    const-wide/16 v5, 0x64

    mul-long/2addr v1, v5

    div-long/2addr v1, v3

    long-to-int v1, v1

    .line 365
    :goto_16
    iget v2, p0, Lcom/ghjicb/mcd/PackInstaller;->lastPercent:I

    if-ne v1, v2, :cond_1b

    :cond_1a
    return-void

    .line 368
    :cond_1b
    iput v1, p0, Lcom/ghjicb/mcd/PackInstaller;->lastPercent:I

    .line 369
    iget-wide v1, p0, Lcom/ghjicb/mcd/PackInstaller;->copied:J

    move-object v5, p1

    invoke-interface/range {v0 .. v5}, Lcom/ghjicb/mcd/PackInstaller$Listener;->onProgress(JJLjava/lang/String;)V

    return-void
.end method

.method private readState()Lcom/ghjicb/mcd/PackState;
    .registers 2

    .line 381
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackInstaller;->stateFile()Ljava/io/File;

    move-result-object p0

    .line 382
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 385
    :cond_c
    invoke-static {p0}, Lcom/ghjicb/mcd/PackInstaller;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ghjicb/mcd/PackState;->parse(Ljava/lang/String;)Lcom/ghjicb/mcd/PackState;

    move-result-object p0

    return-object p0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    .line 421
    :try_start_0
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_7} :catch_2d

    .line 422
    :try_start_7
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x10000

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int p0, v1

    new-array p0, p0, [B

    .line 423
    invoke-virtual {v0, p0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 424
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_23

    .line 425
    :try_start_1f
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_22} :catch_2d

    return-object v1

    :catchall_23
    move-exception p0

    .line 421
    :try_start_24
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    goto :goto_2c

    :catchall_28
    move-exception v0

    :try_start_29
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2c
    throw p0
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2d} :catch_2d

    .line 426
    :catch_2d
    const-string p0, ""

    return-object p0
.end method

.method public static sizeOf(Ljava/io/File;)J
    .registers 7

    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    return-wide v0

    .line 343
    :cond_5
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 344
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".partial"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    return-wide v0

    :cond_18
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    .line 346
    :cond_1d
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_24

    return-wide v0

    .line 351
    :cond_24
    array-length v2, p0

    const/4 v3, 0x0

    :goto_26
    if-ge v3, v2, :cond_32

    aget-object v4, p0, v3

    .line 352
    invoke-static {v4}, Lcom/ghjicb/mcd/PackInstaller;->sizeOf(Ljava/io/File;)J

    move-result-wide v4

    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    :cond_32
    return-wide v0
.end method

.method private writeFailed(Lcom/ghjicb/mcd/PackState;Ljava/lang/String;)V
    .registers 7

    .line 408
    const-string v0, "failed"

    invoke-static {v0}, Lcom/ghjicb/mcd/PackState;->of(Ljava/lang/String;)Lcom/ghjicb/mcd/PackState;

    move-result-object v0

    .line 409
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    const-string v2, ""

    if-nez v1, :cond_e

    move-object v1, v2

    goto :goto_12

    :cond_e
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    :goto_12
    const-string v3, "source"

    invoke-virtual {v0, v3, v1}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    :cond_1f
    const-string v1, "target"

    invoke-virtual {v0, v1, v2}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    const-string v1, "error"

    invoke-virtual {v0, v1, p2}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p2

    const-string v1, "at"

    invoke-virtual {v0, v1, p2}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_4c

    .line 414
    invoke-virtual {p1}, Lcom/ghjicb/mcd/PackState;->entries()Ljava/util/List;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/ghjicb/mcd/PackState;->setEntries(Ljava/util/List;)V

    .line 415
    invoke-virtual {p1}, Lcom/ghjicb/mcd/PackState;->bytes()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    const-string p2, "bytes"

    invoke-virtual {v0, p2, p1}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    :cond_4c
    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/PackInstaller;->writeState(Lcom/ghjicb/mcd/PackState;)V

    return-void
.end method

.method private writeState(Lcom/ghjicb/mcd/PackState;)V
    .registers 6

    .line 389
    iget-object v0, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_38

    iget-object v0, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_38

    iget-object v0, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_38

    .line 390
    iget-object p1, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_27

    const-string v1, "\u65e0\u6cd5\u521b\u5efa\u76ee\u6807\u76ee\u5f55\uff0c\u72b6\u6001\u672a\u5199\u5165\uff1a"

    goto :goto_29

    :cond_27
    const-string v1, "Cannot create target directory, state not written: "

    :goto_29
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    return-void

    .line 393
    :cond_38
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackInstaller;->stateFile()Ljava/io/File;

    move-result-object v0

    .line 394
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    const-string v3, ".mcd_pack_state.new"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 396
    :try_start_45
    invoke-virtual {p1}, Lcom/ghjicb/mcd/PackState;->encode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/ghjicb/mcd/PackInstaller;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 397
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_65

    .line 398
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_5e

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_65

    .line 399
    :cond_5e
    invoke-virtual {p1}, Lcom/ghjicb/mcd/PackState;->encode()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ghjicb/mcd/PackInstaller;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_65} :catch_66

    :cond_65
    return-void

    :catch_66
    move-exception p1

    .line 403
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_74

    const-string v1, "\u65e0\u6cd5\u5199\u5165\u72b6\u6001\u6587\u4ef6\uff1a"

    goto :goto_76

    :cond_74
    const-string v1, "Cannot write state file: "

    :goto_76
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    return-void
.end method

.method private static writeText(Ljava/io/File;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 431
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "rw"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-wide/16 v1, 0x0

    .line 432
    :try_start_9
    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 433
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_19

    .line 434
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :catchall_19
    move-exception p0

    .line 431
    :try_start_1a
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    goto :goto_22

    :catchall_1e
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_22
    throw p0
.end method


# virtual methods
.method public install()Lcom/ghjicb/mcd/PackInstaller$Result;
    .registers 13

    .line 96
    invoke-direct {p0}, Lcom/ghjicb/mcd/PackInstaller;->readState()Lcom/ghjicb/mcd/PackState;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 97
    invoke-virtual {v0}, Lcom/ghjicb/mcd/PackState;->done()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/PackInstaller;->looksComplete(Lcom/ghjicb/mcd/PackState;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 98
    iget-object v0, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_21

    const-string v2, "\u5df2\u627e\u5230\u5b8c\u6574\u8d44\u4ea7\uff0c\u8df3\u8fc7\u590d\u5236\uff1a"

    goto :goto_23

    :cond_21
    const-string v2, "Complete assets found, skipping copy: "

    :goto_23
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 99
    sget-object p0, Lcom/ghjicb/mcd/PackInstaller$Result;->SKIPPED:Lcom/ghjicb/mcd/PackInstaller$Result;

    return-object p0

    .line 101
    :cond_34
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    if-eqz v1, :cond_2cc

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_2cc

    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_2cc

    .line 107
    :try_start_46
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_85

    .line 108
    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_5f

    const-string v1, "\u6e90\u76ee\u5f55\u4e0e\u76ee\u6807\u76ee\u5f55\u76f8\u540c\uff0c\u65e0\u9700\u590d\u5236"

    goto :goto_61

    :cond_5f
    const-string v1, "Source and target are the same directory, no copy needed"

    :goto_61
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 109
    sget-object p0, Lcom/ghjicb/mcd/PackInstaller$Result;->SKIPPED:Lcom/ghjicb/mcd/PackInstaller$Result;
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_66} :catch_67

    return-object p0

    :catch_67
    move-exception v1

    .line 112
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_75

    const-string v3, "\u65e0\u6cd5\u89e3\u6790\u76ee\u5f55\u8def\u5f84\uff1a"

    goto :goto_77

    :cond_75
    const-string v3, "Cannot resolve directory path: "

    :goto_77
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 114
    :cond_85
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_bc

    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_bc

    .line 115
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_a4

    const-string v3, "\u65e0\u6cd5\u521b\u5efa\u76ee\u6807\u76ee\u5f55\uff1a"

    goto :goto_a6

    :cond_a4
    const-string v3, "Cannot create target directory: "

    :goto_a6
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 116
    const-string v1, "cannot create target"

    invoke-direct {p0, v0, v1}, Lcom/ghjicb/mcd/PackInstaller;->writeFailed(Lcom/ghjicb/mcd/PackState;Ljava/lang/String;)V

    .line 117
    sget-object p0, Lcom/ghjicb/mcd/PackInstaller$Result;->FAILED:Lcom/ghjicb/mcd/PackInstaller$Result;

    return-object p0

    .line 119
    :cond_bc
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    invoke-static {v1}, Lcom/ghjicb/mcd/PackInstaller;->sizeOf(Ljava/io/File;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ghjicb/mcd/PackInstaller;->total:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-gtz v1, :cond_f1

    .line 123
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_d9

    const-string v3, "\u8d44\u4ea7\u6e90\u76ee\u5f55\u662f\u7a7a\u7684\uff1a"

    goto :goto_db

    :cond_d9
    const-string v3, "Asset source directory is empty: "

    :goto_db
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 124
    const-string v1, "source empty"

    invoke-direct {p0, v0, v1}, Lcom/ghjicb/mcd/PackInstaller;->writeFailed(Lcom/ghjicb/mcd/PackState;Ljava/lang/String;)V

    .line 125
    sget-object p0, Lcom/ghjicb/mcd/PackInstaller$Result;->SOURCE_EMPTY:Lcom/ghjicb/mcd/PackInstaller$Result;

    return-object p0

    .line 127
    :cond_f1
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v1

    cmp-long v3, v1, v3

    if-lez v3, :cond_158

    .line 128
    iget-wide v3, p0, Lcom/ghjicb/mcd/PackInstaller;->total:J

    const-wide/32 v5, 0x10000000

    add-long/2addr v5, v3

    cmp-long v5, v1, v5

    if-gez v5, :cond_158

    .line 129
    invoke-static {v3, v4}, Lcom/ghjicb/mcd/PackInstaller;->gb(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2}, Lcom/ghjicb/mcd/PackInstaller;->gb(J)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    sget-boolean v6, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v6, :cond_116

    const-string v6, "\u53ef\u7528\u7a7a\u95f4\u4e0d\u8db3\uff1a\u9700\u8981 "

    goto :goto_118

    :cond_116
    const-string v6, "Not enough free space: need "

    :goto_118
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-boolean v5, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v5, :cond_126

    const-string v5, "\uff0c\u53ef\u7528 "

    goto :goto_128

    :cond_126
    const-string v5, ", available "

    :goto_128
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 130
    iget-wide v3, p0, Lcom/ghjicb/mcd/PackInstaller;->total:J

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "no space need="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " usable="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/ghjicb/mcd/PackInstaller;->writeFailed(Lcom/ghjicb/mcd/PackState;Ljava/lang/String;)V

    .line 131
    sget-object p0, Lcom/ghjicb/mcd/PackInstaller$Result;->NO_SPACE:Lcom/ghjicb/mcd/PackInstaller$Result;

    return-object p0

    .line 133
    :cond_158
    const-string v0, "copying"

    invoke-static {v0}, Lcom/ghjicb/mcd/PackState;->of(Ljava/lang/String;)Lcom/ghjicb/mcd/PackState;

    move-result-object v0

    .line 134
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "source"

    invoke-virtual {v0, v2, v1}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v3, "target"

    invoke-virtual {v0, v3, v1}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    iget-wide v4, p0, Lcom/ghjicb/mcd/PackInstaller;->total:J

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    const-string v4, "bytes"

    invoke-virtual {v0, v4, v1}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    const-string v5, "started"

    invoke-virtual {v0, v5, v1}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/PackInstaller;->writeState(Lcom/ghjicb/mcd/PackState;)V

    .line 139
    iget-wide v5, p0, Lcom/ghjicb/mcd/PackInstaller;->total:J

    invoke-static {v5, v6}, Lcom/ghjicb/mcd/PackInstaller;->gb(J)Ljava/lang/String;

    move-result-object v1

    iget-object v5, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    sget-boolean v8, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v8, :cond_1aa

    const-string v8, "\u5f00\u59cb\u590d\u5236 "

    goto :goto_1ac

    :cond_1aa
    const-string v8, "Starting copy "

    :goto_1ac
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "\uff1a"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u2192 "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 141
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 142
    iget-object v5, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_202

    .line 144
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_1ea

    const-string v3, "\u65e0\u6cd5\u5217\u51fa\u6e90\u76ee\u5f55\uff1a"

    goto :goto_1ec

    :cond_1ea
    const-string v3, "Cannot list source directory: "

    :goto_1ec
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 145
    const-string v1, "cannot list source"

    invoke-direct {p0, v0, v1}, Lcom/ghjicb/mcd/PackInstaller;->writeFailed(Lcom/ghjicb/mcd/PackState;Ljava/lang/String;)V

    .line 146
    sget-object p0, Lcom/ghjicb/mcd/PackInstaller$Result;->FAILED:Lcom/ghjicb/mcd/PackInstaller$Result;

    return-object p0

    .line 148
    :cond_202
    new-instance v6, Lcom/ghjicb/mcd/PackInstaller$1;

    invoke-direct {v6}, Lcom/ghjicb/mcd/PackInstaller$1;-><init>()V

    invoke-static {v5, v6}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 150
    :try_start_20a
    array-length v6, v5

    const/4 v7, 0x0

    :goto_20c
    if-ge v7, v6, :cond_234

    aget-object v8, v5, v7

    .line 151
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, ".partial"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_231

    .line 154
    new-instance v9, Ljava/io/File;

    iget-object v10, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v8, v9}, Lcom/ghjicb/mcd/PackInstaller;->copyTree(Ljava/io/File;Ljava/io/File;)V

    .line 155
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_231
    .catch Ljava/io/IOException; {:try_start_20a .. :try_end_231} :catch_2a4

    :cond_231
    add-int/lit8 v7, v7, 0x1

    goto :goto_20c

    .line 164
    :cond_234
    iget-object v0, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-static {v0}, Lcom/ghjicb/mcd/PackInstaller;->dropStalePartials(Ljava/io/File;)V

    .line 165
    const-string v0, "done"

    invoke-static {v0}, Lcom/ghjicb/mcd/PackState;->of(Ljava/lang/String;)Lcom/ghjicb/mcd/PackState;

    move-result-object v0

    .line 166
    iget-object v5, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    iget-object v2, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    iget-wide v2, p0, Lcom/ghjicb/mcd/PackInstaller;->total:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "finished"

    invoke-virtual {v0, v3, v2}, Lcom/ghjicb/mcd/PackState;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PackState;->setEntries(Ljava/util/List;)V

    .line 171
    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/PackInstaller;->writeState(Lcom/ghjicb/mcd/PackState;)V

    .line 172
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    iget-wide v1, p0, Lcom/ghjicb/mcd/PackInstaller;->total:J

    invoke-static {v1, v2}, Lcom/ghjicb/mcd/PackInstaller;->gb(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_280

    const-string v3, "\u590d\u5236\u5b8c\u6210\uff1a"

    goto :goto_282

    :cond_280
    const-string v3, "Copy complete: "

    :goto_282
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_290

    const-string v2, " \u4e2a\u9876\u5c42\u6761\u76ee\uff0c"

    goto :goto_292

    :cond_290
    const-string v2, " top-level entries, "

    :goto_292
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 173
    sget-object p0, Lcom/ghjicb/mcd/PackInstaller$Result;->DONE:Lcom/ghjicb/mcd/PackInstaller$Result;

    return-object p0

    :catch_2a4
    move-exception v1

    .line 158
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    sget-boolean v4, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v4, :cond_2b2

    const-string v4, "\u590d\u5236\u5931\u8d25\uff1a"

    goto :goto_2b4

    :cond_2b2
    const-string v4, "Copy failed: "

    :goto_2b4
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 159
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/ghjicb/mcd/PackInstaller;->writeFailed(Lcom/ghjicb/mcd/PackState;Ljava/lang/String;)V

    .line 160
    sget-object p0, Lcom/ghjicb/mcd/PackInstaller$Result;->FAILED:Lcom/ghjicb/mcd/PackInstaller$Result;

    return-object p0

    .line 102
    :cond_2cc
    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->source:Ljava/io/File;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_2db

    const-string v3, "\u8d44\u4ea7\u6e90\u76ee\u5f55\u4e0d\u5b58\u5728\u6216\u4e0d\u53ef\u8bfb\uff1a"

    goto :goto_2dd

    :cond_2db
    const-string v3, "Asset source directory missing or unreadable: "

    :goto_2dd
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    .line 103
    const-string v1, "source missing"

    invoke-direct {p0, v0, v1}, Lcom/ghjicb/mcd/PackInstaller;->writeFailed(Lcom/ghjicb/mcd/PackState;Ljava/lang/String;)V

    .line 104
    sget-object p0, Lcom/ghjicb/mcd/PackInstaller$Result;->SOURCE_MISSING:Lcom/ghjicb/mcd/PackInstaller$Result;

    return-object p0
.end method

.method public looksComplete(Lcom/ghjicb/mcd/PackState;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_4b

    .line 191
    invoke-virtual {p1}, Lcom/ghjicb/mcd/PackState;->done()Z

    move-result p1

    if-eqz p1, :cond_4b

    .line 194
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    const-string v2, "RomFS"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 195
    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    .line 196
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_3f

    if-eqz v1, :cond_3f

    array-length p1, v1

    if-eqz p1, :cond_3f

    .line 200
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    const-string v2, "nx2a-data.json"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_3d

    .line 201
    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_37

    const-string p1, "\u7f3a\u5c11 nx2a-data.json\uff0c\u5c06\u91cd\u65b0\u590d\u5236"

    goto :goto_39

    :cond_37
    const-string p1, "Missing nx2a-data.json, will copy again"

    :goto_39
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    return v0

    :cond_3d
    const/4 p0, 0x1

    return p0

    .line 197
    :cond_3f
    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_46

    const-string p1, "RomFS \u7f3a\u5931\u6216\u4e3a\u7a7a\uff0c\u5c06\u91cd\u65b0\u590d\u5236"

    goto :goto_48

    :cond_46
    const-string p1, "RomFS missing or empty, will copy again"

    :goto_48
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PackInstaller;->message(Ljava/lang/String;)V

    :cond_4b
    return v0
.end method

.method public stateFile()Ljava/io/File;
    .registers 3

    .line 88
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lcom/ghjicb/mcd/PackInstaller;->target:Ljava/io/File;

    const-string v1, ".mcd_pack_state"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

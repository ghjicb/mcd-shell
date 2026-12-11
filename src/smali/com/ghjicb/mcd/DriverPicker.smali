.class final Lcom/ghjicb/mcd/DriverPicker;
.super Ljava/lang/Object;
.source "DriverPicker.java"


# static fields
.field static final CHOICE_BUILTIN:Ljava/lang/String; = "builtin"

.field static final CHOICE_CUSTOM:Ljava/lang/String; = "custom"

.field static final CHOICE_SYSTEM:Ljava/lang/String; = "system"

.field static final KEY:Ljava/lang/String; = "driver_choice"

.field static final PREFS:Ljava/lang/String; = "mcd_shell"

.field static final REQ_PICK:I = 0x4d44

.field static final SO_NAME:Ljava/lang/String; = "libvulkan_freedreno.so"


# direct methods
.method static bridge synthetic -$$Nest$smdeleteFlow(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->deleteFlow(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smpick(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->pick(Landroid/content/Context;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static choice(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 44
    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "driver_choice"

    const-string v1, "builtin"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_f

    return-object v1

    :cond_f
    return-object p0
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/FileOutputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/high16 v0, 0x10000

    .line 203
    new-array v0, v0, [B

    .line 205
    :goto_4
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_f

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_4

    :cond_f
    return-void
.end method

.method static customDir(Landroid/content/Context;)Ljava/io/File;
    .registers 4

    .line 53
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "drivers"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "user"

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_1b

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_1b
    return-object v0
.end method

.method static customDriver(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 59
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->customDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v1, "libvulkan_freedreno.so"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static deleteFlow(Landroid/content/Context;)V
    .registers 3

    .line 209
    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->hasCustom(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 210
    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_d

    const-string v0, "\u6ca1\u6709\u53ef\u5220\u9664\u7684\u7528\u6237\u9a71\u52a8"

    goto :goto_f

    :cond_d
    const-string v0, "No user driver to delete"

    :goto_f
    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 213
    :cond_18
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_24

    const-string v1, "\u5220\u9664\u7528\u6237\u9a71\u52a8"

    goto :goto_26

    :cond_24
    const-string v1, "Delete user driver"

    .line 214
    :goto_26
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_31

    const-string v1, "\u5220\u9664\u540e\u82e5\u5f53\u524d\u6b63\u9009\u7528\u5b83\uff0c\u5c06\u56de\u9000\u5230\u5185\u7f6e\u9a71\u52a8\u3002\u786e\u5b9a\u5220\u9664\uff1f"

    goto :goto_33

    :cond_31
    const-string v1, "After deletion, if it is currently selected it falls back to the built-in driver. Delete?"

    .line 215
    :goto_33
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/ghjicb/mcd/DriverPicker$5;

    invoke-direct {v1, p0}, Lcom/ghjicb/mcd/DriverPicker$5;-><init>(Landroid/content/Context;)V

    .line 216
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_43

    const-string p0, "\u5220\u9664"

    goto :goto_45

    :cond_43
    const-string p0, "Delete"

    :goto_45
    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_50

    const-string v0, "\u53d6\u6d88"

    goto :goto_52

    :cond_50
    const-string v0, "Cancel"

    :goto_52
    const/4 v1, 0x0

    .line 224
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 225
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static handleResult(Landroid/content/Context;IILandroid/content/Intent;)V
    .registers 6

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_7

    const-string v0, "\u5bfc\u5165\u5931\u8d25\uff1a"

    goto :goto_9

    :cond_7
    const-string v0, "Import failed: "

    :goto_9
    const/16 v1, 0x4d44

    if-ne p1, v1, :cond_98

    const/4 p1, -0x1

    if-ne p2, p1, :cond_98

    if-eqz p3, :cond_98

    .line 127
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_98

    .line 128
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    const/4 p2, 0x1

    const/4 p3, 0x0

    .line 131
    :try_start_1e
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p3

    if-nez p3, :cond_3e

    .line 132
    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_2f

    const-string p1, "\u65e0\u6cd5\u8bfb\u53d6\u6240\u9009\u6587\u4ef6"

    goto :goto_31

    :cond_2f
    const-string p1, "Cannot read the selected file"

    :goto_31
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_38
    .catchall {:try_start_1e .. :try_end_38} :catchall_72

    if-eqz p3, :cond_98

    .line 143
    :try_start_3a
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_3d

    :catchall_3d
    return-void

    .line 133
    :cond_3e
    :try_start_3e
    invoke-static {p0, p3}, Lcom/ghjicb/mcd/DriverPicker;->install(Landroid/content/Context;Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_5a

    .line 135
    const-string p1, "custom"

    invoke-static {p0, p1}, Lcom/ghjicb/mcd/DriverPicker;->setChoice(Landroid/content/Context;Ljava/lang/String;)V

    .line 136
    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_50

    const-string p1, "\u5df2\u5bfc\u5165\u5e76\u9009\u7528\u8be5\u9a71\u52a8\uff0c\u4e0b\u6b21\u542f\u52a8\u6e38\u620f\u751f\u6548"

    goto :goto_52

    :cond_50
    const-string p1, "Driver imported and selected, takes effect on next game launch"

    :goto_52
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_6e

    .line 138
    :cond_5a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_6e
    .catchall {:try_start_3e .. :try_end_6e} :catchall_72

    .line 143
    :goto_6e
    :try_start_6e
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_71
    .catchall {:try_start_6e .. :try_end_71} :catchall_98

    return-void

    :catchall_72
    move-exception p1

    .line 141
    :try_start_73
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_8b
    .catchall {:try_start_73 .. :try_end_8b} :catchall_91

    if-eqz p3, :cond_98

    .line 143
    :try_start_8d
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_90
    .catchall {:try_start_8d .. :try_end_90} :catchall_98

    goto :goto_98

    :catchall_91
    move-exception p0

    if-eqz p3, :cond_97

    :try_start_94
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_97
    .catchall {:try_start_94 .. :try_end_97} :catchall_97

    .line 144
    :catchall_97
    :cond_97
    throw p0

    :catchall_98
    :cond_98
    :goto_98
    return-void
.end method

.method static hasCustom(Landroid/content/Context;)Z
    .registers 5

    .line 63
    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->customDriver(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 64
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static install(Landroid/content/Context;Ljava/io/InputStream;)Ljava/lang/String;
    .registers 9

    .line 152
    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->customDriver(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 153
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".partial"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 155
    :try_start_20
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 p1, 0x4

    .line 157
    invoke-virtual {v1, p1}, Ljava/io/BufferedInputStream;->mark(I)V

    .line 158
    new-array v2, p1, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_2d
    if-ge v4, p1, :cond_39

    rsub-int/lit8 v5, v4, 0x4

    .line 161
    invoke-virtual {v1, v2, v4, v5}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v5

    if-ltz v5, :cond_39

    add-int/2addr v4, v5

    goto :goto_2d

    .line 165
    :cond_39
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->reset()V

    if-ne v4, p1, :cond_a9

    .line 166
    aget-byte v4, v2, v3

    const/16 v5, 0x50

    if-ne v4, v5, :cond_a9

    const/4 v4, 0x1

    aget-byte v5, v2, v4

    const/16 v6, 0x4b

    if-ne v5, v6, :cond_a9

    const/4 v5, 0x2

    aget-byte v5, v2, v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_a9

    aget-byte v2, v2, v6

    if-ne v2, p1, :cond_a9

    .line 169
    new-instance p1, Ljava/util/zip/ZipInputStream;

    invoke-direct {p1, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 170
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5f
    .catchall {:try_start_20 .. :try_end_5f} :catchall_fc

    .line 174
    :cond_5f
    :try_start_5f
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_7f

    .line 175
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_5f

    .line 176
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 177
    const-string v5, ".so"

    invoke-virtual {v2, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5f

    .line 178
    invoke-static {p1, v1}, Lcom/ghjicb/mcd/DriverPicker;->copy(Ljava/io/InputStream;Ljava/io/FileOutputStream;)V

    move v3, v4

    .line 182
    :cond_7f
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V

    if-nez v3, :cond_9a

    .line 183
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_8b

    const-string p0, "zip \u91cc\u6ca1\u6709 .so"

    goto :goto_8d

    :cond_8b
    const-string p0, "no .so inside the zip"
    :try_end_8d
    .catchall {:try_start_5f .. :try_end_8d} :catchall_a1

    .line 185
    :goto_8d
    :try_start_8d
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 186
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_93
    .catchall {:try_start_8d .. :try_end_93} :catchall_fc

    .line 198
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_e8

    return-object p0

    .line 185
    :cond_9a
    :try_start_9a
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 186
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->close()V

    goto :goto_b7

    :catchall_a1
    move-exception p0

    .line 185
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 186
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->close()V

    .line 187
    throw p0

    .line 189
    :cond_a9
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_ae
    .catchall {:try_start_9a .. :try_end_ae} :catchall_fc

    .line 190
    :try_start_ae
    invoke-static {v1, p1}, Lcom/ghjicb/mcd/DriverPicker;->copy(Ljava/io/InputStream;Ljava/io/FileOutputStream;)V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_b4
    .catchall {:try_start_ae .. :try_end_b4} :catchall_f7

    :try_start_b4
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 192
    :goto_b7
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_d3

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p1

    if-nez p1, :cond_d3

    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_ca

    const-string p0, "\u65e0\u6cd5\u8986\u76d6\u65e7\u9a71\u52a8"

    goto :goto_cc

    :cond_ca
    const-string p0, "Cannot overwrite old driver"
    :try_end_cc
    .catchall {:try_start_b4 .. :try_end_cc} :catchall_fc

    .line 198
    :goto_cc
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_e8

    return-object p0

    .line 193
    :cond_d3
    :try_start_d3
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_ec

    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_e0

    const-string p0, "\u65e0\u6cd5\u5199\u5165\u9a71\u52a8\u6587\u4ef6"

    goto :goto_e2

    :cond_e0
    const-string p0, "Cannot write driver file"
    :try_end_e2
    .catchall {:try_start_d3 .. :try_end_e2} :catchall_fc

    .line 198
    :goto_e2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_eb

    :cond_e8
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_eb
    return-object p0

    :cond_ec
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    const/4 p1, 0x0

    if-eqz p0, :cond_f6

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_f6
    return-object p1

    :catchall_f7
    move-exception p0

    .line 190
    :try_start_f8
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    throw p0
    :try_end_fc
    .catchall {:try_start_f8 .. :try_end_fc} :catchall_fc

    :catchall_fc
    move-exception p0

    .line 196
    :try_start_fd
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_101
    .catchall {:try_start_fd .. :try_end_101} :catchall_10b

    .line 198
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_10a

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_10a
    return-object p0

    :catchall_10b
    move-exception p0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_115

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 199
    :cond_115
    throw p0
.end method

.method private static pick(Landroid/content/Context;)V
    .registers 4

    .line 114
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 115
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 117
    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    const/16 v2, 0x4d44

    .line 118
    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    return-void

    :catchall_1a
    move-exception v0

    .line 120
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_28

    const-string v2, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u7ba1\u7406\u5668\uff1a"

    goto :goto_2a

    :cond_28
    const-string v2, "Cannot open file manager: "

    :goto_2a
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 40
    const-string v0, "mcd_shell"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static resolve(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 69
    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->choice(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 70
    const-string v1, "system"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 p0, 0x0

    return-object p0

    .line 71
    :cond_e
    const-string v1, "custom"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 72
    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->customDriver(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 73
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_2f

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2f
    return-object p1
.end method

.method static setChoice(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 49
    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "driver_choice"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static showDialog(Landroid/content/Context;)V
    .registers 8

    const/4 v0, 0x3

    .line 80
    new-array v1, v0, [Ljava/lang/String;

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_a

    const-string v2, "\u7cfb\u7edf GPU \u9a71\u52a8\uff08\u5382\u5546\u81ea\u5e26\uff09"

    goto :goto_c

    :cond_a
    const-string v2, "System GPU driver (vendor)"

    :goto_c
    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_16

    const-string v2, "\u5185\u7f6e\u9a71\u52a8\uff1aTurnip_Gen8_V39"

    goto :goto_18

    :cond_16
    const-string v2, "Built-in driver: Turnip_Gen8_V39"

    :goto_18
    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 83
    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->hasCustom(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_24

    const-string v2, "\uff1alibvulkan_freedreno.so"

    goto :goto_2d

    :cond_24
    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_2b

    const-string v2, "\uff08\u5c1a\u672a\u5bfc\u5165\uff09"

    goto :goto_2d

    :cond_2b
    const-string v2, " (not imported yet)"

    :goto_2d
    sget-boolean v5, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v5, :cond_34

    const-string v5, "\u7528\u6237\u5bfc\u5165"

    goto :goto_36

    :cond_34
    const-string v5, "User import"

    :goto_36
    invoke-virtual {v5, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    aput-object v2, v1, v5

    .line 85
    new-array v2, v0, [Ljava/lang/String;

    const-string v6, "system"

    aput-object v6, v2, v3

    const-string v6, "builtin"

    aput-object v6, v2, v4

    const-string v6, "custom"

    aput-object v6, v2, v5

    .line 86
    invoke-static {p0}, Lcom/ghjicb/mcd/DriverPicker;->choice(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    :goto_4f
    if-ge v3, v0, :cond_5d

    .line 88
    aget-object v6, v2, v3

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5a

    move v4, v3

    :cond_5a
    add-int/lit8 v3, v3, 0x1

    goto :goto_4f

    .line 89
    :cond_5d
    filled-new-array {v4}, [I

    move-result-object v0

    .line 91
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 92
    sget-boolean v5, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v5, :cond_6d

    const-string v5, "\u81ea\u5b9a\u4e49\u9a71\u52a8"

    goto :goto_6f

    :cond_6d
    const-string v5, "Custom driver"

    :goto_6f
    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 93
    new-instance v5, Lcom/ghjicb/mcd/DriverPicker$1;

    invoke-direct {v5, v0}, Lcom/ghjicb/mcd/DriverPicker$1;-><init>([I)V

    invoke-virtual {v3, v1, v4, v5}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 96
    new-instance v1, Lcom/ghjicb/mcd/DriverPicker$2;

    invoke-direct {v1, p0}, Lcom/ghjicb/mcd/DriverPicker$2;-><init>(Landroid/content/Context;)V

    sget-boolean v4, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v4, :cond_86

    const-string v4, "\u5bfc\u5165\u6587\u4ef6\u2026"

    goto :goto_88

    :cond_86
    const-string v4, "Import file\u2026"

    :goto_88
    invoke-virtual {v3, v4, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 99
    new-instance v1, Lcom/ghjicb/mcd/DriverPicker$3;

    invoke-direct {v1, p0}, Lcom/ghjicb/mcd/DriverPicker$3;-><init>(Landroid/content/Context;)V

    sget-boolean v4, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v4, :cond_97

    const-string v4, "\u5220\u9664"

    goto :goto_99

    :cond_97
    const-string v4, "Delete"

    :goto_99
    invoke-virtual {v3, v4, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 102
    new-instance v1, Lcom/ghjicb/mcd/DriverPicker$4;

    invoke-direct {v1, p0, v2, v0}, Lcom/ghjicb/mcd/DriverPicker$4;-><init>(Landroid/content/Context;[Ljava/lang/String;[I)V

    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_a8

    const-string p0, "\u4fdd\u5b58"

    goto :goto_aa

    :cond_a8
    const-string p0, "Save"

    :goto_aa
    invoke-virtual {v3, p0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 108
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

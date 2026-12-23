Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038453;
	b=AvR/mEzD4KSHBI+tDb4RHb+O0j6zZz1x2D2T3fn3cPZkPOawvEtmVsD6E8BRkiUBYHWL
	 FWXN0TpGsmlDOHZuOsZISM6fwzvba/eEciM7DPdBE74d1JuCvUMjRlesP7Qb9ebBJCajz
	 XrWNXw0GD1s6HRubKuEx7ujJlvLppS5PRrp3t0qZeydLkl2F8Lkkif6ZkgYzk9+X/Zt66
	 E8xVbq4Nt/cDAWxxC/JRwdjz7D4dUcNLrlTq82ZSicoRC5HuIDFkAkWNoZg+MqdsV8xad
	 OH+F1m8bjdkLmqLEe0Bkfx/1qN2Rz+9AUvhhr+UPrptjc/uYdrUudUN8RguADxf6szw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hddhawl5fg7YjS8m8+7im5MhjPK31sHQwIExn91OxM4=;
	b=GweM702VVoWX68l0n+tZRu4kmRbfYZPlcsW9d/lwc5QNIqKokjBIeWrp6Cb/cS+ojZm2
	 1fKmYYDupmrafsXuYqtHkT6hxD8Z0DjFyUo2F2YAilsnsLj7X1cXAYTIYecsb/3s4e5uK
	 zNxv+tWIY1LaDPWmbKeHVRnEROxPZKLYbKeva0P3MyEaPpcMK2Xjm0rZc8ZZly6rBjege
	 8RGnV3jkblL4veI7mGGfKhGlUSf7Z7yvf0TR5ZDdOHcoWRQBIHWaE5YbKRnKs9j3UvqeU
	 aViNzcdqVA61O5fzfAfIr/IjiZ7k5ZXy8eEEfp0H+UdQFDA0nRAEZJXQkAJkOoCqWGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRjTvf04;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624CC606A339
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 624CC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRjTvf04
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566b9e2899so315642166b.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 07:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038451; x=1798643251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hddhawl5fg7YjS8m8+7im5MhjPK31sHQwIExn91OxM4=;
        b=VRjTvf04i47acMskeNNf3JZ1QU5g1Ez91sD6223CauyQRuZt7aMFthYGKJBMp7X8+u
         MPbCR7Z/Pg2bm7TVkRejy4T6RpLRcgzNO18mQhtMzNICt6pPfyhaKedRv3pA43CR6MF9
         xb5MPztDFqG2+d8yXLjsQxipaTraAGfTvUnc8r66YlmK2Il+XBHwG1mxdhXCc0QoPAa2
         5/TYv3eTULI6sdUyEM0of24QmPEhK70VzUudEJYAN8qoXwQiTbUa6SGtslYa8/arArLx
         bBjoCUjINMfn+ro5B+Lmi1sW1n79rh8hm8P88f2H+wo8J0WC4PaEiggb8yRVeMi0qq1y
         wMNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038451; x=1798643251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hddhawl5fg7YjS8m8+7im5MhjPK31sHQwIExn91OxM4=;
        b=U7t3Tx4/CTFuiTrIiyvXXMx4LR+RKd5Y3O8AzeiKo4Tkoqi3wbtM4SMmkhxS1a+Sq6
         8+bOWUMMpkh2NE2p9Rq0GWXg0fxs65vkFJIpFTW/2DSGpeA0thWquYfcKUttbbisX9AR
         CPuu9ZqhQdYKixiFVudDTCnIo4YLzER0u5QqXwgs0mwniVEAiRUglDDg7bNV4nX3xwY/
         eJNk1FuTMmi4A8lLwFc8iYowire5LpcYnQyelhZ1COjHqYvqV0B75DVMnnxyeE9BEEAy
         VyVgb/rm+gSPsGpuWZFi3/WscnnHrfZR0JoEF/vTrq0ArmwK7mliTYv3bAJbl/XzqwGu
         AwMQ==
X-Forwarded-Encrypted: i=1; AL+hErGosHMp3nxU6FtHNfdNHwzAaSVm3clVcW1MFlmN0AmISGuav9dtVSsVIP7UDyC9gmsOU+xI7SNOPljvl8VS@vger.kernel.org
X-Gm-Message-State: AB4q+uHzZoOYCxONqGYfljra2Xzvugn4kARHhiWX0Okrvd2tNbTs15nb
	93VmFIz4gW5S0mrHkwAkQGzV+6VeyOOv+gQWjAwUDvYowY/xM8JRLP9xo97UT+QdfgW0Ug==
X-Gm-Gg: AZFdTZeubWzTWoM+I2X8Ddq9GVbqob99VJ/wEF9nk0QBYUF2VKA5ha5kCohFechwnXG
	bBUO0z+Kl/zC1UuJFBeqpD4e57emqiPh3vpM1mdF0iIo4xNVWJ240Ux6Ir2OCsof8PUlUXMqRic
	0WCr2QeEvMpJ7i5viBa1z5yVSgn5cFPp8UCYHOsAFswACYu8ALylNPHgHdgEGh6eDbiP86Z/pAN
	gdEHZuRrAowztNAMr1zKY6BzwVTzGMHjRtir139oc7QrxymIkQB/4yAZpxE4aIpdoA9U9o74cqj
	IORMD/WELc6X2Z7GjqmczkxQJUWw8AH49S5qQajyGu3NKhHI4ma0c8rQDbN8LGYj4BvgGlMYb0y
	ejHAfUoh9+Tjsw7rNMwzndXp0pSbfxBg4ve3/xTOqEVK3+gvdy2B7N/gvTyjbKVZnJ/90h5jOln
	9TMWrqcsd0pjzuWJfwSgfo5Ftf375Uxo3OgB2KYOqYSGVwCZDDsuVBYnXNT/BK575fXK7cu4GkV
	fPZG10BKDnCbQaJXbTJRR1+LA6+YnVkftijb1m1CLWjKjFMEcQOaFsuchcwglBM42afapvZbzlD
	eCHqQmQGZoXJ801VCgW3U5fhwkDyNf8PHZ+fqCtrFVp0J5eMa+/fjS+ucWjAT0ZdqVq/Lsxmy/A
	Jg4tFmT1ldJDt2hUEgevk2IcP4P2amqOhpK9cOEzh9iyPaQ09v1+LZlZosAtSq+oeSuQAVim9ub
	KWbFTzWOzl2yAnm/tfcwwZg087blQ5SjQ5u0+obiI4S4hUg+k9ZYkCbK8xQDS/Jt10cjqc7Eqpj
	cfK
X-Received: by 2002:a17:907:daa:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c59ea8193c2mr427011066b.19.1798038450478;
        Wed, 23 Dec 2026 07:07:30 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca689sm337232666b.28.2026.12.23.07.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:07:29 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org
Cc: Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev,
	syzbot@syzkaller.appspotmail.com
Subject: [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Wed, 23 Dec 2026 16:07:24 +0100
Message-ID: <20261223150726.2436905-2-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a user writes a file path to a configfs attribute such as
lun.0/file and the path resolves to the same configfs filesystem,
lockdep reports a recursive acquisition of the sb_writers lock on the
same superblock. Configfs attributes are regular files, so vfs_write()
acquires sb_writers through file_start_write() before invoking the store
handler. The path through configfs_write_iter(), fsg_store_file(),
fsg_lun_open(), filp_open(), and mnt_want_write() then tries to acquire
sb_writers again. Configfs and sysfs cannot be frozen, so this is a
lockdep violation rather than an actual hang.

The extra write access comes from the last-component lookup done by
filp_open(). For an O_RDWR open with an uncached final component, the
slow lookup calls mnt_want_write(). This recurses into sb_writers when
the backing file is on the same configfs superblock as the attribute
being written.

Resolve the whole path first with kern_path(). Then pass the resolved
path to file_open_root() with an empty name. The empty name opens the
resolved dentry without another last-component lookup, so the
mnt_want_write() path is not entered. Permission checks and the actual
file open still run.

Validate that the resolved inode is a regular file or block device
before opening it. Keep the existing check of the opened file and
release the resolved path after the open attempt.

Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
Link: https://lore.kernel.org/r/b2f6dc55-7c79-4d46-8c1a-e94c41cca331@rowland.harvard.edu
Tested-by: syzbot@syzkaller.appspotmail.com
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
---
Changes in v3:
- Explain why separating path lookup from open avoids recursive
  sb_writers locking.
- Add a comment describing the same-configfs locking constraint.

Changes in v2:
- Restore the file type check after opening the backing file, as requested
  by Alan Stern.
- Keep rc initialized to -EINVAL and use a separate variable for the
  kern_path() error.

v2: https://lore.kernel.org/all/20261221145516.1166281-2-krystianmkaniewski@gmail.com/
v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/

 drivers/usb/gadget/function/storage_common.c | 25 ++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
index f026cb714ee1..4beabb10b44d 100644
--- a/drivers/usb/gadget/function/storage_common.c
+++ b/drivers/usb/gadget/function/storage_common.c
@@ -24,6 +24,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/kstrtox.h>
+#include <linux/namei.h>
 #include <linux/usb/composite.h>
 
 #include "storage_common.h"
@@ -182,21 +183,41 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
 	struct file			*filp = NULL;
 	int				rc = -EINVAL;
 	struct inode			*inode = NULL;
+	struct path			path;
 	loff_t				size;
 	loff_t				num_sectors;
 	loff_t				min_sectors;
 	unsigned int			blkbits;
 	unsigned int			blksize;
+	int				err;
+
+	/*
+	 * Split lookup and open to avoid recursive sb_writers locking for
+	 * a backing file on the same configfs filesystem as this attribute.
+	 */
+	err = kern_path(filename, LOOKUP_FOLLOW, &path);
+	if (err) {
+		LINFO(curlun, "unable to open backing file: %s\n", filename);
+		return err;
+	}
+
+	inode = d_backing_inode(path.dentry);
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
+		LINFO(curlun, "invalid file type: %s\n", filename);
+		path_put(&path);
+		return -EINVAL;
+	}
 
 	/* R/W if we can, R/O if we must */
 	ro = curlun->initially_ro;
 	if (!ro) {
-		filp = filp_open(filename, O_RDWR | O_LARGEFILE, 0);
+		filp = file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
 		if (PTR_ERR(filp) == -EROFS || PTR_ERR(filp) == -EACCES)
 			ro = 1;
 	}
 	if (ro)
-		filp = filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
+		filp = file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
+	path_put(&path);
 	if (IS_ERR(filp)) {
 		LINFO(curlun, "unable to open backing file: %s\n", filename);
 		return PTR_ERR(filp);

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9

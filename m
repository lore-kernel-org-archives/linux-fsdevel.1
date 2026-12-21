Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864923;
	b=2zJJMXSXeFM9DD3Y09mNbg0/8rDyMuFAjOgr3le2HICF3tvpUv7bv3D7glv1YTZlnk64
	 QYXJBRNf0XaTnck8b7QvMHngmz8Vi/vWWgMZwtAB0k6FXc1XHg1xK3gW62iSMDKJj6Evt
	 1TXDzC3sNTIJsQw+BgjQzdPDHHc4X4Ew3H+fIKQJqMfJL6r6laIEl2/UCI3GADOqUnFXN
	 zzwFkmLMa6/xJFUlMjuCuOuXatvRzDPKF7Ja43y9fOgXITyoZrdV02Apx9FgiEdW5qDKW
	 jQhJcc4C2E56fqNm3UVrif1Jc58XIfjuBxNAS5KU7oWimg8YnHE0ijeM/vWoUp9+LuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
	b=GheOfzItjJJMen1DcSR06LEVOCoCbqSBu8J0CkyUfRQMrw+6zbDZ6tV/KGQ/syHlnKQ0
	 JCOqH/fRZ/AkLFA/HHnGB6qAOYk7oF4Cu0dm9Uq6Mni1G07Sro9uSMyhGqqnQ8Zfeh8/R
	 Wi94WUBhKEOsJQXJ23UcKuELtrtbGQqAnBZAveOeEFSZhYJqatqtjEDViE3jTvOEacJsU
	 NncJPwwqm5Yggs50LFGrr3Kn3EKpoJFe9W3IE3jXHfAtY78KF2YoLE2yBv6vr/rNSdm1c
	 O9T1igANensxE711eev9GO8l/VD45+2yY7I2yGYUvgWycOgklglK0htmCgtDVd2/LkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtMZzEkD;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BE5606A334
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63BE5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtMZzEkD
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so1385468a12.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 06:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864921; x=1798469721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
        b=qtMZzEkDarL0aY+oyYoJFQNOX76sm9hAZxSCL0oReqq59ZUZp4wJorVlYgeb6LgBGk
         ZY0ny5y3n5JteCJcJUihcnbf7S+vuEpBEzgOoSIEdJO3pC3qrtcoOWnygNJUnOHjiDX3
         D7U8ksAIwGgYUSml6ZNfFw/xncEq25yhbNBCCzfovIQ6hsN3ZfYyB/oEH+LF6tr0ou3z
         OeBiTpQ3gq14yFtDNVRgroix0qx+LcQS/nGFJVfQMI07qa54ySoUEAy1ahCVteKOj/2N
         FK8okqi71QgZC5Wr9nj5L0rzAuFbPSzxpdZkwthsW3oM7rOWQzMbhJbR818sJqPfpBpW
         mGww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864921; x=1798469721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
        b=BXrE9Oj4WZEIlbgr6xzmdeUKCl8FhQy2PduGz9CGDwfwWjcGo5xJ84Hq6c1fnUlegs
         qawmYLyyZCGkL65dQb8gq1/WnABolLgMaE/fx1p02ap5jPfOHvRrktLjQGfLHclYVbjP
         lNukBPKdKIb5OJX+Wi8gi1gjvgn7xnoQ/W7oiTnV6+sA2UgJGTQbPW6bpjZFDDAy5xPP
         3qZXHbgDiRT6GNkUJY+XVmRjFAGc3idTmtbigz5VRAWUukmuOh+RxwukVl5827BFCqhd
         XJLlzZRQOrGlroQtktZImoJfSKN8BH13dwN90+dZKMPSQtuKZSlcRFfubzsSpyKVGpDF
         SuOA==
X-Forwarded-Encrypted: i=1; AL+hErE1rAoKiGWcQ7ASCYyhkzyBW6XaR+SeHQ5I1Zeqi607KmySf5zlrcw4pBIwgIQP9jwhS/JxFkvZ29k6zdIK@vger.kernel.org
X-Gm-Message-State: AB4q+uG4BKE+rCT/faxDk8QtXOW/DrgZikZqXIU9CWgKp2jtaKJ2RMXz
	i27E8saKB4BqNYHzTOMe61fz6siTpAyJDDiF72FOuh4UFKeFlZG+sO3S
X-Gm-Gg: AZFdTZcMPcXik56twKHE9NU2IbK+CEQmrSo1H1AOc0RXFUtFRu6EE8SUcTlp4ISgjAB
	AjO/fsd1hQ9KT4bhnOh4scJG+qRS0ihA/eMjAvmwV0wQUdD+Hn42c1qT/wrvtGpk5ZZfERUqk+2
	0sH2I6U2j89+5FTrbdFqudyuJMa/TDW2AWioepS7Ecb/S2NbUFcHXi4z0G+mqpWUrgcg8KFkJno
	nxVvjhN6KUVcG6eVhkuQri5Oo7DZDUxyEQlihgH9FzG9fL9e0y1soUsLejRgQ7jCHUMfYNFzoOt
	LhRxfk5SF97Uww6HrgbSPo6sIV6QvwpRdSPiZiA0+BT3RY+7RKpcOJiDt1t9ZJZFT85x+w04XAS
	vrZyXJ8RX/y/WID0ajEKhcitVYsz/VZkc2Ubpg3JsPkksIas3OrrrWqNTetb2n/Vxd/ETB20rzH
	dMmQcTDsstq3urL3RaJ5F5biyGFoRwIIaDwDQ/QRhT+grzZZ1JsosmXpCs8XZdi20WBV3UgCEoE
	0N2FcEKuJ8jeBAzRNUebGT7HywipQ3ck6NIPApUTZqK2z+MlAAT7zZqNPXB/hGl+CDioZIPZvj0
	o0Ms5picC40PKYUNMGLMjhU+CWAisP+ujzf8STZCfQ01MTDP0KibWSxAj4Y4SjgbcXpy/bTQVfW
	Y29vO2pv4rbaw0tXaqEZiO1evuqi0+hkUYqtdiq1D0l/K/U6UoLmO5eV/Zuq16q1S31rA1W+8tn
	p7Hivyz6HSfycFcmY+FNEgdJ/HJc7W5ovMZbUNo2fGAlTXayjL/3+9aSSb+sB+sUW+5FKpTdwsl
	LnKbN4rj1TW2k4E4Sl5jIIG
X-Received: by 2002:a05:6402:c710:10b0:6bb:6ef:49e with SMTP id 4fb4d7f45d1cf-6ce6439d2d2mr2513984a12.39.1797864920590;
        Mon, 21 Dec 2026 06:55:20 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44827310sm1972654a12.24.2026.12.21.06.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:20 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev
Subject: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Mon, 21 Dec 2026 15:55:14 +0100
Message-ID: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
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

When a user writes a file path to a configfs attribute (such as the
lun.0/file attribute of the USB mass storage gadget) and the path resolves
to the same configfs filesystem, lockdep reports a recursive acquisition of
the sb_writers lock on the same superblock. Because configfs attributes are
regular files, vfs_write() acquires sb_writers via file_start_write() for
the configfs superblock before invoking the store handler. The call chain
vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
filp_open(), and mnt_want_write() then attempts to acquire sb_writers again
on the same superblock. Because configfs and sysfs cannot be frozen, this
report is a lockdep violation rather than an actual hang.

Fix this in fsg_lun_open() by resolving the filename up front with
kern_path() and validating that the target inode is a regular file or block
device before opening it. The resolved path is then opened with
file_open_root() instead of filp_open() and released with path_put(). The
type check of the opened file is kept as before.

Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
---
Changes in v2:
- Restore the file type check after opening the backing file, as requested
  by Alan Stern.
- Keep rc initialized to -EINVAL and use a separate variable for the
  kern_path() error.

v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/

 drivers/usb/gadget/function/storage_common.c | 21 ++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
index f026cb714ee1..4251108e5109 100644
--- a/drivers/usb/gadget/function/storage_common.c
+++ b/drivers/usb/gadget/function/storage_common.c
@@ -24,6 +24,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/kstrtox.h>
+#include <linux/namei.h>
 #include <linux/usb/composite.h>
 
 #include "storage_common.h"
@@ -182,21 +183,37 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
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
-- 
2.53.0


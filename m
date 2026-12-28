Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466805;
	b=lFtDxrQEN9Mm8JVHDbLG2WVut9yF+kypwb/Mml5rqrf6XwjiF7OO8IxfGHzEh0ljS+21
	 oLg41hLbbLLr9695mlAnXGDvdqi/T4J4tZO7E6kXIRpH22CXSTzK1xx1rEFUknI2EZeCV
	 CyHWZ9OqWBiDs67ADmKZcGg+S5d3Uq0a0lgvVYbK05gTeHtvUh5SJVhvEIp/TAUhXlj+7
	 GHI2YlA8fFBK9k5EPTI3rWx6SBpQIq2DuiWQx1QckTA2bJs4jxJL6NsH9I6lYZ7G1vQga
	 TukwztxFwGnZi0+81TFazLmhXhYdvl3eeB8sZPhonty6yShuDaygOEmOw2qX4ZOaqMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466805;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pOZgx8ZYxutoALpn5cr716lcT0kRMSBF4olSyliQkLY=;
	b=ypyVkeCVhPlLLuLMKn9NM2Zm9BTQa//s79LqicCBAxxuoeKrZK7RLBoh/A5TvIHUpyXu
	 kZhe3pJTqUJZIPEKvUgDPa0kkkyQWHyqlJeC26dUP78wplKYszyRT9LJlRAPY6iPbUOoF
	 M+uJ5HBOg0cqteo6CgKaIikbywCU3abgQ/M9/LqmyUj4UqREyt7+noptRsonUQlbXzmnM
	 MThdFo42Ls4hG1lcbgKedCBNTwc9Niv1cPyFP+p84ZDWPimlhRk6bgarTdY753/NMwMln
	 ECzJRbL5R7PJVi+R62H5Le0JjPBzFoXKNXCUiurcdXM5o8msF8GqT1JMAtSW5lU+MZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BAcPplUS;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5175E606A684;
	Mon, 28 Dec 2026 14:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5175E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BAcPplUS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pO
	Zgx8ZYxutoALpn5cr716lcT0kRMSBF4olSyliQkLY=; b=BAcPplUSAjwpEFgDZb
	m7ysO8f5EINMwggLjpLpNLd72l6tlOqg/oYya9JizOH3tb/x1AlSK8yiematmE2k
	BvBIl0yxhtaPVZndhy9WeN9vDCenc6wa+lTLEZbNqFMbskozDkQrbZJY1mTjZae/
	j3PERfwokXoxD9Zi/5HO2FsUE=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1jkbDJrYgx2TA--.58752S2;
	Mon, 28 Dec 2026 22:06:29 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: viro@zeniv.linux.org.uk
Cc: brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] fs: notify fanotify before O_TRUNC truncation
Date: Mon, 28 Dec 2026 14:06:28 +0000
Message-Id: <20261228140628.3605844-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3H1jkbDJrYgx2TA--.58752S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF4UArWkZF48Aw4kWF48JFb_yoW5WrykpF
	Z5GF9xKF4xGFnFvFn7ZF4UZw1Fywn7JFy7ZF18t3s7Wr9Iqr1rXF42qr4FgFW3Kr97Xry2
	yr4jka9ru34kZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UMnQUUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gW7yWsybOUC3gAA3J

Opening a regular file with O_TRUNC truncates it through handle_truncate(),
which calls do_truncate() directly. Unlike vfs_truncate() and
do_ftruncate(), that path does not call fsnotify_truncate_perm(). As a
result, an HSM fanotify
watcher listening for FAN_PRE_ACCESS can mediate truncate(2) and
ftruncate(2),
but misses the equivalent truncation done by open(2).

Call fsnotify_truncate_perm() in do_open() after may_open() has checked
access
and before acquiring mount write access. This preserves the pre-content
event's
ordering before the superblock write section and allows the watcher to deny
the
operation before the file is opened. Defer mnt_want_write() until then and
track whether it succeeded so the mount reference is only dropped when
held.

The check is limited to the existing regular-file O_TRUNC path. The helper
quickly returns when HSM notification is unavailable, and normal open and
truncate behavior is otherwise unchanged.

Fixes: 4acf3bc76e52 ("fsnotify: generate pre-content permission event on truncate")
Cc: stable@vger.kernel.org

Tested: build of fs/namei.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
fs/namei.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index de0b71dd37346..a9b23dd827d0a 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4921,7 +4921,7 @@ static int do_open(struct nameidata *nd,
 	struct vfsmount *mnt;
 	const struct mnt_idmap *idmap;
 	int open_flag = op->open_flag;
-	bool do_truncate;
+	bool do_truncate, mnt_write = false;
 	int acc_mode;
 	int error;
 
@@ -4957,18 +4957,22 @@ static int do_open(struct nameidata *nd,
 		open_flag &= ~O_TRUNC;
 		acc_mode = 0;
 	} else if (d_is_reg(nd->path.dentry) && open_flag & O_TRUNC) {
-		error = mnt_want_write(nd->path.mnt);
-		if (error)
-			return error;
-		/*
-		 * A dedicated reference is needed because after the call to
-		 * vfs_open_consume() we no longer own the reference in nd->path.mnt
-		 * while we need to undo write access below.
-		 */
-		mnt = mntget(nd->path.mnt);
 		do_truncate = true;
 	}
 	error = may_open(idmap, &nd->path, acc_mode, open_flag);
+	if (!error && do_truncate)
+		error = fsnotify_truncate_perm(&nd->path, 0);
+	if (!error && do_truncate) {
+		error = mnt_want_write(nd->path.mnt);
+		if (!error) {
+			/*
+			 * Keep a reference while vfs_open_consume() transfers
+			 * ownership of nd->path.mnt to the file.
+			 */
+			mnt = mntget(nd->path.mnt);
+			mnt_write = true;
+		}
+	}
 	if (!error && !(file->f_mode & FMODE_OPENED))
 		error = vfs_open_consume(&nd->path, file);
 	if (!error)
@@ -4979,7 +4983,7 @@ static int do_open(struct nameidata *nd,
 		WARN_ON(1);
 		error = -EINVAL;
 	}
-	if (do_truncate) {
+	if (mnt_write) {
 		mnt_drop_write(mnt);
 		mntput(mnt);
 	}
-- 
2.47.1


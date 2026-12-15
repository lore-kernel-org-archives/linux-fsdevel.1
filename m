Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349100;
	b=JWpH4jaFXoK4WSF6zHTqfJNHaubtLWKhCI/mVX3fhdIgBm2TpuMmuL5ReJCoJzCauJdK
	 LfAIJsQsgrVnKI6eqhnXiRRf8mdKWLNJFDLLok62jxFkzIObcoOkjqnKPJH8G60Cq1Q96
	 rAfp24qNBD0WnuADl0jOAgxHlyM89JeNrXnw04J5kBo0Ebv/8mL0YJBvQrVyverbEQ+lH
	 ELDPXMf89GUmohbATJpITorGMvG/0eAGs2+W6EcTeqyXuqOjHnyzg9OZGJWSPkwS7oS/Q
	 WJGYnHkO9X1U0OtOIG+OXHUnnEOMHHA8p4s5kwh4Z6igUh02CezwKEhgeFpk3p2hVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349100;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=byIs53HPdPDAymz10j4DLQaNTxYp2JRMAIN6rcFlHgc=;
	b=efLvwDUKaANaTgW75vHSHp5y65xltkZXkiymtygX26E6Uy9oGeSXy+Sy4hjEnM6FhDL7
	 V2cPUf+XezDNDoLC0D8/c5iriWBaq+fCwik0Ycx9FC75GwaRBxLtBpeKqJFIIdQEvepdM
	 60dzEFVgmcsPikJVx0NFda77JLMlNRaRgk9+N+0SNygrcvmTpcFId8w4ptnxKwX+5ZD/8
	 F55KrvpjZGS5xA5LQOrSMFs4K1gktUR8xkTboq4hypYICmtq/vHGvsqgNUnbBpq2clVv+
	 2SlzA6JD31CzPvX2OMSMyEIKPadC1cid9kDKFK5gHn8sZqkEqK28ZyN6lTrLf7r3pCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gow1ytIp;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BCE606A31D;
	Tue, 15 Dec 2026 15:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gow1ytIp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=by
	Is53HPdPDAymz10j4DLQaNTxYp2JRMAIN6rcFlHgc=; b=gow1ytIpgFsTwe0rjx
	sQ6SpD4OJJWpkiTi6yqYP8tELC7hPccJEzsuvfP0dy6vv+F6qNGoIL0vJUZMKcZy
	BGDWBRb9QhDCb/T8AQSOUMCETqyqFtZ0PCSLE33nV2qSWX3hPq1jAIZHH8WTzXss
	FGadcaJ3LG59f8ZV3LGCsG6q4=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3_6DLXiFrcx81OA--.46479S2;
	Tue, 15 Dec 2026 23:37:47 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pidfs: preserve PIDFD_THREAD across normal reopen
Date: Tue, 15 Dec 2026 23:37:46 +0800
Message-ID: <20261215153746.4083898-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wD3_6DLXiFrcx81OA--.46479S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF48Xr15Cr43Ar1UKF47twb_yoWrJFWDpF
	Z5JayrKa1UGF4UJws2yay0ga1093srAa15GrZ5W34Fqr43CrZaqF92qF1YvFy3ZrZ5K3y2
	qFnFkry5XFWkXr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jyWlgUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8Q3t9GshXs3Q9QAA3Z

pidfs: preserve PIDFD_THREAD across normal reopen

Normal opens clear O_EXCL after calling the filesystem open
operation.  pidfs uses that flag to record PIDFD_THREAD, so reopening
a pidfd through /proc/self/fd loses its thread scope.  A later
pidfd_send_signal() without an explicit scope then targets the whole
thread group.

Allow a filesystem to request preservation of O_EXCL as file state
after open, and enable that behavior for pidfs.  A pidfd reopened
from procfs with PIDFD_THREAD retains the requested thread scope.

Fixes: cb12fd8e0dabb9a1c8aef55a6a41e2c255fcdf4b ("pidfd: add pidfs")
Signed-off-by: Forest Huang <foresthhys@163.com>

---
The patch was prepared with assistance from DeepSeek.

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
- Kernel: Linux 7.4.0-rc7, x86-64.
- Compiler: GCC 14.2.0.

Testing:
- Unpatched: reopening through procfs lost O_EXCL and signaled the
  group.
- Patched: the reopened pidfd retained thread scope.

Reproduction materials:
https://gist.githubusercontent.com/ForestHYS/214bc4155e7aafd5b00b2518141eb305/raw/3ad8bf5a60ca5b41f9316cd7c2fb0769c8293c59/console-output.txt
https://gist.githubusercontent.com/ForestHYS/214bc4155e7aafd5b00b2518141eb305/raw/3ad8bf5a60ca5b41f9316cd7c2fb0769c8293c59/kernel-config.txt
https://gist.githubusercontent.com/ForestHYS/214bc4155e7aafd5b00b2518141eb305/raw/3ad8bf5a60ca5b41f9316cd7c2fb0769c8293c59/poc.c

diff --git a/fs/open.c b/fs/open.c
index bb484b073..ea1d1b3a9 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -1013,7 +1013,9 @@ static int do_dentry_open(struct file *f,
 	if (f->f_mapping->a_ops && f->f_mapping->a_ops->direct_IO)
 		f->f_mode |= FMODE_CAN_ODIRECT;
 
-	f->f_flags &= ~(O_CREAT | O_EXCL | O_NOCTTY | O_TRUNC | __O_REGULAR);
+	f->f_flags &= ~(O_CREAT | O_NOCTTY | O_TRUNC | __O_REGULAR);
+	if (!(f->f_op->fop_flags & FOP_PRESERVE_EXCL))
+		f->f_flags &= ~O_EXCL;
 	f->f_iocb_flags = iocb_flags(f);
 
 	file_ra_state_init(&f->f_ra, f->f_mapping->host->i_mapping);
diff --git a/fs/pidfs.c b/fs/pidfs.c
index 872945229..569c24ea8 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -753,6 +753,7 @@ static int pidfs_file_release(struct inode *inode, struct file *file)
 }
 
 static const struct file_operations pidfs_file_operations = {
+	.fop_flags	= FOP_PRESERVE_EXCL,
 	.release	= pidfs_file_release,
 	.poll		= pidfd_poll,
 #ifdef CONFIG_PROC_FS
@@ -1009,9 +1010,12 @@ static struct file *pidfs_dentry_open(const struct path *path,
 {
 	struct file *file;
 
-	/* pidfds are always O_RDWR. */
+	/*
+	 * pidfds are always O_RDWR. do_dentry_open() retains O_EXCL for
+	 * pidfs via FOP_PRESERVE_EXCL but strips O_TRUNC, so restore both
+	 * requested pidfd flags explicitly here.
+	 */
 	file = dentry_open(path, flags | O_RDWR, cred);
-	/* do_dentry_open() strips O_EXCL and O_TRUNC. */
 	if (!IS_ERR(file))
 		file->f_flags |= flags & (PIDFD_THREAD | PIDFD_AUTOKILL);
 	return file;
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5d..d6a5e8b3d 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1987,6 +1987,8 @@ struct file_operations {
 #define FOP_DONTCACHE		((__force fop_flags_t)(1 << 7))
 /* Never changes and is never removed, readdir of a directory takes no lock */
 #define FOP_IMMUTABLE		((__force fop_flags_t)(1 << 8))
+/* Filesystem uses O_EXCL as per-file state; keep it in f_flags after open */
+#define FOP_PRESERVE_EXCL	((__force fop_flags_t)(1 << 9))
 
 /* Wrap a directory iterator that needs exclusive inode access */
 int wrap_directory_iterator(struct file *, struct dir_context *,


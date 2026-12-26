Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275138;
	b=u6uSuGRhG8K2MhfsbHSu19I/4EQzwkexSIlkAcL32/DQXqYqAlGQV5hztsmcw2SsNgYg
	 1OOn4JyMzoQgS1YjoisnuMgTQM7xMMUfF0U11zevxMgTS376c7ixWg9CxIpx9q08X1rsF
	 VjwIiaPrn4fCtOgkjnMzdWd5BkFVfztx+aKfQDreJvg4RaxZ71AdQmkJKxEEyZKg6HZm5
	 tSFhuMVMRa5QC8DYQBjo8SDYRJbrEa4Lf0wqRBD6TDmvmceQxXgGbqYuwmdYF8W9maIMD
	 s3UH80HiAMK1yg2A73G8uuGZCXPgxYHT/TL5Z23F+UOpXQac5Qkc7PCre/Aa9fmf9Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275138;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Utty36ol0JX35afqwx1/CEz6lkp/1Cn858BYx6sWFM0=;
	b=Gtxcyx0e1AM5dVfgXH/NpeR4NPQflbvc9PgPd+Ccz9+oaI4VcuNmLnz+xp4ko+Vh8mg9
	 J8bwGeYiiQ8FGjMUBsNMdE5amxzB2QBgBMrTOcJRRKRpMXm8Y+KRWaYzDmYgFZHU0RYk0
	 zjLO4VooaHccTDtFkAuDSwj7M/5f8r49dW8VTW38ZlVVAg2NYevgQVOaMmGvtrtJ73brv
	 dcdFs0wBqFPFK8qk7Gl0GyBqdTbas5oWp6ozHhgHiY2kPcdZeGYqgqaZ/3mqw1zb2XEDL
	 olBJRkkp+agKJ3pkGZ+3f62ZVgIPNIu19/EIVn2JBevvCbp28jProxnluwHcTQkXB8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC50B606A33B
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 08:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC50B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d397221d8so224798eec.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 00:52:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275136; x=1798879936;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Utty36ol0JX35afqwx1/CEz6lkp/1Cn858BYx6sWFM0=;
        b=coL8Kmvgi+tYaM1jB2eQTq9dQGbuWcolZD5DJRD9q9747L4pdcGfu4Ow9qNAWGiAKz
         +w4PgFTPe2RZMZYGeJrwmZy7aU26vaKsC9SKb3GZCPOmgXR4qW4y1az9oQW6CWkjlOrR
         azNeSUmSc3sHSk45F4Z/61/aOWd2PHicuEt5Mo8T/059oeCQsEzexjxUbqfiRYNTrENf
         Hshl8hH4L4Fh9L0W/m06ZlzU/3QYUxtOuf8C5Qi3lbdE22+4FBhi716dMp2xwc1xD/hU
         GMraaQXgPuSYANwnXq4r+nccQmgjA2n5zDphkjl+qnZuk4XyoSO6Wrwp0ziGQ2lv5uHD
         4YjA==
X-Gm-Message-State: AB4q+uGi9/5ACCbvq0sh2QfZK76RH9XcjkyEn4uUA0l6akr7NqAWgN/n
	+0GTac5Pz88EYwNbXvMuX4OmrsJNedAFp1OyPOj8ChXq64x5JQoiZNIl
X-Gm-Gg: AZFdTZf5dkB+OlCdxk1EcfqpAsxtu7d7vdfcgK0SG0YKDCqZKBhicoLi3qB9YPlAmnh
	Wd2yJIltnGV1PeGeFp8+6VrPcoFFRpAHKFYpilaabThf6GCCwon9MHqbhbR24wzdQxm3pNjohkU
	I6L9dUy3LTkb/f/NIvgNj8+TIIpHqMVYGz7D7X+iXdCSz8CCazK9H7jiP43g7RX1svVA2fzGjD6
	4T7lS8NBE0zEOKRelZT92fx2SBQoy+iw9BAulpd7sKit4rzCT8/ct9nwse1+lqfP1uz3A6YVjdm
	IIdfyt0W5DOxLvukr9tw8HXiiIBoETiqwLZZb4TR/XFRgIGlsfqQNO2ZBnHQ/19DHcbynOidewd
	EN9TlsIwABu90PTncwvMVEPyMflnJFCIrTynl2hKgQ2DdERaUdNh6Qp79DiIbNVexOlBrNsG/3o
	N6F4u39VBUJJ9eduat7cWXkLHNx3p1xT9ypcIprOxNPFLaxHGaBZz1XAxGRTGkEbh5YU6mzqcyv
	xTHAFcRy8IsPDe07FFg8StD2jx+pOy/44G1l1a3+stVr7/km/F4ec93KEi3jPSHY/U5ZC6CM+c0
	qc/bKp5q/6XMfMiofykZ7fNA57iBam242MNc/ikPSKbpd0RppLh9l9U+NigtaBU3VpZC4eh4
X-Received: by 2002:a05:7300:6d06:b0:38d:a31:3aac with SMTP id 5a478bee46e88-38d0a313ec9mr17724784eec.11.1798275135898;
        Sat, 26 Dec 2026 00:52:15 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm63369660c88.9.2026.12.26.00.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:52:15 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, bfields@fieldses.org
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] fs: break leases before truncating files on open
Date: Sat, 26 Dec 2026 16:52:11 +0800
Message-ID: <20261226085211.2926933-1-yifeichu24@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An O_RDONLY | O_TRUNC open modifies a regular file, but the lease check in
do_dentry_open() interprets the open flags as a read-only request.  As a
result, a read lease or delegation is left in place and a write lease is
only downgraded.  do_open() truncates the file later in handle_truncate(),
after the filesystem's ->open() callback has run.

This can silently truncate a file while a read lease is active.  It can
also make an open fail with -EWOULDBLOCK after a filesystem has already
truncated the file in ->open(), as happens with atomic O_TRUNC handling in
FUSE.

Treat O_TRUNC on a regular file as a write-mode lease request in the
existing do_dentry_open() check.  This breaks the lease before ->open()
without adding a second check for writable truncating opens.  For a
read-only truncating open, take write access before opening and hold it
through handle_truncate(); this prevents a lease from being granted in
the interval between the lease check and the truncate, as in
vfs_truncate().

Fixes: f3c7691e8d30 ("leases: fix write-open/read-lease race")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/namei.c | 32 ++++++++++++++++++++++++++------
 fs/open.c  |  7 ++++++-
 2 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4293,13 +4293,18 @@ static int may_open(const struct mnt_idmap *idmap,
 	return 0;
 }
 
-static int handle_truncate(const struct mnt_idmap *idmap, struct file *filp)
+static int handle_truncate(const struct mnt_idmap *idmap, struct file *filp,
+			   bool write_access_held)
 {
 	const struct path *path = &filp->f_path;
 	struct inode *inode = path->dentry->d_inode;
-	int error = get_write_access(inode);
-	if (error)
-		return error;
+	int error = 0;
+
+	if (!write_access_held) {
+		error = get_write_access(inode);
+		if (error)
+			return error;
+	}
 
 	error = security_file_truncate(filp);
 	if (!error) {
@@ -4307,6 +4312,7 @@ static int handle_truncate(const struct mnt_idmap *idmap, struct file *filp)
 				    ATTR_MTIME|ATTR_CTIME|ATTR_OPEN,
 				    filp);
 	}
-	put_write_access(inode);
+	if (!write_access_held)
+		put_write_access(inode);
 	return error;
 }
@@ -4800,6 +4806,7 @@ static int do_open(struct nameidata *nd,
 	int open_flag = op->open_flag;
 	bool do_truncate;
 	int acc_mode;
+	struct inode *trunc_inode = NULL;
 	int error;
 
 	if (!(file->f_mode & (FMODE_OPENED | FMODE_CREATED))) {
@@ -4846,17 +4853,30 @@ static int do_open(struct nameidata *nd,
 		mnt = mntget(nd->path.mnt);
 		do_truncate = true;
 	}
 	error = may_open(idmap, &nd->path, acc_mode, open_flag);
+	if (!error && do_truncate && !(file->f_mode & FMODE_WRITE)) {
+		struct inode *inode = d_inode(nd->path.dentry);
+
+		error = get_write_access(inode);
+		if (!error) {
+			ihold(inode);
+			trunc_inode = inode;
+		}
+	}
 	if (!error && !(file->f_mode & FMODE_OPENED))
 		error = vfs_open_consume(&nd->path, file);
 	if (!error)
 		error = security_file_post_open(file, op->acc_mode);
 	if (!error && do_truncate)
-		error = handle_truncate(idmap, file);
+		error = handle_truncate(idmap, file, trunc_inode);
 	if (unlikely(error > 0)) {
 		WARN_ON(1);
 		error = -EINVAL;
 	}
+	if (trunc_inode) {
+		put_write_access(trunc_inode);
+		iput(trunc_inode);
+	}
 	if (do_truncate) {
 		mnt_drop_write(mnt);
 		mntput(mnt);
diff --git a/fs/open.c b/fs/open.c
--- a/fs/open.c
+++ b/fs/open.c
@@ -934,5 +934,6 @@ static int do_dentry_open(struct file *f,
 	static const struct file_operations empty_fops = {};
 	struct inode *inode = f->f_path.dentry->d_inode;
+	unsigned int lease_mode;
 	int error;
 
 	f->f_inode = inode;
@@ -981,6 +982,10 @@ static int do_dentry_open(struct file *f,
 		goto cleanup_all;
 
-	error = break_lease(file_inode(f), f->f_flags);
+	lease_mode = f->f_flags;
+	if (S_ISREG(inode->i_mode) && (lease_mode & O_TRUNC))
+		lease_mode = (lease_mode & ~O_ACCMODE) | O_WRONLY;
+	/* O_TRUNC modifies the file even for a read-only open. */
+	error = break_lease(file_inode(f), lease_mode);
 	if (unlikely(error))
 		goto cleanup_all;
 
-- 
2.43.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852454;
	b=lEFivQM0JTwRC+ZFjvlIDxVeHsA4oYx/BSNQ8THQt/gPiGDEvw57PHnYBr2J9fJ5peda
	 WWj/IGO+ltiqUz5MSPxn5czZEW/2vDFq33a45G8mR/cp768OIKso1BAcP61vuiGdcQoN2
	 pE51SUv+Gdos3BQchYaSS6uzGu5kqcJervRz8RvkHFAiTsAoEV8X47QmVqfeofxVSQdjw
	 j/o/F0ilA9hB+Z59+/bfT1ztVzbAbp1NXDqn3Mlk3dIL8fQx2OC2//yDTIBXSao8klkSm
	 UFCpDxJzIibNMFDlBur1V/1rMiNpQW8s+6YkYLUzW4Bi2ZcH9I31nSGVMa86iVFupWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852454;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AZP55OhlcrMgN/OJH8IznlADS/exUzgxUqXW8Arq/TI=;
	b=CY/cj9EiM5fUV9yERzNrwL5b2ot2LiInvd2kib76rMJljj5y3IPXE2tCmcLP8FgODiuS
	 ZQDrPYQdO5rg+0xKz36NXUT6ZisCFoLvE71wNUShSp87B9SHu+sf0AzuBjIg22qNAx6ao
	 V4cgj960Dcs7BCRpo9AUdBE1XIEAGtgyG8HRxhyxE+6wcXykzeKpjypQG9V3Ccgb5L0+a
	 Vom8v1bsRmVRZhL5JVpU9121rYpEPbavNvswbx2/ZN3V8rD9ZsvJomWTELoNozAlXYFMA
	 iRwPN42bFtlZeyeUnaYCAvBaSjhFO258dRl45mRtnjkv6OWqqkY0t+ZD7BnjE/p/LmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="FrIh/FMr";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7096F606A31A;
	Mon, 21 Dec 2026 11:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7096F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=FrIh/FMr
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 6AE3CC9341; Mon, 21 Dec 2026 20:27:32 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797852452;
	bh=LpMtzmYX/wALRAsXhvtvRbhz71dZNkxlxo5LaFT+Oh0=;
	h=From:To:Cc:Subject:Date:From;
	b=FrIh/FMrdDrP1117wTUx372Ya7kVjDqNZWBF0IEF770oOa0hh0NYNE+zuZ9ZCc58J
	 MxRWO54haxd2IbKAVQSEDAnvCYUoKOAfc8GslCuHGZluPMW/ZUTT5Y8JsyUZe/P/O0
	 uQczOz/1jacwqAus88cV0kIqsdKdbMRV6MvpHKGNN0NGKpiqc0qop1dQJTZNpV0KPn
	 f+UOlLBkETsF59g2rGUFdBAZlmpyLmbfSbBavOFmDLuSshxa55W1psgyJemhtaq9H7
	 bSoa0Mpur+kHWFjoDDdhrSD9s9xbtYJ7xd9+b+jgvjvdqsAYnzkdaIWE53GxXD66ZA
	 PZL8cOVDMer1w==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	agruenba@redhat.com,
	cel@kernel.org,
	zakinko@snowrabbit.org
Subject: [PATCH] fs: make mode_strip_umask() static to fs/namei.c again
Date: Mon, 21 Dec 2026 20:27:32 +0900
Message-ID: <20261221112732.21637-1-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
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

Commit 5aa8fd9cea2e ("fs: add a new SB_I_NOUMASK flag") moved
mode_strip_umask() into <linux/namei.h> so that init_mknod() and
init_mkdir() could use it.  Since commit 4bfe0692d698 ("init_mknod():
turn into a trivial wrapper for do_mknodat()") and commit b0f27ace0812
("init_mkdir(): turn into a trivial wrapper for do_mkdirat()"),
fs/namei.c has been the only user.  Move it back there.

Suggested-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
Andreas asked for this on the nfsd umask series, which Chuck has since
taken into nfsd-testing; Chuck preferred to keep it out of that series
so that it would not have to go through the VFS tree. It does not
depend on those patches.

 fs/namei.c            | 24 ++++++++++++++++++++++++
 include/linux/namei.h | 24 ------------------------
 2 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index 6ad8f23f27ec7..66946b7f6ad90 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4130,6 +4130,30 @@ void end_renaming(struct renamedata *rd)
 }
 EXPORT_SYMBOL(end_renaming);
 
+/**
+ * mode_strip_umask - handle vfs umask stripping
+ * @dir:	parent directory of the new inode
+ * @mode:	mode of the new inode to be created in @dir
+ *
+ * In most filesystems, umask stripping depends on whether or not the
+ * filesystem supports POSIX ACLs. If the filesystem doesn't support it umask
+ * stripping is done directly in here. If the filesystem does support POSIX
+ * ACLs umask stripping is deferred until the filesystem calls
+ * posix_acl_create().
+ *
+ * Some filesystems (like NFSv4) also want to avoid umask stripping by the
+ * VFS, but don't support POSIX ACLs. Those filesystems can set SB_I_NOUMASK
+ * to get this effect without declaring that they support POSIX ACLs.
+ *
+ * Returns: mode
+ */
+static inline umode_t __must_check mode_strip_umask(const struct inode *dir, umode_t mode)
+{
+	if (!IS_POSIXACL(dir) && !(dir->i_sb->s_iflags & SB_I_NOUMASK))
+		mode &= ~current_umask();
+	return mode;
+}
+
 /**
  * vfs_prepare_mode - prepare the mode to be used for a new inode
  * @idmap:	idmap of the mount the inode was found from
diff --git a/include/linux/namei.h b/include/linux/namei.h
index 09868fda71ab6..2c3b410b8a3b8 100644
--- a/include/linux/namei.h
+++ b/include/linux/namei.h
@@ -170,30 +170,6 @@ int start_renaming_two_dentries(struct renamedata *rd,
 				struct dentry *old_dentry, struct dentry *new_dentry);
 void end_renaming(struct renamedata *rd);
 
-/**
- * mode_strip_umask - handle vfs umask stripping
- * @dir:	parent directory of the new inode
- * @mode:	mode of the new inode to be created in @dir
- *
- * In most filesystems, umask stripping depends on whether or not the
- * filesystem supports POSIX ACLs. If the filesystem doesn't support it umask
- * stripping is done directly in here. If the filesystem does support POSIX
- * ACLs umask stripping is deferred until the filesystem calls
- * posix_acl_create().
- *
- * Some filesystems (like NFSv4) also want to avoid umask stripping by the
- * VFS, but don't support POSIX ACLs. Those filesystems can set SB_I_NOUMASK
- * to get this effect without declaring that they support POSIX ACLs.
- *
- * Returns: mode
- */
-static inline umode_t __must_check mode_strip_umask(const struct inode *dir, umode_t mode)
-{
-	if (!IS_POSIXACL(dir) && !(dir->i_sb->s_iflags & SB_I_NOUMASK))
-		mode &= ~current_umask();
-	return mode;
-}
-
 extern int __must_check nd_jump_link(const struct path *path);
 
 static inline void nd_terminate_link(void *name, size_t len, size_t maxlen)
-- 
2.54.0 (Apple Git-157)


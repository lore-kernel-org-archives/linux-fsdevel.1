Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.94.85.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907508;
	b=LKQwAYQbfQN8t7Dsyr5mfvl52WAHv6Ki+vFDxd+kHqxEOj24LssG510iQHt28ysXBp23
	 c/kXRu/HyoiV9NIktny64wHH93kW3Tltbuh0E/la4mMfxb2upxRawEoOs8+w3wzfm3S5L
	 LHnuGDpJ/JG0gYb11+bhrHviiibP02qMJ1MnvlnFBdb47bMnGjUM5nPIWTtcgnDw16LX7
	 99UUWHyYw4OGPWow4MDzdYmZVdDr5rXm3jUImMzQJenCa5uVgoNCIPfzVTI72PZJzZeJI
	 yCxV68YvLobSOP8ZGiAy8W6oS4HensKJoEKMtqo2TPyTFnv7LoBALx3d6mIEGc3HT+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907508;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Synology-Spam-Status:X-Synology-Spam-Flag:
	 X-Synology-Virus-Status;
	bh=bkzt1Ngc3NZ1m7pcjrHNK9agQ4/vTt+c8Ida6Xlpw2w=;
	b=op7N4p3fqeX63i94QPTv6JKCtD776Mei09+2BbuhsJ4ObY/K4QpIXX18wEbzVVal6lpf
	 Z9KZ1/CTxBXu/6DoXrENo6bVy42ojXKIFagH/pAlHF0H2iGVdIZuL3rgwcDWhNJfE1nNO
	 CYey9aKXiO2pThqEm92dPsZbqCd/37B9ym6tcvTmtaT9S8Du9JJJhdyCSEBG9peTtidF1
	 5IC2EUZRqS4XezO2LaW34YPR6LOJBC2BBgs7If16gELxRv/SYxMjpwreiENyCCBKWquIr
	 pHJziarmGRDAT9LW0pz1tXKRrqBtyRQrgyQem6Zk6esOYgX+K+7KbrRMSI9XXm905tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedsolutions.hr;
	spf=pass smtp.mailfrom=embeddedsolutions.hr;
	dkim=pass header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=CWJ6+375;
	arc=none smtp.remote-ip=85.94.85.137
Received: from embeddedsolutions.hr (mail.embeddedsolutions.hr [85.94.85.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84259606A683;
	Sat,  2 Jan 2027 16:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84259606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=CWJ6+375
Received: from Minowboard.voljatel.hr (unknown [192.168.1.66])
	by embeddedsolutions.hr (Postfix) with ESMTP id DD1E84566960;
	Sat,  2 Jan 2027 17:23:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=embeddedsolutions.hr;
	s=default; t=1798906985;
	bh=4vH9MhNnIwEDYwJzD8DNFxpo9o67HjGSSHxFPgYvVRA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CWJ6+3755Bit0Rlzb2P26Ar9pes9ztji58dStTkL4pLei2IwSiWMKxl1dXlbTK5Am
	 rlm2xpdVJmqY1EoyNmrF9LQUDL/usAlQx8VoUKz41Tuibu2wf2jgnSoCJETaeADEk6
	 9fKdpTuC3KjA7pzMb2bdFx7CE/6XrirxfWvJgAJ4=
From: Darko Tominac <darko@embeddedsolutions.hr>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	zhengzongmin <zhengzongmin8@gmail.com>,
	26031212468@stu.xidian.edu.cn,
	Szymon Wilczek <swilczek.lx@gmail.com>,
	Kyle Zeng <kylebot@openai.com>,
	Tristan Madani <tristmd@gmail.com>
Subject: [PATCH 2/3] jfs: read an inode's page before the inode is changed
Date: Sat,  2 Jan 2027 17:23:00 +0100
Message-Id: <20270102162301.2078213-3-darko@embeddedsolutions.hr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270102162301.2078213-1-darko@embeddedsolutions.hr>
References: <20270102162301.2078213-1-darko@embeddedsolutions.hr>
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
X-Synology-Spam-Status: score=3.409, required 8, ARC_NA 0, FREEMAIL_CC 0, FROM_HAS_DN 0, TO_DN_SOME 0, FREEMAIL_ENVRCPT 0, R_MISSING_CHARSET 0.5, TAGGED_RCPT 0, __THREADED 0, BROKEN_CONTENT_TYPE 0, MIME_GOOD -0.1, TO_MATCH_ENVRCPT_ALL 0, RCPT_COUNT_SEVEN 0, MID_CONTAINS_FROM 0.5, RCVD_COUNT_ZERO 0, FROM_EQ_ENVFROM 0, MIME_TRACE 0, __NOT_SPOOFED 0, __BODY_URI_ONLY 0, SUSPICIOUS_RECIPS 2.51, NO_RECEIVED -0.001
X-Synology-Spam-Flag: no
X-Synology-Virus-Status: no

txCommit() has to read the page with the on-disk inode if it isn't in
memory any more. If that fails [1], the transaction is aborted, but
the change is made in memory already, where JFS can't undo it.
rename(), for example, returns an error although the name has changed.
Later commits write parts of the change, and jfs_fsck can then throw
away the whole directory and leave its files without names in
lost+found.

Read the page before the first change, and keep it in memory until
diWrite() has written the inode. If it can't be read, the operation
fails with -EIO and changes nothing. Do this for the directory
operations, setattr(), the allocation of blocks, xattrs and ACLs.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Link: https://lkml.iu.edu/hypermail/linux/kernel/0404.3/1629.html [1]
Assisted-by: LLM
Signed-off-by: Darko Tominac <darko@embeddedsolutions.hr>
---
An example: with 2 % of the page allocations failing, jfs_fsck threw away
one and three of eight directories in two rounds without this patch, and
none in four rounds with it.

Changes that need no new block, such as the times and the size that
write() sets, are left as they are. They can still fail to be written,
but nothing else depends on them.

 fs/jfs/acl.c        |   3 +-
 fs/jfs/file.c       |   8 +++
 fs/jfs/inode.c      |   1 +
 fs/jfs/jfs_extent.c |   9 ++-
 fs/jfs/jfs_imap.c   | 143 +++++++++++++++++++++++++++++++++-----------
 fs/jfs/jfs_imap.h   |   2 +
 fs/jfs/jfs_incore.h |   1 +
 fs/jfs/namei.c      |  41 ++++++++++++-
 fs/jfs/xattr.c      |   4 +-
 9 files changed, 172 insertions(+), 40 deletions(-)

diff --git a/fs/jfs/acl.c b/fs/jfs/acl.c
index ab4c07db7..97c3d48eb 100644
--- a/fs/jfs/acl.c
+++ b/fs/jfs/acl.c
@@ -10,6 +10,7 @@
 #include <linux/fs.h>
 #include <linux/posix_acl_xattr.h>
 #include "jfs_incore.h"
+#include "jfs_imap.h"
 #include "jfs_txnmgr.h"
 #include "jfs_xattr.h"
 #include "jfs_acl.h"
@@ -110,7 +111,7 @@ int jfs_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
 		if (mode != inode->i_mode)
 			update_mode = 1;
 	}
-	rc = __jfs_set_acl(tid, inode, type, acl);
+	rc = diHold(inode) ?: __jfs_set_acl(tid, inode, type, acl);
 	if (!rc) {
 		if (update_mode) {
 			inode->i_mode = mode;
diff --git a/fs/jfs/file.c b/fs/jfs/file.c
index 90001d3d9..4883cbd73 100644
--- a/fs/jfs/file.c
+++ b/fs/jfs/file.c
@@ -12,6 +12,7 @@
 #include "jfs_incore.h"
 #include "jfs_inode.h"
 #include "jfs_dmap.h"
+#include "jfs_imap.h"
 #include "jfs_txnmgr.h"
 #include "jfs_xattr.h"
 #include "jfs_acl.h"
@@ -98,6 +99,13 @@ int jfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (rc)
 		return rc;
 
+	/* fail now if the inode can't be written, nothing is changed yet */
+	mutex_lock(&JFS_IP(inode)->commit_mutex);
+	rc = diHold(inode);
+	mutex_unlock(&JFS_IP(inode)->commit_mutex);
+	if (rc)
+		return rc;
+
 	if (is_quota_modification(&nop_mnt_idmap, inode, iattr)) {
 		rc = dquot_initialize(inode);
 		if (rc)
diff --git a/fs/jfs/inode.c b/fs/jfs/inode.c
index 2f9d6d311..e81c7c345 100644
--- a/fs/jfs/inode.c
+++ b/fs/jfs/inode.c
@@ -182,6 +182,7 @@ void jfs_evict_inode(struct inode *inode)
 		txAbortAnon(inode);
 	}
 	BUG_ON(!list_empty(&ji->anon_inode_list));
+	diRelease(inode);
 
 	spin_lock_irq(&ji->ag_lock);
 	if (ji->active_ag != -1) {
diff --git a/fs/jfs/jfs_extent.c b/fs/jfs/jfs_extent.c
index ba55e0bbe..0217ab13c 100644
--- a/fs/jfs/jfs_extent.c
+++ b/fs/jfs/jfs_extent.c
@@ -9,6 +9,7 @@
 #include "jfs_inode.h"
 #include "jfs_superblock.h"
 #include "jfs_dmap.h"
+#include "jfs_imap.h"
 #include "jfs_extent.h"
 #include "jfs_debug.h"
 
@@ -88,6 +89,12 @@ extAlloc(struct inode *ip, s64 xlen, s64 pno, xad_t * xp, bool abnr)
 	/* Avoid race with jfs_commit_inode() */
 	mutex_lock(&JFS_IP(ip)->commit_mutex);
 
+	rc = diHold(ip);
+	if (rc) {
+		mutex_unlock(&JFS_IP(ip)->commit_mutex);
+		return rc;
+	}
+
 	/* validate extent length */
 	if (xlen > MAXXLEN)
 		xlen = MAXXLEN;
@@ -274,7 +281,7 @@ int extRecord(struct inode *ip, xad_t * xp)
 	mutex_lock(&JFS_IP(ip)->commit_mutex);
 
 	/* update the extent */
-	rc = xtUpdate(0, ip, xp);
+	rc = diHold(ip) ?: xtUpdate(0, ip, xp);
 
 	/* get the anonymous tlocks committed, like extAlloc() does */
 	if (!rc)
diff --git a/fs/jfs/jfs_imap.c b/fs/jfs/jfs_imap.c
index 5f13b6286..1ccc8ad0b 100644
--- a/fs/jfs/jfs_imap.c
+++ b/fs/jfs/jfs_imap.c
@@ -30,6 +30,7 @@
 
 #include <linux/fs.h>
 #include <linux/buffer_head.h>
+#include <linux/mm.h>
 #include <linux/pagemap.h>
 #include <linux/quotaops.h>
 #include <linux/slab.h>
@@ -559,6 +560,110 @@ void diFreeSpecial(struct inode *ip)
 
 
 
+/*
+ * NAME:	diReadPage()
+ *
+ * FUNCTION:	read the page that contains the on-disk inode.
+ *
+ * PARAMETERS:
+ *	ip	  -  pointer to incore inode.
+ *	rel_inode -  on return, the number of the inode within the page.
+ *
+ * RETURN VALUES:
+ *	the page, or NULL if it can't be read.
+ */
+static struct metapage *diReadPage(struct inode *ip, int *rel_inode)
+{
+	struct jfs_sb_info *sbi = JFS_SBI(ip->i_sb);
+	struct inode *ipimap = JFS_IP(ip)->ipimap;
+	pxd_t *ixpxd = &JFS_IP(ip)->ixpxd;
+	s32 ino = ip->i_ino & (INOSPERIAG - 1);
+	int block_offset, inodes_left;
+	unsigned long pageno;
+	s64 blkno;
+
+	if (!addressPXD(ixpxd) ||
+	    lengthPXD(ixpxd) != JFS_IP(ipimap)->i_imap->im_nbperiext) {
+		jfs_error(ip->i_sb, "ixpxd invalid\n");
+		return NULL;
+	}
+
+	/* compute the block address of the page */
+	blkno = INOPBLK(ixpxd, ino, sbi->l2nbperpage);
+
+	*rel_inode = ino & (INOSPERPAGE - 1);
+	pageno = blkno >> sbi->l2nbperpage;
+
+	block_offset = (u32)blkno & (sbi->nbperpage - 1);
+	if (block_offset) {
+		/*
+		 * OS/2 didn't always align inode extents on page boundaries
+		 */
+		inodes_left = (sbi->nbperpage - block_offset) << sbi->l2niperblk;
+
+		if (*rel_inode < inodes_left) {
+			*rel_inode += block_offset << sbi->l2niperblk;
+		} else {
+			pageno += 1;
+			*rel_inode -= inodes_left;
+		}
+	}
+
+	return read_metapage(ipimap, pageno << sbi->l2nbperpage, PSIZE, 1);
+}
+
+/*
+ * NAME:	diHold()
+ *
+ * FUNCTION:	read the page that contains the on-disk inode, and keep it in
+ *		memory until diWrite() has written the inode.
+ *
+ *		a transaction changes the inode in memory first, and that can't
+ *		be undone if diWrite() fails to read the page.  so this has to
+ *		succeed before the change.  the caller holds the commit_mutex.
+ *
+ * PARAMETERS:
+ *	ip  -  pointer to incore inode that is going to be changed.
+ *
+ * RETURN VALUES:
+ *	0	- success.
+ *	-EIO	- i/o error.
+ */
+int diHold(struct inode *ip)
+{
+	struct jfs_inode_info *jfs_ip = JFS_IP(ip);
+	struct metapage *mp;
+	int rel_inode;
+
+	if (jfs_ip->di_folio)
+		return 0;
+
+	mp = diReadPage(ip, &rel_inode);
+	if (!mp)
+		return -EIO;
+
+	folio_get(mp->folio);
+	jfs_ip->di_folio = mp->folio;
+	release_metapage(mp);
+
+	return 0;
+}
+
+/*
+ * NAME:	diRelease()
+ *
+ * FUNCTION:	let go of the page that diHold() has kept in memory.
+ */
+void diRelease(struct inode *ip)
+{
+	struct jfs_inode_info *jfs_ip = JFS_IP(ip);
+
+	if (jfs_ip->di_folio) {
+		folio_put(jfs_ip->di_folio);
+		jfs_ip->di_folio = NULL;
+	}
+}
+
 /*
  * NAME:	diWrite()
  *
@@ -585,16 +690,11 @@ void diFreeSpecial(struct inode *ip)
  */
 int diWrite(tid_t tid, struct inode *ip)
 {
-	struct jfs_sb_info *sbi = JFS_SBI(ip->i_sb);
 	struct jfs_inode_info *jfs_ip = JFS_IP(ip);
 	int rc = 0;
 	s32 ino;
 	struct dinode *dp;
-	s64 blkno;
-	int block_offset;
-	int inodes_left;
 	struct metapage *mp;
-	unsigned long pageno;
 	int rel_inode;
 	int dioffset;
 	struct inode *ipimap;
@@ -609,39 +709,9 @@ int diWrite(tid_t tid, struct inode *ip)
 
 	ino = ip->i_ino & (INOSPERIAG - 1);
 
-	if (!addressPXD(&(jfs_ip->ixpxd)) ||
-	    (lengthPXD(&(jfs_ip->ixpxd)) !=
-	     JFS_IP(ipimap)->i_imap->im_nbperiext)) {
-		jfs_error(ip->i_sb, "ixpxd invalid\n");
-		return -EIO;
-	}
-
-	/*
-	 * read the page of disk inode containing the specified inode:
-	 */
-	/* compute the block address of the page */
-	blkno = INOPBLK(&(jfs_ip->ixpxd), ino, sbi->l2nbperpage);
-
-	rel_inode = (ino & (INOSPERPAGE - 1));
-	pageno = blkno >> sbi->l2nbperpage;
-
-	if ((block_offset = ((u32) blkno & (sbi->nbperpage - 1)))) {
-		/*
-		 * OS/2 didn't always align inode extents on page boundaries
-		 */
-		inodes_left =
-		    (sbi->nbperpage - block_offset) << sbi->l2niperblk;
-
-		if (rel_inode < inodes_left)
-			rel_inode += block_offset << sbi->l2niperblk;
-		else {
-			pageno += 1;
-			rel_inode -= inodes_left;
-		}
-	}
 	/* read the page of disk inode */
       retry:
-	mp = read_metapage(ipimap, pageno << sbi->l2nbperpage, PSIZE, 1);
+	mp = diReadPage(ip, &rel_inode);
 	if (!mp)
 		return -EIO;
 
@@ -804,6 +874,7 @@ int diWrite(tid_t tid, struct inode *ip)
 	 * the buffer will be later written by commit processing.
 	 */
 	write_metapage(mp);
+	diRelease(ip);
 
 	return (rc);
 }
diff --git a/fs/jfs/jfs_imap.h b/fs/jfs/jfs_imap.h
index dd7409feb..a5bef4349 100644
--- a/fs/jfs/jfs_imap.h
+++ b/fs/jfs/jfs_imap.h
@@ -158,5 +158,7 @@ extern int diRead(struct inode *);
 extern struct inode *diReadSpecial(struct super_block *, ino_t, int);
 extern void diWriteSpecial(struct inode *, int);
 extern void diFreeSpecial(struct inode *);
+extern int diHold(struct inode *ip);
+extern void diRelease(struct inode *ip);
 extern int diWrite(tid_t tid, struct inode *);
 #endif				/* _H_JFS_IMAP */
diff --git a/fs/jfs/jfs_incore.h b/fs/jfs/jfs_incore.h
index b8d76415f..41397c11d 100644
--- a/fs/jfs/jfs_incore.h
+++ b/fs/jfs/jfs_incore.h
@@ -30,6 +30,7 @@ struct jfs_inode_info {
 	kuid_t	saved_uid;	/* saved for uid mount option */
 	kgid_t	saved_gid;	/* saved for gid mount option */
 	pxd_t	ixpxd;		/* inode extent descriptor	*/
+	struct folio *di_folio;	/* page of the on-disk inode, see diHold() */
 	dxd_t	acl;		/* dxd describing acl	*/
 	dxd_t	ea;		/* dxd describing ea	*/
 	time64_t otime;		/* time created	*/
diff --git a/fs/jfs/namei.c b/fs/jfs/namei.c
index 8ab2e952c..4a77bf52c 100644
--- a/fs/jfs/namei.c
+++ b/fs/jfs/namei.c
@@ -15,6 +15,7 @@
 #include "jfs_inode.h"
 #include "jfs_dinode.h"
 #include "jfs_dmap.h"
+#include "jfs_imap.h"
 #include "jfs_unicode.h"
 #include "jfs_metapage.h"
 #include "jfs_xattr.h"
@@ -101,6 +102,10 @@ static int jfs_create(const struct mnt_idmap *idmap, struct inode *dip,
 	mutex_lock_nested(&JFS_IP(dip)->commit_mutex, COMMIT_MUTEX_PARENT);
 	mutex_lock_nested(&JFS_IP(ip)->commit_mutex, COMMIT_MUTEX_CHILD);
 
+	rc = diHold(dip) ?: diHold(ip);
+	if (rc)
+		goto out3;
+
 	rc = jfs_init_acl(tid, ip, dip);
 	if (rc)
 		goto out3;
@@ -234,6 +239,10 @@ static struct dentry *jfs_mkdir(const struct mnt_idmap *idmap, struct inode *dip
 	mutex_lock_nested(&JFS_IP(dip)->commit_mutex, COMMIT_MUTEX_PARENT);
 	mutex_lock_nested(&JFS_IP(ip)->commit_mutex, COMMIT_MUTEX_CHILD);
 
+	rc = diHold(dip) ?: diHold(ip);
+	if (rc)
+		goto out3;
+
 	rc = jfs_init_acl(tid, ip, dip);
 	if (rc)
 		goto out3;
@@ -366,6 +375,10 @@ static int jfs_rmdir(struct inode *dip, struct dentry *dentry)
 	mutex_lock_nested(&JFS_IP(dip)->commit_mutex, COMMIT_MUTEX_PARENT);
 	mutex_lock_nested(&JFS_IP(ip)->commit_mutex, COMMIT_MUTEX_CHILD);
 
+	rc = diHold(dip) ?: diHold(ip);
+	if (rc)
+		goto out_tx;
+
 	iplist[0] = dip;
 	iplist[1] = ip;
 
@@ -417,6 +430,7 @@ static int jfs_rmdir(struct inode *dip, struct dentry *dentry)
 
 	rc = txCommit(tid, 2, &iplist[0], 0);
 
+      out_tx:
 	txEnd(tid);
 
 	mutex_unlock(&JFS_IP(ip)->commit_mutex);
@@ -493,6 +507,10 @@ static int jfs_unlink(struct inode *dip, struct dentry *dentry)
 	mutex_lock_nested(&JFS_IP(dip)->commit_mutex, COMMIT_MUTEX_PARENT);
 	mutex_lock_nested(&JFS_IP(ip)->commit_mutex, COMMIT_MUTEX_CHILD);
 
+	rc = diHold(dip) ?: diHold(ip);
+	if (rc)
+		goto out_tx;
+
 	iplist[0] = dip;
 	iplist[1] = ip;
 
@@ -556,6 +574,7 @@ static int jfs_unlink(struct inode *dip, struct dentry *dentry)
 	 */
 	rc = txCommit(tid, 2, &iplist[0], commit_flag);
 
+      out_tx:
 	txEnd(tid);
 
 	mutex_unlock(&JFS_IP(ip)->commit_mutex);
@@ -811,6 +830,10 @@ static int jfs_link(struct dentry *old_dentry,
 	mutex_lock_nested(&JFS_IP(dir)->commit_mutex, COMMIT_MUTEX_PARENT);
 	mutex_lock_nested(&JFS_IP(ip)->commit_mutex, COMMIT_MUTEX_CHILD);
 
+	rc = diHold(dir) ?: diHold(ip);
+	if (rc)
+		goto out_tx;
+
 	/*
 	 * scan parent directory for entry/freespace
 	 */
@@ -926,6 +949,10 @@ static int jfs_symlink(const struct mnt_idmap *idmap, struct inode *dip,
 	mutex_lock_nested(&JFS_IP(dip)->commit_mutex, COMMIT_MUTEX_PARENT);
 	mutex_lock_nested(&JFS_IP(ip)->commit_mutex, COMMIT_MUTEX_CHILD);
 
+	rc = diHold(dip) ?: diHold(ip);
+	if (rc)
+		goto out3;
+
 	rc = jfs_init_security(tid, ip, dip, &dentry->d_name);
 	if (rc)
 		goto out3;
@@ -1166,9 +1193,17 @@ static int jfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		mutex_lock_nested(&JFS_IP(old_dir)->commit_mutex,
 				  COMMIT_MUTEX_SECOND_PARENT);
 
-	if (new_ip) {
+	if (new_ip)
 		mutex_lock_nested(&JFS_IP(new_ip)->commit_mutex,
 				  COMMIT_MUTEX_VICTIM);
+
+	rc = diHold(new_dir) ?: diHold(old_ip) ?: diHold(old_dir);
+	if (!rc && new_ip)
+		rc = diHold(new_ip);
+	if (rc)
+		goto out_tx;
+
+	if (new_ip) {
 		/*
 		 * Change existing directory entry to new inode number
 		 */
@@ -1389,6 +1424,10 @@ static int jfs_mknod(const struct mnt_idmap *idmap, struct inode *dir,
 	mutex_lock_nested(&JFS_IP(dir)->commit_mutex, COMMIT_MUTEX_PARENT);
 	mutex_lock_nested(&JFS_IP(ip)->commit_mutex, COMMIT_MUTEX_CHILD);
 
+	rc = diHold(dir) ?: diHold(ip);
+	if (rc)
+		goto out3;
+
 	rc = jfs_init_acl(tid, ip, dir);
 	if (rc)
 		goto out3;
diff --git a/fs/jfs/xattr.c b/fs/jfs/xattr.c
index c3216a34f..4a16a50ec 100644
--- a/fs/jfs/xattr.c
+++ b/fs/jfs/xattr.c
@@ -17,6 +17,7 @@
 #include "jfs_debug.h"
 #include "jfs_dinode.h"
 #include "jfs_extent.h"
+#include "jfs_imap.h"
 #include "jfs_metapage.h"
 #include "jfs_xattr.h"
 #include "jfs_acl.h"
@@ -941,7 +942,8 @@ static int __jfs_xattr_set(struct inode *inode, const char *name,
 
 	tid = txBegin(inode->i_sb, 0);
 	mutex_lock(&ji->commit_mutex);
-	rc = __jfs_setxattr(tid, inode, name, value, size, flags);
+	rc = diHold(inode) ?:
+	     __jfs_setxattr(tid, inode, name, value, size, flags);
 	if (!rc)
 		rc = txCommit(tid, 1, &inode, 0);
 	txEnd(tid);
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880764;
	b=eQ6GXns+bbO+KR10+pM41jrhNhpB27S7Dqnh6KNgFN1fzsklDbB9p0/xmWMh7DmuX0j3
	 C9fepA6dGfor8gzTFHt+F0btJtJ4yJdPeYHjEdLNj+5fjx8W5/BvrwwYDeelgU0xZ4Nsn
	 k4+1V70ocYJbD2m0gYHP94y45Bt2Goud9XmMgr5zs/yKM8qpRBoxDcwajKxsOCY6GeVpc
	 zMMhgobUECEd4Xpey2PeXPxAMH0iJpt3lVAd8Vpb6UtTSiWYLCztTwLtSLAm80AdQlHAg
	 d+rRRIWvv2dtlc7P/0cTH8pvrcZQmwCb+ET+B+V82ufKikbOgKsbFyyt6Wvdz8HljwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880764;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lubz9sO2WbEoRjyC32+0+wOvUky9L9zs7Q30TBI+Wag=;
	b=DaPqnqFp1P/lf0QowDKBoXerpZUF44HYPyT7aOPiI58AVgc+nH9/M9dFRc7Mm+SsDv+N
	 wHayh/2q/RX63SatPuNSBUefuKHWJ1Kb0878D8xw/+rDh9bmgxczi6KyqOIya0sLop/JC
	 rwTW/VRT14QmbXFLflAd2Mc3TePFZ4A3GwQju4+ERhDamKDVA9J3nqHcsYZAs0zVlzaC9
	 ogT//Dd6YqHcR+fiWN5+hwclvCMa8jt3/wFngUAnNz9bGnv1L/uhAEaGM2nCn7TzPuiHW
	 7mW6MSnhZlaQ516X9T7jcx2jRwwOx09/w/cHWZMH8MopFxChnXYFrHIdDXh/XL2P/Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Cieoz9Y6;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF2E606A31F;
	Sat,  2 Jan 2027 09:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Cieoz9Y6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=lu
	bz9sO2WbEoRjyC32+0+wOvUky9L9zs7Q30TBI+Wag=; b=Cieoz9Y6rbwN85dUdj
	Xi3BgtysZ34E5T1B6sm5DfEWUDI/NsFXvW1oj1Dn9lcdWIwROM/+5n93fzgGi1Mo
	6JtyTJ7MrM6G/Sm+gIc7zGmKvNDIzBxx4DsGS95+RnSSm/clZmWp/RDWZeX5hIDS
	XdEvBZz80yrlDH1ami6bckRw8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBXHdnxvThrxub8Ng--.42894S2;
	Sat, 02 Jan 2027 17:05:54 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: jkoolstra@xs4all.nl
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vboxsf: call setattr_prepare() after revalidating inode
Date: Sat,  2 Jan 2027 17:05:53 +0800
Message-ID: <20270102090553.3266762-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PCgvCgBXHdnxvThrxub8Ng--.42894S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr1fJw4DJF15GFWfGw4UArb_yoWrXryrpF
	WxK3W3KrZ5KF42grn5Ar4kXa4S9r1xW3y3JFZ3W3srAFnFqr18GF42g34jvr13GFyrGr1I
	qF4qqFs8GFsrZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UID7-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RKU5Gs4vfLsnwAA3g

vboxsf_setattr() skips setattr_prepare() and applies changes directly
on the host. Because chmod_common(), explicit timestamps in vfs_utimes(),
vfs_truncate(), and do_ftruncate() rely on ->setattr calling
setattr_prepare(), an unprivileged guest user on a root-owned mount
can chmod or update timestamps without ownership, and any writer can
extend a file past RLIMIT_FSIZE.

setattr_prepare() reads cached i_size, i_uid, and i_gid. After
a host-side shrink or a remount that changes uid/gid, cached values on
open descriptors can be stale. Setting unlocked sf_i->force_restat
before revalidation would race with concurrent vboxsf_getattr() or
vboxsf_dentry_revalidate() clearing force_restat.

Factor out __vboxsf_inode_revalidate(dentry, bool force), update the
dentry timestamp and clear force_restat only after vboxsf_init_inode()
succeeds, and call __vboxsf_inode_revalidate(dentry, true) and
setattr_prepare() before opening the host file. setattr_prepare() also
rejects unauthorized ATTR_UID/ATTR_GID requests with -EPERM, while
host uid/gid updates remain ignored as before.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64 against v7.4-rc3; rebased cleanly
onto mainline. Not tested on real VirtualBox hardware.

Fixes: 0fd169576648 ("fs: Add VirtualBox guest shared folder (vboxsf) support")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 fs/vboxsf/utils.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/fs/vboxsf/utils.c b/fs/vboxsf/utils.c
index a254031ea9dd..aa9c30fb8463 100644
--- a/fs/vboxsf/utils.c
+++ b/fs/vboxsf/utils.c
@@ -190,7 +190,7 @@ int vboxsf_stat_dentry(struct dentry *dentry, struct shfl_fsobjinfo *info)
 	return err;
 }
 
-int vboxsf_inode_revalidate(struct dentry *dentry)
+static int __vboxsf_inode_revalidate(struct dentry *dentry, bool force)
 {
 	struct vboxsf_sbi *sbi;
 	struct vboxsf_inode *sf_i;
@@ -206,7 +206,7 @@ int vboxsf_inode_revalidate(struct dentry *dentry)
 	prev_mtime = inode_get_mtime(inode);
 	sf_i = VBOXSF_I(inode);
 	sbi = VBOXSF_SBI(dentry->d_sb);
-	if (!sf_i->force_restat) {
+	if (!force && !sf_i->force_restat) {
 		if (time_before(jiffies,
 				vboxsf_dentry_time(dentry) + sbi->o.ttl))
 			return 0;
@@ -216,12 +216,13 @@ int vboxsf_inode_revalidate(struct dentry *dentry)
 	if (err)
 		return err;
 
-	vboxsf_dentry_set_time(dentry, jiffies);
-	sf_i->force_restat = 0;
 	err = vboxsf_init_inode(sbi, inode, &info, true);
 	if (err)
 		return err;
 
+	vboxsf_dentry_set_time(dentry, jiffies);
+	sf_i->force_restat = 0;
+
 	/*
 	 * If the file was changed on the host side we need to invalidate the
 	 * page-cache for it.  Note this also gets triggered by our own writes,
@@ -234,6 +235,11 @@ int vboxsf_inode_revalidate(struct dentry *dentry)
 	return 0;
 }
 
+int vboxsf_inode_revalidate(struct dentry *dentry)
+{
+	return __vboxsf_inode_revalidate(dentry, false);
+}
+
 int vboxsf_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		   struct kstat *kstat, u32 request_mask, unsigned int flags)
 {
@@ -269,6 +275,19 @@ int vboxsf_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	u32 buf_len;
 	int err;
 
+	/*
+	 * setattr_prepare() checks cached i_size/i_uid/i_gid.
+	 * Unconditionally restat from the host first so neither ttl nor a
+	 * concurrent lockless revalidation clearing force_restat can skip it.
+	 */
+	err = __vboxsf_inode_revalidate(dentry, true);
+	if (err)
+		return err;
+
+	err = setattr_prepare(idmap, dentry, iattr);
+	if (err)
+		return err;
+
 	params.handle = SHFL_HANDLE_NIL;
 	params.create_flags = SHFL_CF_ACT_OPEN_IF_EXISTS |
 			      SHFL_CF_ACT_FAIL_IF_NEW |

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.54.0 (Apple Git-157)


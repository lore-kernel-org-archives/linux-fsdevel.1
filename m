Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892156;
	b=Q3s3QTmxkj0lmaUckEDO9NoJ0lECLu6eXhHiLLiQjYVrXi3V2eOkfgFc3BEIieJCIEMT
	 HMerdETaP6j739YczU/oI+Mwab6bWJ8zkJK8yhEvaXv2mRzeSlUQljrFzFMKzU8YhUwpX
	 zfnsHzM5l1FU503QcwcjmSlJ1ZNc471YYsb6he/Yd7O1cNTb3bQ7B832Ff5BJyfN4s8rF
	 Ls0Q8o/bwCOfoFdqaJWpatNDSBIp7OSWT4kt28eNGLvvaMIs8SquMyC7Zi7IA/s4rpBiO
	 GfFoHw3ZVfSYKUR1ISYOqWycFiWwl7v1rTJNoIXEYtdH+DXFeybiojpiAYzSqClfyhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892156;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GQM+O706IQqSubt9mbMJe6Ws/g2/kZTwebjvzF/0ZKA=;
	b=PjaYuoQD/8kPfm6jsLOS3vtaL9wU0vMquNiPEZLhrrqeiQEw0xc7Mmb4dlrlyprniD7L
	 SHWJjqEV4A5KHQERmFwMnpLOWE57rwTSjVHs4bljGYyQgXlymb/7+n4K3MKk2Fuc27Ezb
	 LGPnQlC7vxnYgoG3EnnxKZQxeI3DX5ue6AFgV5hJjdofXGY5NDAa3rQh3CwWiOhITyyKw
	 cGyKWn5bqL94P9LW9iYFnbUDWm/TQf3PtNvKJPgFW9Si7QoOz9wwJluIr+B9//2d01QVe
	 CG/fnm2jyW3QWRU/KbRt5/YFF/xpBBEpbUlnin7Nx283BirZd1x2lw8XqQ3H1wcRFXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqoeEPMS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10D1606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqoeEPMS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B44B1F000DA;
	Mon, 21 Dec 2026 22:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892155;
	bh=GQM+O706IQqSubt9mbMJe6Ws/g2/kZTwebjvzF/0ZKA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZqoeEPMSWvbuIvo9UEpzQ0mS89Rwl+0NECd7wUBL9cejlCf7wYw1yCJk49x5MjOuS
	 zzetd2EsuhJGRwtAt/CV/LjYgNeEMplY/C1H/NnQyoe13TZEo2IUd0VDFp56Ea4VoS
	 nScdWgdYvAEaxjSX9uLioh7YODBH6kWKukCmt19LiYrwK6O+gRCc2dG6F2A74bJcmO
	 +7zFuI0v3d6+PqrW3ZzZCRhRu3czqFIqfXFlIRScBcS08XAmI5lDKRP1oLY0b2qmVi
	 mE810ym86WwRbcwqNrY8T12ff9qsZfuOgjuJQFp3+h0Ck5xJZVjo6E9qpNHvjonFEb
	 O1Cggot8Q+o2g==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:27 +0100
Subject: [PATCH RFC 08/30] nfs: bump the directory cookie in steps of four
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-work-dentry-atomic-v1-8-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3393; i=brauner@kernel.org;
 h=from:subject:message-id; bh=zkwmycOnrTkL4dlx3j5N0AwLjmNULVYbbEbeNR27arA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKaf2lU1G8K3uUNFsEwhj+RLVBbpemRs5Yhi3W
 lNciSfRMVGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn9gAKCRCOsFbVPuyx
 LVXxD/9M1Er2bGbWjwMHmxlSfnty7Jmgl2pal/eKZpfguiWVojX9lzgCG0Xk0dhtznADwsKP1pJ
 9krqGcKWCyKv/AwMtGNDes9qTJC9tEEUq1wUkfsd/IV0NkB38RP1hld/8di/ZYCpEUkamV/BvxL
 w8/3cyaHA1v3WNdUaeMFJzt9m2TuIz9JoxfUEQo7FMR6D5Mcz1LXKwtQRJrtY1WcSnSX3Dj4V+o
 cpD/5U9nVFM13gdpJcYUfnn9FEf9PP7hN9Foe1kNlN4pWa3Ag12AZK656mJhSybg9XeJHeybl8Q
 n+f+NXQX2PfjGE2THdq7LSeFdc63o3u/6tjzLWbekreKo6JSN+qd4D3jufXF4alu0iwwcMsd7d+
 VkYki3Jyo5eJ+4s1se6jCJnpFT2ATfO7YKI1KbVMd8gs4KawrdeIOS6w4oi6QzgbvkgDbbf2S1q
 QlpRw4m+wwltsBSbp4Abavbb2UbWV7PxjEtOHbzdiFJty2kuoB+fSfaennv1PovdISI1sPW4cL/
 UB1qJkYlLo/2JsZ90KzK54rvbf12hcJmvG8EMZajfWUh65OP0ANpwrt4cTXIaoGG2TUQegDtHMR
 D+ceqgz1ymElKlK3rZAt56tNPUL6XHeCz/MCDRKzNB/Z4FsD1EGz9iIlJD5XSlvgaHIpX1fV2Bk
 VMTTTbn/Ee8pFtg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A directory bumps cache_change_attribute in steps of two so that bit
zero is free in the copy that a dentry keeps as its verifier. It is
used to tag a dentry that was checked while we held a delegation. We're
going to need a second tag bit in the verifier so bump the cookie in
steps of four and give the numbers names while at it.

The cookie is only ever checked for being the same as what a dentry
stored earlier so the step size doesn't matter otherwise.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/nfs/dir.c      | 15 ++++++++-------
 fs/nfs/internal.h | 13 +++++++++++++
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index d67ddc060d96..fda241b7848d 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1373,14 +1373,15 @@ static int nfs_fsync_dir(struct file *filp, loff_t start, loff_t end,
  * full lookup on all child dentries of 'dir' whenever a change occurs
  * on the server that might have invalidated our dcache.
  *
- * Note that we reserve bit '0' as a tag to let us know when a dentry
- * was revalidated while holding a delegation on its inode.
+ * Note that the low bits are reserved as tags for the copy that a dentry
+ * keeps as its verifier, e.g. to let us know when a dentry was revalidated
+ * while holding a delegation on its inode. See NFS_VERF_DELEGATED.
  *
  * The caller should be holding dir->i_lock
  */
 void nfs_force_lookup_revalidate(struct inode *dir)
 {
-	NFS_I(dir)->cache_change_attribute += 2;
+	NFS_I(dir)->cache_change_attribute += NFS_VERF_INC;
 }
 EXPORT_SYMBOL_GPL(nfs_force_lookup_revalidate);
 
@@ -1395,24 +1396,24 @@ EXPORT_SYMBOL_GPL(nfs_force_lookup_revalidate);
  */
 static bool nfs_verify_change_attribute(struct inode *dir, unsigned long verf)
 {
-	return (verf & ~1UL) == nfs_save_change_attribute(dir);
+	return (verf & ~NFS_VERF_DELEGATED) == nfs_save_change_attribute(dir);
 }
 
 static void nfs_set_verifier_delegated(unsigned long *verf)
 {
-	*verf |= 1UL;
+	*verf |= NFS_VERF_DELEGATED;
 }
 
 #if IS_ENABLED(CONFIG_NFS_V4)
 static void nfs_unset_verifier_delegated(unsigned long *verf)
 {
-	*verf &= ~1UL;
+	*verf &= ~NFS_VERF_DELEGATED;
 }
 #endif /* IS_ENABLED(CONFIG_NFS_V4) */
 
 static bool nfs_test_verifier_delegated(unsigned long verf)
 {
-	return verf & 1;
+	return verf & NFS_VERF_DELEGATED;
 }
 
 static bool nfs_verifier_is_delegated(struct dentry *dentry)
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 04abd8d26c16..2ea4995d9205 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -807,6 +807,19 @@ static inline void nfs_iput_and_deactive(struct inode *inode)
 	}
 }
 
+/*
+ * The verifier of a dentry is the cache_change_attribute its parent
+ * directory had when the dentry was last validated. The directory bumps
+ * cache_change_attribute in steps of NFS_VERF_INC so the low bits are free
+ * to be used as tags in the copy that a dentry keeps.
+ *
+ * NFS_VERF_DELEGATED: validated while we held a delegation, so the dentry
+ *                     doesn't have to be looked up again after the
+ *                     directory changed.
+ */
+#define NFS_VERF_DELEGATED	1UL
+#define NFS_VERF_INC		4UL
+
 /*
  * ->d_fsdata of a root dentry is its devname. nfs_path() starts from it.
  * Call with ->d_lock held.

-- 
2.53.0


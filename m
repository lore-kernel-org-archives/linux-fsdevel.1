Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910959;
	b=c0ZtKDxZm1p235rLQDrupMuNN00jhjDCmHdhazTw2jtBLuLsE81gF61aIq18mTizbl3h
	 FJvH/SwPNb3ga/wrrrYQLik9ItRIabrnp0JGNbxN/a0cMPiaJpTgnmj17ed7bJtGGkjYz
	 aT/qNBLaOL/olUx44arZPF/slXb5d9TDDvaRDIjqy7vnIhJG5NHZHFoatKqnvjn8OOGmQ
	 ZwK6nyRaeK1COf6M0fiOivyUIZd9ICClET2ESa3InE4e9wY2RLEDqO+SOG0jiph5EkcQC
	 NxQ/uL+2d0JmqJKU2Q0fszRbX3RiGVKRwVFDCWe6V5duz6YJi8bLEqonc99Zh9+4Kjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H8CVb6go6Qz9Q9y4x22BtRAg+0bTFyo9JE5eJcig3bc=;
	b=siu81ui4A1dLHDdjDTPLzTxBfQZOU8zxugf0iE5IqUHsydtN7xObWryrTUJ9hcglYro9
	 BF2TFedjKKrflqcDv5vffj4UzvNiRAdvG0V6J1eoq6TAM4EJyYrr+ZQqogy2p92S16wh2
	 bsEDy7yRjC2bYIroCkNHg+RwyLbEYRMkoK8EAihZGWEB5Y6S9JleRqIo63fDqDJovmHjQ
	 91fuYK728uKcuEO+exnu4u4544ZGhWQ4n5d4OWqJURmvyrkA2SAvntOEDzTmy8jk+EMfl
	 bLJkxQkbhJQwHtzys6hRHW7wl4GRotGVsRegl50T0fi+SJiGgJfVsY4ONT46vd9WZuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWrfktGc;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0269606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 13:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0269606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWrfktGc
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so1777712f8f.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 05:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910957; x=1797515757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8CVb6go6Qz9Q9y4x22BtRAg+0bTFyo9JE5eJcig3bc=;
        b=tWrfktGcjMhE3Ql6u2Ow6q0rySVPo569XgjjiHdYRBtAFb1c2mq/ccdVGBGjd0mbJS
         3qk/2SSleFXf78n0OzZdfY56TwzzZVJQ8Sg5qo1aOuUHm6S8X/YertYtkSRq9B+KRp+E
         uL+f2f6EJgBk5y4mUaOxp8b2bc9MPWhTPVYXGhuipr6kK4hDZKCFLXuwU+GGAl0ATejG
         xCDu15Exno42smuz7+cNP3P3BIK3Ys/N1ZdwUZdjxTZl/5KlqfWFQWMTFEaxjG2zfi0J
         yhz+kQMuz7tN9aBIAqW/fFd0WFDPBhYQCAomfRBl9mkPHs/DUvYmTT7WkjY/tAXe6DwI
         JPVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910957; x=1797515757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8CVb6go6Qz9Q9y4x22BtRAg+0bTFyo9JE5eJcig3bc=;
        b=p+1o3YAMbEtm2V80hKCoPl6ol+nnzZGblObxsTTX5IbIu5EIbCLOpubF6iVrGIzBNI
         JaKAVfz/h/+gHGMIJHmQ/YGLpmSSzCsM2ZTGA+kSd7EMzg3wWM0QwqsMRjU7bCI65bEG
         hStEwy+UbjP/vosX1eTutcWFhaxs2hdG1sqy8bV3NLxkj1+yCO70J+h9V14gKtN+ZRGW
         PiVK4YVXALVqeKFETM/CkZSSrDGq2dm80AaSTd+mNCjUKcK8soJVAsZb9aNdcDPhSDQo
         yLIDXzmZ8HZAggWdVGfxBHVB0RS/943bGsZMEIbxswncFeejDM0nnzyn9e3683n+C/NG
         4wvw==
X-Forwarded-Encrypted: i=1; AL+hErFq792VbnciAgJBSRixGzre/UFmMuF7QFwXwUdS+jUtELdVVTPxCuszcT0ZkE+Rk5SCFHg35iE80uIhio4+@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ260HIAk2wEbx5XxrxJCmjosvpK9f9MMtZ6//HsCo6VjlpH1V
	L/saWutyPpMV+rFtVmnLF+6TNFrFrk1Uy6EdTPqKCURLPTEdEI8mRSkBGjr+LCYp
X-Gm-Gg: AZFdTZfzPYmnu4RsP9241fUoiBH6kky1uvdiGdEVaaJN0A2dOFkM9ecR+x8hM/Wutol
	D53sdGWKvKzXBXAgyWmrkN+p3h/9HslaAb5cr9I7kbcpUdRLTNtFZHtBY31ZM9eAgAzzHfC3EEp
	EDuYtwEkKrzoylwfGa3Fw1OcYNat7KQGq9JCn5iDp2n3jovgzuKLzaowFsKqpKwBMxDzBHtPloD
	K8IwNDjH00eUoSyyMtykszvfNCz11TAo9MlZo9DQGV6G82tRY4z/9IV7wTLaatpqzj9I1q/GIYs
	BRYWftydpnkdz2xLsiSLW2N1saYX303Y519jXReoTnFkwkFxbQzQEZ1IrH1s86PySWu0TefZ0fZ
	3dGGuhVca6n7cokDr/aDTffyxbLXGPEU69vdfLKAdzhpswAHrQtUYcXIu5jPtJuiuEVwE6DYjGw
	URAsNZjqgV4s/vaQ6akRzNNM3U9Nz5vI05530xH8+j1AFGORls0CwxXDIvRaiAYh5gqV80jBiU6
	U6qMD1lRE0ZQqSSYbYhMNAqnn+zOhhSdNJvIjjXlntJdqHZoLtJrKIKu6REdMMJCqNSItNhaOi0
	VSdbSqePnA9ZIZmH/+CjdHJaGoFv9Zri3z/359Z0tuJ+UgU=
X-Received: by 2002:a05:6000:24c2:b0:4d3:3df1:64a1 with SMTP id ffacd0b85a97d-4e04737d5c3mr11136337f8f.43.1796910956791;
        Thu, 10 Dec 2026 05:55:56 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm13307427f8f.36.2026.12.10.05.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:55:56 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: brauner@kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	bpf@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: [PATCH vfs.bpf 1/3] bpf: Let sleepable LSM programs read xattrs on more hooks
Date: Thu, 10 Dec 2026 14:07:30 +0000
Message-ID: <20261210140734.994655-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210140734.994655-1-a.s.protopopov@gmail.com>
References: <20261210140734.994655-1-a.s.protopopov@gmail.com>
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

The bpf_get_dentry_xattr() and bpf_get_file_xattr() kfuncs may sleep,
so only sleepable LSM programs can call them. The inode_mkdir,
inode_link, inode_set_acl, inode_remove_acl, inode_file_setattr and
inode_copy_up hooks are not in sleepable_lsm_hooks. So a program on
these hooks can't read an xattr, for example to check a label kept in
a security.bpf. xattr before a mkdir or an ACL change.

All of these hooks are called in process context and may sleep. The
vfs_mkdir() and vfs_link() functions call their hooks with the parent
directory locked. Cachefiles calls inode_mkdir with no lock held. The
vfs_set_acl(), vfs_remove_acl() and vfs_fileattr_set() functions call
their hooks with the target inode locked. Overlayfs calls
inode_copy_up under its own copy-up lock of the inode. And IMA may
call inode_copy_up, inode_mkdir and inode_link with iint->mutex held
when it copies up an overlay file. Add the hooks to the set.

Reading an xattr takes none of these locks. But the xattr setters
lock the inode or copy it up, the bpf_ima_inode_hash() and
bpf_ima_file_hash() helpers take iint->mutex and may read the file,
and bpf_real_data_inode() may take the overlayfs lock of the file. A
program which calls them on these hooks can deadlock. Add the hooks
to a new read_only_lsm_hooks set and don't allow the setters, the IMA
hash helpers and bpf_real_data_inode() there. Reading a label is
enough to check it before the operation.

File dynptrs and the bpf_get_stack() and bpf_get_task_stack() helpers
of sleepable programs may read a file, and some filesystems take the
inode lock to read a file. Don't allow them in sleepable programs on
the read-only hooks.

Co-developed-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c      | 13 ++++++++++++-
 include/linux/bpf_lsm.h |  6 ++++++
 kernel/bpf/bpf_lsm.c    | 36 +++++++++++++++++++++++++++++++++++-
 kernel/bpf/helpers.c    | 16 ++++++++++++++--
 4 files changed, 67 insertions(+), 4 deletions(-)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 20f18899315b..eafe8a1477c4 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -544,6 +544,13 @@ BTF_SET_START(bpf_inode_init_xattr_hooks)
 BTF_ID(func, bpf_lsm_inode_init_security)
 BTF_SET_END(bpf_inode_init_xattr_hooks)
 
+/* Kfuncs which may take locks the callers of read-only hooks hold */
+BTF_SET_START(bpf_fs_kfunc_locking_ids)
+BTF_ID(func, bpf_set_dentry_xattr)
+BTF_ID(func, bpf_remove_dentry_xattr)
+BTF_ID(func, bpf_real_data_inode)
+BTF_SET_END(bpf_fs_kfunc_locking_ids)
+
 static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
 {
 	if (!btf_id_set8_contains(&bpf_fs_kfunc_set_ids, kfunc_id))
@@ -556,8 +563,12 @@ static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
 			return -EACCES;
 		return 0;
 	}
-	if (prog->type == BPF_PROG_TYPE_LSM)
+	if (prog->type == BPF_PROG_TYPE_LSM) {
+		if (btf_id_set_contains(&bpf_fs_kfunc_locking_ids, kfunc_id) &&
+		    bpf_lsm_is_read_only_hook(prog))
+			return -EACCES;
 		return 0;
+	}
 	if (prog->type != BPF_PROG_TYPE_STRUCT_OPS)
 		return -EACCES;
 	/* ->st_ops is unset during the cfg pass; enforced once it is set. */
diff --git a/include/linux/bpf_lsm.h b/include/linux/bpf_lsm.h
index eb4a38eef87e..f5b8f951ee98 100644
--- a/include/linux/bpf_lsm.h
+++ b/include/linux/bpf_lsm.h
@@ -38,6 +38,7 @@ int bpf_lsm_verify_prog(struct bpf_verifier_log *vlog,
 			struct bpf_prog *prog);
 
 bool bpf_lsm_is_sleepable_hook(u32 btf_id);
+bool bpf_lsm_is_read_only_hook(const struct bpf_prog *prog);
 bool bpf_lsm_is_trusted(const struct bpf_prog *prog);
 
 static inline struct bpf_storage_blob *bpf_inode(
@@ -72,6 +73,11 @@ static inline bool bpf_lsm_is_sleepable_hook(u32 btf_id)
 	return false;
 }
 
+static inline bool bpf_lsm_is_read_only_hook(const struct bpf_prog *prog)
+{
+	return false;
+}
+
 static inline bool bpf_lsm_is_trusted(const struct bpf_prog *prog)
 {
 	return false;
diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..0e03f4c9a8a8 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -193,7 +193,8 @@ BPF_CALL_3(bpf_ima_inode_hash, struct inode *, inode, void *, dst, u32, size)
 
 static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
 {
-	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id);
+	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
+	       !bpf_lsm_is_read_only_hook(prog);
 }
 
 BTF_ID_LIST_SINGLE(bpf_ima_inode_hash_btf_ids, struct, inode)
@@ -300,6 +301,11 @@ bpf_lsm_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 			return &bpf_unlocked_sk_getsockopt_proto;
 		return NULL;
 #endif
+	case BPF_FUNC_get_stack:
+	case BPF_FUNC_get_task_stack:
+		if (prog->sleepable && bpf_lsm_is_read_only_hook(prog))
+			return NULL;
+		fallthrough;
 	default:
 		return tracing_prog_func_proto(func_id, prog);
 	}
@@ -333,18 +339,24 @@ BTF_ID(func, bpf_lsm_file_open)
 BTF_ID(func, bpf_lsm_file_post_open)
 BTF_ID(func, bpf_lsm_file_receive)
 
+BTF_ID(func, bpf_lsm_inode_copy_up)
 BTF_ID(func, bpf_lsm_inode_create)
+BTF_ID(func, bpf_lsm_inode_file_setattr)
 BTF_ID(func, bpf_lsm_inode_free_security)
 BTF_ID(func, bpf_lsm_inode_getattr)
 BTF_ID(func, bpf_lsm_inode_getxattr)
+BTF_ID(func, bpf_lsm_inode_link)
+BTF_ID(func, bpf_lsm_inode_mkdir)
 BTF_ID(func, bpf_lsm_inode_mknod)
 BTF_ID(func, bpf_lsm_inode_need_killpriv)
 BTF_ID(func, bpf_lsm_inode_post_setxattr)
 BTF_ID(func, bpf_lsm_inode_post_removexattr)
 BTF_ID(func, bpf_lsm_inode_readlink)
+BTF_ID(func, bpf_lsm_inode_remove_acl)
 BTF_ID(func, bpf_lsm_inode_removexattr)
 BTF_ID(func, bpf_lsm_inode_rename)
 BTF_ID(func, bpf_lsm_inode_rmdir)
+BTF_ID(func, bpf_lsm_inode_set_acl)
 BTF_ID(func, bpf_lsm_inode_setattr)
 BTF_ID(func, bpf_lsm_inode_setxattr)
 BTF_ID(func, bpf_lsm_inode_symlink)
@@ -429,6 +441,28 @@ bool bpf_lsm_is_sleepable_hook(u32 btf_id)
 	return btf_id_set_contains(&sleepable_lsm_hooks, btf_id);
 }
 
+/*
+ * Sleepable hooks on which programs may only read filesystem metadata.
+ * Their callers hold locks which the xattr setters, the IMA hash
+ * helpers and bpf_real_data_inode() may take. Some filesystems take the
+ * inode lock to read a file, so sleepable programs can't use file
+ * dynptrs and the stack helpers there either.
+ */
+BTF_SET_START(read_only_lsm_hooks)
+BTF_ID(func, bpf_lsm_inode_copy_up)
+BTF_ID(func, bpf_lsm_inode_file_setattr)
+BTF_ID(func, bpf_lsm_inode_link)
+BTF_ID(func, bpf_lsm_inode_mkdir)
+BTF_ID(func, bpf_lsm_inode_remove_acl)
+BTF_ID(func, bpf_lsm_inode_set_acl)
+BTF_SET_END(read_only_lsm_hooks)
+
+bool bpf_lsm_is_read_only_hook(const struct bpf_prog *prog)
+{
+	return prog->type == BPF_PROG_TYPE_LSM &&
+	       btf_id_set_contains(&read_only_lsm_hooks, prog->aux->attach_btf_id);
+}
+
 bool bpf_lsm_is_trusted(const struct bpf_prog *prog)
 {
 	return !btf_id_set_contains(&untrusted_lsm_hooks, prog->aux->attach_btf_id);
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 6788489a2608..7a278dcd270a 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -12,6 +12,7 @@
 #include <linux/ktime.h>
 #include <linux/sched.h>
 #include <linux/uidgid.h>
+#include <linux/bpf_lsm.h>
 #include <linux/filter.h>
 #include <linux/ctype.h>
 #include <linux/jiffies.h>
@@ -5280,9 +5281,20 @@ BTF_ID_FLAGS(func, bpf_dynptr_file_discard, KF_RELEASE)
 BTF_ID_FLAGS(func, bpf_timer_cancel_async)
 BTF_KFUNCS_END(common_btf_ids)
 
+BTF_ID_LIST_SINGLE(bpf_dynptr_from_file_ids, func, bpf_dynptr_from_file)
+
+static int common_kfunc_filter(const struct bpf_prog *prog, u32 kfunc_id)
+{
+	if (kfunc_id == bpf_dynptr_from_file_ids[0] && prog->sleepable &&
+	    bpf_lsm_is_read_only_hook(prog))
+		return -EACCES;
+	return 0;
+}
+
 static const struct btf_kfunc_id_set common_kfunc_set = {
-	.owner = THIS_MODULE,
-	.set   = &common_btf_ids,
+	.owner  = THIS_MODULE,
+	.set    = &common_btf_ids,
+	.filter = common_kfunc_filter,
 };
 
 static int __init kfunc_init(void)
-- 
2.43.0


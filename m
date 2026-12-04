Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398987;
	b=Wb+KqaXdmz2IxHT6CZ+K/eJbpbkqvVECade5MrWOpWwKZYJn0Ex2hm6CcXGk/F7foOcr
	 OoVw9GG3n4lYkL6W0stOlu1+N6m13/sH4/e4uLS5KWOiicWQr/erkdoVeEDeLkI5vMHQB
	 z3rt4fRGg1Uwvh1hs5LKIJt4Mtj1Bb5gJo+j10hUj0hJY1FPVpQ3CQn7W+WRenpm4mM6n
	 BxPOHPWoNyPhedYYotappFAheAZXBoqamhTY8D2gXtKOiSn8Ln9d2bEZCUwO1+BnjN9YC
	 ByAAyVH3zzT6Odx2PbtKvn7JpHLW5mcEEdpa/xlESH8TW2SMC33QCwbFZNozVUbVuGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QeUupYGwBVYxT52t0dwWBaIc+eOo/1B0RZxf8Xu+Bj4=;
	b=drCV28GPxgNWLSJ2j6oemDuRpwHKj0Sm9CYcjHXNcou6puHNXlbQUY1VZmKLtvxlwSPM
	 G+A7lve5oldZnc+PKhvWsVZYK6+5RAJs5KfVW9FOJN5y7IVMKhX+8egbgrBaUNkf3eD7P
	 41AES3Rm11NrHvIYGSCZhpP9BgS5zvJmRztEDgT9tJwsOKpjkGhR1Hbgfusqg8Wj/OagH
	 LIw4nH5YUkqjDWlBajyjN9mGTmJku2ir6tRLQJ+DppzxOj55OSlnGybJQEfx7IqA2IfFV
	 aofjHHXvdL75v6rljP8U3EnAsCi0SwGHjZgY6b0nRMRggXwqlI78a1o1k5+PMFDMzQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbO0+nam;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F8E606A6BB
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F8E606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbO0+nam
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso18970785e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398985; x=1797003785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeUupYGwBVYxT52t0dwWBaIc+eOo/1B0RZxf8Xu+Bj4=;
        b=YbO0+namKT8t/iYXvbSy5ynTgnvPEnDx5K2WKG83/+75U+e9BfTSevY/n2YCi5iHhJ
         aoqCF2ApXLa3uZpDFzL553MbJ5XRUb0KoLHZNYWRrATF5twA6E8PHSDBupRzHQwZmpkd
         NDc4LcxlPG7onI99eZqO1XK5HWDzbNdrwxqPJdR+aplUbZpHAT3GEoWCB8KGzMG5dsx1
         87PjrIc1TG0chjKijnq6Pa+KoxmVK4VOvlIkY4wdzRhuRQzaWAXGiIHMwm/41x8b+/IO
         YuHjgTgBsR5I1kmNQpkiFffT8iu0BTKp/GXVxRuw71Lw817DmdDkMgrAg1hcRv8b9524
         3lzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398985; x=1797003785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeUupYGwBVYxT52t0dwWBaIc+eOo/1B0RZxf8Xu+Bj4=;
        b=sL3rbSn93Owsxwp786b7PF2oX6hJOktGZmRhL2beo3+OaGsTOCOrOg9HTdOBN4WtpO
         WgwqtnqFu+ib2u3NBYra/dOGz8rZWDDMgLEWVOaCHc/UNqICMEznRdS2zV/F3v/z50+N
         JShh1lLAhCh0KVhNpCsVkG4QdiSy8deN5uwHHbH5exGdDvc/XuEywxKMuHv8b5vycvDT
         mWygbV09mxj4msSxqFsOlL1chIvxlEHUFztoBt4qsc8/6udfkI+DjjMYN0YegrHc689K
         +eIGtq4q+I61QuuVyj68+KBYJmXTuXeCxL3fmAbPAM8h5V6RVQJ6dmXXmH2x1IaDnRx1
         SLqQ==
X-Forwarded-Encrypted: i=1; AL+hErHPNqnoI1n/j1UHwYVE7W6Fmup7p+VT/rxhg3wN74aaWJqgiCInWTb1Y9IDg3yZGqLgf+1qPxYcPx7eM7JC@vger.kernel.org
X-Gm-Message-State: APuU4Z/p4lIq6aM67H38TjoWIl4ZdyhR16I2rC3UQXpaE72XpEGR/bDb
	57Qjdfd0SsqWkYlWWYu9pyrsqKAxW5Ph3QETBTNcZ4AR5NP3SLV8lOi1
X-Gm-Gg: AZFdTZe4nrL97ft3CThT74H5pq3AKsMKXVm0ewDk9NBWkIwx4yRANGBQ1SUwRgQ0ipy
	C0eNdY5G/qfqngjMruFu4N+WM1Grwihdbp3EoDSthYLu03xfD3kW7Uz0E2QaIshm2aeYbiX/m5j
	2hHFsFOv+bxrb5oR0nPKJcP1gu2e/xV/TF87hrivHWVQrs1/oRShd1joWyojfsjwP7QHT7EVC1a
	pkcF1oWOWN7d7ZqwcIvEsUmSDInImFqPm1oT1XdiukRvFOgKIF3oHYnBhJnS8uEr/HcQFwtS/s2
	n2j7QS/kmjtEKKRc9RNlHxs8VQ/SAcFEB4xg+lhbELybHyXbXJIqTuub+meEfcYE+PC4RpiOGwQ
	SY6jDrwOSHVlX0LfBAlL9IniZx9bt+tTaIwSJqb+IZpaFzBtngkg/Ex0viEseBSh49y8F7Z+Do0
	ucNFt+XM4D7aACHz2ht6tURVnpS3OoHFBS7dl5b5B0XAbPnN0+4cDICKeWNUa3Kmy7ddnb0jeGQ
	nJpgTn6Y0O86Zzi65e+y5thCUevCMe/LOG29Fhmop/FSrUp6b5oyntqas21Jf9BFe0H6CYV1rfm
	jbuiLsgJwrx7zNtf+ciIVYfUz9WOWTs3W/GnndHo9PX3vlj4Y9GDUj85znhJbxVFle3u
X-Received: by 2002:a05:600c:628f:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbeb88b99dmr50559295e9.8.1796398984747;
        Fri, 04 Dec 2026 07:43:04 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:04 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	bpf@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 bpf-next 4/6] bpf: Let sleepable LSM programs attach to six more inode hooks
Date: Fri,  4 Dec 2026 15:54:34 +0000
Message-ID: <20261204155438.1413411-5-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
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
these hooks can't read an xattr, for example to check a label kept
in a security.bpf. xattr before a mkdir or an ACL change.

All of these hooks are called in process context and may sleep. The
vfs_mkdir() and vfs_link() functions call their hooks with the
parent directory locked. Cachefiles calls inode_mkdir with no lock
held. The vfs_set_acl(), vfs_remove_acl() and vfs_fileattr_set()
functions call their hooks with the target inode locked. Overlayfs
calls inode_copy_up under its own copy-up lock of the inode. Add the
hooks to the set.

The bpf_set_dentry_xattr() and bpf_remove_dentry_xattr() kfuncs lock
the inode themselves, unless the hook is in d_inode_locked_hooks.
For such hooks the verifier replaces them with the _locked variants.
Add the ACL and file_setattr hooks to this list, otherwise a program
which calls the setters there deadlocks. On inode_copy_up the setters
can't be used at all: overlayfs would try to copy the inode up again
and wait on the lock which the caller already holds. Refuse them
there. Reading an xattr on inode_copy_up is fine. On inode_mkdir and
inode_link the dentries passed to the hook are either negative or
not locked, so the plain setters are right.

The bpf_ima_inode_hash() and bpf_ima_file_hash() helpers take
iint->mutex, which IMA holds while it locks the inode or sets
security.ima. The ACL and file_setattr hooks are in
d_inode_locked_hooks, so the helpers are not allowed there. IMA may
copy up an overlay file when it sets security.ima, so don't allow
them on inode_copy_up either.

Co-developed-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c   | 18 +++++++++++++++++-
 kernel/bpf/bpf_lsm.c |  7 +++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index a512d449b54d..6021e9f60ad2 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -527,6 +527,15 @@ BTF_SET_START(bpf_inode_init_xattr_hooks)
 BTF_ID(func, bpf_lsm_inode_init_security)
 BTF_SET_END(bpf_inode_init_xattr_hooks)
 
+/*
+ * Hooks that may not set or remove an xattr. A setter on the overlay
+ * dentry of inode_copy_up copies it up again and waits on the copy-up
+ * lock the caller holds.
+ */
+BTF_SET_START(bpf_xattr_read_only_hooks)
+BTF_ID(func, bpf_lsm_inode_copy_up)
+BTF_SET_END(bpf_xattr_read_only_hooks)
+
 static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
 {
 	if (!btf_id_set8_contains(&bpf_fs_kfunc_set_ids, kfunc_id))
@@ -539,8 +548,12 @@ static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
 			return -EACCES;
 		return 0;
 	}
-	if (prog->type == BPF_PROG_TYPE_LSM)
+	if (prog->type == BPF_PROG_TYPE_LSM) {
+		if (btf_id_set_contains(&bpf_fs_kfunc_lsm_only_ids, kfunc_id) &&
+		    btf_id_set_contains(&bpf_xattr_read_only_hooks, prog->aux->attach_btf_id))
+			return -EACCES;
 		return 0;
+	}
 	if (prog->type != BPF_PROG_TYPE_STRUCT_OPS)
 		return -EACCES;
 	/* ->st_ops is unset during the cfg pass; enforced once it is set. */
@@ -563,11 +576,14 @@ static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
  * should call bpf_[set|remove]_dentry_xattr.
  */
 BTF_SET_START(d_inode_locked_hooks)
+BTF_ID(func, bpf_lsm_inode_file_setattr)
 BTF_ID(func, bpf_lsm_inode_post_removexattr)
 BTF_ID(func, bpf_lsm_inode_post_setattr)
 BTF_ID(func, bpf_lsm_inode_post_setxattr)
+BTF_ID(func, bpf_lsm_inode_remove_acl)
 BTF_ID(func, bpf_lsm_inode_removexattr)
 BTF_ID(func, bpf_lsm_inode_rmdir)
+BTF_ID(func, bpf_lsm_inode_set_acl)
 BTF_ID(func, bpf_lsm_inode_setattr)
 BTF_ID(func, bpf_lsm_inode_setxattr)
 BTF_ID(func, bpf_lsm_inode_unlink)
diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 6c79d4786f67..c4b626b0dbda 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -200,6 +200,7 @@ BPF_CALL_3(bpf_ima_inode_hash, struct inode *, inode, void *, dst, u32, size)
 
 /* Hooks which may be called with the inode locked or with iint->mutex held */
 BTF_SET_START(bpf_ima_inode_hash_denied_hooks)
+BTF_ID(func, bpf_lsm_inode_copy_up)
 BTF_ID(func, bpf_lsm_inode_getattr)
 BTF_ID(func, bpf_lsm_inode_getxattr)
 BTF_SET_END(bpf_ima_inode_hash_denied_hooks)
@@ -349,18 +350,24 @@ BTF_ID(func, bpf_lsm_file_open)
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
-- 
2.43.0


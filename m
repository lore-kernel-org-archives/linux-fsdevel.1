Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910962;
	b=DH4WeT6rcdDUwuNgbn1kE5dRm3DwCEF+QD4wcMcY1SQrYW4RlKPqZKQIB8+AVWZKfzNs
	 b5jBaIubUCeR1C39L4k36DO7sS5BTOET7Dy3nCH63h74r+/xfYPiEKvuirje4yiKLqSWT
	 1inK7FZ8YNGUyBrykRxY0rPZ525UOiQVRWDaKCfnrCV9IP20vhSwpdDRKf11d6XsDooPY
	 8zk6fI/zHwMAaPK5zghU6dvR7h9+vXkoYWIhd67ox1wuSF5MRjzgnPK+1aX2btldwLlWa
	 euWuiUg6ee6nK7HfSfXCwNenDtDpeEqj6wuZApHkdORmPfvuPT2PAynhKSQNNCmUmZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kgyZDCdGTt6vmPBp3h2GsjPdRPsoNgNkwnGgdSYj8Fg=;
	b=j5aNZDq+d1UlguGW1VsRxj6XfJhXHsqiVitz3KYTG7ntlBDcNjRkgfk20exMkYI9FgDZ
	 Zx49BLWwJkPG2p9DW55wXcZaxr6i4CAv8h9wROWxvgAp8l9R0aDlnWvGPY1FmrbuAGID+
	 ePqu1dze99xciohZLACk7kslpO3J6RNxxHXcCDKrjKT0MPsJ9IJoyF37wfMjrxHZ4XDw1
	 qQy/1HIG2/xa7HOr3jwAFpgjp87WJLBS2I3RK/uk22NaO8eioiKPUeRDLara0zwvIiZFR
	 lIaEFh2x71cbqGMd+CUnnSfDtvWKUUywNYiwm/a3CVJjLt/y4mAxsDGADjwfp6kgqMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTOYyJpt;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8744F606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 13:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8744F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTOYyJpt
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1724334f8f.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 05:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910961; x=1797515761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kgyZDCdGTt6vmPBp3h2GsjPdRPsoNgNkwnGgdSYj8Fg=;
        b=FTOYyJptov2Seh8rlv0gIRzRcY9nABBFnlP2HafO+95Uj8GVQZyiVh1NTc95VpGd4t
         6LdgNWw9yZjWAx9CcovlRZX49Gxliny631rXF+9t7oJIkdQ7HZ/azNitL1LpSa1Ck/JN
         RhlBUj/bvPCJeW8vxIbwgF6Cxz1tCzhCkf1htaXCw0r2rdRiWGHhA9yk2LYUEqijNAtr
         p5PTRj/0C3Pi2NrudLl3tExaXgWm2dqajLhY9B50sUy41Hdz7zVvzPo2noPAodMZlDC7
         nABNzeOERdOsAgPy8pQE0yvcUCzIkOlodC3PtQG4/rWjo+lKgg5jXSPy/Azbj4tlgGMc
         31IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910961; x=1797515761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kgyZDCdGTt6vmPBp3h2GsjPdRPsoNgNkwnGgdSYj8Fg=;
        b=epRjUTpIOh36CRfV+lDfKKA7uDlLvwPTlkg/hjTGDB42PP/EZ7THRhBgPwHbe5eUaB
         ydizn6LmB1JGlHGw9H/g1sKpS8FJJ1aSe4DlU4Ln94e/FA13p1nEGrFKfBYm/mwj518X
         /JEA8yH8cVIJB1OvSXOe36LEu9nnNsWpUpSYm6WPfZQTBE7GRKHqtqyRhnICOpW80dUc
         LHP0SN0HopeAk3wQSwAyc2sf5lS3Awhdm0b+1SggSjmMX/a3Hi8VyhocYUY3ocI/PRIc
         mh/BDVCnO3Ivj9HQGwSi2HSvrKhaz2TPwQxLnAyITHgbTpXwkUmJ8o1icp+2nBR/oKp1
         1l4Q==
X-Forwarded-Encrypted: i=1; AL+hErEEw98vMcmVpzY1tXD8I05PyTJgIZIU3NR/cH18gTpgf7t2//bb3mNhdtR5vN4AbTuDgXCIgmgUtHuDMo7a@vger.kernel.org
X-Gm-Message-State: AB4q+uFwGvWA2v54vLO7t7NPt83gcF+Qo4oaxR6sDQsXv0jM7hz6AzX6
	gYF2ZQPUIC6qzGqDJS/dF+kfJpEac6eS1hOlzpsqrsU+abmBJ4zyfqey
X-Gm-Gg: AZFdTZeJQu0yzdROVi2t3ELAlyYvXL3vaPw5dk+ifjeI3N7c25Dev9KegiPz9THlMYu
	qGZr77z9uwoNDhcoYbHJl/lgySWCEyoSNgFSLRi5HSdTfVza2EbC19NNeEOx6VYQnVjwI++ug8T
	njrk+48Ggm8zGFVEH+JzCFtJ42wk32gq/NdEdxShXtcIfo9UE5ABMMj3cLjgjG5CPYNOhMEKjnY
	e/M5zDJjCitHFG4+9d+RoiiE2j/eE/40ly+NCxZej/x2rN45KJ/3+CPcqExvP2FqRYeE5mO4cJv
	fGkrSR2X+m2vKRxjiERwQRS/1crKVLxNlvXq+42SlHUWnFPJNxmJiZKm51NW0f4LN0jzze35bPC
	YNbdGDnrstuG2sS7dCl+ckCwGrr8PjV+sLodL5muzsd4jtvObzthn0G2S0/yEh4jpMBekhWlUmY
	vHnaBlhWOJTHZa7IdfbhpCPlCM7iCORU0ixu+9Qw1e1LSV+ZHfshEwi4cku7qiHC9ydzetUmJhF
	4ti8igIIUMS+IbVDzykqpg53E5dKK27yY7sy/bH/7+fQ4K93CMBCU7vvyNQStZYQHTRrP3tRs2T
	2u0HDT15S0ALaoa4hHRoaeUaGsL4o7onyik4mQaJGahM2TQ=
X-Received: by 2002:adf:e011:0:10b0:4ce:a021:2b5e with SMTP id ffacd0b85a97d-4e04a07f78fmr8137497f8f.38.1796910960849;
        Thu, 10 Dec 2026 05:56:00 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm13307427f8f.36.2026.12.10.05.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:56:00 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: brauner@kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	bpf@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: [PATCH vfs.bpf 2/3] bpf: Add a bpf_get_inode_xattr kfunc
Date: Thu, 10 Dec 2026 14:07:31 +0000
Message-ID: <20261210140734.994655-3-a.s.protopopov@gmail.com>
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

The inode_create, inode_mkdir, inode_mknod, inode_symlink, inode_link
and inode_rename hooks get the parent directory as an inode and the
new entry as a dentry. To check a label of the directory, a program
needs to read its xattr, but bpf_get_dentry_xattr() takes a dentry.
The only dentry of the directory at hand is dentry->d_parent, and
the verifier doesn't trust it.

Making d_parent trusted would be wrong. It would be trusted on every
hook, and many hooks don't hold the lock of the parent directory. For
example, inode_getxattr and inode_readlink hold no lock at all. A
concurrent rename can then move the dentry to another directory, and
the old parent can be freed while a sleepable program still uses it.

Add the bpf_get_inode_xattr() kfunc which reads an xattr of an inode
through one of its dentries. Xattrs belong to the inode, but some
filesystems like cifs build a path from the dentry. So take a hashed
dentry with d_find_alias() if there is one. An unlinked file which is
still open has none, so take any with d_find_any_alias() then, as
inode_doinit_with_dentry() in SELinux does. The kfunc doesn't change
xattrs, so the setters still get only the dentries passed to the
hook, and d_inode_locked_hooks stays correct for them.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index eafe8a1477c4..0d357d999236 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -169,6 +169,38 @@ __bpf_kfunc int bpf_get_file_xattr(struct file *file, const char *name__str,
 	return bpf_get_dentry_xattr(dentry, name__str, value_p);
 }
 
+/**
+ * bpf_get_inode_xattr - get xattr of an inode
+ * @inode: inode to get xattr from
+ * @name__str: name of the xattr
+ * @value_p: output buffer of the xattr value
+ *
+ * Get xattr *name__str* of *inode* and store the output in *value_ptr*.
+ * The xattr is read through a hashed dentry of *inode* if it has one and
+ * through any dentry otherwise.
+ *
+ * For security reasons, only *name__str* with prefixes "user." or
+ * "security.bpf." are allowed.
+ *
+ * Return: length of the xattr value on success, -ENOENT if *inode* has
+ * no dentry, another negative value on error.
+ */
+__bpf_kfunc int bpf_get_inode_xattr(struct inode *inode, const char *name__str,
+				    struct bpf_dynptr *value_p)
+{
+	struct dentry *dentry;
+	int ret;
+
+	dentry = d_find_alias(inode);
+	if (!dentry)
+		dentry = d_find_any_alias(inode);
+	if (!dentry)
+		return -ENOENT;
+	ret = bpf_get_dentry_xattr(dentry, name__str, value_p);
+	dput(dentry);
+	return ret;
+}
+
 __bpf_kfunc_end_defs();
 
 static int bpf_xattr_write_permission(const char *name, struct inode *inode)
@@ -523,6 +555,7 @@ BTF_ID_FLAGS(func, bpf_put_file, KF_RELEASE)
 BTF_ID_FLAGS(func, bpf_path_d_path)
 BTF_ID_FLAGS(func, bpf_get_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_get_file_xattr, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_get_inode_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_set_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_remove_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_real_data_inode, KF_SLEEPABLE | KF_RET_NULL)
-- 
2.43.0


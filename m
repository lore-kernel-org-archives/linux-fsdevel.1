Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227890;
	b=sML8C2Yw9sNcRYVNYOr3UjAUNB6MvZoMvqn05dFpSCRMwXvNXM/d7QG0D7FhjvdgBE7R
	 yWmePnro+4D2IYTB/+3+38UBySo5YIFuHxh6VF48dQKtho0Ze12mCpHQq5hfkV7fkPTDG
	 Sn+5/egB9Kf+mGGeqF05/ygrVK3F4zLy82zQkb02v/aN0Aktq55TF4p/jqeIk8lZvaVAn
	 OmKCMPKvHEjtwupvY4ZCc9Z500t95sC5d27oUxNpsIH91uztMWXnGnbqM83ylK5yrrnkf
	 SZ/6guKc58SPw2A14hFwGNoYqFxz4/S+3ZJevSAnKR1nWvqUWNGMtVC1UC2bpdYI0Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227890;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XAOskqSUa5w3hIFC8zyydh/t1rSYJAoE945V4L8vm0k=;
	b=nmHEMWl9MYJDIkvENXtH+yu+W0Q0ALbcDYEEZkH1Js0ru5F6oeUUF1y4ye9irufSG+Hm
	 Rrm6D2IPa+h8XYg0jcoyA4uVUrMVD/5BN+BQ5Zx8bHdtoDgbeGSXZMrKI7/mrAc8yr/px
	 pK4FQ8odL7Juy9/zBa/ump4H21UT8mrqidu5/kspgihuBU6HoSaJVwnPEA4xjHNvOrk98
	 a7Xpq86DQCuMMK+5f2yC/hLv9lokwCqhNiBet0Vg1AKETbJJBhhTsCR8LKLl7JK+SVhY8
	 YDCwqc59Mo+qoh8nDWk7uqt5M7qBOKRRsXUURCp5p2+88/BAA1OjmlqqMNiW0EbGxQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q0kCspK8;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B62606A32D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 05:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B62606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q0kCspK8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=XA
	OskqSUa5w3hIFC8zyydh/t1rSYJAoE945V4L8vm0k=; b=Q0kCspK8awrk7POnXr
	4pTUscCNHszvMMsh5vn7FvHLPeKzPPYz2PioOZfku6k4lPdAELazrs7ln9ZrSxHr
	c9wEZ/DLYYMEP143LH3jauN/F09MWS8vxcAWLAyDRQwAMjliRBKwiSulk1dJV0Rg
	hNSJ+QyH3UZUheYZnkv6J8hHc=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wB376JhhR9ro685OQ--.24678S3;
	Mon, 14 Dec 2026 13:57:54 +0800 (CST)
From: shaos <shawnq1@163.com>
To: brauner@kernel.org
Cc: viro@zeniv.linux.org.uk,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Subject: [RFC PATCH v2 1/2] xattr: account for existing values on replacement
Date: Mon, 14 Dec 2026 05:57:52 +0000
Message-Id: <20261214055753.835121-2-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214055753.835121-1-shawnq1@163.com>
References: <20261214055753.835121-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wB376JhhR9ro685OQ--.24678S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxCry8XFWkXw48uw13uFWxJFb_yoWrAFW3pr
	47Cry5tr4UtFy7J3y3Ar17Za4ru34fKryDCrySk3ykZF47Cw1SkFy2q34YqFW7Xr18Janr
	tw4qqa4rCa98XaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7189UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwMcKmsfhWOF5wAA3K

From: Shawn Shao <shawnq1@163.com>

Replacing a user.* xattr in simple_xattr_set_limited() charges the full
new value and an additional xattr before the old value is looked up.
At either limit, this can return -ENOSPC even when the resulting xattr
count and value size remain within the limits.

Look up the old value while the caller serializes updates. Charge a
count only for a new xattr and charge only the size increase for a
replacement. Release reservations if simple_xattr_set() fails, and
account for size decreases after a successful replacement.

Fixes: 4fbe9e78bb41 ("xattr: move user limits for xattrs to generic infra")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Split the sockfs selftest into a separate patch.

Tested: sockfs replacement reproducer on Linux 7.4-rc6 baseline and fixed
kernels.

 fs/xattr.c | 66 +++++++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 53 insertions(+), 13 deletions(-)

diff --git a/fs/xattr.c b/fs/xattr.c
index 0acea1ad77a94..c58ef4b207563 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -1511,6 +1511,17 @@ static inline void simple_xattr_limits_dec(struct simple_xattr_limits *limits,
 	atomic_dec(&limits->nr_xattrs);
 }
 
+static inline int simple_xattr_limits_inc_size(struct simple_xattr_limits *limits,
+					       size_t size)
+{
+	if (atomic_add_return(size, &limits->xattr_size) <=
+	    SIMPLE_XATTR_MAX_SIZE)
+		return 0;
+
+	atomic_sub(size, &limits->xattr_size);
+	return -ENOSPC;
+}
+
 static inline int simple_xattr_limits_inc(struct simple_xattr_limits *limits,
 					  size_t size)
 {
@@ -1519,11 +1530,11 @@ static inline int simple_xattr_limits_inc(struct simple_xattr_limits *limits,
 		return -ENOSPC;
 	}
 
-	if (atomic_add_return(size, &limits->xattr_size) <= SIMPLE_XATTR_MAX_SIZE)
-		return 0;
-
-	simple_xattr_limits_dec(limits, size);
-	return -ENOSPC;
+	if (simple_xattr_limits_inc_size(limits, size)) {
+		atomic_dec(&limits->nr_xattrs);
+		return -ENOSPC;
+	}
+	return 0;
 }
 
 /**
@@ -1537,8 +1548,9 @@ static inline int simple_xattr_limits_inc(struct simple_xattr_limits *limits,
  * @flags: XATTR_CREATE, XATTR_REPLACE, or 0
  *
  * Like simple_xattr_set(), but enforces per-inode count and total value size
- * limits for user.* xattrs. Uses speculative pre-increment of the atomic
- * counters to avoid races without requiring external locks.
+ * limits for user.* xattrs. New attributes are charged before insertion;
+ * replacements reserve only any increase in value size. As with
+ * simple_xattr_set(), callers must serialize writes to @xattrs.
  *
  * Return: On success zero is returned. On failure a negative error code is
  * returned.
@@ -1549,22 +1561,50 @@ int simple_xattr_set_limited(struct simple_xattr_cache *cache, struct list_head
 			     size_t size, int flags)
 {
 	struct simple_xattr *old_xattr;
-	int ret;
+	size_t reserved_size = 0;
+	bool reserved_count = false;
+	int old_size, ret;
 
 	if (value) {
-		ret = simple_xattr_limits_inc(limits, size);
-		if (ret)
-			return ret;
+		old_size = simple_xattr_get(cache, xattrs, name, NULL, 0);
+		if (old_size >= 0) {
+			if (flags & XATTR_CREATE)
+				return -EEXIST;
+
+			if (size > old_size) {
+				reserved_size = size - old_size;
+				ret = simple_xattr_limits_inc_size(limits,
+								   reserved_size);
+				if (ret)
+					return ret;
+			}
+		} else {
+			if (old_size != -ENODATA)
+				return old_size;
+			if (flags & XATTR_REPLACE)
+				return -ENODATA;
+
+			ret = simple_xattr_limits_inc(limits, size);
+			if (ret)
+				return ret;
+			reserved_size = size;
+			reserved_count = true;
+		}
 	}
 
 	old_xattr = simple_xattr_set(cache, xattrs, name, value, size, flags);
 	if (IS_ERR(old_xattr)) {
-		if (value)
+		if (reserved_count)
 			simple_xattr_limits_dec(limits, size);
+		else if (reserved_size)
+			atomic_sub(reserved_size, &limits->xattr_size);
 		return PTR_ERR(old_xattr);
 	}
 	if (old_xattr) {
-		simple_xattr_limits_dec(limits, old_xattr->size);
+		if (!value)
+			simple_xattr_limits_dec(limits, old_xattr->size);
+		else if (size < old_xattr->size)
+			atomic_sub(old_xattr->size - size, &limits->xattr_size);
 		simple_xattr_free_rcu(old_xattr);
 	}
 	return 0;
-- 
2.34.1


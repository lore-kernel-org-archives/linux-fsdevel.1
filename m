Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372518;
	b=RPIjemaXkHdwRfL7qB6YerE+td3az/pmyqJsJBGC5/BH+ZAqJhiG13qfARoOSsIEx7HM
	 b94/uc617hCk9IlUwgk2jOBeIsjngSrakewwLWzIgPQAMAPF1lSiz0YgXSyj6OLTZGftZ
	 yM84JA8FyNLnwDthYf8G1LRPo0J8mdcdk+AUEHhjdgXsx6HOgGYGOYrY+qxfuItcgcPhN
	 PwVJO62yvVTqtJDrf1od0QyvbrZ1Tx7Mmlkr6BxVLsVGzM2bJVosVvm4WLh6oU5IK3E5n
	 u09tKt+WYsBsfVRPdnT+uUjxov9OFeN7Hw62mAxCy3JQWk8zyxtK4ht2HOyTqD2B40w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
	b=5WQ4oyVhxG2M8SgUFxwrn7oAaFOhjE8E2q2xtfWpvHo55aXvaSHh+ifriWC5nI/bld72
	 SENAgvlN2eU5tO8NfKi3NfUELag8wjqJhnIdbTkjaHIIfrg1Nhr6BKtxL2ZndtYv+YOg8
	 wCnCtwFRKtUhtFRGQ+KfjAzp2G6y33kG75RdnI+wd5yL+swAxvq48v+KD2f0LxjAUhFNp
	 oTDMb4Jm4+PmYDG9/B7WwflhHHZCpAg/IlAfRYxR2MzfGijItbNrh1JXRLKpEi3mjF82A
	 Ntg+dqsnRjcLA46rYqbIKsHzK6s6rJ0PZUeALeGWOCGWIm1GLP4/QcHynQ8q3WN2CXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yC3uCOhi;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAD4606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 08:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAD4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yC3uCOhi
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so2502365ad.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 00:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372517; x=1796977317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
        b=yC3uCOhiTTwN2vyb91Zwp/6xKekjKUIRkeVZPI4rqncA9PG0IsYg76dYgYvhBKBc1d
         h/X8pBqTfN/HSZQ9bStapo5Gh6JPzu2LVmZ0D0DXp4TLAeuAGO141mqOV0Z1wd7HDDbW
         /AWLQUa+8BKZfJEkXMg738izWb4XdVwbqE+3ohcF58texNVa12Vp92sXaXrtgAnFOH5m
         KIK3BuFKuyM0A0456Br2xfBC4uxMOmvORpLf0BVRjmVApoZYIK5ZrjI+4Yf4ewe5Ltvi
         PjuCT1Cb48LlcH41Hph5PwT+r8WnfyELonIwK6OfVwwFezGNzQRW8ShY4p5k3n1fAh+J
         RShA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372517; x=1796977317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
        b=iBMkAC8jl1zCxJFZJ/ZShNSS9VpFfw7E3lKN4ff33ow8REJvmYCYUKIiGK+QfRzc3d
         UISwr+I4TQQee5J82p5aUD1AMA4M/jWRswSlLxOWV6NIkknFOjC9hjiynImZFx+IXaw0
         ZVUh7zAB8kTTZzcHrtqmo1i70o6D+Wdqn8vhyZlUv9URbLT/7VqV+aZdg0isIn7xoZx5
         3n3iEiwEMRiC2on0XxotugH43sIzJAFW357UdHGocAXvm63a0qgo4r84jE3DuzaiWaKv
         ltvJgml1SN1cV93g8YI/IoX6FNuiLTaJESwVEyYIuIglxlbMMRrK/7F1zzH73eM4q8Mw
         5bDQ==
X-Forwarded-Encrypted: i=1; AL+hErE4lTK8V9BKmjmu2gN1xL0rb0J0hJx3S6DnAlPc5TQ9eTgEh8xhJBgk3UTMASF5imlia2urjQ4GOpeElCjG@vger.kernel.org
X-Gm-Message-State: APuU4Z+E1suSaHvL8FDpY7YrrSnjTDn11roweVq8bkl/IpZN6dWXWnld
	5Wx21L0KJpHZc1M+wR2/0CcnA/QzhFJjE7yt1XPwd7fkqb406ytLPA8Q
X-Gm-Gg: AZFdTZddhD+V73eEJjIwkwusWdXfebrNQmIdcyYYUso4OoFmtGB+cSjYzNTlefq/G+K
	xb7nVDIcaFr4w8vgXEXClB2qR8rnrCIEZKZ0tr6RpKq/S4LunAKl6FUT4QQfclRBwpFDNRg5BYB
	EpiylS6zbT7u4zdEpk3XcvOf+zgCS2vVrkgPZhqc1PvsIq1Ks0IaDwk3WrZYxXgtvcBxEUterGl
	kysbC7pNYE5mqevGyW1lR2b8xiJsqFftMIUm5+eSPwWuJLLKMiNh3VIbDD49vzeFXnlGek7pdxb
	jrnWX0zEMsHwtgOsulBwrsdy+YLfYf5P3UCdAIS7BHQyFPEUO3LJL68V8TRyWvuxflM4VMT5Sc2
	rcEL1LS5Xcznb/Z844PPR01lfVc2U9q+iwmGxg/pvY3CCy6mGqCGVFcaI3Lhm8w67YaTro5JfLm
	CKPt4EAqmtMtZ8feoVSQJjlMZ8VIiykohZEMYCkYW5I4oC0JryuDENLAP0i+HBEcuquIwQZ0jYz
	fMOBo3IcyB52yfpdHUYww4UqcDnTi0Rh7bJlR7wI3cXiWwW/oEZLMVO23O75ltRu7QeYOTj9ZHg
	6TqZFN+gjalN399evQWdm4JxIoIY8znEkS/83FvKfdAPF7zQY8Kxq3hfS92krE1yiCBxNH8/yeH
	dVgxQKK07lvWElWH2pPPmMRwGS2Ed+NfLovK0LLnV
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr1144444a91.63.1796372517252;
        Fri, 04 Dec 2026 00:21:57 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13393cc5sm1012504b3a.42.2026.12.04.00.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:21:56 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cel@kernel.org,
	liubaolin@kylinos.cn,
	dennylin0707@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2] fs/ntfs3: accept unchanged read-only fileattr flags
Date: Fri,  4 Dec 2026 08:21:33 +0000
Message-ID: <20261204082133.58562-1-dennylin0707@gmail.com>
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

ntfs_fileattr_get() reports FS_CASEFOLD_FL on nocase mounts and
FS_COMPR_FL or FS_ENCRYPT_FL on compressed or encrypted files, but
ntfs_fileattr_set() only accepts FS_IMMUTABLE_FL, FS_APPEND_FL and
FS_NODUMP_FL.

chattr reads the flags, changes one bit and writes them all back, so
chattr +d, -d, +i, -i, +a and -a all fail with EOPNOTSUPP on a nocase
mount and on compressed or encrypted files. FS_IOC_FSSETXATTR fails
there even when nothing changes, because vfs_fileattr_set() adds the
reported flags back before calling ntfs_fileattr_set().

Fix this by also accepting these flags when ntfs_fileattr_get() would
report them, as hfsplus does for FS_CASEFOLD_FL. They are not changed,
and setting one that is not already reported still fails with
EOPNOTSUPP.

Fixes: 33f29fc7c67e ("fs/ntfs3: add fileattr support")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
v2: Describe the full impact, and build an allowed mask the way hfsplus
    does instead of calling ntfs_fileattr_get() from ntfs_fileattr_set().
v1: https://lore.kernel.org/all/20261029220203.80532-1-dennylin0707@gmail.com/

 fs/ntfs3/file.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index a02244e3b532..54d02684f420 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -134,8 +134,10 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		      struct file_kattr *fa)
 {
 	struct inode *inode = d_inode(dentry);
+	struct ntfs_sb_info *sbi = inode->i_sb->s_fs_info;
 	struct ntfs_inode *ni = ntfs_i(inode);
 	u32 flags = fa->flags;
+	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL;
 	unsigned int new_fl = 0;
 
 	/* Avoid any operation if inode is bad. */
@@ -145,7 +147,16 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (fileattr_has_fsx(fa))
 		return -EOPNOTSUPP;
 
-	if (flags & ~(FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL))
+	if (sbi->options->nocase)
+		allowed |= FS_CASEFOLD_FL;
+
+	if (is_compressed(ni))
+		allowed |= FS_COMPR_FL;
+
+	if (is_encrypted(ni))
+		allowed |= FS_ENCRYPT_FL;
+
+	if (flags & ~allowed)
 		return -EOPNOTSUPP;
 
 	if (flags & FS_IMMUTABLE_FL)
-- 
2.43.0


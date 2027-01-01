Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795793;
	b=Zya6N8SKrm/EyPm6kK5ZQSZ9lDwYTy+TWZ4zeh9IHm8SPghqCDhftluRgozFg4jjRD+u
	 pmXCDbW7o00AId/ECsW5coEZoaDxrqSZpLkH8NQBwzVRgTZ/x0LpGfna9MJ3tpMVOdP7K
	 h8PVHI2weEgdDWBpwtYb7FYAlN834i51G5PUjo8m6AYcuS28HKdrX71o9xO41JAjyaVs8
	 kLPMMwrgT9ZKHRPw2iX06KrRQFHrpTswFX2m21EnApeEWqrDIwrrXxEBW1U+kTTkYh8JQ
	 /d5TssbaVhR2fLGnZpwSlZYQhIvEKI8PJUbon+oFrHYZsy3dO2z1RRti0425VOWpTcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=42YCv0Qf3i4HX8vL1s1aFUXvGVSIDsRGviGbVoI+y80=;
	b=437RTUU2NTPVpnMrhci6aNQ7a3SRB8NbpgdE2zxvOsyYIECnoaXhcF1CmaB59WYp1UrN
	 Ciep2NPXcNNUA10we53+akLpkKt2zy9qoLNXYvgpRbVhvwA8/rJdwJxKpmgePmeuoFBNs
	 hO6hpfzrcOLoOIkW5/o2jH1yWhi52hQtYca5Fs9HTdu5xzXzeGP78wEem+8vc2VHTdhZv
	 1eOobWi/k56FEn/hiG7MC9/Wc/ZWl42UN03pgBkbWd4jLbkHA075QZmP6DPuVKDmQKwXp
	 0uldA5y4OKrZcOLXC47RrqqaB3CDCjAqZXZZV1sYBUjCBgwTZqaikYoVIKJL52eKa3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJPrLuSi;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05D6606A696
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 09:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05D6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJPrLuSi
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7a7d28898so58156675ad.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 01:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798795792; x=1799400592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42YCv0Qf3i4HX8vL1s1aFUXvGVSIDsRGviGbVoI+y80=;
        b=YJPrLuSisioT+C/yDdXuemm6p2X1BlDCMeLxDdPDVboirnzzFBoNxbNlJk8nkJ7aGr
         x2QlFXSUDIOhD7OOkqBiNcWkdEf5Q0GLk6Hj7zcHmJSyqSs4B7Un0YEKxMy2wFFudW4i
         uo7CoSAnsK95++JqI5SFLOqSN4mbw1Is1nmJs+3Fs+hgFk1bByzqyeo5BSoUyMSons/5
         aZxAFS+tbQ8jKPPZHd+8Kak8Boc65aEvWaMrDXg0Jeh/PiAu7y3qewWLPSmWdlEk3Z6M
         ZcDFBheR+ELJMi5LrH1/8Wl1yVh5d70QRJRDpOCpRC7jNIxlsWSIO9KZC8XRacmTgB8L
         af2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798795792; x=1799400592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=42YCv0Qf3i4HX8vL1s1aFUXvGVSIDsRGviGbVoI+y80=;
        b=K3+0wF4ddfqgzYd6roJ2rbWCHpdhCP8+abm6+/Z5TKgOgJmvrYJWXTXzfhbM0VJbKc
         bvedVcsiSwXBmsLJu8J0L67DIqlpQpkrp0huopC0aDjCxQT5sA+J3PKfYiWLh7mGb3wx
         dGe8Tox/bmPLFQgUv+neVsbu4wQgt4ZxBu68f1BwkPf40fKlxkB818HIjeLxTZZk2iIU
         hEcRtFWKjwcs8W/8RtrwEJnQNztHvpjF+4AxZGNadqBmmcHIedbpb8248BVTpDbNVStZ
         3/xuKaHHOoQDDsdHcWn7O0ktEmYfaoNpe1l4KljThq6hVNKyytxwb3hYpL5sFM859L7+
         ekeA==
X-Gm-Message-State: AB4q+uGZfH2KJe6CqZx2cU9kpqQ4y6eELtTW27gPBw6+n+M6Bgu8naxz
	gDCmxf83AYB/gH+aW/r7gLsu4N3tty2HEQDMGJHsRZSPmw0d3gJWGcmW
X-Gm-Gg: AZFdTZeI6dJRm05yOlfinjOqOziKOeWP0exgxbQNL3pZ7qjNyPeswHdw776MuEQ974b
	N9zuVbKNNyRgsmZs1w5cH9DQMFbXDx03PpheicxBRpQRGAwijiQbo6Kqf8BdCH81Q/drWSIEJH7
	MWGEf59+oKiftD+4fllEUco7vrABl3j8WzmdxeNBBziyptde9A309yZUG4m8ZyDFC9b+bNK526A
	FEs1YSzngEQXB6X6UCjW/ciqDJc+uDLj+P5dvuT40uRVee/xzvKk9I/Gws1NQJjCZKaAHzFy+vP
	+BilDA7/QN8AgkZ6gRd/akwp4uGsisTOKTNO8xsZjRKK7b/89aLnwBv9id595cMltSp7COej5Sf
	x2u6s4mvKA5HW6MUQN0ylrebS1zAbcSgR0Uynp55PAVQb8WQlCFQyXqvQLkJArZRLQQND4vbcJq
	Ntmeffhlvp9DLB5kjBYSpUDbYehyCyw0DjAYTpf84CrVExI613crqFACEUq2WBL6xi8wqgBs574
	m/qbD40O47UNe+FsMK+exDc+HJPpIfcMu1PjaYE1Mxevg47oRRngxH/HmLY71uoAKum/uJfaBTg
	MMZEXMKqXJHA623yk/z3u8iGbbfdV0z8ss7QVnjdfkeg6PJC15ORDxV19EeyhykW+yZS7MK0FJk
	xXbepps4Nv34KpQHopK3j
X-Received: by 2002:a17:902:e944:b0:2f0:3b8b:9145 with SMTP id d9443c01a7336-2f7721618e0mr263702945ad.55.1798795792188;
        Fri, 01 Jan 2027 01:29:52 -0800 (PST)
Received: from localhost (60-248-16-127.hinet-ip.hinet.net. [60.248.16.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm232793025ad.34.2027.01.01.01.29.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 01:29:51 -0800 (PST)
From: Chiachih Wu <wuchiachih@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] hfsplus: do not lose the target if rename fails with -ENOSPC
Date: Fri,  1 Jan 2027 17:29:40 +0800
Message-Id: <20270101092940.89283-3-wuchiachih@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20270101092940.89283-1-wuchiachih@gmail.com>
References: <20270101092940.89283-1-wuchiachih@gmail.com>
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

hfsplus_rename() removes an existing target first and moves the source
after that. If the volume is full, hfsplus_rename_cat() can fail with
-ENOSPC, because the catalog tree can not be extended. rename() returns
an error then, but the target is already gone.

Reserve the catalog nodes for both steps before the target is removed,
and hold vh_mutex across the whole operation, so that no other catalog
change can use them up in between. For this, split hfsplus_unlink() and
hfsplus_rmdir() into a locked part and a wrapper.

Replacing a target now needs 8 * depth + 6 free catalog nodes instead of
4 * depth - 1. So on a nearly full volume rename() can return -ENOSPC
where it worked before, and the catalog file can be extended earlier.

If hfsplus_rename_cat() fails for another reason, for example because of
a corrupted catalog, the target is still lost.

The bug was found by fuzzing with Papora. Claude Opus 5.6, an AI
assistant, was used to analyze it and to write this fix and changelog.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Chiachih Wu <wuchiachih@gmail.com>
---
 fs/hfsplus/dir.c | 72 +++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 59 insertions(+), 13 deletions(-)

diff --git a/fs/hfsplus/dir.c b/fs/hfsplus/dir.c
index 4244493e0..3ca845fcb 100644
--- a/fs/hfsplus/dir.c
+++ b/fs/hfsplus/dir.c
@@ -405,7 +405,8 @@ static int hfsplus_link(struct dentry *src_dentry, struct inode *dst_dir,
 	return res;
 }
 
-static int hfsplus_unlink(struct inode *dir, struct dentry *dentry)
+/* Caller must hold vh_mutex */
+static int hfsplus_unlink_locked(struct inode *dir, struct dentry *dentry)
 {
 	struct hfsplus_sb_info *sbi = HFSPLUS_SB(dir->i_sb);
 	struct inode *inode = d_inode(dentry);
@@ -420,7 +421,6 @@ static int hfsplus_unlink(struct inode *dir, struct dentry *dentry)
 	hfs_dbg("dir->i_ino %llu, inode->i_ino %llu\n",
 		dir->i_ino, inode->i_ino);
 
-	mutex_lock(&sbi->vh_mutex);
 	cnid = (u32)(unsigned long)dentry->d_fsdata;
 	if (inode->i_ino == cnid &&
 	    atomic_read(&HFSPLUS_I(inode)->opencnt)) {
@@ -470,30 +470,47 @@ static int hfsplus_unlink(struct inode *dir, struct dentry *dentry)
 		}
 	}
 
-	mutex_unlock(&sbi->vh_mutex);
 	return res;
 }
 
-static int hfsplus_rmdir(struct inode *dir, struct dentry *dentry)
+static int hfsplus_unlink(struct inode *dir, struct dentry *dentry)
 {
 	struct hfsplus_sb_info *sbi = HFSPLUS_SB(dir->i_sb);
+	int res;
+
+	mutex_lock(&sbi->vh_mutex);
+	res = hfsplus_unlink_locked(dir, dentry);
+	mutex_unlock(&sbi->vh_mutex);
+	return res;
+}
+
+/* Caller must hold vh_mutex */
+static int hfsplus_rmdir_locked(struct inode *dir, struct dentry *dentry)
+{
 	struct inode *inode = d_inode(dentry);
 	int res;
 
 	if (inode->i_size != 2)
 		return -ENOTEMPTY;
 
-	mutex_lock(&sbi->vh_mutex);
 	res = hfsplus_delete_cat(inode->i_ino, dir, &dentry->d_name);
 	if (res)
-		goto out;
+		return res;
 	clear_nlink(inode);
 	inode_set_ctime_current(inode);
 	hfsplus_delete_inode(inode);
 	mark_inode_dirty(inode);
 
-	res = hfsplus_cat_write_inode(dir);
-out:
+	return hfsplus_cat_write_inode(dir);
+}
+
+static int hfsplus_rmdir(struct inode *dir, struct dentry *dentry)
+{
+	struct hfsplus_sb_info *sbi = HFSPLUS_SB(dir->i_sb);
+	int res;
+
+	mutex_lock(&sbi->vh_mutex);
+	res = hfsplus_rmdir_locked(dir, dentry);
 	mutex_unlock(&sbi->vh_mutex);
 	return res;
 }
@@ -611,24 +628,51 @@ static struct dentry *hfsplus_mkdir(const struct mnt_idmap *idmap, struct inode
 	return ERR_PTR(hfsplus_mknod(&nop_mnt_idmap, dir, dentry, mode, 0));
 }
 
+/*
+ * Make sure that replacing an existing target cannot run out of catalog nodes
+ * once the target is gone. Moving an open target to the hidden directory and
+ * moving the source each need what hfsplus_rename_cat() reserves, and the first
+ * move can make the tree up to two levels deeper. Caller must hold vh_mutex, so
+ * that nobody else uses up the nodes.
+ */
+static int hfsplus_reserve_replace(struct super_block *sb)
+{
+	struct hfs_find_data fd;
+	int depth, res;
+
+	res = hfs_find_init(HFSPLUS_SB(sb)->cat_tree, &fd);
+	if (res)
+		return res;
+	depth = fd.tree->depth;
+	res = hfs_bmap_reserve(fd.tree, (4 * depth - 1) + (4 * (depth + 2) - 1));
+	hfs_find_exit(&fd);
+	return res;
+}
+
 static int hfsplus_rename(const struct mnt_idmap *idmap,
 			  struct inode *old_dir, struct dentry *old_dentry,
 			  struct inode *new_dir, struct dentry *new_dentry,
 			  unsigned int flags)
 {
+	struct hfsplus_sb_info *sbi = HFSPLUS_SB(old_dir->i_sb);
 	int res;
 
 	if (flags & ~RENAME_NOREPLACE)
 		return -EINVAL;
 
+	mutex_lock(&sbi->vh_mutex);
+
 	/* Unlink destination if it already exists */
 	if (d_really_is_positive(new_dentry)) {
+		res = hfsplus_reserve_replace(old_dir->i_sb);
+		if (res)
+			goto out;
 		if (d_is_dir(new_dentry))
-			res = hfsplus_rmdir(new_dir, new_dentry);
+			res = hfsplus_rmdir_locked(new_dir, new_dentry);
 		else
-			res = hfsplus_unlink(new_dir, new_dentry);
+			res = hfsplus_unlink_locked(new_dir, new_dentry);
 		if (res)
-			return res;
+			goto out;
 	}
 
 	res = hfsplus_rename_cat((u32)(unsigned long)old_dentry->d_fsdata,
@@ -644,14 +688,16 @@ static int hfsplus_rename(const struct mnt_idmap *idmap,
 
 		res = hfsplus_cat_write_inode(old_dir);
 		if (res)
-			return res;
+			goto out;
 
 		res = hfsplus_cat_write_inode(new_dir);
 		if (res)
-			return res;
+			goto out;
 
 		res = hfsplus_cat_write_inode(inode);
 	}
+out:
+	mutex_unlock(&sbi->vh_mutex);
 	return res;
 }
 
-- 
2.43.0


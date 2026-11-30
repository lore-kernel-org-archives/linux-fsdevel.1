Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029055;
	b=ixNIgWSGfIOYGA/wpD0My2Xqy0IF7zAfzjqL8B/JuF4RulY/vldDlotg5/lRKxi0rppC
	 hbGVN7082rHcmDuAC/S7I8gVXVtz+DLJsvLansLZ7fQVcNo1Sm83lEpKjzbKDOnHJfQ9k
	 3ntmKpMUL7eNghERzEVqw11gJXfOwAcrptS3d9jOniei+c6242dLlOz2UN74Uol42BF2h
	 6jUhcfkjro1n/lj1cwQ/gbO6zK69YIApjywiJjRBR53QSN/vkDcBy3pZe52Gz0HCxWIFV
	 3wgOY11yix9j0900ReZhp8XtZaBXbs9wM5QWXFqlTbUo1PIMvoH5huvqcy9UCIBizQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029055;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ocPoE3fdpRjySZcC5SfNF990ro0uIYV3h1QPMa63nBM=;
	b=cskGIvjSazKZgYi+cZDSGwV1sjpKbfovIjMAGLhOTrd8733za5zKPqq2ZGluuaEobB6P
	 Hv/Ef2jqhXbVMFUNTMQjQDNodId3RIRLRLs/DD2WYKUZxbaJyxbfNNXkJqThzdVJcT4yH
	 WQuzGUIfsIyUcCSzZQMz2JNvZGYgGsT3iR+5rjB6E3fL/6EjaUj/7th9eZouRFWNEn+C8
	 TzjUR4Q1Iqk5ccokcEQ3wYKT+DMaJRux5XItnuDU92OVbjpCL8qVhVwLXvY83iseJKypy
	 DBQFCwmBhP8xLHGBud8LC4zj+QKVHWaU7LAqHA2AYdSB/rwrZQqW8EjnMRCwDFyJpkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IImx8q0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20014606A31C;
	Mon, 30 Nov 2026 08:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IImx8q0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535211F000C1;
	Mon, 30 Nov 2026 08:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029054;
	bh=ocPoE3fdpRjySZcC5SfNF990ro0uIYV3h1QPMa63nBM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IImx8q0MxC+YvHrWRhOXB80VFMYVbo8lPcdrejdTKkqs+wrXpzqs152GotmIXBtl7
	 muvm6kJKkmMeE2b7YEb2Cjtjb7FnU/QuK71JaarRZG+nCHfZcvLCAmlVdxrlXmiWdF
	 Jvul0pvx3djT+xFHKCvYfXEsh3y+BOTaOGnX83qQ2+na27HDWypcg7sF32+/B1amYj
	 yjB+C9Q1YUj2K8PBPg8gmcw4bEiejXdPoG66i2ZqPVqa159MKezlr0qSqfbobjxmBu
	 twfZykulGGmgv+3aNFDCXVNy/E5yf+G9jpdx0IyFxZc5WIciFWClZC2Bg479QlBu7R
	 0vwu4u/RQ7MzQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 30 Nov 2026 09:57:07 +0100
Subject: [PATCH v2 2/6] fat: add msdos_format_new_name()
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
Message-Id: <20261130-work-fat-tmpfile-v2-2-99af97d95683@kernel.org>
References: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
In-Reply-To: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=2926; i=brauner@kernel.org;
 h=from:subject:message-id; bh=qLTNm4wBllhS2i4gMPcGbfH+lRpmRiS48rlxqvcAJIc=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzWhUufbxIjuOVZ6J9bGFMZ8McSZeSM5FXo7by+XNbR
 8ncfMjaUcrCIMbFICumyOLQbhIut5ynYrNRpgbMHFYmkCEMXJwCMJH3SQx/uP7+1P1cGLKm4dvv
 1nefnj5m3/dvn66li5mIVIXP8qjj+xn+J88xfNiR//o9R6HJme37Ag8IOH81mrGCfadq1/L5p2a
 6cwEA
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

msdos_create() and msdos_mkdir() both format the new name, figure out
whether it's hidden and refuse it if it clashes with an existing entry
because of foo vs. .foo. Move that into msdos_format_new_name(). The
msdos O_TMPFILE support in the following patches uses it as well.

No functional changes.

Suggested-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fat/namei_msdos.c | 40 ++++++++++++++++++++++------------------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/fs/fat/namei_msdos.c b/fs/fat/namei_msdos.c
index 5a43d042eb01f..36e6a14f1b134 100644
--- a/fs/fat/namei_msdos.c
+++ b/fs/fat/namei_msdos.c
@@ -262,6 +262,26 @@ static int msdos_add_entry(struct inode *dir, const unsigned char *name,
 	return 0;
 }
 
+/***** Formats the name of a new entry. Rejects foo vs. .foo clashes. */
+static int msdos_format_new_name(struct inode *dir, struct dentry *dentry,
+				 unsigned char *msdos_name, int *is_hid)
+{
+	struct fat_slot_info sinfo;
+	int err;
+
+	err = msdos_format_name(dentry->d_name.name, dentry->d_name.len,
+				msdos_name, &MSDOS_SB(dir->i_sb)->options);
+	if (err)
+		return err;
+	*is_hid = (dentry->d_name.name[0] == '.') && (msdos_name[0] != '.');
+	/* Have to do it due to foo vs. .foo conflicts */
+	if (!fat_scan(dir, msdos_name, &sinfo)) {
+		brelse(sinfo.bh);
+		return -EINVAL;
+	}
+	return 0;
+}
+
 /***** Create a file */
 static int msdos_create(const struct mnt_idmap *idmap, struct inode *dir,
 			struct dentry *dentry, umode_t mode)
@@ -275,17 +295,9 @@ static int msdos_create(const struct mnt_idmap *idmap, struct inode *dir,
 
 	mutex_lock(&MSDOS_SB(sb)->s_lock);
 
-	err = msdos_format_name(dentry->d_name.name, dentry->d_name.len,
-				msdos_name, &MSDOS_SB(sb)->options);
+	err = msdos_format_new_name(dir, dentry, msdos_name, &is_hid);
 	if (err)
 		goto out;
-	is_hid = (dentry->d_name.name[0] == '.') && (msdos_name[0] != '.');
-	/* Have to do it due to foo vs. .foo conflicts */
-	if (!fat_scan(dir, msdos_name, &sinfo)) {
-		brelse(sinfo.bh);
-		err = -EINVAL;
-		goto out;
-	}
 
 	ts = current_time(dir);
 	err = msdos_add_entry(dir, msdos_name, 0, is_hid, 0, &ts, &sinfo);
@@ -358,17 +370,9 @@ static struct dentry *msdos_mkdir(const struct mnt_idmap *idmap, struct inode *d
 
 	mutex_lock(&MSDOS_SB(sb)->s_lock);
 
-	err = msdos_format_name(dentry->d_name.name, dentry->d_name.len,
-				msdos_name, &MSDOS_SB(sb)->options);
+	err = msdos_format_new_name(dir, dentry, msdos_name, &is_hid);
 	if (err)
 		goto out;
-	is_hid = (dentry->d_name.name[0] == '.') && (msdos_name[0] != '.');
-	/* foo vs .foo situation */
-	if (!fat_scan(dir, msdos_name, &sinfo)) {
-		brelse(sinfo.bh);
-		err = -EINVAL;
-		goto out;
-	}
 
 	ts = current_time(dir);
 	cluster = fat_alloc_new_dir(dir, &ts);

-- 
2.53.0


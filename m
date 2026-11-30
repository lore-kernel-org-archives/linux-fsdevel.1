Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029061;
	b=o3Rtts117/e5azkhMDhi9epsPKVKcL080Vc8vOQSiw8bbE+OS7Wj4YIielf5OkfSZa41
	 qNmiTX9cZ+M0k0QjhlcoazslwShPZJVQgwW9eITt/f/bIv8sZowuBc08x9VU0ZxjVBsvA
	 lUuOZNw6gwllI6iLtsMOQNseQb2gib/yrZFb2qjg7Sa45a1nZNAG94zv3MEXE2r1bMnbc
	 XYsTTQ6GqiDAg2JrPymdwoBm3RGsoMARGNFMAf3g0v278lno00mhh1GRWycwlZHt6ryAk
	 WW+9x2fX/tNa/99+kCKmhrUFLruap/vB6F8PY52QiBmX5BwV1TCpAJeZuxuPT2LAVjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029061;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rE76QyWh38PQ8JKc9gTeUxanlSUOlTptbBAJWAKFGGk=;
	b=k5t5731vvIu5jdHuMBUY7z6RlW2RCKzF8AHQFicFJb5jckOKW9NN4tYJtQ99NQbIL/Xd
	 f0FdW+zf6z4LmXKH9bkDVVm5hQEMms/NRWN1MqQhawcRJ3doexXYlEvgUw8+ffFjtH+sm
	 EFR7BqXYMEOKONmS++riCx5nRMjy0zXnHo3+9kOyGlUAYJrsI2yCc+JnCpUDIlCGXfsgJ
	 xHdcj0VaF9DDZaMI2fp6ezPAFBbHDaxIJeOM038MxwgzPhp0EC9lMWK8m1EkEz/ARtVtU
	 JgXIaZF+0H98sTVs/bhdaJdgiYXDfaaSBX2STlGe+tamICLNf++QRSaiN4xuCDMBd2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmzjHqBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33674606A6AD;
	Mon, 30 Nov 2026 08:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmzjHqBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52B831F00926;
	Mon, 30 Nov 2026 08:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029060;
	bh=rE76QyWh38PQ8JKc9gTeUxanlSUOlTptbBAJWAKFGGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZmzjHqBwWshLTGA+nIw+IFwyEMG6jtCHjwDht7bSibUcX+NPO+yJm+UjjOcZJdlat
	 tjUWfY3NtDE6JmwdHD45QT+iDZG+CLOfdb7leUQV7ULmNiI2eDVEgjT/8jY7WhOwlI
	 wgiX8cGHd1y2BspFGb44ZfLEiZIDABXlskIoKtdqXOoHn35mjnWPeligci7kzz+6zk
	 plpm5xPt9EWwLV0zygqMX2B5RNRNVNOEB4ntK3VKhWc6MjhW5z6nJoYr7CYt1WGDvz
	 S4oBpkjDI4d2mU1F7rKT1U6eLAanzx4NxhkwqevkaFXUqgajVKJQ7FT2wxtcwZ0Ra3
	 eWXKIleLRL6mA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 30 Nov 2026 09:57:10 +0100
Subject: [PATCH v2 5/6] fat: support O_TMPFILE on msdos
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
Message-Id: <20261130-work-fat-tmpfile-v2-5-99af97d95683@kernel.org>
References: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
In-Reply-To: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Alexander Mikhalitsyn <alex@amutable.com>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=3087; i=brauner@kernel.org;
 h=from:subject:message-id; bh=kDls1CZwEvaG4oLsGl3hdSU/abTffY7XiGUeItOKI0Q=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzWpV8yLeZH/45eW3uj5VOctq5u851PDzcm3GbK0Uqz
 Kdts41QRykLgxgXg6yYIotDu0m43HKeis1GmRowc1iZQIYwcHEKwESYXBgZ7my7UnJDZ6r0462+
 XaW9ZRfWp6zSTtr4ePaz3o7Jf1IW3WL4pyBaxC281c2Sk6n/aA2HYOmKIm1h12kCm69f77RLFc7
 kBAA=
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Do what vfat does. msdos_link() creates the directory entry the same
way msdos_create() does and handles ATTR_HIDDEN like do_msdos_rename().
With the dots mount option a leading dot means the file is hidden and
__fat_write_inode() writes the attributes from i_attrs. So i_attrs has
to agree with the new name.

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fat/namei_msdos.c | 63 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/fs/fat/namei_msdos.c b/fs/fat/namei_msdos.c
index 36e6a14f1b134..14ef5d48d65e0 100644
--- a/fs/fat/namei_msdos.c
+++ b/fs/fat/namei_msdos.c
@@ -443,6 +443,67 @@ static int msdos_unlink(struct inode *dir, struct dentry *dentry)
 	return err;
 }
 
+/***** Give an O_TMPFILE its first name */
+static int msdos_link(struct dentry *old_dentry, struct inode *dir,
+		      struct dentry *dentry)
+{
+	struct inode *inode = d_inode(old_dentry);
+	struct super_block *sb = dir->i_sb;
+	struct fat_slot_info sinfo;
+	unsigned char msdos_name[MSDOS_NAME];
+	struct timespec64 ts;
+	int err, err2, is_hid, old_attrs;
+
+	/* FAT has no hard links. */
+	if (inode->i_nlink)
+		return -EPERM;
+
+	mutex_lock(&MSDOS_SB(sb)->s_lock);
+
+	err = msdos_format_new_name(dir, dentry, msdos_name, &is_hid);
+	if (err)
+		goto out;
+
+	ts = current_time(dir);
+	err = msdos_add_entry(dir, msdos_name, 0, is_hid, 0, &ts, &sinfo);
+	if (err)
+		goto out;
+	inode_inc_iversion(dir);
+
+	old_attrs = MSDOS_I(inode)->i_attrs;
+	fat_attach(inode, sinfo.i_pos);
+	if (is_hid)
+		MSDOS_I(inode)->i_attrs |= ATTR_HIDDEN;
+	else
+		MSDOS_I(inode)->i_attrs &= ~ATTR_HIDDEN;
+	mark_inode_dirty(inode);
+	if (IS_DIRSYNC(dir)) {
+		/* FIXME: this sync should be done within msdos_add_entry() */
+		err = sync_inode_metadata(inode, 1);
+		if (err)
+			goto out_detach;
+	}
+	brelse(sinfo.bh);
+
+	inc_nlink(inode);
+	ihold(inode);
+	d_instantiate(dentry, inode);
+	mutex_unlock(&MSDOS_SB(sb)->s_lock);
+	fat_flush_inodes(sb, dir, inode);
+	return 0;
+
+out_detach:
+	fat_detach(inode);
+	MSDOS_I(inode)->i_attrs = old_attrs;
+	err2 = fat_remove_entries(dir, &sinfo);	/* and releases bh */
+	if (err2)
+		fat_msg(sb, KERN_WARNING,
+			"failed to roll back new entry (%d)", err2);
+out:
+	mutex_unlock(&MSDOS_SB(sb)->s_lock);
+	return err;
+}
+
 static int do_msdos_rename(struct inode *old_dir, unsigned char *old_name,
 			   struct dentry *old_dentry,
 			   struct inode *new_dir, unsigned char *new_name,
@@ -655,10 +716,12 @@ static int msdos_rename(const struct mnt_idmap *idmap,
 static const struct inode_operations msdos_dir_inode_operations = {
 	.create		= msdos_create,
 	.lookup		= msdos_lookup,
+	.link		= msdos_link,
 	.unlink		= msdos_unlink,
 	.mkdir		= msdos_mkdir,
 	.rmdir		= msdos_rmdir,
 	.rename		= msdos_rename,
+	.tmpfile	= fat_tmpfile,
 	.setattr	= fat_setattr,
 	.getattr	= fat_getattr,
 	.fileattr_get	= fat_fileattr_get,

-- 
2.53.0


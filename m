Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029059;
	b=blZV8IOnw2dJVwYxlZJL0+oUU1wU4Xo+lh/DgDSzaHBjmQrQeCkQ6oRrQDrFXM4Y0la3
	 zNqkl9TgMMF9Sgg6Zkm6zqLoPqej2t2LPaKRtU/i1buinfSEm2AY6MYQMoKKYNQn7G8a+
	 AsHh+iHAeDhN0yZQHLLQ/ObihCeYUdeFhbtsYPXTCdEya6VisEqUnIelQwW77LFHnccRH
	 95II1biNWQMD/WwAbuBIxm3EM1pTgLw9DiKPsWFTepGPIpWuB6G4BtbR83jvPsDUFF/YD
	 IY1tUNwDY2Ph1igBeaVMudY7mWSuEd/cAcMuAkJXD7uKoat3RjMCDsJ+VarDz7k/6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029059;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ux+iW9meZ+Y0tzap4GaYdElcaBbfUW6bHbmlyDhF5xU=;
	b=ymebVrUe6bXmsU0ZX6Ob7vjcVlXGnGLjP5u3VolMJhysZjaw8pwbFA/XJDGJsZdu/14N
	 3y/D5Ly1L/h0MOQgd7Lh6flVLkvvnyQu/Yn0r8gC2UWFuJ8RxxvSbL/2AdrT/b02SlxQa
	 a3AElCzVkS67CTjbivJ0v9b3JJxT+d81UYdH+a7KP7hd2SQV27z9V8q3H5M2edq2vj++k
	 d8UjtwIADKSCqvxqAGyWPhZ1u8S8Tld2vXri7m5Jytf/6f+jGzF0/buMGb+x3SYqvEddz
	 zAilEv7MiCcjN2lCf9o6NnryEdodoLV9JABRExhkNJLZs/sYpRDCpkI1PYEB//W6hBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="efrUZ5/C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23FD4606A32A;
	Mon, 30 Nov 2026 08:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efrUZ5/C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646541F00926;
	Mon, 30 Nov 2026 08:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029058;
	bh=Ux+iW9meZ+Y0tzap4GaYdElcaBbfUW6bHbmlyDhF5xU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=efrUZ5/Cu5ESQMX6Pf2Syv8GslqqKrHYTT3ZgPBX5iS9qqxYiKr5TPp3gTv37zf0q
	 qD79MSAn4nRe/bxgWOEsmn8NXakbdHz0FiJOOqWobIuZTHYcTSo1Qw4KvtNYkXJvxH
	 bmryi8RbBpQ2WXQ0eKfbYv1/7Vo9Hw6omucRamAC26JJZ6o02568jaHpaFwitDBb30
	 1k0z8sNrjr7E2gDrg2HzSfMUHPpGBmF+DHZm/frKlM7VuT5wuNZTRv0Hq6YbG9H1Yz
	 iKkVVLJNLC5JQEOZrQV25Xs7+w/MhgDVfmgNRxYS6Y6DDRZrcdcez13NB1n+1OskS4
	 yvE6je3d5rlAA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 30 Nov 2026 09:57:09 +0100
Subject: [PATCH v2 4/6] fat: support O_TMPFILE on vfat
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
Message-Id: <20261130-work-fat-tmpfile-v2-4-99af97d95683@kernel.org>
References: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
In-Reply-To: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Alexander Mikhalitsyn <alex@amutable.com>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=3690; i=brauner@kernel.org;
 h=from:subject:message-id; bh=BWtKa8WcDz65TEjDd7apeBpEs5XoOYry1UUYxyyqFXo=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzWhW7nJxmVX63fV6RuMIl/wX1WXz8VtsM81U/LQk4z
 KiU0inYUcrCIMbFICumyOLQbhIut5ynYrNRpgbMHFYmkCEMXJwCMBG2WQy/2S2X9zhMN1m94rJM
 1ySmFZ+bbwrNnrzZ/unMvzcO8TssWM3I0HgpX2fW/Vou4eyPN9VLu9wT9l53khEXyM2oesYwY2s
 xEwA=
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Currently, vfat doesn't implement ->link() since FAT has no hard links
and link(2) fails with EPERM. But O_TMPFILE is only half a feature
without linkat(). Worse, implementing just ->tmpfile() would break
userspace that works fine right now. systemd's
open_tmpfile_linkable_at() only falls back to a named temporary file if
opening with O_TMPFILE fails. If the open succeeds link_tmpfile_at()
calls linkat() and gives up if that fails. bootctl writes loader.conf,
entries.srel and the boot loader binaries to the ESP like that.

So add a ->link() that only gives an O_TMPFILE its first name.
vfs_link() refuses to link an inode without links unless it is
I_LINKABLE and it checks that under the inode lock. So an inode without
links that makes it into vfat_link() is an O_TMPFILE that may be
linked. Everything else still gets EPERM.

Linking does what vfat_rename() does for a new name: add the directory
entry, attach the inode at its position and let the inode write fill in
the start cluster and the size.

If the system crashes while an O_TMPFILE is open its clusters stay
allocated but no directory entry refers to them. The same thing happens
to an open file that was unlinked. fsck.fat finds them as lost
clusters, with -a it saves them to FSCKnnnn.REC files. ext2, minix and
udf implement O_TMPFILE without orphan handling as well.

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fat/namei_vfat.c | 47 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/fs/fat/namei_vfat.c b/fs/fat/namei_vfat.c
index 791f2d7b85092..f17f5a2aaed99 100644
--- a/fs/fat/namei_vfat.c
+++ b/fs/fat/namei_vfat.c
@@ -938,6 +938,51 @@ static void vfat_update_dir_metadata(struct inode *dir, struct timespec64 *ts)
 		(void)sync_inode_metadata(dir, 1);
 }
 
+static int vfat_link(struct dentry *old_dentry, struct inode *dir,
+		     struct dentry *dentry)
+{
+	struct inode *inode = d_inode(old_dentry);
+	struct super_block *sb = dir->i_sb;
+	struct fat_slot_info sinfo;
+	struct timespec64 ts;
+	int err, err2;
+
+	/* No hard links on FAT, only give an O_TMPFILE its first name. */
+	if (inode->i_nlink)
+		return -EPERM;
+
+	mutex_lock(&MSDOS_SB(sb)->s_lock);
+
+	ts = current_time(dir);
+	err = vfat_add_entry(dir, &dentry->d_name, 0, 0, &ts, &sinfo);
+	if (err)
+		goto out;
+	inode_inc_iversion(dir);
+
+	fat_attach(inode, sinfo.i_pos);
+	/* FIXME: this sync should be done within vfat_add_entry() */
+	err = vfat_sync_ipos(dir, inode);
+	if (err)
+		goto out_detach;
+	brelse(sinfo.bh);
+
+	inc_nlink(inode);
+	ihold(inode);
+	d_instantiate(dentry, inode);
+	mutex_unlock(&MSDOS_SB(sb)->s_lock);
+	return 0;
+
+out_detach:
+	fat_detach(inode);
+	err2 = fat_remove_entries(dir, &sinfo);	/* and releases bh */
+	if (err2)
+		fat_msg(sb, KERN_WARNING,
+			"failed to roll back new entry (%d)", err2);
+out:
+	mutex_unlock(&MSDOS_SB(sb)->s_lock);
+	return err;
+}
+
 static int vfat_rename(struct inode *old_dir, struct dentry *old_dentry,
 		       struct inode *new_dir, struct dentry *new_dentry)
 {
@@ -1190,10 +1235,12 @@ static int vfat_rename2(const struct mnt_idmap *idmap, struct inode *old_dir,
 static const struct inode_operations vfat_dir_inode_operations = {
 	.create		= vfat_create,
 	.lookup		= vfat_lookup,
+	.link		= vfat_link,
 	.unlink		= vfat_unlink,
 	.mkdir		= vfat_mkdir,
 	.rmdir		= vfat_rmdir,
 	.rename		= vfat_rename2,
+	.tmpfile	= fat_tmpfile,
 	.setattr	= fat_setattr,
 	.getattr	= fat_getattr,
 	.fileattr_get	= fat_fileattr_get,

-- 
2.53.0


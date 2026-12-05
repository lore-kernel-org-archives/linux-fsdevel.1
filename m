Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456656;
	b=VV4NPnGf1hgjmz49x7VQ7SDLtCmHOMjOhRhZl5+9Z+n3eNiJorXSS21x8LBVv3AsyVg+
	 pzYU2jUsUGOTw27GQqco6KxLdMxcC3zXEY/6y+LFhtC0raW06sURE68Jebs2lLtWEShlS
	 KktOcdQ8BaveUQRvkQ465MitDXYQ3pa+jmrjoKwAl1uVloc1GLywRjD1CqAGe5CDZA+qw
	 rU5jHCuD7BuC1GnGadfJk1I+Xx+7WO3sNiu7zHM5emE56Ztom9YnoPqib0UMd9eQbK5ZU
	 MbINI8O2S+1YpFDdCluDAiPARpJcaxrvv3JoPtvffGDXvBOIzIadgExO4QngHfBSlPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456656;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=rX+tFYl6iyuXiCIZNSIWmU34FqK4hHXQFdcXyiotWiY=;
	b=LkLB9Em0pFIbZVJ/fD4AxdyeYcVnqIEpJS/QH4RXPvApY+pnnIU54xYohGg3WuCNTRXQ
	 ftRM7ebgQqNMF2+zUzfDuxbup/fStUQNdyqiP8W2n4M7gUllxQ3z7ZOnqb4Fywt92TQla
	 JCRH2uGJ3aOys8GFGg+haWtQqSzyD7BR8M/ah+FXdxxaCwr7jA+oPt27XAcrKN87DFy1Z
	 IDtpTGCOT0Ojne/v+q2n5UKqI083yHDFoeXOwxw5r13SXBV8oN39AsXrgLqbb0tPXGxAO
	 hMQVH8BEMFrERlpUDuwk5TP7vIMsa88XjSeZyk7SHwMEcNmq7Iwukjn1hSqUIiCyhaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=N9WV79bp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=EanDjvy6;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33386606A322;
	Sat,  5 Dec 2026 07:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33386606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=N9WV79bp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=EanDjvy6
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id C344E20BD280;
	Sat,  5 Dec 2026 16:44:14 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1796456654;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rX+tFYl6iyuXiCIZNSIWmU34FqK4hHXQFdcXyiotWiY=;
	b=N9WV79bptPwukmWmGBgkbtBSiEx4Z/vVJUhOgnLDgGMP0IvZYP9GexiB7JTF0m2RIOPUQC
	ERXOyd/P+k1mvyFXauOjmIch6i94yxabUdAEaXMlljjl68TXIVvShYM4SHxLEZXWYK414v
	FcRO9/NxAzeMZ/7HC/t8yw6G4caLb/zyJL/T4yJWYS3HBiajqX40T1TKhlxrdniVaC1yg7
	vEkPSf7ivKrb5pfYZC3EgayuL+TA4XfD8DNgB4nIHrcpQbGCGjSqKDpHIU8+3HASjphuJg
	f1Fc8TcpTwRQsB3KEs7fvh9i72S6lCWp63hRV2nCTYbTpi1kfAG24yAJTUCfXw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1796456654;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rX+tFYl6iyuXiCIZNSIWmU34FqK4hHXQFdcXyiotWiY=;
	b=EanDjvy6/VHVFFgNs2SV65akmCFhv13nA3RG7HvOGxSwwOaG5GS8NpQXxe4ns5rQvbd3oF
	Gfec7HCK4LBD2gAA==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 59968E00155;
	Sat, 05 Dec 2026 16:44:14 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id 4CB4A2200167; Sat, 05 Dec 2026 16:44:14 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Alexander Mikhalitsyn <alex@amutable.com>
Subject: Re: [PATCH v2 5/6] fat: support O_TMPFILE on msdos
In-Reply-To: <20261130-work-fat-tmpfile-v2-5-99af97d95683@kernel.org>
References: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
	<20261130-work-fat-tmpfile-v2-5-99af97d95683@kernel.org>
Date: Sat, 05 Dec 2026 16:44:14 +0900
Message-ID: <87wlpo18a9.fsf@mail.parknet.co.jp>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Christian Brauner <brauner@kernel.org> writes:

> Do what vfat does. msdos_link() creates the directory entry the same
> way msdos_create() does and handles ATTR_HIDDEN like do_msdos_rename().
> With the dots mount option a leading dot means the file is hidden and
> __fat_write_inode() writes the attributes from i_attrs. So i_attrs has
> to agree with the new name.
>
> Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Acked-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

Thanks.

> ---
>  fs/fat/namei_msdos.c | 63 ++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 63 insertions(+)
>
> diff --git a/fs/fat/namei_msdos.c b/fs/fat/namei_msdos.c
> index 36e6a14f1b134..14ef5d48d65e0 100644
> --- a/fs/fat/namei_msdos.c
> +++ b/fs/fat/namei_msdos.c
> @@ -443,6 +443,67 @@ static int msdos_unlink(struct inode *dir, struct dentry *dentry)
>  	return err;
>  }
>  
> +/***** Give an O_TMPFILE its first name */
> +static int msdos_link(struct dentry *old_dentry, struct inode *dir,
> +		      struct dentry *dentry)
> +{
> +	struct inode *inode = d_inode(old_dentry);
> +	struct super_block *sb = dir->i_sb;
> +	struct fat_slot_info sinfo;
> +	unsigned char msdos_name[MSDOS_NAME];
> +	struct timespec64 ts;
> +	int err, err2, is_hid, old_attrs;
> +
> +	/* FAT has no hard links. */
> +	if (inode->i_nlink)
> +		return -EPERM;
> +
> +	mutex_lock(&MSDOS_SB(sb)->s_lock);
> +
> +	err = msdos_format_new_name(dir, dentry, msdos_name, &is_hid);
> +	if (err)
> +		goto out;
> +
> +	ts = current_time(dir);
> +	err = msdos_add_entry(dir, msdos_name, 0, is_hid, 0, &ts, &sinfo);
> +	if (err)
> +		goto out;
> +	inode_inc_iversion(dir);
> +
> +	old_attrs = MSDOS_I(inode)->i_attrs;
> +	fat_attach(inode, sinfo.i_pos);
> +	if (is_hid)
> +		MSDOS_I(inode)->i_attrs |= ATTR_HIDDEN;
> +	else
> +		MSDOS_I(inode)->i_attrs &= ~ATTR_HIDDEN;
> +	mark_inode_dirty(inode);
> +	if (IS_DIRSYNC(dir)) {
> +		/* FIXME: this sync should be done within msdos_add_entry() */
> +		err = sync_inode_metadata(inode, 1);
> +		if (err)
> +			goto out_detach;
> +	}
> +	brelse(sinfo.bh);
> +
> +	inc_nlink(inode);
> +	ihold(inode);
> +	d_instantiate(dentry, inode);
> +	mutex_unlock(&MSDOS_SB(sb)->s_lock);
> +	fat_flush_inodes(sb, dir, inode);
> +	return 0;
> +
> +out_detach:
> +	fat_detach(inode);
> +	MSDOS_I(inode)->i_attrs = old_attrs;
> +	err2 = fat_remove_entries(dir, &sinfo);	/* and releases bh */
> +	if (err2)
> +		fat_msg(sb, KERN_WARNING,
> +			"failed to roll back new entry (%d)", err2);
> +out:
> +	mutex_unlock(&MSDOS_SB(sb)->s_lock);
> +	return err;
> +}
> +
>  static int do_msdos_rename(struct inode *old_dir, unsigned char *old_name,
>  			   struct dentry *old_dentry,
>  			   struct inode *new_dir, unsigned char *new_name,
> @@ -655,10 +716,12 @@ static int msdos_rename(const struct mnt_idmap *idmap,
>  static const struct inode_operations msdos_dir_inode_operations = {
>  	.create		= msdos_create,
>  	.lookup		= msdos_lookup,
> +	.link		= msdos_link,
>  	.unlink		= msdos_unlink,
>  	.mkdir		= msdos_mkdir,
>  	.rmdir		= msdos_rmdir,
>  	.rename		= msdos_rename,
> +	.tmpfile	= fat_tmpfile,
>  	.setattr	= fat_setattr,
>  	.getattr	= fat_getattr,
>  	.fileattr_get	= fat_fileattr_get,

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

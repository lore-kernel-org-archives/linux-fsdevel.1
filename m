Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456629;
	b=WliUd2A+qWt4IWnq/hNTkpuFg5VHWSzEE7IQuvp3jZ3AnPJgQEQ6xBfL8GzhxosRFfj5
	 MfxlZOvgPO4pLv4mb36cq0ne9GXQXxJDHgSxO/9PlTO80M79nQGkiw201Q/TkKRrlOSoK
	 fClw5gXISgzwLHIe9NIrcEzeeKAEnw0zmwA91Bn7zw9sZDrG/cjTW+vI9rLt7UqQd31zJ
	 VDIX51uR0vfnxFQbf8bwNhKXkdg7dXXJ2MfDvDMRfS4o5WcV3tOUX4V2TQnq272pfzzUV
	 4+HDACt1wuebnK+N2jwKHkGouFsRD1kvfb4cf/5WYGmRBK/6nR5jReIuWQvKuijUO/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456629;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=mb0gya1RN5ccFuVY95vSACC0e+bwBL6WHyQj8WU/zXs=;
	b=4JpIgF9GkrjRye7kIi6UqUWG9l6mBR93iitwsM5tpVbFTNBsWwK8tGWRfRtGuBGaOHLq
	 9LCmUpgtzQmOeSRr9UkajmHmsbGFhxlpif3rS5JkS58a5dt7rSsxHjDH9x+rDxoxxb0zY
	 c+HeNyfhDyd9Oy4cRzBO5WdgqWHwpbhU7iILa3ZIJfNRUwZw64hk4BbASn2uYEhg60gno
	 IxdM+oTHKaIr7OGHplmPlVMUDByflNs1dr6EozTjGfGQQIR1sv9eFt56Be6qN+pZV6190
	 ChVlPJx6MECYHxN6UazqpvDJLARrp4cneJoayENQpFH/D/lx1Z8GMYQToX/Ke/TuHrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=IVJkUwk8;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=msqV+mNU;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DC1606A322;
	Sat,  5 Dec 2026 07:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DC1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=IVJkUwk8;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=msqV+mNU
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id 9121C20BD280;
	Sat,  5 Dec 2026 16:43:47 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1796456627;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mb0gya1RN5ccFuVY95vSACC0e+bwBL6WHyQj8WU/zXs=;
	b=IVJkUwk8UTYwZPeZaR5NcQq2V3EArgZ1jL7kseJEQp47xszLdS4Kf+ZR47wePK3OehLmCE
	UILNwrQaX74sYx15+/fsLHvmof1SQfTOzDEVQvJDQK+LoenuSzEEYjocnEVchl2PosRJFW
	8xVvJJ4KM7muoJjN0wZ/JNvEi9uNP9zMVab+p1A0CTZ9cSyqoaXbvvGgrVhlUTx4Irlpf8
	nBQDYpnltlPYNZ0K10ia2Zam3oFJHjSaXfEQwHmkxZN6TTlIBBGk/FDtERz5qrVcHkLjRc
	R5qTUmx2oo69wEdKlm6Np9aWxmiKl4uiLnp1EG4mUR6Pd5ksgiJVZIcKN3+t2A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1796456627;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mb0gya1RN5ccFuVY95vSACC0e+bwBL6WHyQj8WU/zXs=;
	b=msqV+mNUJSZgGoWXT0wU0z4woLamx1JBeKGdg1vdIda6H4jxty6Wuavm1b+EKF8r7OSRxR
	716+BUwGbqA0aqDA==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 1947DE00832;
	Sat, 05 Dec 2026 16:43:47 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id 069CE2200167; Sat, 05 Dec 2026 16:43:47 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Alexander Mikhalitsyn <alex@amutable.com>
Subject: Re: [PATCH v2 3/6] fat: add fat_tmpfile()
In-Reply-To: <20261130-work-fat-tmpfile-v2-3-99af97d95683@kernel.org>
References: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
	<20261130-work-fat-tmpfile-v2-3-99af97d95683@kernel.org>
Date: Sat, 05 Dec 2026 16:43:47 +0900
Message-ID: <875wx82mvg.fsf@mail.parknet.co.jp>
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

> FAT already knows how to deal with a file that is open but has no
> directory entry. When an open file is unlinked fat_detach() resets
> i_pos to 0. From then on __fat_write_inode() has nothing to write, the
> data still goes to the file's cluster chain, and fat_evict_inode()
> frees the chain when the last reference is put.
>
> An O_TMPFILE is a file that starts out in that state. So build the
> inode like fat_build_inode() does, from a directory entry that only
> exists in memory, but don't attach it. fat_build_inode() itself can't
> be used for this. It would attach the inode at i_pos 0 and the next
> O_TMPFILE would find it through fat_iget().
>
> The mode is ignored, just like in vfat_create() and msdos_create(). On
> FAT it's derived from the mount options.
>
> Nothing uses fat_tmpfile() yet. vfat and msdos need a ->link() method
> first and wire it up in the following patches.
>
> Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Acked-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

Thanks.

> ---
>  fs/fat/fat.h   |  2 ++
>  fs/fat/inode.c | 23 +++++++++++++++++++++++
>  2 files changed, 25 insertions(+)
>
> diff --git a/fs/fat/fat.h b/fs/fat/fat.h
> index a8a3ca4f465bf..cc706d89d1b96 100644
> --- a/fs/fat/fat.h
> +++ b/fs/fat/fat.h
> @@ -423,6 +423,8 @@ extern void fat_detach(struct inode *inode);
>  extern struct inode *fat_iget(struct super_block *sb, loff_t i_pos);
>  extern struct inode *fat_build_inode(struct super_block *sb,
>  			struct msdos_dir_entry *de, loff_t i_pos);
> +int fat_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
> +		struct file *file, umode_t mode);
>  extern int fat_fill_super(struct super_block *sb, struct fs_context *fc,
>  			  void (*setup)(struct super_block *));
>  extern int fat_fill_inode(struct inode *inode, struct msdos_dir_entry *de);
> diff --git a/fs/fat/inode.c b/fs/fat/inode.c
> index 25b9d8e3bb7de..b5ad61b004613 100644
> --- a/fs/fat/inode.c
> +++ b/fs/fat/inode.c
> @@ -635,6 +635,29 @@ struct inode *fat_build_inode(struct super_block *sb,
>  
>  EXPORT_SYMBOL_GPL(fat_build_inode);
>  
> +/* Like an open file that got unlinked: no directory entry, i_pos is 0. */
> +int fat_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
> +		struct file *file, umode_t mode)
> +{
> +	struct super_block *sb = dir->i_sb;
> +	struct msdos_dir_entry de = { .attr = ATTR_ARCH };
> +	struct timespec64 ts = current_time(dir);
> +	struct inode *inode;
> +
> +	fat_time_unix2fat(MSDOS_SB(sb), &ts, &de.time, &de.date, &de.ctime_cs);
> +	de.ctime = de.time;
> +	de.cdate = de.date;
> +	de.adate = de.date;
> +
> +	inode = fat_new_inode(sb, &de);
> +	if (IS_ERR(inode))
> +		return PTR_ERR(inode);
> +	insert_inode_hash(inode);
> +	d_tmpfile(file, inode);
> +	return finish_open_simple(file, 0);
> +}
> +EXPORT_SYMBOL_GPL(fat_tmpfile);
> +
>  static int __fat_write_inode(struct inode *inode);
>  
>  static int fat_sync_inode_metadata(struct inode *inode,

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

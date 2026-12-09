Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795222;
	b=WfoDyor9KM5swMq2+xcok1MzZ3qb2uqNM7NiNbxglxdOwh3P9BF10+SPWHIaHzrX8mGa
	 rfaDK+APXOJEB0sv3ri8UoVZb8wTNV9Ge2zCHNzuvjFNCpKUeO0IMo6YRdd/qO0mvqLOT
	 ZBgkJN8rsyHrrLyAvfOSnzXjttkUW8Tr5KrkUHeqbzS1tHPBlxepo7KuJA23yhcqNMXas
	 lvOdY9fkKphrfS9MUCix9UIM6UoMJh/Htl0PZv4NEzqQIRbcxd/U6E2VG4Uyp25lWb8dG
	 8uZcHv65AD1isAErSciOYFiNppmfFyZNcr6ezmN1S3kH5DP+WrSvWxVzrEAz/o4X3iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795222;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=edttf+oXWT5s6rdWVrUTr+ISPvUyYLVtLZ9k++gzVGk=;
	b=PfzN+LTMsntWpcy17fHsS25CUgLoAt5MM6SAO46gng6pdTHUjYdAG/xNodlMrxWLFrbk
	 /BOSpLbtaU4FkeRyUgMVNMX+CtAhmIavZ7cybrgAENaKenN4v1GLxG38FrLMdbikWBIdz
	 GNTB1DnZsH0QoieltCIZtOJXUq4yG73m+c52w6CSXztf4SDeQP+ItTj0Q97IauosiZKqQ
	 1xcG0HnZGculxzHH44fU6iMpvudNmGZGLBkIMRhWwrg2K3MXZHOD+aLGJfIGO6jUIKu77
	 7Q+fY78SSEh2WKHZPawNrZjkJtxZXAcykKIME01GDzrI1a6I0puIYxxDG4Dx2I9yvyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=0lYKloWG;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=SOEp90Yd;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E188606A31D;
	Wed,  9 Dec 2026 05:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E188606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=0lYKloWG;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=SOEp90Yd
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id 1AFB920BD284;
	Wed,  9 Dec 2026 14:46:53 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1796795213;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=edttf+oXWT5s6rdWVrUTr+ISPvUyYLVtLZ9k++gzVGk=;
	b=0lYKloWG7ZDcVPdOI6g3Oc9GQuzdb9eOunOQw+mIxjcRQOPGxY0CBQmCEjmjmk4l4PDo6u
	TfDH6zv20B7Wxhkah7cLh6CGy25DGNysO6k1x67IfanvgnoNJN8FKFt1D5G2xH3deRgsmg
	rH9ptkeCbKCSMf4FRPV3iEz5X8v3YD0b6TalZ1CwOOF6TPqLNwWZqzsAwUO0d2AWQuYmPM
	vphwlxZLRY0oLxJs/v0WdHdRwCS6lsOkeebQTM7Nxz9AT9BAiiGVUjJzKAPC6pbf1xcCoN
	ak7Vjpr/v19xps7Ktwve4SbQvhRLWlTikvyc3l4DZJr8uJlzl5+ywhkMyw7mZA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1796795213;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=edttf+oXWT5s6rdWVrUTr+ISPvUyYLVtLZ9k++gzVGk=;
	b=SOEp90YdZQD/uOxuBFE/wEsfpSMWFAeelhTN5gZO7cLmb/0Rcd+1HZh+FG731Ot3M76HLd
	IbKuP51jY+5ZwmBg==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 941E7E00A20;
	Wed, 09 Dec 2026 14:46:52 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id 7A03C220014B; Wed, 09 Dec 2026 14:46:52 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: bryannamarihugh@manhattantech.edu, Jan Kara <jack@suse.cz>, Alexander
 Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fat: flush with new writeback_inode() helper that
 sets I_SYNC
In-Reply-To: <20261208-fat-flush-isync-v2-1-4c3a831e5c97@manhattantech.edu>
References: <20261208-fat-flush-isync-v2-1-4c3a831e5c97@manhattantech.edu>
Date: Wed, 09 Dec 2026 14:46:52 +0900
Message-ID: <87qzfrt38z.fsf@mail.parknet.co.jp>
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

Bryanna Marihugh via B4 Relay
<devnull+bryannamarihugh.manhattantech.edu@kernel.org> writes:

> From: Bryanna Marihugh <bryannamarihugh@manhattantech.edu>
>
> When FAT is mounted with flush, the current FAT writeback_inode()
> does not set I_SYNC. The background flusher can begin writing the same
> inode as the flush on close, causing request sizes to shrink.
>
> udisks mounts FAT with flush. With cheap USB 3.0 drives this
> behavior causes write speeds to drop by 2-3x.
> Nicer drives with UASP and SATA SSD handle smaller writes without issue.
>
> A new generic function writeback_inode() is created.
> It does not wait on I/O, it sets I_SYNC and will hold close
> while the background flusher is running on the same inode.
> FAT's fat_flush_inodes() now calls it.
> FAT's writeback_inode() is removed.
>
> Copying a 3 GiB file to a USB 3 stick (PNY, 154b:00ed) on
> v7.4-rc6, before 6.8-9.1 MB/s, after 17.2-18.0 MB/s.
> Average write request size 293 KB before, 984 KB after.
>
> Suggested-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
> Signed-off-by: Bryanna Marihugh <bryannamarihugh@manhattantech.edu>

Thanks. Looks good to me though. This is the mainly change of vfs, so
I'm not sure which route should go. Andrew, Christian?

(it may be ok to use EXPORT_SYMBOL instead of EXPORT_SYMBOL_GPL)

Acked-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

> ---
> This is a performance fix for cheap USB 3 sticks on FAT mounted with
> flush (the udisks default). It stops close and the flusher from writing
> the same file at the same time.
>
> Tested on v7.4-rc6 (stock and patched), bare metal, same device.
>
> I did tests with this machine's dirty_background_ratio=5 rather than the
> default 10 to simulate a machine with less memory than mine. This gave a
> 3.9 GiB threshold, and I also did the tests with
> dirty_background_bytes=256M and dirty_writeback_centisecs=100 to test a
> worst case low memory machine.
>
> PNY 32G USB 3.0 (usb-storage), copying a 3 GiB file 3x, then sync, MB/s
> (requests and average size are from the third run, which was traced)
>
>   5% threshold
>     stock:  9.1, 8.6, 6.8     (10,736 requests, avg 293 KB)
>     patch:  17.6, 17.2, 18.0  (3,199 requests, avg 984 KB)
>
>   256 MB threshold
>     stock:  8.1, 6.8, 6.6     (14,408 requests, avg 219 KB)
>     patch:  17.6, 14.4, 14.6  (3,356 requests, avg 938 KB)
>
> PNY 32G stick, copying 1000 x 1 MiB files 2x, then sync, MB/s
>
>   5% threshold
>     stock:  5.40, 5.40
>     patch:  5.74, 5.62
>
> Samsung SSD 870 EVO SATA, copying a 4 GiB file 3x, then sync, MB/s
>
>   5% threshold
>     stock:  336, 326, 328
>     patch:  341, 324, 322
>
>   256 MB threshold
>     stock:  371, 372, 369
>     patch:  377, 378, 360
>
> 870 EVO, copying 1000 x 1 MiB files 2x, then sync, MB/s
>
>   5% threshold
>     stock:  9.61, 9.60
>     patch:  9.60, 9.61
>
> PNY 32G stick, 3 GiB file, cp then umount right away,
> average of 3 runs (5% threshold) and 5 runs (256 MB):
>
> 5% threshold   cp returns  dirty at close  umount   total
> stock               441 s            3 MB   0.7 s   441 s
> patch               181 s            1 MB   0.6 s   182 s
>
> 256 MB         cp returns  dirty at close  umount   total
> stock               319 s            3 MB   0.7 s   320 s
> patch               216 s            1 MB   0.6 s   216 s
>
> Samsung SSD 870 EVO SATA, 4 GiB file, cp then umount right away,
> average of 3 runs (5% threshold) and 5 runs (256 MB):
>
> 5% threshold   cp returns  dirty at close  in flight  umount   total
> stock              12.9 s            3 MB       0 MB   1.2 s  14.1 s
> patch              12.8 s            0 MB       0 MB   1.0 s  13.8 s
>
> 256 MB         cp returns  dirty at close  in flight  umount   total
> stock              12.0 s            2 MB      23 MB   1.3 s  13.2 s
> patch              11.7 s            0 MB       0 MB   1.1 s  12.8 s
>
> These HDD tests were on an older merge window base (c339f4010dea), with
> the same function. Disk positions were set to be the same.
>
> WD Blue 500G 5400RPM HDD SATA
> copying a 4 GiB file 3x, then sync, MB/s
>
>   5% threshold
>     stock:  90.4, 89.4, 90.5
>     patch:  93.2, 92.2, 95.4
>
>   256 MB threshold
>     stock:  86.5, 85.1, 82.7
>     patch:  100.9, 95.8, 97.3
>
> WD Blue 500G, copying 1000 x 1 MiB files 2x, then sync, MB/s
>
>   5% threshold
>     stock:  9.46, 9.51
>     patch:  9.47, 9.52
>
> WD Blue 500G 5400RPM HDD SATA, 4 GiB file, cp then umount right away,
> average of 3 runs (5% threshold) and 5 runs (256 MB):
>
> 5% threshold   cp returns  dirty at close  umount   total
> stock              46.2 s            3 MB   0.8 s  47.0 s
> patch              43.1 s            1 MB   1.2 s  44.3 s
>
> 256 MB         cp returns  dirty at close  umount   total
> stock              50.5 s            3 MB   1.4 s  51.9 s
> patch              44.7 s            1 MB   1.3 s  46.0 s
>
> I am a sysadmin not a C dev haven't written it much since school and
> used an LLM for help reading the writeback code, analysing the block
> traces and reviewing and editing the patch and text and who to email. I
> wrote my portion, reviewed and tested the change myself. OGAWA suggested
> and wrote the new generic function in the v1 patch thread.
> ---
> Changes in v2:
> - Use new generic writeback_inode(), as suggested by OGAWA.
> - New writeback_inode() does not wait for I/O to complete, still sets
>   I_SYNC.
> - Remove FAT's private writeback_inode().
> - Redo benchmarks at v7.4-rc6, and add unmount times.
> - Drop RFC.
> - Link to v1: https://lore.kernel.org/r/20261029-fat-flush-isync-v1-1-69c02c258d0c@manhattantech.edu
> ---
>  fs/fat/inode.c            | 21 ---------------------
>  fs/fs-writeback.c         | 32 ++++++++++++++++++++++++++++++++
>  include/linux/writeback.h |  1 +
>  3 files changed, 33 insertions(+), 21 deletions(-)
>
> diff --git a/fs/fat/inode.c b/fs/fat/inode.c
> index 642e690632d8..572dace81ff6 100644
> --- a/fs/fat/inode.c
> +++ b/fs/fat/inode.c
> @@ -1910,27 +1910,6 @@ int fat_fill_super(struct super_block *sb, struct fs_context *fc,
>  
>  EXPORT_SYMBOL_GPL(fat_fill_super);
>  
> -/*
> - * helper function for fat_flush_inodes.  This writes both the inode
> - * and the file data blocks, waiting for in flight data blocks before
> - * the start of the call.  It does not wait for any io started
> - * during the call
> - */
> -static int writeback_inode(struct inode *inode)
> -{
> -
> -	int ret;
> -
> -	/* if we used wait=1, sync_inode_metadata waits for the io for the
> -	* inode to finish.  So wait=0 is sent down to sync_inode_metadata
> -	* and filemap_fdatawrite is used for the data blocks
> -	*/
> -	ret = sync_inode_metadata(inode, 0);
> -	if (!ret)
> -		ret = filemap_fdatawrite(inode->i_mapping);
> -	return ret;
> -}
> -
>  /*
>   * write data and metadata corresponding to i1 and i2.  The io is
>   * started but we do not wait for any of it to finish.
> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 15260cf2a29b..64c60eb123de 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -3103,6 +3103,38 @@ int write_inode_now(struct inode *inode, int sync)
>  }
>  EXPORT_SYMBOL(write_inode_now);
>  
> +/**
> + * writeback_inode - write an inode to disk without waiting
> + * @inode: the inode to write
> + *
> + * Write an inode and its data to disk without waiting for I/O to
> + * complete. Sets I_SYNC, waiting for it if writeback is already running,
> + * so the flusher does not write the inode at the same time.
> + *
> + * Note: sets for_sync, so only for filesystems that do not rely on a later
> + * ->sync_fs() for that flag.
> + *
> + * Return: 0 on success or a negative error code.
> + */
> +int writeback_inode(struct inode *inode)
> +{
> +	struct writeback_control wbc = {
> +		.nr_to_write = LONG_MAX,
> +		.sync_mode = WB_SYNC_ALL,
> +		.range_start = 0,
> +		.range_end = LLONG_MAX,
> +		.for_sync = 1,	/* don't wait for completion */
> +	};
> +
> +	might_sleep();
> +
> +	if (!mapping_can_writeback(inode->i_mapping))
> +		wbc.nr_to_write = 0;
> +
> +	return writeback_single_inode(inode, &wbc);
> +}
> +EXPORT_SYMBOL_GPL(writeback_inode);
> +
>  /**
>   * sync_inode_metadata - write an inode to disk
>   * @inode: the inode to sync
> diff --git a/include/linux/writeback.h b/include/linux/writeback.h
> index b749a9a5a5ee..1bb8682cf0fb 100644
> --- a/include/linux/writeback.h
> +++ b/include/linux/writeback.h
> @@ -187,6 +187,7 @@ void wakeup_flusher_threads(enum wb_reason reason);
>  void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
>  				enum wb_reason reason);
>  void inode_wait_for_writeback(struct inode *inode);
> +int writeback_inode(struct inode *inode);
>  void inode_io_list_del(struct inode *inode);
>  
>  static inline xa_mark_t wbc_to_tag(struct writeback_control *wbc)
>
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261029-fat-flush-isync-ae828e018ee0
>
> Best regards,

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

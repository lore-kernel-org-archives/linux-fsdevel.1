Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186356;
	b=MTIa5PefA0tCabLHccozSsOXkaWAAICg+Q0n/aitGHvlu+S5DfP/QjoAigfggmmGxRBD
	 VBVOIsJmD9exyMzNXGPnLFZCprowYoIm/LviZOwS2LdFiMHlSN0v9TVkFx/yokl4WwacI
	 X1QepWUYJkGvdcX+4RIbpO3W+Ldr3UkXmF1b+WjEqH+74h+1GDmj1JR93v0vTYqyHbTCq
	 c29BmP9L8l1Wb9udOD0dQu68TYW5RxJlrcqoDB5Ah6n9tBdVmwrusyWXxtKpZhT0+hbT7
	 S/AGxCRF1IVcU4RTI3X37M5ULyP2oN7cEUmSXXQoLt4O+8jSYe3I4AFrAgecG2hVKDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186356;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=iX97fbFdQJQ3d+36PN8/kqj1DYUhq4FV8ZFxmIqrecM=;
	b=Qor1CBdvfC2uSPth6C6cNXw5ehhzku2qHmfMEgrtAwMkmXdb22B6B5Jx3Mo0l6gbJJ/x
	 G8L+Yo7BbtXE18BvZkhpQrIiiAZ+gbSfqIfAFoZ1tl7MJt0ewnJnqLK0HLfQdrzYmJ59D
	 42HQFLw5BhYm/f57M1D9IGCJK/dQOG1dVF420wqPxJdxPU7GmkOxrMO+fkkR8m6PkkQ7p
	 ZoMLAyowvS1S0bsIDIzQ3y/b/5qnL/f8h6AthyVmGy5U7EtITYKjlmjhfFD9qGVoyMxJV
	 kMKi7vRPK2Uy8paSsiuoaDb5LW4OPeEWbZG/XBpEnE3NLH9PqsogCpKPuAJlSR09gmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ge43fOWW;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC10606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 08:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ge43fOWW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=iX97fbFdQJQ3d+36PN8/kqj1DYUhq4FV8ZFxmIqrecM=;
	b=ge43fOWWUbCIB3Ia8Vgk5G6jHoSzPyITMgL7t19B+zN3PqYoyajNRFUC5PYH3k
	kHIMlUL6o6t6QpkLH6ID9O53O1vVsjrgNWD7LFGfasB3wXcdyjNBmlIeP4auqkM2
	EYtIz6Sm0e3vMVFi0QjKZXGxzpeh0Hk1bbUeaxIHTSjhE=
Received: from [IPV6:2409:8950:6ed:703:72fe:cbf9:848d:f482] (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgAnruVbJS5rOFOnMQ--.44334S2;
	Fri, 25 Dec 2026 16:12:11 +0800 (CST)
Message-ID: <a4a7fd5f-bded-41c4-a961-7efc6f69ecf0@163.com>
Date: Fri, 25 Dec 2026 16:12:10 +0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] ntfs: retry a metadata folio read that crossed a
 release
To: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 liubaolin@kylinos.cn, zhongling0719@126.com
References: <20261223100126.2087574-1-zenghongling@kylinos.cn>
 <20261223100126.2087574-3-zenghongling@kylinos.cn>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261223100126.2087574-3-zenghongling@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCgvCgAnruVbJS5rOFOnMQ--.44334S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtw47XrWkAw1UGr4DJr1UZFb_yoWxKw1rpF
	9FkF9xKrWqqrnF9rs7tw45Xryru34IqayUCFWxGw1Sya4DKrnxKFWUK3W5Jry8trykJw18
	XF4UuFWUW3Z8XFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UfUUbUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RzGkWsuJVxZTAAA3L



在 2026/12/23 18:01, Hongling Zeng 写道:
> ntfs_read_metadata_folio() maps the clusters of an attribute and submits
> the bio with only the runlist lock held, so a release that runs in
> between leaves the folio in the cache filled from clusters that have
> been handed to someone else. The folio stays uptodate, and a later read
> of the same offset hits the cache instead of the disk.
> 
> Check the volume release count around the read and retry when it moved,
> the same count the writeback side uses. The retries are bounded so that
> a stream of releases cannot loop forever; past the bound the read fails
> rather than return a folio whose contents came from released clusters.
> ntfs_attr_readall() and the index reads of ntfs_ib_read() reach this
> path.
> 
> The check covers a read that crosses a release. A folio cached before
> one is still served from the cache, and dropping those would mean
> storing the count per folio.
> 
> A folio that another thread has finished reading is checked the same
> way, since this one cannot tell whose read filled it.
> ntfs_read_device_folio() serves the block device mapping, whose owner is
> not an ntfs inode, so it takes the count from the super block.
> 
> Fixes: 136760737a76 ("ntfs: don't let a fatal signal interrupt metadata reads")
> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
> ---
>   fs/ntfs/aops.c    | 71 +++++++++++++++++++++++++++++++++++++----------
>   fs/ntfs/bdev-io.c |  3 +-
>   fs/ntfs/ntfs.h    |  3 ++
>   3 files changed, 61 insertions(+), 16 deletions(-)
> 
> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index d0d1a8402bc4..0e4f7b199ab4 100644
> --- a/fs/ntfs/aops.c
> +++ b/fs/ntfs/aops.c
> @@ -305,21 +305,13 @@ static int ntfs_swap_activate(struct swap_info_struct *sis,
>   			ntfs_read_iomap_next);
>   }
>   
> -/**
> - * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
> - * @mapping:	address space of the metadata inode or block device
> - * @index:	page cache index to read
> - *
> - * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
> - * so a fatal signal cannot fail a metadata read in the middle of an update.
> - * The caller must not hold the lock of the folio at @index.
> - *
> - * Return: the uptodate folio with a reference held, or an ERR_PTR().
> - */
> -struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
> -				       pgoff_t index)
> +static struct folio *__ntfs_read_metadata_folio(struct address_space *mapping,
> +						pgoff_t index,
> +						struct ntfs_volume *vol)
>   {
>   	struct folio *folio;
> +	int retry = 0;
> +	u64 seq;
>   	int err;
>   
>   	folio = filemap_get_folio(mapping, index);
> @@ -329,13 +321,14 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
>   		folio_put(folio);
>   	}
>   repeat:
> +	seq = atomic64_read(&vol->cluster_release_seq);
>   	folio = __filemap_get_folio(mapping, index, FGP_LOCK | FGP_CREAT,
>   				    mapping_gfp_mask(mapping));
>   	if (IS_ERR(folio))
>   		return folio;
>   	/* $MFT updates clear uptodate under the folio lock, so check it locked. */
>   	if (folio_test_uptodate(folio))
> -		goto unlock;
> +		goto stale_check;
>   
>   	/* ->read_folio() unlocks the folio when the read completes. */
>   	err = mapping->a_ops->read_folio(NULL, folio);
> @@ -357,13 +350,61 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
>   		folio_put(folio);
>   		return ERR_PTR(-EIO);
>   	}
> -unlock:
> +stale_check:
> +	/* The clusters behind this read may have been released meanwhile. */
> +	if (atomic64_read(&vol->cluster_release_seq) != seq) {
> +		folio_unlock(folio);
> +		folio_put(folio);
> +		if (++retry > 8)
> +			return ERR_PTR(-EAGAIN);
> +		invalidate_mapping_pages(mapping, index, index);
> +		cond_resched();
> +		goto repeat;

Hi Hongling,
    Thanks for the patch.
    This check covers a folio that this function reads itself. The $MFT
pages and the index blocks are often brought in by readahead first:
ntfs_ia_blocks_readahead() and ntfs_readdir() call
page_cache_sync_readahead() on the two mappings (dir.c:739 and
dir.c:1026), and ntfs_readahead() maps and submits the bios without
looking at the count. ntfs_ib_read() and map_mft_record_page() then
find the folio through the lockless path at the top of this function.
So a read that crosses a release is only caught when readahead has not
already filled the folio.
    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

> +	}
>   	folio_unlock(folio);
>   out:
>   	folio_mark_accessed(folio);
>   	return folio;
>   }
>   
> +/**
> + * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
> + * @mapping:	address space of the metadata inode
> + * @index:	page cache index to read
> + *
> + * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
> + * so a fatal signal cannot fail a metadata read in the middle of an update.
> + * The caller must not hold the lock of the folio at @index.  A folio whose
> + * read crossed a cluster release is dropped and read again, because the
> + * clusters it came from may belong to someone else by then.
> + *
> + * Return: the uptodate folio with a reference held, or an ERR_PTR().
> + */
> +struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
> +				       pgoff_t index)
> +{
> +	return __ntfs_read_metadata_folio(mapping, index,
> +					  NTFS_I(mapping->host)->vol);
> +}
> +
> +/**
> + * ntfs_read_device_folio - read a metadata folio of the block device
> + * @sb:		pointer to the ntfs super block
> + * @mapping:	address space of the block device
> + * @index:	page cache index to read
> + *
> + * The block device mapping has no ntfs_inode of its own, so it takes the
> + * release count from @sb instead of from the owner of @mapping.
> + *
> + * Return: the uptodate folio with a reference held, or an ERR_PTR().
> + */
> +struct folio *ntfs_read_device_folio(struct super_block *sb,
> +				     struct address_space *mapping,
> +				     pgoff_t index)
> +{
> +	return __ntfs_read_metadata_folio(mapping, index, NTFS_SB(sb));
> +}
> +
>   const struct address_space_operations ntfs_aops = {
>   	.read_folio		= ntfs_read_folio,
>   	.readahead		= ntfs_readahead,
> diff --git a/fs/ntfs/bdev-io.c b/fs/ntfs/bdev-io.c
> index afb1d1df37e0..9b561eaca620 100644
> --- a/fs/ntfs/bdev-io.c
> +++ b/fs/ntfs/bdev-io.c
> @@ -99,7 +99,8 @@ int ntfs_bdev_write(struct super_block *sb, void *buf, loff_t start, size_t size
>   	for (; idx < idx_end; idx++, from = 0) {
>   		u32 len;
>   
> -		folio = ntfs_read_metadata_folio(sb->s_bdev->bd_mapping, idx);
> +		folio = ntfs_read_device_folio(sb, sb->s_bdev->bd_mapping,
> +					       idx);
>   		if (IS_ERR(folio)) {
>   			ntfs_error(sb, "Unable to read %ld page", idx);
>   			return PTR_ERR(folio);
> diff --git a/fs/ntfs/ntfs.h b/fs/ntfs/ntfs.h
> index 6de2bdc22f25..8f1e9c738478 100644
> --- a/fs/ntfs/ntfs.h
> +++ b/fs/ntfs/ntfs.h
> @@ -290,6 +290,9 @@ static inline int ntfs_ffs(int x)
>   /* From fs/ntfs/aops.c */
>   struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
>   				       pgoff_t index);
> +struct folio *ntfs_read_device_folio(struct super_block *sb,
> +				     struct address_space *mapping,
> +				     pgoff_t index);
>   
>   /* From fs/ntfs/bdev-io.c */
>   int ntfs_bdev_read(struct block_device *bdev, char *data, loff_t start, size_t size);


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078443;
	b=VCAnnSf02miQPu0uakBZqzzaY/Ar/W3oWaADO8O3933pM/YSv6Esu+IDR+V3GiU253Fk
	 S4EhfQbyEWWMKZ5CXIuPeX7dtVIBxvFUGDaGaP2eBaccLdWYj5Dm3J5vqqq1jIf2T3j8h
	 pi2+cWQozARgwlBbiAbIWpPIJsfxGNxiUxIyrfM0UTFL1KSwPxFDnb7GtJqs9PRM8W5sU
	 UrBXufuC1wo8QVcWC9XS4kaxxp9i0F/pAQobLXVeMmxSuKUwjcUOPxLVS8SSIolz+IhH4
	 BB4vwuG9Rbsh3s4xepNPpBmEZ33X1ygmOhy4Ky2H6xw4WgbkIntW2DrPoDvOQ/+o0Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078443;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=jfiX5bDPdi9uvYwcdsrMLX+EiQmbg5JfKxuieDGEcEE=;
	b=JW2VweICyWXpt09RbxZKRM2tDq73s+baxT2A2uODz7qaXaCktOvJSIN8xxfwD2VpqhPY
	 pzfc/pxZ2B3DGZL4LzsjUZaJPVX6d84zWimALT4jVh8cpncGuRsaxSX7nh2A1oJHmbYrl
	 87FojxQhaAmiJrpAcAT9chCiSDBjrDRJEC93tpWXAO7oWW0HPJTu4tD8R34Z2kedPOTeX
	 1+ZXqks3t7bYrN/OP2tvVSIORfP9OfVJRYcpsacYhBDVNxjQ3wWJR6hM1CmMDGT1XwBuR
	 UYEGMWZ3DQ5LLW64WiMDOSiiVl1EL9GX3wlUG2glQ9kYU/lSXvrUKMUx2l9/P7rIzaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N29WHBW1;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F16D606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 02:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F16D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N29WHBW1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=jfiX5bDPdi9uvYwcdsrMLX+EiQmbg5JfKxuieDGEcEE=;
	b=N29WHBW1MJkMiR6Dp2vfrRCAMjEeBSVJVgSO4TS5YOm6XnkuU8tel+Pw9pOjjJ
	9H06/qm28Ukhb8pv+sVsTsy+/3IPOpuJbLtNFglc+1+2vy+1DQz19twNjJwJ2AVv
	p0aqbyPED+35YHcB9V6tRWKqs+BFX41rN0+Ix1d/+4nD8=
Received: from [IPV6:2409:8951:626:808:1275:8386:cc7d:4ff5] (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnp3_YfyxramUHRQ--.48201S2;
	Thu, 24 Dec 2026 10:13:45 +0800 (CST)
Message-ID: <97259636-d403-4cec-8d1f-b4305b93b22b@163.com>
Date: Thu, 24 Dec 2026 10:13:44 +0800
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
Subject: Re: [PATCH 5/5] ntfs: factor the size trim out of
 ntfs_write_rollback()
To: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 liubaolin@kylinos.cn, zhongling0719@126.com
References: <20261223062110.1942113-1-zenghongling@kylinos.cn>
 <20261223062110.1942113-5-zenghongling@kylinos.cn>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261223062110.1942113-5-zenghongling@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnp3_YfyxramUHRQ--.48201S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WFWfAFyrZw1fXryUZrWrZrb_yoW7CF1DpF
	y2kF1ftwsrJrnrKwnakr1UX3WFgws7Wr1jgFy7XF12yas5Kw1xtF1Ut3y0gFWxt3ykJwn0
	qrWqgrWxXry3Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UhIDcUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Rn7xmssf9m9WQAA3I



在 2026/12/23 14:21, Hongling Zeng 写道:
> ntfs_write_rollback() frees only the clusters the failed or short write
> allocated, preserving the allocation that predates it, then sets the data
> size back.  Neither step is obvious from the code, and the preconditions
> they rely on are stated nowhere.  Factor them into ntfs_attr_trim_size()
> and spell out which record lock the caller holds and which folios it has
> already dropped.
> 
> ntfs_attr_set_data_size() has no other user once the rollback goes through
> the helper, so make it static and drop it from attrib.h.  A follow-up size
> rollback needs the same rules, which is one more reason to state them here.
> 
> Refactor only, no functional change.
> 
> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
> ---
>   fs/ntfs/attrib.c | 28 +++++++++++++++++++++++++++-
>   fs/ntfs/attrib.h |  3 ++-
>   fs/ntfs/file.c   | 21 ++++-----------------
>   3 files changed, 33 insertions(+), 19 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index b5a0f4114ab7..41a890f779dc 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -2468,7 +2468,7 @@ int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size)
>    * The caller holds mrec_lock.  @new_size must not be below the initialized
>    * size or above the allocated size.
>    */
> -int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size)
> +static int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size)
>   {
>   	struct ntfs_attr_search_ctx *ctx;
>   	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
> @@ -5397,6 +5397,32 @@ int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
>   	return err;
>   }
>   
> +/*
> + * ntfs_attr_trim_size - trim a non-resident attribute without freeing the
> + * allocation that predates the update
> + *
> + * Free only the clusters allocated beyond @old_alloc_size, then set the
> + * data size to @new_data_size.
> + *
> + * The caller holds the mft record lock of the record that owns the attribute,
> + * and has dropped the folios at and beyond max(@new_data_size,
> + * @old_alloc_size), since __ntfs_attr_truncate_vfs() is called with the page
> + * cache already truncated.  Not for a compressed attribute, and
> + * @new_data_size must not be below ni->initialized_size.
> + */
> +int ntfs_attr_trim_size(struct ntfs_inode *ni, loff_t new_data_size,
> +			loff_t old_alloc_size)
> +{
> +	loff_t keep = max(new_data_size, old_alloc_size);
> +	int err = 0;
> +
> +	if (ni->allocated_size > keep)
> +		err = __ntfs_attr_truncate_vfs(ni, keep, keep);
> +	if (!err && ni->data_size != new_data_size)
> +		err = ntfs_attr_set_data_size(ni, new_data_size);
> +	return err;
> +}
> +
>   int ntfs_attr_expand_locked(struct ntfs_inode *ni, const s64 newsize,
>   			    const s64 prealloc_size,
>   			   struct ntfs_inode *locked_ni)
> diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
> index 0415f817dcf5..11c5b1cc410e 100644
> --- a/fs/ntfs/attrib.h
> +++ b/fs/ntfs/attrib.h
> @@ -102,7 +102,8 @@ int ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_size);
>   int ntfs_attr_set(struct ntfs_inode *ni, const s64 ofs, const s64 cnt,
>   		const u8 val);
>   int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size);
> -int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size);
> +int ntfs_attr_trim_size(struct ntfs_inode *ni, loff_t new_data_size,
> +			loff_t old_alloc_size);
>   int ntfs_attr_open(struct ntfs_inode *ni, const __le32 type,
>   		__le16 *name, u32 name_len);
>   void ntfs_attr_close(struct ntfs_inode *n);
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index b5b851b35364..b815ccf53d7a 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1041,25 +1041,12 @@ static void ntfs_write_rollback(struct kiocb *iocb, ssize_t written,
>   
>   		truncate_setsize(vi, new_data_size);
>   		mutex_lock(&mrec_ni->mrec_lock);
> -		if (NInoNonResident(ni) && !NInoCompressed(ni)) {
> -			/*
> -			 * Only free what the write allocated, not clusters that
> -			 * were there before, such as space reserved with
> -			 * FALLOC_FL_KEEP_SIZE.
> -			 */
> -			loff_t keep = max(new_data_size,
> -					  old_alloc_size);
> -
> -			if (ni->allocated_size > keep)
> -				data_err = __ntfs_attr_truncate_vfs(ni,
> -						keep, keep);
> -			if (!data_err && ni->data_size != new_data_size)
> -				data_err = ntfs_attr_set_data_size(ni,
> -						new_data_size);
> -		} else {
> +		if (NInoNonResident(ni) && !NInoCompressed(ni))
> +			data_err = ntfs_attr_trim_size(ni, new_data_size,
> +						       old_alloc_size);
> +		else
>   			data_err = __ntfs_attr_truncate_vfs(ni,
>   					new_data_size, new_data_size);
> -		}
>   		mutex_unlock(&mrec_ni->mrec_lock);
>   		/* Like ntfs_setattr_size(): stay on the durable size. */
>   		if (data_err)

Hi Hongling,
    Thanks for the patch.
    Apart from the fix suggested by the sashiko-bot review, I found no
problem in the code. I compared ntfs_attr_trim_size() with the inline
code it replaces and found no difference. Tested on d2faffaa16da
(4 KiB clusters, QEMU) against ntfs-next with short writes whose
source buffer faults halfway, on a new file, on a file with
FALLOC_FL_KEEP_SIZE preallocation and on a resident file: size, block
count and contents are the same, also after a remount.
    If the next version only changes the fix and not the code, please
feel free to add:

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

Thanks,
Baolin.


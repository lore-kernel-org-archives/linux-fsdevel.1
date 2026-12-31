Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708765;
	b=fZMCL1lxwGIJWaB61exCJj4qbMLrHaaAklVn6yxfoLteE+oJeGZr5KorNN09t3fLbXEJ
	 MiCICYQJWCTvUgnZEaoviUEY+2QQeqpeP8Bya5TjLmparOCKu/UXRMvpOU1+Ziz1OPeTt
	 6aXDkMN+4vTn5AOADzy8oQvR9BfHYWylPoN3paMd0kT5n3PPC7KDUkwZ10ol16R17x8TG
	 RLV7n9xPWNMQsd0sx8wIQu2qtlTd45/eTkrEVnxVfBGtCIIo22RJGvej4uxdljA6AHcOP
	 rEz2v32zgd+1mke7IDjGzx5c9Xml7GNNPlnKdm43oMbLTVbU6AJUeadq8lyY19jSy3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708765;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZIVHVEkdIw/AN+hnMwezk0J/3zxtQaXceZ2YejooLfs=;
	b=uMhwaV9c6etgk4HwAToEjFlGUI/z0Axc1vXWqguSzO/RneE46XL3Dd3BVklaqzPSRxGq
	 SZfHwIJItx/eKhw5m4MbTrCd6bFJBSM/knlo1CffrWYCsPErzUlkkrYC/U3P5MDQLXZQM
	 gCjQOPd2dVgWy1che2+RrMJHza3Hsxq0vGdUYaHnUUSsbjOQ9fzxMf/P0swAG5qMiIah7
	 t8En5mOHW9RzmQy8lSlQapcf+WNcwaA1xQe352obUhaAQEAFZJy3lsmXc4q+736qUS0yz
	 tcAKlRSZviDUiZh8iZGkx9EJno0RsmDTV9Knihk9Xn3XWF4XQWZtEamTrJcDs4bRw8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k7e6Yqm2;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8351A606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 09:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8351A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k7e6Yqm2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=ZIVHVEkdIw/AN+hnMwezk0J/3zxtQaXceZ2YejooLfs=;
	b=k7e6Yqm2vOq790gfYS2fDfArUZj2djB/hQZqT5tsxGnzZQLRLEVvjAu2tgX3zu
	351BeZ/04p/oYpWrZIcS8fPWJgirW3RdgpQXdfjQXPvw6tmZksCt92SgwZeQWTqO
	JPBW/vNFYbiTcQP06RNLoIqc7/kjoOK2zgyAaMYGsR/uY=
Message-ID: <ba81c951-8da6-4fa7-b1af-1b096fabe7a1@163.com>
Date: Thu, 31 Dec 2026 17:18:43 +0800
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
Subject: Re: [PATCH] exfat: support FIEMAP for regular files
To: Qijun Xie <xqjun0315@gmail.com>, linkinjeon@kernel.org,
 sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com, exfat@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, hch@lst.de, preichl@redhat.com
References: <20261231010318.257832-1-xqjun0315@gmail.com>
From: Chi Zhiling <chizhiling@163.com>
In-Reply-To: <20261231010318.257832-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD3X+rzHTZr74H_Tg--.42811S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxurWkWrWkuFWfKF1xXFW7twb_yoWrCr4fpa
	98Ka13Gr4fXa4fWF1fGFWUZFyS93WrKF4UZryfX3s8ZFyDtrn2kF18KFyj9F15Jw1kCr42
	qFn0gryUGwsrCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRSPfJUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC3BXsims2HfVolQAA3n

On 12/31/26 9:03 AM, Qijun Xie wrote:
> Allow tools such as filefrag to query the physical layout of exFAT
> files with FS_IOC_FIEMAP. Use iomap_fiemap() as suggested in the
> discussion of the earlier generic_block_fiemap() proposal.
> 
> The seek mapping reports a hole at the exact valid data length, even
> when the rest of the file is allocated. FIEMAP would skip that space.
> Clear IOMAP_REPORT for the lookup, as swap activation does, so that
> fully unwritten blocks are reported as FIEMAP_EXTENT_UNWRITTEN.
> 
> Round the lookup out to filesystem block boundaries since exFAT can
> return mappings trimmed to the requested byte range. Take the inode
> lock shared for each lookup and drop it before copying extents to
> userspace.

Hi Qijun,

In exFAT, VDL has byte-level granularity, while the mappings returned by 
the current implementation are block-aligned and cannot reflect the 
actual unwritten boundaries. So I think whether implementing 
FS_IOC_FIEMAP for exFAT is worthwhile still needs further discussion.

Thanks,

> 
> Made with an AI coding assistant, reviewed by the submitter.
> 
> Link: https://lore.kernel.org/r/YPao+CL6Cm1ZetBs@infradead.org
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
> ---
> Based on the exfat dev branch. Tested under x86-64 QEMU with lockdep
> on six sector/cluster size combinations. Checked filefrag output and
> compared the reported physical offsets of a fragmented file against
> the unmounted image. Also checked unaligned requests, preallocated
> tails, SEEK_DATA/SEEK_HOLE, concurrent truncation and swap activation.
> 
>   fs/exfat/file.c  |  1 +
>   fs/exfat/iomap.c | 29 +++++++++++++++++++++++++++++
>   fs/exfat/iomap.h |  2 ++
>   3 files changed, 32 insertions(+)
> 
> diff --git a/fs/exfat/file.c b/fs/exfat/file.c
> index 302e404ba..4ef5bde10 100644
> --- a/fs/exfat/file.c
> +++ b/fs/exfat/file.c
> @@ -1381,5 +1381,6 @@ const struct file_operations exfat_file_operations = {
>   const struct inode_operations exfat_file_inode_operations = {
>   	.setattr	= exfat_setattr,
>   	.getattr	= exfat_getattr,
> +	.fiemap		= exfat_fiemap,
>   	.fileattr_get	= exfat_fileattr_get,
>   };
> diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
> index 2479840c6..191761400 100644
> --- a/fs/exfat/iomap.c
> +++ b/fs/exfat/iomap.c
> @@ -192,6 +192,35 @@ static int exfat_write_iomap_begin(struct inode *inode, loff_t offset, loff_t le
>   	return ret;
>   }
>   
> +static int exfat_fiemap_begin(struct inode *inode, loff_t offset,
> +			      loff_t length, unsigned int flags,
> +			      struct iomap *iomap, struct iomap *srcmap)
> +{
> +	unsigned int blocksize = i_blocksize(inode);
> +	loff_t start = round_down(offset, blocksize);
> +	loff_t end = round_up(offset + length, blocksize);
> +	int ret;
> +
> +	/*
> +	 * Unlike SEEK_HOLE, FIEMAP needs whole blocks and must report
> +	 * allocated blocks beyond the valid data length as unwritten.
> +	 */
> +	inode_lock_shared(inode);
> +	ret = __exfat_iomap_begin(inode, start, end - start,
> +				  flags & ~IOMAP_REPORT, iomap, false,
> +				  exfat_get_valid_size(EXFAT_I(inode)));
> +	inode_unlock_shared(inode);
> +	return ret;
> +}
> +
> +static DEFINE_IOMAP_ITER_NEXT(exfat_fiemap_next, exfat_fiemap_begin);
> +
> +int exfat_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
> +		 u64 start, u64 len)
> +{
> +	return iomap_fiemap(inode, fieinfo, start, len, exfat_fiemap_next);
> +}
> +
>   #ifdef CONFIG_SWAP
>   static int exfat_swap_iomap_begin(struct inode *inode, loff_t offset,
>   		loff_t length, unsigned int flags, struct iomap *iomap,
> diff --git a/fs/exfat/iomap.h b/fs/exfat/iomap.h
> index 4b3cadf40..cae9e521f 100644
> --- a/fs/exfat/iomap.h
> +++ b/fs/exfat/iomap.h
> @@ -22,6 +22,8 @@ extern const struct iomap_write_ops exfat_dio_gap_write_ops;
>   extern const struct iomap_writeback_ops exfat_writeback_ops;
>   extern const struct iomap_read_ops exfat_iomap_bio_read_ops;
>   
> +int exfat_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
> +		 u64 start, u64 len);
>   int exfat_iomap_swap_activate(struct swap_info_struct *sis,
>   			       struct file *file, sector_t *span);
>   
> 
> base-commit: 5dc3ce679ee3f4328953a3c9cb9ecdb6220adddb


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105370;
	b=gQz6bpgpAMMC8HrgJr84VXnRl/ryTYxaUkvlkfIqHWAXxl56kosrnsOSLiHEeWm9/mE2
	 f+qOlGILjY/+V2AaJYer/cDXceVTqrWle5ivhewOvEQUiUxhUwHmbyjfY9TH4GD+S0UMg
	 M3M284pKpD2aIPV5kjSs8cjIP6CGxTILqZA+Pj+9fFPEZ4KRLtx+eDLybvswoN4KjIjr0
	 aGQvMtLfAbcBsJvIcit9SSpUq+TPd3+KkhCN8P70CIUaJj52DUzdwfzJO/OYN4fYhpX3T
	 DgBS/0IvNfU0/YnBGMoAh18+QnXtZxztYCWlpEvpCHdVDdxoW8WPzqVoE3LFQPQJjjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105370;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Hed9Klg5bi/24/98PM+CUDr+oGCjn44DqJ70Q831Dr0=;
	b=PxgN4m8YazelIgps5dORBePlE3SL8ep6KhP8udcNcS/XWTbvx+gIkwHPg7IJbWa8U/vQ
	 G5O+k+Kna1A46Vz2YzAX16fMnc6NHfkET7RD+/iBAulPBqsg4h7UFRH4RP8yU7NYYCnsD
	 FgEEUc13bDjqlD8vVDrh+PAAhH7TnYL2b6NW18YfOfH/PgIB2elvmncf3U3Zn3dZH4GXW
	 OEhcMmtSlhv7/Sxk+0zw7dluxx406/Fvw6BlpkVdw/w9mxw54XboTOjnMMfl5D2B8x8NA
	 50juvYFuRib6VwOKNKtHdb+sMlLDTE4ff+AuQvYf744Q40iGPDKfbVLe5SONwPNcHFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="b/oOydx1";
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E42606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 06:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b/oOydx1
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796105364; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Hed9Klg5bi/24/98PM+CUDr+oGCjn44DqJ70Q831Dr0=;
	b=b/oOydx11pIaoyxl9Ru8N5MaDIjDn/ZFSxz2W8HX5icHj7QLRnrvL/xw3sWW+OeEIIEE9q2zhmeaiqjs7k38YbIh48jVBFwkaGuMaFjxUDsHs8UCPOkFfrzjMj0DzZEZccsCIPzOOkcs5TXl2u8RJ/ERd4+/6u6GLvcYr1QgJwQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XFugUho_1796105362;
Received: from 30.74.144.135(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFugUho_1796105362 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 14:09:23 +0800
Message-ID: <e93cc765-8194-4b5f-848e-738ff935b17e@linux.alibaba.com>
Date: Tue, 1 Dec 2026 14:09:21 +0800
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
Subject: Re: [PATCH 1/2] shmem: do not inherit FS_CASEFOLD_FL onto
 non-directories
To: Tao Cui <cui.tao@linux.dev>, hughd@google.com, david@kernel.org,
 akpm@linux-foundation.org
Cc: linux-mm@kvack.org, andrealmeid@igalia.com, krisman@suse.de,
 linux-fsdevel@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
References: <20261123051629.2547645-1-cui.tao@linux.dev>
 <20261123051629.2547645-2-cui.tao@linux.dev>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261123051629.2547645-2-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/23/26 1:16 PM, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> __shmem_get_inode() copies the parent's SHMEM_FL_INHERITED flags,
> which include FS_CASEFOLD_FL, onto every new inode and ignores the
> -ENOTDIR that shmem_set_inode_flags() returns for non-directories.
> A regular file created in a casefold directory therefore reports a
> phantom F flag via FS_IOC_GETFLAGS, and chattr, which writes the
> full reported set back, then fails with ENOTDIR on every flag
> change while dropping NOATIME/NODUMP from the same request.
> 
> ext4 and f2fs mask inherited flags by file type; mask
> FS_CASEFOLD_FL for non-directory inodes here too.
> 
> Fixes: 5cd9aecbc72c ("tmpfs: Add flag FS_CASEFOLD_FL support for tmpfs dirs")
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> ---

Changes look good to me with one nit.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba>

>   mm/shmem.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/mm/shmem.c b/mm/shmem.c
> index 1ecda28178e3..46e30b1f5ab8 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -3321,6 +3321,13 @@ static struct inode *__shmem_get_inode(const struct mnt_idmap *idmap,
>   	info->i_crtime = inode_get_mtime(inode);
>   	info->fsflags = (dir == NULL) ? 0 :
>   		SHMEM_I(dir)->fsflags & SHMEM_FL_INHERITED;
> +	/*
> +	 * FS_CASEFOLD_FL is directory-only; mask it for non-directories
> +	 * like ext4_mask_flags()/f2fs_mask_flags() do, or the
> +	 * shmem_set_inode_flags() call below fails with -ENOTDIR.
> +	 */

The comment seems verbose and can be simplified as

/* Only directories inherit the casefold flag. */

?

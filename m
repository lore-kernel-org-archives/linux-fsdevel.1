Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297158;
	b=CiaUIs5a1Q61k4QLFgp2Ai1058XDAmHLwzPeXl0OBbybNzXUeTO7EZH2DqeHcExIkAZQ
	 lPRb7yR5YH/xN8Ktk8G46mEHmlxJmjaH1CD5Dkq1DO+kTxf5A1DCOpVp4FWx6SkX2JG6u
	 R3DviNvf1kPgNAfTv0BPGtHa9ko2kUIhttCBjUc9BB7kmLcCnhBtodaU9iXZ8/ejWQivH
	 HC/lbZBAZOp9k00KUOd8F0e8HK55RvbkWgRWUWcz5tgmjwbX4A9XTHTaYjP9Nq7JzPPTT
	 t2G/exnoLGVJTZy8nnZKNxm9B8Jwyp6v7H7IEYMI+MKggSZz1ACDWRgsSQNw/SgM0zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297158;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0U/PvA5WynrtVgONOVhb6/wtxNqthEQTTqafXBiHVeY=;
	b=ci0f38loGheZqlx7X31O+iMlTj4nuk8XSktgtKQrlR31IOfLbYtNcxhTt6Ilm9rzfi3a
	 Lb6phQFQY8dr0acOOS7GVPkRxvqDRNlvZB/sDIe5m/UbR+37toe8YVCBaXYZ56tjQiMzm
	 nEI2DJOlwsOba/nPHYR4hBJMiI5W1bOdaLgfXQjS9PFACc8bsRfZ30NqEQ8Kpd2WZztf9
	 rskMsIQWEujFpydqT7fajUGRpb8iLTHWMO05D97IsVxZSVwLI5DMKFYDj9XFssM7/PEO+
	 hojCG7krfrE1cx/3MwUVF9XUCSTmoGPiPyu/cZsc/ggQkJSBSyqA9V5XWyfTGVPKfag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H3iXvdZ8;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7EA606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 14:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H3iXvdZ8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=0U/PvA5WynrtVgONOVhb6/wtxNqthEQTTqafXBiHVeY=;
	b=H3iXvdZ82d2b4Z1NKeJQYeWVjlqczks8yYZ1K0hNv4rW/VSilVWnFwrtES5ILi
	czo8uDucAaj3Lr7ZUaUi7oS4ZpRdOgRa8LU5CieBLUmLLs7ReNoM1AauMrmMKwO9
	CDYF2OgwSy/9UmARO+WAy32F9xQzQJY3yA/sHNUc1SxVw=
Message-ID: <93b0a8bf-a363-4b08-b9da-cc3d0afa53f3@163.com>
Date: Sat, 26 Dec 2026 22:58:43 +0800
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
Subject: Re: [PATCH] exfat: skip same-block stream lookups in exfat_readdir()
To: Qijun Xie <xqjun0315@gmail.com>, linkinjeon@kernel.org,
 sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org
References: <20261226065325.379610-1-xqjun0315@gmail.com>
From: Chi Zhiling <chizhiling@163.com>
In-Reply-To: <20261226065325.379610-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PigvCgAXBzIj1i9rSCwHOQ--.29767S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrWUXFy7Xr4DAr13KF15urg_yoW5JFy8pr
	WYg3W5KrWxJry3ur1xG3WIqa4I93yrW3W5GrWUGryUurs3Gw4S9ryxKFWjqry7u393ur1I
	vFWUKF1DuwnxWFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDcTQUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC2wNkAmsv1iP8cAAA3D

On 12/26/26 2:53 PM, Qijun Xie wrote:
> Commit 6b151eb5df78 ("exfat: code cleanup for exfat_readdir()")
> stopped reading valid_size from the stream entry. After extracting
> the name, exfat_readdir() still looks up the stream entry only to
> drop the buffer without using its contents.
> 
> When the two entries share a block, the file entry lookup has
> already checked the cluster bitmap and read that block. Skip the
> redundant location lookup and buffer acquisition in this case.
> 
> Keep the lookup when the stream entry starts a block. This preserves
> the bitmap check when crossing a cluster boundary and the readahead
> at page boundaries. The entry set validation is unchanged.
> 
> Made with an AI coding assistant, reviewed by the submitter.
> 
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
> ---
> Tested on x86-64 under QEMU with lockdep, using 512-byte to 4 KiB
> sectors and 512-byte to 32 KiB clusters. Checked getdents64() names,
> types and offsets, including seeks around block and cluster boundaries.
> 
> With temporary instrumentation, one scan of 512 short names on a
> volume with 512-byte sectors and 4 KiB clusters made 32 calls to
> exfat_get_dentry() for stream entries instead of 514 (including two
> retries at buffer boundaries). The eight readahead calls targeted
> the same sectors. These are helper calls, not physical I/O counts.
> 
>   fs/exfat/dir.c | 11 +++++++----
>   1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/exfat/dir.c b/fs/exfat/dir.c
> index 46514b13be..1c9d9ce982 100644
> --- a/fs/exfat/dir.c
> +++ b/fs/exfat/dir.c
> @@ -140,12 +140,15 @@ static int exfat_readdir(struct inode *inode, loff_t *cpos, struct exfat_dir_ent
>   				dir_entry->namebuf.lfnbuf_len);
>   			brelse(bh);
>   
> -			ep = exfat_get_dentry(sb, &clu, i + 1, &bh);
> -			if (!ep)
> -				return -EIO;
> +			/* Keep the location check and readahead at block boundaries. */
> +			if (!exfat_block_offset(sb, exfat_dentries_to_bytes(i + 1))) {
> +				if (!exfat_get_dentry(sb, &clu, i + 1, &bh))
> +					return -EIO;
> +				brelse(bh);
> +			}
> +

The current version is fine with me:

Reviewed-by: Chi Zhiling <chizhiling@kylinos.cn>

I think this part of the code is worth some refactoring. I'll try to 
work on it when I have time. Of course, anyone else interested is 
welcome to take it on as well.

Thanks,

>   			dir_entry->entry = i;
>   			dir_entry->dir = clu;
> -			brelse(bh);
>   
>   			ei->hint_bmap.off = exfat_dentries_to_cluster(sbi, dentry);
>   			ei->hint_bmap.clu = clu.dir;


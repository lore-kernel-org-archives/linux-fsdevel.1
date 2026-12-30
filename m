Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595203;
	b=sUYc1nJepWl09Y5EG3YB4NrjOdZd4C0UlhvghN0M7QxwFJ1DWFTlJVRVxV5Sv0KSzLjR
	 dYrIKstihm3DYD6Jtr3G8ZdDI13HhcY7hk7ZGCVmtTh3Q1PbirMt2WmodsOg+4R+r9MRd
	 lnq910abbW7m+n2NEw3M6M2TmHJiqUAWE+spSAyyliZMkjkh0R18bkdNmtV726QzPad8p
	 mm7UsqacOOtpFgSP1wNaRjmAkRwwB8qXIthusaZQmFgzzAVsUgL4T1zWB3VckDfJuNn7x
	 WCvi0Lor2ldZ/sKmoIEDaIygET2iwD3eSHR7aFWAyFb9Jq9CHANuddpocwQLJegwsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595203;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=j5zTYFX4q/+Ge8SuKiqW8cBvkjxYNsdHIIIa//j4slI=;
	b=zlbLCKcSyQGr0DYTUqwU+5p2ytuRO6bLRxZnVIfhiyqK0Cwmm+/zMlIgORIK+3UVVNty
	 2iDGPck0SND5kviaK31ABDsJxk2FHkgwa2RO/ii/zPPZvutEIJDrXYNosPNZBfN2/DOER
	 xsBXs1w8mEOrdew3SinGgXdnEBEhzZd/fDgUW2OGBXKinURfL3BiPVIyfe7Gep2iEXZpn
	 ocxcjLQy1qcRRANtlX7yFAarZxcfIDbRDo4cT8BTO+ja3gHQio++5BQzbLzHg6pyu0CLG
	 wxtv4dg98Pe6XALGVY0Dvl6KkCZOFOjcOyU+Urd5tKJ797vtJKu0RGS1smjyyaLAKPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UqXLn6TR;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB57606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 01:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UqXLn6TR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=j5zTYFX4q/+Ge8SuKiqW8cBvkjxYNsdHIIIa//j4slI=;
	b=UqXLn6TRenA6uj8yI1vwqa7MbLOFGQLmAjvGRyOM+5l93Q/HSGDCX+8u62aUFL
	QCNNnccav0KlnLhFuoecDV0Zg/TYBZATnxCSCHFvm34Y+vb3qPFZbkKE8pXzTL4v
	7Zem7TMCb3huuXimbTIvwL3HEqHK1bhiOAV3hDBhuDxVs=
Received: from [IPV6:2409:8900:18f3:3cfd:3398:ab5b:7164:e1a] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDHpBBkYjRrfgcMSQ--.62440S2;
	Wed, 30 Dec 2026 09:46:14 +0800 (CST)
Message-ID: <af74b8b6-e033-4365-b2e6-4399cf4c2ac1@163.com>
Date: Wed, 30 Dec 2026 09:46:12 +0800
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
Subject: Re: [PATCH v3 1/3] ntfs: take the runlist lock in the
 make_non_resident error path
To: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 liubaolin@kylinos.cn, zhongling0719@126.com
References: <20261229064620.1342428-1-zenghongling@kylinos.cn>
 <20261229064620.1342428-2-zenghongling@kylinos.cn>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261229064620.1342428-2-zenghongling@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDHpBBkYjRrfgcMSQ--.62440S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJry7Jw1fJr4UWry7trWrXwb_yoW8Cry8pa
	ya9rZxKw48XwsFgFnrtw4rW3WFvw1Sy34aqr45uw4xCrZaqa17Jry7trs5Wr1ftrWkXws5
	Xr4UWFW7Jay3XF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UTCJQUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gaZZGs0Yma-sAAA3F



在 2026/12/29 14:46, Hongling Zeng 写道:
> The error path of __ntfs_attr_make_non_resident() stores NULL in
> ni->runlist.rl once its lock section is over.  The attribute is still
> resident on that path and nothing was installed yet, so no reader is
> looking at that array, but the store replaces it all the same.

Hi Hongling,
    Since nothing was installed, the store could just go.  The function
returns -EINVAL at the top for a non-resident attribute, the only
assignment to ni->runlist.rl is the one before "return 0", and no goto
follows it, so on every path that reaches err_out the pointer is NULL
already:
  err_out:
  	if (ctx)
  		ntfs_attr_put_search_ctx(ctx);
  	if (m)
  		unmap_mft_record(base_ni);
-	ni->runlist.rl = NULL;

  	if (err == -EINVAL)

    That would make the lock here unnecessary, keep the counter from being
bumped on a path where nothing changed, and drop the hunk at this place
from 2/3 as well.
    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

> 
> The next patches count runlist changes under the runlist lock, and the
> count is only usable if every replacement takes the lock, so take it
> where the store is, the way ntfs_non_resident_attr_shrink() already
> wraps ntfs_attr_make_resident().
> 
> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
> ---
>   fs/ntfs/attrib.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index c9e5e06a3fc7..873f78a0efa1 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -2370,7 +2370,9 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
>   		ntfs_attr_put_search_ctx(ctx);
>   	if (m)
>   		unmap_mft_record(base_ni);
> +	down_write(&ni->runlist.lock);
>   	ni->runlist.rl = NULL;
> +	up_write(&ni->runlist.lock);
>   
>   	if (err == -EINVAL)
>   		err = -EIO;


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610754;
	b=pauuOaPg51IptUOCUPJ9BdZN49BE5x1kcmeFFff1draGd3xDBBzQ/PbrjOFnGLZBqFMs
	 +69dyuYGAXjPYiY3I/yF7WuAHII/Peck8FBCfxVbmBazCOppD5RnNwSNRhBkN/51JePSw
	 /2TkNsY+ePNDDvVKtidDuKVMxaUhyCFxO9clxISr1RGg2lgSAJMz/V3K2ZtttVEg+ob2D
	 vT6PL52MBebdo/mLttRMnGzITmjhWdPz9HRuslcHxFXSuK+ENIQmX0Bj1FefdDP4YfWg9
	 ADdUzSHq2xO6ngNlFvyQ0G8ZUW80d4A3FWrhIG2escl/Z1rRmPyrGr1yhq916nbH/hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610754;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:From:User-Agent:
	 MIME-Version:To:CC:Subject:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=RZOcP/yyKs0fMR4Ttp5V7ddOKDifgM/Xv4QxAaULlFo=;
	b=k0XmWR+2oFNFu0Mle6T2qpgX4QSR5UMdMdykyTLIJ6ZLAWST8nrZth+WY9JSSM7MQZSv
	 HokM23LLWbqZHD23s6i1JJ8+zue8YWB5SzC2nP4mzEaD6dZ8XHIVc0FR5hBbJOg7l/Y90
	 2bhFHmOzEV0twF3srU0TPJcF564GQl0OEnahid4Fbeexh75TX/jWdBUTgpz8ZsuNC0HKx
	 aELR0Q72r36fKXhas2WrHwcAQ8ttbXERyZ8tpzb4InaJ9Qer3Go94mldbVOqiuerDptKS
	 rHNxNx0pkdcAX4Yn5qxNjDmdTWZBaYVPL1iDp9V2tc1rS4lsujnhgNSZg3U3pnxsRZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Rb1ScBN8;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33630606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 06:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33630606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Rb1ScBN8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=Message-ID:Date:From:MIME-Version:To:Subject:
	Content-Type; bh=RZOcP/yyKs0fMR4Ttp5V7ddOKDifgM/Xv4QxAaULlFo=;
	b=Rb1ScBN8Equx+Z4CTwIDkMWj4nUs2JJ1JdOS3UD4Xx6Kzy91Q7ovO9erYRDOfq
	RwwDmx7bxRzdnpK1vFp+BS9U5uYYf1sNlpf8xS1vIeXnZsEk0CEF8f1kSvH+kiSS
	xN/vSU1VHLGs3fKe15MXBANFbQe9ZemtW4a8kWOOwhjuo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnD88bnzRrbAusFg--.7050S2;
	Wed, 30 Dec 2026 14:05:16 +0800 (CST)
Message-ID: <6B349EFC.6080603@126.com>
Date: Wed, 30 Dec 2026 14:04:44 +0800
From: Hongling Zeng <zhongling0719@126.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:31.0) Gecko/20100101 Thunderbird/31.2.0
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: liubaolin <liubaolin12138@163.com>, 
 Hongling Zeng <zenghongling@kylinos.cn>,
 linkinjeon@kernel.org, hyc.lee@gmail.com
CC: ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 liubaolin@kylinos.cn
Subject: Re: [PATCH v3 1/3] ntfs: take the runlist lock in the make_non_resident
 error path
References: <20261229064620.1342428-1-zenghongling@kylinos.cn> <20261229064620.1342428-2-zenghongling@kylinos.cn> <af74b8b6-e033-4365-b2e6-4399cf4c2ac1@163.com>
In-Reply-To: <af74b8b6-e033-4365-b2e6-4399cf4c2ac1@163.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnD88bnzRrbAusFg--.7050S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJry8Zw45Zw47WFy5Wry8Krg_yoW8ZF45p3
	y29FZxKw40qwsFgFnrt3yru3WFvw1Sy34jqr45uw4xCrZ0qay7JFy7tr1F9w1SyrW8XwsY
	qr4UWFZxAFW3ZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-3kAUUUUU=
X-CM-SenderInfo: x2kr0wpolqwiqxrzqiyswou0bp/xtbBrhzWp2s0nxzPMwAA3j


在 2026年12月30日 09:46, liubaolin 写道:
>
>
> 在 2026/12/29 14:46, Hongling Zeng 写道:
>> The error path of __ntfs_attr_make_non_resident() stores NULL in
>> ni->runlist.rl once its lock section is over.  The attribute is still
>> resident on that path and nothing was installed yet, so no reader is
>> looking at that array, but the store replaces it all the same.
>
> Hi Hongling,
>    Since nothing was installed, the store could just go.  The function
> returns -EINVAL at the top for a non-resident attribute, the only
> assignment to ni->runlist.rl is the one before "return 0", and no goto
> follows it, so on every path that reaches err_out the pointer is NULL
> already:
>  err_out:
>      if (ctx)
>          ntfs_attr_put_search_ctx(ctx);
>      if (m)
>          unmap_mft_record(base_ni);
> -    ni->runlist.rl = NULL;
>
>      if (err == -EINVAL)
>
>    That would make the lock here unnecessary, keep the counter from being
> bumped on a path where nothing changed, and drop the hunk at this place
> from 2/3 as well.
>    What do you think? Looking forward to your opinion.
>
> Thanks,
> Baolin.
>
Agreed, thanks for look at this, I will send v4.
>>
>> The next patches count runlist changes under the runlist lock, and the
>> count is only usable if every replacement takes the lock, so take it
>> where the store is, the way ntfs_non_resident_attr_shrink() already
>> wraps ntfs_attr_make_resident().
>>
>> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
>> ---
>>   fs/ntfs/attrib.c | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
>> index c9e5e06a3fc7..873f78a0efa1 100644
>> --- a/fs/ntfs/attrib.c
>> +++ b/fs/ntfs/attrib.c
>> @@ -2370,7 +2370,9 @@ static int __ntfs_attr_make_non_resident(struct 
>> ntfs_inode *ni, const u32 data_s
>>           ntfs_attr_put_search_ctx(ctx);
>>       if (m)
>>           unmap_mft_record(base_ni);
>> +    down_write(&ni->runlist.lock);
>>       ni->runlist.rl = NULL;
>> +    up_write(&ni->runlist.lock);
>>         if (err == -EINVAL)
>>           err = -EIO;


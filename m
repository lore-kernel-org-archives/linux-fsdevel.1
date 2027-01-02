Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872775;
	b=NgEEd5u9MVJrZnTm0L4ZQghxnYSQ5T3IW9nU+5nxTStSd5RMjoU40RuCVvrbf5ZfXPh1
	 L/AowR/JdmkVxCq0kzQPreiFKANZK6fVq/6PbZzhl97v8f6GgWDjhYVPqwn02z4LwZv2B
	 ejBlF6Z6AkIdOK+SerNPPvjDJtiNVkhOOc1DTHJn1aAYkbQ+D9MfP5LH18+ULEAeIt4Ta
	 nJj1uo+Ax/Njl2abG5+p2KZu8575M/ZMHpfg9pE6k6pozkEF1qJgVtDJTFpdRO6C36pWw
	 YE/ozzNhHiAs3SFNY4HYt3wdne3eHyQy2KnOXBvwGD/MfL752NHJC7+M0taIhS+0QTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872775;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EK8ymxfY0K/1M/JyoTKeT6q/I+KoGrqWRlaBJXlROOE=;
	b=LNDsnIsK1fvZCeg5fmYRU1VGekDJcCUiMorFbGyj2NAwDcv8N+hT7xkr5k4kRElGSXQD
	 nnn5fim2W6pnLGzzQUwigtRjV63hKexBkhgMRgT/VA43l56YO2tCzlLNVHfN2xNny7Pf/
	 vnSFN8vTo4zuSE1L++RtcAtHEkoFwoj1ilrLnp5DxaR9W4NrzRnbDY4LrvlCQRXI6FTvs
	 ywQ4nUhtKGX38NrBTyDZYKJGG4oDYaO1hRcwtv9/71iGURv/AohcMxuwsHrKfn5x7N3ve
	 586v4Od0Ly5fKLE84pAiVy8+soiN72yqtQHSxGcpRnam9S+NH+Cw3k96ogtfHU8+gUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lMXCH5uv;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D6D606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat,  2 Jan 2027 06:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lMXCH5uv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=EK8ymxfY0K/1M/JyoTKeT6q/I+KoGrqWRlaBJXlROOE=;
	b=lMXCH5uvQtXgfy+c00tOK+ZtAyVi9LmAIR3UrwB2HKfSFMJiAhe18me0uXrqTm
	MhVsFoVQ7Ht7asCclVc2f1KFYimcpqknjaUp2vYRGZTtNgTJS2HfN7evSpKhHZTY
	PdofOA0hiHIwDnwm/pqAok3MWKlmdcZHLJkE8A4PVF1QQ=
Message-ID: <1ae08658-62bc-409d-99d2-ae73a7e4b20e@163.com>
Date: Sat, 2 Jan 2027 14:52:11 +0800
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
To: Qijun Xie <xqjun0315@gmail.com>
Cc: linkinjeon@kernel.org, sj1557.seo@samsung.com, yuezhang.mo@sony.com,
 exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, hch@lst.de,
 preichl@redhat.com
References: <20261231010318.257832-1-xqjun0315@gmail.com>
 <ba81c951-8da6-4fa7-b1af-1b096fabe7a1@163.com>
 <c352b51c-6572-4157-8f71-72c8137728b1@163.com>
 <179880560033.951534.6783026256117838143@gmail.com>
From: Chi Zhiling <chizhiling@163.com>
In-Reply-To: <179880560033.951534.6783026256117838143@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wAX9RCbnjhr4IraSw--.34189S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFWkXrWrur4DXr1furW8Xrb_yoW8XFW5pF
	WSqwsrJrykWF13Za4xXa1rXa1Ykrs3WF1UZr4fWrnYyF98uF9FgF4kKFyYvw1Uurn5CF4U
	t3yY9ay5uFs8X37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRy7K-UUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC3B23VWs4np1XcwAA3X

On 1/1/2027 8:13 PM, Qijun Xie wrote:
> Hi Chi,
> 
>> When the VDL is not block-aligned, we could simply return byte-granular
>> mappings and set the FIEMAP_EXTENT_NOT_ALIGNED flag.
> 
> Thanks for the suggestion. I tried this and confirmed that v1 loses
> the boundary. With a 4 KiB block size and a valid data length of 4097
> bytes in an 8 MiB preallocated file, v1 reported the first 8192 bytes
> as written.
> 
> The prototype now returns [0, 4097) as mapped and [4097, 8388608) as
> unwritten. Both extents have FIEMAP_EXTENT_NOT_ALIGNED. In this
> contiguous file the second physical offset is exactly 4097 bytes past
> the first. I also checked a fragmented file and queries starting on
> either side of the split, including resuming at the VDL with room for
> only one extent.
> 
> I think FIEMAP is still useful here: SEEK_HOLE tells us where valid
> data ends, but not where the preallocated tail is on disk or whether
> it is fragmented. FIEMAP can report both without treating the tail as
> a hole.
> 
> To keep using iomap_fiemap(), I split the mapping at the VDL in exFAT
> and set NOT_ALIGNED in iomap_to_fiemap() when any of the exported
> offsets or the length is not block aligned. This would also flag such
> mappings from other iomap users. Does that division of work make sense
> to you, or would you prefer an explicit filesystem opt-in?

I think setting NOT_ALIGNED in iomap_to_fiemap is necessary, but this 
has a fairly broad impact, so you may need to ask the maintainers of 
other modules for their opinions.

Thansk,

> 
> Thanks,
> Qijun


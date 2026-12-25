Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187050;
	b=S9bXuDq2FCcBxbpV8rBSqMVJfesDaE8D914PZCG4psWrSDWab+DTHrMwRb1ekTKwNBjx
	 l9SH9LPLQrcg186fTbK6gQznhvlcRl38rs0Rl98TDICRpj0jVhPBi6pyTa8LvC5kHO8n+
	 RO3z6k0KZlj2ehH2LKlbS1m13mQXOlw2Q7x3hFwuSPhEEqomgEMmKxROYglOp6sNg+HAz
	 Jz+fW13aVFnWJNQFyTTOVLGMQ7q0w4s/gBAj/AMSsE8a8jC7ajcQHIxzYOwyr8Xs4TZt4
	 QzbaD36IIr+YkzhycDh8c3AARoE4LFb6BAaPRJbGOA1YeLZkOiFAyXwbGTqJb854w5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187050;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=2gOoKCjHYaIPep3hw0NLxnmQX00JFIXbtp//gWiMWQI=;
	b=4F2NRHKSoXlLHwQdPAe2m+Aa9N41XKaDx2VltIIbyIwGVrSSwmk23d/iMnZw4kfApFO9
	 KRECYvi/Ch6Xw4iMobI/QUDm3isrtlARxQjYm/QpM65J46rNuCKN6vMoG8BMIS23ch4+x
	 3KFa3bomys7ryPGddlLoiFD8/1+SLGAHXV2+/qp1jnfsQM4lKHdQrVd+Oz/F4L7S+CKKg
	 Favy45DzpmCHOuCE7PsWVtKxCFzQiS/spW/HcaVrShtUFc37LhZVknQfCJhHGmKCxbG5S
	 7qhNJKwalgTD1CxQqf04+FBujZ5KtwmygISFAvK148Z5dcQGM2Ms1Qkkjx8m9jzhV1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nfWfolG9;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7E8606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 08:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nfWfolG9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=2gOoKCjHYaIPep3hw0NLxnmQX00JFIXbtp//gWiMWQI=;
	b=nfWfolG94EsbWA/bUQvhOY5wwgAbNnEvLNfg/qQvGYb3lwkUxsMK2BG55CUu/K
	MrkZJ+MlfUStVXnpqtOl8C7bt+9MtKiEKl4w28cVEIFmebBocFTVkrhaUa7TqWaK
	27fM3aVAvJ2uU2Noq3H2iX2rc2b7gpxC2LySQI0FXbn74=
Received: from [IPV6:2409:8950:6ed:703:72fe:cbf9:848d:f482] (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3P4AIKC5rZ+VKRg--.30420S2;
	Fri, 25 Dec 2026 16:23:37 +0800 (CST)
Message-ID: <2ca478ff-a2bc-418a-bb37-71889c30503f@163.com>
Date: Fri, 25 Dec 2026 16:23:36 +0800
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
Subject: Re: [PATCH 0/2] ntfs: refresh stale mappings across releases
To: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 liubaolin@kylinos.cn, zhongling0719@126.com
References: <20261223100126.2087574-1-zenghongling@kylinos.cn>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261223100126.2087574-1-zenghongling@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3P4AIKC5rZ+VKRg--.30420S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw18Aw4kJw47Jw1rWrWUCFg_yoW5Xw1DpF
	ZrKF45Kr4qyrs2yrnF9w1IqF1ru3yrK345Jw1jqrW2yrnYgr17tFW8K3WF9r4DCrWkXrWj
	qw4Y9a4UuFyqv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U-FxUUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6glyPWsuKAkaCwAA3Z



在 2026/12/23 18:01, Hongling Zeng 写道:
> ntfs_writeback_range() maps a range once and keeps using that mapping
> for the folios inside it, and ntfs_read_metadata_folio() accepts a folio
> as uptodate after a read mapped before a cluster release. Neither checks
> whether the clusters behind the mapping are still the attribute's own,
> so a release that runs while a pass is in flight can leave data being
> written to, or cached from, clusters the volume has already handed out.
> 
> 1/2 counts cluster releases on the volume and keeps that count with the
> cached mapping, so that writeback remaps instead of reusing a stale one.
> 2/2 uses the same count so that a metadata read which crossed a release
> is retried rather than left in the cache. The writeback side keeps the
> count in iomap->validity_cookie, which iomap reserves for this, and
> neither patch adds a lock.
> 
> Measured on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs: 60s
> of concurrent xattr, write and fallocate load released clusters 7551
> times, remapped 1868 writeback ranges that a release had invalidated,
> and retried 3073 metadata reads that crossed a release, none of them
> reaching the retry bound. No data was lost on re-read after dropping the

Hi Hongling,
    Thanks for the series.
    I would like to understand these two numbers a bit better. The count
  is volume-wide, so a release anywhere on the volume during a read or a
writeback pass leads to a remap or a retry, also when that release has
nothing to do with the folio at hand. So the 1868 remaps and 3073
retries include those cases as well. The shrink path I looked at also
truncates the page cache before it frees the clusters, and that waits
for writeback and for reads in flight.
    Which path frees the clusters of a folio that is still cached or
under writeback?
    If there is one, would it be an option to truncate the page
cache there before freeing, as the shrink path does?

    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

> page cache and there were no lockdep or BUG reports. Each patch applies
> and builds on its own on the current ntfs-next tip, and both were
> compile-tested on x86_64 and um with W=1.
> 
> These two stand on their own. A third change, rolling back an attribute
> left extended by a failed lookup, builds on 5/5 of the size_lock series,
> so it goes out once that series is merged.
> 
> Hongling Zeng (2):
>    ntfs: don't reuse a cached writeback mapping across releases
>    ntfs: retry a metadata folio read that crossed a release
> 
>   fs/ntfs/aops.c     | 14 ++++++++++++++
>   fs/ntfs/iomap.c    |  7 ++++++-
>   fs/ntfs/lcnalloc.c |  4 ++++
>   fs/ntfs/mft.c      |  1 +
>   fs/ntfs/volume.h   |  3 +++
>   5 files changed, 28 insertions(+), 1 deletion(-)
> 
> 
> base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244


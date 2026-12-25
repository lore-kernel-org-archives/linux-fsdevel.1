Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194242;
	b=5aTw9znP5a23KBaSl8PmkwwATfImEgKPmvEnNN5cS6LPk0dGdDJaBoAHnk6M0JFfuZ7H
	 8PmPaM61wQNWu2tug+7qxQGkTpzUjkczYnt1dgfsCvoJUYPvXyiCayIbRjp3BewA2aLkR
	 AQ+eTgnOlHVZ4cGbBTh1wuBfPpTJC9is8Qre+bKFvAyrmL8zDbVCs299MMlhLmk5cQQmb
	 6/bi+859QxboJ5Su445jgf8vIoPz4n6PQ7RdaqYDqyYruAjrZduG11hgJ2rvMdNwdbMp9
	 6isi2nRlXaRPowlpbUmT6WFQY9seZvXkY0I33eF7DbUetlpzXj2zHzbuaQfl7zTD3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194242;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:From:User-Agent:
	 MIME-Version:To:CC:Subject:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=TqUGDfafNAn0V4uOIMRgpuMLnbQJ8bj/l2Fr/uDDaZY=;
	b=beJx9g2SquHc78u6AxCJWhBV+8dEtP8DRdKlhj1pq7WTZ0JL5cst2oRIABfmdjS8g2Ep
	 Z0rb6PZXK/cTK8rQXBInkjd5fXPN6wjb7IkXzQrXNg71IeSAPVEhjTv4dp6MsUl7I9WNf
	 5MCnOd9VuGutnPXi6Lmtk9EGMvQiEbNNSSY1PPW9FElGLkYC91Ek+LS7sVP0Neg6iX3lS
	 Z1ZA6foZ408KcvDCYiEe4DaIrxqxY44nwcK9GCE2o1eEITdMZtt1WCBxJFduUsFZ1cASE
	 YbRXbFeeG2KsCVU4I4xQQ+9QhR1jRW4GVasxcN+7R5xcJtJClijJfX722s2dMvZpOFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=aEwwyP2k;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8B1606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 10:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=aEwwyP2k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=Message-ID:Date:From:MIME-Version:To:Subject:
	Content-Type; bh=TqUGDfafNAn0V4uOIMRgpuMLnbQJ8bj/l2Fr/uDDaZY=;
	b=aEwwyP2kHb6N9MmygUgWnR3zputJS7UqAufrP3Fa8BJMAfPwriby7+mA5N6sYJ
	jS4bofV0QVVIR0B0ElCo6bNhSeX2q6fWJ4cxGzl91QHXhc0uDSaFAIx3KbTr3dQC
	072Z+oC2Do3UqZgs8ceBCoFRka0ZaBhbcqVXwUz2/NBFY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDn77EhRC5rdf2xCg--.60548S2;
	Fri, 25 Dec 2026 18:23:29 +0800 (CST)
Message-ID: <6B2E43F3.902@126.com>
Date: Fri, 25 Dec 2026 18:22:43 +0800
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
Subject: Re: [PATCH 0/2] ntfs: refresh stale mappings across releases
References: <20261223100126.2087574-1-zenghongling@kylinos.cn> <2ca478ff-a2bc-418a-bb37-71889c30503f@163.com>
In-Reply-To: <2ca478ff-a2bc-418a-bb37-71889c30503f@163.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDn77EhRC5rdf2xCg--.60548S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF1kAFW3JrWfXryDWrW7Jwb_yoWrXFyUpF
	ZrKFs8Kr4DGrs2vrnFk3WFqFyrC34rG3W5Gw1jqrW2yws8Cr1xJFWUK3WY9r4DCrWkGrWj
	vw4Y9345uF90vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-3kAUUUUU=
X-CM-SenderInfo: x2kr0wpolqwiqxrzqiyswou0bp/xtbBrwF-UGsuRCGhnQAA3d


在 2026年12月25日 16:23, liubaolin 写道:
>
>
> 在 2026/12/23 18:01, Hongling Zeng 写道:
>> ntfs_writeback_range() maps a range once and keeps using that mapping
>> for the folios inside it, and ntfs_read_metadata_folio() accepts a folio
>> as uptodate after a read mapped before a cluster release. Neither checks
>> whether the clusters behind the mapping are still the attribute's own,
>> so a release that runs while a pass is in flight can leave data being
>> written to, or cached from, clusters the volume has already handed out.
>>
>> 1/2 counts cluster releases on the volume and keeps that count with the
>> cached mapping, so that writeback remaps instead of reusing a stale one.
>> 2/2 uses the same count so that a metadata read which crossed a release
>> is retried rather than left in the cache. The writeback side keeps the
>> count in iomap->validity_cookie, which iomap reserves for this, and
>> neither patch adds a lock.
>>
>> Measured on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs: 60s
>> of concurrent xattr, write and fallocate load released clusters 7551
>> times, remapped 1868 writeback ranges that a release had invalidated,
>> and retried 3073 metadata reads that crossed a release, none of them
>> reaching the retry bound. No data was lost on re-read after dropping the
>
> Hi Hongling,
>    Thanks for the series.
>    I would like to understand these two numbers a bit better. The count
>  is volume-wide, so a release anywhere on the volume during a read or a
> writeback pass leads to a remap or a retry, also when that release has
> nothing to do with the folio at hand. So the 1868 remaps and 3073
> retries include those cases as well. The shrink path I looked at also
> truncates the page cache before it frees the clusters, and that waits
> for writeback and for reads in flight.
>    Which path frees the clusters of a folio that is still cached or
> under writeback?
>    If there is one, would it be an option to truncate the page
> cache there before freeing, as the shrink path does?
>
>    What do you think? Looking forward to your opinion.
>
> Thanks,
> Baolin.
>
You are right about 2/2 and I am dropping it. ntfs_readahead() never
looks at the count, and the index and $MFT reads are served by readahead,
so they take the folio on the lockless path and never reach the check.
Clearing the folio and reading it again does not work either, because
iomap keeps uptodate per block in folio->private and the second read
submits no bio.

The counter is in the runlist now. On a load of concurrent xattr, write
and fallocate it forced 740 remaps out of 87818, every one of them with
folios dirty or under writeback beyond the cached offset, 646 from a
buffered write turning a hole into real clusters in
__ntfs_write_iomap_begin and 94 from ntfs_non_resident_attr_expand.
Shrink is not among them, as you found.

Neither path hands clusters back, so it is the mapping that went stale and
not the data, and the folios hold a write that has not reached the disk.
Where clusters are given back, in truncate and punch hole.

v2 is two patches, a helper for the runlist replacements and then the
counter with its user.

Thanks,
Hongling

>> page cache and there were no lockdep or BUG reports. Each patch applies
>> and builds on its own on the current ntfs-next tip, and both were
>> compile-tested on x86_64 and um with W=1.
>>
>> These two stand on their own. A third change, rolling back an attribute
>> left extended by a failed lookup, builds on 5/5 of the size_lock series,
>> so it goes out once that series is merged.
>>
>> Hongling Zeng (2):
>>    ntfs: don't reuse a cached writeback mapping across releases
>>    ntfs: retry a metadata folio read that crossed a release
>>
>>   fs/ntfs/aops.c     | 14 ++++++++++++++
>>   fs/ntfs/iomap.c    |  7 ++++++-
>>   fs/ntfs/lcnalloc.c |  4 ++++
>>   fs/ntfs/mft.c      |  1 +
>>   fs/ntfs/volume.h   |  3 +++
>>   5 files changed, 28 insertions(+), 1 deletion(-)
>>
>>
>> base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244


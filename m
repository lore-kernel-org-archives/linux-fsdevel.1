Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006569;
	b=3BsfnmY/hC341R+rGQiZUwYskO+TnauM5gREKp92rGnqfKI3PbmLQX2e6r5oD/wHeVX3
	 hj/jKOJsShsWMUtScB1ZJWYZzufT2Yv06aKyhcAJn005ILeMC9XL6o1q6fx6IJSAgkXd0
	 LacPdj/QORLTxpHBjmayOzHsLBUxBqGRXiT7x6I26psGiTvE4co14e8pwu5m7/BNgC+4M
	 rnVcx0uOZGhz6wHVIabp//ZeaF7tdKADCVm6k/HoUms5NIkVVgECZp8WA8vfjmzDdO4jf
	 KhTyCgqeKxq8uBcJKc3dZPC6Lwm+IBPWQ23+ZpvBKlNbWucy3fv5eb0DNNh0d/6LULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006569;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:From:User-Agent:
	 MIME-Version:To:CC:Subject:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=x4RiHKkRHhH1cl9Atd5ZSlVLzgKG82PofVW2iJBJmmE=;
	b=WwJNezDZcWjeeXuULwoIRiM0S9WgAuRfjJ64exIfIG+yaeSXNvuQezH1DQpvJBZjRqdh
	 2oeG12vRJO63XjMKKLs1syFJNJFwWoC2gSgdYrXj+9gCu3Nuogba/V0exSVt3SJfFNpJB
	 o/EZhMrlk4PSJNKBRG/vZMZloB0mz8jXojnGl4ij0jyV05rdtsKEYrsuKbOEHItVq3U4o
	 4mT4+g08k4vy0yh7eZ7mmIA/Ddu5dPxkGTkybK8jfxroYUnDMrlL3P/RZ5O/Q7vkfX2Bk
	 cewxdrgxy2/zrmr1PGJ4oOTITBLjNmAhzkyUhdVwDG8qA/I/o+8m6ZmawVQm7lgImjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=WX70stsv;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA545606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 06:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA545606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=WX70stsv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=Message-ID:Date:From:MIME-Version:To:Subject:
	Content-Type; bh=x4RiHKkRHhH1cl9Atd5ZSlVLzgKG82PofVW2iJBJmmE=;
	b=WX70stsvT4igheB2r3xpOiWLIY6tcTd7SleG+AF4VCyRjP/PlLmB95C6t+nYNT
	wvsk4b0h9Aorqno71gCGXoGkVGyZDP7PdgZwGyhAy+1x9bz3MedwKmgFp1Qxh/Um
	8w3eBXBqBbnCp/e7N0vMOeSvtw9ozsNEa9L9ULYiUiUwQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PykvCgD3X70AZytrJGtCFw--.28934S2;
	Wed, 23 Dec 2026 14:15:28 +0800 (CST)
Message-ID: <6B2B66E0.3000001@126.com>
Date: Wed, 23 Dec 2026 14:14:56 +0800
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
To: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org, 
 hyc.lee@gmail.com
CC: ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 liubaolin@kylinos.cn
Subject: Re: [PATCH v14 0/6] ntfs: synchronize the in-memory size handling
References: <20261223040018.1875121-1-zenghongling@kylinos.cn>
In-Reply-To: <20261223040018.1875121-1-zenghongling@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PykvCgD3X70AZytrJGtCFw--.28934S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKryxAry7CFWxGFWrJryUGFg_yoWxurWfpF
	ZIgrn8tr1qy3yI9rnxtr48X3WFkws5Jr15GFy3tF1xA34DWr1xXFyfK34FqrWDCrZ2qayD
	trs8W3s7CF98AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbiSdUUUUU=
X-CM-SenderInfo: x2kr0wpolqwiqxrzqiyswou0bp/xtbBrgB-UGsrZwC07gAA38

Hi all:
     I am dropping v14, please do not review it further. Sorry for the 
number
of revisions.

1/6 is not ready and it is not a wording problem. Freeing the clusters
of an attribute while its page cache is in use is not excluded by
anything: on UML with PROVE_LOCKING, 60s of concurrent xattr, write and
fallocate load put a cluster release inside an in-flight metadata read
3658 times. The folio that read leaves behind is then backed by clusters
that are gone. Each revision so far has answered one such window with
another check, which only moved it.

So I will post the writeback and metadata-read exclusion first, and 1/6
after it. The rest comes back as a series of five: 2/6, 4/6 and 5/6
unchanged, 3/6 without its ntfs_enlarge_attribute() hunks, and the trim
refactor from 6/6. They build with W=1 on x86_64 and um without new
warnings, checkpatch reports no errors or warnings, and they ran on UML
with no lockdep or BUG reports and no data lost on re-read.

Thanks,
Hongling

在 2026年12月23日 12:00, Hongling Zeng 写道:
> The in-memory size fields of an ntfs inode - data_size,
> initialized_size, allocated_size and the compressed size - are meant to
> be protected by size_lock, but the iomap readers and the runtime
> writers reach them without the lock in several paths, and the mmap
> write fault path extends initialized_size without the MFT record lock
> every other caller of ntfs_attr_set_initialized_size() holds.
>
> The first patch fixes a bug found while auditing those paths: a failed
> write leaves the attribute extended. The next four close the races: the
> iomap paths take a coherent snapshot of initialized_size, the writers
> publish the sizes under size_lock, the fault path is serialized with the
> MFT record lock, and the mmap prepare path reads initialized_size under
> the size lock. The last patch extracts the size trim that the two
> write-path rollbacks share, without changing behaviour.
>
> On an internal attribute the rollback still races the page cache: a writer
> can dirty a folio in the range that is dropped or freed, a reader can fill
> it again before the clusters go away, and a writeback pass can keep using
> an extent it mapped before the free. The attribute paths take no lock that
> excludes the other users of that mapping, unlike the file paths, which take
> the mapping invalidate lock across their size updates. Giving the attribute
> paths the same exclusion is a separate change and is not attempted here.
>
> This series is based on ntfs-next.
>
> Tested on UML with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP on 2 CPUs: no
> lockdep or BUG reports, and no data lost on re-read after dropping the
> page cache, with and without fault injection. The rollback was also
> driven with the attribute lookup failed on purpose, and gives up on the
> trim when the page cache of the attribute is still busy. Named streams
> were driven through NTFS_IOC_STREAM_WRITE: the size came back on every
> failed write and no folio was left over the freed clusters. Compile-tested
> on x86_64 and um with W=1.
>
> Changes in v14:
>
> - 1/6: use truncate_inode_pages() for the drop.  The range form computed
>    (LLONG_MAX + 1) >> PAGE_SHIFT for the last index, which is 0 once pgoff_t
>    is 32 bits, so nothing was dropped there.
>
> - 1/6: skip the writeback check for a named stream.  The stream ioctl holds
>    the inode lock and the mapping invalidate lock across the write, so no
>    other thread is on that mapping and the second truncate pass waits for
>    the folios it drops; the check only made the rollback give up on every
>    non-empty stream.  The i_size restore added in v13 goes with it.
>    (sashiko)
>
> - 6/6: drop the clause saying that an internal attribute keeps its folios,
>    which 1/6 changed.  (sashiko)
>
> Changes in v13:
>
> - 1/6: drop the page cache at or past the size to keep before freeing the
>    clusters, so a folio filled before the shrink is not read back once its
>    clusters have been handed to someone else, and let i_size follow
>    data_size when the rollback gives up on a named stream.
>
> Changes in v12:
>
> - 1/6: gate the trim on the page cache.  Writeback maps a range under
>    mrec_lock but submits the bio after releasing it, so a cluster the trim
>    frees can be under I/O when the drain returns.  Take the record lock
>    first, and skip the trim when filemap_range_has_writeback() finds a
>    dirty, locked or writeback folio at or past the size to keep.  Shorten
>    the comment to match.  (sashiko)
>
> - 2/6: init the two initialized_size snapshots to zero.  Both are
>    assigned on every path that reads them, but gcc cannot see it through
>    container_of() and warns under W=2.  (sashiko)
>
> - 3/6 to 6/6: no change, patch-id verified against v11.
>
> Changes in v11:
>
> - 1/6: no code change.  Correct the locking rationale: the rollback is
>    entered with the attribute inode's mrec_lock released, and callers such
>    as ntfs_setxattr() do hold the base inode's record lock across the
>    write, which writeback of an internal attribute does not take, while
>    the resident read and write paths, which do take it with a folio
>    locked, cannot be on this attribute while it stays non-resident under
>    that lock.
>
> - 3/6: ntfs_enlarge_attribute() dropped the second read of
>    initialized_size and the test on it.  The grow in between moves
>    allocated_size and data_size only, and the record lock the caller
>    holds across the call excludes the other writers, so the test could
>    not have been false.  (Baolin Liu)
>
> - Rebased onto the current ntfs-next tip, three commits in, one of them
>    rewriting the synchronous attribute write next to the code added here.
>    No other change.
>
> Changes in v10:
>
> - 1/6: fix the reason given in the locking comment.  It is the writeback
>    path that locks a folio before ni->mrec_lock; the resident readers are
>    not an example on a path already limited to non-resident attributes.
>
> - 2/6: take the snapshot of initialized_size only when the head-cluster
>    condition reads it, so that an aligned write, which is the common case,
>    does not take size_lock twice back to back.  Both write paths had the
>    same redundant acquisition.
>
>
> Hongling Zeng (6):
>    ntfs: roll back the size update when the attribute lookup fails
>    ntfs: read initialized_size under size_lock in the iomap paths
>    ntfs: update the in-memory sizes under the size lock
>    ntfs: serialize the mmap write fault initialized size update
>    ntfs: read initialized_size under size_lock in the mmap prepare path
>    ntfs: share the size trim between the write path rollbacks
>
>   fs/ntfs/aops.c   |  13 +++-
>   fs/ntfs/attrib.c | 107 +++++++++++++++++++++++++++------
>   fs/ntfs/attrib.h |   3 +-
>   fs/ntfs/ea.c     |   3 +
>   fs/ntfs/file.c   |  32 +++++-----
>   fs/ntfs/index.c  |   5 ++
>   fs/ntfs/inode.c  | 153 +++++++++++++++++++++++++++++++++++++++++------
>   fs/ntfs/iomap.c  | 118 +++++++++++++++++++++++++++---------
>   8 files changed, 349 insertions(+), 85 deletions(-)
>
>
> base-commit: d2faffaa16da0376ba82dd6987be0056e8d28244


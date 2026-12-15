Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365571;
	b=j3IXDarc9+z1KbkETmCVO8lfNkG1k69FJtSUP8TTDu4C5xaEGDxVluZUAEsiZMHTMj27
	 BC8kqkjvJu5POJUhu7GenbpK4BeoNtSyVGWp2H3aQOYn2OgBBoCRq7eTNtA9M5ju7JJIR
	 jRiz67AW2q+zqu/7ln/NpJgUui0i5AbYIgnzCsxeiDStMpF2RhjJzwvBTQzLCSFVxRTVb
	 09B3aVUl+CGO6qgPr+36KLsG2FKE5bXITBy2BjiUFkUcJbTa3ZSjYS5/S5XAQkThMvWEz
	 4CKXvgjMxwWu1XzUW/byOiu+IBNz9Mgsyaq0UNyyWpMENbZ88pzweihpq0z4up1TZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365571;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Scanned-By;
	bh=uc7j3v6Pubq/Iwv4nckE9cqIUw74lyvX/h1rgSFmnE4=;
	b=kGGJ7+imXQrL8WLytro6woIG7j5PzN5Ryn4DgcRXfgcisGOohJEl0/15xQctXECSZzy2
	 sbRepUmvIatkNnR0GExy/7iIf0WYRPYMJE0oYAjIca10rJfohEXkuty09MsmstYUW7jWn
	 e4eFNLlkgp4hCehbDFPXHMf2ERQIzp+dYIP+3S/UsBj3/Sz+/Hyko1YQJC/KzRaUmWUIU
	 vyVVXe994obte2kSKJc1gUA0XLZfhB8HWsJgzwMd51yjeOfoevl5n62T+uhFJcH6nZgvl
	 daljgyMY250oZDcdDm/4h27kps9Hglo5jGDIN/1DsIBcPMQJRltFRPu69Kmfmuq8SDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d704Dz9N;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BB9606A322
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 20:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d704Dz9N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797365569;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uc7j3v6Pubq/Iwv4nckE9cqIUw74lyvX/h1rgSFmnE4=;
	b=d704Dz9NQEeGG3Es3P7hAjXK28TJEBzmQoHzd5ZfnyGMIj1zPHa03wAMlb02JMzCOINkgo
	rDMgV96osaEgnebCnfse86Y94bxivwqmpS3u/tmlgkUSrVBLLDcsD/c309ikDiTMqj3O92
	VmJrTo8msZZ0PGnxwUWrUaShVUsdNxs=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-329-ypKJD9z9PRy9RObnljYhDQ-1; Tue,
 15 Dec 2026 20:12:44 +0000
X-MC-Unique: ypKJD9z9PRy9RObnljYhDQ-1
X-Mimecast-MFC-AGG-ID: ypKJD9z9PRy9RObnljYhDQ_1797365563
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A79B4195609F;
	Tue, 15 Dec 2026 20:12:42 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C552E3000F09;
	Tue, 15 Dec 2026 20:12:40 +0000 (UTC)
Date: Tue, 15 Dec 2026 15:12:38 -0500
From: Brian Foster <bfoster@redhat.com>
To: =?utf-8?B?Tmd1eeG7hW4gVsSDbiBDYW8gTmd1ecOqbg==?= <nguyen@devguards.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Joanne Koong <joannelkoong@gmail.com>,
	Bernd Schubert <bernd@bsbernd.com>,
	"guangming.zhao" <giveme.gulu@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] fuse: drop stale page cache refilled during a
 write-through write
Message-ID: <ayGfNiyHVAg4TnYK@bfoster>
References: <Eq05cu9EzQ3dZTBObjuspshYMltxDEZU6M9Q@devguards.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <Eq05cu9EzQ3dZTBObjuspshYMltxDEZU6M9Q@devguards.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On Tue, Dec 15, 2026 at 01:07:11PM +0700, Nguyễn Văn Cao Nguyên wrote:
> In write-through mode fuse_fill_write_pages() unlocks every uptodate
> folio before fuse_send_write_pages() sends the WRITE (commit 4f06dd92b5d0
> ("fuse: fix write deadlock")).  If the folio is invalidated in that
> window, by an open answered without FOPEN_KEEP_CACHE or by an
> auto_inval_data mtime change, invalidate_inode_pages2() removes it even
> though the writer holds a reference.  A concurrent read then fetches the
> old data from the server, which does not have the WRITE yet, and caches
> it as uptodate.  It stays cached after write() returns, so later reads,
> through read() or a mapping, return data older than a completed write.
> 
> Once the WRITE has completed, invalidate its range again if any of its
> folios left the page cache meanwhile, as generic_file_direct_write() and
> fuse_direct_write_iter() do for read-ahead that raced with a write.  The
> common path costs one comparison per folio, and readers never wait for
> writers.
> 
> Written and tested with Claude Opus 5.5 (Anthropic).
> 
> Reported-by: guangming.zhao <giveme.gulu@gmail.com>
> Closes: https://lore.kernel.org/all/20251009110623.3115511-1-giveme.gulu@gmail.com/
> Fixes: 4f06dd92b5d0 ("fuse: fix write deadlock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nguyễn Văn Cao Nguyên <nguyen@devguards.com>
> ---
> This fixes the race of the October 2025 thread [1], which was discussed
> but not fixed: v7.4-rc7, fuse.git for-next and linux-next still have it.
> 
> Why not the approaches from the thread:
> 
> - Keeping the folios locked until the reply (the original patch): the
>   deadlock commit 4f06dd92b5d0 fixed, as Joanne pointed out.
> 
> - FUSE_I_MTIME_UNSTABLE, or a GETATTR reply flag saying whether to
>   invalidate (Miklos, 10 and 13 Oct): both remove the auto_inval_data
>   trigger only.  An open without FOPEN_KEEP_CACHE drops the folio in the
>   same window and is the default of libfuse's passthrough_ll: with
>   auto_inval_data off, opens alone give tens of thousands of stale reads
>   in 30 s (case D below).  The reply flag also needs read/write
>   exclusion, as noted in the thread, and is a protocol change every
>   server has to adopt, so it cannot go to stable.  Not invalidating on
>   our own mtime changes is still worth doing for performance, as a
>   separate change.
> 
> - Marking the folios writeback across the request (Miklos's test patch
>   of 14/15 Oct): it fixes the race too, but every invalidation of the
>   file then waits for the WRITE in flight.  In single 30 s runs of the
>   reproducer, its readers of case A did 29% fewer read() calls and 90%
>   fewer reads of the mapping than with this patch, and its openers of
>   case B 32% fewer opens (B's readers did 34% more reads); under fio
>   below it completed 6 to 11% fewer writes in each of five interleaved
>   rounds.  It also sets writeback state on folios that were never dirty,
>   which needs inode_attach_wb() and the writeback-may-deadlock-on-reclaim
>   flag on every fuse mapping.
> 

Miklos will probably have to chime in on whether there was some other
problem with that approach (the latest patch I see is here [1]), but
this seems like an odd point against. The way I look at it this puts the
folios in the most appropriate state to allow pagecache invalidation to
work as intended for writes in progress. I.e., any other filesystem will
similarly wait on writeback here and if there's overhead, whether it's
related to fuse, slow storage, etc., that's going to slow the operation
down.

Brian

[1] https://lore.kernel.org/all/CAJfpegsiREizDTio4gO=cBjJnaLQQNsmeKOC=tCR0p5fkjQfSg@mail.gmail.com/#t

> - Tracking the ranges of writes in flight and holding READs that overlap
>   them (the reporter, 10 Oct): the read/write exclusion above, with a
>   new structure to maintain.
> 
> Testing
> 
> Reproducer: a C program (writer, pread() readers, a reader of a shared
> mapping, threads that open and close the file) against libfuse 3.18.3's
> unmodified example/passthrough (A: attr_timeout=0, auto_inval_data) and
> example/passthrough_ll (B: default cache mode, opens without
> FOPEN_KEEP_CACHE; C: -o writeback, the control; D: as B with one line in
> lo_init() turning auto_inval_data off, so opens are the only trigger).
> A read is stale when it returns data older than a write that returned
> before the read started.  arm64 VM, 8 vCPUs, one 30 s run per case;
> 0.6 to 136 million reads of each kind per case.
> 
> Stale read() / stale reads of the mapping:
> 
>   case                   v7.4-rc7      +patch  +writeback marking
>   A passthrough          288 / 12496   0 / 0   0 / 0
>   B passthrough_ll       596 / 1354    0 / 0   0 / 0
>   C passthrough_ll -o wb 0 / 0         0 / 0   0 / 0
>   D B w/o auto_inval    65387 / 21446 0 / 0   (not run)
> 
>   case                   v6.12.122      +patch
>   A passthrough          2486 / 53465   0 / 0
>   B passthrough_ll       206417 / 90392 0 / 0
>   C passthrough_ll -o wb 0 / 0          0 / 0
>   D B w/o auto_inval    158498 / 59789 0 / 0
> 
> The patched v7.4-rc7 also ran A and B for 120 s each: no stale read in
> 11.0 million read() calls and 8.5 million reads of the mapping.
> 
> fstests: a new generic test (sent separately to fstests@) runs the same
> program; it fails on v7.4-rc7 and v6.12.122 and passes with the patch.
> The quick group on FSTYP=fuse with passthrough_ll gives the same results
> with and without the patch: 22 failures of 652 on v7.4-rc7, 21 on
> v6.12.122.
> 
> Cost (fio, passthrough_ll, one job doing 4 KiB random writes and four
> doing 4 KiB random reads of one 64 MiB file, 20 s, 5 interleaved runs,
> medians):
> 
>   v7.4-rc7             write IOPS  read IOPS  write p50  read p50
>   stock                21086       35425      41 us      86 us
>   +patch               21626       36347      42 us      87 us
>   +writeback marking   19865       36900      46 us      84 us
> 
> The patch costs nothing measurable here (run-to-run spread up to 15%).
> 
> Not tested: x86 (arm64 only), lockdep, writeback_cache beyond the
> control (case C), virtiofs, DAX.
> 
> Not covered: a refilled folio that a shared writable mapping dirtied
> before the new invalidation is laundered to the server, old bytes
> included, before it is dropped, and a launder failure or -EBUSY is
> ignored, as after a direct write.
> 
> Found while testing a FUSE daemon against a simulated fs/fuse.  The
> reproducer and the fstests test:
> https://github.com/nvcnvn/rock-solid/tree/main/spikes/fuse-notify-thread/upstream
> 
> [1] https://lore.kernel.org/all/20251009110623.3115511-1-giveme.gulu@gmail.com/
> ---
>  fs/fuse/file.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/fs/fuse/file.c b/fs/fuse/file.c
> index c64b2a8b5..95b6bb8f4 100644
> --- a/fs/fuse/file.c
> +++ b/fs/fuse/file.c
> @@ -1272,6 +1272,7 @@ static ssize_t fuse_send_write_pages(struct fuse_io_args *ia,
>  	struct file *file = iocb->ki_filp;
>  	struct fuse_file *ff = file->private_data;
>  	struct fuse_mount *fm = ff->fm;
> +	bool dropped = false;
>  	unsigned int i;
>  	int err;
>  
> @@ -1290,11 +1291,23 @@ static ssize_t fuse_send_write_pages(struct fuse_io_args *ia,
>  	for (i = 0; i < ap->num_folios; i++) {
>  		struct folio *folio = ap->folios[i];
>  
> +		if (READ_ONCE(folio->mapping) != inode->i_mapping)
> +			dropped = true;
>  		if (ia->write.folio_locked && (i == ap->num_folios - 1))
>  			folio_unlock(folio);
>  		folio_put(folio);
>  	}
>  
> +	/*
> +	 * fuse_fill_write_pages() left the uptodate folios unlocked.  If one
> +	 * was invalidated before the server had the new data, a read may have
> +	 * cached the old data in its place: invalidate the range again, as
> +	 * after a direct write.
> +	 */
> +	if (dropped)
> +		invalidate_inode_pages2_range(inode->i_mapping, pos >> PAGE_SHIFT,
> +					      (pos + count - 1) >> PAGE_SHIFT);
> +
>  	return err;
>  }
>  
> 
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261215-fuse-wt-stale-818d831bea2b
> 
> Best regards,
> --  
> Nguyễn Văn Cao Nguyên <nguyen@devguards.com>
> 
> 


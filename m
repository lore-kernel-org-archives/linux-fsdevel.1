Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221524;
	b=HaHjCGUi1r/pWBxw5LKN81e8Waf1PDrJowKs77S7HKGRuiSJGlLNMMnKOUmCQ3FSf9OO
	 zb6Xk9zZkHXfLMZncDYUkQrCFEDFyu8idmqbIV84ArsLXtHn1KIYa04NmUQKfSDIsOpZO
	 iX3Y+UWsDcCqLpB7Wi4TJd2e4L59KS7MZf/ICRepfsCogu2M3HzQq4YkvCr0NwHjXNgP3
	 57FSeuOgkTzrI2Hz3MgPEIWatnqZksYJ0lTYSZVMhsbrzyEc2YH03rg2PRVBh/9IC3w4L
	 /XzsxIyIbpmpZXXqvvtvwF/UFp3miyVGTKwmPqtxsJAzM9qVgkomZW2HzPp6ddzodJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221524;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YH1GTgYrowMgZTpSHZZYiSUqVfU/O8T6a/X5jB8OFos=;
	b=5dqO4ZrOlIrcUQW8TyLoGyZVnNpb/xcTUz5Ua67LyCs/G7D2x50MdWNl7TAyitwD7dCR
	 JS6tbSVvF1STNarL3tvzH5IxddovBBi9QuzHtYWblMb2GWR+Iom5fs+2wvisnBJ9242KN
	 cOjPaKYyvQrre5Q2hdD7u+Pb4ApWoPyCnWdYCEdl/oqc/Yay1WE/sGzehHyc8SmD04SII
	 KfuKiHkWMuYtuDf8iJVtFSGhwMpucn5BEwWwle/vb7IlxR6s6g6Cy/A0HsdwHGQg3LO4P
	 HKf5rksEPFa3pGPLWkzZaEbxi7oiwhh2WXNuMChxtH41Up0AnWyYwAdBOOBy0vFe75w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sJLCgBHq;
	arc=none smtp.remote-ip=95.215.58.212
Received: from mta1.migadu.com (out-212.mta1.migadu.com [95.215.58.212])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C505606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 14:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C505606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sJLCgBHq
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=762WJ5Js1QXCBon0iuRt6A27ZJKdp8J/riKNL+eUx+8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221521; v=1; x=1796826321;
 b=sJLCgBHq0iO0bZV7SUj9z/jCBZL7UgVVJ/7ACYUGYmHAUHG0PRLP2ITx0Xer214DtkJL/3q2
 XeYYFdw5Uy0BHZWJdEccdcJxLdDGOD6/xqQjdPe2D0dt9qVVtyPgU3/x1Q3wocj/MIsTdsgwgL5
 B/3oWDtN0oNqYWg3ATGncGtU=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f0d41061f7862f98;
	Wed, 02 Dec 2026 14:25:15 +0000
X-Mizu-Trace-ID: f0d41061f7862f98
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH 0/4] mm: drop folios under writeback on POSIX_FADV_DONTNEED
Date: Wed,  2 Dec 2026 06:24:35 -0800
Message-ID: <20261202142513.2951661-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

POSIX_FADV_DONTNEED starts writeback on the dirty folios in the range
without waiting for it, then invalidates what it can and skips folios
under writeback. With small folios most bios complete while DONTNEED is
still invalidating. With large folios on XFS a single bio can carry
hundreds of megabytes, none of which leaves writeback until all of it
completes, so DONTNEED right after writing a new 256 MiB file leaves all
of it cached.

This is affecting production workloads after a kernel upgrade that
started using large folios on XFS: an application that writes files
through a shared mapping, unmaps them and calls DONTNEED without syncing
now fills its memory limit with page cache that DONTNEED used to drop.

Patch 4 marks the unmapped dirty folios in the range dropbehind before
starting writeback, and the unmapped folios still under writeback after
it, so that writeback completion drops them as it does for RWF_DONTCACHE
writes. Only regular files on filesystems that support RWF_DONTCACHE are
marked, and not the folio extending past EOF, which an appender calling
DONTNEED after each write would have to read back.

Patches 1-3 fix dropbehind bugs that patch 4 makes easier to hit:

1. Migration does not copy PG_dropbehind, so WB_DONTCACHE_DIRTY leaks.
2. Lookups clear PG_dropbehind without the folio lock, racing with
   dirtying and cleaning, so WB_DONTCACHE_DIRTY drifts.
3. folio_end_dropbehind() can invalidate with interrupts disabled in a
   forced-threaded handler, as ext4 RWF_DONTCACHE overwrites did with
   threadirqs from v6.17 until commit 7d7c9c83c822.

Patches 1-3 are stable candidates.

With the series, new files and overwrites on XFS and ext4 were dropped within
a second of DONTNEED apart from the folio at EOF; without the series
most of them stayed cached.

Alternatives considered:
- fdatasync() before DONTNEED works, but blocks the caller and needs
  every application changed.
- Restoring the PG_reclaim that DONTNEED set on these folios until
  commit 5c211ba29deb ("mm: add and use find_lock_entries") only moves
  them to the tail of the inactive list, still cached and charged.
- Calling bio_complete_in_task() for every bio with a dropbehind folio
  would also catch folios marked after submission, but needs a pass
  over every write bio's folios before completing it.

Limitations:
- Folios already under writeback that complete in interrupt context
  stay cached.

base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f
 
Usama Arif (4):
  mm/migrate: preserve PG_dropbehind across folio migration
  mm/filemap: clear PG_dropbehind on lookup under the folio lock
  mm/filemap: don't drop dropbehind folios with interrupts disabled
  mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED

 mm/fadvise.c        | 60 +++++++++++++++++++++++++++++++++++++++++----
 mm/filemap.c        | 30 +++++++++++++++++------
 mm/internal.h       |  1 +
 mm/migrate.c        |  3 +++
 mm/page-writeback.c | 23 +++++++++++++++++
 5 files changed, 104 insertions(+), 13 deletions(-)

-- 
2.53.1-Meta


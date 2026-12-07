Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673541;
	b=uzJFNBaEzH4SU28woczGb0dWvWEG+qGwUnF2Wj8+ktVfULcdqmrjye/CZWLgTWCzojSr
	 g7C8vF1M/9Iqdx88UbBLBeGS/aQ54hzeI0+d8NW+7R//aHHLknuEBqcTRfsSV4v2RWyaz
	 mCC83EmPeffgh5O7P63cCQUpmKQYZeKr4UIS9btAI38HcllMUoexUJ0BccO3jNrkmrrPd
	 TieKC/db51UWmGKpeWaBCdCzs0t3PP8cfYhyuheUPtRyYb26aZIed4Zf6DIK61Tsd6jh5
	 gj3exdvkf8CnmObrbIn+/5JBQpGheATfGit89dpqgnSqcyszRqWF+qGEh7hdm7dYMxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673541;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LvolpUc+68opddgobXf2RaUx3qlpN+TZFmkq9AP+QLE=;
	b=aix0g+0JQZ7WUxhJECoM9gQxOR+6b06E9J1wzT3DsH6HdZNTb+qSAEuGq5wxfXUMuqk1
	 4ywMbsEvBcwR9GTBsPNLn1nE29i5fP7sAIYCAN7V1sTrZgrGZNKlPyUHTBao4Ja/0Jork
	 /XSaYnmh1rS1zy+GCYUcwht2g3xbg7bhHYqPellA78J0bc9vEBRICqiXI3fe08JBuUxyK
	 dhWJTH32rj5E1/EsCmtsi4yUin1eul5reZkCpTXyhWfQabcCv9I0yu4ekcdphZteTtgru
	 26MNIMU4/lXINWiGfP45/SV4M8y43LVKxqVBUJxAhqdoBeXiEmKKpZp6CC739lB3qiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ab9Ga9LX;
	arc=none smtp.remote-ip=95.215.58.13
Received: from mta1.migadu.com (out-13.mta1.migadu.com [95.215.58.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D713606A33C
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 19:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D713606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ab9Ga9LX
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NnENGE0KvxIE7+n4YywQmNiZsPNrH4aJ5cP85lfHKKw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796673538; v=1; x=1797278338;
 b=ab9Ga9LXx8kAU9J+5B1UtymWklseBgJiK5VnxmbFJsPDO1EClC0qgc8psTSPlyLTnBj852h/
 lXCiwU8Bl0380xBe82vFx9m9NN4uqZOB0qqGV00YSgvOixCgbmK3tPmengHBovsXiLtPbQewO2z
 s3ePFXeVY3B62JZkgcmHySHI=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 4e9c6e8421f82ab4;
	Mon, 07 Dec 2026 19:58:58 +0000
X-Mizu-Trace-ID: 4e9c6e8421f82ab4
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
Subject: [PATCH v2 0/3] mm: drop folios under writeback on POSIX_FADV_DONTNEED
Date: Mon,  7 Dec 2026 11:58:04 -0800
Message-ID: <20261207195856.2262491-1-usama.arif@linux.dev>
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

Patch 3 sets PG_dropbehind on the unmapped folios still under writeback
after the flush, so that writeback completion drops them as it does for
RWF_DONTCACHE writes. It marks only clean folios, under the i_pages
lock, so fadvise never touches WB_DONTCACHE_DIRTY. Only regular files on
filesystems that support RWF_DONTCACHE are marked, and not the folio
extending past EOF, which an appender calling DONTNEED after each write
would have to read back.

Patches 1-2 fix dropbehind bugs that patch 3 makes easier to hit, and
are for stable:

1. Lookups and filemap_end_dropbehind() clear PG_dropbehind on folios
   that are dirty or being dirtied, racing with dirtiers that set
   PG_dirty before accounting the folio, so WB_DONTCACHE_DIRTY drifts.
   They now clear it only on clean folios, under the i_pages lock.
2. folio_end_dropbehind() can invalidate with interrupts disabled in a
   forced-threaded handler, as RWF_DONTCACHE overwrites did with
   threadirqs on XFS in v6.15, and on ext4 from v6.17 until
   commit 7d7c9c83c822 ("ext4: complete dropbehind writeback in task
   context"). Folios marked by patch 3 would hit it again.

The migration fix from v1 is in mm/core.git migrate-7.5.misc as
commit 4ef0e9565d41 ("mm/migrate: preserve PG_dropbehind across folio
migration"). Patch 3 should go in after it: without it, migrating a
dirty dropbehind folio leaks WB_DONTCACHE_DIRTY, and patch 3 makes that
more likely.

Alternatives considered:
- fdatasync() before DONTNEED works, but blocks the caller and needs
  every application changed.
- Restoring the PG_reclaim that DONTNEED set on these folios until
  commit 5c211ba29deb ("mm: add and use find_lock_entries") only moves
  them to the tail of the inactive list, still cached and charged.
- Marking the dirty folios too, before the flush, as v1 did, lets
  overwrites complete in task context and be dropped, but a dirty folio
  can't be marked without racing with its accounting.

Limitations:
- Folios whose writeback completes in interrupt context, such as
  overwrites of allocated blocks, stay cached until they are next read
  or reclaimed.

Changes since v1: https://lore.kernel.org/all/20261202142513.2951661-1-usama.arif@linux.dev/
- Dropped v1 1/4, the migration fix, which David applied.
- Patch 1 (was 2/4): clear PG_dropbehind only on clean folios, under the
  i_pages lock, in filemap_end_dropbehind() too, as Jan Kara's race on
  v1 4/4 applies here as well, and move the lookup's part into a helper
  (Christoph Hellwig). Lookups no longer touch the counter, which also
  removes the 32-bit negation Sashiko reported, and a dirty dropbehind
  folio now stays marked when looked up. Dropped Jan's and Jeff's
  Reviewed-by as the patch has changed enough and I think should be
  reviewed again.
- Patch 2 (was 3/4): Fixes: fb7d3bc41493 instead of ae21c0c0ac56, as
  XFS overwrites hit this before ext4 supported RWF_DONTCACHE (Sashiko).
  Reworded the commit message, added Reviewed-by tags.
- Patch 3 (was 4/4): don't mark dirty folios before the flush, and mark
  the writeback ones only if clean, under the i_pages lock (Jan Kara).
  Reworded the XFS sentence (Christoph Hellwig). Dropped Jeff's
  Reviewed-by, as the patch changed significantly.
- Rebased on current mm-new.
 
Usama Arif (3):
  mm/filemap: clear PG_dropbehind only on clean folios
  mm/filemap: don't drop dropbehind folios with interrupts disabled
  mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED

 mm/fadvise.c  | 42 ++++++++++++++++++++++++++++++
 mm/filemap.c  | 72 ++++++++++++++++++++++++++++++++++++++-------------
 mm/internal.h |  2 ++
 3 files changed, 98 insertions(+), 18 deletions(-)

-- 
2.53.1-Meta


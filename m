Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599201;
	b=vX/+d8Y1rp3r2ed8bsqwEItqBYObHaifsuW30LueYiJVh/C7RWF1nPG2SSPVTNTj2l9F
	 Ktqa6/4wkEajDsp99yJXy4YSpnYIlT6qeibHxLKGBvVMXpr9bSMRYEvl5TT9R/oxOu7di
	 0RblkHjCzd49Y/C2V5Cg7Ay3r6hMh8NO4QrmsSiiE3LwoYfff4fCSm+DImdHJYz/n0jlV
	 H4M90Bd6OzfeJ/SWU5FbMmQcWbxVJcgA8eJkJLbvQUkcyNyKNPcORKEKGw0R0RgeBzAkh
	 qkrr2R/RuLoVe6Zv0CzTiXnHvGDC63sw8cYg3VENe9sFYTB42JbZ/eVafznq+GIo/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599201;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=8+G9vgBbRqD3ByPUiK+7nBfGNg8TdrmaIh1AA0Idzes=;
	b=fk0Rn3lyzNn/vdrZKW4oqVAyNboEOfDYGOev4gXl9BqPOf+oyZoDDbBulQqQIBHn9qIl
	 YHh9eB8swGpMbxDz0TCzI4UkW7yMUO68d9Yglfm6YLLKPo4NM/aR5oWcn8AO+BBijIsFC
	 jCU75w2wo9KgiT1Ja3wFPLccYKnbPlRsR6w/f2A9kJfJm2OiUvXWt9RKUyb0A3DKYwKR1
	 +8xrK4GVUbljOb03pk76VWkV5yLEC1k1kOlmXbLtMRqPI2OdfI7vf0UiJeoiqRstsP54o
	 Ho137fi39w3SQVYyOwinmWNtN1CyiYdj3WUopDfRL2n7MvnIvZZE+Sarsy2a+qAVF7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LjXSPtqj;
	arc=none smtp.remote-ip=95.215.58.31
Received: from out-31.mta1.migadu.com (out-31.mta1.migadu.com [95.215.58.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226F5606A335
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 02:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226F5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LjXSPtqj
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OCCMboCBEtp3aOAkE19di4koAW1UTjAtYZnK1BLMM60=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798599198; v=1; x=1799203998;
 b=LjXSPtqjg5a5G6GDDKnbdxQ6ybJGdeR/izoqtlmFNN0ubjTkmOh5uGqsu2n2G5y+rtnSYgs0
 g9ig6AmOuArmgtBZTOHVwWTWbhsj591YI6+WiqBIAQDv2qBA9P3CtFIBNcC5fiYi9/fDyn5REEc
 246H/NYiIOfGoVy2ZHLe8NUc=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 37f23d140e12b845;
	Wed, 30 Dec 2026 02:53:18 +0000
X-Mizu-Trace-ID: 37f23d140e12b845
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH v3 0/2] mm/filemap: read ahead for mmap readers that move
 backwards
Date: Wed, 30 Dec 2026 10:53:08 +0800
Message-Id: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABRyNGsC/5XNQQ6CMBAF0KuQri0pgyK44h7GxbQdYBIopJUGY
 7i71Y1bTSaT/L94/ykCeaYgLtlTeIoceHYplIdMmAFdT5JtygIUVIUCkHrt5TSlw0V6QotDetJ
 SMOQsu142BnVdnVWptRaJWTx1vH0mrreUBw732T8+i7F4t3/gsZBKVlbVujzWFXTQ9hPymJt5E
 m88whcsVPMDCAlEjeYEdaOwMe3Ibt1yS1Hc9n1/AS5BOAQhAQAA
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
 Vishal Moola <vishal.moola@gmail.com>, fujunjie <fujunjie1@qq.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>, stable@vger.kernel.org
X-Mailer: b4 0.12.0

A reader that walks a file mapping towards lower offsets gets almost no
readahead from mmap faults when the mapping asks for it. Both
MADV_HUGEPAGE and MADV_SEQUENTIAL read ahead only towards higher offsets,
so each fault of such a reader reads just the part it is missing.

MADV_SEQUENTIAL was slow for this before 7.2 as well. MADV_HUGEPAGE
became much slower in 7.2: since commit 0b9c0aeba938 ("mm/filemap:
count only the faulting address as a mmap hit"), the PTEs mapped around
a fault no longer count as hits and PMD mappings never did, so a
backward reader's mmap_miss passes MMAP_LOTSAMISS after about a hundred
folios and readahead stops. Each page after that is read on its own.

Patch 1 fixes the regression: a descending VM_HUGEPAGE fault also reads
the folio below and marks it, so that reaching it reads the next one.
Patch 2 reads the window that ends at the fault on a descending
VM_SEQ_READ fault. Both take a fault as descending only when it hits the
last page of an aligned block, with the page cache filled above and empty
below. A backward walk enters each block there, random reads seldom do.
This needs no new field and does not look at the page tables.

Reading one byte from each page of a 2 GiB file on ext4, last page first,
with a cold page cache, in a 16 vCPU VM (median of three runs before, six
after; "before" is mainline at a79543c10b20):

                   read_ahead_kb   before (s)   after (s)   change
  MADV_HUGEPAGE              128        17.77        0.31   -98.3%
  MADV_HUGEPAGE             8192        17.58        0.34   -98.1%
  MADV_SEQUENTIAL            128        19.41        1.06   -94.6%
  MADV_SEQUENTIAL           8192        43.16        0.52   -98.8%

Forward walks read the same amount with the same number of major faults.

mmap_miss is kept per open file, so processes that inherit a mapping
share it. To check that random readers still turn readahead off, map the
2 GiB file with MADV_HUGEPAGE, fork eight processes in a memcg smaller
than the file, and let each read 20000 single bytes at random offsets.
With the file read once before the fork, so that it is mostly cached
(median of 10 runs):

  limit      read_ahead_kb   before (MB)   after (MB)   change
  1536 MiB             128           561          562    +0.2%
  1792 MiB             128           502          487    -3.0%
  1536 MiB            8192           929          928    -0.1%
  1792 MiB            8192           687          700    +1.9%

With a cold page cache, a limit of 1792 MiB and read_ahead_kb 8192, over
100 runs:

                   before (MB)   after (MB)   change
  read, mean              1428         1426    -0.1%
  read, maximum           1488         1497    +0.6%

Eight threads that fault on the last pages of the same 400 blocks, last
block first, get all 400 mapped with a PMD in each of 45 runs (305 to 400
before).

Backward readers that do not touch the last page of a block first are as
slow as before. With MADV_HUGEPAGE that includes reading 1 MiB chunks
last chunk first but each one forwards, and reading every fourth page.

The walk above, run as "revwalk FILE" for MADV_HUGEPAGE and "revwalk FILE
seq" for MADV_SEQUENTIAL, is below. I can turn it into a selftest if that
is wanted.

  /* revwalk FILE [seq]: read each page of FILE, last page first */
  #include <fcntl.h>
  #include <stdio.h>
  #include <string.h>
  #include <sys/mman.h>
  #include <sys/resource.h>
  #include <sys/stat.h>
  #include <unistd.h>

  int main(int argc, char **argv)
  {
  	long ps = sysconf(_SC_PAGESIZE);
  	int fd = open(argv[1], O_RDONLY);
  	struct rusage ru;
  	struct stat st;
  	size_t i;
  	char *p;

  	fstat(fd, &st);
  	posix_fadvise(fd, 0, 0, POSIX_FADV_DONTNEED);
  	p = mmap(NULL, st.st_size, PROT_READ, MAP_PRIVATE, fd, 0);
  	madvise(p, st.st_size, argc > 2 && !strcmp(argv[2], "seq") ?
  		MADV_SEQUENTIAL : MADV_HUGEPAGE);
  	for (i = st.st_size / ps; i > 0; i--)
  		(void)*(volatile char *)(p + (i - 1) * ps);
  	getrusage(RUSAGE_SELF, &ru);
  	printf("major faults: %ld\n", ru.ru_majflt);
  	return 0;
  }

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V2 -> V3:
- Take a fault as descending only on the last page of an aligned block,
  so that random reads are not mistaken for a backward stream
- Patch 1: keep counting faults in mmap_miss as before instead of counting
  PMD mappings as hits, which let random readers that share a file keep
  readahead on, and drop the patch that split out the hit helpers
  (Andrew Morton)
- Patch 1: read the faulting folio before the one below it, in a call of
  its own, so that a race on the lower folio does not cost the faulting
  one its PMD mapping (Andrew Morton)
- Patch 1: mark the lower folio, so that reaching it reads the next one
- Patch 2: read only the faulting page in a congested cgroup and raise
  the folio order as the stream goes on (Andrew Morton)
- Drop the claim that loaders copying files out of a mapping hit this
- Measure shared random readers and racing faults
- Rebase onto the v7.5 merge window and remeasure

V1 -> V2:
- Split the mmap hit helpers out of the fix into patch 1
- Patch 2: take a fault as descending only when the folio below it is
  not cached either, so a hole between two cached ranges is still read
  as one large folio (Sashiko review)
- Rebase onto v7.4-rc2 and remeasure
- Send from my linux.dev address

v2: https://lore.kernel.org/r/20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev
v1: https://lore.kernel.org/r/20261022-bug-mm-mmap-readahead-descending-v1-0-6d08b34862f2@gmail.com

---
Qiliang Yuan (2):
      mm/filemap: read ahead downwards on descending VM_HUGEPAGE faults
      mm/filemap: extend VM_SEQ_READ readahead below descending faults

 mm/filemap.c | 139 +++++++++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 125 insertions(+), 14 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261022-bug-mm-mmap-readahead-descending-9cab86703bbb

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>


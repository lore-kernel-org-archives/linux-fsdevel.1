Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673549;
	b=hnlTFfzKqw4YT9vCzJsdXP2koYmuOW3RNf6qh9fEc9IVnEEkonrmoGZPkw6XFwAP6C3F
	 C7V2w2LwRYrtQMImECIjSX17KOzJK4jttrO/Q4kKxux7lbr6KpTjbhhXdgxTySF3VCl06
	 bdEi9WfM/1Uey22OMb9C3ubxe2OyXjW5G0HyPRQ1KRWRx7P1PMlP4BX0Mr4jwG4BmD14n
	 Ja2X82s3RsCkvhbMG7PJ8zf4Ih00cowggsTd+3SOPNN4v620IkZuI4jGJA1M7GCeeU++V
	 gk6MuED4jlfYPWKVsBrNMBHE2IxqjgkernJIgJM14T0ePuuTlEN+epN/4Kv6JSCU5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673549;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mQbUnypSeDoCV+1QZVWRecc9tOJc7lBmRLxNFzPIEFE=;
	b=gd7gNJeH2+Kq9SAjc0NVyySIRxkoHC3ax1SXVGjjcn+LCMOfg0wn3igOkQJxyPLzl0nK
	 CAx00ToxUJGw8A/0/x5maE8dI1otd4c6Mq1s2tWlmcLXeJaOSmQNyJAFGKVDFi7/Tt8Ug
	 XfsuJ8luMuypfnrT5WWPZuGVjR7EJ71QsqKEG1IbRaiAK9Hdafd55d1yBT6ZFNcp8MRp5
	 1j25uWh2Ms2raw37LcSXOMscSlaFY/hcr0XPzym9U4qnLogI/jgZu8D1JgAergI0+H/1M
	 skxJjQo3SD5m0f4HOSyH/t+02hcKqmAqD5gXQwly69f6kIAhjWvOYuPDZbFcYmsISuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bitltblA;
	arc=none smtp.remote-ip=95.215.58.34
Received: from mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CC8606A335
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 19:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CC8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bitltblA
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WFQNFzJHuWenIjWxqbcwJ3i8g5V9kbZkubwLlmtl9o8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796673546; v=1; x=1797278346;
 b=bitltblAPzu+tbfUaSXDIFl8UPgwnalIvtvw/KqHPR1PYkdAZH1lHwhnsXVjeQyEYSGYXYXU
 4sCaeI1WEIaCEYvC5qvRgeyctzHHvmB/t+mBCUfnIPs1Fho0o3/7B7fyZ6rxF6yhVV6kj/Ohl1k
 Ff0BmXIdkDjYeJ/uiRxC8IrQ=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id d82b1291d4691f18;
	Mon, 07 Dec 2026 19:59:05 +0000
X-Mizu-Trace-ID: d82b1291d4691f18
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
Cc: Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] mm/filemap: don't drop dropbehind folios with interrupts disabled
Date: Mon,  7 Dec 2026 11:58:06 -0800
Message-ID: <20261207195856.2262491-3-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207195856.2262491-1-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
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

Forced-threaded interrupt handlers pass the in_task() check in
folio_end_dropbehind() but run with interrupts disabled on !PREEMPT_RT,
and invalidating the folio turns them back on. RWF_DONTCACHE overwrites
hit this with threadirqs on XFS until commit 34ecde3c5606 ("iomap: don't
lose folio dropbehind state for overwrites") and on ext4 until commit
7d7c9c83c822 ("ext4: complete dropbehind writeback in task context"). A
folio marked dropbehind after its bio was submitted would hit it too, as
that bio is not set up to complete in task context.

Skip the drop when interrupts are disabled. The folio stays cached, as
it does when the completion runs in hardirq context.

Fixes: fb7d3bc41493 ("mm/filemap: drop streaming/uncached pages when writeback completes")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
---
 mm/filemap.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 2e8ad06bb271fd..fc97c41ed98afe 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1702,9 +1702,10 @@ void folio_end_dropbehind(struct folio *folio)
 	 * but can happen if normal writeback just happens to find dirty folios
 	 * that were created as part of uncached writeback, and that writeback
 	 * would otherwise not need non-IRQ handling. Just skip the
-	 * invalidation in that case.
+	 * invalidation in that case, and also when interrupts are disabled,
+	 * as they are in forced-threaded interrupt handlers.
 	 */
-	if (in_task() && folio_trylock(folio)) {
+	if (in_task() && !irqs_disabled() && folio_trylock(folio)) {
 		filemap_end_dropbehind(folio);
 		folio_unlock(folio);
 	}
-- 
2.53.1-Meta


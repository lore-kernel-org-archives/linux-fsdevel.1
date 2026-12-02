Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221544;
	b=XjJf1sHpv2dzFOokHTVIpZFvZ92oMGHSusDQ2z2+tvcA/OXG2awAnC01vvZc9CBuugD2
	 4MqYJcMczQ/zED5Snd+NFjFlZnQci0HRJwR5ury5aH1gzprEM3hZkNmyd8Sw3P/+bxyPo
	 QcjERgYGUE+/lFnSlowpEDXknL6fG0m0NwxtYjd0YxdjETjYi4cXbwwiaItNU34MYf51K
	 BaFq0Cz8MwvxDYfsOzml+17ZM7ef5fM/2f0N1aZgR797SmC9p+Tn7j4iIUvQHIuHxIzs6
	 Yb+PwPSgtFii4tN7N/XinsVLbKNYr8kaLa9rOM/uWi5a4UhP5Gkomj8WaJQONcO4xwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221544;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HRfatLCKeaord6vvLJ2MJ+p9LfkukCu/PKlRSbwxpT0=;
	b=BIw2+hvoFgt44FxM6+pU7Db820NvmVay8O+ptJzT44beT+G8LsOeDJwea1cMw39Hn6ss
	 BOtmi94EBqr/FddExtoie1cfGI1Xim6v91DLFvl2++54Xgc6NPAw1chv9bdiWm9ExCXoi
	 EiMwgK/YKwHzxqWKLPdIBVbxijpJzfnXlYmjgWEFie8hTu+KF4+uVUwhRw8FXBF5ZX4Ak
	 6ZzxnHxLtWWrvc6zlXSw0k8nRD82RvAlEPXQkbQIbcnyAiu4W20U4lUxqIwirmpAiV+ds
	 jTtmJfVgn50PV00KMUoAabBA6Ie8cQqlc6OPweE4zSPujUIpG2CX9cH9pYf36xvvkPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W1AvLOFW;
	arc=none smtp.remote-ip=91.218.175.44
Received: from mta0.migadu.com (out-44.mta0.migadu.com [91.218.175.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55482606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 14:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55482606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W1AvLOFW
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wex8nF26VAdpiiaL6kzLe5HxY1XdrBT42bg3ljN0tOQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221541; v=1; x=1796826341;
 b=W1AvLOFWBAH7A+TQmnIqWzg3bPKnbV+P2uwyloULyrqmaF3SUeTqh9MtWZO5y8H8fh/mSWpm
 6e+xLHdEcS9iL9PPZlsap2oTQKiEApJT7Sy3+M53zirIvyh/dKzsN/vrjeVmQG7+RDSEhmpAi+c
 nvhbm2h97QL/JdjXslS4cOeE=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 4ec764b2c7dfde32;
	Wed, 02 Dec 2026 14:25:33 +0000
X-Mizu-Trace-ID: 4ec764b2c7dfde32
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
Subject: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under the folio lock
Date: Wed,  2 Dec 2026 06:24:37 -0800
Message-ID: <20261202142513.2951661-3-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261202142513.2951661-1-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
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

Lookups without FGP_LOCK clear PG_dropbehind and then test PG_dirty to
adjust WB_DONTCACHE_DIRTY without holding the folio lock, so they race
with dirtying and cleaning and the counter drifts. Do it under the folio
lock and inside the wb transaction, and leave the flag set if the lock
is contended.

With a 50us delay widening the race, the counter was left at 25 to 522
pages after sync in three five-minute runs; with this it was 0.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/filemap.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 64eefcdb24b393..a49cca600f8c3e 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2104,19 +2104,32 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 
 	if (!folio)
 		return ERR_PTR(-ENOENT);
-	/* not an uncached lookup, clear uncached if set */
-	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio)) {
-		if (folio_test_dirty(folio) &&
-		    mapping_can_writeback(mapping)) {
+	/*
+	 * Not an uncached lookup, clear uncached if set. Dirtying and cleaning
+	 * normally hold the folio lock; take it to keep WB_DONTCACHE_DIRTY in
+	 * sync.
+	 */
+	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_dropbehind(folio)) {
+		bool locked = fgp_flags & FGP_LOCK;
+
+		if (!locked && !folio_trylock(folio))
+			return folio;
+		if (mapping_can_writeback(mapping)) {
 			struct inode *inode = mapping->host;
 			struct bdi_writeback *wb;
 			struct wb_lock_cookie cookie = {};
-			long nr = folio_nr_pages(folio);
 
 			wb = unlocked_inode_to_wb_begin(inode, &cookie);
-			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
+			if (folio_test_clear_dropbehind(folio) &&
+			    folio_test_dirty(folio))
+				wb_stat_mod(wb, WB_DONTCACHE_DIRTY,
+					    -folio_nr_pages(folio));
 			unlocked_inode_to_wb_end(inode, &cookie);
+		} else {
+			folio_clear_dropbehind(folio);
 		}
+		if (!locked)
+			folio_unlock(folio);
 	}
 	return folio;
 }
-- 
2.53.1-Meta


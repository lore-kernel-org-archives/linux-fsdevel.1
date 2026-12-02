Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221532;
	b=DkVjcEujF8hHFu2Eqqco9NfcmoDBIPYjjJuJ2uuvC82hUjZ3BRquQqx5EcG1BOi3+GQ0
	 txqTTDhnW3r+EBy23BLzlYRfXf+sf+kiQYiCol1kWLJNy3xUrQej4TU+nMn6fCQAhq54V
	 mFBHtSYE/kGUQbGwksaYG+/PcA9qZrDrYkE95kjnbJKqjdHGW1uKYoO1Y5EoeC25zkQ4r
	 4QmCYZSWDgwHohOJBhdZG9+Vwwq/PdYsRcaBS0gHN+DW2ppi0UXkc1hTEIPn4ZrdUX1tG
	 0T6Rp5JVRsCbthDKSrbESibl42rKfG4RfY9cKEtERWM+iWrveMbokJVXG4fO7YMNmDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221532;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UFbBw0OYXmL+UnWUZefR/a+ViBxnVAymuYvwu7jKQT4=;
	b=NaXr04nsXLdESN5L4M83pyYo+b8p7gDGuYNlbnd8jByiiOa+5wDw63OBVx5bmcm3wmXE
	 B5jBaWrD3Vwe18MnAatjRVRQjc6av+78tmy07i8aEBcWn8etJyJH45KZD5jlgozRfzQLK
	 /YilengPXtbqKHaFptTRnhfKl6SYwaQVFZCqwvryM/aHhtIwAYAe4lMFo9htSbT3gdMnb
	 09dZpldXjPT8z70ckv2E5Djq48Kfa5Pgqof3abMN1olbCpzPVvpD6vDNbgU5lSdkdzZsb
	 48nMRg3CsBoWjEGHI/uRtF85R0yvdj/rihuxPafm4EHHzvjj3obUkuRtDIKK5LQN4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vq8Y4lak;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BEE606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 14:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vq8Y4lak
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=40iLxNTHHqWq/4jWoVnVt3MCsf2agEpk7UFklAEHqrE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221530; v=1; x=1796826330;
 b=vq8Y4lakZnXWUIFU6HYBs09qlYDUafatGIsKuwiXUGR349rftebhbeKndjR3corCP8MI6vUc
 f9je4YA6f6BggPGrSF+553YUMVJSycfu7/UItnmTS5SOqmcVQuA2eiBFYZA9gPGVL10C57HBteN
 O7QQvxJImg6DeZDY3qW2Ypgg=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 147ad8aed80b9d9f;
	Wed, 02 Dec 2026 14:25:26 +0000
X-Mizu-Trace-ID: 147ad8aed80b9d9f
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
Subject: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio migration
Date: Wed,  2 Dec 2026 06:24:36 -0800
Message-ID: <20261202142513.2951661-2-usama.arif@linux.dev>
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

Migration moves PG_dirty to the new folio but not PG_dropbehind, so a
migrated dirty dropbehind folio is cleaned without decrementing
WB_DONTCACHE_DIRTY. The counter leaks, and every later RWF_DONTCACHE
kick asks the flusher for that many more pages. Copy the flag along with
PG_dirty, before the new folio becomes visible.

With RWF_DONTCACHE writes and compaction running for five minutes, 1313
to 1709 pages leaked, all of them migrated.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/migrate.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/migrate.c b/mm/migrate.c
index 96b66a272379f9..81a8e46778610f 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -663,6 +663,9 @@ static int __folio_migrate_mapping(struct address_space *mapping,
 		folio_clear_dirty(folio);
 		folio_set_dirty(newfolio);
 	}
+	/* WB_DONTCACHE_DIRTY counts pages that are both dirty and dropbehind */
+	if (folio_test_dropbehind(folio))
+		folio_set_dropbehind(newfolio);
 
 	if (folio_test_swapcache(folio))
 		__swap_cache_replace_folio(ci, folio, newfolio);
-- 
2.53.1-Meta


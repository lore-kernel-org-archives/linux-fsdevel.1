Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909425;
	b=ppdp8DNb0DziynIbOlQw1VunBPNiia/Yht0Xl0gSMez+oBHJpQZLePb9OacFmj4y66+z
	 b1QMTmw0l8fSZ2s+gHFIvMiZ/t+tx5Gbi2R+qgMFATlyJ6wGmVZ0cy5t5PtO1cGTUF40L
	 PKlRzrPMS1ITaZ0c12FcKO7c4YSaahLWseGHPvZnJyLaoYvpdzdoS7Apgar7/Ii4Rfwg1
	 3TuDLTuakXOoqUjM9Pdr4TkCybKb5Dihp3CQ/Zan1gzl2I0kgBiAMpuR8075LZtVGAqjd
	 te/Xrh5r9kGgmn425cg1+/4lhvobyObxDLEc8bcr8WVE0U6J80VwC5bTDtTmSJtcdeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909425;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/AYZQGwbgfkQ1LdbRhMgT7vPuvmUof845Db9rm7kbe0=;
	b=ke5cnbwa8iALVGPPVgb0IJ+v4zLCqBZB08BtRVG8bv8tYHDUz8KP3nugeKTMxI4AmYAI
	 6S+zR8/6rDJoopOzAi/Fyx5hBGwdL3gqwHKq7DmrW2e+IC/Zd6bmiVQUjgSzpx0WW6W7K
	 1QEukANoFLS5hpOCO2qS+mz03PtUo7Jq3wbSURBAcFufRsT6GCT0aDB8Tce9kqWZl0wQv
	 kWEFWpigG/1OBo73hTAB6fpXjjLUIab2uMdiLg3KuUymCvyJt0TFLpZfZcmesRh+jK4KI
	 ibfvvU6aD8HnpyDrWWuJsrk28ZpYMFkXqocT80PsWK+N8g70SDrEuaeRQozGmGYOZJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n4ZojPsa;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F30606A31A;
	Tue, 22 Dec 2026 03:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n4ZojPsa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=/AYZQGwbgfkQ1LdbRhMgT7vPuvmUof845Db9rm7kbe0=; b=n4ZojPsasFIpHroC32cm4f89yI
	u3oHYcuesz7b/K279ClgRt239pR8Aacjbe1UB1R/9aEOcu/RPVkYEMHzffhmJnwhP8hmWAkG269mU
	KI/C0fnwwQUKU9Dv5mkPzWgeu0vNrd+Nz3YwrnNkb05sWSw50mEJECwNlaJ0giFBnX2tofaHykpoI
	PKwBDViPJUh2vzUX81ZsRhrTMwHoBRMOML/eVeWRoVs0c/iiQy4TbRrY/P16qGzrYY8p248gCcSPC
	Ph3BTJRlljwxhn3EQ+OCTblDf6wD4YTRoGix3D8OJEWzJUNH5I4sLW6xCnuiHoGzU5yMMuT9xUxuc
	02gTA5/w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqN6-00000009YJN-28ch;
	Tue, 22 Dec 2026 03:17:04 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 04/45] maple_tree: count slow reader test updates without a race
Date: Mon, 21 Dec 2026 22:15:56 -0500
Message-ID: <20261222031645.121343-5-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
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

run_check_rcu_slowread() verifies that readers observe each store.
Previously entry2 used 439, which was already at index 4390, so range
readers skipped it unless an isolated read of 4390 ran before the first
store.  Those reader threads sleep 400us before their first read while the
writer starts storing once threads are spawned, causing sporadic test
failures.

Leave entry1 at the pre-existing value and store 4391 and 438 so range
readers count them from the final tree.  Also update eval_rcu_entry() to
test the flags directly rather than the flag pointers.

Fixes: 120b116208a0 ("maple_tree: reorganize testing to restore module testing")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 846c67e20e82a..9d1c6c83f325e 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -34455,7 +34455,7 @@ int eval_rcu_entry(struct rcu_test_struct *test, void *entry, bool *update_2,
 		if (!(*update_2)) {
 			uatomic_inc(&test->seen_entry2);
 			*update_2 = true;
-			if (update_3)
+			if (*update_3)
 				uatomic_inc(&test->seen_both);
 		}
 		return 0;
@@ -34465,7 +34465,7 @@ int eval_rcu_entry(struct rcu_test_struct *test, void *entry, bool *update_2,
 		if (!(*update_3)) {
 			uatomic_inc(&test->seen_entry3);
 			*update_3 = true;
-			if (update_2)
+			if (*update_2)
 				uatomic_inc(&test->seen_both);
 		}
 		return 0;
@@ -34938,9 +34938,9 @@ static noinline void __init check_rcu_threaded(struct maple_tree *mt)
 	vals.mt = mt;
 	vals.index = 4390;
 	vals.last = 4398;
-	vals.entry1 = xa_mk_value(4390);
-	vals.entry2 = xa_mk_value(439);
-	vals.entry3 = xa_mk_value(4391);
+	vals.entry1 = xa_mk_value(439);
+	vals.entry2 = xa_mk_value(4391);
+	vals.entry3 = xa_mk_value(438);
 	vals.seen_toggle = 0;
 	vals.seen_added = 0;
 	vals.seen_removed = 0;
@@ -34954,7 +34954,6 @@ static noinline void __init check_rcu_threaded(struct maple_tree *mt)
 	vals.seen_entry2 = 0;
 	vals.seen_entry3 = 0;
 	vals.seen_both = 0;
-	vals.entry3 = xa_mk_value(438);
 
 	run_check_rcu_slowread(mt, &vals);
 	rcu_unregister_thread();
-- 
2.47.3


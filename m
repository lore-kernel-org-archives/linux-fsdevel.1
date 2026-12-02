Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221554;
	b=TLEn5g6uyE/4i6GFwzQUmsvqiEaL478/WYd2PpsGO1Fce0VPoSy9J4Wy4FToohXTLMEH
	 VuNn3wr+wnRNAQOcva3KjxhXZm+Olet/OoRhfmmazo6G2EITu0eoffk6mpwJk14SOKFgb
	 8VZSn9Wx3Jxrd09voCSvJP5i9fy4lEddaHkW2XY+5nu9/qatrJAUoLym9bcu3AjM6oE0y
	 RQxYrDt6ty89XYgjz3tjZNhUcSFO5envIHpKMhZyntnWQMDQ3gWj9dueJocpOP6+qGVN9
	 IgW3sVinfMje2+TWXc/1SzYmM7mins2PV5aJDf36/8GOTw4bErvJKsi5RyQbzEuB/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221554;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fMkJYWI/wqtpQP/XiBhObjpDipgoOhKIZtj1mmYC2hw=;
	b=zdWsnoe/KPbSyhfyiFqdLMJPEk2WyIppqjhryYzOPtIBiJOn9utBlbXpSielCy419T7K
	 58QoOcaPBg/EJPsBsY3e6spd5C+KplEgjO8Y2a3b2DWTB2vElHLmgNZn4P+rA77+sdTlD
	 T+j5Ing9dVEKk1HA49gSKs9dAl3IdIxT8jcD5u3OfZRDk5bzqf+d0gJtrK3rQ4DXtt4AM
	 aBfNh+yyRPNTH7KvyQz5VlsIqsEI3bbcy+JMBxzZ1E69BdkjVLEovpSsamP8MMvfsow7P
	 Fiy4LUhYrBNlakZf5NWyv4g/IWJXIflu7V/g8Vf3zzDkOabEUm/viXnzEtoWsu86GYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OSq3cJO+;
	arc=none smtp.remote-ip=95.215.58.33
Received: from mta1.migadu.com (out-33.mta1.migadu.com [95.215.58.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811DD606A325
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 14:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811DD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OSq3cJO+
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2S6Y7RWoz8RSdQ4diYnHuQodgCKx7+pHR8YjCIEb0S4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221551; v=1; x=1796826351;
 b=OSq3cJO+//kAklKuwYgilfTKZeeKbCeHtNZIxXh5lA09vPfiiZuj9mCXJ6U/pAJl8bzsPWNy
 TRjYzwKV6I3aKNNXQPExv58os4IxRN7VSChkCLiBYNhJHHYAGpGprpOjbMgpH4BjzPFyYrbkvFf
 WiRYMRP4O4hSKr+2HFhCwz6o=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 34be4ec6d8f8db3a;
	Wed, 02 Dec 2026 14:25:44 +0000
X-Mizu-Trace-ID: 34be4ec6d8f8db3a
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
Subject: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with interrupts disabled
Date: Wed,  2 Dec 2026 06:24:38 -0800
Message-ID: <20261202142513.2951661-4-usama.arif@linux.dev>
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

Forced-threaded interrupt handlers pass the in_task() check in
folio_end_dropbehind() but run with interrupts disabled on !PREEMPT_RT,
and invalidating the folio turns them back on. ext4 RWF_DONTCACHE
overwrites hit this with threadirqs until commit 7d7c9c83c822 ("ext4:
complete dropbehind writeback in task context"), and folios marked
dropbehind after their writeback was submitted still can.

Skip the drop when interrupts are disabled. The folio stays cached, as
it does when the completion runs in hardirq context.

Fixes: ae21c0c0ac56 ("ext4: support uncached buffered I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/filemap.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index a49cca600f8c3e..6674c4ef8fe036 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1663,9 +1663,10 @@ void folio_end_dropbehind(struct folio *folio)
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


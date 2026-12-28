Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798491981;
	b=Mc/chmyXOB9tzmB0f4L6gT+7tkd43goJ8bCh4jTm8nEl9yAYgDy4RwxuCc3+M37FesP5
	 vSyT6BffPghEgBlahQo2EQycOUMa/1fTQtgBvjENhYraUTLN8C3c9KOXNa1/ZEUeiWxAx
	 nwGew6jMuty0irRPMd/SKlYpG1PVbSj/MtsliyKwQCQA01gkZUT94iHuaqKH01Zhxmqnp
	 SVc7aBNEbhwiXe1kTtv4FQAZHfIvVxwkVmaGvbQD3FQwmYVvhq6zvVTLS/O1GGSE8kFHe
	 Eca0nPrIb5rlQuO/cIdaqDo0LzOsMb8J8t/xMY31v6UXdodSTn/38DF6cMGnhZHdi8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491981;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=64BexmDRk3r3O1gq+ScPRKIEAa48Vdx4ODN2j0IEZiA=;
	b=dE+udfaszLnPDaUnoBYBA1QOJ2EEu9Akhi+n/ynr5mcOR9N6j+i1M+eE6M9FHL780R4t
	 70PLKO8uQoMhk84RKKUluIdz7M7ab6KKlkXZeR0LDSjPkcYCLt6au/fHjlNf+IwrKK/zK
	 sJVh5jeMvlD2dnUC1LMATrXkfMjqKB97vMHzpcnfaN2tmxy5iTHt0JXsrK7p7qpkToV+l
	 TmYeYrcyrTDoO6D1lAvuQz83gPRgMLcsQI2VXyc0JOuwLwaayWa9sP1Qog2mU1vQRz52+
	 kxdXeEJ6cItB0jIghzKuu7xRdCgj0A0G5me3k09KKNRPwCusJUWLs+L5DElODwil2oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt9dfypD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE08606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 21:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt9dfypD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798491981;
	b=F94Ly/r9QLmlR9rwt04LrcBa3U+vHZU2agusmfJrSOJfCsjKxZzW/q2hqt1u87ZZuU6x
	 m+z1ck9rvg9h3YSYq/Xv4H6pLu7U9wHQAsfmqVSad5t+VlILNZx5W6QU2yvW/QzDa4oSX
	 pXkBIibzou5yL9xuyKfiaqGuXncyyTtq1SupS6Uckg8j2cJDw7uHtqUGMZq9XgHo5Zizn
	 mrT3mXKGb4beq6KqFNMZa5YOv2pwKMqTkapdFYntRvJuFdPcos0D+K4dxAjaivbfPlbQ4
	 fCAkb15bkpLkvR0I/UnPDqw3Ka+fNTv0SK9PxQ3tfBuqYtgjfAY2Xkw92ykUhh0SqNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798491981;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=64BexmDRk3r3O1gq+ScPRKIEAa48Vdx4ODN2j0IEZiA=;
	b=V0B3kJxYPCNaeMxw9sC3fHBUFfQHi3Eg1cqtsLg9hP6pLmbWi6IwnUyOeRdIqzlVtJfx
	 /LjkQidR1ViFQ6wgwvoaMCedW7tL6guX8cRp9AHAAbpscYjxIIqNWDPsUEAFda1NOC1R/
	 OxeO9fCuSUIwacg7c0o4NkwtC59NT4k/d7BzHdFDLZ/6gzlufoauzan0ZBuFDY3NWbCef
	 VoAH0aM8Pm81vbdoGtNprM73xUe9DPQB6pIwxVCl8bcp/UMKvPiz+twbSGOel/dnKwfcd
	 CFn3a15H/2UG3/LTOpUpju1WU3QeGhWhBBwoEto2koMlAY/gdvDziQ5aC3gIDkNLQiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0FB81F000DA;
	Mon, 28 Dec 2026 21:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491981;
	bh=64BexmDRk3r3O1gq+ScPRKIEAa48Vdx4ODN2j0IEZiA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nt9dfypD/TcLKmLWO0Tn19416P5eN8nY7TsaGza6HNbRIGOrEAR1g2rBnf+3lgvOK
	 ellhUSTELlnYz7/PlnRV/kEnk1DnU2EohKrL733HcAqDMWO0wHPdpbIPfxNvGyqGKZ
	 m1K01BH1AxN/jb1tiGX19inrwWsXInjjJwKk7CKqQQw8aRdvmTF3p7lvw7/uTj+oze
	 i5Y8jK0wQtG3cJA7+7nT0bsBbGTLwvrRTfvIX34bYJrKWb0JJ6ipAUBZ6/9sQK0+QF
	 /HQIG+6NLQpmArWQ2K9X1yj0wLjet5I9gTFq0tS+uhchxdAHIB0pAHLsP3q2VCjO+L
	 WqEXo5R/mfAvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C8BB58485;
	Mon, 28 Dec 2026 21:06:20 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 22:06:13 +0100
Subject: [PATCH v2] mm/readahead: inline the empty batch check in
 read_pages()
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
Message-Id: <20261228-perf-readahead-empty-batch-v2-1-4b5a499f3cf1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAETPMmsC/42OQQ6DIBBFr2JYd1rAqrGr3qNxATgKTVEDlNQY7
 16wF+hmkjf5ef9vxKMz6Mmt2IjDaLyZpwT8VBClxTQimD4x4ZTXjHMGC7oBHIpe6HQA7RJWkCI
 oDSVHSetKNqWiJAkWh4P5HPJH92P/lk9UIRtzQgqPIJ2YlM6vjJc4eLD26MkRbXyY3XoMjCyr/
 toSGTBoaHulVduKvqruoxXmdVazJd2+719w2fQ8+QAAAA==
X-Change-ID: 20261221-perf-readahead-empty-batch-32eb065b73c0
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798491980; l=3731;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=3OTzGBVIZ8ORDzdAR2evGh9u50RlQENEChX8Gm9LDGQ=;
 b=Z26tBwth0OhKWdNTT60zHQUs/56GJv5o26lj8tm46XtvruSvkXu3239VjMygxRr6DYADT7Djh
 A4ZMbuA4MRzC0GVs1C6WSPtJXxPQdxNomdnSl0cmz3p/ZJz1QqiVz94
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

page_cache_ra_unbounded() calls read_pages() on every cache hit,
but only the first hit in a run can have folios to submit. GCC and
Clang set up a stack frame even when the batch is empty.

Move the count check into a small wrapper. Use __always_inline
because Clang 23.1 otherwise folds __read_pages() into the wrapper
and leaves the call in the loop.

On x86-64, I timed repeated POSIX_FADV_WILLNEED calls on a fully
cached ext4 file. Median time savings over 12 paired runs were

                         128 KiB     2 MiB
  GCC 16.2                 19.5%     22.7%
  Clang 23.1               11.0%     16.2%
  Clang 23.1 ThinLTO        4.8%     11.5%

With GCC the median time per 128 KiB call fell from 205 to 164 ns.

Suggested-by: Andrew Morton <akpm@linux-foundation.org>
Link: https://lore.kernel.org/r/20261227183714.6ff680df0f82a6f494bfcfb5@linux-foundation.org
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
With GCC on ext4, a 64-page hint with only the second page missing
took 4.0% longer than v1 and 3.2% less time than the unmodified
kernel. I saw no consistent speedup in ordinary sequential reads.
---
Changes in v2:
- Move the check and kernel-doc to a wrapper as Andrew suggested.
- Link to v1: https://patch.msgid.link/20261221-perf-readahead-empty-batch-v1-1-70940599ad55@gmail.com
---
 mm/readahead.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/mm/readahead.c b/mm/readahead.c
index 6e5563290287ed..fbb33c0426ddb0 100644
--- a/mm/readahead.c
+++ b/mm/readahead.c
@@ -146,26 +146,12 @@ file_ra_state_init(struct file_ra_state *ra, struct address_space *mapping)
 }
 EXPORT_SYMBOL_GPL(file_ra_state_init);
 
-/**
- * read_pages() - Start IO for a contiguous range of allocated folios in the
- *                page cache.
- * @rac: Readahead control.
- *
- * When read_pages() returns, it is guaranteed that all of the folios will have
- * been processed or removed so that ``readahead_count(rac) == 0``. However,
- * that does not imply that ``readahead_index(rac)`` will be updated to point
- * to the end of the originally requested range because, for example, the
- * filesystem may expand the range upwards.
- */
-static void read_pages(struct readahead_control *rac)
+static void __read_pages(struct readahead_control *rac)
 {
 	const struct address_space_operations *aops = rac->mapping->a_ops;
 	struct folio *folio;
 	struct blk_plug plug;
 
-	if (!readahead_count(rac))
-		return;
-
 	if (unlikely(rac->_workingset))
 		psi_memstall_enter(&rac->_pflags);
 	blk_start_plug(&plug);
@@ -192,6 +178,23 @@ static void read_pages(struct readahead_control *rac)
 	BUG_ON(readahead_count(rac));
 }
 
+/**
+ * read_pages() - Start IO for a contiguous range of allocated folios in the
+ *                page cache.
+ * @rac: Readahead control.
+ *
+ * When read_pages() returns, it is guaranteed that all of the folios will have
+ * been processed or removed so that ``readahead_count(rac) == 0``. However,
+ * that does not imply that ``readahead_index(rac)`` will be updated to point
+ * to the end of the originally requested range because, for example, the
+ * filesystem may expand the range upwards.
+ */
+static __always_inline void read_pages(struct readahead_control *rac)
+{
+	if (readahead_count(rac))
+		__read_pages(rac);
+}
+
 static struct folio *ractl_alloc_folio(struct readahead_control *ractl,
 				       gfp_t gfp_mask, unsigned int order)
 {

---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261221-perf-readahead-empty-batch-32eb065b73c0

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531270;
	b=un+3kQ/L0086c/CjZCpELosYrN//FBeODMEke8CfPUGq8fOXgoS1HnOO1cbDsZ7YqPiv
	 HHVurRTMr3V0J1wObEaG9ClIgs0SDoz2NFSSTfaw6n2+SznGjncHd4xeh9naZU8Cud25X
	 ojrNxzeJMXgRrSUzAThppDWs/88nNoDZ4XECq83R2i24q6Q1RZMy1FTj6HPV/1Nu+/TSA
	 r/jHKFTs2mdrF5pkY7sZ9dKr8HM3WCXKOE5F4yGxY4DxmVn9yE5B5bH8m3iHj5mou6oMp
	 vbRfyNHdjIzE43fb5whHLilM/aBWn+lFzVSB2iDnbVgcEBgLC7zjxvPR1QWkFmIoAqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531270;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xWJXf+Vn0hU972w4hVZVHHeGvrYciz6bdHVeEMMINYg=;
	b=3VAEqHRfJCM6pZQG7EjAKg321UPWMKoTZWFiqSH07FQ2wntceKEokX5OzzGWwwx/nObI
	 E36eKYcFXYSue/2u7jPWezWfD0Nq31dbs8+uyBvDImMOW9S2Ez4ia202ZpqeEorH3roTC
	 Ny3cwjc3Zfs1F6lY30lwEoMPvYIupeHsjGmT0+8cbC4Jo7K1xrIPRi+VVJbOV8ixB2fiK
	 Yu9CuZJbUXICof0/n4I/y+m4eiE00rHPTtEw4PfGjRK6w3CbjYVypZqnle+SqHfycCcvt
	 uVqga2DHoDUTOTEMQhTThRjfZpA8LiECZ9IXDGrtzJcxBUQ6LCNMnNfQKf5GmmuluiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mv/rJajL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE28606A31D;
	Thu, 17 Dec 2026 18:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv/rJajL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17FC21F000DA;
	Thu, 17 Dec 2026 18:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531270;
	bh=xWJXf+Vn0hU972w4hVZVHHeGvrYciz6bdHVeEMMINYg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mv/rJajLdPQ9q/g274B7/Ia/bx9z3/9fLhEvIO6xokuD3EqYmVpNGAF2/7xenSHt2
	 dWD9qQMsjgRXmNifEJWVCedGfCeYyJPMoCefnvMXU+32bHRtv5hzG4T2FlgLc97xSp
	 uJW/w/xFM66QzPxgstY0OO0bYXoOJm/hg82BqD8XP0UJ6trpVx+Nuc07wAB1+5vew2
	 TqEWej9rITAW73hbZupCXHpPdbT5w3iuyLjE8jEdziCrecMq3gK+rhJyYci7hiIarP
	 FC3GxkKPxH4IhaZEB7AvHtxZd7n5rmrxmBDfx6JOFtP19KMbeOuK0P1HJTAqTN9Plm
	 eGDk0H71phPpw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Thu, 17 Dec 2026 18:14:14 +0000
Subject: [PATCH v2 1/4] mm: support PFN remap mmap actions on nommu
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
Message-Id: <20261217-sashiko-bug-fixups-v2-1-87011d1a841f@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
In-Reply-To: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2334; i=ljs@kernel.org;
 h=from:subject:message-id; bh=3aAe/wb5eaD56gHyf7dhWu6ZpggI9s2uYi2IL6PP9L0=;
 b=kA0DAAoWz53NioHifxQByyZiAGskJnzI6dGjeNh/s8jPAoKxqRh55luzDUxhYHUdrbOk+AUG0
 Yh1BAAWCgAdFiEE5/QXv1IUVp6J0E9Gz53NioHifxQFAmskJnwACgkQz53NioHifxSNxwD9GIy/
 kU2V4dKvPCMomlHayYCQIIhhOskfhtsu0hxzqNMBAJluF486bXGdvzKw58HbzUHlug7tb1XGvW1
 CWzxoEzoP
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Commit ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
converted /dev/mem to specify a PFN remap mmap action rather than invoking
remap_pfn_range() directly.

However, on nommu, mmap_action_prepare() and mmap_action_complete() treat
PFN remap actions as unsupported, issuing a warning and failing the mapping
with -EINVAL.

This is despite nommu providing remap_pfn_range(), which simply checks that
the address matches the PFN and sets the appropriate VMA flags.

As a result, mmap() of /dev/mem on nommu, which previously worked, now
fails.

Fix this by having the nommu mmap action handlers invoke remap_pfn_range()
and io_remap_pfn_range() for these actions.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
Cc: stable@vger.kernel.org
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/util.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 8073af6708fb..f918d4f47e2e 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1600,14 +1600,14 @@ int mmap_action_complete(struct vm_area_struct *vma,
 	return mmap_action_finish(vma, action, err, is_compat);
 }
 EXPORT_SYMBOL(mmap_action_complete);
-#else
+#else /* CONFIG_MMU */
 int mmap_action_prepare(struct vm_area_desc *desc)
 {
 	switch (desc->action.type) {
 	case MMAP_NOTHING:
-		break;
 	case MMAP_REMAP_PFN:
 	case MMAP_IO_REMAP_PFN:
+		break;
 	case MMAP_SIMPLE_IO_REMAP:
 	case MMAP_KERNEL_PAGES:
 	case MMAP_DISCONTIG_KERNEL_PAGES:
@@ -1628,8 +1628,17 @@ int mmap_action_complete(struct vm_area_struct *vma,
 	switch (action->type) {
 	case MMAP_NOTHING:
 		break;
+	/* Simply use nommu helpers in these cases. */
 	case MMAP_REMAP_PFN:
+		err = remap_pfn_range(vma, action->remap.start,
+				action->remap.start_pfn, action->remap.size,
+				action->remap.pgprot);
+		break;
 	case MMAP_IO_REMAP_PFN:
+		err = io_remap_pfn_range(vma, action->remap.start,
+				action->remap.start_pfn, action->remap.size,
+				action->remap.pgprot);
+		break;
 	case MMAP_SIMPLE_IO_REMAP:
 	case MMAP_KERNEL_PAGES:
 	case MMAP_DISCONTIG_KERNEL_PAGES:

-- 
2.56.1


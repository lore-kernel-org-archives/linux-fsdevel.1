Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531275;
	b=afo2Ox+EmTkFSEFQBebRpBVc9fCG5U+d+R7QBnpxQHVMgsDfUzfmOlAWbXunfpRoIf1y
	 xzLIuwQi5lyPdhIOps0lu78SXu9beIKfrAjMFd9oKxTwM5i/u+26k9muPfTgJljVYMOxG
	 oC8QyZL3deagmgp2UQKK212fbehZUaZwzAkZDzGbw6bGU24zE2Xj8Hv3TGNdr2LdXboOf
	 akpqz6ztlwTArvt7Wyz4AZwVWOrBBJ7ev3s/hsfr5OmgVoRB74yr/WICR9uuJsz+I99Lz
	 wJxdKMNMpA9GxdKH4H2rkLBaxXxqttZBbyc5NNCZgilMv2FabkM3aY6KlNAzDwSkkbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531275;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XkvPj2PO99yckwgjt0NRH6WParhSvNJWiArgnnnsMvk=;
	b=ZJJRqFJvixCwpquXqsSkuH699hBqsV0zRHchD8yhqQ5iKMXqjVk42YABHJ4cyF5BNVLd
	 55DEHZ8fQUmu7lga23SDWDX+OiPQhiI0/d6/QG6ouchrucGXoYK/zYaBYgfCyG6pUjfbG
	 2LpzOsKEP0rtdB7wMYozXuA/WPfn6A1ix6FYl2jBOzIypCReOnjhVimSv4Ej/iTQ/jiXh
	 LdKzChjRm0gIa7AM3/jK1eDf1vnWEYdmz035RV33oe2sUvRLSlNHcw0wvdsoGf8puCoa4
	 yM5qCHHqHazlfDoUIvCKIWtcqNswj1FOgE8PuWJBDylCeWgRN6eRH4nAh6nw1kwltDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IF+mqxNR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C02606A32D;
	Thu, 17 Dec 2026 18:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IF+mqxNR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B537E1F000E7;
	Thu, 17 Dec 2026 18:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531274;
	bh=XkvPj2PO99yckwgjt0NRH6WParhSvNJWiArgnnnsMvk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IF+mqxNRFyTrCSr+VFsE2IiwfWAWMnHrpbNLdr5h1Lk87ScEG5TzRcyw1g3F0TRKX
	 QnC9NcFa9MoN9nft7opnSM+YEWHVXve255XXba8bRnpl5svvfp73SxR+Pl7NEYyzGk
	 quDykgpg/iZ+wqEvlJp3xPnYp//yP76s5+hQdtEF7RpwyjAMPPaaFJytpMoQj0ONO5
	 33ubi9B9//2Ncec0G7rKFapzlKRLq7DRnIsplE7sW3TwTouQVJS3dlxSxgDJFgiOgy
	 upo2tiknOvjl3AD+JCqzbJYZMnSgeKOKAYKpUkXzz2ZrzP6e1bgu0usRF3+3/j2MjZ
	 9AbPOZ4JBgpyw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Thu, 17 Dec 2026 18:14:15 +0000
Subject: [PATCH v2 2/4] mm/mprotect: do not add error to page count on page
 table alloc failure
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
Message-Id: <20261217-sashiko-bug-fixups-v2-2-87011d1a841f@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2471; i=ljs@kernel.org;
 h=from:subject:message-id; bh=FBhra+d6ywhKHmjNowOzWIrCLYt+ug1nYo//TQzqkWU=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLJV1GqUVoilVYuw1C6VkIi4wpxmdI3t4vPJC12yV5q7L
 15txfaho5SFQYyLQVZMkeX5F/H9QSJh8zov+LvBzGFlAhnCwMUpABP5ycvIMGNh+/eGJJ2KNz9y
 /RfeMQltyO739vDXeXq1VtPupMfeYEaG/gvT13Tc2r3gfsuVYsutt4pv3ou9OHX9rOtb9kr+a1v
 DywYA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Since commit d1751118c886 ("mm/uffd: detect pgtable allocation failures"),
change_pmd_range(), change_pud_range() and change_p4d_range() can return
-ENOMEM if a page table allocation fails when populating uffd-wp markers.

However their callers add the returned value to the running page count and
continue the walk.

This means that the error is either reported to userspace as a bogus error
code or, if enough pages were otherwise updated for the sum to be
non-negative, not reported at all, leaving part of the range without
uffd-wp markers on apparent success.

Fix this by checking for an error at each level and propagating it.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: d1751118c886 ("mm/uffd: detect pgtable allocation failures")
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/mprotect.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/mm/mprotect.c b/mm/mprotect.c
index e18d4e12fc34..f14edae98602 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -620,8 +620,13 @@ static inline long change_pud_range(struct mmu_gather *tlb,
 			}
 		}
 
-		pages += change_pmd_range(tlb, vma, pudp, addr, next, newprot,
-					  cp_flags);
+		ret = change_pmd_range(tlb, vma, pudp, addr, next, newprot,
+				cp_flags);
+		if (ret < 0) {
+			pages = ret;
+			break;
+		}
+		pages += ret;
 	} while (pudp++, addr = next, addr != end);
 
 	if (range.start)
@@ -646,8 +651,11 @@ static inline long change_p4d_range(struct mmu_gather *tlb,
 			return ret;
 		if (p4d_none_or_clear_bad(p4d))
 			continue;
-		pages += change_pud_range(tlb, vma, p4d, addr, next, newprot,
-					  cp_flags);
+		ret = change_pud_range(tlb, vma, p4d, addr, next, newprot,
+				cp_flags);
+		if (ret < 0)
+			return ret;
+		pages += ret;
 	} while (p4d++, addr = next, addr != end);
 
 	return pages;
@@ -674,8 +682,13 @@ static long change_protection_range(struct mmu_gather *tlb,
 		}
 		if (pgd_none_or_clear_bad(pgd))
 			continue;
-		pages += change_p4d_range(tlb, vma, pgd, addr, next, newprot,
-					  cp_flags);
+		ret = change_p4d_range(tlb, vma, pgd, addr, next, newprot,
+				cp_flags);
+		if (ret < 0) {
+			pages = ret;
+			break;
+		}
+		pages += ret;
 	} while (pgd++, addr = next, addr != end);
 
 	tlb_end_vma(tlb, vma);

-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344651;
	b=mw24yMA2La2vULW4JMgej27Ps7ig9fDInGhrNNYCfrZwVUkVPYArxjQVwg0Ei1fv7V2v
	 fd9jn5+3jMLk+IgQ7k4hl1k7BH5W8YiGDcQsk2d5IiPFx13n6HoappUb454i1iLeYRySH
	 f89k5lN42SMhAYwaZUwobRnN9uzEMsE1f1VBGvNf4HcvvT4YGPZ2GDZffqwEAkNyLvfIr
	 8zHInTJbvcqOqaCCc6fkFRAq9gGS3DiBqcIMpeho8S4vfpD2V+o+j1C/LLOX0+YaH8XCK
	 LIYfVyOwQKUDjBlpH5g+aO4NjVQaDs2wcSwm5S0SJ4WOG+1qqJKNq8X1tZ+f4HvV4lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344651;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GhBLdxr57mVTIICaZbI29XCejiC1KJ33LyXDQy4Jqlk=;
	b=4dXrDi5Nm6nI+jdJTTOfmwdSvOKytM0J3qq17mbOb7ZInhTlU01zFfHWCKkok4nXDUoW
	 TfyP7QHTwzPVAjFQeJarQazdkt8pEznU4UrahcZ9i4AzsZTEiE0tvwZyVGza3h8DoAkmp
	 gOgt07jMPBKzYEe8HOJ9pT0BX2IkgA81tDmaNOGMrtphJV0ZR+a+xhWI3asHvFVsqIXH1
	 LCJkMgkamEbnNES4lHYQLPkZUYuvO+iAQ8+z9GY9rpDxUmkiuFj5ehPyODqoNwR6wAWzd
	 0Qy2o/bSyrf0UKeS1HcfcmIpIjC65w/i0+VRlIMLFXvpyf5DGjzRcuFXYtKGgXpYxxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YODeVGk0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DBF606A31D;
	Tue, 15 Dec 2026 14:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YODeVGk0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A8E1F01566;
	Tue, 15 Dec 2026 14:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344651;
	bh=GhBLdxr57mVTIICaZbI29XCejiC1KJ33LyXDQy4Jqlk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YODeVGk0QqK5fBFk1E3uNeNUqBwToily7N+KtB1DCDKS1/XgWyjgjUuSdfl3z++/p
	 Y2DGwVTupiq92b+AHLPgMUuWARwo0HTBOTvouWq/zmopWtPIKnDSldutP4iu3T5OZu
	 KpDg2RZvrpFw15Yw74o1CjcBn+T0Cao1Kj1yF9Lhe3qA0jbrQNrXuwJRtAIpUX9fCn
	 8uxnAbHCpvZmcH6w/lmudq3ZPpdw9Xi6Ood5k1VFS+q1g3GAhO3uIRsSLMk0WfRCPb
	 pQs4OK6vhyvbwxnuqp6K37omYemcPczteV1tL3wxXquDWwjOWfJwiMKLvoikZR+VLD
	 LFIeEZO8FjVIA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 14:22:48 +0000
Subject: [PATCH 2/4] mm/mprotect: do not add error to page count on page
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
Message-Id: <20261215-sashiko-bug-fixups-v1-2-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2363; i=ljs@kernel.org;
 h=from:subject:message-id; bh=Mw/xKepR85WRy1jh81mOyeQfSKf4kJRprk3wb1CK874=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVfUtXVkfderbc03Rn8JlpisFbrT482aR1ve+PxT7bq
 e8lin6t7ChlYRDjYpAVU2R5/kV8f5BI2LzOC/5uMHNYmUCGMHBxCsBEuI8z/FNqqo0+saue8+TJ
 mMM6G7uilpdmOv84nzC5YcPrjV77SzQZGfaHW2l4MDZtlFr1f+vqyt83DW1FI4S81/74cHIWg7z
 kY14A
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


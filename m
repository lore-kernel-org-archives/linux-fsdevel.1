Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741589;
	b=K12Ca7CINyOHKwW30Dj8JJJGIQgdTY1IO/oE1p882Bt37P2VF7Z+Zv2IzFf3k4epZYsG
	 V7CQZ9Z7QwQ32KUcVfRvsSmhhyXYf5s5giRd/v5BIP1znJ0/G/MhgnyrUnkkp0vP7CNkW
	 OlHaY30ct/PhMMVPEfLzuYmt0APn2vok/ZthkM1oP3ycu5L+n0E/ML7BdLg8Pn7hvkWfm
	 TKK1wEOcfQ4kRpCprxjmtlZbvZ9rlfRK9BPPCNxDFSt4H6/KiKhI+g28jb4ZoevrfxUP2
	 jFUlYOJ+NZnL48J/17Fq0SThPWbsPP4oILNNeetghUgUsJ94LzLUDQMA4JIwKcafzHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741589;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9Mn/GrK+u8x2JNNkxhk1w4ZTPDI6tIa2maENK1sb5bQ=;
	b=A0MBlqdV6Dx5vzzExedqEr1n+/vJnIjA+XJvOSLptr47aPTcD+H97hoEhw9+tLBDCHhd
	 Cdxjkl0IyQg4EVcl+LlK5XXqNF+J+LUPTLD78tz2/QMcpRrPk+BzxDPnwjbb4jfZHa5HY
	 KcGhu1O/o8ngXz9dKaz+JmQfPfN0ZHi3/EZteePeoMPFVYx2Alx14r895QkrcbNzeimFJ
	 /F4i6iUpLJaifiA1AgUx8YBH12wNCFbHHcl7k/tR8RYF4VjSFh8fxrDJJQFkPO2BSKwhy
	 7bqQpSgYaehuQ08cg+jsKSqOxjshanIhczZGKoFFW3hDFaLrx7QnplGaqYQxyc6EF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPcHIiaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E57606A31D;
	Tue,  8 Dec 2026 14:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPcHIiaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1098D1F00936;
	Tue,  8 Dec 2026 14:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741588;
	bh=9Mn/GrK+u8x2JNNkxhk1w4ZTPDI6tIa2maENK1sb5bQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HPcHIiaC/2F+QeI2wV2INRyEErmAWBE9+FEzovX3d4D2S3hKFJPxdyALi1c8/WYrv
	 nUKUHoN7buhYPBaGgG8csFf/R8wz70IAxa0JnxpY0chFokUQUCnv5uk24yaYQDzhMW
	 lsBAhgKYjEZ9s+Gj0gmnndmfV67tqnW+EQI6m/mZkHJHXtbHHRmfGRK8AHafHuIPvj
	 F2niyHY5idyIasyiviSkFvIZ+1oXmJtN4juzSfRuIm9mRRQlr+puaFBCLBPDly8eFE
	 +UAe/bA4BSl6vnZfJzxwFIPyVKPzrFgQgIREeUpjl0m3bp/XchiOmcpAXUh9Nkd4Z1
	 uHHHTcE3OjdiQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:03 +0100
Subject: [PATCH v3 11/33] mm/hugetlb: fix truncated copy result in
 UFFDIO_COPY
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
Message-Id: <20261208-hugetlb_fixes_2-v3-11-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1785; i=david@kernel.org;
 h=from:subject:message-id; bh=yHz3VG4R+5jDix2Aldx4LQtWwj1exNNKgRnSy+uh8dE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCX2MfA1Wy8u3275h8nhpVfhyko/fRHTDsNIbzY1E
 4bbvwU6SlkYxDgYZMUUWYKC7xu8fLmuttqNjxlmDisTyBAGLk4BmMj9kwz/9Pp/vtdmXPfdtjZ8
 Opeib0nJhdvvBZmdmKutbZJTxI44MTI0rci7KmqxKfC++o6T1lX39s6xkRTeLBS+4OPtBPl7Gny
 MAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

Folios that span more bytes than can fit into an unsigned integer (e.g.,
16 GiB folios on arm64) are problematic with UFFDIO_COPY: the result
from copy_folio_from_user() can be truncated, possibly indicating
success instead of an error.

We will then continue with the folio that has stale data, and make it
accessible to user space.

For example, if copy_folio_from_user() fails such that the number of
bytes not copied is a multiple of 4 GiB, we'll get an effective ret ==
0.

Let's fix it by simply testing the return value directly.

This has medium urgency, as it's an information leak.

Fixes: 8fb5debc5fcd ("userfaultfd: hugetlbfs: add hugetlb_mcopy_atomic_pte for userfaultfd support")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: cleanup code and description ]
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 3a6b1af3f5c75..c3478c4d3eccd 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6608,11 +6608,8 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			goto out;
 		}
 
-		ret = copy_folio_from_user(folio, (const void __user *) src_addr,
-					   false);
-
 		/* fallback to copy_from_user outside mmap_lock */
-		if (unlikely(ret)) {
+		if (unlikely(copy_folio_from_user(folio, (const void __user *)src_addr, false))) {
 			ret = -ENOENT;
 			/* Free the allocated folio which may have
 			 * consumed a reservation.

-- 
2.56.1


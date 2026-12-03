Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298048;
	b=pkARA8ZVqaFR9QZR6Hxxsm4a3gzN1jMnSDnIL0bMto5I+F4pZ4CNQGUb0SpCAm5nGbq9
	 /exnFGz/dfss5sRSilh4s57WXquYAl8EQSb196BYgQjEGwN55TEGMvSYIfCVX0Kc+PmXb
	 Ys6/nIKHMtqTPgHtk2izMjjj1tLeAqT1Q0DShTOcfi4vcOsYro/oQDYSz2Izmd1OK9fqE
	 ++q6pOr3nFcaxeZN3OUrEVRVW2Sy/RikMeDvINYPbz9+eSIPIJ5a5t3CvKfUZVczlTtdI
	 hHQ/QaDUaX63eRNwPT/qpCo17djftImIJy2pwiyqw54iRpDDMPPBmrzvXJo8sjMOuwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298048;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cSqD+8UlskTv7mgdCc9419Y7CFLuR7TGiO3s1qop0oA=;
	b=U8MEQOSk72z+9bUXzCSeknX+VX27Bph3tL4Ie42ewD1C1fgiMeZH24vQ3JJr7QQw3r7O
	 EktB5bFCgAxGFx624VGRDRqTgG2PsBP2+68mkF3tcZYugvM5sXl+MMUwNyzub9RvZZT8x
	 UhEo/l8YAjgYGjLYUvwUo0VOKBL+3J4QsPk/CrcxR7v6AV7/gOYZrqpYQ45aWh/oE9qY+
	 +j0KDZnq3iRct8RNk8dh6yu6yHy/mZRFyJLHFMX2NOCvAKAJD8g/hwJFRUSkOrZ3bX/uB
	 VpOn6yhfa4MLpjcfjL5TSA/6qCxMXOQ4/17N+YM5jwTSUMwC1mo6JaBJxEwQEtHHo4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNK278Ja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B609606A32C;
	Thu,  3 Dec 2026 11:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNK278Ja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD17A1F000C1;
	Thu,  3 Dec 2026 11:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298048;
	bh=cSqD+8UlskTv7mgdCc9419Y7CFLuR7TGiO3s1qop0oA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JNK278JaWgOMtxl/V33jdFG8G1cNKgFyxK1uCHCJ64JoEERMRur79Z7pzcyEckEQZ
	 LC4dIjjnqPQgcvtpUt6wwQwdPWq8WzQZEVUz5zChi5LNXa3jnA21xgqaoyQlMXnVrX
	 GJExm3ua+eyprRgz+coef5rnN+hpSCoYdNeYeKyag/SMeZd94yaRr+053tkOY+DA16
	 ldpFKY+A2M9Wmlr+jZ9Ehpb69wr6uQSd8LAkncDVAdcgpKDaLF8swlSt/mHZZzTJOo
	 H7grp+eK9AI1wcgQFi+psdIsyJ8s/tb1fQzb7PdYjNZuKhQxWrHt51LdVXGYhR608q
	 2uOvjA3D7WfvQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:35 +0100
Subject: [PATCH v2 12/35] mm/hugetlb: fix truncated copy result in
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
Message-Id: <20261203-hugetlb_fixes_2-v2-12-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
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
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1725; i=david@kernel.org;
 h=from:subject:message-id; bh=gA5tkQZRd1kz8/a13j8lIpyXcJc5fu4c77Hn2SDlCxQ=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6qNYzy8DlnmTjV6q8as6t/x9IblXqvyxBOtHcwXu
 soWy5h2lLIwiHEwyIopsgQF3zd4+XJdbbUbHzPMHFYmkCEMXJwCMBEXUYb/2Wftdl09U7HpetOq
 vpmLGyI7QwMTpj3ps+qxikrd8WduGcP/+MNzjnn+4TtavWDpes6//Is+vaj/YX5Y/+0HKZu4gNd
 TuQE=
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index d7ced61b4d2d4..0d242ebfb07d2 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6606,11 +6606,8 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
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


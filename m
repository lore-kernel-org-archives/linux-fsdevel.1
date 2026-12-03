Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298242;
	b=xjEimZl0/g/668VuK0L9SH+l1UpQ8S4UtTxl4xZW1sl6xeIT1Ulfhq65t4j6mMlld9+9
	 0RnIpvIdrteITyH5eBeyyriVX9TgPugpfu6NzcAuTeCEtU08yKP1X4HtWvOMbocizLb95
	 booDqNw9Z9gVfcoEJsWftRzkARq6jWMy11DqxMdX8JezK1htrlY1//2QPNzPT+ba48ywm
	 80nhuOpiotGMcHelWZbiqqfD0SgDEHlxArxThlXPmA6q4yTmDW8RgJdx5ZNPMr0vMj7ga
	 6KI+m8F3iP3XeGZTDnJAiySISwDGxTDQUOcH1bQ0oDZdrxTgIIxsChWIA4zwaQXVFAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298242;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8Tgf1pN8sfn1efLgV+7U6ilVJ/caH+tEHVo6KH+bBr4=;
	b=ZMDBpo4xXkj+ECpdfL62ExBNTdIZZK9scI6uiFbvRDxsqT4d2BMKpVQHNeFHRo9xhJLs
	 /CnfY9y9S2AmlCcj1fHK9WegnUQcFBQ94hltO1fU3TsLCR5sv1j8Spw3k8vPhCedlNv4d
	 w/EhL+61nfbdFXC1zVC70sguDTvpmu41nWe77ORvKdx0jiYHYegY1nXPbHKUz0dzX+CvK
	 l19VF+H4Owk2EEwrehQMk6ea6VnQx2LW27SOoibDHW2X5dhcaodIBWCI1TnftkbU78nrC
	 Dq81sI2xjKSQ/ijknwT/WNXM3b6/YOgL0Fi3lQS9/zMi3F/n+r9+/UbcBQy34ATfhVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pi4nG7QS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC973606A322;
	Thu,  3 Dec 2026 11:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pi4nG7QS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3711F00893;
	Thu,  3 Dec 2026 11:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298242;
	bh=8Tgf1pN8sfn1efLgV+7U6ilVJ/caH+tEHVo6KH+bBr4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pi4nG7QSzbwqXhWgsXMgUMDyEoMVip5B1cCnEbrOoBum/eNKSoXDphFgAi9gzj7w/
	 tIFK4kqQCKssM/h5mWHs7KuHL+DeG4x1je4lQeDL64WgN8yhmJZnDhS1sOsi7H3re6
	 nWWAACHTRwbi+8Uqj7eJau4r8F639tophTjbo7EoOM1mn/fyKFG6Nqy4cWP842Pb+C
	 pksCiRbyDGDIJfVzUDIXQE2ATAfdcxei+jBvTqtnGMqZRB/IFV7LOR2ljNYF6HRUjn
	 7iYz8N2s/wtZlXI65FhViYc7e1YC+BJeYaUsJTVtZ6oFaWlT9jB5lZEvRP0DVWjz+j
	 T4G8PWB2gdbuA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:48 +0100
Subject: [PATCH v2 25/35] hugetlbfs: zero all hugetlbfs-specific fields of
 new inodes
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
Message-Id: <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1988; i=david@kernel.org;
 h=from:subject:message-id; bh=L3FmtTp0eA4pMgQte1kfYXPqhWGjJkywd8IBkd8UGzE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2oO+y3Uyz085ZSN1fWXSnnP7XzCPZZMUDtj+mDXw
 u07Pyx43lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEkuUZGc4eac6VC2k98/HH
 2T3z5Pqsvrleyn825wxP+RneORJC6Q2MDO/mFrzs6eMsZWL70On9ptf0RsLKvx8CDujEnt6vYy0
 vxQMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

hugetlbfs_get_inode() initializes the seals of new hugetlbfs inodes, and
the hugetlbfs inode tracepoints record them.

However, we don't initialize the seals in two cases:

 (1) For the root inode through hugetlbfs_get_root()

 (2) For an inode that alloc_inode() destroys right away because
     inode_init_always() failed.

Consequently, when such an inode is evicted or destroyed with the
tracepoints enabled, we record stale seals, and KMSAN reports an
uninit-value.

Reproduced by closing a hugetlb memfd with seals, and mounting and
unmounting hugetlbfs with the hugetlbfs_evict_inode tracepoint enabled:
the root inode reports the seals of the memfd.

Let's fix it by zeroing all hugetlbfs-specific inode fields when
allocating the inode in hugetlbfs_alloc_inode().

We can now drop the manual initialization of resv_map in
hugetlbfs_get_root().

This has low urgency, as it only affects the tracepoints. No need to CC
stable.

Fixes: 318580ad7f28 ("hugetlbfs: support tracepoint")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 43d79c9ea8c1b..530c18430cbd0 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -905,7 +905,6 @@ static struct inode *hugetlbfs_get_root(struct super_block *sb,
 		simple_inode_init_ts(inode);
 		inode->i_op = &hugetlbfs_dir_inode_operations;
 		inode->i_fop = &simple_dir_operations;
-		HUGETLBFS_I(inode)->resv_map = NULL;
 		/* directory inodes start off with i_nlink == 2 (for "." entry) */
 		inc_nlink(inode);
 		lockdep_annotate_inode_mutex_key(inode);
@@ -1207,6 +1206,7 @@ static struct inode *hugetlbfs_alloc_inode(struct super_block *sb)
 		hugetlbfs_inc_free_inodes(sbinfo);
 		return NULL;
 	}
+	memset_after(p, 0, vfs_inode);
 	return &p->vfs_inode;
 }
 

-- 
2.56.1


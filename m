Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741749;
	b=OMl+1z0Joq9fGrPYxqaaeisSsmftJGwXG0XHdZzag59WUARii3EFNrT980Dcr4BY0Geq
	 BBhd1Hqa725P+FfwNrWkt15jN3Uy4d1PKfZJHzutUwKruay6xR+vsKbjP0QYTNLssUfKe
	 lVesEA2B5nl1aCih9RVPIdrFkEcO6/iF/+YiepN2+chee3urHUzT9DK7H+OwJnEmHejXV
	 sut8NEmjYaGnKRaLF23h7WNYybyA0IPbRehtNbxkwSxGc1RScHrQXNIeFaUYXcvTlwwK2
	 maFDB1dLYi/YUY0u+7U4K6CxwXdr6evp39bifXjYQzJ2HJt8wPc3i/aR7eEerRl2xPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741749;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8YcIU3xTc6iNTUsNBzZJhwiH+5R6kvCt130BWZRUiMY=;
	b=oaEXtOKk0T/WqyNscVsq2yWmhCLcauloVvUgk9oE7te3ULYDAZLgZOTwqoNy+WKh33a3
	 I2zFj9X5Ppl7JrkqdLn22vA8A+2mhYFxGh3S2PGPm+1yrtkXJXtvmI1+YCjkk3/V0+PqZ
	 QBQavGUxXUob6E8pIYw0nndc2Th0Nv0625YfC6P0Dd3987XDjC4gTtI2X/O34FnKj4pph
	 aG/RwA2TSLbYAbLO9AKr47dl2N2Harl2KwGC+tg3E9TE6Lzgyk5Xx4LacI0zRD7Nqh3BC
	 /yYS+LfThSE4KgBfEPiQ5m4KEgqrUqHOaVvSQzMEp6goV38HaMAo8JIlLjibG3JfJAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTEREhFf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0BC606A32D;
	Tue,  8 Dec 2026 14:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTEREhFf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06A61F00936;
	Tue,  8 Dec 2026 14:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741748;
	bh=8YcIU3xTc6iNTUsNBzZJhwiH+5R6kvCt130BWZRUiMY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XTEREhFfseF1Pbo3ULSNT6Ys7X3HJtRqI9x59ocTOJKVNcLJ+xAeZ/pU2dKRnTXAj
	 v5QQLyq1uaU1cLtlg/2hvprWmMa+OxS/sfKWWhoLnBdba0BnkSeEXHDQYoEX3QxpDW
	 fNWSjt/J4ULGEPcAiSyPQJ8aLwR0koa7chVkHnZtouqCx3xDoTJeWh3a074fanddH1
	 p42yImFi51/zBR1nTjjeCot7ClC51VNiORKpKBYieuHoGL6WFpBLws2ZWE1LSnHS3L
	 G/hdmLRbh8uXAxQjA3iMf8YfB2CQ/CfolcyycVpa4QY2Z4DW90PhOOfA+CPr6i2EWq
	 xDUWH+kVsLBwA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:14 +0100
Subject: [PATCH v3 22/33] hugetlbfs: zero all hugetlbfs-specific fields of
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
Message-Id: <20261208-hugetlb_fixes_2-v3-22-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2107; i=david@kernel.org;
 h=from:subject:message-id; bh=6RuAFvG2rZ33uwsbaiG3O9/NkQWAC222CCsp/VJaUHM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCVzWx677uxmf6posKRO9au5yJe9ZxlaXwf0KJ9lv
 LxI6TBrRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABPZdpaRoUFSwuef0YIMh6aV
 sikmjqnzRJYlNRtN+F2lXqDoWZwym5Hhau+1hEi20Cs1kbMYttlOmVKo78vs0qLOeNdmQUS/ZgQ
 LAA==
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
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index a63697bb43068..6cc41f77d45b8 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -903,7 +903,6 @@ static struct inode *hugetlbfs_get_root(struct super_block *sb,
 		simple_inode_init_ts(inode);
 		inode->i_op = &hugetlbfs_dir_inode_operations;
 		inode->i_fop = &simple_dir_operations;
-		HUGETLBFS_I(inode)->resv_map = NULL;
 		/* directory inodes start off with i_nlink == 2 (for "." entry) */
 		inc_nlink(inode);
 		lockdep_annotate_inode_mutex_key(inode);
@@ -1205,6 +1204,7 @@ static struct inode *hugetlbfs_alloc_inode(struct super_block *sb)
 		hugetlbfs_inc_free_inodes(sbinfo);
 		return NULL;
 	}
+	memset_after(p, 0, vfs_inode);
 	return &p->vfs_inode;
 }
 

-- 
2.56.1


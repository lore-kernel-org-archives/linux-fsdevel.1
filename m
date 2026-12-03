Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298227;
	b=VOXy6MrLXNeZBrTGkB3dodSRtlOv3qY8mglvsf50yPXEEHcQanxZnp7mKvx1IqkPgIGi
	 NRwC+KM5dVnJNKZ9kCgq3vn7z+CiVcZm2DkrcsIeyay+Zi03WivB6BtjnDuT35tGQrzIg
	 4nS238Rmj54kM+RPYmKG88eV9NIJXV+MOtUHCEkP2EKyMJxW4W1waHxzu0yyG8ojMs+5c
	 jMuVKSrO18nnj1WjJteVzRSiU/LtwNOj8SP6YXkZBLsmjo9i729p5cJQn0uMUx0AVXngn
	 JhpuRSlWJFCvM+RNg4mgX3VWaOqtZX7QdlugG4QvCnbYTd+fJsamK0TX/4+PtUtrZjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298227;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Jvq+vNQewbtHVGyIef64gK+a6JDiL2cwp67hv52kT5M=;
	b=G2Zdr/LxVqsvFxjwA7BNOlhUL1/LiPW+GXqyg0PnuHwZmFwOC2NdkNOjFyMA9A3u/SwZ
	 ZJIy+9chb4qng4DHhSYsv95L5lZwqboZOCeMsEFDY57G1K3Axp3Nd3ez8KpY3Hs71ItOv
	 8PwDC6Wgujl362U7gygQodZuxzTqIRx1rCzOmmyl9RenQSQcg3DKETN25YmHtWJv/vUHl
	 I9mwJvolaBVwu8VG8QMW6OY8Vr4oUme2kd/Lb1KTrPYe6AZB65xhWwCtpI6Oruv8BgfZf
	 1R2Kl8jAACSCCCiKDQmBFJPhesorlVoyo/BUCUWEumTlZ43JaJlkJ05Uc9C5P4/ZRPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VW60F+ZW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EF8606A32C;
	Thu,  3 Dec 2026 11:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VW60F+ZW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698E21F00899;
	Thu,  3 Dec 2026 11:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298227;
	bh=Jvq+vNQewbtHVGyIef64gK+a6JDiL2cwp67hv52kT5M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VW60F+ZWOwV04R+QCgOt9X1vmjyt0CdDrCd02mL9omgOYWBySTVT/ha30B3y08wC5
	 v0X8aRz7jO9FwVSfsQf9oInK9QEStbaNeQctI2+nWkoNksDhaFZe63T/L6xuZnMJFJ
	 hVp+42WJvp5nbA7UMp3rl+2UvkaAXLXJQRe6gG9Lcg9dmKyDULQoRWI97ohOHRnsBZ
	 vIuwlqi801FbGRHAfx7MKSsy8f+SanIAhNuGLwFolfLeskWgYNX/fuQ25kCu40EktH
	 B43L02tvrnoHMy55zstTt27kPp5rcfl9E49w1Zsk62V2SMHZfSzCw5NHOxUji6rR2F
	 W/x1j7kfAiQiQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:47 +0100
Subject: [PATCH v2 24/35] hugetlbfs: seal SHM_HUGETLB files against growth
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
Message-Id: <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2124; i=david@kernel.org;
 h=from:subject:message-id; bh=hiFyciv647SXFup25ph/9gFJmehRi3OM82EigmjU7kc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2pscxvaU16bMMmIXX9WqbL/0qHV6pYZe87muCU/O
 LLC63ZFRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABNZxcfIMCH0+OcLFbMcuq+/
 vnen8KrJjfsLT3p27/18jm9PlnJj7idGhlkV9ZyXBbbk/d/2Jf+1hPxLHefPcc38SixO8yfK2ay
 fwQEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

The size of a SysV shared memory segment is fixed at shmget(), and
do_shmat() relies on that by mapping i_size bytes of the backing file.

However, with SHM_HUGETLB, the hugetlbfs file can be grown through an
fd obtained from /proc/<pid>/map_files with ftruncate() or fallocate().
Also, remap_file_pages() with a pgoff beyond the segment can grow it,
because hugetlbfs_file_mmap() grows the file to the end of a writable
mapping:

    shmget(key, 4M, SHM_HUGETLB)            i_size = 4M
    addr = shmat(id, NULL, 0)
    remap_file_pages(addr, 2M, 0, 6M >> PAGE_SHIFT, 0)
                                            i_size = 8M
    shmat(id, NULL, 0)                      maps 8M

Later calls to shmat() will map the bigger size.

Using /proc/<pid>/map_files requires CAP_CHECKPOINT_RESTORE, but
remap_file_pages() does not require any privileges, so we focus on the
latter.

Let's fix it by setting F_SEAL_GROW on the inode when creating it for a
segment. remap_file_pages() beyond the segment still succeeds, like for
shmem segments, but accessing pages there now correctly results in
SIGBUS.

This has low urgency, and likely nobody ever ran into this in practice.
Let's not CC stable.

Fixes: c8d78c1823f4 ("mm: replace remap_file_pages() syscall with emulation")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 5f44236785b5a..43d79c9ea8c1b 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1561,8 +1561,11 @@ struct file *hugetlb_file_setup(const char *name, size_t size,
 				    S_IFREG | S_IRWXUGO, 0);
 	if (!inode)
 		goto out;
-	if (creat_flags == HUGETLB_SHMFS_INODE)
+	if (creat_flags == HUGETLB_SHMFS_INODE) {
 		inode->i_flags |= S_PRIVATE;
+		/* The size of a segment is fixed at shmget(). */
+		HUGETLBFS_I(inode)->seals |= F_SEAL_GROW;
+	}
 
 	inode->i_size = size;
 	clear_nlink(inode);

-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298063;
	b=0RTpfrMDEXqyAfi8GFwtsdjL0te+q7w0YZ3Eq7dTz7h9nCYQ5gPd+HMalTUKo1VpJluS
	 Qi3Lk2Y6O3al3xS5PJsSlrNq3HnIhq+7zCzG7qf35I4HMNCutcDBJqdySV/cumVIWG0M8
	 xWy5iqX8W6JS+96QsSjEyYrGHCwvzdLQMm5UTwtGaitX0FyNVhLU8NpdMb5g83DhqmPio
	 rHhVMEpPlUYXGfRcZ0FjoE1bSvHu7/LPJNojaDiIJNrKKLOKa1i1lC2aBkkw2VrBH+rvR
	 n5dpTZ3HE3xxELj/T8zMypeB7lGo4pVHOMoIJgxAJvueYSBdV8in8APZWt2ij5tkf4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298063;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4y90YBpANoENJFb4rl/22Ueirujk6FJMXuiCYOWobjo=;
	b=3Y2C8Xn6bx4j11WEwbHbfKPF03GiMCywgR9U7UwRX/BBWtB2AVsuOBnKUiYhSkpIhFeI
	 2yYpNNm3Ip7S/oYlhb37kKyRI3RA72yz50jDU7kZsthtyRBzmu13z7KNSzrVPIVbUIAxn
	 4ELDj7wAWCdsnW4YFskALETBSTTLYUUT9/ppAVBsNEKT4SP6RWZenyzNpihOacHWnCQtR
	 1ubmUX6lsCehQh8vx4W1w/weG9CyhpnKV6f4Lwb6/y2ewRfbcavClRYmjI3IidhhEwv9R
	 +YpaxhrLXXv7CIslWq6KZDI4sLieqtzL6dJZ8PjHjF/ffr8j4JJXMdGqN/sxZUqVzhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEgcWshi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C373E606A322;
	Thu,  3 Dec 2026 11:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEgcWshi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A39A11F0089A;
	Thu,  3 Dec 2026 11:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298063;
	bh=4y90YBpANoENJFb4rl/22Ueirujk6FJMXuiCYOWobjo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cEgcWshi680i3RJnrStYAMToln58Jt/ljEKJ4AN9ctX0xBgt5Zvja4KDcnXViDCYu
	 FK+Cu2DZicl2xN0nZobLJApJpJj4/YnIpw0ueSzXHMlzVKk1gxnApWQQYLt3F6Pq6N
	 N0PufUdGuTakHMwBoKamq1+sjQZR5utNvYQhttDxnYn2CqgjukyX4r9qFOqpxnBs/4
	 hAvdghhuiFsH6b9g34Z0ikOQbn1Kfni6Sa/6FGQSXt5Uj2ktr4QXiw+VDrE+IDuf8k
	 bpjhJzXO0ny5/Z78CG1vOgjuHZEJnQWECCuk5xLFLBU2p0aohQRMF03zlHRzQuDodT
	 uyBbRT1VxBCXw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:36 +0100
Subject: [PATCH v2 13/35] fs/proc/task_mmu: don't clear VM_SOFTDIRTY on
 hugetlb VMAs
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
Message-Id: <20261203-hugetlb_fixes_2-v2-13-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1940; i=david@kernel.org;
 h=from:subject:message-id; bh=Jmv3/qrA6LjZ1O9FVSGfrO/6xuhD5QpPFS2DCeVfBmw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6p5Qy6vWKq9Smf6kyeHvez8hKezv34S9vjhDI2NL
 3g+lvrXdZSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRtjkM//MtWevPGtjwb7yV
 0mAsFGSYtUbb7vyubz/3drivzitbmMvwP2R2VQpP1nnzWxLrdr9fUyN5vdImbn/r6TVn+Nzjvl8
 NZAcA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

hugetlb does not support soft-dirty tracking: since commit f96f7a40874d
("mm/hugetlb: fix hugetlb not supporting softdirty tracking"),
vma_wants_writenotify() ignores VM_SOFTDIRTY for hugetlb VMAs, and
clear_refs never clears the soft-dirty bits of hugetlb entries.

However, clear_refs still clears VM_SOFTDIRTY on hugetlb VMAs. With
CONFIG_MEM_SOFT_DIRTY, a FOLL_FORCE write to a private hugetlb mapping
without VM_WRITE can then loop in __get_user_pages() until the task is
killed, with the mmap_lock held for reading:

    __get_user_pages()
    retry:
      follow_page_mask()
        follow_huge_pmd()
          can_follow_write_pmd()
            pmd_needs_soft_dirty_wp() is true
          returns NULL
      faultin_page()
        hugetlb_wp()
          set_huge_ptep_maybe_writable()
            no VM_WRITE: the entry stays as it is
        returns 0
      goto retry

Let's fix it by not clearing VM_SOFTDIRTY on hugetlb VMAs, so we always
treat hugetlb pages as soft-dirty.

This has low urgency, as the loop can be killed.

Fixes: 052ccfbcc6cd ("mm/hugetlb: support FOLL_FORCE|FOLL_WRITE")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/proc/task_mmu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index d2a524c6ad4b9..de8eded04e32a 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -1802,6 +1802,9 @@ static ssize_t clear_refs_write(struct file *file, const char __user *buf,
 
 		if (type == CLEAR_REFS_SOFT_DIRTY) {
 			for_each_vma(vmi, vma) {
+				/* hugetlb does not support soft-dirty tracking. */
+				if (vma_is_hugetlb(vma))
+					continue;
 				if (!(vma->vm_flags & VM_SOFTDIRTY))
 					continue;
 				vm_flags_clear(vma, VM_SOFTDIRTY);

-- 
2.56.1


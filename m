Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741419;
	b=wgc1s82dz/IfMmb8N6cbb+7y8MaB2pKDK9qDU84btZHhGhajF9XmT05hR63eXgB4Qa+g
	 WbEt1YZNJO5WlVk+JfnL3GqKgsbimA/F84+CSVEspLDsVkDPQGTTnHYf2CODASwCp2+4m
	 rt3V86PAyvC6TjN5tDds6vXyfyV6UieZgF2jTzbh6jSg47sEbV9yTFL78Q3hdaPhv4Vt4
	 2TtueBw0DaDvJDtZGDFY93n4mOwqkvt0NVTn2IUNhtGvsfBOlzsovGu5c54cJKX67lQw+
	 GBwiOJKXZ+eR5kfN3Uiz9pX87l5ya6sxZp3dGmdqe9DQUlqRnsHxajOlKVMtPxAkIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741419;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ad7B1P0CE9r56gFnIhIaKqO+/wTSZHVYq5FnC4SvRq0=;
	b=heJFFRI4io3DSr+GFFjbRC1KfqR/a8GV6alKPQqwAx1prP5Y97KZbQNyX60juxxSxqXU
	 w1VeOtoWy6ArJdW+RgG4BzwOo/qHq8zhZpRCNDdPDZCQfLXa5gszhiepEfhziFPmOWShE
	 fStF88jFgb3EdJpMCy6wFZjjuV5lys+0RJ2kFd5TGInSDwx3J2u2RxogMnEsrkYcPPfxf
	 +SG76BVgFzsU+VFr3szjF5yZH988/4NdnjqIlpVgR84UfxO7NWeF1G9Rxd9d+Ii70F6Jh
	 S6zD6uolT7g5t/2wfIfbV9UuxEEsac50SyRBSXA0Pr8Q8OIKXLjkuDCW7LQ83XJBNmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+67GnIZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED14606A31D;
	Tue,  8 Dec 2026 14:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+67GnIZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3711F00A12;
	Tue,  8 Dec 2026 14:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741419;
	bh=ad7B1P0CE9r56gFnIhIaKqO+/wTSZHVYq5FnC4SvRq0=;
	h=From:Subject:Date:To:Cc;
	b=N+67GnIZdqtQNHbRfgkYUDmr2TN7zmE5cdX7IQiGUGjQwftiBxrI0Ht7HZT0SVSBn
	 ZFk4WUk29K63vNo0vNlOEOl4ZtafNOjA1dxucGF6FjWQILVgM3BMiG8pnoDe1SLcZa
	 yRvSTyJ5M+Jkh0GRqzwHdn3klZtUmm9GbSZKhgfQInP5DmR0VA6L5cXqPYXKQ5TF8j
	 vlG5C3LSWL16OrIKYyVg7NunpM1Oo/24exRk1LzMcsyJtB/ZFG6IqSgXnb30lVnrFW
	 /er6kYqV8HJOi1Rjr6k0FuZ6mrJSYWjA5Hb/s/TXwnY5SvlxnBPOZFh6tRLML5XzSA
	 BDBbOeRw8Wjog==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH v3 00/33] mm/hugetlb: various fixes (2)
Date: Tue, 08 Dec 2026 15:49:52 +0100
Message-Id: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XN0QqCMBgF4FcZ/3WL7depedV7RIjTX12JxqajE
 N89ZkSEl4dz+M4CjqwhBzlbwJI3zowD5Cw6MKi6cmiJmxpyBigwkRIF7+aWpl4XjXmSK5BjEit
 VqSxuYoIDg4elrYKcXa6f7GZ9o2oKTFh0xk2jfW2XXobdV1c73UsueK0xbWpsUllm5zvZgfrja
 FsIvMcfgCLaA8gFP2lNpdZKqRr/gHVd34KrMz8CAQAA
X-Change-ID: 20261120-hugetlb_fixes_2-26455c584f4e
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
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 linuxppc-dev@lists.ozlabs.org, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9432; i=david@kernel.org;
 h=from:subject:message-id; bh=OWUMG0R/v5NK7bFqK17lxQaSschJEwVrbCDlo5xMOOU=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJEVXnbl48OrxHbzfeFLr229N1DrjZ8Qpovg+cAE7u
 /zinQ/FO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIoQuMDCdMtnnu6mQS+TE7
 Wq+cUXfN7MTUXX4L9v7aEjL7ntLMw/WMDPP/OiUm3jp46aS/jMrdS1baBb9Ol55IEbzIp/3vd8J
 XPgYA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

Hi,

this is a bunch of hugetlb fixes, which I didn't want to send separately
to not cause a mess on the list. Most of them are from Sashiko reports,
and some found while working on them. Chris reported quite some as well.

I was able to reproduce and test most of them.

Based on the same base as v1 and v2 for simplicity.

 - Patch #1: hotfix for v7.4 (already in v7.4-rc6)
 - Patch #2 - #6: reservation handling fixes
 - Patch #7 - #10: folio allocation and freeing fixes
 - Patch #11 - #12: userfaultfd and soft-dirty fixes
 - Patch #13 - #22: truncation, hole punching, fallocate() and inode fixes
 - Patch #23 - #28: PMD table sharing and VMA lock fixes
 - Patch #29 - #31: accounting fixes
 - Patch #32: a hugetlb cgroup fix
 - Patch #33: a cleanup / hardening patch

Nothing here is urgent. A lot are low-priority issues, but we might just
fix them in bulk instead of getting random fixes for these things
upstream.

---
Changes in v3:
- Collected tags (thanks!).
- Dropped "mm/hugetlb: wait for deferred frees before failing an allocation".
 - Shaky and not worth it.
- Dropped "hugetlbfs: don't skip private VMAs when unmapping on truncation"
  and "mm/hugetlb: serialize private faults with truncation", I'll send
  reworked versions separately.
- "mm/hugetlb: return the reservation to the subpool on error"
  - Fixed the Fixes: tag.
  - Updated the HPG_restore_reserve comment.
- "mm/hugetlb: free surplus folios of other nodes on free"
  - Don't free surplus folios of other nodes when freeing hwpoisoned
    folios or folios in isolated pageblocks.
- "hugetlbfs: don't overflow the end of the unmap range on 32-bit"
  - Updated the comment above vma_offset_start().
- "mm/hugetlb: only check PMD table sharing for PMD-sized folios"
  - Updated the folio_maybe_mapped_shared() documentation.
- Added "mm/hugetlb: don't unshare PMDs without PMD table sharing".
- Link to v2: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org

Changes in v2:
- Collected tags (thanks!).
- Dropped "mm/hugetlb: use the VMA lock to stabilize flags for PMD sharing".
- "mm/hugetlb_cgroup: charge faults to mm->owner"
  - Dropped the RFC label.
  - Fall back to current->mm like memcg, and also charge reservations to
    the mm of the VMA.
- Minor patch description fixups.
- Added new fixes:
  - "mm/hugetlb: restore the reservation if vma_needs_reservation() fails"
  - "mm/hugetlb: restore the reservation when racing with another reservation"
  - "mm/hugetlb: return the reservation to the subpool on error"
  - "mm/hugetlb: report reservations that we actually added from
     hugetlb_reserve_pages()"
  - "mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking"
  - "mm/hugetlb: wait for deferred frees before failing an allocation"
  - "mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it"
  - "hugetlbfs: fix integer overflow when punching holes"
  - "hugetlbfs: don't overflow the pseudo VMA address in fallocate()"
  - "hugetlbfs: don't overflow the end of the unmap range on 32-bit"
  - "hugetlbfs: don't skip private VMAs when unmapping on truncation"
  - "mm/hugetlb: serialize private faults with truncation"
  - "mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON"
  - "hugetlbfs: zero all hugetlbfs-specific fields of new inodes"
  - "mm/rmap: don't fail unmapping hugetlb folios from private VMAs"
- Reordered the patches by topic.
- Link to v1: https://patch.msgid.link/20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org

To: Muchun Song <muchun.song@linux.dev>
To: Oscar Salvador <osalvador@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
To: Hongfu Li <lihongfu@kylinos.cn>
To: Jinmeng Zhou <jinmengzhou22@gmail.com>
To: Mina Almasry <almasrymina@google.com>
To: Davidlohr Bueso <dave@stgolabs.net>
To: Naoya Horiguchi <nao.horiguchi@gmail.com>
To: "Liam R. Howlett" <liam@infradead.org>
To: Vlastimil Babka <vbabka@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
To: Michal Hocko <mhocko@suse.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
To: Vivek Kasireddy <vivek.kasireddy@intel.com>
To: Mel Gorman <mgorman@suse.de>
To: Hugh Dickins <hughd@google.com>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
To: Dave Airlie <airlied@redhat.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
To: Andy Whitcroft <apw@canonical.com>
To: Roman Gushchin <roman.gushchin@linux.dev>
To: Barry Song <baohua@kernel.org>
To: Andrea Arcangeli <aarcange@redhat.com>
To: Lorenzo Stoakes <ljs@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
To: Pedro Falcato <pfalcato@suse.de>
To: Jann Horn <jannh@google.com>
To: Guillaume Morin <guillaume@morinfr.org>
To: Yang Shi <shy828301@gmail.com>
To: James Houghton <jthoughton@google.com>
To: Rik van Riel <riel@surriel.com>
To: Harry Yoo <harry@kernel.org>
To: Lance Yang <lance.yang@linux.dev>
To: Axel Rasmussen <axelrasmussen@google.com>
To: Peter Xu <peterx@redhat.com>
To: Sasha Levin <sashal@kernel.org>
To: Kiryl Shutsemau <kas@kernel.org>
To: Christian Brauner <brauner@kernel.org>
To: "Steven Rostedt (Google)" <rostedt@goodmis.org>
To: Hongbo Li <lihongbo22@huawei.com>
To: Gregory Price <gourry@gourry.net>
To: Zi Yan <ziy@nvidia.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Rakie Kim <rakie.kim@sk.com>
To: Ying Huang <ying.huang@linux.alibaba.com>
To: Matthew Brost <matthew.brost@intel.com>
To: Byungchul Park <byungchul@sk.com>
To: Alistair Popple <apopple@nvidia.com>
To: Andi Kleen <ak@linux.intel.com>
To: David Rientjes <rientjes@google.com>
To: Joern Engel <joern@lazybastard.org>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org
Cc: linux-doc@vger.kernel.org
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: linux-kernel@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Chris Mason <mason@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>

---
Chris Mason (8):
      mm/hugetlb: fix truncated copy result in UFFDIO_COPY
      hugetlbfs: fix deadlock between hole punching and memory failure
      hugetlbfs: recheck the vma range after the lock wait
      mm/hugetlb: don't zap non-present entries when unmapping a folio
      hugetlbfs: seal SHM_HUGETLB files against growth
      mm/hugetlb: unshare PMDs of a split VMA if allocating its lock fails
      mm/hugetlb_cgroup: track in-use folios per cgroup
      mm/hugetlb: resolve protnone faults without a uffd bit

David Hildenbrand (Arm) (25):
      mm/hugetlb: charge the copy made at fork to the parent
      mm/hugetlb: restore the reservation if vma_needs_reservation() fails
      mm/hugetlb: restore the reservation when racing with another reservation
      mm/hugetlb: return the reservation to the subpool on error
      mm/hugetlb: report reservations that we actually added from hugetlb_reserve_pages()
      mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking
      mm/hugetlb: always mark new page cache folios migratable
      mm/memfd: mark new hugetlb folios migratable
      mm/hugetlb: free surplus folios of other nodes on free
      mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
      fs/proc/task_mmu: don't clear VM_SOFTDIRTY on hugetlb VMAs
      hugetlbfs: fix integer overflow when punching holes
      hugetlbfs: don't zero poisoned pages in a hole punch
      hugetlbfs: don't overflow the pseudo VMA address in fallocate()
      hugetlbfs: don't overflow the end of the unmap range on 32-bit
      mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON
      hugetlbfs: zero all hugetlbfs-specific fields of new inodes
      mm/rmap: don't fail unmapping hugetlb folios from private VMAs
      mm/hugetlb: only check PMD table sharing for PMD-sized folios
      mm/migrate: check hugetlb PMD sharing in move_pages()
      mm/hugetlb: don't share page tables of a VMA during mprotect()
      mm/hugetlb: don't unshare PMDs without PMD table sharing
      mm/hugetlb: count migration entries at fork and unmap
      mm/hugetlb: stop accounting HugetlbPages once PMD tables were shared
      mm/hugetlb_cgroup: charge faults to mm->owner

 Documentation/filesystems/proc.rst    |   3 +-
 Documentation/mm/hugetlbfs_reserv.rst |   4 +-
 fs/hugetlbfs/inode.c                  |  56 +++---
 fs/proc/task_mmu.c                    |   9 +-
 include/linux/hugetlb.h               |  26 ++-
 include/linux/hugetlb_cgroup.h        |  30 +++-
 include/linux/leafops.h               |  11 ++
 include/linux/mm.h                    |   4 +-
 mm/hugetlb.c                          | 310 +++++++++++++++++++++++-----------
 mm/hugetlb_cgroup.c                   |  66 +++++---
 mm/hugetlb_cma.c                      |   1 +
 mm/memfd.c                            |   1 +
 mm/mempolicy.c                        |   2 +-
 mm/migrate.c                          |  23 ++-
 mm/rmap.c                             |  10 +-
 mm/vma.c                              |   2 +-
 tools/testing/vma/include/stubs.h     |   3 +-
 17 files changed, 377 insertions(+), 184 deletions(-)
---
base-commit: c8117bff684306f5c1f959d055cc2b24dd67b1eb
change-id: 20261120-hugetlb_fixes_2-26455c584f4e

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


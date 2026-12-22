Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981443;
	b=bTPazq/AvO2xVoRQyvFn1zJZxlje5b6raLvRZMshZzseVFZ/nPFqv1RdmVcFjrWBL0hz
	 o6V+JTfDN3SuGObpQPgK491b8JvFsxpvXmI61MzY2XErRDhSVst5IJcNSjXeBnU4k0M2Y
	 TwpukCvW4raIj0rZHV/nZiXzYNzbWLL+Ir2/SGpwVhq8naeE9n6lrwjyR4KtuRmKLCQrp
	 RL6BKMxS6VQAf/mrLpMOgcdihbqnVMF1x+Owd4FnBbdKoqetsR4t5rKnKa20bq2X6l7jH
	 ADbT9dhPhwrYbVYi0FmceZUeZfRWV/ACiuiLnWP/zoDakkICGPhf2wP08BGnsuOucPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mQwWjZKVQRg0qNNwM3lUvO+OgMzc6bKi6ZB+CTkiHGs=;
	b=1L0Ims/hxfgKbwfk+XVxBhixmSAgL37i+UMcZPjvf7emuIjZesVXjkQCCmoo6xs3d0N8
	 JSh3a9QbrIFDYmSPJuOeRUX+fe3kKCW6bAkMWruPdnQ3ncdsTfN3yzAFJ5jipBcKcC7t8
	 8Ab1s0pORAws4H9iYkXc6s0ihyfMRSBIw8JtBmwtjiGgKaQUxnx2uxrVNlZLsLe6cl9aP
	 C372WS2rbky/VtLl9/5fuWmRr65ybJhx4h23LtkHiB34Uzv4H2TuxfFEPz8HJQ7KIRfGz
	 4aAhCKrU9gp2i6Bh3GlJS/x1MehPXKFj2Jz63zFMy0D0WxDC5K5HtBvEmIYIGhnsdDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krRIFGlM;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31200606A334
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 23:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31200606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krRIFGlM
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1040264f8f.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 15:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981442; x=1798586242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQwWjZKVQRg0qNNwM3lUvO+OgMzc6bKi6ZB+CTkiHGs=;
        b=krRIFGlM2dTqE2S67fW/NJiIsPVbprZcdYNmJ8hOTC+rBbjdf1oFc4ZWZVFn4M5RMk
         8ePYD0Rd/qh9OQJaqN5zAV3SyyV0VUIvBSpLA+iy1z5sA/nLmkbZi1A2IYLZ3A2zdFo+
         UH4qgA9pOfKWwrfTCn18L5hhr6DEplm0Smu7bIpZU9bL9x/8+ihe0Ms6lWM/iFqQ3y9X
         5+Ru9LVx7WvnMFfkiwXXwdKl/WyPHi7zCEpOiyTKszGeuVUYZVy9g/UMxmS8nKs3s+QO
         rLfbUY+/XFVGA0+gdYXy/ENTI6RtCDHuGkXS+y8lJ2s3tTixQMD1H8b6ArgOKc9UcW++
         NV5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981442; x=1798586242;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQwWjZKVQRg0qNNwM3lUvO+OgMzc6bKi6ZB+CTkiHGs=;
        b=aEx5aoG3pZMZNirrzIWOxp25Ynvu6Ge/dA9KD1JntN6P5YyGhMG12uVLIhKOgzQOQE
         8Co6UgLFKpQrx4kw5UrUxC6LcI8dyb4KBAOVAE+ZdvAq8e+6kaoEgq+0r2/bb0S1cteP
         RA3SpGf+UGxuSodfs7ixgNNTR21No6fu09ERyC5pPutTeFYFa2sPNd6Z6UqQBLvcZNYY
         o12OZ6CfcxLw4WaVGcxiq5MBUPaBl0Lfzm7rvBv8cK0weaHyiFdfYClxiR+R3Haz4CEG
         STLjWj3k5S9P7t84p6NKummBBpM21I4adVMMA8xuJjlTUKMHMq7kwvgLofosyIYNdDBa
         9KZA==
X-Forwarded-Encrypted: i=1; AL+hErGu7RVcz94259JQVU9pMhZHqBCorS6SMk2hDDwsg0LBG0Jvn1bNxMif3P3zXPv/uAcs6W8G6KjgFc+ZaQBX@vger.kernel.org
X-Gm-Message-State: AB4q+uE0HDZ81Nzvhg+urLapP+M4yTECtPxISKG+q79fjBv6sLqQKNWF
	WQ0QWcdhlsVqdgDo590yorcJrGjxwXFrZtr76MjZWcrbyPGdVwUHk18Y
X-Gm-Gg: AZFdTZfmw49ZTx1vs8Fu+MbkHKQ9U73J5cZwIQxOv0uTXoSQ2BQiNZpQ8chOr5ribPZ
	6hVzfhuPpVH03LZQiABT1erH9Cxc6VFHEQKgprNdUgMVVVIqCKn04vOX0VHxQr54lad7D7K9W1n
	7K73YtJ6SS1d2qLTaqNX1URmIs/oIbgx5gkyn+LSkIpm2+t8vGsRXvwLuv9/kwIcx7qFU5fMFTw
	N/P1VdPfeH9OL13BgpELoLbBLntV2TxiPTYmegDEsgV505wef5U7P6vd0Lwqkyjp+48ZqzTfX8O
	qfbdmCyAv5eou06XgRNxdu57kGSC4UhkFAZJ2fuXRuG2QrA4WyxO+oyAFjI48e+YJyLjyQDYtGO
	N/cuAZEprH31O37X8IL+bn82jBrTuQ5WwsQb5l+0lyYXnQk9nMejklfuig7zuWqR7FHRIkiy7np
	bLzB3HWO+hn8FSRg89ntoj1Tx8OYsYVXR4ofg0aDMmSHuD66/hG/ggwzm/wudS4hBgDZEt1pY9h
	sGUGrrygvHZvI2f5AONyEvylFQ59VvnV38nCJkhNrBdIdwuwev07AZKGRX7v6WjgA8kwqgO4BEk
	AhD5YzlPcqvzDzUne6LiTcL68o16efFBWXMYOeUw6q43vgYNsOz+lGT0nAbiK1ORLFEFWa9XbWZ
	A/jkqxPwHmLXJ2Xo+QEoE31h24m4CpjlElen96OMe+C4lQDnM4b1H7VzGopW5/Gw6aodpTmmMnx
	kRyElFd7VjPtUBLxJ23iaVGJxAcKdtEAd5BUuS4KZjyqjImGKYH+5pRgW2Y1BgRQ==
X-Received: by 2002:a5d:5d0b:0:b0:4ef:f2ca:9793 with SMTP id ffacd0b85a97d-4effe8bf85amr6359705f8f.14.1797981441554;
        Tue, 22 Dec 2026 15:17:21 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm18771863f8f.37.2026.12.22.15.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:20 -0800 (PST)
From: =?UTF-8?q?Colin=20Sch=C3=A4fer?= <colinwsnm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] fs/proc/task_mmu: reduce per-PTE and THP overhead in smaps
Date: Wed, 23 Dec 2026 00:17:07 +0100
Message-ID: <20261222231710.319374-1-colinwsnm@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Profiling /proc/<pid>/smaps_rollup across user processes on x86_64
(AMD Ryzen 5 7600, Fedora distro config) shows almost all CPU time
spent inside the page table walk and accounting path:

1. Non-CoW VM_PFNMAP VMAs (e.g. large GPU/DRI VRAM mappings) are walked
   PTE by PTE in smap_gather_stats_range(), dropping and reacquiring
   RCU and taking PMD locks only to account zero bytes.
2. smaps_account() combines the single-PTE and compound-PMD paths, so
   GCC emits both smaps_account() and smaps_page_accumulate()
   out-of-line, paying two call/return-thunk round-trips and stack
   spills on every present 4K page.
3. For shared PMD THPs (folio_ref_count(folio) > 1), smaps_account()
   loops over all nr sub-pages (512 on 4K x86_64, up to 8192 on 64K
   ARM64) even when the entire folio is uniformly mapped or
   CONFIG_NO_PAGE_MAPCOUNT is enabled.

This series addresses these three overheads in fs/proc/task_mmu.c while
preserving accounting semantics for normal mappings:

- Patch 1 skips non-CoW VM_PFNMAP VMAs (unless VM_MIXEDMAP or
  vm_ops->find_normal_page() is set) before drop_rcu().
- Patch 2 splits smaps_account() into smaps_account_common(), an inline
  loop-free smaps_account_pte(), and smaps_account_pmd() under
  CONFIG_TRANSPARENT_HUGEPAGE.
- Patch 3 adds an O(1) fast path in smaps_account_pmd() for uniform
  PMD THPs and CONFIG_NO_PAGE_MAPCOUNT, and widens
  smaps_page_accumulate()'s pss parameter to u64 (fixing a pre-existing
  32-bit unsigned long overflow for >= 2 MiB THPs).

Cumulative /proc/<pid>/smaps_rollup results in QEMU/KVM (-cpu host,
2 vCPUs, AMD Ryzen 5 7600, GCC 16.2.1, CONFIG_XEN_PV=y,
CONFIG_STACKPROTECTOR_STRONG=y, CONFIG_MITIGATION_SRSO=y, THP=madvise,
median of 40 runs, directly on top of akpm/mm-unstable 0e0e2f5d1232):

  workload             before      after    delta   (mitigations=off)
  anon_4k_priv_128M   0.857 ms   0.572 ms  -33.3%   0.235 -> 0.173 ms
  anon_4k_sh4_128M    0.893 ms   0.588 ms  -34.2%   0.250 -> 0.194 ms
  sparse_4k_256M_50p  0.892 ms   0.601 ms  -32.6%   0.252 -> 0.207 ms
  shmem_sh4_64M       0.453 ms   0.299 ms  -34.0%   0.128 -> 0.092 ms
  pmd_thp_sh2_256M    0.393 ms   0.017 ms  -95.7%   0.149 -> 0.008 ms
  pfnmap_sh_512M      2.047 ms   0.013 ms  -99.4%   0.497 -> 0.003 ms

When stacked with the independent vm_normal_page*() fix submitted
separately for mm/memory.c, the three 128 MiB-mapped 4K workloads drop
to 0.438-0.470 ms and shmem_sh4_64M drops to 0.232 ms (-47% to -49%
overall).

Testing:
- Booted a debug kernel (CONFIG_DEBUG_VM, CONFIG_DEBUG_VM_PGFLAGS,
  CONFIG_PROVE_LOCKING, CONFIG_DEBUG_ATOMIC_SLEEP, CONFIG_DEBUG_LIST)
  in QEMU/KVM with a custom edge-case suite covering uniform shared
  PMD-THP, partially split shared PMD-THP, smaps vs smaps_rollup exact
  equality, non-CoW and CoW /dev/mem VM_PFNMAP (exclusive and forked),
  shmem CoW, and concurrent VMA/THP mutations alongside smaps reads.
- Build-tested with W=1 under GCC 16.2.1 and Clang across
  CONFIG_PAGE_MAPCOUNT, CONFIG_NO_PAGE_MAPCOUNT,
  CONFIG_TRANSPARENT_HUGEPAGE=n, and CONFIG_CC_OPTIMIZE_FOR_SIZE (-Os).

Disclosure per Documentation/process/generated-content.rst:
Google Antigravity (Gemini) assisted with profiling analysis, patch
drafting/refactoring, changelog and cover-letter writing, and the
QEMU/KVM benchmark and stress test harnesses.

Colin Schäfer (3):
  fs/proc/task_mmu: skip non-CoW VM_PFNMAP VMAs in smaps
  fs/proc/task_mmu: split smaps_account() into PTE and PMD paths
  fs/proc/task_mmu: avoid subpage loop for uniform PMD THPs

 fs/proc/task_mmu.c | 192 +++++++++++++++++++++++++++++++++------------
 1 file changed, 142 insertions(+), 50 deletions(-)


base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.56.1


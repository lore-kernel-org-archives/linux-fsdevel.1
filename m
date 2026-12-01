Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126021;
	b=1acSqR+3ntIZ0uXKF1DHkjFULCK3B5/G/Uk+KbN/bspXRwrdpFUMpNKNqx99PxXo/Ask
	 wNg+1IFF/VlUoCyn+bdLnsuF0L4uLAP+/joqP0OjJczTZ2Ch5fSoRfZyToXv0nzM9wa59
	 qPchOOIT5YAqAk8cQE32xez3B/jkNANK9j5NpzbCxPw5OAdZlMU7PPntrHU8IkD4wmSbM
	 sJR4gbKlBi6uEzUHSITM0xpAAPCgPS1byuSF6DMCAWAlWdywIIURZ3KNRxnW+hDcS6Gde
	 1bYXGcjwXSe+EYuApECSgIlHL8pOZY7K36Op5R/xgXxj2f60EcPGzv9FAN2+Vx5sJGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V+nR2Sy9PlyLD1fA+ctxIPFhszTfDGIJOOh3SCCLzmo=;
	b=syU40aEnjZcO8DntwMkxNQWp06ymT5/sfcfQiKecdufsUe7eSmX8FRqz/YCOGI/Se6/Q
	 xrSuj6PC+AxkAAk8rTAt4DgGxddJoiMV9D81atK18B/sszu/pox1Yoy3AI83WLY+0lMx+
	 yrSfY1KIXAg1PEorBRSbBYhD+61+Ab4L2fnPfZXg5/jgFc0RhRzcmP25gkzKdTndiEJ8d
	 QABO/Rs7jM/8WM7t1zBrfe1L4eHJGEuq8IxI0Iwj+7YuFhYFI1VuBS1q4fIdPOaLVPzbj
	 omyR5J+jrZJ7IFTeN7+kFt/d8YySHmKBQlBttSDBCMpyVQQOSJ3YDXQFTLselEY0XzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1adlTja;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C668606A320
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 11:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C668606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1adlTja
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1637462f8f.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 03:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126020; x=1796730820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+nR2Sy9PlyLD1fA+ctxIPFhszTfDGIJOOh3SCCLzmo=;
        b=k1adlTjaBe/MGDVnQr3pQhGob22Ew9rPOMONO8l73hktol5s7ycddNZh2xg01YDQLY
         4Y5wnTxKeVMa+Fk/AIBMuSKORrGFC8PBtaQp8y2zfa7+eCSklt3mu0oa/oQu4MEdqmcF
         hsaveKeMY8cCOAGSoR2Ue+Ev/vkULr/T7FjHteSBA/UpbYIJV+U7z61Vx6RNPDEJm2P6
         Fj69wQ8TGOfct2GDmNJtdXdzuL+bprkDHH/mamJXvvjtJrhf/TZQay1CANDVV2s/o27R
         5zWYUxyFZTIJiCnlm+EWRt9i92qVJZ2pjDG/VxBnF7i6YsTMzM1KU/LCy6ASbC7HcfaY
         krWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126020; x=1796730820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V+nR2Sy9PlyLD1fA+ctxIPFhszTfDGIJOOh3SCCLzmo=;
        b=j1Tkz931utW53l1iL4I4lggE+g0jLvSTFQlvr6gTnb4xDiXUfcvN0cXzCqscYH8gi/
         Nh5NP6Yt/N5XsfuC9DOT0guOjDC85NObueh/VINTO+TK6AURZzUq4N9RJo5YjkRbOEI9
         i0Ppg+ts/K8jkzcQ9SCxS2f/Qs6E8wJOuF9ko8cIVD3rs4b7vD6uYm58S2evPu84L3/P
         X9rZIXyH6PwgHuM47X2RSYb6kGmG9G8QkcjUztpoGYg9BPBJmu/VwMBGehQr8v3TCmfx
         5jxz0q3SuK6+Ip+sfVLoRSE8OIANw08AiAfr4WFezUeeAC/hSNNj5d11gEV/TYUqO13M
         YmpQ==
X-Forwarded-Encrypted: i=1; AL+hErGy1XfF4X1vONkit3qKZE5zrd8j1mkwcFvG2Zu28ccJ7jvCXtAFSLhqakWA9tn1a87svzaY/ewMAQ5e7qU1@vger.kernel.org
X-Gm-Message-State: APuU4Z+BGAexQB1u/LOOkO4jikT8AwEXqwwhr58bilh4b4tddrcNiRA/
	gup2auJw3SqZwK8iwrlXdB6CXdwpjvQRytzZ0GZAJSpq8psLqbQkjauE
X-Gm-Gg: AZFdTZfMMT1vYj3sU1gtFdV0Ja10EVigA/jQVrphvpVSdGEtuW4NWI+Zbq59zGmxwlT
	O7hFltIq0vSV9xArsD7apKy3QKkJFAFPyCsGFH50nQPyG6dQTViMXu5vHVUecUK/HrV+2DVxXUv
	7fj3xcxKZGcwqMoanNhufF7kQaJABZQj1AO92OaoL0Tg4Ed10e1nR6KlEzuxAQpQp4lFaTlWlJa
	xwfG7LS0tvr4x+qLmgBZX9CVTO3SzGILPQfpr73F2y58u0o63aLRvV39JCqug8/5DXa7EJPRHek
	s0Wj/StgeKrKilN2Bzt+v4LEXVQdwu0KSIbWLN8SXx5R5ZZgJgQsG8T6+O6G7sreadNSU4+Bj7Q
	06cmj1TTtdKwaJnfSRw/O1SmZWGIbtV3APMsPFjTEnoTzGPR3fqfiuM9P9SpezZEwopXX//pl4q
	jRQKKkNfe53H6O5fll7G1yVpRF9IkGyM/yOb66HRsKdoQQryF+Iq/AiflE+u7gvEkrehRzG4NhQ
	EEyqz13QEE4cloM2romLLwF/rRCwuDC/VNdtM+7rbEjnPgrei4esa8YQ6ooUIcpHlVuexJCh3K+
	LqonzDUKGWPHZQ6AnrkiLRY5yjzkZWQVWRhX9UwVu3AjSCA=
X-Received: by 2002:a05:6000:310b:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4b76dcbea9emr50731543f8f.21.1796126019813;
        Tue, 01 Dec 2026 03:53:39 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:39 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Zach O'Keefe" <zokeefe@google.com>,
	Hugh Dickins <hughd@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Rik van Riel <riel@surriel.com>,
	Song Liu <songliubraving@fb.com>,
	linux-fsdevel@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] mm/memory: allocate the deposit page table with NOFS in do_set_pmd()
Date: Tue,  1 Dec 2026 12:53:19 +0100
Message-ID: <20261201115332.88194-2-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ppc64 allocates a page table in do_set_pmd() when it's not preallocated
while callers of it hold the folio lock, e.g. set_huge_pmd() and
finish_fault() (under certain circumstances).

Allocating with __GFP_FS while holding a folio lock can deadlock in
reclaim, for example the memcg reclaim deadlock on cgroup v1 described
in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
writeback").

pte_alloc_one() takes no gfp flags, so allocate the table in a NOFS
scope.

Fixes: 34488399fa08 ("mm/madvise: add file and shmem support to MADV_COLLAPSE")
Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v3:
- rename nofs_flags to flags, one-line comment (Lorenzo)
- shorter changelog opener (Lorenzo)

Changes in v2:
- new, replaces v1 3/4 "mm/memory: never allocate a page table in
  do_set_pmd()" (David)

v2: https://lore.kernel.org/20261127091344.113688-2-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-4-azpijr@gmail.com

 mm/memory.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index dfa307a9228c..aab038740a8c 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5806,9 +5806,14 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
 	 * related to pte entry. Use the preallocated table for that.
 	 */
 	if (arch_needs_pgtable_deposit() && !vmf->prealloc_pte) {
+		unsigned int flags;
+
 		if (!may_alloc)
 			return VM_FAULT_FALLBACK;
+		/* Folio is locked, so avoid deadlock against concurrent reclaim */
+		flags = memalloc_nofs_save();
 		vmf->prealloc_pte = pte_alloc_one(vma->vm_mm);
+		memalloc_nofs_restore(flags);
 		if (!vmf->prealloc_pte)
 			return VM_FAULT_OOM;
 		pgtable_allocated = true;
-- 
2.56.1


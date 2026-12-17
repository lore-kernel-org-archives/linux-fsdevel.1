Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523096;
	b=cPZ17birqsEze3TrS25O3rxRz/HXpmQXZwrCwMJgYhh01a2IePcSCh9MPre8qrkHtO5s
	 9kIGYWhWYScWMWRNV7QA/crWiMO9hG1eGwiePaTPTjZKNIvL3ZbmvCAshBxo3TqrlXNtv
	 tWioe1fJHf4J47XgvDzSxo/jf3eNB6iD2b5FxltLo7Ln1yl+OEp1qyRRtEqsUhWXOQwXP
	 2I5VPZyu9zk421cOon5SbDXcmJw5+h5UHcf0hpKERg5lv8dO395z7etFwk4wDGXV/zmn4
	 adpbXZbKZUUplHiYh9lGXC1A7mZm1L5fxyEK/HwhC742vSTDmQGJWd38OJFZvzmBOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
	b=Zp5Susi8zII59VcAlCvXgL+3+c7JNj2F+8HkVYhGxUnnnvU1vpfiS5tcbdAfjkyGySkD
	 rD1OWRgOXfJlpn0yJQrcaKKaSIDsGLMgPD/BjGqy/FKt28wd2J3dt9G9kPJACSp6YxKpD
	 TUg1I/DNQHNPk8e246D6586/nz9YzFbc/WD5izUTOnFG5VjBS5N/z6t6jkjnVAmYJTqUl
	 rRCN5SmTUZAWMjx4WQfHYjH+e3tuMYGnvTaG+VZmseb226fLPeUd3F7r/iUn1rr0CLit7
	 mXtQer1zESJJZPYNo6lsVHXlFrl2l8mFy8XEbRV6rUt1AS6qzMbNmJ6vMJGammd2CxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cqfopNDw;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722FC606A686
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 15:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 722FC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cqfopNDw
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so1074528eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 07:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523096; x=1798127896; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
        b=cqfopNDw2+jjvA3bQ+072em6CE6910anbRw4AWhtPgB4lJcdiUkg53Wes4HJYF46g6
         6avsoCPmLJGDbylfPiXlrwo2h0HgslJfiynMhZbrKyztnzueje73NKlUlTGzKE+A0uly
         5qoRbGi7wxJjazUzHMxaZui4WhWbyD3bM30UJL0w/uwGmr1jpMvnpDkarhoLe0NaNeX6
         ryAW/AIe/s02ARiZ9n//6Jvfq1MrCEg+cascrgmkHpGCPJwwcnEebFysy4Ieb5o6sxek
         50k73Yo8kBMwbfe8OIxg+2hxnV5r/BNmkYqUFFGCZCymuYGm32jHiedjy4OBJSIwmSOH
         CQ2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523096; x=1798127896;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
        b=IYH0XBeNFsDU2j9maDHfTtX39lgiIOn4CS9jmBD744b05rduhoTmwaHiuZKX5qgmAh
         mFEHrEPFiGGRCEN1SiCs0cwn9M2Ry8z/2diOO5qhWpSzcJRzvPpCLxxznnTpzOvtAy8L
         Umu+2HybB81VybFaHHgq95S8MamOBgAw+lE+jJCxc0tYqnUC1uMrtmNi0b+2wgpnskzF
         DwRbt4rmAIR/eIcU7wZtO96x+V6loGzKxLGvoXPxIspX3CLCGs5e/waupLShDovbHexr
         gRqmjJpp+YxptilIIUST0KlX1djxgPPNUtZehqryWO7+f/5QS37qkcHRiba+fZZ6hp7y
         dTpQ==
X-Forwarded-Encrypted: i=1; AL+hErENIfjvkEo4DxHLt5Cxs7NUzlFnuX8wPcIf4CVM0gkWfFRgDg4r6OTiyzOCUEs+bGBXhefbSklzYGuE/UbQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHu6D5N78EFj1qg02t4MMyIf8N2GtX0UYh5tZ/ucJfFi7ZjK6um
	bHaZdRP8MlqfZvi7bsrT9z0U9vl6t5ftGSbyBDuS0ZShNodBNb2155KLxgF6tyXkupbjDrsEXvT
	UuoDoqw==
X-Received: from dybmf41.prod.google.com ([2002:a05:7301:929:b0:389:e6cb:b515])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5408:b0:386:a193:9afa
 with SMTP id 5a478bee46e88-38a725a4c13mr2751427eec.11.1797523079755; Thu, 17
 Dec 2026 07:57:59 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:51 -0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-1-surenb@google.com>
Subject: [PATCH v2 0/5] VMA locking API cleanup
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Fix a number of quirks in the current VMA locking API which make them hard
to use and maintain. Consolidate duplicate locking code:
- Fix asymmetry in vma_start_read() which requires RCU read lock to be
  held by the caller and might drop it depending on a failure. The new
  implementation keeps RCU read lock untouched.
- Disambiguate error codes returned by vma_start_read() by returning an
  int error code instead of a VMA pointer.
- Handle !CONFIG_MMU consistently across VMA locking APIs
  (vma_start_read_locked_nested(), vma_start_read_unlocked(),
  lock_next_vma(), and vma_end_write_all()).
- Refactor part of lock_next_vma() into a new trylock_next_vma() function
  and use it inside bpf_iter_task_vma_find_next().
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  struct vma_read_context and vma_read_context_*() APIs.

Changes since v1 [1]:
- Added Reviewed-by, Tested-by and Acked-by tags, per Lorenzo Stoakes,
  Chuanhua Han, David Hildenbrand.
- Changed vma_start_read(), trylock_next_vma(), and lock_next_vma() to
  return an int error code instead of an ERR_PTR() VMA pointer, per
  Lorenzo Stoakes.
- Added a patch to handle !CONFIG_MMU consistently across VMA locking
  APIs.
- Renamed struct vma_read_ctx to struct vma_read_context, added
  vma_read_context_{init,is_mmap_locked,mmap_lock,lock_next}() helpers,
  and converted fs/proc/task_mmu.c to use them throughout, per
  Lorenzo Stoakes.

[1] https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/

Applies over mm-unstable.

Suren Baghdasaryan (5):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  18 ++-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 144 ++++++-----------
 include/linux/mmap_lock.h          | 169 ++++++++++++++++++--
 kernel/bpf/stackmap.c              |  80 ++--------
 kernel/bpf/task_iter.c             |  57 ++++---
 mm/mmap_lock.c                     | 244 +++++++++++++++++++++--------
 7 files changed, 443 insertions(+), 277 deletions(-)


base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


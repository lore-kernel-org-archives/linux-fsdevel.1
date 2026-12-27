Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335938;
	b=1wxwSA1VmAumajqIx/Td1rQUu1hESAtGubmn9k8y2GgDmnnDwmmZdI+UT0QDl+Tng/Ea
	 nZrBTfYQUDoWjEZA1qhCp0y17nK8ygyq07Bb7y3HHEGpvndRImA/pPYqKx+NQuPFYPjSj
	 4hNk8008hIoPS/EqgEu5llpyuYVAcLQp6WffzF6j3wTdt8sXAYfmeLfbA/7EuB/wiUQpl
	 ipwXKERy0fKdXcZDmZV/cGXdGXPmYnMzXoJ7RgvJ16PEotUFQovLoLYQ6uCU7b1W9Giiw
	 VjqhmZ09x8D2cLFEQUc/G/9qorWOsbKWxYEG1o2UqssIDxBxKPlCGzlTNzq8swKT80w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=W7pQyFPQTHhxfmyUfnGVtFcjbJbGbvfiuqFYa+z7GTE=;
	b=uxmfgw/SJVWjTOTlc6vTJavtmgpWbBQRvBx318kWrxrVpSDmRQymXtHafKF1+xAvGRTO
	 h2FEULQQLcuNGhiL8Fz9uen+d6RXEQJTPc3GN9ATfbKGgiwWywF411gkGsnYq1BBtxZj9
	 kzeR1eK27WmhwXfbHvOo683TX3UYWECC6exj+/Q2PAeXvRq23Wp9agL6sAj/UuNSq9TWU
	 y3cj3pk4e9oXTjtUyETyx7yvLUFElcwPF/h30YNmh4f2ljq4XO2hJlCxziTln40y84aOz
	 9Lhz0SrIavB9HHc4tS+goARh99w4uRLzQdG+WF9394Frj1GzDzJrc6aIs3oG47SCIdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f+84Afxp;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6953606A31F
	for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 01:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6953606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f+84Afxp
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aae88a7b5so14649669eec.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 17:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335937; x=1798940737; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W7pQyFPQTHhxfmyUfnGVtFcjbJbGbvfiuqFYa+z7GTE=;
        b=f+84Afxpkrj6ZJ4EmDR/JGopOvo0SpXZ94uFCPT7uUhE7yjvJfkkbJm0KKwy2sFGQh
         9J9QGmZ64g3VqLqGtF3j9wb4xd5y3qDh69ZMl5hIhZt80LXoFhrfR5VVLhxWnkHt/x8s
         p/FXc6y8dKeqHWUYhyDQVTE1B/iXIZ6rtR3Ul24kHrcbIViK9682T29w2vVS2Q3VvZiA
         WXfUjZSOC4Js2dKzc57fC/wWEpc5OEsvjP5zLQjdAs63UXMrTx7mp5Fo8MW/W4PWIKiU
         zb0xdpm8zYbfYLgOf1V037nM1QzFgYEXWEx9pPp0stuNjCVNZCFPREY+yvtTAu9RiSwi
         Fo1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335937; x=1798940737;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7pQyFPQTHhxfmyUfnGVtFcjbJbGbvfiuqFYa+z7GTE=;
        b=mAK1g/tMqNvFgC5/0BMRKRo/4X+9QYCSPVMG5c1DFRholc6qrJAQ8bladBc/hM/ynp
         zS4C2h+ceeqnFWC4g3TsVmbKXrpSUrYcmMpto1RpK2mCZxtJOPliG185pRsSStf5DxGw
         FXPdhqSa8vukDZ8kItM7NKep+0cngnRazsPFyzbj1UPi4Vtqrq0TJ7A78ZCdKkHvSK27
         jtTBCh9OfRQBOVHwJG2a4MG45IZFrw9dL9kD+V8MDh/C34RfSI+T5dl2S1lajsbVlpYv
         2Z5Afq7T12GO62pQBBAoPB5p/vM4R1mGywGoYfjArSfqYOUj8Yu6mNMeUmUUyggsGB/c
         XRPg==
X-Forwarded-Encrypted: i=1; AL+hErHknlqs3GE0SlabjxrWfelhF/Ge67Fec7zhcsEVT19VcH1fGPLHvVkg65T6TeKlCf9+hyMQxYtw5I7+srL7@vger.kernel.org
X-Gm-Message-State: AB4q+uFGZcfFsBrbnmDDTVm5ke/fL6NeDxZrwtAmAOZ5x/FWKDOn7CPy
	foJ4+LISUFSPDRsPY3l6V9SYCyoWPnxSjIwDJzHN6ADzrahLhCC6f9AIwaj4msucjUSkaKvn6iF
	bwrFfjw==
X-Received: from dlbqj14.prod.google.com ([2002:a05:7022:ec0e:b0:1b6:68fb:e550])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6987:10b0:1b6:2b65:a590
 with SMTP id a92af1059eb24-1c9b81886f8mr17257542c88.17.1798335936752; Sat, 26
 Dec 2026 17:45:36 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:27 -0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-1-surenb@google.com>
Subject: [PATCH v3 0/6] VMA locking API cleanup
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
- Add an exclusive end_addr parameter to trylock_next_vma() and
  lock_next_vma() so callers scanning a bounded range do not lock and
  immediately unlock a VMA past the end of the range.
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  struct vma_read_context and vma_read_context_*() APIs.

Changes since v2 [1]:
- Added Reviewed-by tags on patches 2 and 3, per Lorenzo Stoakes; dropped
  Reviewed-by and Tested-by tags from patch 4 due to the fixes below
- Ensured vma_rcu_iter_last_end() returns an address greater than
  from_addr and checked for skipped earlier VMAs on the -EBUSY/-EOVERFLOW
  path via vma_outside_or_skipped(), per Sashiko
- Guarded against 32-bit u64 truncation of data->next_addr in
  bpf_iter_task_vma_find_next(), per Sashiko
- Fixed 2-tab function definition alignment, per Lorenzo Stoakes
- Removed unreachable -EOPNOTSUPP case and added a comment in
  bpf_iter_task_vma_find_next(), per Lorenzo Stoakes
- Added a separate patch to introduce end_addr parameter to
  trylock_next_vma() and lock_next_vma()
- Refactored vma_read_context_trylock() to avoid code duplication,
  per Lorenzo Stoakes

[1] https://lore.kernel.org/all/20261217155756.3506853-1-surenb@google.com/

Applies over mm-unstable.

Suren Baghdasaryan (6):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add end_addr parameter to trylock_next_vma() and
    lock_next_vma()
  mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  18 +-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 145 +++++-------
 include/linux/mmap_lock.h          | 178 +++++++++++++--
 kernel/bpf/stackmap.c              |  80 ++-----
 kernel/bpf/task_iter.c             |  59 +++--
 mm/mmap_lock.c                     | 342 +++++++++++++++++++++--------
 7 files changed, 526 insertions(+), 304 deletions(-)


base-commit: dc513b992f7a7370eb61ff27f0a2986313dc3b80
-- 
2.98.0.rc2.307.g244b56dba8-goog


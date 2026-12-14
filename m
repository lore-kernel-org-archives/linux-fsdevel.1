Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274579;
	b=AvMka08W7rNTXw/HX8nbLSFjeyOkEi5QJqCtv5kcwOq9+l6QYLG6Wr3RT2RDl6vMNi62
	 4PACFu9MnAGYlG97XMEi+iV2gOjtXC+HH9oVSLjeH4gJUaJrOBW4fPv43aNVdDItcINpO
	 KrFG2BfePiZCM476WNvmm4xvT2H+GHoFB1fjk3icqUr1OXWhbHxNN6IkwE8bo9HipKr2Y
	 xzE4AqiqQkWfeC8azsCLr1w1qIJ3XzLN6KWcR54NdRJ9n+8gXlCGUSAAcszEshcdg7l5k
	 XQNuiX0h/kLeC9a0XAV1ri29QqJXJW4YjqS3oWniU4Zp2yQ7hThxBTwcDxTdBWajFQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
	b=WzhmY/XCRMYZzkpepQq5njX9pCDw8bSrA0BQqlaurEf+LKC/j0sUUziFFQDvCEddAbQT
	 ds+/RKoyzP3JGXXgsZVitUxr1VJcIbMMCYBg0Z8SdaTl7iahlH6rMoC+xIZg01nQkYek7
	 ssH25RXVG4vM+l2/qCCcJCmf5CSqGRPiDsGyAXomc7m9ybeD46MZqpXKb7Q9ZtZPW6U30
	 EtAphjxQVQ4+O6gDde7aolV5eYVQEZVosZmKui60trWwnDkB/FICM0f+g8UUUJmdwg/Ql
	 6a0Lw9PoNenDeVJmb07U9pR/+8COjxCGFJxkycFVYTxiVb21RSvbR235dfIMHPenzZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PkXEbNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FB6606A33A
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 18:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FB6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PkXEbNt
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67e4466bd5aso511249d50.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:56:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274576; cv=none;
        d=google.com; s=arc-20260327;
        b=KWz/H63NkHw0lkR9eWPkOXL96nDV/dmn8MvnhqYS/mPIdQY5WMeF5W74NLQ+y2XmKH
         lhkMljHSWEr/QuK1fZbdCv6QBPJAhJ7xQOjXamhhL6FCXAU+9f/Xu1luraidH5sg9Lwz
         9zjvJ8e3jO76k/BLy91+wtACRGrrihaG0y5NqRj0lFLgx86nB3p14ntvZ3C9jw5cf2ki
         8wF1kE9eC4Rpj5KvAH3ii2ZdH2pDbRMoi91hxo0a5pCxfQpCNaqH2wqURQW1KPEcugAb
         x3eBvk4ymZndcK23HVc6F7hLLa8RalcD4Rcfl9rEEQWJ66tLLRNZd3+av5H04SV7IHcV
         Nr3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        fh=3Q0l8I1jNYoBCAvQyDifcrbAZ8TvJrNgwH+fLqJHkZE=;
        b=I4LwLcQVt2nEWUjPIcK3yGw7sVly8UeJz3rsTVkYoDegixPMq3Lt0ll+Gn+Q59qLeI
         16akLFxWixhS+E2v3mWwnQqUojA7EJILxVqDmJRhyA5n1PvfarjPp9Xx2P5fquLLJQvD
         6KD6QOHmwzK3oF76x41XKoN0nEANMsiquf7OOBF04dCJBigP1v7hz6WTaIqroy8Hiehx
         Rt4SXHzmGJ2JBwvuzR+uS4GNBt+0pBDuKIJyymMFQRC9/GfzoBgdNDy1MVaVcnma1NGF
         sVJDlKFwbYqQjouwQFW33Vw6RMEZ1jemrfIgvNe1E8oDIkQrEwubHDICt5/4g6J6eVqh
         TLVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274576; x=1797879376; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=0PkXEbNtxnKpCYi2d5tPCF+J0D6KlQkE1wB727U94EoDUn4evhKMVbeERAv7TGF+WN
         2RI+6haUoFxWi2VaAlgQzxwZnNWgyiCvicBJvi4oQBWrKsR+cmSNcGHNZ+NJ5NwvMZsI
         RY++3j3zK+1LriwIPTF+QlTO4bdpyPQmCuEP/L4oNpTOZoLHO9b1olQ5MXnmxGGlKi/J
         W7l9CPHnLNrCYGjl4wLXwoQNkV2N2PbLo+NteosfaHIF97XA0e7RHH23Y4r+9x0VMKcR
         Ii61NNIdZ2FtrPvxkyKVVRE+RrUoYOLseQ99ZsSlwEgXKBcIog6fedmVP6vTM3FGlFag
         ucfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274576; x=1797879376;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=wIZLf862cW70EIc1d2GN1TruOrXkxxXgYso/h+He815d/8gZfURtSlKg1ym3yMTLl5
         YopiBsW+dI4I6KBdvjQtDGJsP7XxSIhpgc3W732puH5ylO0BwxnySmcIxOm/8iTPJn7n
         2UR2gqLPF7cubGCFmmsxMdL28GzImEejlZh/tnf3pQTy/ylo+HgQl1t80Lruns49g3A6
         ZH2My2+l8D6c8srDEHFbnzehyuIqcwv8bxykOhbPKGa4/o9rB0yy2OTozcSAiYyPdTLi
         BjBMJOqIbVD/evz07eE8e/hwKUi57iGWiEcUJOlcbNbxxhw3ji7hSysxwiqz/AtV+Gd2
         TqWw==
X-Forwarded-Encrypted: i=1; AL+hErFrinzJNy6TF14X5moIVBF0tQlEHtKiR31x2WHEYaLbZ/3EUlnYEkQDftRdaHUKYwwCglsPIzeuV/g+80Lx@vger.kernel.org
X-Gm-Message-State: AB4q+uEWU08lyKxfN6Gl2xZDNiWAJyMbTrz4rCSujMuXeKG0mnAWZBKp
	3SuEHdVhU4Q+M6Ebha/tjjJtQhHbu0JJF6+BcHZ9qDb4TrWVQSAdCFDMTSV8F4+oVFBsjxxsUHt
	O5qEubOOahlXi420S4J1VZRT+9b7qbks=
X-Gm-Gg: AZFdTZeAeTfMXxNyW+b8Wt6eC8kn+WeQRu23uC6KSEpQTyC+XZUauXW6VScowjEyyB3
	24fkHrIzpSVJ8xPp++nGWzhxwgggK+28+h0fq/9fBHxjZaNdYHpW8SRU4161tvCrjkD5m6+QtMV
	Yfljo1/12s/NZz9aE5v0UqQCWK3VSNs+E9V9TPR9c1vXkTf1tHdr/ahe7ljdG1DBfilW9jwn77n
	ftsKbLhAw+4Zp1007aJkPJ/IuGjf9xZT2NvM9ExRnDc/clBXccX/NR+TP0ovc6aVH4YIRNhHMgj
	3PSUxqRjMQT/bYthvxuVg8DRwGe8nq8nG9/Z52Ioyn772soztcougqH9WQpUDDGsQEA/oOiP1fP
	7rxDxW27iZbxjLmooeErVh/weRV8N5RfV4wDndHGFHWQBc4/P1J2Xg5+Y
X-Received: by 2002:a05:690e:12cd:b0:67d:a798:40af with SMTP id
 956f58d0204a3-6805e8e2d7bmr7642148d50.4.1797274576460; Mon, 14 Dec 2026
 10:56:16 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:15 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-2-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:15 -0800
X-Gm-Features: Aa3M54pmmB64jaw7QtmlDkni1TNsxGezhpAc15IBuPKS9tP0HRr4SAGS6zLVZco
Message-ID: <CAPAsAGzhyOjUVRqAOCs3tB=+LKY3NVt8jD1KQ5UnKEF4jSY0Cg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable user pages also skip tagging on allocation and poisoning on
> free under CONFIG_KASAN_HW_TAGS.
>
> Pages that userspace can map with PROT_MTE must not carry an in-kernel
> KASAN tag. Otherwise, tags cleared or written for userspace mismatch
> page->flags and trigger false positives when the kernel accesses the
> page through page_address().
>
> GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
> paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
> add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
> htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
> (runtime gigantic hugepages by default, or any buddy hugepage when
> CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
> false positives, as well as the same mismatch on GFP_HIGHUSER shmem
> mappings.
>
> This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
> allocations by skipping per-granule tagging and poisoning. On an
> Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
> /dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
> close), and an app-loading OpenGL benchmark improves by 15-23%.
>
> Trade-off: callers that access GFP_HIGHUSER pages through
> kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
> kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
> structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
> Generic and SW_TAGS KASAN are unaffected.
>
> Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>

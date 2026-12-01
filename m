Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150039;
	b=mxYo9H+fgxLDM4WiUY5eUuYcAPS6IlkqRSYBU5j+rJqWGE+Mif20yE92WZxqMCDt+DMw
	 0ZlN19LmNOLURl6H39IupWEvlG5H6Z555xlgbUNp+fX3R8CFaV6KjB8YcrZAtppFLudlU
	 4RBn9EtW0XPi6briCayBZPREwEqy5GuyXWH6THfxUga0CLjZoZcMoxhYxRzRnjGHZLfht
	 lX1PKrg0McBwMCthTDcWrfxbfnAf5g+U2HqOlhIEy+2q/P+5DsHZankA6FH8RcUzVKDTN
	 c1Aq5xU5aeN67kwdXVgfeLGZvsOwS2SlOJcOhSN8uGI4NPYbKWRTq92UH8xLM8vM7hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
	b=Z5CRKu8xQ4KJ9ur5W77xXP8pbUv/RUHc6eEcnP6IAchEKgJ8c1R0CVcguTi4qlsHGOIs
	 Rmb84EVCQqDFDu0mCMREYCyhbYVXSwqG8M08/OG71NdcO9wf/FEWWHcS8RGP1+1PUJuvV
	 V30wF6sZakVr0JbOSegsN0Xr7HNas4aheyY3gjfQ6O8Tch8BkfXZRSTllAvAWAkHdwfrz
	 SvdbCEo3qFxSQHnPxRRx2dRpdABHH0KscLF2SBHjayozPxPgHL2bx5vI9U2KzkaQOA150
	 SxpDVM+82RmV9AD7iuqBIK9tvoKIjAjzO9t5t4Jkm8IES4+tW96m+4t7Ku3QmgfGyyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwlSuF4Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE211606A332
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 18:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE211606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwlSuF4Y
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4c8472c01so7651927b3.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 10:33:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150038; cv=none;
        d=google.com; s=arc-20260327;
        b=oH3LFF42FUr2SKtl3quKNIC71VJ6W9DfTy1B+diIYlg6PkU4cz5YX4J8Bcw1p4Fxv0
         Kv8DtHyQ2X/8JVbspLjVkFLBG/oZ/V06JzEGdmtUJ/+yaHd6r7z5naa7TaJI30QsEtYH
         UuRm5anL4EWRLRmJmz0tPGKq0UNmWK5EaaZDVJsZFfhiIvTfJLTOWaalyRcmM7U9n6e1
         LHTQjL+f1zVYf/sFv4BHsrGw/Hp2DTCPXzxwryfzRGRh5zPAJqZnbLIGtQ7yCn+4Y2Z6
         vpCaiHhmMXU6f9kbG2iuY/Rqnv1cTMPFdHVHWABCnr+yFEWYkGscKBrdw9Nmhb83aLNt
         G2sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        fh=bf76JFveG5xgYM9vly0G+AFI1HEJmRwzrD2p5RZHAaQ=;
        b=MDUA9o5J6ccfEs85UnPhE7OUGomZxuxsZN9N6O0/Xsmvpkkl2ODHM8Tlz+0Q0ksTFl
         JpGePA4cHT4Fs792zMarQXJylbdVgzfSaEgOorAiY4V4Ccm/YmKgNBv1KIAaoXRRIGdc
         QQ/BJ7tXse8r1f/XSGye85oY3pW11lC5CQ7Ewdp2u+8j4ZkxJTXfV6WdJh6QcoBIOhI4
         vrln3aO/rtqs9GYatjIR6GY2v5PyaGRecFrwfzewuce2/PWA8Aglb+pZMhVLCDVP7DpR
         Z8le5Xhy1qgH/suJMOyHinJfZUdpqQby79Tk5J/TKmboMjEQPlcNQFUyMzzmOoiETr03
         cdHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150038; x=1796754838; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=lwlSuF4Yr3CBt3G2IqezRpgMbSMb4M2E+sYgy2ujLZMpqeLIPvh44TO95W/R/qUgD0
         sq2h0ZxAKLjPmTP04x8itu0izmae4r3H79gEay5PP54vxWTglfOgcZQhYS+F7T7ExjDm
         +UnlhqSCXzpi1wHS7+lbqUg7yQ/0ycgdbPkTWfHWIErVFytxatZyeKTh9Rq1NiV5MuSF
         02C3GHL3RA3BZQ5dfcv3ODzV6s7C5XZiylEXRtqR2VegPZiYrSGQupQeQJAbQzD5R0ND
         +MDa4kFmxuO4syC2ol490Q+j0NnXw2r/aQt2KvOUIGP1FdNt9JUFNdsrHc0q9vtet1jm
         rlXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150038; x=1796754838;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=QoacpP3L5OQnNmZydM6FFgIVe1xv/OIyj0k4VjWxt2/vvHi4ZS6F9tWKcy9xQAs9So
         JaOMdXNNf3KfW3fodQomJ8dupCWuncLy/+epXX3oU8LMsOdoghW2agyQssGWA+brjLFl
         hX2VigV+g8/bdSV0mQGxFV9dMypKMpf3n12GXwnIBJTkcqwTd5rMYdXTZzZyLZ8FZwDl
         UDJsiA3iAHkmqXOUTPElJidVCCHdbUWNlia4I6l643+q/V0wA/utDnw8EedlVQW0+W+W
         6GhJMrZdcTt0ze0aVrn5msqqbvvV5hKbn2xidw6wW/x4un+4wvVm+yaeDNbCDIazJmHF
         Bzhg==
X-Forwarded-Encrypted: i=1; AL+hErF6vHAuHtSftTxkNbv3aKQYy2mydS/2IpztI4T29mzxsqvyW48jRuEBVVo6hc5KKPvOP83ZqrVzulCk9NWl@vger.kernel.org
X-Gm-Message-State: APuU4Z/7WuoSuKBtiQQU3v4XJD03QSkPC962FMxW5Q9abe+2wSNvo69i
	bBfN1vIegZtx205GoURH0eoIR6ep3pYbooyEdB7zMr0amzItxZGRrhOC0w67ClyOz/HxDq6LmD8
	n6tws5+w0dSExqx7bThNSrv9Bi5cl7ug=
X-Gm-Gg: AZFdTZf9gJIoczMItOL4Z/oAs96NDgljtSj9RxGRYrI3eiDe5zNizNqtbWFgDmdyVsn
	ipwJSn3cJu187IqQiRdZN/uD0IQ5w5XeFl9z7AtrEvEVGR9QVsNgycbYIdNyXF0mqxoUtfyrpH3
	4Xfaj7XosJ/bk4vQLp0z9FddD5KpBwvykSZmJdIX8PpyX0TfdUh6Qa/dnenGN62DrKjPHC9jQv7
	EZG0OsJ6nTYkyF5J3P4e8MjU5+Yi0Wrd+IKj3GFk/XsU7RL2yoyji+f8wSCebkQO5aCGDoN1TRF
	aP3xNmfhTJB3AyTuKEBISS7J7zhtVmCQ6okYNWVninx47Tb3rDxgVZwiryOp9GcyaoF84w5p7Wp
	rgFk3JeSGKKr+4llMKveeiVbO3kTcgsG3Xvk=
X-Received: by 2002:a05:690c:e1d2:10b0:8b5:35e0:62f4 with SMTP id
 00721157ae682-8b5d1dd6f08mr21146217b3.3.1796150037624; Tue, 01 Dec 2026
 10:33:57 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:33:56 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261123033111.2349160-2-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:33:56 -0600
X-Gm-Features: Aa3M54p9br_xuffLYcZkUrnlvOgLyTJH_Cfg95cLx74BsMwT563Q-xAgLwfuMK4
Message-ID: <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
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
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable userspace page allocations also skip KASAN tagging on
> allocation and poisoning on free under CONFIG_KASAN_HW_TAGS.
>
> GFP_HIGHUSER_MOVABLE already skips KASAN because user pages do not hold
> kernel data structures and tagging every 16-byte MTE granule on
> allocation and free is expensive. GFP_HIGHUSER has the same contract and
> differs only in being non-movable, used mainly by DMA-BUF, DRM/GPU
> buffers, and non-movable HugeTLB.
>
> On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
> 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
> close) and improves an app-loading OpenGL benchmark by 15-23%.
>

The changelog describes this as a performance change, however for at least the
HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
false positive.

Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
mapped with PROT_MTE.
Anything that can be mapped with userspace tags shouldn't have
in-kernel KASAN tags,
otherwise it would lead to false positive.


> Callers that access GFP_HIGHUSER pages through kmap_local_page() or
> page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
> HW_TAGS checking on those pages. None of them store kernel structs
> there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.

I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
because userspace might use tags and has nothing to do with not storing kernel
structs there.

> Generic and SW_TAGS KASAN are unaffected.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---
>  include/linux/gfp_types.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
> index c1331bf0b239..bb54c7abfb02 100644
> --- a/include/linux/gfp_types.h
> +++ b/include/linux/gfp_types.h
> @@ -376,8 +376,8 @@ enum {
>  #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
>  #define GFP_DMA		__GFP_DMA
>  #define GFP_DMA32	__GFP_DMA32
> -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
> -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>  #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
>  			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
>  #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)
>
> base-commit: d12eccbcb79a4fa35c3aa588eb79056af62eb859
> --
> 2.56.1.750.gf70dc682cf-goog

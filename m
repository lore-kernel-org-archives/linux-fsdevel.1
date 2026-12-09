Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796782726;
	b=v+gmAVazA3T4ZXDX/2Qa+IfBRKVVXXK3i8sPyi3kfQOIrvpymcXTLyqk59GG3EZSd46m
	 10NI2R00aAJcvKclpi+QqZjrIOhjllrjQM+ARi+dI5zMGI3k3vrAPe+G64yxHhg+UcgjG
	 lWskB0E8K/4i0af7kf/6qZavJHZD7Y3sVIglptMf8RCspPDZmv0Dis8If95TyqlrMEbR+
	 8mUCXqYgG4jiYID7J199QaYZuJ2hpt6Vy6m+7Dis4HUoT5G2NdTvegF0IZ/QZDDgvKAWx
	 HNLVXKJryToi6k+EjfVW31SQmwv5lS9RQxr3dh96uTy4awzavFQohnN4xzPYmOTWV7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FNSJ8fZwWQ5khbBb5tyziTYIgkhbyzzh5v94aLQMSN4=;
	b=WmRRxGuPP0TUM4fABigsviG0h/0HHJvS6f+YQ26x+OAABOqzDuLXr+9MfZT4PrUnA08A
	 PCbeojsF/+3e+jRlyKgccflyXi62m6NCzZLY5iXULtCIpf0KPzHBM6MloU+4i9eJ68/CQ
	 YmdZ73dUeUiZnIgK8JHDAmextLL1/YrbB4c8Jg9+ph9ZsV/A7zqSablyUuhC8+qA6zGz0
	 l5R605NXxqOeSydO4GgPUSYWtKBvWw18GGWAnjTgD9dKnSt1LBkSHpr+L81ryCqbXKFU8
	 XebwMva6UiCepqA51DGlUTpSSx7frUc9STq3UzoA6uq1Dk3Q9iAZtsxGzIPkIh0Z+ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iBdVmz8n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC89606A320
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 02:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC89606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iBdVmz8n
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c35549daeaso4173e87.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 18:18:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796782724; cv=none;
        d=google.com; s=arc-20260327;
        b=JE8ZLNb9kALPqpmiOxwM+/QoC0QHKLNNIAsJ2RGkeUsyHEHUa05Zkw1vo5mJ2wTF/P
         NFuzHONKfYhWpWC0nOGg7gVmQzt+AwledjR014LPRsz3FkPKG4CBx1WoKNqb1NIYnU/I
         SUPpTFzjFjqUdQJlujuIKMjuFatoo8UsRWc6nY5cGX9xMw9uWV+wADpZSWFZ0bTDwEQN
         IItvACwQ2r1RQ9hXWWOt9St7x9kk4/qbTEyNN8lbC9IZVF684T+ve4DcJkiuii4k1L47
         fAlXctdDFxmUrhN0I4STTLY4HIvFV5LJd9Qb1MfucprJKUz9aZ/AUtg//DeRjgMJrtdJ
         +Rng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FNSJ8fZwWQ5khbBb5tyziTYIgkhbyzzh5v94aLQMSN4=;
        fh=6416khx6HFlti8ojyA4TIe8iLaq0XaaqXSC3Facr5Ec=;
        b=lNI412XA8dHAi7bGVXsyMBe7KWlZqkOt8D+YAvrsglXquz51/Wc+AfpMOMusJQdYAD
         ev7MFOBdkD0hbLLu09bCEsiTIqpnm/9oJxmEIuEC5yL+ZFXCPJdRici3tS4WPw2JQxSo
         DY0iKZcqv6f4WSSaSy5TDmXI1/BXkfzJ7E1Iw5C1IwzZyhtXAvJcmFJJI/SdxUkjfcWE
         p9cK0voTMq0jLtlDB2PVGxvCXJv/lKdaViQsEKu81FmzGzvWaVmV5Rs6C8sF95JyJKIi
         Ga3PMHF1Q5dBeTe+ERn9vJm5yzDIp7n+UzbwygC98kXFZQaN92XKkjqWcuZKk2J8idGO
         ydiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796782724; x=1797387524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FNSJ8fZwWQ5khbBb5tyziTYIgkhbyzzh5v94aLQMSN4=;
        b=iBdVmz8nmW/UkB2OyH20iwgC3Fh5vMpK2+3CPNQ9eITq0dZNgtQwSr7rzZ1Ki1Iy6b
         hKFkk1pmA5ka00FHwynsxOq24hZCY4PUO7iTwMa+Jen7/2QqBnaHl7S2QeRT8uSBuFkj
         UdFklZwmqMAdt6/sSjLi1/9oDNOLo/b0wRYLizvqpU1a2CshHlQWcbyCo7+QLl2Qfx/D
         /FrdZePab2ovnUUS3DSlHg0UyENeUgModA5SNU5LOads4bbibKfhlg4GztDEm629Y4C/
         BCVQzHBbI8tt7V4JG64HHwESrva54wN1o7+T2qtltDxudoBksd5vODuFw+6/tZEEbyXn
         VJNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782724; x=1797387524;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FNSJ8fZwWQ5khbBb5tyziTYIgkhbyzzh5v94aLQMSN4=;
        b=ps4yEoSN+Ywls9DnmDWLjsG1w3x0OhElB6qN0mn16shbQThtJ6sKub7x/M4q2eXe3r
         /8NP191DLsPkxOpypytKKAbmS12TRDm+4NffB8jI7c3IDhYoA8gOtiCiI6TJjqs0/VF3
         y921KFuJcfQg8KZktoEHrBxcg0XihWflhls9ZlxDe3sZf4Y6ZFELjO09kcAp4pYTzoXo
         YCZv+XqOXKjeXCtNhnt8FdAMVCKJNyaAq2VRHRPm2XCYmwFIJ5gXEOpzGd1eag4W+lgU
         uNGRj47UShuAYP9oh1zy6SQHJy6Spe8huYiB0vQ6QMbd/9ku/9xBjoY/gZXqNPmpvpqj
         JWyw==
X-Forwarded-Encrypted: i=1; AL+hErF6Z+ZRqlrxP1A1c50aaFqeGH1R9itXf8W8loSqd8xaXXIiN6Zq/vXx3KSWlDc2J6cI+IH5AJtUbDbuloOF@vger.kernel.org
X-Gm-Message-State: AB4q+uFxzazrDy5OJATdVM4llXYoZsp595f4E8rAJNEpDQ3WZSrZTmpA
	hxZURWa4JiK7HSnSiHW7o8a5gm6mRGhhzAsQpwBaI3I4dWXOq0poazUiH/pRgi+X0/eDZCfDt9F
	wbzFWnJOx1IDA28ufkKIfNW+EfcEAJ/MAFYh12wqB
X-Gm-Gg: AZFdTZewK5Wduo9yTZYV7RSYex9anKmo5mTwYCsp5/GOYVxVW7kHf5FkX3rQbptNB7X
	1PthYqST3QRQYh4WU2Wl+Q+VQXTdXWOwA7v4Urn525gc4rOtt7B2KKAptOLkSYvXQbgNnss61XS
	kZHtPNGtWnjw9mbTGTSJLumilnKQU3OcRKPn6pCx8RCaw6CuHFROrPclOfN/GBMbfLqgM+dq8Ap
	JZL9O2KPfJTXrLU/dWjpb7ntiHlOyraVYDRmCuvJJ+IJnmILwxKxoSZCBn5cQ8zwwCjxeRc3QeR
	XZSmxY6V2AAsJpLuzsNsrJ19NOvSXeEr2P6jFfqhhp6zTuHjVpZkuPp3JYGcYe2DgAFQLzU/YIs
	KSDQQlz6ACgJ7+7OnpW1E6+lmGlGDaoJdGFrjQwvgZwEfjHNnevazUo6wwOj+xwXQByiBDmbbmb
	kv9WQ5ql7zwiBaN6BvuM6j+WZByXMfGU2gRxrb1i7GKp0g
X-Received: by 2002:a05:6512:6c3:b0:5c3:858a:ec53 with SMTP id
 2adb3069b0e04-5c3b69f7ce7mr20639e87.30.1796782723247; Tue, 08 Dec 2026
 18:18:43 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205100518.687948-1-arighi@nvidia.com> <20261205100518.687948-4-arighi@nvidia.com>
In-Reply-To: <20261205100518.687948-4-arighi@nvidia.com>
From: Josh Don <joshdon@google.com>
Date: Tue, 8 Dec 2026 18:18:31 -0800
X-Gm-Features: Aa3M54oCD97tY0j1SJ3Ve5AJZnzD0to83Y7kMwa_dbCCdO7rFS_BERkiGCaBn9E
Message-ID: <CABk29Nsz0Kqq4xctseo5cYsFGEjwdU25J7-xOpRBM2wy8PxqMA@mail.gmail.com>
Subject: Re: [PATCH 3/6] bpf: Let kernel code import pages into an arena
To: Andrea Righi <arighi@nvidia.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Vineeth Pillai <vineethrp@google.com>, Peilin Ye <yepeilin@google.com>, Zhi Wang <zhiw@nvidia.com>, 
	Lee Trager <ltrager@nvidia.com>, Balbir Singh <balbirs@nvidia.com>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, 
	Himadri Chhaya-Shailesh <himadrics@protonmail.com>, NchangRoy <royfru44@gmail.com>, bpf@vger.kernel.org, 
	sched-ext@lists.linux.dev, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Andrea,

Thanks so much for this series, sorry it took a while to review.

I think overall this looks like a really good direction, based on our
previous discussion on v1. I only had two comments, inline below.

On Sat, Dec 5, 2026 at 2:07=E2=80=AFAM Andrea Righi <arighi@nvidia.com> wro=
te:
>
> A paravirt transport, such as pvsched, can share guest memory with the
> host without a file: the guest registers ordinary pages with a device,
> and the host driver pins them. Such a driver needs to map the pages into
> an arena, and to revoke them synchronously when the guest detaches or
> the VM goes away, without waiting for BPF programs to free them.
>
> Add a kernel API around the imports of the arena:
>
>   int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,
>                               struct page **pages, u32 page_cnt,
>                               void (*release)(struct page **pages,
>                                               u32 page_cnt, void *priv),
>                               void *priv);
>   int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr,
>                                 void *priv);
>
> The pages are mapped like the ones of a memfd and stay the caller's:
> the arena calls release once it no longer maps them, whether
> bpf_arena_unmap_ext_pages() revoked them, a BPF program freed them or
> the arena was destroyed. bpf_arena_unmap_ext_pages() returns after the
> release, so the caller can free the pages then. BPF accesses to revoked
> pages fault like the ones to free arena pages.
>
> Suggested-by: Vineeth Pillai <vineethrp@google.com>
> Signed-off-by: Andrea Righi <arighi@nvidia.com>
> ---
>  include/linux/bpf.h |  21 +++++++++
>  kernel/bpf/arena.c  | 109 +++++++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 128 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/bpf.h b/include/linux/bpf.h
> index 4f8d419fd824e..53521e65fc2f6 100644
> --- a/include/linux/bpf.h
> +++ b/include/linux/bpf.h
> @@ -789,6 +789,27 @@ static inline void *bpf_arena_alloc_pages_sleepable(=
void *p__map, void *addr__ig
>  }
>  #endif
>
> +#if defined(CONFIG_BPF_SYSCALL) && defined(CONFIG_MMU) && defined(CONFIG=
_64BIT)
> +int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr, struct page *=
*pages, u32 page_cnt,
> +                           void (*release)(struct page **pages, u32 page=
_cnt, void *priv),
> +                           void *priv);
> +int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv)=
;
> +#else
> +static inline int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,=
 struct page **pages,
> +                                         u32 page_cnt,
> +                                         void (*release)(struct page **p=
ages, u32 page_cnt,
> +                                                         void *priv),
> +                                         void *priv)
> +{
> +       return -EOPNOTSUPP;
> +}
> +
> +static inline int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 add=
r, void *priv)
> +{
> +       return -EOPNOTSUPP;
> +}
> +#endif
> +
>  extern const struct bpf_map_ops bpf_map_offload_ops;
>
>  /* bpf_type_flag contains a set of flags that are applicable to the valu=
es of
> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> index 2de13091750f3..35704ae12e69b 100644
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c
> @@ -1101,7 +1101,7 @@ static void zap_pages(struct bpf_arena *arena, long=
 uaddr, long page_cnt)
>   * from vmalloc area and from all user space vma-s, so that nobody can
>   * populate it while stale TLB entries or user ptes are still around.
>   */
> -static int arena_free_range(struct bpf_arena *arena, long uaddr, long pa=
ge_cnt)
> +static int __arena_free_range(struct bpf_arena *arena, long uaddr, long =
page_cnt)
>  {
>         u64 full_uaddr =3D clear_lo32(arena->user_vm_start) + uaddr;
>         long kaddr =3D bpf_arena_get_kern_vm_start(arena) + uaddr;
> @@ -1117,7 +1117,7 @@ static int arena_free_range(struct bpf_arena *arena=
, long uaddr, long page_cnt)
>         int ret;
>
>         /* An overlapping free must not release the range before this one=
 is done */
> -       guard(mutex)(&arena->zap_mutex);
> +       lockdep_assert_held(&arena->zap_mutex);
>
>         ret =3D raw_res_spin_lock_irqsave(&arena->spinlock, flags);
>         if (ret)
> @@ -1194,6 +1194,12 @@ static int arena_free_range(struct bpf_arena *aren=
a, long uaddr, long page_cnt)
>         return 0;
>  }
>
> +static int arena_free_range(struct bpf_arena *arena, long uaddr, long pa=
ge_cnt)
> +{
> +       guard(mutex)(&arena->zap_mutex);
> +       return __arena_free_range(arena, uaddr, page_cnt);
> +}
> +
>  static void arena_free_pages(struct bpf_arena *arena, long uaddr, long p=
age_cnt, bool sleepable)
>  {
>         /* The first mmap() may be setting the user range right now */
> @@ -1599,6 +1605,105 @@ static void arena_free_irq(struct irq_work *iw)
>         schedule_work(&arena->free_work);
>  }
>
> +/**
> + * bpf_arena_map_ext_pages - map pages that a kernel supplier keeps into=
 an arena
> + * @map: the arena, which the caller holds a reference to
> + * @addr: page-aligned arena address where the pages are mapped, as BPF
> + *        programs see it
> + * @pages: the pages, kept by the caller until @release
> + * @page_cnt: number of pages
> + * @release: called once the pages are no longer mapped
> + * @priv: passed to @release, identifies the pages for bpf_arena_unmap_e=
xt_pages()
> + *
> + * Map @pages at @addr, which must be free, for a supplier such as a
> + * paravirt transport. They are imported like the pages of a memfd, see
> + * bpf_arena_import_memfd(), until bpf_arena_unmap_ext_pages() revokes t=
hem,
> + * bpf_arena_free_pages() frees any of them or the arena is destroyed. T=
hen
> + * the arena unmaps them and calls @release, which may sleep: BPF progra=
ms
> + * no longer access them. They write the pages through a kernel mapping,
> + * which doesn't mark them dirty.
> + *
> + * @release runs under a mutex of the arena: it must not take a lock tha=
t is
> + * held across bpf_arena_unmap_ext_pages().
> + *
> + * Context: process context, may sleep.
> + * Return: 0 on success, negative error code otherwise.
> + */
> +int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr, struct page *=
*pages, u32 page_cnt,
> +                           void (*release)(struct page **pages, u32 page=
_cnt, void *priv),
> +                           void *priv)
> +{
> +       struct bpf_arena *arena =3D container_of(map, struct bpf_arena, m=
ap);
> +
> +       if (map->map_type !=3D BPF_MAP_TYPE_ARENA || !page_cnt || !releas=
e)
> +               return -EINVAL;
> +       return arena_map_ext_pages(arena, addr, pages, page_cnt, release,=
 priv);
> +}
> +EXPORT_SYMBOL_GPL(bpf_arena_map_ext_pages);

What do you think about making the addr arg optional, which would
allow relying on the arena to tell us where it was able to find a slot
to map the import? This could be nice if e.g. we have an arena both
allocating normal arena pages as well as importing pages. Then we
could also reuse the existing arena page-finding bin pack logic,
rather than having downstream deal with the fragmentation.

> +
> +/**
> + * bpf_arena_unmap_ext_pages - revoke pages mapped by bpf_arena_map_ext_=
pages()
> + * @map: the arena, which the caller holds a reference to
> + * @addr: the address the pages were mapped at
> + * @priv: the @priv they were mapped with
> + *
> + * Unmap the pages and call their release callback before returning, unl=
ess
> + * the arena released them already. Either way, BPF programs no longer a=
ccess
> + * them when this returns: their accesses there fault like the ones to a=
 free
> + * page of the arena.
> + *
> + * A bpf_arena_free_pages() of the pages that a BPF program called befor=
e this
> + * is complete when this returns, also if the arena deferred it. One tha=
t runs
> + * concurrently or later may free whatever is allocated at @addr next: t=
he
> + * caller and the BPF programs have to agree on who releases the pages.
> + *
> + * Context: process context, may sleep.
> + * Return: 0 if the pages were released here, -ENOENT if they were alrea=
dy,
> + * -EINVAL if @map is not an arena or @addr is not page-aligned.
> + */
> +int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv)
> +{
> +       struct bpf_arena *arena =3D container_of(map, struct bpf_arena, m=
ap);
> +       struct mem_cgroup *new_memcg, *old_memcg;
> +       struct arena_import *imp;
> +       long pgoff, page_cnt =3D 0;
> +       unsigned long flags;
> +
> +       if (map->map_type !=3D BPF_MAP_TYPE_ARENA || (addr & ~PAGE_MASK))
> +               return -EINVAL;
> +       /* Pages were mapped: the user range is set */
> +       if (!READ_ONCE(arena->user_vm_start))
> +               return -ENOENT;
> +       pgoff =3D compute_pgoff(arena, addr);
> +
> +       /*
> +        * Complete the deferred frees: one of these pages would otherwis=
e run
> +        * after the range is free again, and free what is allocated ther=
e next
> +        */
> +       irq_work_sync(&arena->free_irq);
> +       flush_work(&arena->free_work);
> +
> +       /* A concurrent free releases the pages before this finds them go=
ne */
> +       guard(mutex)(&arena->zap_mutex);
> +
> +       /* No other rqspinlock is held, so this one can only time out */
> +       while (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
> +               cond_resched();
> +       imp =3D arena_find_import(arena, pgoff);
> +       if (imp && IMPORT_START(imp) =3D=3D pgoff && imp->priv =3D=3D pri=
v)
> +               page_cnt =3D imp->page_cnt;
> +       raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
> +       if (!page_cnt)
> +               return -ENOENT;
> +
> +       bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
> +       while (__arena_free_range(arena, (u32)addr, page_cnt))
> +               cond_resched();
> +       bpf_map_memcg_exit(old_memcg, new_memcg);
> +       return 0;
> +}
> +EXPORT_SYMBOL_GPL(bpf_arena_unmap_ext_pages);
> +

I'm trying to conceptualize the handoff here as a vm tears down. I
think in the basic example, each VCPU has a cached pointer to its
arena area, which bpf programs can use to look up info about that
VCPU; we can easily delete that pointer and wait for an RCU period to
elapse for safety there. But this is arena memory, so it is
conceptually possible for there to be other dangling pointers (managed
by the scheduler, for example) to some per-VM arena imported pages.
Those pointers wouldn't be automatically cleaned up here. Maybe the
answer here is that we clearly document that programs shouldn't
arbitrarily cache pointers into imported pages, and make sure the
transport (pvshm) does all the necessary handoff.

>  __bpf_kfunc_start_defs();
>
>  __bpf_kfunc void *bpf_arena_alloc_pages(void *p__map, void *addr__ign, u=
32 page_cnt,
> --
> 2.56.1
>
>

Best,
Josh

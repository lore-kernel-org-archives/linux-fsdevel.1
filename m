Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655365;
	b=veE++XWjTYjAyAnK23sxydhIKE96/y82BwaBXfTarLO2YCTmMUwXhPGL/XmGaBtV3dFp
	 PF4DmJX7pHI7THdlO01j49ocEMYL9J12mQu1qzYMzCMnr2m7bU2zO4nxlFyvPPs/92DDM
	 uWXPgCBGgKLFktp6+HySK4T3tWfHn1sezB1QM8MnmG0QegjQofLm5qdXY9a63ogbAhjqq
	 SdecBthoZedOWZzx8ysr8rOAJQ926tVTU2fr8F7z1Pcg4ifwSkJB36NfE6f2bTvaVX4Kl
	 s5kBgz+sS8BWedO2Iaf8ZYHap0Hz+zBJ7ryCcM+I/Ut8FT0c1CS5mLrjIdWbA84vGGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
	b=Ks8xzFSjR9mkc23nOT9NpzFy27Y4KT/QvY4u/TfpLvwwca3onvWN+nL93/YzRhL8vgp0
	 v6sfrH0Zh0hVCmBv5PxxvkctUndmkbuS84FqWI1WeRXP+j64wZ0QvYkl1SYptBfSt1kZ7
	 9GIEiDnl8kKnj0698xgEh3yamPWbT3sKPnRSHMY2q5RTZpt2qEiuI9VzqLQPM3l9shd51
	 zGpqDcMWNYgHypcWRrzXewe2+tgNzJFf4r7CrAAv1QzLN21YYD/l9T5w1Qp+drx+wwHrs
	 d1HdtSxlG99ZchJjbeUX9d6L/SmdVIJc6YBmKzfWXKe37UtOhLudJLMh9711sXMbpxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MVdy0jtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A8A606A681
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 14:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A8A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MVdy0jtT
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55c7445cf85so420911cf.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 06:56:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796655364; cv=none;
        d=google.com; s=arc-20260327;
        b=D3zrCjvQ4OeMlqTNUQUq+kqolR9YLKOQun+akiFucpHIRaCvmrpq994TlcK5CBDF2e
         UFLfTUTCuWUWeojj+YMynEIykuIo87tKUTQPonH21asu1xcMEy35xTA6HtxxHuxW2RoA
         JjZM+OiRjvIOSFvw8sX+T3QkarXtC5gOwnB60ifz2+ac802gcGz3jOuOt5hkXTx/N1D2
         4ts7A2pixiW2w9qM/t84kzQrsCbeIM3PjBCatRyjjBEWUg7NFtjCdjUzgeKnaXyy7uVG
         oqBeGk9muXSs8dX74+d4nrC1GgfmwqIGSPvwZnb/CXebYrvU5QhOPSUN1vetIMw4pm/m
         d8Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        fh=ARq4TjScoWuzMdAGxeerfddfI2Dwz+0GByyf3PPXV3M=;
        b=sn6g2W1fhz+hwnrnksDZhS3KbphHIoxzJy7dm36IhODqO3HayID84pq2/uf1QXbf1+
         9+KBe/AuCUPzjLnZ0cK0jc5F46boBMeI1+j05SHN1//kbBTOjJPMswpgftn5a6Aq5JdJ
         iKgVYFov8GxP6GoXXw8hz0SDdUxWuJhnxMTAqNLpPqB44fIdvZ1y0ddHp1TD4VsGdQoc
         tKDkYdTwYOcDwuTZTq8zHZiy0WKM60M6V0qr3JYtlWFv2CQrG6GHdxKTJquWhbveuIfM
         o6tNgqailzno2jwJ3M5KzXeJTEMmUY83wSn/TmEmWS20FbjrauOzAtnGA2ht7MR+s/Ku
         OFjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796655364; x=1797260164; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        b=MVdy0jtTklLzD+9B+bnHYe4MdOnNb+m7Tbm2uJPXXwGF98NqnxDbb8/gNjpaZPzXNG
         kHt8M8zq/acb42ZdERMVU0NN7KL3YplWqqII1QDukqYqRcN2zsjO4dJMZ79TZWkLu51K
         JNT7M4TZ/0SRyuS6B/B9giPJ3rbO5lU58X9K5xt+BfvLze954gmb7ZEip9nXbuUH5wgG
         Qc2IjwfN1eEYW7Q+Eh8IwK5v0SQ+CaYojLptu7x5dR4LyQwpSzohaci5GXR/Ogr8AII/
         QfIKpDhytmLe6yDg+hYBNIH7I3ljhYcqWbaZwVfHpgn1UkXBzfgv4w6yZlTRbISyfimQ
         huyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655364; x=1797260164;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        b=zXtIBsGNUJvfi0dJg5AHahSTvddLTMP3OVXJdsktWsfjSTzjXi5Pdx35i4M9xeILz2
         mPmj8eruRvqwDo9PnutoUtg5ZdBE6DgEwdM9a9+5seZu91022IhIsJkxVR/vyLh7q9W0
         Bw6SEWNeIeAnAfhsQHBomzhRYpMpC127nK4911+iwJQE/x3gbioo2wzwk9lTaEANL3EX
         4yDEW0kLITkuPo7nYat6l7eTC9o4q0uMfyKyHNg51+9m1Ew7Qfb0XxA6bmBOxAVuldsZ
         SQx9zy+aGFUjg8F5/aKrXw1ktVvYLc64HrrLRUzCbZx5qo1zXZiD3UyYuUKTi5E5ZZqQ
         /lhg==
X-Forwarded-Encrypted: i=1; AL+hErH1LsEY6CvtJ7ZHxlGGCFmVLjRevnW2v0HVMzSSm5NJs2Rwb+2GSF0wE7sl3pugmnpO+XdoDvIwxW7LeavP@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ixv5MeTEoca4JfPNqaIbnsnNfkDbFouZuH7lYTKSaAPkT2CA4
	6PMwqX8/d6is81DJhBHKQlMwvLgDEBqUdPOlPMlW4wwTysTKkQTcZZNChrWwoDKDTagoI4+U0UH
	81ffe10A58DiJb/5plsKsGQolmOpt/JQQEGENZd/y
X-Gm-Gg: AZFdTZcfTCKDyXxcQzP4o/85I1VlKc366KwHs7N7RY1vmU7OlRKoh3++dTY1HgOUQDU
	+Xyqd8Ci/LUiQt5EULKnz2gqRrP2iuOFOWBZbFIzq8LFxmSrOOfT37pf3JLREc58dYNzcxZni5X
	1zr0Bj5txnxL0qdTKO+Xegeh4HKquHGTa03M+5IR7XYH+DcvLpr64GDnjtv22cAJaH2Zw1vv5Fw
	T0F/UhQnsnMxajEnFb72V+63qD1EF+xYV7Jse2+/WrbXwtp9Xr/CBsyGloqpvMVu+r/iTnNG7F8
	3Dv5p964W9RmI0U9rofEOBpErMgPBxGkCa5gAHpu9texFY+yAvYJr91V3GYZOkAJazAn3X5EG4+
	vrFW0MMhAmTPtL0CGDQglg3zJ7eOzuZunnVIzZGeldpgLrNgf0Uq8eyqqLkBvRfybEcpTIY0R
X-Received: by 2002:a05:622a:2512:b0:55e:36f7:edc3 with SMTP id
 d75a77b69052e-55e4879699emr18714411cf.30.1796655360715; Mon, 07 Dec 2026
 06:56:00 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205100518.687948-1-arighi@nvidia.com>
In-Reply-To: <20261205100518.687948-1-arighi@nvidia.com>
From: Vineeth Pillai <vineethrp@google.com>
Date: Mon, 7 Dec 2026 09:55:49 -0500
X-Gm-Features: Aa3M54p_UXV-Vaz7pJjuNAoo_c2ZOuK3gjcQ7NElnwenGr1ep5kDYPXMPDpX1d0
Message-ID: <CA+HDTgT=oVU41n17bZtP0ksB-0e4-tJ6CPm3PqN=qTRLyym=pg@mail.gmail.com>
Subject: Re: [PATCH v4 bpf-next 0/5] bpf: Import external pages into an arena
To: Andrea Righi <arighi@nvidia.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Josh Don <joshdon@google.com>, 
	Peilin Ye <yepeilin@google.com>, Zhi Wang <zhiw@nvidia.com>, Lee Trager <ltrager@nvidia.com>, 
	Balbir Singh <balbirs@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Himadri Chhaya-Shailesh <himadrics@protonmail.com>, NchangRoy <royfru44@gmail.com>, bpf@vger.kernel.org, 
	sched-ext@lists.linux.dev, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrea,

Apologies for the delayed reply to your v2 response [6]. Replying here
on v4 so we don't reopen the v2 thread, and pulling in your v2
questions alongside feedback on v4.

Thanks for adding Patch 3 (bpf_arena_map_ext_pages() /
bpf_arena_unmap_ext_pages()).

From your v2 reply [6]:
> I'd still like to keep the device-dax import as an optional supplier,
> since it works with existing VMMs and lets people experiment with shared
> arenas right now. It may be deprecated in the future in favor of a
> paravirt transport like pvsched/pvshm once that is available. Does that
> sound reasonable?

Yes, that sounds completely reasonable. Keeping bpf_arena_import_dax()
as an optional supplier lets people use shared arenas on stock VMMs
today while pvshm/pvsched matures.

On Sat, Dec 05, 2026 at 11:03:56AM +0100, Andrea Righi wrote:
> The third one is a kernel API, for suppliers that own the pages, such as a
> paravirt transport:
>
>   int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,
>                               struct page **pages, u32 page_cnt,
>                               void (*release)(struct page **pages,
>                                               u32 page_cnt, void *priv),
>                               void *priv);
>   int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv);
>
> The arena calls release() once it no longer maps the pages, whatever the
> reason. bpf_arena_unmap_ext_pages() revokes them synchronously: when it
> returns, BPF programs can no longer access the pages and release() has run.
> release() is called under a mutex of the arena, so it must not take a lock
> that is held across bpf_arena_unmap_ext_pages(). The only user in this series
> is bpf_testmod: the API is meant for transports like pvsched, see the
> discussion on v2 [4][5]. Once one is available, bpf_arena_import_dax() may be
> deprecated in favor of it.

To answer your v2 question: yes, this API and release() model fit our
/dev/pvsched (and future pvshm) detach path well. We can invoke
bpf_arena_unmap_ext_pages() from our sleepable teardown path right
before unpinning the guest pages, without taking any transport lock
inside release().

Two small observations while looking at Patch 3 and Patch 5 (no API
changes needed based on my observation below):

1. Map refcount cycle if a supplier holds bpf_map_inc(map):
   Patch 3's kernel-doc notes "@map: the arena, which the caller holds a
   reference to", and bpf_testmod.c takes bpf_map_inc(map) on map and
   drops it only on explicit unmap (or module exit). For a real
   transport, holding bpf_map_inc(map) across the lifetime of an import
   would prevent map->refcnt from reaching 0 if the BPF scheduler exits
   or reloads while VMs are still attached. So arena_map_destroy()
   and release() would never run and the old arena would stay pinned
   until every VM detaches.

   I am thinking of an option like:
   Without changing the API, a supplier can avoid this by storing a weak
   pointer priv->map protected by a leaf spinlock (never held across
   unmap) plus a completion: release() (which arena_map_destroy() runs
   before freeing the arena) clears priv->map under the spinlock and
   signals the completion, while detach grabs rcu_read_lock() + the
   spinlock, tries bpf_map_inc_not_zero(priv->map), drops both locks,
   and either calls bpf_arena_unmap_ext_pages() + bpf_map_put() or waits
   on the completion if refcnt already hit 0. If you spin a v5, it might
   be worth clarifying this in the kernel-doc and adding an "arena
   destroyed before unmap" case to test_kernel() in Patch 5.

2. @pages array lifetime in Patch 3 kernel-doc:
   arena_map_ext_pages() stores the caller's struct page **pages pointer
   directly (without copying it) and hands it back to release(), so it
   may help to note that the pages array itself (not only the
   underlying struct pages) must remain valid until release().

>  - On x86 and arm64, a BPF program that accesses pages after their release is
>    cancelled, as with any free page of the arena, and sched_ext disables the
>    scheduler. Whoever releases them has to stop the programs from using them
>    and wait for the ones that are running first, e.g. for an RCU grace period.

Good catch documenting this after the bpf-next rebase (in v2 I had
assumed zero-on-fault). This works cleanly for pvshm: on VM detach, the
transport can stop exposing the VM's arena pointer / notify consumers
and wait an RCU grace period (synchronize_rcu()) before calling
bpf_arena_unmap_ext_pages(). Cancelling a consumer that ignores that
contract and dereferences a detached slot seems like the right
behavior.

I haven't had a chance to finish the pvsched/arena PoC yet, but I plan
to build it on top of v4's Patch 3 API and share it early next year.

[6] https://lore.kernel.org/bpf/awIR5y9x9sK8j7dB@gpd4/

Thanks,
Vineeth

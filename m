Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797110969;
	b=dhvJlcNlVAd842CiHqqJZ3iFnhktMa2Pj8IXLaXWzF0Gg5BdwrB339pNC3oRpGZ0CpW2
	 4JketcOrIxqjv6XGPQGit8MKFG8E5MRj+taL1EE1qGBoe2qgBSmOq95tk1g2VV8N0T1fv
	 4S4TTd00gWjt3OUPBlyb7S/AM43cLjrTFiLuBc6jHgGiNIqxyFyPVqg7fpxtPyK/GbVXQ
	 +k9O0yhNEWFy1ONJE72EByOqnKacsBHXp4e+siXtebNqd3IIRtLd+PVA+xqjwFruqw6DT
	 qzT5nWi80A/hJXaL7qji/Z1BwMr5zmIDEsghJRGP71hNKC0CkJyqiKmTib77B4sKX8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
	b=LgiN+xJXIi4UL3iAgozUR99OwlNLcizYPxSIQscE8O4auDud/ibpmTnFPrNazZLr3x8z
	 cg2TPT4ANwt9abPKk5XwOX9BOLX3PFNLB/TVHbVBx3FCiBrv+PoM8gcpZbocRYGDfu2ux
	 Q3ttYmhmT54jTUU8iwnNIeOrpErqTqJPGbp5sJ7ZIs8cLtDNBNaAAEhF5i+5vKWiRsq3A
	 Du+VuIYs/uMncGvNI7/SM9DSdKdhGa3GlachbZeMg0xpcl5mNvy5lkGxEX+der2xenp3Z
	 T1KMTdiBYpA0elq998UaWk7xsSsNv0uPRI8AqQGC0mNSHbx1u+EmMG0RRWZkPN5TL9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y44kpbGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B4A606A31D
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 21:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y44kpbGY
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5273da69b9so394046466b.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 13:29:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797110967; cv=none;
        d=google.com; s=arc-20260327;
        b=WNV5v5p2Uxgere+ul6um6GOxX0ppEI9JPDX2jIXKT7UXj6zEckvhflBMxAKVz05FjL
         NHWfJwAu/Z14d2Nxf5XmnkAcG6B6krJO9DyJ91uuQnkAB42lP4+wx78upx7CsL3b/ICg
         sKzoxtToNq22xmPw3u47STYi5WwjfkCPu3QyGdBsm6UrvfqM8UpqG9XW/SzgYfbULACV
         Q6O+/YLDRI/muWAvAfmjPUthfJs4X3TruSccebBMDTvqEEIHDpkGxOr7BmDQIdWRFMTp
         vPb/fc4vVGXpb2JWrJfd8aWJJXk5wee8RbnDmlSktRBUJVtyFajc9B6AkcE6hC0nPjQe
         RUWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
        fh=sHHhyOtJezHq4vs23Z1i1B1CymcAWXksZFUuPHwL7lg=;
        b=BU96dHfqFn4VQ5/f6dRRhpU2YyjCuNh8TRYq+0APASl16DhNL7QD4YGezBCIMXMG2t
         0wLNk/HdSTMusJ+4PBWHv/TYpHvXoZ8BD/dswJa1utsrbY6oCtoE9/uNV+6da9Yg7OjU
         5Zt+HU4TpuRmaLtOsCL0vrCKuUSNXb2Gl1vk+e2hw48O/88il6GPJ0BkVDURVJaoI6bC
         YkSa4DFRiu5v2GTdAwOtUr+OcTz8kipLcodjiIYhPWv39dMJtSKXuhgJQa3Bxb0WiEYm
         pN+HTtW5SIeuD+gCYOnTBw2SZCp4/whous7W5jZ8jQq+tJ5EHdZ4N0AJFHwtyJVTQT7J
         6aCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110967; x=1797715767; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
        b=Y44kpbGY+xNYrdYOJxpqxfpWaDIm46bqzmmNxT0DgoQMxDZWbMIT+Q9h19gDTl7+lo
         /7yfojtly2PX+kjZj8vslujnG6Y4DzsXiDbxHREt/3+5nn0szWrocbqdGR+HV7MIkYX4
         1wb5hmTs+yu2BZ4Tmz6m2ZP+UH/cYY6/eC8TpSJTmLGOyeMxKIVWqBPAUobD0gI27eeE
         WchIp2SupST1g5136HxLHXWN28xcu31hg3QE7vL3nGVGk3fcwXuh3dMP2z5TVEgLX+lf
         Acr8xygVeCEys0rl6UDLtzIeDO5dFFUwm2LGsPsFv2IdIrN2xjLqSaQagNLwv8mNSoZA
         pZ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110967; x=1797715767;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
        b=1i7rcDfL2hjgopofxct7p9qXoO4IMVvdGhhK2SozaCGikYbWTLndnMiUrFrtdXxyTt
         TjgdgSVKDglI4ErLpbImeFe7TSILOMa4QGRtzvTML9xxioId6foBF6w5pIwWTXmzieyl
         RpRan+mkYEVhUxfjKU5gX/gCDH4yTpYW7MEsTDnSsup5PQag7kBuvjvwyASiA6RoO4r5
         ePQM/pMW4zU6MXPM30kv2fPIQveALL5vD5dXWK5sFm9QHIaF4asrWNJLuoo68m+bqh5q
         D3uVaigDsQfhmzU34xJp8wVKSP/RSsPTRITD5FprKTCGvTUng+AmWWWrynY66f5rNUGi
         zhow==
X-Forwarded-Encrypted: i=1; AL+hErFHqUT2eCKsV+pV8uz8nB4CXYsBDl5T3vSQhWaKbLmQkA2BvM4Rp09ZEXWHuyw8tNwtsD5IEZRTc530d1yQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGl4TymY0nK03ZdYl3DS6T3++n2lg1pxKSChu7s0+b0NLIYXWPQ
	6bmIDjuM4Rw6hYqgMt3DnrDNVWPYm9Ryvdg3so+FHW+AXen0ecELPfaXOYpQy/VKJGb0SP1cnOk
	iPD8EQICelb/IAvjrL4xaGwYE2Y8rJji0TB4NENlD6A==
X-Gm-Gg: AZFdTZfRlyz2Kfe5q+Fs23mp+gbuH3nm4xnz0lEweRqFTMnw9rsthhj0WUg+46iZz7N
	MyGChoe/HLUtcDLgNCHyTfW/etTcbxc7yN3L3WDAW8Lt/l1DtMrjGBIqnRev/AasdADUwIm3Ql8
	al2SHxUn04C2MiqaPsfbnCUXpxAoz8BB4shbHDUoJbZoI4hOcmyyvxPtpu9LIPi2UvNTLtd9dUv
	wXTdIWrVkPkJe/POKZ5IuGodRF6loTrH8TZuVN4f0AhIvESINfBZI1CbfLeY96c+2p+hbIr0D/3
	2e0aBXhJEOUa9CADOpGBZRU7WSMDSw0REcUC+tEhaaQxrDsV9t4rRBDjLYPwmrUrFu8CxhNYfxw
	aSAUwz4AS8rD3Bll6KdDP++8WitNAAr3YrS+/gMx0Q1p6OoVeof5KuZBc6nbDfMHvRLE3RDREWV
	f3yuwtSw+wdU5hvBZDpONxfMO7aUaBqFl2mOBDd+QSEsXMkcJoAKya+fGw3ZJqiNNsKoUuHS1pO
	oMH/73/VO+FjK6uBfptxbaT5qmbaPP23FJ57P1P
X-Received: by 2002:a17:906:c116:b0:c55:4633:c206 with SMTP id
 a640c23a62f3a-c55f39b3fb9mr123410766b.31.1797110966379; Sat, 12 Dec 2026
 13:29:26 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209221145.1259129-1-jarkko@kernel.org>
In-Reply-To: <20261209221145.1259129-1-jarkko@kernel.org>
From: Dmitry Safonov <0x7f454c46@gmail.com>
Date: Sat, 12 Dec 2026 21:29:14 +0000
X-Gm-Features: Aa3M54qHEkclCMtaybo7awQOeSNQhBigqTpGdlfDiNVyROXEt7DL5oe4mX2Vm7A
Message-ID: <CAJwJo6YVnuhgxevCZ9zZJOKf2vs7xkCw2Mx0Q2FMnkZ2UzQ1uA@mail.gmail.com>
Subject: Re: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar initialization
To: Jarkko Sakkinen <jarkko@kernel.org>, linux-kernel@vger.kernel.org
Cc: Andy Lutomirski <luto@kernel.org>, linux-fsdevel@vger.kernel.org, 
	Andrei Vagin <avagin@gmail.com>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 22:11, Jarkko Sakkinen <jarkko@kernel.org> wrote:
>
> Concurrent time threads can see frozen_offsets before vvar_page is
> published. Synchronize the froze_offset update with smp_load_acquire()
> and smp_store_release().
>
> Cc: Andrei Vagin <avagin@gmail.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Anna-Maria Behnsen <anna-maria@linutronix.de>
> Cc: Dmitry Safonov <0x7f454c46@gmail.com>
> Cc: Frederic Weisbecker <frederic@kernel.org>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>
> Cc: stable@vger.kernel.org # v5.10+
> Fixes: afaa7b5ac7c8 ("time: Allocate per-timens vvar page")
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

acquire/release seem optional to me as it's covered by mutex (yet nice
for static analysis, so why no).
Yet, moving frozen_offsets assignment to the end of
timens_set_vvar_page() seems of more importance to me as it in theory
prevents observing partly initialised time namespace.

Reviewed-by: Dmitry Safonov <0x7f454c46@gmail.com>

> ---
> I found this while working on multi-threaded stategraph driven randomized
> and artificial container runs for runfd's kselftests. There was no failing
> case but out of interest I recorded syscall graphs, and was skimming the
> functions around the near proximity of CLONE_INTO_RUNFD, and spotted
> this.
>
> It's alien code to me i.e., false positive risk is high. I merely
> putting this out as "just in case". Be free to nack.
>  kernel/time/namespace_vdso.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/kernel/time/namespace_vdso.c b/kernel/time/namespace_vdso.c
> index 5ac7b6a6d3a8..a61e5cb63e41 100644
> --- a/kernel/time/namespace_vdso.c
> +++ b/kernel/time/namespace_vdso.c
> @@ -93,8 +93,8 @@ static void timens_set_vvar_page(struct task_struct *task,
>         if (ns == &init_time_ns)
>                 return;
>
> -       /* Fast-path, taken by every task in namespace except the first. */
> -       if (likely(ns->frozen_offsets))
> +       /* Pairs with the release store below. */
> +       if (likely(smp_load_acquire(&ns->frozen_offsets)))
>                 return;
>
>         guard(mutex)(&timens_offset_lock);
> @@ -102,7 +102,6 @@ static void timens_set_vvar_page(struct task_struct *task,
>         if (ns->frozen_offsets)
>                 return;
>
> -       ns->frozen_offsets = true;
>         vdata = page_address(ns->vvar_page);
>         vc = vdata->clock_data;
>
> @@ -113,6 +112,9 @@ static void timens_set_vvar_page(struct task_struct *task,
>                 for (i = 0; i < ARRAY_SIZE(vdata->aux_clock_data); i++)
>                         timens_setup_vdso_clock_data(&vdata->aux_clock_data[i], ns);
>         }
> +
> +       /* Publish the initialized vvar page to fast-path readers. */
> +       smp_store_release(&ns->frozen_offsets, true);
>  }
>
>  /*
> --
> 2.47.3
>

Thanks,
             Dmitry

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408970;
	b=UMzv7ufXxx1pq4ahW/c4KktQ12jGctiVuer5PLGARM7jAu4zxAR23b4dD0kW5ymAaM5K
	 aTT0929eRexSqARvdCkD9ERKWy6hafMWQiuiAiOU/YA2g5zZOifWhUxsIwfoZuBWKCuh9
	 OlxxqCoDDzmGOkaZh1rhoO4ffb3sfCmpkub+dVeTIYwgt1CFswYH9AngQ1N4HFqquPIOj
	 wiRN5LFEPbmOO9t5pUfl2cPHRJnxXJkErlnONuElJqamR24IbxpkpeBLDXeNEuAEMLLMP
	 zat7qJ342eqRGCvH1P2mVdB6R5O3eSDkqPFk6eY0Z42x1AGA+XOnCMTNxwtV8FxQaAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408970;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zVQBqvFoWITekjQzJUrsM7toraShLPvf4sVaJX73t4o=;
	b=lexilEQjDDkoHgZfH1gPB5Y7afvv6G/1yAMtpRoJFKxejbl2dcTjxesPo+laQWJ9gj1m
	 98Z9+Vr4g8h9De0/AJAAte/WnDLYl5oF7wmH2SD/VbFZFzGWyfO2zTBcQ+6NPCQ7UVx7Z
	 NtTO7O/tGZ+j6m7ySTu/Cx8Avtk7ToUM/W4BcXXVFb7QSe7seppt4IiZ7JejOtZwrlN4/
	 O2a9sRH08/ye/IQQFAOd6P8N6IeJT/6WqgERBYmgZ4SGBCAbzhLcvePUr15Ood3aPLC+J
	 c3eY/Rz9aSARaXrSYMyEV5ulKr3dym7BMhaV9Z1cG0qR22kbjOi52aVtlQjO834BiBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VQAZONIB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mCI4ZbKO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CD1606A320
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 08:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18CD1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VQAZONIB;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mCI4ZbKO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797408968;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zVQBqvFoWITekjQzJUrsM7toraShLPvf4sVaJX73t4o=;
	b=VQAZONIBLBO3OkNtpjD6DXFpMpWdB1sTLcAyZC6pIDacvl1Dt/fpjwCoLCXKOFzKJCl/hO
	IeVlAdBfmSFeHKxclb+90PO4vaZFXws4zeu238jSkNPof7MrJK+rtPFYKcKet+L0MiN2Jd
	sRnEhuAAcNXPXm3PHJuq1Vu6v0kB9Tg=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-325-Wiup3Av_Nai3N6_5y8WDLw-1; Wed, 16 Dec 2026 08:16:06 +0000
X-MC-Unique: Wiup3Av_Nai3N6_5y8WDLw-1
X-Mimecast-MFC-AGG-ID: Wiup3Av_Nai3N6_5y8WDLw_1797408965
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd84319f38so12008385e9.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 00:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797408965; x=1798013765; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVQBqvFoWITekjQzJUrsM7toraShLPvf4sVaJX73t4o=;
        b=mCI4ZbKO5XcrTRk2GsGUzx+A1QYDGzlIMmaALkf8tP0QvQVJEiO0z3p3FJKkKL9le8
         rsDmhM9rkWraX0q7ajwfPVsWyBuOWr2I8gBBIobKdnVTQF/ZVNJPJoeA/7SzT9S5z6S0
         1TbtuLgwKzi+VbK6lSxrWUkKHSr+u2UPZOVP7b7vRk4Efdq2T6jotuvWkp6RSqP29ceh
         GLtPmKPwL+CWre9j1xNiBf11aKMxdMLOy9YSnrtFC4qCgvKfrixUB/BZbtPCnIQ33usE
         ZIX1BnpJ4di6VWTLjNnPhyky2YiHB1HMkzEiZYi8x7v5zVbv3uD5dsMyok9Wcl4rBvo3
         wHBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408965; x=1798013765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVQBqvFoWITekjQzJUrsM7toraShLPvf4sVaJX73t4o=;
        b=pxCtG08JbEXKfm1WfyHERaMnnhqg29563Hq5PxU0T/WHumC3bex22LbtFi1oE6sBCu
         IfbLa4VWpnfW+oVbhIAsz8QFzBq88T+LTnyIDNUUXKBk7+fJskUr4h4f02DK0w5+/p4Y
         US8sV1y0L0DEVEJWnwY56BIJCQYB9Fxob3pLG/vUCjMV9KJSj8CHLQ5rPvQeeOVLdwIY
         ds0mDG8jkSdmXy7aOml7I7uIGEPrI+B1iccrDP11B2IH08BqjA1dcZI7vYZP2/TZXhnI
         f17LSfwnPx6eI8DqEZbXHQvhok893nivAS+S5MacxcCkwf58BSgjuMjQUqfpmPubghf0
         sDzg==
X-Forwarded-Encrypted: i=1; AL+hErEhZSPJhwwiWfaoQgfIlfihzo/ZNuab5C9tUXA+5/aruH1yDtkjni3w7XVxuS39MAyUBioI+1l5j2QMNnAX@vger.kernel.org
X-Gm-Message-State: AB4q+uEamBoYXb9BDAMmBr6+2VwWD90HcC9psHFUeNe090FIVBBmO9Lf
	AFHuCrnoKjhjgUxwGniyNgKUr0/Fx8ukTHXwsZVs7MyO3QI7os9RnsSzBYCswHT/N9bTSduYsBb
	6fWb/JVmyFMchvFr6rqjl5CMaLX0QCjhFKYPm2HDu6xChSU8ciwGrHQHKm4JcgJKROjA=
X-Gm-Gg: AZFdTZfMnNlW5Ot5A3mmstu8qDOzKeYx4FzWkpwV5XuMWn5DxXEA99T3mhyARE//2eH
	R+q7kyMQtOHELTeGKVAMVfjLwTPQxrD2PuAbZjznA1CBOEKK8LDutos8PLEX5OILuB49laL69PM
	d9a4uo13QhiZQS8vY25WWQPJ7ElWMreXuo0cr54J6gDbworXJF8Oo0kz/A29uDCLyMkyLRFO58W
	Rtz9F3H6OYRXQFVzOvGlcP0dbTWKL2dGPJo2Ry9e0tX/s4Ca1owy8K+k/cAVgFRbcyEJ4SUPFUN
	44atoHbTfDvST+FcNw2CBJDJ+xS8NLfOUMGFghVwes/aBFsoGsmWY3Tno/CUtAjF4illz23wEmb
	EXghU1y+z1uwJltEnMXNVCHX8e2GcVduZaVTdtNVxfZcRwgRo/BRM
X-Received: by 2002:a05:600c:37cf:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd92cfd1e7mr34370555e9.10.1797408964922;
        Wed, 16 Dec 2026 00:16:04 -0800 (PST)
X-Received: by 2002:a05:600c:37cf:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd92cfd1e7mr34369795e9.10.1797408964246;
        Wed, 16 Dec 2026 00:16:04 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm4059532f8f.10.2026.12.16.00.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:16:03 -0800 (PST)
Date: Wed, 16 Dec 2026 03:16:00 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, virtio-fs@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2] virtiofs: fix lost reply due to unaligned cache line
 sharing
Message-ID: <20261216025140-mutt-send-email-mst@kernel.org>
References: <20261125093908.48619-1-liwang@kylinos.cn>
 <20261216031939.9219-1-liwang@kylinos.cn>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216031939.9219-1-liwang@kylinos.cn>

On Wed, Dec 16, 2026 at 11:19:39AM +0800, Li Wang wrote:
> Currently virtio_fs_enqueue_req() maps fuse_req::out.h in place for
> DMA_FROM_DEVICE. The object comes from the fuse_request slab, created
> with alignment 0, so the allocator only guarantees ARCH_SLAB_MINALIGN.
> out.h is 16 bytes and therefore shares a cache line with waitq.
> request_wait_answer() updates waitq while that DMA mapping is active.

and this sharing is not allowed by DMA rules.

> 
> On a non-coherent DMA path, unmap of this partial line writebacks the
> dirty cache line and then invalidates it. The waitq update stays, but
> the reply the device stored in out.h is overwritten by the previous
> contents of that line. Those contents are still the initial zeros of
> the header. virtio_fs_verify_response() rejects the header, and the
> request finishes with -EIO.

I'm not sure there is any guarantee the waitq update stays, I think
invalidation can corrupt waitq in an arbitrary way. It just did that in your
emulator.

> 
> A virtio-fs device with cache-coherent DMA does not require that cache
> maintenance. Losing the reply requires the device to write the buffer
> through non-coherent DMA.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-41eaaf0f-0eb9-4809-99cf-5f83439eb848
> Signed-off-by: Li Wang <liwang@kylinos.cn>
> Reviewed-by: Michael S. Tsirkin <mst@redhat.com>
> ---

Given you kept my Reviewed-by - changelog?


> Verified the issue and fix using a helper script that extracts the actual
> struct fuse_req layout (offsetof, sizeof, alignof, and ARCH_DMA_MINALIGN)
> from the kernel build configuration and simulates a non-coherent cache-line
> writeback ("dc civac") when out.h and waitq share a 128-byte granule:
> without the fix, a dirty line on waitq overwrites the response header;
> with 128-byte alignment/isolation, the header is preserved.

Except...  how many people run virtiofs on hardware in non cache
coherent way?  None at all, right?  In particular, things like
endian-ness will be broken... So the question is not
this scenario, the question is whether this somehow triggers with
a bounce buffer for confidential.


> 
>  fs/fuse/dev.c        | 7 ++++++-
>  fs/fuse/fuse_dev_i.h | 7 +++++++
>  2 files changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
> index b198cc729cba..6ac1cdf15a21 100644
> --- a/fs/fuse/dev.c
> +++ b/fs/fuse/dev.c
> @@ -2340,9 +2340,14 @@ static struct miscdevice fuse_miscdevice = {
>  int __init fuse_dev_init(void)
>  {
>  	int err = -ENOMEM;
> +	/*
> +	 * The DMA group on out.h raises the struct alignment to
> +	 * ARCH_DMA_MINALIGN where that exists.
> +	 */
>  	fuse_req_cachep = kmem_cache_create("fuse_request",
>  					    sizeof(struct fuse_req),
> -					    0, 0, NULL);
> +					    __alignof__(struct fuse_req),
> +					    0, NULL);
>  	if (!fuse_req_cachep)
>  		goto out;
>  
> diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
> index a8eba46a3e51..aa817842ebd5 100644
> --- a/fs/fuse/fuse_dev_i.h
> +++ b/fs/fuse/fuse_dev_i.h
> @@ -12,6 +12,7 @@
>  #include <linux/wait.h>
>  #include <linux/workqueue.h>
>  #include <linux/fs.h>
> +#include <linux/dma-mapping.h>
>  
>  /* Ordinary requests have even IDs, while interrupts IDs are odd */
>  #define FUSE_INT_REQ_BIT (1ULL << 0)
> @@ -90,11 +91,17 @@ struct fuse_req {
>  		struct fuse_in_header h;
>  	} in;
>  
> +	/*
> +	 * virtiofs maps @out.h in place for DMA_FROM_DEVICE. Keep that
> +	 * header on its own DMA granule and start @waitq on the next one.
> +	 */
> +	__dma_from_device_group_begin(out);
>  	/** @out: The request output header */
>  	struct {
>  		/** @out.h: The request output header */
>  		struct fuse_out_header h;
>  	} out;
> +	__dma_from_device_group_end(out);
>  
>  	/** @waitq: Used to wake up the task waiting for completion of request */
>  	wait_queue_head_t waitq;
> -- 
> 2.34.1

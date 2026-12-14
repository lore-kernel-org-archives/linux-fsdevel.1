Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274593;
	b=TAMhwuH361irtXNSK8MIKo2hoRKYsizGE54yx7cHQVAfFwp0fnw+QpWjD4v3B0qIkGOg
	 MZto5u0gC8WSQxVD1QwyPwct/uM+XA52Z062gfb/BQEquw+dup3j2PRVwEQLROnKErSGm
	 elXhZKZ4ifI+LOZ4+YlST3iLz4JkzASdCPxhmaa4+XzyS6zCsr8hYvurxxyjy4Ka4w5Er
	 6yVB4x4+VTH7neocKHS55pY7z66xpDYwNp2C640f6lB03NAwAmd9UjQYfVQ1KTOf07UeJ
	 EcKPMTwIDPmT6QrY72Z8O+vkDu7UAuegQTTVxgviUo6AFLpJP3EC0g/wvePM7LURwnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
	b=t/Dyp3/JbQ8nJbRXa+fnYv5TWsgfELpHnuHXKhRlILm5ntZYubYoFnfADisqFsc6/B4U
	 /URy/aKRDVniBj9v9hgNL1Gg8VeSWI5T13fmqX8R5CqDGBb8Ju3faD6PQDP9+L5zIL79l
	 ZF14BnUcIbWkc2OqitWx/j49XnPXvBmvCS29dI1US6EKIkFmLWAn68I+8FqHvgFpthWoJ
	 z2wEaE+F0sS3BV8qIIO1nnlGBLAbatlFFMaikMyDrRx3mMgedR1b7daqeH6R6Oswa6rc/
	 crzhEN+NzfRpxAaHNvz19h5KmbG/WU9PNUuUvJPvrg+tOKxG/i+YEyuXNlOzUZGpKjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QW4F8EHp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70723606A331
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 18:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70723606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QW4F8EHp
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67e4466bd5aso511287d50.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274589; cv=none;
        d=google.com; s=arc-20260327;
        b=BYqOhoIq8S4Ve88Vfurye4W5t6wttUnSbiLGtP8mUodtqHPIFp7EM42YGX6RexS0q5
         1t67P6KxEBRdShcUa4DfzCoj7++CuRl/x/mjV52uioS2C70FFy5xJz1lW2k1nWiLWRfD
         d4yMyAIdoqxAxezljP3px78wWqbju9tChT3liMm7TU675vjmsqoDVuLPzU6VaGZidZZE
         qvW6uUHr1Ln7Jo8suF7VxnzIQPtpBTIQdXs50HEQo+NGdXdzCDQWRCtLP+PYEsvc9OjT
         SffFmG6hjj/dZ3bpxvRi8DDGiVhB8FLP8VzLLGKSRpqa5H4kG3AOoMmnXkhkeaY9nRoV
         ogng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        fh=KJLC4S1mu7+lEoBTyIBIpsO2SgRqZCP5KnmyguEF/Ls=;
        b=nqJtX0wYWWGENOAX3t/b5iBFpRfAT2K9iHHipnn69c3+qszW1altPcS3ot9am7la70
         Dumq0UmISbYhhn459SEcI3NIOTy3e8rxsn4Xh/H0iyzjk1IzzwI3QLdnI1zsSPrqwzNS
         yu1AMYkK/UIweKm8DLM+CkESTbf4fhuLHRwh0Tar6qKAUgS3gB9XzwW5GZn/TTAD1/Tg
         8eVU2ZWs3xEmaq1HwsUP6cLT2lSsms9W3096PE6tZGArhF/hFWcE8K/JQO8XOMFj1dro
         MQAb0HJwYu5IYFXS2Lna0uXRGIRGMMojMBMcJoU683BpYlKIFnMesQA+ZenAGDtx+nLj
         ne2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274589; x=1797879389; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=QW4F8EHprh6uyWJcKORGorxEUKm/GG5UuuHPqVEZSJZach8BqY2sVKT8BKm73IyYPC
         4bB64DPnyb/oQHO0cwu26lr0CE6UX38G0i9XsY321IFbyMsHbPAiJTnuFIvxxfv7qj4+
         SiVe75OjyyZU7CMwbdzgCx4+gNs2ddkMaxASg6YIXXyFx6evpPnolJn/goB8kVClcvxM
         UFGf+eZN5Dxel+jcpXhhgwHo7xrRBN1JtFeYozfeZiH391YCkiiUDG9hqvCXQ4O9qbTr
         yJIymutat1uCGbQgoxecLL27m2boZD05M4j3iyQWYq8w000AkGxAOQKEpKeqUkipvk31
         VGaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274589; x=1797879389;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=bAh/PwNm4qNCWZZI08ESIvGY+IxVKoiJF5Vcqchl4N5VtUqHwlEdElZlJ58YjgualB
         pgjfcc2ubbvqiqAOHhFbWSl9Me5HpbFLb4uADpqw5GS6l/zOD6RXHFP6JlzHjH746FyT
         KABE+F2Xfpca/YvzvSgkuK2/Vxboa/ssAqAvY4hrOJ+8vKv04wmGny+elh6XVnrgcknF
         PXe4YzTOhFa2tyBl1KmNZZ0f1QQwDsOMpuIQChWmueWusT/Wv2BUi0nAlhEXImWq3YRl
         QwzsN7InERJHM4wfL8hDNvsneVLot9BLtSBa+dcZAdFTBSlTbDfoTsqJjfYrtYvL8dDL
         3yjw==
X-Forwarded-Encrypted: i=1; AL+hErH2g9SfM7Kv04rR8WMG8dSat2SSc6sfLiFECh1qQCLQAtCCQspLgEHMqARsoGMGi+LTr3mmYjXPQ0ZutEwe@vger.kernel.org
X-Gm-Message-State: AB4q+uFKzWnduq6OcdBoJQKUSzRkbdlC3A9nb+9UMizyf9M3f8RKxX0f
	onICkdkYRNiQBpjREWhEtILr2poXFb9Mf6zURoo/NSP4b15/rWmvvd+xFEmm/KX7HkTOOPOr6FM
	M+Dg3MV0U1jeBGBVBEHvIcGhq0o+0vCE=
X-Gm-Gg: AZFdTZfWT055s0W/xwuI9qxdlrAwfD5bXk2CPK8uEqGX+DAIICuoCUjpyydWVS3POkh
	HeEp2HxJmAkvkHzHJ+y3nDTmyxiFncSHMvzmH2rm1SkIS0RqQqRH1R/GhHmcHCxBYIjWi0aUtqU
	/+E8bD/CrkSjoeQkIUCM0/ZXZt9dAsbpQJCwTYR8gcWbWhMDLqLuMG07H+pcX1i2RlW56VJltNd
	UoId6ESkbJlZcFnyQPDwjIfkKTBauiriXmnlXTmgYxmLUND5aRHb0r/Of+pwS/6KEvikubQLtJ4
	r+M5AKAetQzsoi/xd+SIKom5pm0AMmmN+q70QE1vMl2CSILRFYgXkfIH9YsdfFUFh5RKI9cfZNI
	Kiu1iHIMi+OTi5lmFcA5dtvRXZ6OAe7qWzbuVetAJX2qoCLH+fA+wc8GLYg==
X-Received: by 2002:a05:690e:bc2:b0:67e:47eb:8f80 with SMTP id
 956f58d0204a3-6805e9607c9mr7487332d50.5.1797274589346; Mon, 14 Dec 2026
 10:56:29 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:28 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-3-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-3-jeffxu@chromium.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:28 -0800
X-Gm-Features: Aa3M54ottWS4ln7uNnKfaxbNYfScjK14xgZzL7w5X2EacduPwBbG7hHt0cdHwTg
Message-ID: <CAPAsAGxRY=DWhN4aNE_WVrO0N583VMd8QNFuNXgTkvZ9WQCbTw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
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

> Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
> allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
> GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:
>
> 1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
>    and
> 2. Return a match-all (0xff) linear-map pointer from page_address().
>
> Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
> kasan.mode=sync, async and asymm.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>

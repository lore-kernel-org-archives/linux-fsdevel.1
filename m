Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771464;
	b=vdGBoxVMkkWeR9Xh+RCbn4XOZlF6f3Zw3CXMoqBovriHyapgXockKMyocns+tioKo0rh
	 f8lmUUdLmXHV0wqDfhmDQOw2fUjYduw48fRY6MIAvPYrHLHRh7Iy/jCuMTrkMHG1ZwUd3
	 B2VqZYnzMNfCUFp7lLP3mUsjg25Jl8jC4xpfMtqxUEPmWsj2MzqKEXNDZ/fthmRVrSC06
	 RBouuob/awSLPbiEJMSni+tcpQ9yWMeqBRnsxG0eu/rPgnAwAsefOm9SYgCy+0QUqaJOD
	 7mysZ1rgreF60EwHPW0dPy/xWLgS3jJGoQm21EDMbzecOAAO94NjJQDf5ZMd/IIQ0vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
	b=QTQUXuVEguht9GyJcA1HTMiAKo0bTDfD/3bkuOipYdzHlPr3e4GwFtDfjBCaAVthavxk
	 9w63lxTmJZKy2dC9AFS2T8PoZU15Anh0akd8NkBwj/+HKpBx/gra6lW31PxAxnvMMGV8Z
	 ACMSQA5CYET4ktZX9TJ3v8NvJAIz0F1S+z/N5Eeh/OsL/W5bjffDzZwFlVvBJeJQ5vTKr
	 /lt7apj/lAwvoQ0b0vOcZWGx89KvvRNpI79/qmIfsAy5oRCOwW4XcSUD0hRd9ofcX3V1T
	 /18tTiSP8tWill3psu9dElZOYtwyrAhShtteBlh1fXf3PZq+o2Kn9rmA3ymeAaO5MRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwwn2M86;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1F7606A333
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 23:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F1F7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwwn2M86
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-677d9c68d09so54293d50.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 15:11:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771463; cv=none;
        d=google.com; s=arc-20260327;
        b=qaZSxiQQUQGQnB8Bnvgncfm9PcaDgNJr8+wLQt2zcyQ11jZkWaeQ8FcMLXuZsQIsB/
         g/PKRoKzc6EqagvrfXQxg/KpufOJq9iU36/OZPHRORGJy1oPb+Zbt9+4agbzEc2utbpV
         XvrBybHYzUShrS0u2knJSpiTZKPhUc/R4/12xDDP/9Hv3o+S3/aUwdBhyLL8kgL3cmlr
         czJ1HHYIHytx5nhxcnxS+/AzeBZmb1RFplLaZey7LFF0XF4oaYqqQwoGXbIXxilTN90S
         ytBn/noBlvP1Qo0Q4vswUcuYtUgfCIDRuWqHAgyspXJQR528M4QEf/B9Ac+1nFN/5lMG
         qx2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        fh=l/8nimSarD4Nkz1JZ2/V8Oe37h37jp41mjTLSmOgRCs=;
        b=nlkG6JTESUbx3Ynt3ScuLJ6fbV6jFBjD/0mQ/NJCZyQk3gSOdNNDb3wEgx/iCf7qzp
         eUSlleMBjyCQDC/W376Bs20vKkXR82EX6snBlm8eVTRSEx9fxzKOKLX/WOWIobZTeaLs
         yYqU3cE3+b9OQ2f6NvABX/G9ANVdZVK3h8X7Ag5mNkQHCemJQTxNM8nh6sc/MrxF2oZw
         nj82TC+s7iPbpJEc12lUi9YSwaqB689Gd8YONPMYoVh+k78BEExw8gQ5TNEAJErz11ms
         wPJ9GIuNU42AkOPOlJW8W0dIGrmICPOwqL6bwOUycIMcu4yCziQxGmJ9eov6xS0qJZVY
         BQpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771463; x=1797376263; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=bwwn2M86vSDCvQh/3jE/+M7LWr9EEZlolExBtSE+1Xx43mqtdMHhPKcudBx1I3qWEI
         LwzjbGcnkf65MDvmdglil5/Qs5enUXZlq63NrpwxyKNJVlNvj+l5fMfqS8d8YQs7GuGy
         a9JHoV1WeQzn3hAkvSIkyC181S+IMSe+jY8N4iBSEXxR/RhL/vzP5sY3o4hyyLN8aHkC
         qYPeUiuA49Pp675zfKB+sJZVNHoCNtU7of5lydd6C4isQKOcgU0CnYNsP/OvCm9qdRb4
         2UmThBlmlDD16AKOhHMqtjz4XnpslisxS40V5P9d9z24hhm/Imf3W3cdPMusk2IB/7ub
         NJHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771463; x=1797376263;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=Rk8PSEdJwrydKrh5lq3uHRHvvyZIqVLUjsGrZJSUY7GfuegG1xm5Ydhsh1pXe8pak8
         v8jo/61qm2ZMm4aTcFcDq8IyiqXRfwhJVR1xRUgNEFFgE3kmxNKUMiqmEEwc41zTz2nU
         WxqDv/0V7YYWymfyl8stCBI4xmYba/1Wd6QF7YDXm+kBrwLfaaRZoziv9nsLSnHTXGuo
         kTnqbRc6XYLYMSMjuTc+3l0ZM9xTZt9AIPdVOzQbdbB9P+B83WrjzPSNK4Ly21rIPAqv
         UMQkYaIqPZzpYcvact4Ycpukqb112cxOf98BzZNXCXx/NQYjQKlhcc62ziQipv34A0Br
         gDng==
X-Forwarded-Encrypted: i=1; AL+hErHOt4x7gNojFcHCZco1nN7ORrb86Oy53XS5dSRgSN4lpCGVHGZNxd4C20TtqAyJOqKWuYBUDT7JCFX5q+xz@vger.kernel.org
X-Gm-Message-State: AB4q+uE3FQ/dUUrr8ysJmu4zg1WH6+97Vqg/WemCbOypTTaMhBxpqp/9
	3f59gcz29muA5ihOpAzKnXVdUtrcJ55MUrwA0ASb4WQ/Xrkn6aElcrSnm34T5Cm04+21uOpcvKF
	0XiRpzR0CVIZRISzv1o+j9mqeW2QUa7k=
X-Gm-Gg: AZFdTZcqqQIZcquK3w+0Vvfpcs7YnGaNJut9PPrBq3y94dJANaj7LIrBE3SOdzTQvSe
	ZgOlSt8s/SjPfsj4XNmlSeP8vYPEJ15hWv1Tyv1LVa9KM0W7mDPvyxzov45UZm85I+AFK1RMi0J
	jJEddo2biXzRgzjaS86h1ziXwoBqVR0CpNNHbZc6PS/8vj2chITLOHO7+jRutVY55fPEtuAu42N
	rzVh4fMRc0JF4lo8H30Pb8fm94v2EeNKWi/zjYoVkG5CuWpcOjmvlMmB7U28Fvs34T82KzNztde
	GcypFC2NqnCbliRlMN1evt7vN+C717Mvv09VUug90YsTICl8Db6r73zzaYpsWJtWoxJD4XwGKMa
	2bFaptOn/6wXf3R9K6eRL2ENYsYqxS5rxJ0Qg
X-Received: by 2002:a05:690e:1389:b0:67d:b1bf:c41a with SMTP id
 956f58d0204a3-6802da88a6fmr652754d50.3.1796771462871; Tue, 08 Dec 2026
 15:11:02 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:11:01 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191131.329097-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com> <20261203191131.329097-1-jeffxu@chromium.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:11:01 -0800
X-Gm-Features: Aa3M54rfVO0mWUrlSnRprW3KC0qCsK2Vg0fBzCWBJxV3znL3p5bdPwnKkgTBaho
Message-ID: <CAPAsAGy_yvpv2+qZw6ezV4f95b-JdrcbW51=hHRe17+UBTOq5g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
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

> On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
>> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
>> > close) and improves an app-loading OpenGL benchmark by 15-23%.
>> >
>>
>> The changelog describes this as a performance change, however for at least the
>> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
>> false positive.
>>
>> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
>> mapped with PROT_MTE.
>> Anything that can be mapped with userspace tags shouldn't have
>> in-kernel KASAN tags,
>> otherwise it would lead to false positive.
>
> Good catch, I agree with you. I'll update the commit message in v3 to
> describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
> alongside the DMA-BUF/GPU performance numbers.
>
> Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> for stable backporting?
>

Yes please, add CC stable and add Fixes tag.

>> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
>> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
>> > HW_TAGS checking on those pages. None of them store kernel structs
>> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>>
>> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
>> because userspace might use tags and has nothing to do with not storing kernel
>> structs there.
>
> Fair point. I'll reword the commit message in v3 so the PROT_MTE
> requirement is stated as the main reason, with the per-granule tagging
> overhead as the additional performance benefit.
>
> Thanks,
> Jeff

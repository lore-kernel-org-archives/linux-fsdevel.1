Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796151357;
	b=1K+hqrWvptJ8je821bEEz9VQEXTzMCzyZDI4VKJvdmkV6CXFT/0ploIhiXAjJ7YlaoPw
	 AqDjwtBpZmjm29gb+ezh0S5q+hU/JWKoy8enJ/NmznxFN68z99nxlTeRcNdo/Kj7kwtL+
	 cacV3cdW8PGy83c2it0r8l+N7RGWL1jqgmIo8KBOYuIUcl+9ik4wFl+bjHVfR0cJyjxpJ
	 GkwFcTaA8F0oEnltGAKPJLP3WYaNMGr0EMSRgCRJ4VUHLAzqcEL8QDNJAPmwek2OsRXev
	 j6aIVDtmI42jQTicICRiMwVM+ZSxHSTyN24XBTjrdpddiGs6iI7kjuwHsfNPQmy1PBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
	b=BCQf+EkZSTrxxO67rgCHoPw2G+ZD37jVZay39YdsZvQexKfCBuqmFf2qIRu29rwSajcY
	 dUgrECrZfX03ZhU1ae3M9ORsVutnzcX0entr3ib5GuliqRby+wr1U/PC4pY4jHBA5+wod
	 b13/3ZMq381rV5CD+Dj8ckyADiNLroXVcT0r/kGhW4AKLwRyVxfNPRwSyFUhcP0FXKpsU
	 D8xrKiLBpUhMB0Hny5Iv6zXnpIq3baZZ1gfmquCAr7woGO3KW/0uSrmPNPcU099gq7jy1
	 DuABSxvRkIUML7kFyMONcPQ/BZxxY6xe+jMANOKbk/BStS6S4sCkRHCw3KphL4sXd6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7hAqk3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21150606A325
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 18:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21150606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7hAqk3W
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6b199e4ba99so749955eaf.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 10:55:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151356; cv=none;
        d=google.com; s=arc-20260327;
        b=oXUuo8BR+WQvAat+8r9ZO2VkQcR8KJ9JlrhZYqCJpjbOoa+tRkOYspiu1GcpC+q9TL
         3eOr+E+gbNzImBhrSLqCbtnHXWBin5WT7wykkKmvzuKJeQRK7l2KeQpkXr9aqSSeCWYW
         UvOZYYDXjSR7aKUwSt16ewttXTYh6Tdc/zdND+I9TKv0afvG8lsuCCfyOaKLww94/eXg
         TwBd/dVtJu45fjmWwaiClGn09/ZYX8K+QDP1rIv4VFHCQXH0KLyZYiKMQMkm9BhVX/gK
         222WTDMzSSVb3/4bp5MMIBBxHH04KCqMHAzcqDWWOaZqIZWsZBjjlF53pyK2SF23xSR6
         v+fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        fh=qnj8g9Z8MsvSF/yA2RI5zVskP/xie1NeummO+KK4u/0=;
        b=fyachtT5ILQi9dFjMC6VgGga1W+WqsW9t3+ZXZR/ru2iKMBVTeX4WKyFeauwVAU4vn
         Va7JnphlPP+CU608QwEjhEPDHV02nQSRXHFzr625CiHD6YWh07Yqnm/MTj7GIgs8obNU
         2JFpP4+fl2DFU3BoBfCfkN+xz6i73UROW3krxgyI3/YrOsaH/cBx624tlYxP1PuyRaS8
         vTI1PyB3Cg9kGNpzEeRqzmI2gc1EmR5mlVmH+bDiu4KNbVXVk8fTT7YCSGJ5OvXlRLFM
         CvnHKpxv8woNrC3aXl9Sn9eKEB7Pwz0k3NlbQnnLJ6/QXUPbJCYYBR0NRqnph7+7dEl6
         0FvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151356; x=1796756156; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=T7hAqk3W7e8zQVM10weiOwgHnsmJWCv0rNtvMAhE3ql9Md5BjgAEXca0+xkcGZippr
         oRR1GeV7mSvWK7tm8Q0r14ROyYptK500PAw8qNRB0TUoC6x9oJKIkJfu92VRqobnJee+
         /9f8aodJw/IwA7cbOf2O+fpybX+5QuI1J1gRhcOADQxT2BNO/sREYqS4Y/J54IlrEjnM
         drt2YwcKxrkKUuT+CLAki+O8Faz9NSsUoXsJikUyWbd6Nt0dp6gEDuU4jeGngUvmknLc
         0S3xjJJufAPTCaT+82S0GImrr12jU6KE238PEVfyZyfKFndSQQ2U97Mw9CFYp+iwJSI5
         e15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151356; x=1796756156;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=b6rwDeYEcj9XR53Vpu1Ur8sFtMVMrSRdHdNB5uC1TQiKL/ojDZ2HYVsxw/BDcWvRNn
         794AWOJnY/8NHKdQ5cahaR8r0fQSnczxWaHx6heboi+GTp5R3wglgmN1YVr6HK802J9k
         3Dd0tVCpih6EBjS45JEgIn15SwYf+zfKuZKQkp+cWrYK8rCAgJzOacgSui91CprBbQCh
         x+fpGoiLEIViqdFDBuMN8c1dv2R4co4VoeuHYXnHEjpGcalrhV1F5P8Ak2XbeeO/UrHF
         lBJGELRrb9m2X0ecdJ4sxoC1BCMvYQGQXnotUqNNk+6wfKMJJjG7breomGK4vw/AnAmw
         s3lQ==
X-Forwarded-Encrypted: i=1; AL+hErGSCTsR9NOn1PmKpgo1FeuECJAEfQenqxWT8qp9U7JEIM3fhbEVWAP0taNJdE3A2eVuBJDiuJtwJ+lJp0VM@vger.kernel.org
X-Gm-Message-State: APuU4Z9BZvlnQnC7lc4oUUW6zDBFKtH5pR7Hw2Soag6Hy8f4MA3+iVWC
	IHBU7kyk+g/8o9RfyD2I/15n1I/tUaEslvJdPVE1s2VX0NjDYcI/Pm3dWxDA8r5a2ccpYFATYdB
	Cjde8sqA/y7HeXd660gsQcYjnKJiqJfk=
X-Gm-Gg: AZFdTZcHzyo0jlSt+92qe+9Uyegl0uZTlikPcE8Bj9FCrDHREFZ8xw0c2qzMz2Rq6S1
	UQE1G3uImncPcdHwVBdXyHTwpBoKYEwcbefyxADEqsE2jArk9Gty6VdLydcoF8Les+lcOFK9CP7
	2lUcA38Gpz7ySgMUa0ljhbt7/J2+wS0tPuaUaiC3oPYQZlni1Jn1tF/tq8muR3IzlZsJzNkIXuo
	ZSaxS+hcd3+YuTTjfuSOy19OhnWftENJE5OhfUqCwScOr9E/j2+D4jxFiyM4xlBkmdUFqQG3Atf
	vrjgRXc95tRZBwhMRdALJkd170smNr09WFhX5UF6gaD1DtbaCpxJju9VTlBqqU9RBTdSHI5zSsn
	Ochp7Xe3JoFl7/xRell+opsiEL4OGDEWTjsQ=
X-Received: by 2002:a05:6870:390c:b0:4ad:2118:4adb with SMTP id
 586e51a60fabf-4bc82489bbdmr54971669fac.4.1796151355939; Tue, 01 Dec 2026
 10:55:55 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:55:54 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261124195455.164425-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:55:53 -0600
X-Gm-Features: Aa3M54q9-3Xh4QgXuX7ZJImq0amEEH8cY-yf3T-XQ_XORccaZ2OgjpCL5nxaaO4
Message-ID: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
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

> On Tue, Nov 24, 2026 at 09:10:53AM +0100, David Hildenbrand (Arm) wrote:
>> On 11/23/26 04:31, Jeff Xu wrote:
>> > -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
>> > -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>>
>> Can we please add a big fat comment above GFP_HIGHUSER, explaining why we use
>> __GFP_SKIP_KASAN and which security impact this has?
>
> Sure, I'll add a comment above GFP_HIGHUSER in v3:
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. These pages are meant for userspace data (e.g. anonymous and page
>  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>  * and tagging every granule on allocation and free is expensive.

I think the comment should say that pages which user space
can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
is what guarantees it for these allocations.

>  *
>  * Security impact: under CONFIG_KASAN_HW_TAGS, these pages carry the
>  * match-all tag (0xff), so kernel accesses via page_address() or
>  * kmap_local_page() lose HW_TAGS out-of-bounds and use-after-free
>  * detection. Callers that store kernel data structures in these pages
>  * should not use GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff

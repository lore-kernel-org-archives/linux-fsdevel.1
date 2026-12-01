Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145429;
	b=LTh8gBbqWkf19ikc+LqmNXFlx3ot29gAUBel4IHvMxBNGamUYmmozbjbMTHmSp2elqbA
	 XiktFlrsnXirJP5k5H3HqGvHYKNpHCwrTm9JGSI3y/jeWctZADlPc25JYuvCIxhPlMrdf
	 VGERpeRUbFzb2M0+lOXxH6aU7TxyxrJ+R7cp1LDYE6dHsQ2cFzroSN3WhWT/QobMG8yuC
	 vvEw6IIObRA2aQgwBK997Uwbn1Pob8ZTS/OZrSnseyn735TTRTpiDlLili+mE3gX47GwS
	 K0GKAcPDxTtt2QodNhf6iQg0TFXpd0guhareVfxZzhIgtxo51+eWDfOSQ9xM3Jg5q5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
	b=Gf2DCo9auA+t+oyRc6i+ziYrdB1krG9x4GqxtO2JmoBH4WZtxXMhCJ+g2B6HLAc5YzUE
	 vyktUlv1einSoWYgcUUn6jTRCGAJ0EL2mznvo+h4CNM5Wj7PPp76PngpAvsWY1jxQKaFw
	 xkBRP2e/bisx4XmT+kfqhOnJed6XU0Rxw5K/Ycg4Wl661+HSjud4Nx/0Ili9EPNlzfWtA
	 UbXmZwqG4YiwisO4OCXGMfzwhM+ySRE3oZIYoXIjagV3vg/DqtAYOi96y4VnYFu61Tuhc
	 XIqX0o6Z+AsNw2Y906CZrGILC8EgYlNxadhr4HjpF3zMlFJPZc/8bGOoF/coHUX37Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OPIjXFwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF910606A322
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 17:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF910606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OPIjXFwS
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55df91cf1e0so586901cf.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 09:17:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145428; cv=none;
        d=google.com; s=arc-20260327;
        b=eql7lC1xV70d0Wel4JymFVvJj8Vey66XvTREL/vsKcP9MlZL9MsEtgmfwI7W+ZTgKa
         OOA1+TDLqfZYO9oYmILX2dsKnUp5jjs0I5Z4deQ+ZNXpDIw7mzp6ADwxPgLPt9VNUis3
         ji0w8THf3HBUDgQqdfdFM8sFd5I3GyHgMLGViIgNUh2rJHKSRibZ05ORaEYvQkrSjlTO
         KAC4CVtHaLF0oCk+sdcLyB0XYgEviyj047J/5phQosbni3LXr76vtzprQYX6egkKgFzk
         +sYFg3LrmLfXwhDTTXxVmXweoRTe+w+UmGvpGUtrsSC0w63S1z0CDVfv9FURFKW3r1B5
         QPcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        fh=Ka1nU86P6hcbifrD8t+oQ0leAblRlofzk4vtxRRt73Q=;
        b=QzSivval7z8NUQ7M1eHMFI2OGZv4a81rZMQdHFxi0B9EF9EGoZFPf0YnJK4NaVDb0n
         LBk2HjzgEfkDVcw+Liofgq0JRY8LWiClSvniNbMpo53pvEwbcmGwRGSSZ4tQXW7u7LAE
         G+ciyBUhfCdVl4CM60L7JPCWRbNO4QjSRwhx46avjwo7V+bPJ+DxWcIsWS5XKXOjUn+i
         KEy6wWwyg4LYUHQupRlKdRYWSK7gQmWrIT5n/AwURJMYTemC02Ww1MUu/ZXBOMTmWq1r
         3ZxNYzP5qdn9riMAMAOMHgnQYacekjAEQkFFHJxDSphfOlTWm8DoZkfKr3hNQE7YsYGP
         0G/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145428; x=1796750228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        b=OPIjXFwSJCRVF6J5oypftuBhZR7TDEcUg2ehG53B9zvz/aRg4MTJSpYjZZ9OJID6MW
         pDmauqQmhy9Eo4J50YVlTHb2y2LCzQr9cf9kh2bEf7HF/D5YAaml4TTQixzBSRxfGNPF
         RqlXEBuE+D3tCI7iCdmmrpUZqFgSVcn6VQK9JzlJk1NqaEpxKGYarJ19yUW7/Ahf+bbF
         RRt+/aZiBpXioj1G7S58fl0EofAd1vHhEj4Xau/jSM77fHfxl4EIQEnkE6mhnJVkANEW
         o5ABWnnfMOo6iozqjyGCjzyWqhe0yfjKd5OIeVf27LrYlf7t/vxawtDSWJlUCTLPYDFX
         IDXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145428; x=1796750228;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        b=0O+mDCgpWyK/QCjEUZktI9/XsKIBx2Vk8TsYCL6txePMxqDcFU04oRbqgpUnOo7lDt
         63NMpNZYGT5ItqUf/b63MnM7cx1PoVSYScMK+qS/9YjasG3Y2fAXQn36LabGLC62uLHf
         YLr7x147Qb0Q69PUzqgSd9xybsxvmuT+0BEczZQa3L+gKw/I7/2A3CLARQOPA6SdIO41
         ZJuT9M9GeShHS8jd6LvTcN/aZazS/UZGgRN5ER1qsrTSuUuTY2uzzgiN1kr7xqv++ggf
         TBhDrFezkiY6xocy5Axv8ulswMIgLR+W8wZpCYV2rnUkcIM63DySgcvrndx1ZHUF8mXf
         r21w==
X-Forwarded-Encrypted: i=1; AL+hErHWM1z952/rUQhjIKSugsvIfC7+2OJyKg9A7/NiJZHpwrk6erav4me0TXjICCxPxQg8YFaBP+eZC1tpqw6F@vger.kernel.org
X-Gm-Message-State: APuU4Z8sp+db2lCebtqMWLFA1tYsemPEU1c1cMPe+ttcAnrq6jkm9mJo
	Cy/ghE39rE3m4xMy3mZAiAWLWMVv5jgvSL8hQWyIwUZjIE5bs0bbEzDLeaR5jmHWBHqh19gnre4
	EZXxrMqMkuKqBPRaVpKl+IscnUlQ+/Ob08I5jz/rI
X-Gm-Gg: AZFdTZdW0RWOffw7AkpYRLh8wKPL/07z9YM+fOeTufCpHzS2LSu9a6IYyWzICHxm0Ck
	R4Nt3IDTt6DWeGKd31W5SoP/Zxi/CeC0fp6darej5tkpu64XsSWx03CUaonRVlMMqkGRHqBfqD9
	DDgpZ6etyX2dd3y5xamiA2EP5r98BHO0+R0h2xhTHK3Dv7omQ7+OwIiZ/H5ixEYPcbPjQ721tRX
	IMld5oxYCEsHaErhf8GjfXS+If4wtqqjF4nfS4BtvvclfICXC7D5HS7VBVpyYWWyjhdlOJODB+t
	1wVgrAIm8l2nFLEUk1R+aX1a/lecXYfzr1o4ub4JLTy3eFZqSLufl6Zfh/EvLt+p6P08MpO99NY
	Olxe+RJKvFQpdgXrL5lChehBVrsGSLFKsuAUb3AgVZ4qtJVObOmp2i5AbYVit1L9CsljFdrCSCj
	3H/4y1/bmW1f9eC46nmrCRXNnX9RI=
X-Received: by 2002:a05:622a:5a12:b0:536:6ea4:e6a0 with SMTP id
 d75a77b69052e-55d89047302mr91707591cf.11.1796145426922; Tue, 01 Dec 2026
 09:17:06 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org> <aw7zsnRt4sNq3Hqn@gremlin>
In-Reply-To: <aw7zsnRt4sNq3Hqn@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 09:16:55 -0800
X-Gm-Features: Aa3M54q8stYaf1zURRXPIc7b_mjEd3--d91YFfVCQpQZXibta2aCovH9nUGwFmg
Message-ID: <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>, 
	Andrea Arcangeli <aarcange@redhat.com>, Mike Kravetz <mike.kravetz@oracle.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Mike Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, 
	Dave McCracken <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, 
	Adam Litke <agl@us.ibm.com>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, 
	James Houghton <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, 
	Wanpeng Li <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, 
	Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, 
	Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>, Joern Engel <joern@logfs.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Michal Hocko <mhocko@suse.cz>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>, 
	KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>, 
	"Kirill A. Shutemov" <kirill@shutemov.name>, Sasha Levin <sasha.levin@oracle.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>, linux-mm@kvack.org, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:51=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Wed, Nov 25, 2026 at 11:33:17PM +0100, David Hildenbrand (Arm) wrote:
> > huge_pmd_share() currently only shares the page tables of another VMA i=
f
> > it can read-lock the mmap lock of the corresponding mm. That refuses
> > sharing whenever that mm is write-locked or if the mmap lock is
> > contended.
>
> Is this much of a problem really? I'm not sure this change is really wort=
h
> it?
>
> >
> > mprotect() holds the VMA write lock while changing the flags and the
> > page table entries, so let's read-lock only that VMA instead. As we hol=
d
> > i_mmap_rwsem, that VMA remains part of its mm and cannot go away.
>
> Ugh lord :)
>
> >
> > Add vma_trylock_read(), a variant of vma_start_read(), that does not
> > require being called with the RCU read lock held, and will also not dro=
p
> > it itself.
>
> (As discussed off-list)
>
> Hmm you're not adding a variant on vma_start_read(), you're creating a
> completely distinct API for obtaining a VMA read lock, without a fallback=
.
>
> And one that relies upon the caller getting things right re: dependent
> locks.
>
> And given what we've seen in BPF recently, it turns out people already fi=
nd
> ways to open-code things to be broken so I fear what they might do with
> this.
>
> Also note that all VMA read locks are trylocks (yes I know a lot of the A=
PI
> stuff here is a mess :)

Right, it does not block on contention, it is designed to be used in a
fastpath with a fallback that would block.

>
> Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock without =
an
> mmap lock already held. For now I'd like to maintain it as that.

Completely agree.
This patch does not introduce a new trylock functionality. It just
exposes an internal function, namely vma_start_read() to the outside
world.

Sorry but NACK.

>
> So overall can we drop this patch? It doesn't seem critical and hugetlb
> screwing itself over by being built as a series of hacks-on-hacks seems
> like a hugetlb problem :)
>
> This seems like a perf optimisation rather than a bug fix so I think it's
> safe too.
>
> (Also not really all that worried about making PMD page table sharing les=
s
> likely, that is a cursed broken thing in itself :P)
>
> --
> Cheers, Lorenzo

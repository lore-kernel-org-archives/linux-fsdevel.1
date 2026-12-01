Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796166200;
	b=xmUniJECRX+pk73kNnmUDczFX3wNzV8dtSygRMrZoUofV7ZRCEoy+/wVe/2U0+H5PJfc
	 5l+CJiV0QyKfBwXxB5Kz9XHIjbBGsvAEWY/TYuthUtROytmVuZPXmkzPdEsMK6JJOTIXk
	 G5lB3X8mVjkoJBFr17r2lv/RCK5zPqwBJJT/4MD484slWWlFMgeJ7cnW4axJD3SV/94rR
	 mFfpxVuqCCWR5pUnIJY8Gx2+mggy6fRJ6xZVard9qHmT2Xr4YhmKEnmHWOfVT65np/tL8
	 K/5yFYaEFxm/SNAOxKcrxCU8+SOTwh8hNyeyCHeLxUqncdxEsZQBV1aIdvbwFqJCWUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
	b=eWbBHId/gDTJVIz89lro/TWjIzYjSgQyx6fIFnibKAXJ07ZD0yWySMmcN3dz/3AS4VkG
	 zSsxnyfiuzEJTHKWw7As0hB/tb6b3WJ6AMsN2fqhPte1AiLfqGd8gIRLjz91kcxw57tt5
	 aRkblmPjdM+ljbbMK5iD9uY+TzMkBeNJ2xhxq7v+mOMgon4f+KddYVE8+mlF/zRGuaPHm
	 L0JBvhtQ0CWWw3f6w2GuGDYgrzF2tLVrSNi2r+izmVGnw+wBEHNQnVLZEMKRoWTlfNGbF
	 csBXvntYJxoc2yX5ZLC6bry4wTVuJO7mYc6UVrKW64lAdS6DXBcmGlcuUJnDx5lEAIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eCea1yDd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92888606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 23:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92888606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eCea1yDd
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55c7445cf85so2401cf.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 15:03:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796166198; cv=none;
        d=google.com; s=arc-20260327;
        b=rmfnR4wKTh+xKMxX9RugyrwO6BWJsFo+CcUghky81hiivhr4YAs3o+HqtwHlK8nNWb
         jDe0gWTubzFWQLfHHOQ1Ck7/b6FkFtEXwMjzDigect6iUEXftHUb66cGEr6u29FikXRl
         +i4eB/rw3uvBDkVt1AE/PI6P70Fqzp+Cv0egOWI8XC/loTl3mmO1+XrzV5EYnyjapkAd
         uFPOBRP7B1Tpwhze+7eRz9AEJcGVOZzYnCNLXB9a1PF4n+i7MXSFYfqREbNqkSAUyb9B
         Udqo6a6H7LtvCS3/oDJq+TFbZd9EQNcuv+xnKhCNOyvgZbotvMpPGLRzDYYAn5dWYVZd
         D+Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        fh=XquPRPvvlKd+D1rJUqztG8YV79mp60EkiMHXIgGNHTw=;
        b=dQxpF5ExHm+BW0uQPWDb17CqE43RRGCxa+8aEyv/8fxfwxWnDyf3Ai3FcRSEcSirzL
         o6MrdzdYozZq9x4ipMVzIUl7QV0R/wuPU2ngBnXuB5W0cHGihjqfAGj5UPoaxvTmiJ+1
         YGTO0SgPHGW/O67qQZnAhmplUFRLkdTLpCfqTM86XgvS26aaBr0dHaflyFWsB5YcLXz4
         pCPnYZDyumBxYLr3u75erGn21NejSgHKvpTd1b+hexPZs49a5AGlCEjqd3c6Jp4XhP6k
         XuV/8lTHjYFgqvkpaTTHpKdQzDQPxH76DL3dlwuOztWySH5ZT/cMHKsOF4nXAjgazKVh
         oDnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796166198; x=1796770998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        b=eCea1yDdMTrgOT/oPjXOa+RjenPnW4Y/uoHISgCY5xE1913vO3QOjY0iBBAgZoVL8S
         x8qJ76T9aC2Sb7LZHhP9TvLvKvYqFc7iRTfa2YTPLSN2K8p6qx98IWOQfRs79X8ZMU12
         TdteVTL1HzIrmj1TxB3NCUgh0Gz4d0Ml94adixFV2HDGcoi5k/ZLe+g5H9nPbueO6OGF
         65gbJBSXVOz6IK98IwFMGDk0NXoICMr/Rm3i/6LM4PB5tbemiYT4ZymOjMioPX4VEOTJ
         3BM5dBz6yPgRdjuxVDt6L3lkp0WRq+SwGk3/eEdKoi4mZqbBGRuvjxVUnWm5xcxPKzms
         cIZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796166198; x=1796770998;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        b=e2cTDdi7WJJiSr32suBIrqc2sv+jCUqBgEkBGTdsjVqdlmH5WXyCG3Z0rbl6ImKT6B
         h6kzs1JOpZTTQl5hx3P4giSMMalivICLIn8BHeIn7y8w8AYVu+GdniyiJm7zSA9ajet+
         tLbQWDM212Ai8eXVG+lwD61y/l1iB6CwmYjGl4NFaXK3S/S4dYvd7kZP28f1Pk/hhJyR
         tCUcjfEwatI5EyWLBrd1k9Pg0u4JlP8QBqXvGcdhCm4UQrzYnqceiLe/nw7l0cUHrpKr
         KUuSQRbRV4eO+1CPiQQ/xTlUuIwJdZOi+AmXo6/aTmmQUZzL9PXLwLrYXN8IcStQDfgv
         nO1Q==
X-Forwarded-Encrypted: i=1; AL+hErHuHW2+BIvepJXIQWNRpYoqIQ0P1WA6sHirQWgOmoSV2IBGFwrwpJojWK2qaeLne6EfS4XkuFPcd/bWxfDe@vger.kernel.org
X-Gm-Message-State: APuU4Z+KPTvb3DJHrdbzJr4zia5833ZM7mRAFuPDJc812ms+rrtvHNMh
	QYziMwGfyubs+oJ9xXQvqKfs849eQ3R+4p8wbVYUL4bCVTkp/s2vjDdBs0B1iH3qbXa8H9nSkg4
	kL8dk65fWVhZVNjT1nJbhfVw5oGw0RErvNw4qfOcT
X-Gm-Gg: AZFdTZfOQorwvntmyCqnXLwNZmJgAaMtpj1CtnaXiI09aJEkImQnVRG8BRCPaL13b+x
	6sEpocbj/Pdk/VBWmX0dhkI2QZ7DUmhvY+kSGDQcgjxikPyRyhr83tHl1HJAsX5xoXQ+s8OQAzv
	b60d6zpMW0vNtMA/P2Y64Urdzjgx3wBNkPcmZF4fzuN3MwHRPSxLKwZ1k36ryeP2k2JV8h77Rc+
	jMA+bOHt0FG+Kb4dAa5NuSbKCiBuZagjKR4QIGjdhnaAdB7wP6XAgV3BZGPdOQWoVwnmM5k0jTU
	hElVoT5VnKOItkp3rxKHlJP4bK67TnTvbQWxUJuj2SGwzuMZZwXb2ECQmvuIdGoGxNVC16gUI1+
	ruSh1d1F2C1vfS81zxCmR6xjsC7nV+6Gj8UVr1+fnhf/M1sEUJpSTwWzPyFeMhcuuQ8kYfVkg
X-Received: by 2002:a05:622a:4089:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e1af10c29mr107601cf.12.1796166197939; Tue, 01 Dec 2026
 15:03:17 -0800 (PST)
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
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
 <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org> <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
 <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
In-Reply-To: <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 15:03:06 -0800
X-Gm-Features: Aa3M54paDkMx8rEq-F90lYfvb4BZkhsdjhTf1H67zqb3CF6D5ftnkNNbYgPh8JQ
Message-ID: <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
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

On Tue, Dec 1, 2026 at 1:03=E2=80=AFPM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 12/1/26 22:01, Suren Baghdasaryan wrote:
> > On Tue, Dec 1, 2026 at 12:24=E2=80=AFPM David Hildenbrand (Arm)
> > <david@kernel.org> wrote:
> >>
> >> Hi,
> >>
> >> thanks for the review!
> >>
> >>>
> >>> Right, it does not block on contention, it is designed to be used in =
a
> >>> fastpath with a fallback that would block.
> >>
> >> Right ... which is similar to what the hugetlb scenario wants. trylock=
, if it
> >> fails give up.
> >>
> >> Just like giving up when trylocking the mmap lock fails.
> >>
> >>>
> >>>
> >>> Completely agree.
> >>> This patch does not introduce a new trylock functionality. It just
> >>> exposes an internal function, namely vma_start_read() to the outside
> >>> world.
> >>
> >> I disagree. It exposes a reasonable function for a reasonable use case=
: try
> >> grabbing the VMA lock while it is guaranteed to not go away (munmap et=
c
> >> impossible). Just like trylocking the mmap lock.
> >
> > Ok, you have a point. However, the way it's implemented here isn't
> > what I would call robust.
> >
> >>
> >> BUT I agree that making this available to other users that might just =
abuse it
> >> is not good, and the use case is likely not important enough to optimi=
ze for
> >> this at this point.
> >>
> >> I'm sure we'll hear about this again if it affects real workloads and =
I'll let
> >> all of you figure out a better solution then :P
> >
> > Perhaps knowing how the VMA is guaranteed to remain alive in a
> > specific case would reveal a better API.
>
> It's hard here: we hold the i_mmap lock, which guarantees for hugetlb PMD
> sharing that the VMA can't go away.
>
> That's very very special :(

Indeed, that's quite an unusual way of stabilizing a VMA...

Sounds like this is an outlier and not really a performance-critical
case (I might be wrong, so feel free to correct me). If we get more
compelling cases, a dedicated API sounds reasonable. Ideally it would
include assertions for the proper locks that stabilize the VMA.

>
> --
> Cheers,
>
> David

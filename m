Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796158884;
	b=JeyUAV6eSeX5Pd9G++UzWHhHsWPlQ3fKmI85+3ptKH19tOT124/RPLMAuIOvocmRUs4o
	 Vk2Vo2H8IXTSxRysG/YfVhX4FXhcdMoIqQMvh0vdBPhXEUPl58KE/PiIAON/Lh4P8ok4F
	 961H0nWKfdP3Up5UFl+/lZYzb5Johsu3L8rTf+69I/LjBDiUUIgOcznI8S5yxU9jhzH2s
	 TRLrmy37vzkOmSzaGklLYnMdvmZRuqJPM2UFT5HmTVpPre1KGTg3bYbPiK4P0moPhTK2y
	 iOB9Rx1bTOoMjsjilkp3ZC7NThGCrOsfEE1EfXhAMR0lEuNYOcXJZdH19gYkrZDXzIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
	b=NaFVktFnJ0+v8ii20jDinlahtcvqchX/y8pmgLQCtB43iiGgBwsQ35iNcNB5JgfxinU8
	 KcSqU/gZ/X05nFa1t8xAYM2VGKAG69WGvIqPqgMuog7wRK5U20NTMG6CW386TzaowVg4e
	 9lkX16Zg2LIy+vk8YfS84s6mhLV13v0WQLCcTtcrZclhSKSUgymQET5CuXnKXGVCqs817
	 2XmkXNbLJFTsjrFxZqSU5D3qxLj6at0nuhmpcUSccM8ikJch7c5wmCO9Sw8FRSIf78eQC
	 7EpwlAX4eXZEuBZeMYVMZkVeHbFVxmVjhO3UzvQIBeXH2m6QZI5YwHMOymxGMCWpXew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a59REJNv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EE6606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 21:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55EE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a59REJNv
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55be673e029so10561cf.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 13:01:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796158883; cv=none;
        d=google.com; s=arc-20260327;
        b=GfmtaTMV4hdqgMEeRKhS016wO2oJL6RwwgKeIBl0BdKnJ86oCcJXvYBezflJoCxWjJ
         f12Qmox80gC8U4b622BeUs1XgNd1KblJlrYGdhq1aOWzXLUy5VZXreWSavBjzgQZIDiG
         exfBdb/Umk/mXKEea6js20iJ1crGio/2ou8hEpICQUYIBGAOpJWELhSMaDoBi4CNv7UG
         LyPP9mfSxtka5zLoNQyCUr6IB7gmsZjEwDzw6h+h169Xj7xuAflf7hEpU/ZgNogMLV/o
         2Dx6OlmXo8dT0qhyf0VdB/yMP2KDFN0PwKv4x4X7e68pTrcp9d1/SKu5PoiRvp6RyiGd
         IU0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        fh=yFGRGgdcoHQ9KuQeCBkpxrYav0MCRmMuTIpTsYjNFKU=;
        b=ZtID0f4nC51W0YavyeSH9HbxoqI13KqJAJhzRH89+huquBE6ur3KNJMvr+33fCKHML
         jcYrj4g3Tl40PchS7ByrLiKCWdrZJuG8IlWBPflrQsoT3oAx3O2ZH04nVMfTsAHm8KHx
         jBOCGXIxHMo2KeN4FmVa+1OLHzVB0+Bbr4Ao26wpadCrnaDD/iD0hYJLS0QFGdHtM1SU
         VLbOIcJQfr3ZdC/l2GS6IotCNQPXCX4SPHBwjQjywuYLSBqfxo9/WgYJm86wZnlSKTKb
         oRyXRjQr9nBJyDflg1E7F6zGc0ib3iwHmAurfq7se9QPPrkXhJ+Wp+rkFundOL/wubLZ
         gSVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796158883; x=1796763683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        b=a59REJNv2RxTDV2aaUwL9v3oCdaWpXwot0pbQYNsXLtyHKDycfkVn7g/baZIJE4+rF
         KW+N2hRvUKCitMiQQ7uv7dUBKGRzs4HImoAwPSMzBCIlz/6RzLLrIoEGzCRSD87ioxF6
         MnwYIR+vDLaEoaJ6lUsttZBekqSO6dHWAzknXTbSRJoQ7n68Vzzi54aapptVk2NKcxr+
         BNf/0s/VbE8grGfygopWqu9x+nuu/xlvWzoszFxVD3pVe1Uf+z3szN3d5YYKae0JKOH9
         BuwKUdWLckAXPMErbJJCksbC9MoELB7TmCXntEkx0cwzusj/kCTK8GGWMk9BDqT3TC7N
         /b1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158883; x=1796763683;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        b=AMpATzyWhXagcTNeXJnqOdspOFpSAvWhhFk5p3kvk5WM6g9cQrdz0CpeujQAfOQrsj
         3Vn0BstpNDGvt4yIXAvpkAkbbtcEYCU1XcEVcZnAHSly0SJfW2QUMYt6KsqSolmD4SEn
         N6DCoI3j2XvQ9D4hMT0SxkuCWO1vrgkx0CKH07ng+03C2f6u9IE3WcTr2WPur5W/ajtT
         a+8zAXiHFvgAGH2Kv5M0468XKZgilFbH1cqmO6fX9gWyA4o6rUCXr27zD6Q+91G9tGVk
         O+qiXXu2bPfH/ZEwnUwcxtbl8HIjvIJBOXVOLvtMXqxygbKk2mUYYvvlWG5PYRHmB8Ha
         XUfA==
X-Forwarded-Encrypted: i=1; AL+hErFbFTk2MghZmR0xYl6FKMJ4iiysx7sJyXMz/yFlXAObj5WA82DARbSx9ZkT2KwzGl9v5hce/yp54gUNboU0@vger.kernel.org
X-Gm-Message-State: APuU4Z8X/tG98mF5Di/LzpIOoguv81AbNaPOOByEBI0oH5Z1EA20SRhv
	gcy1yLiKWN11C3cCbss7AwOaoKVK1TYA56TRvOEIV5spgdS3Q84md+1Q5Ng0qGbljdG6tAvEA2w
	gAiC02vDeZyC+SyFjX4FSip1qjxpnDxXVrEwpQGTH
X-Gm-Gg: AZFdTZfGZUpbmxGA2xVElN0wcPISvHWxn732jx9JdWh8oACmZS+PDVjsivTX7/ccdAX
	LEFrxJkLwrT/oy8weKg3FOga+i/yPXpcvbAjjVwAqG8gbXic/UmUWppT0JFS72xhDwxXAdzWSXF
	Sn5x7jiVFv4nS3VE5vDKv6+voDBVfyLLbbrpIYxVLIb0q1FrIbwsPzMlKu6mVPAkcg9uKUfQOvp
	EH3rqRdQyqdrYaPR+xQvzlXwXpUOqINJruuOMJnsVto8PcvcFx3CrGuc3FxEPxVRA1EFgmsbLjh
	vqOmpX6BlcxB7hUT76Pe00/NRjCuMfXmckC787TPPy2Br8QMX/iMcREyJ8Gg3h3Bk2yrjR7eck5
	agftNwNmMOm1Qc8CR9OoOSOJE2rCxKKfhMzzOgrzAIW4dj3LUkaSRtTa4TgBi7PW3b4TM1O9QMc
	W0X383DXfepoGocD/qdlc5aBQBl38=
X-Received: by 2002:a05:622a:5817:b0:536:78de:775f with SMTP id
 d75a77b69052e-55d8909c85amr187818431cf.15.1796158882574; Tue, 01 Dec 2026
 13:01:22 -0800 (PST)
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
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com> <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
In-Reply-To: <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 13:01:10 -0800
X-Gm-Features: Aa3M54on20LBUA81GLfFAyF9UQtZ3WhWp1ra5T7_a-TScDQkSeyAoWxXBMvMEWg
Message-ID: <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 12:24=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> Hi,
>
> thanks for the review!
>
> >
> > Right, it does not block on contention, it is designed to be used in a
> > fastpath with a fallback that would block.
>
> Right ... which is similar to what the hugetlb scenario wants. trylock, i=
f it
> fails give up.
>
> Just like giving up when trylocking the mmap lock fails.
>
> >
> >>
> >> Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock witho=
ut an
> >> mmap lock already held. For now I'd like to maintain it as that.
> >
> > Completely agree.
> > This patch does not introduce a new trylock functionality. It just
> > exposes an internal function, namely vma_start_read() to the outside
> > world.
>
> I disagree. It exposes a reasonable function for a reasonable use case: t=
ry
> grabbing the VMA lock while it is guaranteed to not go away (munmap etc
> impossible). Just like trylocking the mmap lock.

Ok, you have a point. However, the way it's implemented here isn't
what I would call robust.

>
> BUT I agree that making this available to other users that might just abu=
se it
> is not good, and the use case is likely not important enough to optimize =
for
> this at this point.
>
> I'm sure we'll hear about this again if it affects real workloads and I'l=
l let
> all of you figure out a better solution then :P

Perhaps knowing how the VMA is guaranteed to remain alive in a
specific case would reveal a better API.

>
> Thanks!
>
> --
> Cheers,
>
> David

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241178;
	b=vZ+UA8CFHU45b59iP1z5Kx3Bc/J/nvbgbLHqQPMi6F9KbyMUZqFKToPIgaj7WFvGbFSj
	 rGMf5FwJwnw80aF9mupCaPkg5hx2NKh2tZIYCPN33hjzrGSxCtBuK7xe3gGG423iFgT/9
	 1VyktP7NKNvWyJ05NPjiBhFK4LqNvCOIkiVbVlPo/OxVe2b/KwTs1zqjSRQD6XDk4OBdN
	 nFmiGSbrUbzeHCY2U7ypn6XWxune4swqAQ4742y4c/kanPYIK3ZYOKDOw4VWVBiA/v0n8
	 PuRbTeInnbHDI8v2AnMMCceZF9F/K17SqOMdd72Yy5rq67tzRiBFvKOuh9mn/PpgURQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
	b=idzQRS7aPEcEEQ14dCyiG/W+Whnagas68HsDWLoFp6PAETAtdPmd29HLKfYJCLJeBjts
	 Dypj0tnJ2YJEdPsZo1vCze1mleUpSQu4kemw+Jj3hNL0NxQkKTb0h7wQbmJIP3eAbreSh
	 E/lsVzVOjnpzicN0pW0KlQqCwTbsSRk8yTP1K4L7a20JvNTBxhULOWlVyROu/0CFKnGMo
	 6haGIlA8Jvut+cd4+7h9Xl+8EIcHQwZQPq3fdsKDJg07CVu8JOWoDFbKPjR+UHMxvfG1l
	 Lqzrv4YLIpUevpI22q4Wwi3jQlG4QvPsgCH2r/LCjY205UTWNUINv5wNHVjdEKNOqog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+B4brKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B67606A322
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 19:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B67606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+B4brKd
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-54492d8a988so44771cf.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 11:52:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796241176; cv=none;
        d=google.com; s=arc-20260327;
        b=Bx+F3kcHKPwv6CJOtIWua39OLa7D7ujSlTXI47CZmt3NpfWBNdmw58mUpcPChCc433
         DiCHS+ET1pbDQ6ai3mjNiUsfxA/f6OJjJfQo4h3Ror0WGAXGFtDLSvAt19E+MsVcloiy
         vp8r4C1k2jlcDTpFDO9fAf2FCT8ki5/mw7S733OUjvI9oMk19XLAcufJ7OZ3QcJBtqtz
         a4aToPMAufhGDabT/aCGgwXh55PygRCK44zGvNms379Y2mnRegSHwYfmU83uMo5kGJkY
         EvjJoYB+p7NtUNSD2dIkwPUVWUsubjEBCTye7cnTjsCcSN/66vyhNh3doSAXhW94Qox7
         Answ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        fh=0WmPhsVAOLIBT8prUylFDx08wC+SJ7vNN3ve/qPCw3Q=;
        b=nYlUgPJOmveaCiP143tPF0WPIHLUBwNnDMg9D2FzDOblQSrqRivEXAy2zDEj6yU7tk
         kdBjoWULxQi048xoNDkCs1trdlkZFTFhsOFDLQO0J68zNqYNqNOxwmSy1OTlM8P23te/
         ySltwmHBQPeYL8h70CykaKESJoPPZLL27q4zwZuy0AcyncuamB2HdlsRzZ/D3NKajhBB
         DN5BndvGy/IYA3TcWNDaEMB21ETswvGS09IY0gvrY+cmljig0sLiKa+sZVrIAIZYQ1zS
         S8E6ELKEoonyLIhpXKck1HYU+KbMKSLCsqbe6QGMrru0Qjv3g6P3S+0Zyw/We9jgBABf
         zxFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796241176; x=1796845976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        b=D+B4brKdT1wXfKcmLuHqkh0zrC4BZ9ecPZs0wamLVLWxm4NG488rVKtLTTPXENEQ8u
         P6fS9LqL6BKOn+M/ky5fTHttZkqSwjrccb5ocCH05sA8Tc1/vHicNh6lxVK2ydJQR5cS
         o1V9OC+G/syfJcEQv66SXV7P7YAsLlXAraVBDertppDwfXN9lWrakTSaJfkMeZ/LeJWK
         zoA/4hetL6Un0Z+9Nk7R7ruc2rYO/F+D8RXOSxgWVDdw9cogktXJ0ynzZPwb79Ga0D3u
         m2YwFdNT+zmWu7MPDb0GcbfSI0Rd1kxhTOG6g+VAYJIFHgH4c7A+ucOWWHTwXNAaweZQ
         QXFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241176; x=1796845976;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        b=hLfwZG6jLFzIcjrii11wwjIFx+FzW0ZZZ+53JXJJt2bS0yERJNVo9b9AvJOvdG8ToW
         nxsSk9/hB3qyrPWhPZtqd23aXGQWkUlaJlCHPinsZK2oROyYJspxnvRHQt1IdGa6CdsE
         ZPtsFXoYFXklahwO1Pe0vfuYjhGgeMtUP+J3t/GHF+1MX6fmInOIjNkDzULhWuUkI5iL
         z197i5OgQz1Ug0mI62hMiAhSUh36hO7xAORB5gODBfR7J8sRvIa7PXyCUwhYtsvz10FO
         zF/wgEJ5CSWrqQ8wNqQCCmnJn8ecaH5V8lYERbwa69QUhKSwFD24MkzpaEieD8jwAg75
         /tyg==
X-Forwarded-Encrypted: i=1; AL+hErGlPJ9ul4CAfaeR6AvsicxHf1qgDSfGpf+Kne/2g04bexxLcmcVJjrutwMZOItZoCi7KK/jap++G9OLpkKG@vger.kernel.org
X-Gm-Message-State: APuU4Z/o5OrLo5WLWvQhyVd6pcqLcKv2E8nPnrzT8Cz6RJbQTi57HuvZ
	903P1taywe9s4M7Tbg+AsjRx/8aeGqRtf72Pi2yYhmfeCqfMEoDIkTQR/v3gEhVD1UVKcc2ROzT
	DvHmCe5WcMahFk7KNQeKxL236uS1jbFMTmLuzuAYp
X-Gm-Gg: AZFdTZeGMV2vcVorqmzh905TnWcmqwrY5v3wSIDrfIz0kdUZiJuxXfMnSHBLRLVXkVq
	d3qDsFBDXRglC0jQG0NRkDzb3JpbsVHO8GAKQtudCDdAZvEcr0HD0b39UHGKkrsGXBPiq0SfjTx
	asJ97T4Pmv1nfXL10MZulL8XDNYkBulqrBoZQlIbqSKfqiLDLR7wj7EBk14XIX+i9fEJzlbmeWn
	j37xaCbJvwzL8xyhrFtFholT24ZJOPoiUbEiqu7ZWSlw73JghDfk70evFuF1MCKD+sHxhZdDlww
	VHBixYyvSrXdtQyGDuiSW1U1IlP1cNOl5/Uzgf9Q+yjN18ciI/eao2K/6mjENTL6OcaBjVHgYLJ
	Uq0iZW5etLCtRDw6jrTk7oYOEModF4ExNCunaqTQp7NWEdGOIFdGcvGAQogTUAxYB3uYJ2uuG3R
	LpnZOhQFDV9om8/4pYY0yHF679bKc=
X-Received: by 2002:a05:622a:4d9b:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e2748df48mr613061cf.12.1796241175725; Wed, 02 Dec 2026
 11:52:55 -0800 (PST)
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
 <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org> <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
 <axBwH0Pjt7kyHr4D@gremlin>
In-Reply-To: <axBwH0Pjt7kyHr4D@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 2 Dec 2026 11:52:43 -0800
X-Gm-Features: Aa3M54rMWpJxVegjKfMQ5LO8ZxONfimaSi-WHg2FMqG5P__3kV17tgoGqLJdRcY
Message-ID: <CAJuCfpHqpf5wqDKW6VGr9GxoF06KEhQ6+FkeG0iuOHxs0VSigg@mail.gmail.com>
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

On Wed, Dec 2, 2026 at 11:25=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Tue, Dec 01, 2026 at 03:03:06PM -0800, Suren Baghdasaryan wrote:
> > > It's hard here: we hold the i_mmap lock, which guarantees for hugetlb=
 PMD
> > > sharing that the VMA can't go away.
> > >
> > > That's very very special :(
> >
> > Indeed, that's quite an unusual way of stabilizing a VMA...
> >
> > Sounds like this is an outlier and not really a performance-critical
> > case (I might be wrong, so feel free to correct me). If we get more
> > compelling cases, a dedicated API sounds reasonable. Ideally it would
> > include assertions for the proper locks that stabilize the VMA.
>
> We've literally already seen a case with BPF doing something broken that =
forced
> us to change core mm. It's not a theoretical risk :)
>
> And it ends up being VMA people who have to deal with it.
>
> So anything like this would have to be explicit, i.e. a variant of a VMA =
lock
> that takes or at least asserts the required lock.
>
> Hugetlb is obviously not a great example as it's doing a lot of things yo=
u're
> not supposed to do (their own variety of 'VMA locks' especially) and 'get=
s away
> with it' because it's historical.

FWIW I'm planning to do some long overdue cleanup in VMA locking APIs.
Just need some time outside of work, so hopefully over the Christmas
holidays.

>
> --
> Cheers, Lorenzo

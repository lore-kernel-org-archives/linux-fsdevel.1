Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797850171;
	b=ju13VXY2hyqlZQv0uLdXFsar+RSqEjmh34RrdAnQg29V370av23glctUCynLTaF9VehZ
	 FnGxZpLMSqkyw514zS0Yk1EeZ+0cVz2EoTJe8jtfS4L2ICTfdvW3IWWKWdBLy5rSiqK7a
	 8l4IYn8nQMbuksefcbaajpUCfX1cDFmjMomso2trgQ3N8Ez/5DkleQujvEG6YnGniwBh6
	 aooHLzB/S0+RjSvW6DUIJBA9dA1V0ilm4hMS4c8uqIVE8J0CJHs4tlaZZ/s7lIBwBjZtN
	 2xiRyPNGSSbmsxexKD7RsV9NmHFTsumD/NCM1KwT3VogIfMWOlPrh3vdeQUBisQrHng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
	b=cLHek0/M8r6cxA3qHkXXo/AfjLO4ezMDTsJio2EKIeSYI+54lt3P3dG63hWUZapUsXIp
	 eZJVbjAhODXgSnUwVJnaJF8+Mao3SEKOLp+d7Pl128dUrHa9hm7Da26hPEE4UfsPwFNCR
	 H0owur9QaVUkt6PuXxLiP/aTuC4boFZ4fzmLA/Q/gj41cc8327b7iGyNchQNDPTQXnBXV
	 lJYg42M4iVCD8hJD4tciBQYO2JhdmLHFJPjUzOx1RTNggYj9jbpbJTlvOcWh9clMVCNEs
	 LN+oPlfKVTAolwqCGbb0Ch2kEZOzGhZarfJf8LCCaWbnk1gOowSCz1RE7scfq3lKirQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl9ib2sj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA33606A332
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 10:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA33606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl9ib2sj
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso2410791241.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 02:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797850169; cv=none;
        d=google.com; s=arc-20260327;
        b=LqUtkgtLjqf5njNYLzWuBFQ8WIBLTrVV9CBoi+bmSOMHzKgjQ4bQzT3dqV1nrL8TM2
         2M1waGUsDd1b/OKoVeT3xry4WjEYCKyZ5t4GzLJl6KA+B4pHvJdu+L6H7a70b9pKopFX
         cBKZByLX61lgdjli4NUI7KnYVg4XueaZdC/OnqoHXxQP5iCV1gFQ8KxIkbPi80pa6+vQ
         GlKTcPi8SjdFg8jmSLMnkIVDX+cd8b723ECphQ4FE4CaWEguANSyCJOUEMm6uk+FzXGR
         Oym1A5u6LSTq/Ml8Ok+TUGqtG3TicBobwBege6jDq5pgNcZMvPFwgfi6Kya4RPNL+kdc
         8pOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
        fh=+qGymyft0BWFta1s/12frMjyE+fmgpSGT5cikivJ8DY=;
        b=pazwTF5l3quv3bci7TVfvH7/I7iQwQ/5YaDPgQzd8QCZwreoWQe1l1BnAlYt6PVc9K
         5yXQ/dzeeq8EntWAVyLTCKCDWSb85x4XooKB78I7nN2TmHQHFNa0sBKjTYP7jBrW1TFW
         49mdAsQo54XmDxhoTtTT4Em2jESTpmUvdmdSZICC+hPErQIdX/qp52DOTzZHmayQzX06
         fRUcC6z7EurVlVTzmQop3+0GttCjti6sGYA/qXKx+Vx8o36E+lYSLEjCuvo51kOJnEwb
         HpxsCpHmMPkWy8hfhW9Ovob2Jw2xIjz08clL/z1lDT/cEuSXwtUxyzfxbXaRFl2kjutN
         dAOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850169; x=1798454969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
        b=bl9ib2sjXvahfKn2qQzmO7fvqiroDEpXreJ6fVGVmDEtBcYeBeMZ2olXa7EyL5XoNH
         Hfh1x5TNzbUe43mCW88aEMHBwab/XAj84mMSE1MxRblK2csXxjUZnAVN39HMy85vKn1I
         guYCsaYfm1zfNfobO4ZK+ePAoD+Q6VUblmqIHm17OoNWsxBXOWnC1VYgqt/6CIbHY1KW
         Y4RXl6v8Q3eT1yUBdp/dmmnnhkDL0yMZDCGpj4FIWA5HTuh0WunTObM21c8kXM6wx5ZJ
         +eq6TcDiYpadNUkBMl7AbKx4kk0pFLhQFosN0jsYoJOGPu4prk0Q0hDQkOj+bLa3eIjT
         PZdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850169; x=1798454969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
        b=KXM2yw7c5TYf4Bfh/q3FmGdPGWGUfeTta9zt8NeOi+OrRav4ucEPbIhiz847exKz1B
         bNwT8nwYonsgBqXhThd5mI7UChvW6aNHNtOUku0MGGFSKykZNeCctk5bOLjMnWAP2Q/R
         MTNkTwU5R2aY48BCfxu8uOKWxTYfeoGiY5I1jvsVhRNwKlBYHSAkvqLnOYv/j9Czew6l
         NBeFNDJb3LTWT+6426DQ+/0DjL3LOOeNsvOglcy+IhbqQbYjlZgjykn0cjEIp50A/dDD
         7qZdaI5F6Y3VJNZSDjQoRjn2ODnq3bGEeXzcK5sQwYdbduJ2bKDTmA0JD0j1Izdd+1MI
         wodA==
X-Forwarded-Encrypted: i=1; AL+hErHmvQQjPxAddjiAJ95XgTf9IcpwXYD0JYYQo+i/mZAM3S7mgSfkuNfbF4fXiyPOarCLoU0X+4Gugt4vcZX8@vger.kernel.org
X-Gm-Message-State: AB4q+uFTIbhgSQ5dRg9HN0oBivMqku2xPo9/Rjw1aXcTZZibiJpnEXim
	CJyN1hqRwssSpQ7r7RlsqDq3fquUCwmgZCgQ3e04K9VFpk22iTeWD2/g81D8hPRvjBhnSZMmvY7
	1y4Syracx1QbG0jWx5tCo3Dd+8X5OZeQ=
X-Gm-Gg: AZFdTZfzm8WzvGAUNYmbDg7Y3TlxeKPC8gs5t3p5bDYCXWUN1otwnR5gd28vLRnQGlM
	zOfFZrqPFBi20EyZPe+dcANAt6uRmKmVgXvC82NTbwGOTLGi5yT1AVN+phY634nKVz8IHVMCpVz
	0IYU3YDH5s61TE2pWSlvMa2kP/XgRnolVNwETeX8DDS5G4Zp7hH7s3kbXJz1rAzaSsC02a005m4
	T/u9kkjYqLYxZqiFXrMkl+EBg1zQ6Nm55qkzRtQ1q/Gos1mdsV28nNOoggny6luxCV0Kg4wLk+O
	DsM4Gjsu+Qnbc2rc4c8FC7XX2XRB6TESeLlaNWM39wnYc4B5CspV4mxKt7bM0K8byKxw3+zGFWa
	DqsSantCHuUOeJRefLLy1wLYKlJzfE/gI+kkVTLvfzcSSdMUQosXxH6N0OFzw9g2MtlPcdsIa4f
	EkidEuRFQbwEdgCw==
X-Received: by 2002:a05:6102:390d:b0:7db:19e5:c9fb with SMTP id
 ada2fe7eead31-7dd908f872bmr2017074137.17.1797850169376; Mon, 21 Dec 2026
 02:49:29 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114-swap-thp-split-v1-0-dfa8d4fa448d@tencent.com>
 <20261114-swap-thp-split-v1-7-dfa8d4fa448d@tencent.com> <ayL-8uYp7GEgUpL_@quatroqueijos.cascardo.eti.br>
In-Reply-To: <ayL-8uYp7GEgUpL_@quatroqueijos.cascardo.eti.br>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 18:48:52 +0800
X-Gm-Features: Aa3M54pwka1BRhOMioWiiZ_Zdb7YwVK_B09Gx_Y4L1Y7nMMxZ4EcRsoFIOsDPYg
Message-ID: <CAMgjq7ABYGShx0HcTS2kYeFQ2XVeoQEOOQGQyxjpCiOzH3x3kA@mail.gmail.com>
Subject: Re: [PATCH RFC 7/8] mm/huge_memory: walk the after-split anon folios
 in reverse order
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: linux-mm@kvack.org, David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Matthew Wilcox <willy@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

  On Thu, Dec 17, 2026 at 5:14=E2=80=AFAM Thadeu Lima de Souza Cascardo
<cascardo@igalia.com> wrote:
>
> On Sat, Nov 14, 2026 at 05:26:23AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > Just like the file folio, walk the after-split range with folio_prev()
> > so the pieces are queued in ascending reclaim order where the forward
> > walk left them descending, and the cached "next" goes away. All of its
> > users either expects an ascending or do not care.
> >
> > Signed-off-by: Kairui Song <kasong@tencent.com>
>
> As I was working on reproducers for [1], I noticed split folios being
> swapped out-of-order.
>
>             swap-43      [000] .....    18.058584: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3000 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.058587: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31ff flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.058589: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31fe flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.058591: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31fd flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             [...]
>             swap-43      [000] .....    18.059590: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3003 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.059592: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3002 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.059593: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3001 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>
> I was working on a fix for that, and was pointed out at this work. So I t=
ested
> patches 1 and 7 (this one), and got a similar result as the fix I was wor=
king on:
>
>             swap-42      [000] .....    15.066417: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3000 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.066420: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3001 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.066421: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3002 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.066423: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3003 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             [...]
>             swap-42      [000] .....    15.067372: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31fd flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC     =
                                                                           =
       swap-42      [000] .....    15.067374: mm_vmscan_write_folio: page=
=3D(ptrval) pfn=3D0x31fe flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.067375: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31ff flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>
> With that, you can add:
>
> Tested-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
>
> Feel free to use these results in the commit message, if you find them
> appropriate.
>
> By the way, this happens on 32-bit x86 as that has no THP_SWAP support, b=
ut
> I suspect it would happen whenever swap is fragmented enough to not be ab=
le
> to allocate room for the full large folio.

Yeah thanks right, and thanks for the test! I'll wait a bit on this
series as I think THP part was pretty overloaded, and let the
holiday pass :-)

We can fix the swap WARN there first, the reverse order issue is not
serious anyway IMO.

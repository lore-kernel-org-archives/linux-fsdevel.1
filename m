Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957560;
	b=XkYrC1Jy3qZ4QKJJNMBYFdWF0rl+5+AGiWZYMTPEcXBtOBk5O2rSTEke4PnzcI645yLd
	 CoSETR4aibPam1bpjbIO29x6f1Iq+vYmU/QlgJA5c34zHDovP24OuLexclk1ZLIWNj0B4
	 WRJ1TtKvI1zlOMSDjFrxZ6ni0KKpHuuk9Tw2Xk7OENlFCXnfUmn1Cirw1heDA4ctOWNtF
	 svSfwTqkPwnYYWO7CUFOn4P1ZUhkST5rZ6kGhvE6oCRvop2y38rrUgyvjvJbD5s5xulRh
	 sEi7bJOS6eQ4VnwGfYAf9TRYh4NQyCsQk8s3M/kJWRThpyu7DLOLf6udFW48WVSqZaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
	b=HGfUNALymcwNyvm4X6LjKmapdGjKkk+tFtv1eJjeENsb9Yv5rU024QMGT0h1MJC25+Do
	 tPMke5s+47/8FewiKaKPXm1z6nxtyXWs96umt339W9zl8FLLGTIMttzn0rfs53DMEffz5
	 v9C7hKUO/et7r4LV1jrWBe3+sIbkFk3PDohnhY+aLG8Veubt+8gCA4ByyIyMyZ2YqOg7t
	 NrSKwxV4xva2WVCIasOGXi8hULgLPILBbK4pLCV4HMpDVkdmUpcHHOyUzv4a2rOSZE08Q
	 s0z5yxfm9RDXeLGR6jZDqHnMzbQwSUyGP+BR2IHAviJc7jyk+4GDzWXBdR7be0WPzJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fCH2P9fC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D119606A333
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 16:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D119606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fCH2P9fC
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5607b499302so335951cf.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 08:39:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797957559; cv=none;
        d=google.com; s=arc-20260327;
        b=q9QH/ov+dtWg/c+l9shf7rLmjZXAN4K0xiNXmqOHv5EhR3K2pxVYFwF/+z3qMQ1gY6
         4ZHzkDha3qEhTrpRDWMsZJQsTCmcencKg0qh/T2CiiueHRT8u/PU4GDdUkhUoRnVgA5f
         ltWIjEdO9fjtJJbamwQjUk8l91Udnksn0F5gU0PPEPtpxz+vd0Rmhu8VANVfJ0PMFlsP
         sTndCZzmUkuQ/ypumcSKlCUtcpUEr4guW6XCJXQTu5xjwfcxsP2P09gNC0UveXQ3+0ha
         4rkz3hCi6cKN5AzzEeaxdFF3mTEdIAcpJY0G4N1MN7WUbmzTTyqmlggrrAUH7o8Lmlmb
         zShw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        fh=xUmSwgLwagX/QqANLq4Tdjfu/TUPHocpWiRKLwehNP0=;
        b=b6aj+NfePTY7F0VWalTsX+VLWNGlkgqsW9BSUgoToSyW+CRXWoU+JOsvNtjtHD1OxX
         CD3JhIpw2soDaxhteyEwgDKYdt6ECHT3Jj56AfPx2qotJxbCQhTWuv/fEAW1suvmbaiP
         YaHy1qRAMWFvc8fSngCOVkeLtF663gQ0FeDW8NpJJZbOSti2wUMuWaXyRE6isG9pcaty
         pdHOmki2z3jD1O2RlQ0HphgO7wCOQjlxU1f2ws4c1dDHObEhEigPCzkFYQkUWo3jT172
         arS1EMetae5NuK+nT7XaaDAx9RCMM6D8m7bFZNvKd4twZEtAQ2HJ6O1ZYqM7DEsiSosd
         0Z5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797957559; x=1798562359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        b=fCH2P9fC5OL5NwQ4wcBFT518Kn5OnuneMJjZBfqjS4jvt6+pi+5I+W4+idAC8bDv2l
         lDMIBi5elswtkUdVIXkRGrSiUosLj+wbauzMksOs4BDYE1HXrOQjjOlifz+/pRNKfmQV
         o/USu7QnQoU2BfiDicCIVm7wfrvVl/pRweK8jSwCZiyZrClVlBAJV73ZUSRfyydXh6VV
         hJk79J22cLxYFZgrYIKZtWogJTAU11REQsS7TQhb5Vr9Me7zHhF3vT5e5mibnLdSsOPV
         y1WYjrQrutkHFMfihk+++O4MHTKYNCGNnh6nF42ALoQVGU6P9nxB0/H+7WQ5pAPYqGQ3
         XCVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957559; x=1798562359;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        b=E2Uw/tutTKo/MHxp+RDTNqHMSdTSuLLOzLmHJ4l/wZepcycdF+mr7c4G/oKL+8gWne
         dllnDnPyYeI3mDoyE5PkhexDUKGmIedUesVTp1yS6wR4L4EJMuSoDq1HEn8Mz2etGbQK
         nhQmCHYz7MHhAstL3FhaH5ABPoG3y2T6vLBbZVZxRRmso3ONNYCUPzo6MkraLTClZyZ/
         uQydBDL+8QQtYnBbo6rgTHp9MXA9H8cVcKuOcU3wcH57n5phS4VAXXRS8YdzGgCs9Rp2
         tTvRYiWrNYuaHrUDgPS9/bxqEIeZGY3pB40Ox3BbCxefdJ4uyCTk9buBH5h3letGVdSu
         0ydg==
X-Forwarded-Encrypted: i=1; AL+hErGB6Ng4Ut5UCyEVZLbOhq8ddoyx7YxgIJma9ZKPce+nFDHNnDVxJQ2t81EOJ+m9pI6zHeIWxPBf1eZf5sDm@vger.kernel.org
X-Gm-Message-State: AB4q+uF3+sgB08AadA/YFUgeMS2lg8/ybproldMvLCQKYc7gPZW3eSX6
	e0+asVkWJ+W3oftkjrk8L16OXfk5YLWZgKl+hKee27aR946cEubqgqFy6EPb8CghZPrmbEwmoSA
	jikQSIgx+iqWseYngN106qsvxnsI3lzBzBMRRD7yv
X-Gm-Gg: AZFdTZf5ffJe2lqbfjUfva4LWcG+Xj20My0pNJYylPHgJOl3fu8vPm/W52pRWeZO5JL
	XZoUiSeROU6l6FDVxsAquiOxF/aj9bPQc7dI5k8J+bUyMRgtkmjvIWkL+BnZqAR0sHhhMJJRxeI
	HY7xCnuxXXdVFXZy7v/f6JxCrfbbAU0v7352094yVm4Tjqaj5q6g43/ozDdI0DzR1X1W8p+jd6q
	FpLPNlOVCRm+j+Mz1pth1cH26WXWt3ld7VTkfzwsGJpE7hzIUekeccItVZcyDyT0+oXkowEf6z8
	+JKwUy9V4Ef0m81dSDqqQPJoGp6DSigBEd+CLVs3pC6/Q0jw+ZdSaDmw1KYQQmC453mTqtrq8On
	vF5KoXhyuRPpJLZXTUftb0datQtZ13sWbRF++1JwhwDnx0Osw+xp80LsMaOkZD1GZzCX7cvgaQr
	czOQdKGjJfgAFMrj2TxCfZ58IFuETNzRudvdOsKn4V/j83gQhu
X-Received: by 2002:a05:622a:4d92:b0:560:776f:d7d0 with SMTP id
 d75a77b69052e-5608e4a4b8fmr9279171cf.15.1797957558342; Tue, 22 Dec 2026
 08:39:18 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org> <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
In-Reply-To: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 22 Dec 2026 08:39:07 -0800
X-Gm-Features: Aa3M54rItTDv9k3JIBCtcTnokOzOc7nEk9SQtyM3nRI-8lFTpNKwin1EeV4MaoI
Message-ID: <CAJuCfpHMPg7Uga5tmJQTfHkGVVCH7-K0GhcE3g6NFh-7WY8i6A@mail.gmail.com>
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: Barry Song <baohua@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Balbir Singh <balbirs@nvidia.com>, 
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Naman Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
	Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 9:11=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Thu, Dec 17, 2026 at 4:07=E2=80=AFAM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
> >
> > When mapping a THP through a PMD, we must deposit the page table before
> > setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> > handler relies on that, as it will use the deposited page table once it
> > walks the PMD. Note that ppc64 has proper memory barriers in place to
> > make this work correctly.
> >
> > However, move_pages_huge_pmd() sets the destination PMD before
> > depositing the page table. Consequently, a concurrent hash fault can
> > dereference a NULL page table. An unprivileged user can trigger this
> > through UFFDIO_MOVE.
>
> It would be nice to include the oops message here, if available.
> Perhaps Gregory has one? Either way, it's not essential.
>
> >
> > Let's fix it by depositing the page table before setting the destinatio=
n
> > PMD, like move_huge_pmd() does.
> >
> > This has medium urgency: it can crash the kernel, but only on ppc64 wit=
h
> > the hash MMU and 64K pages.
> >
> > Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > ---
>
> Thanks for the fix!
>
> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks for the fix, David!

Reviewed-by: Suren Baghdasaryan <surenb@google.com>

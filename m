Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189883;
	b=E6wVvM2PfKLOhy5QB8ZZVcpvlAu9ZCjUAarpArNSmu+cc3ZSA+zqZQE8c6AeU9g0jy2+
	 LvKSEzBTihXgAH83hmQksdMsylt1y6rvCkCnZtAa/SRBDCUgApgRdskvmQd+epStu4UoR
	 3ilJtaxOsn+Vvm4Xw3Q0kjhnWV8w1OCl1pEB3oTM8MGBwEFkvj1lqm70093MBADOUnNAk
	 Xk5JbQVnMeisfGUIqBuepXWPPTcbjrOMrYc7sJBMryHC6VNiCwISFXv4RdCHUa2vWcebX
	 bITPB6257icgXiLiAZIcuh40TwlChSridMRMNn0BtnWIROr3avzhLVvzOT1z07mCA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
	b=jM6uqE8dqBlpue7NZDJjRBcGur6ENeox3Mqhnrpe1bYIIhmR09C8C2Sy9E10T0YT10H2
	 OaQoaM0prwNmR12+uxOJqHW7G7tSbXYt4wKePfUfRvtCF269XwyxzrybipauVNKook1HG
	 kaqlntc4Ll5p1KbVEZIVyQyHAbs8t59T2sJEn5+ARWdYMlzD+XbAmalKMoYR2N0NPDoHy
	 z62y+DXXHqxJ4vCCaIERuLIv9dq4uKLns8VDSKwekwBA10CAjhm27y3n7n/NU4jctrEPc
	 21R+7UnefcnWeQZ6fV3kdOJAOlirafCoAJf0vZSLRkXco1DXPoiJd91sbDkynnrCQ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Auo5IoOr;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB9E606A32A
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 05:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB9E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Auo5IoOr
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e7fc8265aso78694516d6.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 21:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189882; x=1796794682; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
        b=Auo5IoOrDp/cH0x/yGmk6LqhYrgztJ/IaYwRE4mobT7gh3xUeJY/aZ3zMYkWbPJ2OP
         TCK06VGAVJLk8jJfBge0MkZb9Qm9T0uPBtBeOTXjANtkSwDMN8gWxr5zHVA8N3u2ANpb
         O1K7zPaIGIzHF5lRwsnmyFWzkmQ86549F2OflPrj2B9wOi+R0AF+cnHAoKybNP+xxAbM
         TmayGcf7oaMMeycrdZI2j7G54LVNCeYHraDoRmWxaY+2I8nDy8ID4nvhSl7686urRbAC
         Yk2JTz9zuy8tFlsGP3MYni1CgaIckcZvZDKLDvcw5/vaz6QClM02yvI/gE7bMxf0aP5+
         6Erw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189882; x=1796794682;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
        b=y3KpsM1AOna3XzT7QNt5nooPGRwkJsvviIrrhm/I5Z5EWYFsv5x8uqaAF/7Xg/lpry
         D/7WTk7d5E2GDPvIx7CQb5Fz6zEcTZEPly5UppRNvcsBzLy4vVv9POuml16mgcvN83vA
         qslv1tJbQx4onVP0wb7sDPJ+EbyQPcrnPGKoqHKc2CVn2Jjuz+9+W4503h5FEyyAAXap
         U0jEVirxDDupxBYD+iaMeoQy6pC259GryCFrk9g8DvjYJ58+hZ9+eE0YTllStr1rwWqN
         RkHR6eeea1k05sfRWLqBM8wiAwvkKzbXwPHkHDlg28O90W8LvVfkMR9MV69MSFxOB6re
         WK1A==
X-Forwarded-Encrypted: i=1; AL+hErFAMmBw29qpv/BxrJOzwyfUcodHmYexS0jNhuTT0X5ZpKD8c06px4xEPauOkhZOTcHECtPaS8OhgB0MFBwn@vger.kernel.org
X-Gm-Message-State: APuU4Z9Rge9/QBPu8gCMqaN0ryspxgyK6vF9n7RDSxCiY5y/B5mExH+Q
	JNFLnA9XH3duxMaqrvcpeowlS4/h0Ys8nzf9wqmeAE7WPXV5U0RjmiOsp/E4CHWUE3A=
X-Gm-Gg: AZFdTZdw6/+1lCnLWtMRQhB1galaZmRe8sF36XNQI3qiloz+eMLPnhGoTGZupSDoWsS
	yihKG7zcLvQ2Bt31g3ye3Zcut0dfkElNDqDc6Zf/+1T+lRFu2kadgy67dTE+xA57XXlq5Njg82I
	+bv1obSD7mkIvwZb/VtSXPfI3hz0qFdDU5d3M1l0dUxwLw/jNQiL9+gAoJkiS2om2/xrVTqj15Q
	zes0laJKqqsfFD2WFjdX/EP4pRJopl1l5XtXKX5pJOVSbKwJSOZ4YZDmRXd7BEKElSV5WB0Yvdm
	k9GZrhRHUMnswrEywIw1X/3NFFPAaIJ/QkNjgcKt/A1TsSlTlLfmjEjFs7EXhf2RaqzEYwyl3VK
	6nBl+DpJ/MyrpyxN1ShEkCBZEnCwihlbO90/+Ze6Lcci3HaJl/XxLs7pQjsF0KjqUFrpUqC1jVZ
	6PgOguKcgOa16bp6ohKpxHMLVprNpVTlyajyZTymFFeaYRONq68IvVdBbqbQODbXBDR5EX4SKwy
	dltgaxPky/n1XPLwku4kw9mnZL0arPfN4lnqNEWF06NMsVK8cX1uxm425rF5iGWl4RR3Y2FcV1G
	HYK4aqkohN5d7KdR/GQCWi4sOIDTWIbGDXC4uawqFwbslEqcK/04czg5kVLl737rJgxh/34Hd7p
	dXz7pDXV+ry+Q13+91PcWCGlMj44e
X-Received: by 2002:a05:620a:838a:b0:93f:3120:6c6d with SMTP id af79cd13be357-949ba9fe6fbmr6992320785a.35.1796189881707;
        Tue, 01 Dec 2026 21:38:01 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3001625085a.11.2026.12.01.21.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:38:01 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:37:59 -0500
Message-Id: <179618987921.1767256.8729691793498955965.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I enjoyed this test.  mapped 16TB sparse and the collapsed it.

before: 4.5 seconds to exit
after: 86 microseconds

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


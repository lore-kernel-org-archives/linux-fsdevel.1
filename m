Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190741;
	b=4DlKcryeyTkMJT/t20dkYLTd4SivIO5BTk/9pmbb3gSnsluMqr9dNyBZRouWYcehwhoV
	 Hj9PkLMd1ULQ9hVEckAJo9cQQrxpTWoaN8UD5YMtethTxeBMipmtQS1e+t0nqTWj188uU
	 porr9+YEEoMEj+dyL0wOYLeO6eWps4Ai0gtDmvvE9ONowXuN159OyoQKWP/Id3CRiJE9R
	 JUbP0XBBv90aXFtn7z7xkHk8FT9YhNmG08GqcloYtYwDsXUU18qYwkURohmhd1HhBOWge
	 ynk7jOir4d2zTpl5Aerh3UPtqA+7wH0w4HFEyOWQkQ9nagOtykXWQ6D6bgC9n5clcpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
	b=KOQE0RaIoAgkgGMOjH17nTvubgvw2Th4RHdgDi0bLYE3gLkBWdtErG6F/wZ1PWbXaIgw
	 rSAtoYozOM7RRlCJIgbfpeiBzyoDmc7MOpit+0kKzhsIvDlTXtbkIT+vt8Kno2p983w3a
	 47lb1P86aZNorjFWgHT7edaRW01okTiRIulSic7cSLGtOLU1Pn01/Q1mOVXuXRhFflmJB
	 uSEuUp3aj6L5A7xVfP6q0Xr2ajxzrNTkwUG+qCL3sL+7hzDkP6KY3vaGM4/P29LH5V2mO
	 iILVf4cK+s5lrPIuunmWEA6+seWRwqGwf6P72j3TXNjxz//HkVj8sHHv56MONvdr6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QIxwpamE;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC21606A325
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 05:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC21606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QIxwpamE
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55d846e884eso79492081cf.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 21:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796190740; x=1796795540; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
        b=QIxwpamEG+bNwwVloOK76WgjrCqkpEDrej+q8tzEqexr9aYt/VzDhlsU4lx8FeGPma
         rVoZGRBpW7ocB63x0atoGGAuLhz8//pc+HhtXJAjXiklueKh6mMq9KtM4Tvac0J/vwOj
         VjFtB2fc2HqVw36B2yLR+/0ostw9/j8+aWjTLOTEFkQOHzVSM0H0+G6wfsF75KSyb/aH
         EUm5vGTJjMPRXTsJyocpDE68OhXINZUQkg5Sd7d/HRSh5jjxR+h3S9lrPfLdtBdjGQG/
         5T2CVxqn9RA/HjB+k+9v2INquFwrU0IsEJNFfRUnPVweqj79VaAkaFAAX3gqm6/rrvFq
         gsMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190740; x=1796795540;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
        b=O6naWayYzWp87G5ke8304ePDwG6RObCLbtlBugNPcxtrtVhIlKPQMt6PtP+vdYCnPp
         8Quktd10Tk2fBWXAg7At22RikWIdLGdxqZYK3n3i0jQHP0WM7CWt+CoEAnXLr7TLzYPb
         0GzSmTPDQPG2DMZWS+wypYWmtOpaDZtErouW3/awkpdfuO+yA7fTYxzWj2L9Ei3DBlGu
         ZnyZVs1KcpyQc8APopg1FIBsWwa1dvkProndczfPLoSFmtcaPWE6o3pfd/dBA1rAnrsI
         iWYjYpZ+vlVVfDN13s0jFo1JbatNQRWMqswltpFt74ONaSHii0R1IyDw5Foc3avXfuKW
         BxDQ==
X-Forwarded-Encrypted: i=1; AL+hErGqoxBWGQHIW85JcQgiQWPdPlc0APterui9uIc+qSd8lSZGYOypnZZn9FkDtk+nBlsMEBsweUPDQZiPMD50@vger.kernel.org
X-Gm-Message-State: APuU4Z84M4xnrF505YSMcEmrdcxCg/jjIHi4cf3T9UGQ0JBuBwWPWAbU
	0R6uW5ryJV+207sYo5N+9wvS9FCg/SAgto1ogQ+5P+XLcLPMEniQ22ea+ZXvpq6jArY=
X-Gm-Gg: AZFdTZcNVLPPgKBoxpEfjg+jcBO8e24zi6UKjHd749qICgirRd6hVKe97qEqhHGYrmm
	m/r9E5SfP1qDB3FX+xt5Gtvlztbg6G+ANOu91RlhWMx70r44Mk/xgvs2HQVyprC2zdrUyKPjPhX
	c3VSPskvf3aGVMEyEYyFjG1pO792PlUt867HrgZs0O/k7ffp7x+6Fie21mO+YnkBegb/Sn5mBw9
	MWHFiDn71aeT6Six337LZUUsPNh5ND3MEVXitCezKlghEF9v/4ZboImSYYRl9DCbH59LDVjszqz
	ts+Maw/WoVojalLMx5ADb+GPeIYqD/OPr71s5iPyECqcd4i2tvr9lA8sVky2KEbUkH8ibijugMb
	pVOHP3cZL1KWh0auVr5a7sjh5EIpZqP/oKGJlwUHYLrQP+K4EDbbpiqn0bEprNCTURHzP5bQKHG
	0Kz4CGhkl9lzPuAetipVKd0KQ5yfIX2OYqUFZ9a70oQ9b/NMHOb3/Hj6NZ0dNyAqgXkVA/inQBx
	7gdsu32902FyLeg0309sZh2p99hriVwvlRM/iLi2AQmCEVZONfEUDaoxEkdwp2/vyM4vLGDIkwy
	FrOwf6KauNxcNoSOPXv/U+s93ta3e2SUbISYwth8p9FddJ1Kty8SKY6l949K5Q/CuZudxfiL4cP
	AIIEv02c=
X-Received: by 2002:a05:622a:22a9:b0:55d:2b01:4047 with SMTP id d75a77b69052e-55d76aa9838mr760721041cf.59.1796190740296;
        Tue, 01 Dec 2026 21:52:20 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm327952981cf.26.2026.12.01.21.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:52:19 -0800 (PST)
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
Subject: Re: [PATCH 19/32] mm/gup: check for fatal signals in
 memfd_pin_folios()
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:52:17 -0500
Message-Id: <179619073763.1767256.8999634988260104802.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> memfd_pin_folios() retries on -EAGAIN until it can isolate all folios
> that are not longterm pinnable, which can take an unbounded time.
> 
> Consequently, as it never checks for fatal signals, UDMABUF_CREATE, for
> example, cannot be killed while it holds the inode lock of the memfd,
> blocking a fallocate() of the file.
> 
> Let's fix it by checking for fatal signals before each attempt, like
> __get_user_pages() does for __gup_longterm_locked().
> 
> This has medium urgency, as permanently failing isolation, as recently
> seen with hugetlb, makes the task hang forever.
> 
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381606;
	b=oM0kg2KrlBaAs+HYe80Iloni+mIHwXoG1gTP5lUK5chWiC+mSpwTc7x29TgST9u2mKS1
	 Mxzdhcnkt8aLaFg7phJtqsVjbHPdNwhtrTQAbVUP/H2DFGfZYWv22Jcmb5gScbnKA01B+
	 Nq1IUWdOz34T2WCQ0vSCtbqX8e60YkTXhYuV7xtbTXjLLHeGZF8SHMi6XeuKFLPHxNtcJ
	 PbAPMrxLqBpexDdTAk0U5Y7+3Nj9TDu7wMFn8+OealMvucUmC0BVuUSe9myvaz6uejzJk
	 4yY0kUBgOGiaazGl6s0lBjLxsP0ODKmWDqIo6l/IJUz7hyymMsb3NM8mEEY78U76QMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iBr73E95fHKhyrIwL9Gp8Y2yZpH6iFicFvBR+bU2eoU=;
	b=FPfNzknHfs28XFBjiqqkMVmVcifrRpSLPqV47BKzXPq8vcCU6TX0GzME+8Y/s9xkfZnY
	 VAAj3dY5gyIKn2nts7LFcv8jS8FlP9EOGssL46DbZqMlnOBuH8sW8JUxudT5K8PaAcP2u
	 7KUzhhk/BH/Z1tuFY0nm8a/ev/2JR8xBw3pEr8Wdpi33qlxQpavLD8TncLXkMyptlp0S3
	 g2I9rfo0YcTI6+R+panUiz6k1jLtUgWEwhaMQSruPatv3kEx91bgF0wjgXDkcnDi+smOA
	 Kgsdj3oAmawr03TVANEValqJrJzpPN4YVwuJmbctLbLBnfqLnlMr7jjfXJGR0jEhQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EY+loQov;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B278606A332
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 10:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B278606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EY+loQov
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so618623f8f.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 02:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381604; x=1796986404; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBr73E95fHKhyrIwL9Gp8Y2yZpH6iFicFvBR+bU2eoU=;
        b=EY+loQoveTiSOnaBmd+kzrxMgm8puA8GolofhXnRuB7rdHh2Vs7rpUKXLYxikuZgP8
         m2NEzptebVGMsoMe7TfjR1Ur7iUPg6YUDPT0aBsOddsOh74ONoUdMYlh4HYxC994nIdx
         22EJsm4IRyImmG3Dva/UYCPqnP+oXf9gqrtihQbNeJZHinELx4f2UQoBym7Yux9GmK30
         AH2KAcL8VXj2GWT0XD5LpG/Gxbqpn9IPx/2e+cNuzl20y6GZFOxpvH3QECeKsL8YvOcl
         K5UAq0k5D9jYz4ct2zk3p9JAiEDl3Q8RiiP5Y2ZUeda0vtRmTj/1TtD4ToBy/a3QkwFu
         Sjxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381604; x=1796986404;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBr73E95fHKhyrIwL9Gp8Y2yZpH6iFicFvBR+bU2eoU=;
        b=q9bIijYUqlh1Ac3ft27uahxXnFdhl/BNARLZhzSSrqYKq/Tzv+A+u0S8VfBlDHt/sh
         vc5LA/3+pTeBiftFgIbLDoHcB6YYn9su3Y1GnttMih+KV+RwZxJFuqfC1q0lvMw1Kqsp
         J7WHEsMInfNfa5xM/R8F1vqpQiQQ7TJxHpq/fF7Bm5R75u7hDuhF/GkGDBvK3Zw3rkRf
         f4cpEOzOapgaFKzjS+Tid3Fp6aqh1t937My/bG5MLOwwrLO52jbXPPrCGN9VEuLbUbYu
         sPcQsCityxeSoe0I9KR8yCc8iyTvWxScXhoisaRsrBfG4avcuZU43qAzwFXwU70L+v3E
         aERw==
X-Forwarded-Encrypted: i=1; AL+hErHpapEE2BVDlzmqf8zC9X+NS/i7DitDE+s+tvHHTh8FeYFBFp9qhuh3g9ISHOaPlWBvbJsoz4BvYn8mQfAR@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pml3Mvpd+8nc77VjnPvelSqMEVL0zqVcOGhqXI9ZskqUdVP5p
	QHlgGnn+VOXbn6g0U91wj+qqkobHFmmolsbkTtWMIbsBX8joa3mfxm2G
X-Gm-Gg: AZFdTZcLz1jOBGC8roypqoE5pSYkPHp1SCwsnXvDWaz8PrNqIiaKj6mMSQfKUsptF40
	afKQSyanWGdGICEfCTUR/XXPzkBouXOytd9+4PLZZHWdSB9/2roxUpjtEodZdmb2g5RQ4TuBbJk
	0XNtl13UOu01fTM0YPA7rIMoA7JDSiE3+lrZp5F5QRH9vZYYm1agFzXRXNHwOCF8mAZMRtfo+Dg
	aL4cb0O/Q2h/Iukm3i2wpD4dYq9hrtm5FCiBXPQREL2gwgDhHwA7ne/aR9/69aQ/EWSDyqwGl5J
	1U4MUp9/Im/WwFJUiteX7pYl+VTwjAvO0nk+De8KQGeIty7kGVJX+RoL/PKvg2lpvs1yhduf9qt
	m9bBxhg+j7cJtK1q/1JfV9YfSjbjWPh6WE0j1y2effTw5S9828wWlTuqOmOfm+ntEch1cBKXYzX
	9JtT0tTBjixaW9FViKoW0FcoZcJhiyd2RIYxEJ6I9qNIwIfv0nWRSL/ypkKi6V8akRE/d/4uLOp
	LD1rhyLHTu+U//C8n3NjdBZJCRUXLrRp8rcAZY7u9IZtvENgQUsQ2Fjm7FDKVk2c6g0agJ8g7dc
	UZXI2MHsh2ls3e2TogTxpqRNgM02sooAklInLtx+tJrV+enIpfSoU+A=
X-Received: by 2002:a5d:5888:0:b0:487:1ac0:32af with SMTP id ffacd0b85a97d-4d1ec91ac4cmr3015703f8f.51.1796381604293;
        Fri, 04 Dec 2026 02:53:24 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm4702788f8f.39.2026.12.04.02.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:53:23 -0800 (PST)
Message-ID: <00d8de05-5a7e-4cd6-8859-35df8436e138@gmail.com>
Date: Fri, 4 Dec 2026 11:53:20 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/35] mm/hugetlb: fix truncated copy result in
 UFFDIO_COPY
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-12-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-12-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Folios that span more bytes than can fit into an unsigned integer (e.g.,
> 16 GiB folios on arm64) are problematic with UFFDIO_COPY: the result
> from copy_folio_from_user() can be truncated, possibly indicating
> success instead of an error.
> 
> We will then continue with the folio that has stale data, and make it
> accessible to user space.
> 
> For example, if copy_folio_from_user() fails such that the number of
> bytes not copied is a multiple of 4 GiB, we'll get an effective ret ==
> 0.
> 
> Let's fix it by simply testing the return value directly.
> 
> This has medium urgency, as it's an information leak.
> 
> Fixes: 8fb5debc5fcd ("userfaultfd: hugetlbfs: add hugetlb_mcopy_atomic_pte for userfaultfd support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: cleanup code and description ]
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
> Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

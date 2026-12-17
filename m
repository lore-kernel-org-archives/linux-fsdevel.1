Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486150;
	b=WVoGZm+4BxJxd70m6g08OqQ2UnPYS9zavKVIrM63E/N1n0ziNce+LMXEkJLBmZwlpXTq
	 sChgeBxuBvi/lkfDVv0XtCYfVOJE2FKy9LAMdb3Nj/iepaw0yAfYUFwbZfhPBXTMJg3Yy
	 GslvBw6AqHlqU1HKhcZZSLexdT3anwDzL34rbhJVm/MLW49eJegW0NDS2EvzWghLTNgmB
	 5nu9by3IrjjfOLMDzxl40CmBT/nBJKi8yGZ7qyqqz86X3fHnJX7GoKzATQebHP8GCCTa6
	 rYzDOFLjVLjHKwH3+wPv5jnduYU3E9sBBaefLo1+SJhNiAoAB3JeZWqPKccTdZJdyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
	b=KL6GbnDMTbYdcg2cKripUD71M4DhCvzh+EePDD3II1dAF+SElXfAYqHH87wIsPK1fWFD
	 yydN6pRoZv+rdXZQ9uJ00x76TYpmyJGbOcGyzPye3qJ3ibSpTdTrl1itxmIodX5Kn9sMm
	 mrUKxmiKnl7FVFLdHsFJwF5AvgS8Eqy/ecHP9HCxCmpmPTR89ZSf0VgQ02ziug8FjQz0T
	 CDFEufyKZrqAFivaqv1MtvSrLNLi9ZuOR5K61BUB35t54spikFqwTsKmEYdsQ87YQF/xA
	 qVITYJ1cEWU7ikW3j4Gt4qMCnxla09dZEQRTGXVVvFDoNz7Gx5V2C+/SK8/0ITd6Tww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PZ5r3ZZS;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516EB606A320
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 05:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 516EB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PZ5r3ZZS
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-537548b811aso2437361cf.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 21:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486148; x=1798090948; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
        b=PZ5r3ZZSbdebPLuZxtGCyMU6XBE/fkISuLEvuHv5OS5qm7lV0Eq1AAF5W4DeYU2FOJ
         6GgePkdr5tCCjfOdEhsaiS06zuSVSrM0rG2CnqNTo9zITSvbotZ7SG+Wq3U1Hdf+XkWt
         54yoNljiwwRDccyINuzi0t33rO03cZ92baSUD91Wv2Eo+0crKQy9kQzx70ownh2heYEF
         IjNJouKsOhEg/hgpI0CjX4kIXMClWLH50p1c+xFbkT4BkVizKN987wHwBUsJ8ATUYQdY
         1SdPsqoUY8J8K6HPwDiGoJKVhUhe5iXVOGalcLFtudkZuNjg03ww/yJa3r99YhRRb05Z
         IH5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486148; x=1798090948;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
        b=LBp5Js1v5xylGkrI6m3fNbL6TnGRgOxaXEr4j9HmZawyZ80zUqESCRahmJQ2amQ1hL
         VcsevwSSdp2dB37StQiy+mrPq+Kg9YC3umMb8eKF6JQ4LHdBGD+RhVd6jLibMXxcS4pQ
         4tEr2y/g9Sh5IUlcPCmmt6Pctd32eJs+rN/0r+MGivNQDeYa00x5UpLEj6qiWukmayOl
         hZsiDe1fTwzAHfugezDYpzzV7QaRzI2UW8U5SdPNBGkmcqnZ5l3pKSZXmfPydZu1qcSE
         RWYQhqkqcAZyOmITu0VdYxR0ia+HgRZ3wC7EHIuSr48BNma89IRX+eZ77ki78vjA9pz1
         Go/A==
X-Forwarded-Encrypted: i=1; AL+hErHAklQUBQ6SReAIa56JMHCSu3AoP/DUdbxUbrSBS7e3uspwkxoIqVQvvYca0ntDYxAKmTPPZAYY5Ni8Yq1k@vger.kernel.org
X-Gm-Message-State: AB4q+uF3+LZM9lQH7A8YGYzHO080DdOL6Oq8LNscSONXvFbySRdhjtpO
	ALfMfE9TcmQOlfawDEbHCts5mmFxd2gtHk+jgSQMVkP74/nsgheexJW49dDcEj0JfCA=
X-Gm-Gg: AZFdTZeRRjlRrUAqAjdH/6+POhH1uI3kLFjTuKp19MVvPVO86qpbTapmbrZmRY0CWwT
	s7me21tg+Z6CJnwIP7C1k0f7ZHyIttdlWJ9M5P7+WBNFc5TmQic9WQqRLR86JxMm/+qp63RK7wy
	BTHL1mg+kGpmv4tVbKISan3I9+k9jMzymt/niHwYA9PE9qXrznSGdBIvpeAyXgufrI4jWb/ixy7
	rJ0rgXKkt1YphLmI556ewArGq8gV2Z8OIkRCY+mACt2PeUb+C8U1ZPjGuGDhnjfQOqI7V74SSdT
	52V6F9evziv060b0w5eeRBW/e3w+ICodkwfhnkd9wp+rgzG7OYgyKd9inCDFVd2FxdW8k9pI0av
	IDlWiGJVJzYWTbPEj3utULv9G3jyNDkaSDrEWvDd4Yx/1T/mSGsus4N8BMd9gxMXalvRen54pPS
	FtpeLcEK73g+HuGHxJ/fCYuuBC2zt7jQAZ9wmgtM9ttx4U7b6u2xsYyamqhE3pDRUc6fMxK3aHr
	PcTHNu5Yylj0I0+aARy50rr7InJBFf30t/IraY8m6AJhnWUDpdIgG6+bxaq1mr5XcVzR74RnGdA
	vpt5wi4ll49FEmtq5+9Q2BbhRSVqlnMyUUWw5yrGJGetFfh3nNr3LnD80Y4F0Fmrfs4S2l9VT9O
	PFHxTfog9hmIV0JUIs5x95y+9J/sHQ84tW1GCp9RKnaWqR48j
X-Received: by 2002:a05:622a:1391:b0:55e:636e:cd20 with SMTP id d75a77b69052e-56050ac7024mr9030041cf.32.1797486148035;
        Wed, 16 Dec 2026 21:42:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm37194361cf.10.2026.12.16.21.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:42:27 -0800 (PST)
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
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:42:26 -0500
Message-Id: <179748614639.2329398.5198446038531129366.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
> device-private folio as a whole, it tries splitting it.
> 
> However, the fault handler already holds a reference on the fault folio,
> so if we take another one, split_folio() will just fail. And even if it
> succeeded, the lock and the reference of the fault handler would not move
> along with the fault page. We really must use split_huge_page() on the
> fault page instead of split_folio(), like migrate_vma_split_folio()
> already does.
> 
> Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
> so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
> splitting makes the check for pmd_none() unnecessary.
> 
> In migrate_vma_split_unmapped_folio(), drop our reference temporarily
> around the split; the lock and the reference of the fault handler stay
> with the head page, which is the fault page for a PMD fault.
> 
> Factor out lookup of the fault folio from the fault page in
> fault_page_folio(), so we can reuse that.
> 
> Reproduced with test_hmm by faulting in a device-private THP with
> HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
> -EAGAIN.
> 
> This has low urgency, as no in-tree driver migrates only part of a
> PMD-mapped device-private folio on a fault, and only test_hmm falls back
> to order-0 destination pages. No need to CC stable.
> 
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced as described, otherwise this lgtm
the additional cleanup is nice too

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

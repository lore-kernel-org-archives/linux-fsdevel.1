Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483060;
	b=lOlkh9Ar8aYUn6rqvQHP4YAupwWGA8oeg86mRwAS9KNMceDFfoGOuXW3bf+WCrsO/pcW
	 nfQORc11izM8Z2NH44XlocnllrwJbF2tNVarYh3wPZAlSSK/iDzlbXkg3wfaf2jNn3J6p
	 DGLWdBWth9vllCgyHY09h1caoHRT2MoRLZxw4c+b47BotqkGo+hI7VAz2QiB4kjAeH0mm
	 BEb+xn8ge/imTtIwoTN6z2PL5aL75ecEjdmPygu3D1wbZiIQZXmhZNNV8L1uoibYWz6zR
	 gCRWSDaLxqKxO+h4boLQoS3VvbCPfA+sDR5Hg947V2FUz5KfQDSa5wBjEfFtjYQxxog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
	b=Cp/lS63WgCiMr+0vi/W2JvYifk9ulA4wH/fYoRzT/bZG/34f/7ER0oRjXZRRs1xS3uCJ
	 POshBnH3WSrYNzta+tHl4lo5+3pdg2FQwd5gDDOVuL7nUx4x1jZbT1gROvXwGNzIfZ/J4
	 DyuXzNL6UYXO8C9APsmk7C5534oieDAfTX2Vx1SLBQ0TKsn9owgqOH+ES1evsJGCefP1t
	 MC+MBupPJJ0N8UP1g03QGNOFPeszgMl5DMD1LWeszPZQyl92cHiSU/tKiNVrFbVuxF2BF
	 gc8ngVOUZCJbWmRKLCVeFbkP4h6CK/7JwN7m6xvKiB2pm3kvfrt0Wi3UxrKEWLX/Ecw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VBlD7VUU;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB7F606A321
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 04:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB7F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VBlD7VUU
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9213922de73so3485296d6.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 20:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483058; x=1798087858; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
        b=VBlD7VUUpPAY7qC6wTMm/JoDD3JCxIanlQSl9lf/LBaXU3GnSQKpXoKgrWn0mxO6Po
         8eTEmRmRMonlWSiHPOGZaJAetS3WAKY13nHScTzGvQTNycCXAvudDW6N2npOm3g/E5va
         DuXnSCOAEOG0NgfoxaluiB+GDmIsp0ryPf12OvlJlNN9FadNPbbP4SQy6Tcg6EfwOnqi
         zFHxD/GhyT6MunfgPRALZGu9K7QCbCVzCH1dEWVuxdsIyw6D9B78HNym5iGVaSsYows2
         6Yci+Lqs0BB12MtcAQHYpy7qWDPFze0R0QRG3bsPpbxa8ZcbBkSkpmI1vIQUbKeOvjem
         YoSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483058; x=1798087858;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
        b=ETFW+tgUXVHX1GHhUO4O2a44XcIJnSvKhNygff12yQYVpKQ/ygeKAK6f4GAB2F3185
         XnVllvDeoIh5a0F2Sw3siH05rKxA7dLm+DPjXIDwoXwfChGEVf0CasPCxVCRjxo2zqx1
         2sjHnNMoRzt66NH3FX7f4r74mO2QmVgdi1JjTIAf0yyyPxl+RAvdX8qMZkYvdWpbQCmE
         fLLzy3g9+kL6hIDpetX5SUrSAWfVx5iSLoOU0Y3hiVC2YDTmUQPcHN9icCxTT2orFHc9
         7VUYgzXMZPOW4xjqfHSd61b26au7WUrYt0icAHuucmGgM4M0yhA6pCyN1igPwVVKFAmv
         bG7w==
X-Forwarded-Encrypted: i=1; AL+hErG4hFEDGse8qBm3sjJ1LVpL+kiKlcApOFU5zF7c9QBSAsGkVTRpYyfs1E+Is/qpoHbwj5dNmWoLnjLHFLeI@vger.kernel.org
X-Gm-Message-State: AB4q+uHl7AqI4Nq/7mgjIAmb1BVMndrghRhHaRNaXVF+BUjsF2uCPwFn
	tzbyvkjyUyqn9+WuYWKMd3psN0gx6w2AHr5CCbrKsm1VNkocWp9mHq8Zb3fhQ4r1xoM=
X-Gm-Gg: AZFdTZf1S50btG1FacHX86rb4oClon4sOjjd55cxlU7zTCdqio2sWj7BEj/jSdNj/Pm
	hGTlKlYUDk8BPWxYEW9Lx2XHfm2UMdqL8qHN6ddldP1OcMI42q5nxAY8CCeAHzmyNDh9aRHl2/3
	HSUV2e+0htcXaizquCVM+lZSjdGk2WAPzVK4L0BB7e47Fk0PhEABv35Ihm2J4DHVppLjskdTAHp
	5HBqPY89QCok6mCokx6HCzKEKmdenxn4fFvVq60n3r159RBokLVzeT7JaJMuiOeUY1JXhHwbQ5h
	ZyZbEdOo7SHApkfkrZd5sBt+9AdVbh5L//t5MZYLsqTzqdCLDpLdwxvWluh/V4+Xtn+E1vBGQuF
	AoUStqSy6JrGGM+j33NNOWi5q7ycyGBnnSk8BHcu8V8w8YTI2AO9Zx1bsedBZgzZ3SHas0OxyqW
	npetJv6IzjbAoEx9aW48AezU6dB+OYwrnv82z+mWuonNj+C4imT+NE7ZfWB2MwdzK+a3OO3vuKe
	WB9yGpMgVjTjB+RuNquQCpPn1XAsWqYD/NL4N4uB1TZiqAcjOxbUCOZIYH2Suz6kJXCbTqWb714
	AmVHBsVOhto7iKtTW4nojKB4YAgWoIOs5mRFNew7UosnXqRlT5nYSVRK/N1DVnMa/Ays4SuFG7/
	m/jLxLyDia95ZI4O6pzxwq4Z7WMY=
X-Received: by 2002:a05:6214:3017:b0:924:421b:f806 with SMTP id 6a1803df08f44-924533a8bffmr11938156d6.23.1797483058508;
        Wed, 16 Dec 2026 20:50:58 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm35026316d6.38.2026.12.16.20.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:50:58 -0800 (PST)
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
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks
 when splitting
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
Date: Wed, 16 Dec 2026 23:50:56 -0500
Message-Id: <179748305674.2329398.12665948015953312670.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> In migrate_vma_collect_pmd(), the fault handler still has the fault folio
> locked, while the function collects and locks more folios.
> 
> To avoid deadlocks, it only trylocks folios it collects, similar to
> other migration code that works in batches.
> 
> However, migrate_vma_split_folio() uses folio_lock() on any large
> folio other than the fault folio. Therefore, a device-private page-fault
> can deadlock with a migration that already collected a THP as a whole and
> now wants to split the fault folio:
> 
>   CPU0                              CPU1
>   do_swap_page()
>     folio_trylock(folio_B)
>                                     migrate_vma_collect_huge_pmd()
>                                       folio_trylock(folio_A)
>                                     migrate_vma_split_folio()
>                                       folio_lock(folio_B)
>     migrate_vma_split_folio()
>       folio_lock(folio_A)
>
...
> 
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

lgtm, did not both reproducing, but from prior tests with
test_hmm this seems very straight forward.

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

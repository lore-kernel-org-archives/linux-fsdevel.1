Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485251;
	b=Un6LkHtdujzay47SMCpZd6Plrn8D7rjPSP0+kCCFU7kwJxdSTbN9/+01HeNInKF1D9Ac
	 LVbiRTLhEiPaYMhVYiqDrXpRkokO/1wmCdTd9UJ7xJLf2VocG9bz2p4YYmKkuE+svj3AP
	 o9/u3CL7PEbtALtVr4ZUhKa2PJqpj5fUqQMjHFZN4aCY9zyvkyOhcgCbiN+C1itOa5i2s
	 oITx9gJgH2uKyKeIZ4LM3DXUPeC3sv1vq18Gpurj/tW0WM7/hBbqMqM66ttzbuOoQ4dLa
	 8LWPj+RGwnzsjCO+HOwrZ6kuX3he0QrKkoq7O3kBeuUeg7//hnh66roo0uWgpY1MfGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6N3eHfZtoAYOMzvwwLi1H6Bk7Wp6Lrer1Pdk0ZFgePc=;
	b=Q58ZXrc0s1MFLxaNwvRs6mPhGgqsDT/WKbhZC2KHT2GakVDd2XoSEC0cv2BW6H2WG82y
	 NUAeAYyU0UQEXgvhAQwZNgVj+HqWBpbAUI/y14BCKze+J+kKLhXX5Ps5VHVZSTs8WJ9Sw
	 TQuYD/CulKbxFP/RsqkTf35bXcFJlNxYhv2IlIjXmBoE1JpkSN9/u2tsw9z1EaWJ13CFg
	 4XGlSspgA4inNwVCXj2CaXHWvZMARBaKhZJoFy/cD7zsshL3Zw6HIFHNMt1+ZtE7RReAc
	 pB08TnwRxYbZ1OD9VPPt6+M7Y49Kx9uFygK1GwFF3Sgef4wLk61O3Fi3XSrniKGIgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=OzwCPLoS;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51901606A320
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 05:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51901606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=OzwCPLoS
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c95320a9fso50168385a.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 21:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797485249; x=1798090049; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6N3eHfZtoAYOMzvwwLi1H6Bk7Wp6Lrer1Pdk0ZFgePc=;
        b=OzwCPLoSPRHvDMZ1Q+LeIbMxJImo8SbhYn9qBmO2DC8OcahOoyrZxI57NgtTbG6a5r
         LIjp73GExKCFFgsPFiUTcL3Q7zmJkaLmeCUHrc06603RH5wAql1Pl2B40HPBbpBhp/En
         Pfvc/yINg3J1NOAusBmujKOWkwVXz+oFhGEcdFbPN7fhGyUpDx6v0Dr1NZT+0a8nDol7
         ww8J5PJILSp/Kr44lnSAq1gpuSBKbiES+wxU8Uq/4VtyWLDHbDPgnaqlxeLlch8iW0X5
         jvrdiIRHkVqt/eOenkYdZzfxuqyr2rl1FisAZgSLj7L33b+cMK+0CQXOc9Xn2VlSLI/7
         7LUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485249; x=1798090049;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N3eHfZtoAYOMzvwwLi1H6Bk7Wp6Lrer1Pdk0ZFgePc=;
        b=dvG2YHjS5S0gRH7+fuMLjWEQWTtwldte5jimX4ES7hQdkqF3xoGk7RZ5kiPtJ7/CRf
         zKVZnqO6YbL3ETGuRghnYTAUFlyZghASl8+rJVRCfrRWWQnqXfRw46rmEFngPQvKjepc
         DvQ1JK0l7FSpQ4wWFCeqQJ6+eZu926doMlOwP//TzgOAnoKcsu7lWTZvSV8R48It9yqw
         /WWCEjJ3Jr2TZ27F51/wgrwgav+jgvZxska0ZE7KPAUqljuAI/ipAwo9Ap4MgHwelhva
         K+Ni/nb6tJ9IVPeyOq1dK+Jw7ACJV+fxcIwEamf+9V8mafJ8gm0AmlFePQR+fN+33gh8
         ctmQ==
X-Forwarded-Encrypted: i=1; AL+hErGWIvXV8jI/ryzoNl7Cq4Cr3KZnG0XH89lXL7vAn0753i4RNZNVtJszbNIyVqRP/At12Cap1/xh5TRfNgMI@vger.kernel.org
X-Gm-Message-State: AB4q+uEwX/8azL69n38AD22aCHqeHfH6AKr4Kcn8vFBUT3SgLSEOZoJq
	lT6xCSsDLbxoRENOBwhVj6VNWdMf06X6q1KLV/WUqqWEP7rOZ2SJmaZx0x/Z/WI84EI=
X-Gm-Gg: AZFdTZd0gezbS9fCEoOGtfXgb3uATToWLUUGG+GdRuaVthxo167Iw2Un4gQqjGBKwtY
	PPtibGC7Oy+rkhlvJHw8cgb4tsvMS1XxWR+kts6oeWH33BgfyHoq4kX01kCZM4VPCN0fawnonA4
	I5qFK29gKFrtphIu2GO73s4EUrlMdjDKzXY8XTzv1g2egEztKvtPOWTbmMZc6id9aIbtWV+hhd5
	DmXnkX4kON8MTZZE72aorfIMy5fTgCvh6L2jrcXIY3rzVYOghqDkss0FzstuRjKTKxzDgYxIBxz
	6bGT0LM8Jy+dqN5y2uucbP7RujeMBBroXxMplN9uZtICYtHUVUpFs2Zhk0BWfFwND4xZf3k8i4l
	BS+Clqc/lgv+MFOJ1s6Z+Mr8IN+CzzixBi3ctsPnVvMwzYvVaGdRxZ/z31zV1Yb5HFXx5V5+n22
	y/h1iVFWf3xzF0q+E+YSNQr8J5Q1E8MH6VSz5hYAjq7R2eTZQj1IHNAAbE7TPmpBp1ml0u8j8iN
	YwYNzQrqYrQIScPRz1LJFpYKAsf0dtqEXlR7Kf63Ufs9gRdiFplLpZO1U5c4CCtNRf7LKdnxjDE
	vP4qd/BjyqE85DNQmwc8+YtNPg0Nj3MM7RHE2KDN0PA/BpzrFSsBuIAMCCVQHiTMP8o96il0Qaj
	mpbk8y7Te6EzwazkBytwbk+/PUzEeAdt09M+v78riDJNfFnj7
X-Received: by 2002:a05:620a:2888:b0:93e:9292:1b96 with SMTP id af79cd13be357-94f0f3281d3mr134864085a.3.1797485249286;
        Wed, 16 Dec 2026 21:27:29 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd3c9sm35661856d6.22.2026.12.16.21.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:27:28 -0800 (PST)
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
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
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
In-Reply-To: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:27:27 -0500
Message-Id: <179748524767.2329398.3161392343075495502.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> With merge_across_nodes disabled, stable_tree_search() inserts the stable
> node of a KSM folio that was migrated to another NUMA node into the
> stable tree of the new node.
> 
> If it finds an identical KSM folio and the migrated folio is mapped at
> most once, it returns that KSM folio, so the caller will try merging
> the migrated folio into it.
> 
> However, that never worked as intended: try_to_merge_one_page() always
> fails for a KSM folio, because it has no anon_vma. While that wouldn't
> be the end of the world, cmp_and_merge_page() already removed the rmap_item
> from our stable node.
> 
> Consequently, the folio stays mapped without the stable node tracking
> it, so rmap walks no longer find the mapping; it can no longer get
> reclaimed, migrated, ... Further, the KSM statistics will be imprecise.
> 
> Reproduce in a VM with two NUMA nodes: merge two identical folios on node
> 0 and two on node 1, zap one of the mappings on node 1 and migrate the
> remaining folio (mapcount == 1) from node 1 to node 0. After ksmd scanned
> it, pages_shared drops from 2 to 1 and migrating the folio back to node 1
> fails.
> 
> Let's fix it by always adding the stable node of a migrated KSM folio to
> the chain, like we already do if it is mapped more than once.
> 
> This has low urgency, but let's CC stable.
> 
> Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>


bit of cleanup below, but 

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

>  		else {
>  			if (page_node) {
... snip ...
> -				if (folio_mapcount(folio) > 1)
> -					goto chain_append;
> +				goto chain_append;
>  			}

since `goto chain_append` is unconditional now, this kills two
checks in the later `replace:` label.

basically if you make it to replace: now, page_node is always
NULL.  It's a bit non-obviously because of the out: guarding the exit

tl;dr: i think you can delete more code here

diff --git a/mm/ksm.c b/mm/ksm.c
index d24b129932bf..3b211e58bba5 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2004,36 +2004,12 @@ static struct folio *stable_tree_search(struct page *page)
                VM_BUG_ON(is_stable_node_chain(stable_node_dup));
                VM_BUG_ON(is_stable_node_dup(stable_node_dup));
                /* there is no chain */
-               if (page_node) {
-                       VM_BUG_ON(page_node->head != &migrate_nodes);
-                       list_del(&page_node->list);
-                       DO_NUMA(page_node->nid = nid);
-                       rb_replace_node(&stable_node_dup->node,
-                                       &page_node->node,
-                                       root);
-                       if (is_page_sharing_candidate(page_node))
-                               folio_get(folio);
-                       else
-                               folio = NULL;
-               } else {
-                       rb_erase(&stable_node_dup->node, root);
-                       folio = NULL;
-               }
+               rb_erase(&stable_node_dup->node, root);
+               folio = NULL;
        } else {
                VM_BUG_ON(!is_stable_node_chain(stable_node));
                __stable_node_dup_del(stable_node_dup);
-               if (page_node) {
-                       VM_BUG_ON(page_node->head != &migrate_nodes);
-                       list_del(&page_node->list);
-                       DO_NUMA(page_node->nid = nid);
-                       stable_node_chain_add_dup(page_node, stable_node);
-                       if (is_page_sharing_candidate(page_node))
-                               folio_get(folio);
-                       else
-                               folio = NULL;
-               } else {
-                       folio = NULL;
-               }
+               folio = NULL;
        }
        stable_node_dup->head = &migrate_nodes;
        list_add(&stable_node_dup->list, stable_node_dup->head);

-- 
Gregory Price (Meta) <gourry@gourry.net>

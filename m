Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275649;
	b=3o3nkzGT7mPTIstbPDE5FRioEujJCYHgYuEXBLJt+SB8OO1uw/bnUnOLOCZhe48f9JQH
	 Ud8lxH3MIVPUbdyrXouzJJBbCRaRQOu2RL9kLG6Ht7JTxKbOqbTfgseUN8otKMihBZwe+
	 OvhQOtsCiNbicq2VWaBSIozklufFry9k3yyu97SG9JgXjSZww3bIPWsIOTK50gQRV2pKn
	 qe0guBu2U2CvVw7+6zTTW4i1t4RpZoZq9K42oqmNYA7URy+6lZU1sgJNh8YgbAm9kau6T
	 Z6euynlRa0WPGhaTYsmcCtH0VlPxqeHZnMhg5HwUa7yWt44yFhlLFP+vG9Ahmhx4wlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=3oAE/g5lTSCNAO/STdfn2kdRtUI6uMRb7d/xOZwFAq4=;
	b=e8qW0Ajj4mjYxrhDWWjB+DXzf1bI+YfCWthqKbvk+Uj2074ik50N6tgRpUowORkUZi54
	 59XFCGbGM3btAzeC8C9pGdYLRabp+RckyixSGgeBkb2nGAzkyEBlft8zqBJD+qcfZ93Ei
	 TD891oQJQJ7xw8Gohve4SbLJi99DTKBZsZDGyPjBv+3JBDafAoXmO+rkNy6bFvZbnehzc
	 dtAlVEIAs979OdqN+3InG3KDphsZ7y6cT6+4jX8yFErvTm88ZG1vI25Ao0SwLxrB+L4en
	 A7eahKrs+fUs7Dckr3ZjmCsA9dlffi5TR23ND2GbpWOkXZkwX3+y/wpXK4In6/aEd3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=bPi3RfbV;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC46606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 05:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC46606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=bPi3RfbV
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9495e8ae239so1503366585a.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 21:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796275648; x=1796880448; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3oAE/g5lTSCNAO/STdfn2kdRtUI6uMRb7d/xOZwFAq4=;
        b=bPi3RfbVxrqnHibnypnaf8dQJp5gXzpKE3C/aJPzdCR3D29SppRNuPqWC2vf7y5mwF
         zAYfDok07os8Zn+f+EWX81EFHMz+5zUwTAV6BVvBqP3QLSa3GZ9C/rY0lFtQdos5x3nH
         yja+VVO3KVr0J7+DuGhXGyFMdy6ohToUS200yRAY2rZEPa+j8L9sneBn8Qe6GzI899tZ
         7uKLXXUtJbbXRgWJESPcOHnD8thNDHwvPtUMRcZ0Hd+Jgm6XOvXNgEyH5NiP3v+6RkS0
         HISPo/cQQtvglXF9o3OvMtQqW4mmYOAxIF9pCF3JyOYGiKNCjmgvh/njIueIP7ChTdxS
         C7VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275648; x=1796880448;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3oAE/g5lTSCNAO/STdfn2kdRtUI6uMRb7d/xOZwFAq4=;
        b=vVrZHOBzVRgBjF07pBhZC7B8htN/4s9tU2fir9whyDVuCVxWeUr6kcUR4pOco5eunG
         XlVFLFG+PBFtEYRihsHJCHE7wSXeC1ZhYxMG0a8yV8pikV/IkioEVcLmEMrpOQpgo+Ks
         KNgztO+4x8oH5hzzBaIc+ydrvh48S3PVTAjG8UwxRRJuRLf/fgdhpClLGJ30FAyUiF8v
         BaYCSrWX0Sj8t+48ebRbAasOFmxAxf6Re4CyE54xVF2yeGjsFepUMjZP2CLST8lUG8fz
         Fb6ZEr9l0J604uhWgCTjDXOOc53/LiLSWfHShfNArOyo1go5VvR/4wxSC8eyjLqdhBS/
         vi5w==
X-Forwarded-Encrypted: i=1; AL+hErF6bxffqZEFFb50WUOoHRv7uJnBnU5ZsMb+nOU9fFwgxw8zNFowwWlupaKyPt0uKydJCCea/n5QA2XKwLSz@vger.kernel.org
X-Gm-Message-State: APuU4Z/AuQ+p9+V8yal7uFOHgb+jd57FpNfKvXGX4pD6l6pihbD0Knhs
	KJWf6oavo+/AqWF7xcaqSepbijyFjf/QkcRewpatExt7HHLUlfoI2YghzDn4m1y0VRU=
X-Gm-Gg: AZFdTZcNCSuSkaU5gLNAXl53ekFPURx+IWylS/3wUCkC7XYiejT6oeI0AjhiJyf2vPw
	KZoQAo8oa4kivlByPcB4lHkNB3g2dUKcAa8oEcyxX6t0Ow2udxs/ZnYsMm/D0ELNjS+mhLqSKji
	nHKceUyjZHRRMuNQd+mOCUIZbxIZ+F9MhWD0QXMyEx1qQxBJ5LJgXSiXMdCpJb+DfBzIqK45CN3
	KNBRCDbneGPrRT73wY/3QppPX/D+1T79wgV/rncrVvb+T6yIKytUPM+U9tklu20tjiNE/b2UUwA
	g4jurgftFeHbI8h6KHCOj34VTw7zgZefd88fY0vKJARzwz3TF0Ku2er2zg/3RxR+ehVXj0miT+M
	mcnsWNkLaZMjw9gTCw4QqfN6sQOCVT9SvlFl4U7xRpw9d6tRHc+SdhK2rSZls+C0Ho8H+2L72E5
	ZddpjZxrh9F6zHWZBU06kWHFX8lS9z7se2ROMppw3I77qiUCbnwu5iyibGOIAfzxxvSYhSkBcIr
	DqD2WDrVuue5YwnVgGH+hlyJxVXPbHEpW1npmjHWnfk2J4AY8wqByRb0bKgHdsYvbofs5e3YnGF
	tKUzRHy09a0YhjPmB/DcvFbjCQdZzaAwsS2aU11EXDQ5AVX3yccf1dcziJrQaH8VcV0Oz6Z/DkI
	2rQqAEp8=
X-Received: by 2002:a05:620a:6494:b0:93e:bdeb:f067 with SMTP id af79cd13be357-949ba9fdbb5mr7335469785a.48.1796275647941;
        Wed, 02 Dec 2026 21:27:27 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2250746485a.31.2026.12.02.21.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:27:27 -0800 (PST)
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
Subject: Re: [PATCH 29/32] mm/ksm: use a migration counter to detect KSM
 folio migration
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
In-Reply-To: <20261129-fixes_core_3-v1-29-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-29-f66094116801@kernel.org>
Date: Thu, 03 Dec 2026 00:27:25 -0500
Message-Id: <179627564549.2841792.13187972375134523049.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:07 +0100, David Hildenbrand (Arm) wrote:
> ksm_get_folio() holds no reference on the folio referenced by
> stable_node->kpfn. If the folio at stable_node->kpfn is no longer our KSM
> folio, it was either freed or migrated. When freed, we can drop the
> stable node; when migrated, we have to look again for the migrated
> folio.
> 
> However, a second migration might have migrated the KSM folio back to
> the very same page in the meantime: stable_node->kpfn would be
> effectively unchanged and the KSM folio is still alive.
> 
> Consequently, we might remove the stable node of a KSM folio that is
> still mapped, resulting in a use-after-free of the stable node, for
> example, in rmap_walk_ksm().
> 
> Let's fix it by storing a migration counter in the upper bits of
> stable_node->kpfn, incremented on each migration of the KSM folio. The
> existing check whether the value changed will then also detect a KSM
> folio that migrated back, and a freed KSM folio will still be detected
> as such.
> 
> As a pfn never needs more than 64 - PAGE_SHIFT bits, convert
> stable_node->kpfn to a u64, and use the remaining PAGE_SHIFT bits (at
> least 12) for the counter. A wrap-around would require 4096 migrations
> of the KSM folio while ksmd is between two reads in ksm_get_folio():
> not relevant in practice, because even two migrations back and forth
> would be hard to hit.
> 
> This change doesn't grow the size of a stable node on 64-bit, which is
> what we care about. We don't care about 32-bit and likely we should make
> KSM 64-bit-only soon.
> 
> Note that on 32-bit, the pfn will always reside in the lower 32 bits,
> and every update changes the upper 32 bits, which hold the counter. So
> even if we read a value torn by a concurrent update (2x32-bit accesses),
> the pfn will be valid, and due to the existing barriers, the value
> cannot look unchanged after a migration.
> 
> Rename stable_node->kpfn to stable_node->kpfn_seq to catch all users,
> and add helpers to access the pfn.
> 
> This has low urgency, as it should be extremely hard to hit in practice.
> As this was not reproducible and wasn't reported so far, and the change
> is not trivial to backport, let's not CC stable.
> 
> Fixes: c8d6553b9580 ("ksm: make KSM page migration possible")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Did finally reproduce the UAF.  It was very convoluted and required
root to get there.

I don't love the new counter but i don't have a better suggestion so
bleugh.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


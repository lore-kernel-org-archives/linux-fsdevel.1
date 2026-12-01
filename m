Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132839;
	b=vgU/R7R9mtn5E+fvXrIce9qNqo1utypYHnEok8HxVNS2FAMyDRAwt95qYe4tYJJK4fky
	 PCPWkOl/ZI9wXRP1Cg8lTj1Ld3SfwxC6jcZ6O3oywjyqcIKA4QplF1rCnngVnEXvyhXSJ
	 rJCIwB6YTNrItMMspVRFUUq9kDROrqXajOCUEjN8jHF3vH1tDWfLVz4v4I4YhR4LP+aTE
	 LMGi/LptM2LRzvMTXsL7HmcS7mY3iTHsvC/zNjGVy2h6vjSXtjUqjwPiaCaCzzKPqgQtC
	 rjWvAdB6fReFS3BlF6LbsbOl7sNUi8pZiESX0UbHALCFt7FtawDMOl6fQRTObvGOflA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
	b=e0ZlUxAfKVS2zoNDIr3q34ERZ8dLau6z48VhfAzLSbIIF95CDUZuGSv/mRg25Lrypclm
	 BSAQAf3Ybk8IdwW6G+XK/3bNL2nFoRKzRwOU9u1R5M21UYUu2rlD88ZOiyIHBS3/7A1IC
	 BlWAD1NXPq8LyIHsc7VwX1rE8KGO3o/qWuousJpP5g01tTW2ngWEn88YuTZ/LSXcJFo4b
	 MkLWRUd3C+WUANL9dYBJqZIl3ZS1njJZtRcJ0mxx7X5Vte2le/+k4mrP6e7zVIxFDEA3q
	 BxFoJqZ1r9XwzdIJxmnCdNY0Xd+xCjfs5RGb7XVS0pZBvfmbuSC+L/NTQkEsqi3QmEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QmlEMqMC;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB50D606A32A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 13:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB50D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QmlEMqMC
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9495d543b91so718332085a.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 05:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796132838; x=1796737638; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
        b=QmlEMqMC5zi+slOgFbo6aph4ANAqEASRcRgEhUr4kyqBsh5NmjNmtN5D1lVfZolEUf
         oT6RWcvFVIKkxCzv+cBX5ex7MpbnBfKv8GITZV/haTN2Rz6Fap3eMXVQAJy2pHpseiCP
         9CD71dkQan0IYbgkevpC3WdfNHHFh2RqElMR1neHzBcJBWS5MQfdiCHhE7C1NHz6/U/F
         VLtVPAbzNACLDOFmJ3Iaxb49/0WybKoiZi+qcLQXXmKYPylc82FeHOBlNUGy7zm9PuLB
         vhW967uHiFm20pKzDNnl0Mpsg23mk/D41Hvni7GE8CMpH4KNCO7SQ/EHOMrHvzouzfgI
         VZmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132838; x=1796737638;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
        b=hLZAZo4ZrATthekgoLuK4I5Uz+wJ+sLnmP30mMU4YakYn1Q6UKP8riHTAPutVvSlsG
         vNx/TgDTUy+odFULQqsEArrAXGSAbYQgt8IkySXpt32n3rfdeyTiXRhvlw12mn0QhPYH
         ZhUDl3svM6OMuU1U4BPoJDGtNePxqJ56ZAjb3h5qztayQiwmBFnq7IXH2EikG4O6MiEQ
         FZfRh1phwjulGU5PRuWKUsjE5KuYtzjUG+/6WUEu0j9YRKXlmfxR95vTLLfnxgFRceLp
         KtIdlv3EBEIVKK+ZtJ++ozDViQT/G+SIrv7vQTtQ0SDeMdVgqLkhAaw1z4eu1avp47iA
         zecg==
X-Forwarded-Encrypted: i=1; AL+hErGbk7EMFLyZFy8vKMk16Hs2KUMrw5QWrx23r2p+90dXpSY4/PyhrXROMlNF/8TNxwaCO3rewKL60FskTnaf@vger.kernel.org
X-Gm-Message-State: APuU4Z82WZnevuIeSqFSxE18ScMJWjPz7MQAUTVsiGT6EEAlHUwH+IkO
	DUuwSg17EIKevipD7PzL/fho380vZC+5MXKmjWV45jLu/e/x83bFyeo9D7uQC0D7UFg=
X-Gm-Gg: AZFdTZfTV6jLGLxSZSEoInBqojJAEUqjpAQhcAk0NhkomgAV42OxfqTJpkIlgbAX527
	fM9gfCINGLsxMv3SKM+TLcE2wFoQONbaPxQs3XwAcL6cl2qKRYTvmqdTm9sb/uQWymUdMeGHdRS
	fQMCBDuiyrIrMgE6C+v2sVgnG/P91qTh+lN2d49Fa0gzXhudnl0YB2xNNyMJE4GpKt5AiTPwU5W
	0a5VJuGaK/JHWZQNFkg9DblUNWYYiFO7VKfH8gNLTp8A0Ib3kK3a575Jr71XycsUahv4JGCiLNo
	l/2s65P7voh/QrCWm6KXBC3d2jv2qaZxII6zAFvAUDOgGYyijfx7nahYjbGEpyAM0bcBlPXcYds
	s18RrzofWonC8prje10QYM3GojyXRTZ2VZUAnHVehgOprr0JQZN81jcmA8E9PKdvsQ4uOvXLMzW
	AnKRU5EHStYMnXvp+pLmOAOZ26onk1yLfiHRElacfto40JzMrdgpCdENph6vGgz4/jaXYyNOotd
	lssfh2/zbxRjlP9Bn8WxTzmBeoOkqUX84DZ8/zgoT1hQ7dzHe4QjHPjbgZ26QFVBxp2KM3Ezcam
	RJbl2uYMbg9iAlQX9GHFPpt+rZzJ27KSLvy18Ro9+yI8a2bzA5trlbG/68ghGq1ekjZ5YpOq+28
	qz6LJGBY=
X-Received: by 2002:a05:620a:2310:20b0:94a:ffb:6efe with SMTP id af79cd13be357-94a0ffb70bcmr2642499985a.65.1796132837357;
        Tue, 01 Dec 2026 05:47:17 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34a8d3sm2842980885a.10.2026.12.01.05.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:47:16 -0800 (PST)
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
Subject: Re: [PATCH 01/32] mm/shmem: count only the swapped pages in the
 requested range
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
In-Reply-To: <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:47:14 -0500
Message-Id: <179613283474.412063.4571680469394441258.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> shmem_partial_swap_usage() counts whole swap entries even when only part
> of an entry falls within the requested range. Further, when a walk
> starts inside a large entry, xas_pause() can resume beyond its end and
> skip subsequent entries.
> 
> Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
> smaps_rollup, especially for private writable mappings where the
> function can be called once per empty PTE, but we can also undercount
> it.
> 
> Let's fix it by clamping each entry to the remaining range and advancing
> "start" to avoid counting pages twice, and by using xas_set() to resume
> at the first uncounted index after cond_resched_rcu().
> 
> This has low urgency, as it only affects the "Swap" statistics in
> /proc/<pid>/smaps and smaps_rollup. No need to CC stable.
> 
> Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


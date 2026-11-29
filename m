Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984177;
	b=rlLxX6O8ZjlGI0r9x18Sd9SxCAR9mKOAK0Atzj1eIMMAWfgawgkQO/BUOiOoCyiKYlR4
	 bpHF5/e9BA3URvHMcSDWHM8fSEGMMuHyI3HvVmUhSvu+encQbwhb/2KTc0z30fpqeSN0V
	 mFrscKUk0yVtFMvJnj1tTyYRIuCQ5910N3q+2PDFN7/B+Pdsc8Iw8ygv+zndz/oAlhcnG
	 CJQFmIaY1YvGUHmJCK1ci8qw7sAvA6lrqDAQzV4lq2Yj8z6MXIQlM76ErQruZSvqYiQBn
	 UvutqyhA35ycxbj+VBqDtVatJ4BltTMDMG5XQBiP4GJOnnCbocEXTbDlPStkpMGO/JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
	b=VZqMAQQC0AfKhBtQOhVpmyOQRXEJVol6ZpswE8NA8qjRwzATnHS+YwokhMwztUXu3xHQ
	 Ys+5g/HR6o9yRorTR09om+SPYfB31K7VY+RHR65r14vrQKFkFvQC+Ej8GPIh1ORSR2LJA
	 o8dJL1V9NDRljD+MzEYEvPxkrdqQSsgWklVJWZaVn08suRkeFTBms4mJ7FTti/H39B36S
	 1zhwlCpPlbZXBx8Oo1fMyq6wllyPT2SfBFTmgZ95upgwqqF7tc1+A4M2dB4ZSyXjIkm+i
	 eHbWGtjGheL7tTFyn6bbYXE2W2qSWJ2/UcwCJwF4pS1K+jEwopEbeQXx7f2oqeD3OLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z58pQDRb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFAF606A327
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 20:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFAF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z58pQDRb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a358881793so5120876f8f.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 12:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984176; x=1796588976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
        b=Z58pQDRbARREsUCu+3K4zrj9lGqfF4smcbj8+MQTHmq/zBm+ZPM2QhsvS1jeGq/tnf
         J6FPyLlrwJtSkGT4xY4U6XhSxjTDrM2tTkZtC3LpwgPTDwzS5yB6ivyzvFOwk2FD4ijT
         WD4Q8rlw+4lgA49/xHmrI5iKedue4texHT0VowNglixMa5H6nYerH6MqcjeMV2W8tEsq
         wKWMos6+2fEHZU+6S1FfOm9yj0IJBT5I+m5ZoQUxTaMStSGXu2jRLT4UDabLKECV5Z4M
         gAPVQkDjRZBEWY/Z7cdZqa5d+MbNeFExkfI8hgdigho8WUePm9yJuaj88ZheRhUU0xIf
         yN4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984176; x=1796588976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
        b=coqigarw0opvGyRJIElB6lIPD6OfxNWiJ/Hed0P62zOTZiMVBxvug84DiU5Cbw5keE
         36MwDAG3yphpF5WaGRjeNTMYoXoSDdoQqji21zOhZWUm1mV41IfQDuCe9CeHggEe7VuN
         eHquJjWI1AGUiJyHD/cKnV2F6N0yAlQDUcK0CSylQwtffufIp7WW2H+z365Q/24+R5mC
         uTrcn6IIprVAmyPuW83xuorDWsnitWdWfO6NpXWvZXnx5IPDenxbGCK4O5vJuyxsqJRv
         MQBnb2T203ebRA9lxWka9+wSjucaAF77VaK5ikSjaP9Se6Z6RLrhlN9zWnuntHUO/kN4
         bMOg==
X-Forwarded-Encrypted: i=1; AL+hErHwd3xzpQDyXTFYbDmUbuth+S9EhAdRpmnHP66G3E/QyuMWnpIfxgm/fbvrnXbw0NZVhmhqGXa+TtXN8hUr@vger.kernel.org
X-Gm-Message-State: APuU4Z+ci/FLB9ydHuf7PsFIhlEB4I/jsGF3JhHzzAeZRJbfdwrNHYK7
	rzbK0QcJHDHeJrKGdIX6Rws6Vt3A4bhhVbO2U61l3QAgHtsJ2C7zXvDe
X-Gm-Gg: AZFdTZfi+mh+NUDj1bQaT8nW/YaVEmvkyQzFZEI54NJmTiyxaCNCUBDRO3F2b9Iy7fq
	PSwSCBEl8jU0laBmBHJkJaYABsU+nYxA1HUSlm7vN6DE9/iyR1WoK+r163fCk2+jp+z+LULKSyw
	SlpTonj8EGBL7SqXrOStvHe6yiFmBWVrZsTKfxRbshkT4go/Iu0pqtQZkJBf5OkSdObh9OUxf+r
	2aXyUBWI2GCOmbCHr+MmZGZ7wfWzhyXfeuP620gOce0oNq3qGmgbr3X5Tu3Ua8ZJ+kuzl1LkhtV
	ebopW/rMmQur/uLjJoUxU03sqYWRWANp4H749XtA2NCjPXrG00etBQW0CdN1NxD+//+wGuOyT7r
	6pNab1tCjOOS4SvxNuBrWhNZ4xOyXEAm62qHTbaqblh395Hl3epoSJKZwmzGwTUlCPQL8kcdElR
	x0G7vKYtouNEEEPU0uGqywLXDe+rrLX++FBqVBAFZi/QF7ZmLDl2gyOl0/S/B0nEC/Gt121y8T+
	d85cib7+1F2p7aXJTbjS76dKuZ+RajdaTAdT3vtjHwbjFlMj1SZ5E3tY21N95RuHvKCktP+YC4R
	fqhNFZtIc2Xj7njvJ9s7e33h
X-Received: by 2002:a05:6000:481c:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4abb6d04fbdmr57320250f8f.45.1795984175656;
        Sun, 29 Nov 2026 12:29:35 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm56593387f8f.34.2026.11.29.12.29.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:29:34 -0800 (PST)
Message-ID: <834f8d8e-902f-433d-8cae-bc543fb2a457@gmail.com>
Date: Sun, 29 Nov 2026 21:29:29 +0100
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
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

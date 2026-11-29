Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985911;
	b=fRNHnbRFcaEtdcUbu7PtEtPkznnHBfARHQct5mDp3JYX4g3kaA1wohDMQKQZBTOvJR9F
	 tyjCRr1V6YjsODVSl2mk5gwXn3meGJ8hWdmloblXn0UTxZL26g1c22Kmpdqigop506aIT
	 2WXP0z+pNWAVSqhP87+wdgguXZbZ0kYRzloYwxQ1Fve2h0MDmTQHmWsktuZoB7RIpUZrs
	 VjznsuliyJ4kGxGjDK4eXFpXz7yGbnhg5IX7Y2Ihb1moJlPFEzqGFJfD7cWxwjPMt0yyr
	 7fUp3y+BTB1qUpFNAIUGUIsL2haofRpd0Enwya/wop3V3MHW0NSPQYBQvmTrHF/0WHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
	b=Y+kItycUf7jnz0aa46utdJLLgBQFKk/9oC/xZ1r0cxiJZ+Pgzi48fDq0U00sdh97DDs7
	 11I9vSWrtrWiX5A24Jy7VT7PsTU7zZnI+7toMU5M4FbQkHs9/kOHESbH1hLUZJmOnUtxW
	 nFZRlBxKPEZfEvmWVy5qzXcr5Z/EIP1HC1TUsVFthRRU4mVt7IAlmTLHcZs6GzYnA391L
	 mXf988Qv0XVrpnwHVOBTWRUJ4GBq8WnbqdSrrpg0gqLR4bWF4rFADk4YEHyXy7LjBTcBw
	 4pxoj+qzIoQWhcw7tIP+hEMXdD1gt8vDvV8bOaRWc6fjaGDXgzMwuPn0TMNfVu9+sLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmJ+4CZF;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E5C606A327
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 20:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E5C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmJ+4CZF
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso357582f8f.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 12:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985910; x=1796590710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
        b=mmJ+4CZF1p28FSjbt6fClUvWUjjPMLgt9HmLl6sHfpnrdx13GYHJ0Nx8d/dGUFMZ3m
         TzZJH6V/5oIAnnwXh0RI0/RUEv3KqokdZJuyHfoPAaQsGtAfaW8zCQQUuri9fcVG4hDF
         La1GfkTCJM9srP6Vb2thmjNwi8Oh0PdpCHXHJL907y3l6nquLdFkZYCORVyXxIBXVd0B
         k6Ej+7qmd3zuesI/fcxU/EEeSkRNxm4/nE3yyxhuq8Zxv++breQZ+Nf9gMYuaenk6TDV
         9X6Wu65RyXENrKpHqmx6ytmuO4MprJnrtXYRGrlA0jkHUjEFrp3iwR4ceY9ikrubI+0C
         9CGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985910; x=1796590710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
        b=GETAHiOm51yCqv3U2A3h84cpP/thuF7QQZo+P1u/RP9rVgz3B2oMAxpQgFZK9NS/HC
         7/OIx5SOxcipc0gBceI90ZjGZniStsEN/K1PmdJKnayniTm2r9/RMm/MKjFCveoD2OMm
         UXTlkcPpx58BKK1VC0kvzlJV42Pd6Uo8jsD1kp8rIvU7xhZuGGdIeogscYugnbRvTcp7
         pO1vb54busdhM3glYXDpH77se4bZYTeWHaEiMrLR6vW2VOlsSIDLrwgbWV4icOGGbknQ
         wrNi8S+yCQ0zERPLzG59bKj2xG8wkrkwx4rausQIYwxnFOBg3EUPc+XplSRj+rWv6q98
         O9yw==
X-Forwarded-Encrypted: i=1; AL+hErEy2NRy2eK5dJJU+hUV6f/R3gDQMHOZFSpe7xQnEoiQNgns5L0X+rBtlQ92aA9nbNkMnVgxaI8M9s4PYB/+@vger.kernel.org
X-Gm-Message-State: APuU4Z8nSstILysOCpJQXRj8h/HiCNsqmUg+Mv7XmyeCb62ZCvoxLtgj
	UeLLwG/zPz+e8IkZesdXb2lyRYpRiOlz5Tb7gWtoGDKb4DOZXEZs/pu6
X-Gm-Gg: AZFdTZd7aoJSQR2bo03vTTpxKaB1K83mQpioXGM5OlN+IVQ9m/t1L4TFEOV++SiejEX
	e0DxVSNCzdpyW4KB5gW1KGQucoHUw1csyRpdo2clZEic6iyrNfzIm5OMKDkRdmhoa+lQnyA5GxF
	nTk2vrPDB/4+hYnvJstmn/lyJvHuXZkMrG6VeABjeB+CrYzqtJ4CVgfkhP+o7442W4Py6cyENM+
	TxdFEuG+3fnmULE9rkFcmC2Etup9eYcpDF1xX0Quk471gxIQn54nJdXcRuYno1U4OgRy4ulTAdJ
	Uawxaph4nr/K2VQcgYN9ZEyxIJURHh6ubUnW5QAJYqWXA9BTbVijQ7SFze1VBQu/Sg6YRsWa7uF
	LArVE/pTc5t5mEs7cBCSScW7DoRYo8DwWoO3r8LPpwTZzoqMfEiLfuo8sXoWmvQn7Da/KefKLGP
	jdFLYZJSdhsbI0bEVVIeAge21nC2Ef/Dy+icwFJXlJDL9U81v3D8SdISC3nXvEvaB3rVEK4VEWj
	EiTIWRexdKLvEjG+WFMfv9lzhlTVHrpUSkXB8xBR3wgV0Q3OzjKTJ0oqRdI28A6p/71XYkTAimm
	9CH/tI35eLECvZf3A38S94qg
X-Received: by 2002:a5d:5f52:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4b9384f26cemr29868229f8f.49.1795985909477;
        Sun, 29 Nov 2026 12:58:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm61751180f8f.52.2026.11.29.12.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:58:28 -0800 (PST)
Message-ID: <3593414a-266e-452d-9725-f7699f6976e3@gmail.com>
Date: Sun, 29 Nov 2026 21:58:25 +0100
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
Subject: Re: [PATCH 18/32] mm: consistently check MMF_UNSTABLE when populating
 in CoW mappings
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
 <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> The OOM reaper and process_mrelease() zap private mappings of a target
> MM, including CoW'ed anonymous folios. Re-populating these page table
> entries is bad: it will look like a memory corruption to anybody still
> accessing the MM. For example, a read fault could map a pagecache folio
> where the process previously mapped a CoW'ed anon folio.
> 
> We must consistently disallow populating page table entries in CoW
> mappings if MMF_UNSTABLE is set, and we must check under the page table
> lock.
> 
> We are still missing checks when populating empty page table entries
> in CoW mappings in:
> - filemap_map_pages() (fault-around)
> - do_set_pmd() (fault-around, MADV_COLLAPSE)
> - the vmf_insert_*() helpers (fs DAX, drivers)
> - UFFDIO_COPY, UFFDIO_ZEROPAGE, UFFDIO_CONTINUE and UFFDIO_MOVE
> 
> Let's fix it by adding these checks. To avoid duplicating code, add
> vma_may_populate_pgtable() and document it properly. Also extend the
> documentation of check_stable_address_space().
> 
> Also fix the check in finish_fault(), which must really happen under the
> page table lock to handle races with the OOM reaping correctly.
> 
> After reaping, populating page table entries in CoW mappings now
> consistently fails (e.g., with SIGBUS or -EFAULT).
> 
> At some point we should probably consistently just use
> vma_may_populate_pgtable() when populating; also, we can think about
> checking for the existence of an anon_vma instead of checking for CoW
> mappings. We should also make __oom_reap_task_mm() check for
> vma_is_cow_mapping() instead.
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

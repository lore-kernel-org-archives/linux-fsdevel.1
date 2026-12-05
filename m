Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472920;
	b=KME0ZvBeKay37xE0wj4HSagTJNSnSoaZ/iktQ+in8xw3qcrsX6BuHKzR8Z0cS2o7y7tP
	 f0UAE7Hoj4oc5/XootaaV5ThwPp5/iKD5+taM3KWGono0MOOHYbSuFxxkp/Vn8VNlap/0
	 w2sjWQCzy/kGeYBSh/TBSEqYd1/lKqeakv4crzbOs8crnTc3hS4DCi2K4Il/0xd37tkDS
	 E81gAQ1NtSl6WQ9lH3FA44yjbAaRCP8ChqXkzkDpZfJWzKcPc32qm8tTi/TpMMAR5xVUm
	 emUz71fxcW+OnfjrWSUxGGZeURoXDgXDJq/rTY5Un+40s2R7fzBmr3iJ8Rfs1saGiUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jbMVXLvwYKnhuWKZxe+kf+aMdugxjeFDaDgYMazM17I=;
	b=RNU8F2PczLeHG6c+tvpHRmYf665WZhbsxrmghlSMEcNcBEELjiaReKwhSRnGjpklmhKl
	 ITxa2fcyQq+1tZ100Kjcl0+PvZHvF5iNQWmyf0Mre+cACTjcUxvCR+Kyb3zGhqxwZQ2XT
	 82qNH1YyOjhqw7niXxuhF5I44gk0lClG7TuS5nb67tHInIwCyFE6Q2gbxN8gZ3SIQRBJB
	 9b/YKHmYhAImXacqeK7TmW+v9A+k7zPNMzY8a16yyE7hhfS7/lyRm5f2I0kL5dtA+N1Jj
	 7doDFkoWqQ6FuZn99Hr12jZSg8zek/v3AUzGJn4Xc3U7agdbM/yPrM0gsysP5LZDRng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItzA13Ia;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E16606A332
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 12:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E16606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItzA13Ia
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso16893905e9.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 04:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472918; x=1797077718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jbMVXLvwYKnhuWKZxe+kf+aMdugxjeFDaDgYMazM17I=;
        b=ItzA13Ia08Bw/W9IUsfSm6ad7oZsQbk1MSxtd8fX8XUCF9AhOLxrFxUtKz1dVgu3oy
         gWczA1n0qsvWGBlkTNHgO2npk5aM07OhSd7lZDqoFIsubVcKSH3Dm0owJoyCEgQKWirL
         Negyjld4v1+C6IzSJ5Qbgs4EGR5qO6PvGMNop31DmcyWKCvFzELa3W6+HHzWS13WmT6G
         +pSCyMhetKmkYlqCttdpmhdbGSgIfDGv9os309qZs1usxixxSMRIVnFpXCUmcd6FZgQW
         YetuAHlqFhqf2ya1rRFJt9KYlOiy0M5ZgdaJVwS8kgkZEnXlR9mDToKpJEuDL+fcB8Lb
         Tw8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472918; x=1797077718;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jbMVXLvwYKnhuWKZxe+kf+aMdugxjeFDaDgYMazM17I=;
        b=vk96Q33MjNL6Uo62muxeitLVFXYdXX5hDHPp/GL1I2hKtiJPqYpQV/uMV1jHg71BC9
         9QjrZEiMC4755k+Ohc504d5neRi8emWF1tkVEfzHjZi5NWoXXmnCHdJ0GC/hme00ksT+
         mhKwZboRSGDjn0H0XeehLqSuSxvUz6HuiBp4Tq6Gk5iHz28UfDAIQOT2eMjQC4earp1I
         6V/ofFDQi0/kElge3Q2YilQ2iwVgIVW7F6J+OFjsiI1sClvKRv8YRoM9awaFO5VG+O8s
         Hf3unJ6aFyAZRfEBcRbzoNQiFqZJSG20etY5yDj3o7QxFVYxjmAwSqrJrte4piiWkyNx
         LyKg==
X-Forwarded-Encrypted: i=1; AL+hErH2DIFjOKZ1TJ9BUlKcp70lSmNwTrxdM6tpMVEFVhii3isTQcY/e+/6vMrrWb6qfqqTQoMneA7H5KqfCDnk@vger.kernel.org
X-Gm-Message-State: APuU4Z8DljGeU1Gw2WczGsBfEGIxJ/NCPjfVyLrQyCjeAMlnow//GlTe
	JrahHEqQ0hlm8wNIYvPtbdXZfigLavtwq680rz7TdOq7G0BsFbdNikkc
X-Gm-Gg: AZFdTZcWLVnupCD19pgAtQptWRBUWZebaL84LnF7yKakujc/ixzkZFiESXzj1y5tdEU
	j8LYHurHcrB2u4MN74tLrUAS+1flFiE0dF8K0rySuXfwN6brNauYnKiaNyzPpojwKxV0Byxrnnp
	8dXhheOsRk8B8uYRMoDYi2WilFMq4x3j7hvKYNyWQ44LEoM659X8oaz70ow3d6x4QIqMm911aqu
	3wJieMQ3nyPpzQM1bTE8TrD+ptrJx2BvcAAk6yXTFwHIge0oy9jYSlgnADX7sfwf1cgNyqtJG54
	QKowV4H1zlg5qeP51uaE8hTNXYPJMXT7BD6jjlZRiZc23u/D9qcIrvAW5xfDqwzNIHnlrdsqAJ8
	A+18rxixo4eAivPrnN7d0i2SRQmbNjVC4VAypy1oNFPFGmiyWmqw3U/HlvA6A4tpLHp4WXAg/nj
	zl6RL/xpmVNjcBhvqVhpGDoZi5ixixybd2HsWhPXKya6EZS7pFR848oZ6WEwfu/MlkQUJRanIqM
	UKt/akZCx/fBcSYhrtHL/sijgTLHprzw4q11g9hzvJuW7N5CyYv+ORC0eZdGGRXi5FWTmoAKeKC
	CnVttOjJAKKOmXknuIjL0UhhrJYOdbQZMRFGvNlhdd+3Bfcy4uGZcio=
X-Received: by 2002:a05:600c:314a:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bbeb6ecd1emr86426595e9.3.1796472917530;
        Sat, 05 Dec 2026 04:15:17 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm10020067f8f.14.2026.12.05.04.15.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 04:15:17 -0800 (PST)
Message-ID: <63224c35-36b9-4f9a-8918-c34d6631770a@gmail.com>
Date: Sat, 5 Dec 2026 13:15:13 +0100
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
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 34/35] mm/hugetlb_cgroup: charge faults to mm->owner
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
Content-Language: en-US
In-Reply-To: <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> We can bypass hugetlb cgroup limits when a kernel thread faults in
> hugetlb pages for a user process: __hugetlb_cgroup_charge_cgroup()
> charges the hugetlb cgroup of current, and kernel threads usually live
> in the root cgroup, which has no limit.
> 
> For example, a KVM's async page fault repeats a fault of a vCPU that
> just failed at the limit in a kworker, which then charges the root
> cgroup:
> 
>     vCPU thread                     kworker
>     ===========                     =======
>     __kvm_mmu_faultin_pfn()
>       hva_to_pfn(), FOLL_NOWAIT
>         hugetlb_alloc_folio()
>           charge fails
>         KVM_PFN_ERR_NEEDS_IO
>       kvm_setup_async_pf()
>                                     async_pf_execute()
>                                       get_user_pages_remote()
>                                         hugetlb_alloc_folio()
>                                           charges the root
> 
> Let's fix it by charging the hugetlb cgroup of mm->owner whenever we
> allocate or reserve for an mm, like memcg does. If we don't allocate for
> a specific mm, we use current->mm, again like memcg. Unlike memcg, which
> falls back to the root cgroup, we fail the charge if the mm has no owner
> (anymore), as we would otherwise bypass the limits again. As mm->owner
> depends on CONFIG_MEMCG, nothing changes without it.
> 
> This changes the charged hugetlb cgroup in these scenarios:
> 
>  (1) Kernel threads that fault on a user mm, such as KVM async page
>      faults, kvm_xen_set_evtchn() in the irqfd work item and
>      iommu_sva_handle_mm(), now charge the cgroup of mm->owner instead
>      of the root cgroup.
>  (2) vhost kthread workers, which join the cgroups of the task that
>      created them, now charge the cgroup of mm->owner.
>  (3) With cgroup v1, threads of a process that are in different hugetlb
>      cgroups now all charge the cgroup of mm->owner.
>  (4) Processes that fault on the mm of another process, such as a
>      userfaultfd monitor (UFFDIO_COPY) or remote GUP through ptrace,
>      /proc/pid/mem or process_vm_writev(), now charge the cgroup of the
>      target's mm->owner instead of their own cgroup.
> 
> ... which should just be the right thing to do.
> 
> This has low urgency, as it only affects hugetlb cgroup limits. Let's
> not CC stable, as this might not be particularly easy to backport.
> 
> Fixes: 6d76dcf40405 ("hugetlb/cgroup: add charge/uncharge routines for hugetlb cgroup")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382765;
	b=IvSmWozqs0cawGRRE3nOC6TWMfCbU++EDEed8/Dca8+Eojk9jLKAAV6kO5fWmUkMgT8B
	 65paoBUVmPGDBm7QUOhCcixnRdkcbYW1PmnFgwOy7ceFXHEZVFyKZAUp/EEhzpdAZ4+bX
	 NOryebJ0T3Y0XibOyQm9ETxfyH4Ubihd19aMVeLEdQkb3pdZe6GdEuElxXo4/6Af1+r6g
	 B4ry/3avFwkIrZ3g9kM0UzPlUqRBBZWYmxPtZLC1M7fy2MEqgV6ab7OHVe1xsrU3YBsqr
	 De9eBAoKt1vA1bZrxGClMvGjHDlEAsAAU8L1BFl/J43Go9FqYjmwdXcwl6RLZffmP+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GqlC2N9dm1LycpIvzACICLBqGur0RarwP6EZ5tx6mW8=;
	b=tLh0i5Lxo1JWh9pNo6xACX80c7F3qX4YCwRuwbnukYeBudPivl98a23WT+R4B6zx+78v
	 4p5UWH4mPpv3QY61GPhknhpU2Ev/VRLS9DysFK//e5ItgVT2U5tLy9jVpUyQTletF1/Jt
	 JyOb/yNs5YDI+vzNDOYqBKQc8Ru9veF1p0B5zD9otJ7lnSCIHQ3uaLNgcug3bMwrTmN7C
	 u4qeZQ5poisbOLXUT8HsMfxPloB3TmqI5hbKFBdHJKrvpWV1lH/U3seq50quWcHICUqNA
	 +q98Sq0CXNmy9kD4VkyGzfkviudZshZb2RyCKv/lvuYpqDEfQ7oeu8cvS5Hc2/X/7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMqxcEl5;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBDB606A338
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBDB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMqxcEl5
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso656199f8f.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382763; x=1796987563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GqlC2N9dm1LycpIvzACICLBqGur0RarwP6EZ5tx6mW8=;
        b=iMqxcEl5DKTkv9zpT2ZKu+9vvpUu1iLHTqC+KJXv8zh3khV992EeyMiyMWEoaGXDgy
         +1Bhwl8UXuHUmajwbDDcbLdoJP/irdMmIb7zqCQRosZsjsg0U8D6RhG5T04KnTZPKjaz
         tTbC6IRHnZi101EYnNkMteflmV6KetJmLr7QcX9koJpiOVeevFd1kKX4UBdPdKyk8tpa
         9wybLIm8Iwc5BqCU+lZ96jupk1XaeRykvwR/K9ZmIWqKLpHE33ij2owLUf71rPyEyRqx
         DNQjt5utWa2+fqnPtkSJynLEKBqfSfEZkGPNWOIKiksCOoXNsatWWDOAqPvzqvhoe1Ol
         EDhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382763; x=1796987563;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GqlC2N9dm1LycpIvzACICLBqGur0RarwP6EZ5tx6mW8=;
        b=ks71qw/qO7+GfCLYKVBQyAHnedzfvdmGv+2FIu44SgPsTu88z7D/2b2w5EfdPCzLCa
         ZyMZZhoQUEkZ0Uar73hMXdMoUgjniEj6p9FPxer2qqbT1eXoWDGjRtUzjP6+TY4CgKjp
         Qsw+lbMXKdBj2eRV2ICFERgjjFhNu3YK9LRKcLt9aigXxHE4xcskLWsM5gfFyvQZqcRd
         sCBIOwffGtWgMxgRf/pQj72O90BrVoaYdtwTMunNEa73OZJWYRBrvyHpJPkIsrayYex+
         olilZcUi7FvyFwfj6Z4br2W42Y5iKyrlPaVRfiLvBvJZVgvs1XmrEl6zJJcKA7uQeHRC
         1BTg==
X-Forwarded-Encrypted: i=1; AL+hErEEOn2C9YLjGhBs5sbznpV+sXJmRXz2TK3Hng8J94U1dK1KZDmt7EWKA2KpT/8ZoTzx/3OXvl+VYmgMIsa4@vger.kernel.org
X-Gm-Message-State: APuU4Z9GcYr/RVUD4DB2mSGm28e0Quum3bvOATUflVTsjuIUngtbvgBa
	f3d/COWP0Y+Qhi9E+nD9OfJPE430+ZrrjX1Ocip41neRTfOp5peTHfN6
X-Gm-Gg: AZFdTZckW6Qy53xMed1ZG31sWuxSVPEL1emKgXerj2xJA++PVEPHvDiMgkn2IZcTOGH
	5R602dv8vLRHigckxGqX9KvN5CcqqQWMqtcpYkQFg3XmhLAJHHdBW1MkfPXptZvok1F5EVNt/x4
	4f87v3BCw1dcKm53NHEckLO01F3lvuvGNeMYTPE1hnWn53ZWN7My69I/utoejELgTP7I3xjTH6c
	tw9BRqORrch6q3VTB5aMOWdyM4UlKWBwgy3pYUBnVm6G5upI8f+9BO5quOtJWxPbb/NHIy/tLXq
	9PBpYrVeNWAeuzg1kp38mbTns4pLMEMF6nftWpXuXNgJi3jDctGm1huHaOqBcgMGBVcfQ6tMBrd
	/dFeNan4w+hJuk86sQ7QoFzzsYDvpKaGCmR5RH2UmRle3SJc9QaKCL5A/jctu0WaLJwkb3jevmJ
	9JHNQUWrGgQfP6+UhNBlRoSQfFiMidxbrS52FbVsJjbpaQ4pnE94M2+btxK87XGzN81qgp/XwVZ
	gFggqDVw0wAWUs/ts2Oz5TCd/EhjJH+//Qxkv2COizF1i6AQbt/aJ69rnEUHYSenwKGGFjD0hMF
	ETZq7C/jflm6k8TfIJWUF9ohLH1W5g4dtFCfOSO+0rx0FLi9zMArbqc=
X-Received: by 2002:a5d:5d10:0:b0:48e:412:3813 with SMTP id ffacd0b85a97d-4d1e8db7b53mr3779180f8f.20.1796382763108;
        Fri, 04 Dec 2026 03:12:43 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm4669703f8f.23.2026.12.04.03.12.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:12:42 -0800 (PST)
Message-ID: <d9c2a49e-e489-4fc9-8f8a-4b0f90dff98e@gmail.com>
Date: Fri, 4 Dec 2026 12:12:39 +0100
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
Subject: Re: [PATCH v2 19/35] hugetlbfs: recheck the vma range after the lock
 wait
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
 <20261203-hugetlb_fixes_2-v2-19-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-19-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A hole punch or a truncation of a hugetlb file that races with a split
> of a shared vma can lead to a use-after-free read of a page table, and
> to an MMU notifier range with end <= start, which trips a WARN_ON_ONCE()
> in KVM.
> 
> hugetlb_unmap_file_folio() computes the address of the folio in a vma
> and walks the page tables to unmap the folio. As free_pgtables() unlinks
> a vma from the rmap tree before it frees its page tables, i_mmap_rwsem
> does not protect page tables outside of the vma, so walking them can
> result in a use-after-free read.
> 
> The rmap tree walk guarantees that a found vma spans our folio. However,
> when we have to fall back to locking the vma lock first and drop the
> i_mmap_rwsem, we don't check whether that is still the case after we
> acquired the vma lock and the i_mmap_rwsem. The following is then
> possible:
> 
>     hugetlb_unmap_file_folio()          __split_vma(), new_below == 0
>     ==========================          =============================
>     hugetlb_vma_trylock_write() fails
>     i_mmap_unlock_write()
>     down_write(&vma_lock->rw_sema)
>                                         vma_prepare()
>                                           i_mmap_lock_write()
>                                         vma->vm_end = addr
>                                         vma_complete()
>                                           i_mmap_unlock_write()
>     i_mmap_lock_write()
>     vma_lock->vma is not NULL
>     vma_offset_start() >= vma->vm_end
>     vma_offset_end() == vma->vm_end
>     hugetlb_vma_maps_pfn(vma, v_start)
>     unmap_hugepage_range(vma, v_start, v_end)
> 
> Similarly, a split with new_below == 1, where the vma keeps the upper
> part and vm_start and vm_pgoff move up, or shrinking the vma with
> mremap() can leave the vma not covering our folio.
> 
> Let's fix it by checking whether the possibly split vma still spans our
> folio. Add a VM_WARN_ON_ONCE() to highlight the problem that was
> previously missed.
> 
> This has medium urgency, as this is triggerable by unprivileged users.
> 
> Fixes: 40549ba8f8e0 ("hugetlb: use new vma_lock for pmd sharing synchronization")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

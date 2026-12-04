Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383675;
	b=ylBUJIeQdZyyTkfDL+Dxsq3B8GMwWwp0VdjhtnGpZX0HxtG4kjP8JggktXiDUl5m4G0E
	 KW56X3/o7aWP+e401EC/UwqIXbDD3N9Jmki4oUR4TaTSshPtRBkcdlZShMuiJ4vBAd/Fh
	 nwvYhJtnv2wDk1M1WtPMs/n0hTBqbX6E69bmjnVApMLWxFAQiGa3t9o/nj2O+9yS2CL3c
	 jLwHlQBHQVkUE5lzmm11VuGkptNGEyj4oG8b3CZ9o5dz6+XEcj0iyuctcvwIqjdtccH5u
	 26vywkqLGudDUCxrwiQmUxfGsyKJ5F6Qfpvs58fBb4yvCQUiVFcYZH1Agghy/oral9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mdB9S0IkE/VeMkEM5fyxTYSQuei6RSbkFR6gvlNy5Zs=;
	b=z/pFxCPT4a6slAQyK5TAig7gCJpPBfsEvYTNdZMtqFmWqTZ2Be/3Uw9RygVlkJD4+s5X
	 LpXhT15PQ2NaT068tz8gpttjj0UOihFBkActqgtdZ+ysPGFCDpeYTHTy3fESSBBJN3W87
	 JXc3+DjEboLe8y3dJy3Mwxa1t6sCRmg8vLHA1e57QO5jTuDQZ5sBDJWpRO8TRxX6PkYAI
	 +0JJjT58B3s76oRXhB3sc06TOxFd/4V8NmxLECMXbqWQgnp5ExwIJoMULwV5o5magYPov
	 zzp+r4h1+v/gclX8s+Qu9yIkpp42nI1D7ziv7iqZZfvaZzRwkaETH0r1zmClY7s5f7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Ylnojn;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CEA606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CEA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Ylnojn
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so7661385e9.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383674; x=1796988474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mdB9S0IkE/VeMkEM5fyxTYSQuei6RSbkFR6gvlNy5Zs=;
        b=c1Ylnojnry7uFZufVgmOhyAvisDvVGrhlCmJqm/xgqOkIsA5CFH1y3kGs1cVPPd1EL
         4+mztYWhncK7zvfIN1wR41RwGNvOk3VA6Refgm0RS75Q2f6lKPEiKjMTCqztZMsi+Qk5
         t1Qb+VXINBAqvX8qWbrkMGC8fZYqXOeHWG+oyxUFFvGaNN4nE0IgrZt719esLxdsbLRU
         eqjf2Y8CTBlRpXpuv+SNxNVzDLcskUzKtQYZgyljNEJCdrxR6YEngVtXPMRydYYjITDM
         /6AoGWNY/uGVNwMfL+vvZDmhg1Y28RcP94QzIddDocSYEa8kxfJfmnhQkvsPLoInvSJj
         YOKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383674; x=1796988474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdB9S0IkE/VeMkEM5fyxTYSQuei6RSbkFR6gvlNy5Zs=;
        b=zP1GJMfBPRMRaMyfgRhFgDt7S2MghV2tRIiannMLn3SnB32Z/vdzuJl4Nkw5qJ3jbg
         DbLM4bUo4RFNmVe/F2kUmMS2fjzNOTW4MVnZ0ECPQ82SWoL5XvKbD6VNYfAD/YYc3mqL
         rSOoeJG6UUFUS9BgKw5i8Qej3cuW2CYr2cp9gw8JBM6l8pFX0BTRaU7ZyhJlmmf6WrLr
         LkNkWoL3pmGsrbb99ux9gw1weCtTUDhAXiFZFuLLFoTxRJYCzBRw1cvW7w7gJ/uOwRG2
         0laug2SxHww5n4F7rYhM6kI5vHVr5/mEHs/VF9XzhMuAjRq/b5J8yJadpo5GDv0m5r+4
         zUuQ==
X-Forwarded-Encrypted: i=1; AL+hErETeohBftbhG50VcQH3+7zHFUtQvh5QOgr4DZnr9PBWPWIL+/EppZs9XEKnZ6lgJg1FtsoWD+rlpI2nqCLA@vger.kernel.org
X-Gm-Message-State: APuU4Z+pNpNntiJ4olIlwqv20PEATcTU320QG5Eb1MbVWl8KCZCNXxqh
	UqAtvq4oIOQCVa9xJLaqIxliQnN2RLnfp2D+ZlVvU5rO3+P+uZmO3jdK
X-Gm-Gg: AZFdTZeeBkw9Vt2F89prfGM/yVjfmc0Dc+27AJv5BpL/NvraSf9cQoVSEJZIdq2Udfm
	L7ONPgL/r9phDwuuj62RQph4sUA5vVkFIGWUxU8AQgt4PqT+UaKBrRe67ox/B9u9gKcuboeTrFa
	xwPXFGLPNN1z68/bOBCUCQJwsrV/RGUJwVwrKQXYjdi0JFrUps/wI270aAZa2JarXe5M81sFo4J
	KB3uQeL5XxjSzVgPJqbhmqWynZ43Jj2tmSMKv5c87dLjBFXoHZaAu2LPiaZMbtxN/kocJw/pfTH
	w0h3PVWPEzIK3w6e0Wo4Osy8RYzIYCl7tfe2JxvUiAUmuvE4C1MTnXcr4jaKcvQLAd/qh1LgzJ8
	cD6WnF0akDkFuGG/Py4fWnMB1EcKPuoL2VRHdYHu5bToP4TEne+2lB8jcF/ahGrZlUS9DvmZf5h
	Qs4HVZNCaVSxvJAJM2tYF5+X7ggU9e79mdUFX3MGkvZ/3YBCjny9+yO0bNXYWIudPGj1YAxerwI
	1KddLcTJEvqY7sPD4L0IgvdJTPW3JMSdqkAHXD3ByPftoOAvygoZ11M3HSlsaeGhurqsYVuqIIG
	g1fBNmijTiqf9UOdjiRHpfmZZYJrFY+/vVxnN1g5HMY7vaMGhL4Uzq8=
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr34398915e9.2.1796383673950;
        Fri, 04 Dec 2026 03:27:53 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm141132935e9.15.2026.12.04.03.27.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:27:53 -0800 (PST)
Message-ID: <7a4cbbf5-f12b-4f3f-a555-9721aa1ae00d@gmail.com>
Date: Fri, 4 Dec 2026 12:27:50 +0100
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
Subject: Re: [PATCH v2 24/35] hugetlbfs: seal SHM_HUGETLB files against growth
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
 <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The size of a SysV shared memory segment is fixed at shmget(), and
> do_shmat() relies on that by mapping i_size bytes of the backing file.
> 
> However, with SHM_HUGETLB, the hugetlbfs file can be grown through an
> fd obtained from /proc/<pid>/map_files with ftruncate() or fallocate().
> Also, remap_file_pages() with a pgoff beyond the segment can grow it,
> because hugetlbfs_file_mmap() grows the file to the end of a writable
> mapping:
> 
>     shmget(key, 4M, SHM_HUGETLB)            i_size = 4M
>     addr = shmat(id, NULL, 0)
>     remap_file_pages(addr, 2M, 0, 6M >> PAGE_SHIFT, 0)
>                                             i_size = 8M
>     shmat(id, NULL, 0)                      maps 8M
> 
> Later calls to shmat() will map the bigger size.
> 
> Using /proc/<pid>/map_files requires CAP_CHECKPOINT_RESTORE, but
> remap_file_pages() does not require any privileges, so we focus on the
> latter.
> 
> Let's fix it by setting F_SEAL_GROW on the inode when creating it for a
> segment. remap_file_pages() beyond the segment still succeeds, like for
> shmem segments, but accessing pages there now correctly results in
> SIGBUS.
> 
> This has low urgency, and likely nobody ever ran into this in practice.
> Let's not CC stable.
> 
> Fixes: c8d78c1823f4 ("mm: replace remap_file_pages() syscall with emulation")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

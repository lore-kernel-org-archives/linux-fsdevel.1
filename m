Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384470;
	b=o1IP2tJQFeHijpr5yM3A+YvItp6NVHvqBSYhRmBENeF69/yepIkJDStWcL8roq53nOZ3
	 2pEsnRYnKYXBlTw3VePzCupEPZEV2UjqCKVK3rczYm40hJnlfl3gArsa9dAqYd0SA9AJK
	 ZoaPqwfviIoM8j02frN/MuPglPQ8dkFIad28Ofsu75bCr221Otsa5gJkWPGCLZ9CsoETp
	 zQTZhk/CC2PoEp1PoqP7Bnyh0ImmV7yE9WpCMeyFWAJbn2llTLdns924oMOdLNzvT0n50
	 3RcSZWncOsl6zivnqnBwW+P8/dOSR8cNeCl87kTKQD1xr+1bckeJIus9T1r8EYOX9BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hNLBJhp8o/m3dUKts4p9OvFI19NmtVc78TKZK0mEorA=;
	b=lMqcVD7wbNOqEHdgDawo2FVjHX4jNVX3cdXh0mrfHdz7UXhUzNIuUVkqqc0PXnt658Sm
	 FH5DeyxN7066Rd1V50vZLNjKDOC9vBEXdqMF53WfQvaEJSyQs6mRmKbJDdNRXzM6SEZtr
	 b/rr1S2e+BLbjGFGBw/7PhPcVPXvtnAnpx+AZFyJRLrxmW+YYdCM7j6ZSjtOgqv1dXuZq
	 INKp6EtgM0nF5dgitm1sI7wpToRsEe1gADpMKU3TnogFbpyXX+ks1kjCE+Dihp9jmlp2J
	 IHy2hhVqM4PjJ0a/KGKd2HfESM98pO3jQHsUT+GujpJR4YOo7yklumzEgEknTOYP3Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdAQhQ4i;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819D1606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdAQhQ4i
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so5517525e9.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384469; x=1796989269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hNLBJhp8o/m3dUKts4p9OvFI19NmtVc78TKZK0mEorA=;
        b=CdAQhQ4i3TlxKbQTS6QdqRVMKf68XqSGRzku8Hss7HxtOMRqADsTSuyiOC85Pvaujf
         b3jEteWXICCDzHJ2TqEhAUD0pPCXKLLsygGOcZjP4MeIdr+0zr0tJ0I9FyDKwBlgFeI3
         uTxylclwrBLl5uqBcux33uXcJwvvCCa74lRGFhy4DDXpioQRtO8AWof9Bfv3Fqqmmtk2
         NIYpsn2E3NV+3kDQYDbeqVQBEGkSRvNvFJw0XMUNRoyFJ7nGvBlDPTNXr62elSjjFble
         y02OyMWBGrU2wRYXqOC1Et7QDfRTlxqvY+H+zJ3qD3DXOFNGMxs5tQg4n+XMpqE8IOC9
         2gbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384469; x=1796989269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNLBJhp8o/m3dUKts4p9OvFI19NmtVc78TKZK0mEorA=;
        b=dkMcmyKjYTepsifPyMfWzTdCdKxlr4TIFZj3xcCzwItn0vciUxas5SmICm00C8XPgY
         VYBcc6CYy++BcvnvzFVe6v4Qx65GKvHUGO5xJBkya94TMGLy4y2wKFCWnWh0ozHgz8zj
         eFOq2n2m7MtAMFrpTQeXhEBtkwP6pdE09cSOsmtwYRPC8Aw+3amxFKep94wjPIl5U9wx
         k7jt3ooGeRMN821XFrvQHNn/ICP1kdm5DzfbkgU9HT6kkBC9R0zkGAjbHRq9uttPkFf5
         oFFAKoMtySn0pEPM2lxngTAi7rJi5sB8KmdMOwqOMMgpg7RnSiNf33vudKWiI2hilRWc
         5Dbw==
X-Forwarded-Encrypted: i=1; AL+hErFYhAjMOHYKx6mJDici8c5PI8KHHqXNuv54E23qnVb2BLdiN1lZeEZMSl+pD+Uspj2y1QcZETLVSTA6KE99@vger.kernel.org
X-Gm-Message-State: APuU4Z8iLwj5XigThCva2Bwljjxo8QqOJQoN60Y/ZM+/Y5rtrViBMAvn
	Yug2dd0UUoPiqg4erc1VhiZnfjTnTS6xP6Wu4GiIowLZ6hY6EtUm1zrL
X-Gm-Gg: AZFdTZflsKc6CuiEnQYlNzBTSnV/4wPM1PcOBzDTHsBRXll16PqtPe+ukw/L7Kuca5R
	g6ISvG2UZmGslq0C2AVl52FImbjcBJij94Q1KgN0xqkQApSQzAi6IIAp3AzK7iPzdTAZ/czHLYh
	4A0AR6+rAQS4oBVxQZoSqdbYES5EOA/w3b+MKZyddVZE1Wn8FFBpNm08HntTKXziTD85aJiutnd
	FXwGO4ArnE8qEZEn/0BcyPs024UtjaocyKWSm20v3r97o52qJEFk758OjLfC8v/RAzehBXi/SSL
	9mtNIZE8rexV6U/DTzDe4jLnu3rJtPekJvBOPAd75MJwQjqWpGNPRc4yFs9Aan4VAXeyX8w3AYR
	Jhg0Z8/q8UGy5v+xjK6IiyxUOjayHZwpXr8k/zHytptpqTD19Gx/5Q1IqcSwdHOTsYchmezZZ04
	wRpH1QkLGy61pZ8Ou4GIZAMRGOvKCiz7nYbP11uaB0M0bct8nSOJBmhykwCoAqlnR/Dg1n3vXYP
	y2w/rB2znakMoDF8OwbFm3FbWIVDZfnV0TFZfgL0eGc6rCP49LhxTiPzoGG6seGytbTrLawIw5q
	+UF8uyAig+Sz9mBQo4T2JKaQOIEl/Xyo7SJZN97VTbtW3iMGsrn6OGh80+z/iRFFlHW0VCd+vfy
	N
X-Received: by 2002:a05:600d:82e4:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bbeb8eb938mr32488795e9.21.1796384468867;
        Fri, 04 Dec 2026 03:41:08 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm52439305e9.14.2026.12.04.03.41.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:41:08 -0800 (PST)
Message-ID: <7fee97df-8ea7-4044-a3b8-bda2a59a3b52@gmail.com>
Date: Fri, 4 Dec 2026 12:41:05 +0100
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
Subject: Re: [PATCH v2 29/35] mm/hugetlb: don't share page tables of a VMA
 during mprotect()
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
 <20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When mprotect() of a shared hugetlb mapping races with a hugetlb fault
> in another process that can share the same PMD table, we can end up with
> page table entries that don't match the VMA flags, such as writable ones
> in a PROT_READ mapping or PROT_NONE ones in accessible VMAs.
> 
> huge_pmd_share() takes i_mmap_rwsem and shares a PMD table if the flags
> of the two VMAs match, so while that lock is held the entries in a
> table have to match the flags of its VMA.
> 
> However, mprotect_fixup() stores the new flags without i_mmap_rwsem, and
> only hugetlb_change_protection() takes it. A fault in between shares a
> table that still has the old entries, and the walk then unshares the
> table instead of changing them:
> 
>     process A                        process C
>     VMA is RW, entries are RW        VMA is R, PUD is empty
>     =========================        ======================
>     mprotect_fixup()
>       VMA flags = R
>                                      huge_pmd_share()
>                                        i_mmap_lock_read()
>                                        flags match, take A's table
>                                        i_mmap_unlock_read()
>       hugetlb_change_protection()
>         i_mmap_lock_write()
>         huge_pmd_unshare()
>           clear A's PUD, return 1
>         skip the entries
>                                      VMA is R, entries are RW
> 
> mprotect() changes both the flags and the entries while holding the
> mmap lock in write mode.
> 
> Let's fix it by only sharing the page tables of another VMA if we can
> try-read-lock the mmap lock of its mm. If the trylock fails, we simply
> try the next VMA, or allocate our own page table.
> 
> A trylock is fine, as we hold i_mmap_rwsem, which is usually taken under
> the mmap lock.
> 
> This has medium urgency, as it can result in endless page fault loops if
> mprotect() races with PMD table sharing and we end up with PROT_NONE
> entries in accessible VMAs. If the kernel accesses such memory, for
> example in copy_to_user(), the loop happens in the kernel and the task
> cannot be killed.
> 
> Fixes: 39dde65c9940 ("[PATCH] shared page table for hugetlb page")
> Cc: <stable@vger.kernel.org>
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

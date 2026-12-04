Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384340;
	b=fmUaMNIl+5dw+nszXJO9/2CQ8pJDvm+iKdZgnEpegrLtyHCJqin79KGzlINH/q9y6E7u
	 lKBUAj1jQEDyZC6t/dIPftOvWOo2rpO4SJdfo2DTT2Z/SlV7oeL7nZxL6LAP5rSaFfZ9n
	 P1kZR+8A4/AST5t08PwFF1LZ6SmA5dBz2TyVhUCiJHo3d7dERJnIzqQXLGB7vqNHDq6q3
	 rZLmoGuwPkybnN+HGL81yLD2gv5NdLTR8zmkrr2IQcD9Ycp5P98xbjIZhi72stys8Oogd
	 3P9iqEN5pNcWt0LfQBKbL+nhZjHqiR7wNIO/jmaPnbg3k2RehZJVHxDo/lcRd2jvRQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ebqavk1VZMWoX4gBCvAuoG4GP+rJAyfklSKvXGWamBw=;
	b=3ewJvTdKm4XDG3nFih9heNkboSdVzE9cog33i+oTMCopbEUwTF9dSVEdb7MwMbir9Vwi
	 fwtY094ZNvm83PUt9GMQcknE48cxDyyQh0A0GgCI6Zj0Oa+U3qHmZ48gOgPoz7mHNnBsG
	 xd4kpKl7/ODl3eKkAH91NA5jcPCB5Fhq5pMfpnbBjXen/C+QUdlazakm56sznCFZcki5b
	 /9r8sk/2R5wg3mjtBhlse1OJuoLBGUDlec6iATHgqJolznsISof+Lk72QS+49bOK9cwak
	 jHURsxL8kihWzpX5g3rtfc+bae4bgIsZ8g1UPgNwxljo3JNAhJlqxbY3rPUvrm59pew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykmCZduu;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4E7606A330
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4E7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykmCZduu
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso796116f8f.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384338; x=1796989138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ebqavk1VZMWoX4gBCvAuoG4GP+rJAyfklSKvXGWamBw=;
        b=ykmCZduuyk0UOpGjm0ISNGTCtUoGuCO+11Sml2InAasTdt715vlxkwoktLKTjx94vy
         3OYV7flAwr4K4//HV+kjqRdkNg6cQFiEwif96LjKzL7hkR6+AWezpWdaUrAyLtSPi11T
         HNNXPJ9J1KwGhNZ5vg9c4JEd5HM+BVYys5VK0uWyVrB/2UX42/3PlT0TjYZ3/IvQON8s
         opXh/CoTcZOxuk0OisFNNlLMQpkoBHHELXV2jBsebg1KrMmEYGN3nhYqF63x0UR/B0SV
         PwBGbhQmf3973yT8yuUa7VekMYoATCOQQqBht/44TzHMv4wkMaedz22n1uSkM/OfTTTu
         e3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384338; x=1796989138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ebqavk1VZMWoX4gBCvAuoG4GP+rJAyfklSKvXGWamBw=;
        b=bm65xPwNsoDM+1SJGV3/llPEYkCJFjXFBQPZYqvRdS/dQze8wBTRUIb7CX1iyqAfGo
         3oZcYPIQ/3pYXQyhHnYVTHOdzP9MTSz/GMJhA9vSDZczEzshpw0SKdVpU8UA4tpatFs8
         WelZDZanwQE17OUOo509x4dZU6HDnrqww1dRy1KnVHsRMRfchAcd+Qz8DKxCDk9wqbbn
         WWGUyjfJLAIj6E4aeTMdKxUkwNmnLkRiLgFVfbMYn0eN9B1mC56yRFU/X6tL1f1QXM4x
         F792VPrKO8gcRQYRnq2mPaIFnooBKDBnR923IDi9aYYOY/AtcdK737C+Pp7EE2S6fqbQ
         bxIQ==
X-Forwarded-Encrypted: i=1; AL+hErHfsun+xkB+xwV66VyE+gPXGmavOwJddbMjvylCPL9GJfigINaoRh+iSlmquN85PXKTGK6NCvWhyqD7BiEo@vger.kernel.org
X-Gm-Message-State: APuU4Z+cTMQ16Kvzg+VUAlpjMNjPT0c5uPRW3jh+Js96qt/Qn7qXbXaB
	enDzpiBWlLjoWign7khrpfUkOorqO7zXtWmPsBNsTorakPVTfWdclve1
X-Gm-Gg: AZFdTZemzwiMUB9gokFk616AUuY2K7fYnNuwnqXdA7ZX9nkyGU8oH0s4g3JoERTLp2w
	uT1uzIzE1tt/BxoQJHpH7TL/AH24AojDacjpOrYNuGcGWkzHAkb4hEeeYGR9GD+JenoRALqcmKA
	LFCADxEVi780WtI05sQgFZoB8+pKznKmT2QvqH7M65u4WTHDqEkd+SRpHHPevoenxflg4NTyH07
	ByCHPS7fZ53rTDBDFu4rFVEGuqzKfsVmV+ynHxf2ZN7aVBKtZ/qhZph9KT/nIyg+8qJgU/r28EU
	tDqEFE2a3eaN+poD1eD3MqtoEqrD3rnC7bHpvbQewCYCZdZ4DKW/+/5F6c244brhiFARXk5AgJ+
	zqoLMDvHjeBRn6Ydgq5biAdyF+I2UXb0lJG4CllNMIiqbySDbd34+itu3oa9e4MzEwh49gXR2N2
	Ol4RdBfGvzfCnLt9yne4ik8lzsOaeUltDO6GJ6N7H3YGkPZDqE75pnY5uzk5x2s8XimGoihgxH6
	1pB4O//SH0Ch3kmJfDuvsSLORwu2Y4XjUbi58sREx8E/l5MBJJJEZugOU/BAdn8//kyk5OnVKsg
	NY9r7/YYY0kgxIhrz8x5NYzVlYLq5TigUQbw6eW08ci3j0Vp1iQkVGk=
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr35149925e9.2.1796384337949;
        Fri, 04 Dec 2026 03:38:57 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm161983035e9.14.2026.12.04.03.38.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:38:57 -0800 (PST)
Message-ID: <1a321e6c-eda2-422e-9396-7360cdfb70f2@gmail.com>
Date: Fri, 4 Dec 2026 12:38:54 +0100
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
Subject: Re: [PATCH v2 28/35] mm/migrate: check hugetlb PMD sharing in
 move_pages()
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
 <20261203-hugetlb_fixes_2-v2-28-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-28-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Without MPOL_MF_MOVE_ALL, which requires CAP_SYS_NICE, move_pages(2)
> refuses to migrate folios that might be mapped by other processes.
> 
> However, folio_maybe_mapped_shared() does not check for page table
> sharing. So move_pages(2) with MPOL_MF_MOVE can migrate hugetlb
> folios that other processes map.
> 
> mbind(2) and migrate_pages(2) already handle PMD table sharing since
> commit 73bdf65ea748 ("migrate: hugetlb: check for hugetlb shared PMD in
> node migration"), but we missed move_pages(2).
> 
> Let's fix it by using hugetlb_folio_maybe_mapped_shared() for hugetlb
> folios in move_pages(2). Such folios are now reported with -EACCES in
> the status array.
> 
> Rework the code to have separate checks for hugetlb vs. !hugetlb.
> 
> This has low urgency.
> 
> Fixes: e632a938d914 ("mm: migrate: add hugepage migration code to move_pages()")
> Cc: <stable@vger.kernel.org>
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472936;
	b=MF2VRiNauaMoNiM+t58rb/uY4UgOtzTZltj57nudvMIr35nNRHfsemVfLff/BSTInq1N
	 XH9/bRwR1qsCz4pUMJCh3koR1DYpRN+/JYVHBtobAY4o6K9+jxBRGRjao7CoRFVqESyop
	 MeKFAR59j8PGLpfLQZ1sefUVEiZ6AtseiLMmW8b8+XlVWdo4Geb+gkMZn2amhqwUPdOfM
	 fkIsRDjy1z1N6B6rXIj5OMk4FVZh9lcVHCm0yFHqkwhL57QfPiBlodTdNQkx3AJEInSet
	 ABldoE4BU+ukeXBWo40Ue8gWPl+per9n52uIUk5UV17AQFDh/f9kXOe8JFdgAAs1HDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eLK3Bw1NzOKzIUF0h8AHZZnNbgtzT0hGeZiU/uLFLtE=;
	b=oT8h0NFww0tCApxiUMZA9Cxrpnjgp6gks4i66B4Dpspba9jw7goixRPfVVdfH4V0G80a
	 Gyqi3w9k28+0PgN+qnyu8oSlL2/awAzmd7vYQVe3wOGy0ugpM7WKCZkEfRs+xIfzPnlFn
	 oJ68zrSC+plVHd+6wq2VYssatMVZNMFQq8sSPAKgtLrDbjzrVz4xnobd6voPViW0qRsAD
	 KPqw/wDwZAALQP3dAvdYnICq8J04lW8UqV3Bh+SetzNnoCYQDiWaxipJSlaRCyzH7XFod
	 vC+aHzggdHP3whORrAfOMBYqulTOSuTH/cNRQo+NRiVaLh61PiJLUYMAU6y3UiL0+ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A27ZWf0g;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642C6606A330
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 12:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 642C6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A27ZWf0g
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so17932895e9.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 04:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472934; x=1797077734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eLK3Bw1NzOKzIUF0h8AHZZnNbgtzT0hGeZiU/uLFLtE=;
        b=A27ZWf0g8BtM216MkrTqJEUMNmk3OIY+m/bwoFa5a1LCK/eVnRmia2oXCcRs6X2h7u
         G68pdmy4jFxLHd/CoSPhz79KU112g7jxm969ZQH0tWEGRubjOKUg4fMwzekkBbeAjn+m
         M5s3uQGrlpbHOlk1eiXjSY/AbQaboMTjfAP+u/y+OThU9X2SXvT1LweKit7R8heLE8PD
         2xnbtrWf2qvZoiuzx5ZEZo20OWdhWJqIBzs8zj+FyXZ2bOK86B7MdmTyKKTzzk3OMWc+
         tnV5qmiis4UxETj+LAFJF4c7LfFQ2Zis791V2fIT4ZY4YHXNwXKirEE0ecjRdHqoV5yR
         bygA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472934; x=1797077734;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eLK3Bw1NzOKzIUF0h8AHZZnNbgtzT0hGeZiU/uLFLtE=;
        b=NO5kqrBT+32Ept7LNCCCcjCG4Cky2GWsVp8l+kWkgtHQsmzQess2jRiLBs2o8QsQSe
         B7vd1C5yassdGTpbX1/jYcvrznmT440oQQsgJfGOotdLWY3GWVxs8oQgVOnq86UeKWWT
         Mk1meo7BNx64nA1dJEItLbRcl8pCW2w05hNBjRtUauNHdEw0VdK7dD+m64uvcOTAIKj9
         EFSTVHoq1Z8fUkb65dPWWPW2DyQPZJaLAUG4czNpIw0AAvKMtTzO8N0aqpCg22GOMxsr
         s0evlCy4dRd6TeOvbVjZeIkRG9lr1PWjW/Thq9NxvJRAjix3qCvrqumvI9lNlASQa1G3
         Ig0Q==
X-Forwarded-Encrypted: i=1; AL+hErF5HuddLOy/CyA8u43wRRJWRJKNTg6K0bYx5y1S6YcfA3UtmD4h3BQaim4tnBDuXZwbyTFiuOHPlapb0OAf@vger.kernel.org
X-Gm-Message-State: APuU4Z8PPU8GTlmgOJ0fVOdFf8p0fuz30outRzd9AqHnbWVDukyCM7WZ
	hfKgXO56utXJU444p2UW9cvIUAJdEi3tRfbBlYsd/W5JroPdo0FMCYv5
X-Gm-Gg: AZFdTZeOdxB+NT+OtQkdY370qB9N7LJ6ThBU8PXKz5j+22pt7xALMAWkqDd3k+80Ifj
	U/uHNne8eEkM2pMgWGFA/QhBUv0EMoU1ZRZnhvLbLHm806mLSeo6bHkyOcQB0jQOD8l3s7TMRsJ
	CkOyF6xYf6Jwm1Zyt3S8NC0c4LPWXrHfPMJnUIj0d7GnqaxpJ4/87brU2Jcp2nZX+7UFlVdBts4
	IUbf7dijG5sHfu0dFBfldadcgKxhn9uUIakHEmLrpusxSp2DbfgJKgVJXRlU1HvPm0hFT9Tf7Vt
	LR3T33DjdzUskKpn6LRTKfUbhSiPTrDiIvjZ8Gdo2hn3yBuXaa/Zlw6yJypHc2R9xnpR9K4erbT
	GhI8ZJ7vC5tjPPys0NbPXyUHd7dg0rVie/jX0iwYgBZeSr4bwgTZhEm+yzB26qrxJSxdq1HJAj0
	C/YDMjedquPC4a61s4jHHx0xJZWA98qyW02mcvkl+NaZa20aKuhrYCCDZjWLek0s3V37FDbhU6Z
	N4os+MD4qQFILAqcvxuh+kHKzh99m2Ln5JEtn1YjJZZp8/dkUZs14JU0e9rpv4hNS+pBA/7Mbwf
	azz/jvYDTDCzlZpHksXh99RjcF3h15hYVac3BBfr3by2QZtFs5iNnic=
X-Received: by 2002:a05:600c:a4d:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bbeb8c92b2mr93634795e9.24.1796472933602;
        Sat, 05 Dec 2026 04:15:33 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f8casm130670575e9.9.2026.12.05.04.15.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 04:15:32 -0800 (PST)
Message-ID: <ec66670f-72f8-4f36-96cb-80ad2cbaf960@gmail.com>
Date: Sat, 5 Dec 2026 13:15:29 +0100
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
Subject: Re: [PATCH v2 35/35] mm/hugetlb: resolve protnone faults without a
 uffd bit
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
 <20261203-hugetlb_fixes_2-v2-35-9bbeabb555d2@kernel.org>
Content-Language: en-US
In-Reply-To: <20261203-hugetlb_fixes_2-v2-35-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> hugetlb_fault() only restores the protection of protnone entries that
> have the uffd bit set, assuming that accessible VMAs cannot have other
> protnone entries. If such an entry existed nevertheless, any access to
> it would result in an endless fault loop.
> 
> We are not aware of a way to trigger this: paths that drop the uffd bit
> (fork(), mremap(), unregistering) restore the protection, and
> remove_migration_pte() only drops the uffd bit for writable migration
> entries, which cannot be created from protnone entries.
> 
> Let's be defensive and make any protnone entry in an accessible VMA
> accessible again, unless it is an RWP fault that has to be reported to
> user space, like do_numa_page() does for small folios.
> 
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

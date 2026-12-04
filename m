Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385081;
	b=pp0RNVJCkfMdVwljMSkrM0ygSSRXoYhuhET3hTL+OTSAsy57Oo5ZZhl/FPLFt0JritRF
	 IYHkWmx/18Ztr5Lz9IObByDdhKpjLCwgIQzjfR9Tmw83umGPqn5fRqscAOv4GUiSVrIiE
	 lX01b0iVaIWI1nPzlAhel5Ou7W1qlZllEinemRwmturaWLyFbrKhdweib261/FRg4I+US
	 SLei3098lJiKwMzJB9b0dXwJbfoPKoo/rXeoTo25ImIwWdD0U+EZIapauc7UIKYjntCmJ
	 TSy7+fGrIK5hbgVG3SvPLS/RSBGHAHcvG+ppI85zvyvnvlrTG0KhT9UOPSRMNQoNy6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fzi3W1QG29xwoicRqlho2V1KF2anH/E+2/cMojGG1qo=;
	b=5nV7QdQecBMxtsy6D2+2+JPS+U3NvFj00m8TM95ABPxDebE8CWP4AC1UmK5ipz5SnCG2
	 SGTn+gkwRDFz6lA6Hiyel6XH/sba7bbv7iX57NW9GePINtENn+kZZPpJ2TLgVV6cryfM2
	 yTu+6d7lPs3PBmL+/qLm37rsKOsSi0aQMX8nWj+1xFzx4g8br5Lhtn8H3smPZPvgslcDT
	 oHP/zEjlwiEwzwOre4m1sKQ8gnw43Xk8tS6dSvPASB2yVtnQEjuVB8xRHPIkrQNdeOgyh
	 O+xY7oDUOIYe9hu9iVV8m4oi43NCKCmo/SPo9wbpQb4cFd9IiWKJItbGxJc15U7tNQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReufuurL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C324E606A33A
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C324E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReufuurL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso806212f8f.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385079; x=1796989879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzi3W1QG29xwoicRqlho2V1KF2anH/E+2/cMojGG1qo=;
        b=ReufuurLJy424kC23ACOjmBc0keZYMv24ehOKAooStNeySPcHrwY0mDiEq7brKb7UW
         67sMOvRcNr2d7/woUXt6u8806QBGmNptVFG3t0k29HDjmuN/+cUzTt/SdhCsenBBohjb
         cj0iet71ZH+vauRLf828XSdULHK6VscihzxE74I63N3rcX79lJonfKartGe2I45S36j9
         uuZPY7cV+yH9cRxCvycEtQfDoUwXUh7ngc9H7ucLjDdma3fNIt5FXg2zQ28t/2YJAqWg
         bksYvcPTxYkOxn9E+HsB7tRi3NzQuw+vriMl7OieHn/wIh+ClE90SrJsYAK7z/2AhOM1
         8TGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385079; x=1796989879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzi3W1QG29xwoicRqlho2V1KF2anH/E+2/cMojGG1qo=;
        b=Jg70ZBfXc5fW7LvnOcA9dxicCM2nvJ6JStADwDPDD28p/1ieqNUAfXmaFHgjb2g1Hv
         p2RB13wlj7HW5MXlY1zfpKoLjH31Ke2vKVdxldie5Y8yuCMtjd9iE5KKGb1vgaaZbxx1
         OJsZJWyxoKah9fS+22s/O41mMXvIbg4J4SQlW2xTGQDqI4+BunQJ8hAw1b+Y1FNLCkkd
         itnP/VCqDVvbLx6tpN9pnbj4YsYXS8HJi6XgxHNuIilc+GzyofnOJxmnZHFhyAun5vOr
         mJlmNMOJF2cII+c/cgKEzUDGGeWqvcXem494uh3SXPUvt66tpfhbn3HA/uyDS1w9yA0o
         n1sQ==
X-Forwarded-Encrypted: i=1; AL+hErERy/E4d2fHJai0sTmJ5QOgLFJHwoUIW5EEPsO0gbU7yumQJ8iG3a9EUAE6aKLHZf0IbERPy7yNxHlLDBOI@vger.kernel.org
X-Gm-Message-State: APuU4Z8gOEi+dQtODnxhkpn+bOiCrls2nSTeC16F+LFilswtxuDbbO1x
	0GENaSsObSdgEbd2zWMTfgqNAWWURXimIlChg6YY3bmNtl1MBVul/Egv
X-Gm-Gg: AZFdTZfCwv/Yrz9ebVrZH3RcQj91eUqY6YyZK8PCY3Pjpsdl8GjZwYI/+EbVCa5qdjj
	IIl7hX4xR3qIUO32duzNyUe0IOzh/ltOlzH7aihJGmcSTyXd1+zBNX8axkxlNhy4CfVNBTdjI+n
	n3oJdV11LroElP1chLU64/YTspvMFBcUwMZjvpskqHaYDoM+o0Z8Hw2YxNfZRua9Rpzw244XbUy
	11Nqzk33iQ4ZCW9HVQgs0D/u1Aac8rDA2P9iVk5DtFNdt6GK7NCK0ODM1qDCtxb5l6Cx2YOWAOw
	BWO46IaYU914W3L/FxSSh2/fDBV7qf7cQ5KjdyuiIatw+FppU4JxAjJvrIl/ucSrcnPQIWvxytc
	3sZDUBuF3NLFJUrV/JcpXu4yODBu58cQWKMT/7Qrdf7PaougjK4y7QHLCmrms41SabzH9c6Du6+
	N1a9t7bECZ7qMzM5Pfpey+PPn/Hj5tgb6pZnhRczRRulpZu4jRi0EDOnDU9cbYkP5Tc8xcccUZ5
	ArnNxg/R5cR6+5Sco+CxUgUaYb97G/8RXduxUNOqO9Iq2YwqDrOa0NEii6QV2g14b4ic3GBPEU/
	gUKExlUBSSewaoHdf8mIBpLJEkgLzZAdScDZN0UYSksgRVRFW9xIJyA=
X-Received: by 2002:adf:e010:0:10b0:48c:58d5:30fb with SMTP id ffacd0b85a97d-4d1e2a13060mr2590800f8f.5.1796385079112;
        Fri, 04 Dec 2026 03:51:19 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b54sm4331826f8f.17.2026.12.04.03.51.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:51:18 -0800 (PST)
Message-ID: <d270348b-23ea-4f5f-80fb-b77ff8b81e10@gmail.com>
Date: Fri, 4 Dec 2026 12:51:15 +0100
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
Subject: Re: [PATCH v2 32/35] mm/hugetlb: stop accounting HugetlbPages once
 PMD tables were shared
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
 <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Sharing hugetlb PMD tables can leave HugetlbPages in /proc/<pid>/status
> too low or too high, or make it underflow: when (un)mapping a folio in a
> shared PMD table, we only adjust mm->hugetlb_usage of the MM we process,
> not of the other sharers.
> 
> Accounting this precisely is not worth it for a statistic, so let's just
> give up: once an MM shares a PMD table, set mm->hugetlb_usage of both
> MMs to LONG_MIN / 2, and report negative values as 0. Later updates
> cannot realistically make it positive again, as PMD table sharing is
> 64-bit only.
> 
> Document that HugetlbPages is 0 once a process shared hugetlb PMD page
> tables.
> 
> This has low urgency, as it only affects a statistic. Let's not CC
> stable.
> 
> Fixes: 5d317b2b6536 ("mm: hugetlb: proc: add HugetlbPages field to /proc/PID/status")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

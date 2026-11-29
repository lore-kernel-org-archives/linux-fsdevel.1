Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987665;
	b=fy0CsWckUdhcTFtKi048CObPvnUgf1NvmrQgOvLLvbFPHgEGdxN9Ek6rSjY5FVbxwte1
	 iGX97T2nieLbBky2uackJo2Z3wLmnbrRK5ngkv0W/lVV1heXksSs6IMYqMHRos6pRp6On
	 AnGjPl6K2rgWRNiKBjrjbyfdrEMmbXbY+4L4Ekn4tBBMmxD/vdXKEUcrZQp7XP926mgKj
	 FQ/0WoiPY5iaB5kZc6k7IGAv4zClsBYRdVBB1aJ9UVlSOsaRm1RpiNwcacID/cqNxP5UM
	 wFyBAS+BRwyPr9gxnx0xVt0NtgUxgnylpX+/1mVqkIwVyIsqi/hsbo4lVSDDPtuHlkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
	b=rMdi62KJd3lSfC5VBYvLPSKwzsI4T34aSWCwwqecvsTzFpK7F+M3nJjoHViimAorl7/1
	 iISin6cp5hQpx8i8aSjpwNoarPuYICVCRRmIXplTy1hW/VsV/jZXExRnBIu1pPWkEFLmw
	 mvXrsE1wldSRzGG4uIP1T+Xw7lChBynK81LG87753OCjaqSBG/D8kWuJB+kP+KVGDr9Pj
	 /sSkU1/rDYl/Z2+yayKM1bzwJ0EE+oAhoAItlRNd9Bz32NCgL1RqlUV/p28e7BVEDceza
	 E4HrNR8MMnCHih6gFa/wyu41r6ebj+i4wkYUVznG/LkBvEbi6n0tCXYeieI8bZPTqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKzzUt37;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5094E606A688
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 21:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5094E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKzzUt37
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5788256f8f.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 13:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987664; x=1796592464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
        b=WKzzUt37EEDW4ntqs3/qGjJ6+56wNMbvS5jVnM2/4bSWnMSZn04CfZIbhZOdUT+fLh
         X1lGMv4vaSUVLAsRnhR+4fPcA9qtjmqMrO54H9SMwgKMga6zxJLznt0uWvVJ4RRGUg5s
         9sFBEvD8Sk1LSe+aSB3TeoFnVgxMbMaMFoiRUhadVTn0deChBXSPDN7lz1go6ngIAM2L
         NTXKVCSFu2arTw+MFQHElgRfNcaJpOyd7AHlCzs0qQ7fr6KG78VldtmDzPYc85ofHqyV
         J/MsKnTlgTkpGDidEQLHenui70+1vqD8y9PveEVokGhq+hUVc5zcounGGmwoOvYe5snu
         mkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987664; x=1796592464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
        b=iOhI+SXB7p4chtGLY7ZynOpKnwY3d1dmAP1MGgQswgkQ+3piYiYd3sGWpiaGm1Z+C5
         o/Lp0pVv6lFVXFdA+ZhIoj3qcJwz/jmzLK0Hd5BwMlktRIxaY3GfxUTf3LvnWzoVufNx
         HX2yxFjtqtgn7MOaXDV+xHCVas7YBpVxyVaLLDFWNcmkWdYFSmA8L1aUmfkJC4+ze7GG
         8EZ9jcAclQoCclW40bJhkiARpFM66TReoqtIpIZfVLbzyqRQgTmPwg0E9JtMvw6TpO9+
         /+gNU//aGK9pJgn00U59Os/13/0pyIsQch0qvubJZo2W2EfnMTW/c9vzDOWqavz7Cfu9
         yi/g==
X-Forwarded-Encrypted: i=1; AL+hErEO1mC6Gq2ubxJhdBhzAX9e2fMvI5brSTLgMS7umLlJp5LW9N5xhq9vfnXu8W48Ajdr2kd1wGoyVTIMoZIx@vger.kernel.org
X-Gm-Message-State: APuU4Z+mQz5RFLrFmxHG5LvihcnVj2St+uf0AhEdzkYvot+qwLbxekjy
	ZJhnz6hvrCyOcnZudhgzflY87+0Qh/1xwWdZklBt3CXpgwoGQHcJPqs8
X-Gm-Gg: AZFdTZe8pkYvfHC7bPlLQUJe7u0BK9gyDYg+HOQPI2ZcwaPlo1sGqpCgAenizmVvOnf
	BwX3WRJwTrxOU7He3PnMToByG8Fp117TjKjpmOtPQXWa1bs6MUh/KqsUCbJFKxUQG7+sG1hEUrl
	znim2WCQaI0ErDPt+dDm6I4sF8UF4ehhipKPEdnZ2AxHHf3AUhlK4grK8eXd3MYoXz9HGhAk6Au
	8zO7NOm4GkWx8Jmdj5WlsYFTvgy7KqXyydgm6uGocb2CFgupOL8ABr/2D/Ua8fs16Bv0Ng85508
	1Nxh0qBOdiq+r1UNFCRYiZSPmm2ciuJ7dPBlCO28kjWYOr/Ihz0lKRbOjAOHWWzAXbnEZrqaVBT
	Pf5EgcPi3k+r5rm0ZNwX8VG9qOb0vVgK4njlWYBin/UPNMPmfVYmN0c/47Q5UTdBAxJoDG08F+r
	lzaUFdJ8Ax9MfR8LCqltQcJ2DkVCO9p5ZMHtDsHiSBYdByOVOYVmsPwW+kR7LPw5dkOYDzSPkSR
	zgFw1gJBBuWcymrZ4RtcnQur/aiVLR44BDMmHRDH3D7sp3pFdIePmxmKWNOUjvQc4k6atxsiiEC
	qoWceJ9lw827yTtjgc5/z4eG
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id ffacd0b85a97d-4abb0e469damr64381801f8f.19.1795987663566;
        Sun, 29 Nov 2026 13:27:43 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm69370543f8f.24.2026.11.29.13.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 13:27:43 -0800 (PST)
Message-ID: <2057c2e3-a564-4703-ab24-f3b90c5ce3a6@gmail.com>
Date: Sun, 29 Nov 2026 22:27:39 +0100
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
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> kmalloc_nolock() must not wait for locks, including seqlocks.
> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> spinning is not allowed.
> 
> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> mempolicy_slab_node() calls interleave_nodes() or
> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> functions with tsk->mems_allowed_seq"). The same applies to
> apply_strict_numa_policy() with slab_strict_numa.
> 
> Consequently, a BPF program that allocates using kmalloc_nolock() within
> the write section of that seqcount, for example in
> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> the seqcount can then even sleep in atomic context.
> 
> Let's fix it by passing whether spinning is allowed to
> mempolicy_slab_node(), simply using the local node for interleave
> policies if disallowed.
> 
> While not perfect, it shouldn't matter in practice, is in line with
> !in_task() handling, and slab interleaving is best-effort either way,
> unless slab_strict_numa is set.
> 
> This has low urgency, as it requires a BPF program to allocate with
> kmalloc_nolock() while the task's mems_allowed are being updated.
> 
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

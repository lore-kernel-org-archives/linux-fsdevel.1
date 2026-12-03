Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796271936;
	b=rOSXmhH8g5yCX1ROhNhMaCXARbgYGBwBlMtr1MltldHMUDbt+KbhQJePES+fc6g9WGDg
	 m/06GDHWcxbx0GynHg/WvhdVWMItrqNS/M7RYReP/M15hhNvt8Wfpw5ikKMN8XUiTthuF
	 82ZELsToS03OUD6/MJR4o61/3bJW8gkwp4VeL5iuUPOTecWyS4u6+p7pbabASj0IidsZ2
	 HJou9mx0nXYhAdn+ROfqM/hrFzQAHQXEgpRtsQumarg5ZKILgOEzlJBAWcKqXXbMFoWno
	 X/gSOSdkVb+lMYzn9QtUiCothPe1/VvBHY0g7J6B48mnqIbjwqSIJBf4q/y2wp+DIVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=2tiBGhEtzYyObLM8lw5atJDcluDceXStPZEpBW1Ee78=;
	b=3henzlHc+nv5QWHDOwHx98cXmD4H+eoNkBB769K5nLgd+QmtTVIHLx35Y7KSldrm/Mxx
	 rMPTwe7G/i3sV2/oCpP1C4wK3/GqFub0y8tMo+bGdwZTI7lOu3TCe99xS+TqA+GopLyQV
	 hzu7+jwPvvNY4MKevl8cE2R6gIyqYTYxSG75t4XvS/Ntt8FJX0on4N2NrAOG+khFLOsbi
	 xztXPY6pRRaLH22WA367d6UhoI4lAHh7FhpM/Yu5nfbziLCFwTHVmzUMUjjcpAJav2et+
	 wZMmlyznjwHW3opvT/1wxERc9zU8EJGwGQkiznImvsZYurfvw7YZGhOcrPlJZny5ayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVBvMsGr;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74467606A32D
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 04:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74467606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVBvMsGr
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so5518982b3a.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 20:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796271935; x=1796876735; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2tiBGhEtzYyObLM8lw5atJDcluDceXStPZEpBW1Ee78=;
        b=XVBvMsGr5CE+Cq9f1HeJ7APfqOOSgLQ2652AxZmCzjXkuQZNFVwGMVCvD7H08Iq+OM
         ly3rakDe6wYx6HGbBjVIER0TTbKBdmA3RYtLePNeNEPn+Sqat0chjWwx0bn7NhIL5gvY
         SbiLijQ0ZIPtHHMA1laJx0liu+jro9WoeUzU168edTI2zgmwHDmi2AhbI9G5E+PEcy58
         Mnbevx0g91PU/g2tgh+GvYoywuKh6DS+Z2V7WHoomIQfHzV2baY3Z12rtDe0gdpvbDIK
         r8ZzRzQUkmjp9E8xM/Y4iooYvZZnFZcylXOjflLHs+C2XGw5JX8dkGuQa7a7mp/OPUvw
         JJ0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271935; x=1796876735;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2tiBGhEtzYyObLM8lw5atJDcluDceXStPZEpBW1Ee78=;
        b=Zz7k8KMKQSAtrPnTxOLWLLZSfsVyvw/MG81y3OReRRSnuEdQjrqyUPZB0L2dt7Z/q8
         /Tzjs7ou8D6SuE8LgXYNTMZHCyMRamjUCjcsbuBoNPBfU3eWO1hgQmWAwqj1c9+4GzQx
         qv01a0Gcj5I3otHHTfw9HB3m2CkR0C3wd9i+ENbKy7YtGKNBwLTH6YIuJm/gltuTOXqr
         89ZmxsbRJLdPKIU1ISlRskR/C9mhnogZvGniU1BbTfw+yiQYUqWF+lXMCZR299i4AXBN
         nV3+jz5ruvFvihbTNseX7ujU9yl1gz6KxGvJQIWCJgx8tTCIaH2N57ApR2V35D+xg4mx
         rsfQ==
X-Forwarded-Encrypted: i=1; AL+hErFeLeok4Q9roCdV9qtq9vu2Ft226ZR7Lb9CWvegLSFo0c6GtRI5bU46AVWcm4hhZLxzUFc8WfqHqTurUmUa@vger.kernel.org
X-Gm-Message-State: APuU4Z+qhW4UyaVqwIUfQoAefwfUpWScHrh+tWdsP3ISE2ms4cITsX7P
	gkz5bIU/tr4gajzffVf5/1inG4RoL3TBtpfF6CTfL6GyqBR9Aas6zuVL
X-Gm-Gg: AZFdTZclmAbKwr8ZlmQzdA04gUhKiHPgjBHOLEJqFi905d68UdnSQGuOYaaYle17q2n
	TEIQsbbdRse8rh9vPLow5A1Uq+hRMl3FTI2N/P2aNODYKbTYj7PYLQGW7e+mbtBnjkriKJmMv1I
	bjEI8Su0t26xVX4XpDJyDoXhAxQ4yIv7DdlVWV62WLOEBxdj+ilBZKWyHY2z378yBN3LfLNDgch
	bZI7wyITe/DTtTJKippRiQ16A208ZHE8qSLWPuL1Hvz45jsaVEaR//thYnZeZHv092uUY5QA137
	8hRaqLUS58Gqb6/rASxYZ2XileC/QCpszfES8EAEeTZNQRtbpDkjRRxkpljRI12K0LsVFVE8Ur5
	pttNyG2LIi+4bzZ7yiGFp3bpobB4zO42+ogHuh3LcXy42rgEMDPNRnl9M95HB82CN7bYKSZSODB
	VX1heSi+DEFt3WI20YngApMXQR5OHx2qEmuLyA50ZgmEO40sW1snyZjG0Q300aZij7xRHJE3AVQ
	O/5RwYcZq3MWzjxqO2J4cr5xPp/95QD6nqyPrb6DDJJJ62RdXPkyZ+wPs1Ep4jB9IIUnkIci++5
	yMfZi4XEGzvy4XoG+O7SHhp1I6lN/d6larBFBQVlUnHxy82Z79zBXwA1CHJdWLlm13PEv2U9WV2
	qosXy5g9SviXS9iJoJyGHVJdaE7KcAGt5fg==
X-Received: by 2002:a05:6300:8811:b0:3f9:b4c0:d3bc with SMTP id adf61e73a8af0-4014c94a9dbmr43314658637.24.1796271934572;
        Wed, 02 Dec 2026 20:25:34 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c219sm23052944b3a.18.2026.12.02.20.25.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:25:34 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 04:25:33 +0000
Message-Id: <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com>
To: "Andrea Righi" <arighi@nvidia.com>, "Alexei Starovoitov"
 <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Vishal Verma" <vishal.l.verma@intel.com>, "Dave Jiang"
 <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>,
 "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Tejun
 Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Changwoo Min"
 <changwoo@igalia.com>, "Josh Don" <joshdon@google.com>, "Vineeth Pillai"
 <vineethrp@google.com>, "Peilin Ye" <yepeilin@google.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Lee Trager" <ltrager@nvidia.com>, "Balbir Singh"
 <balbirs@nvidia.com>, "Shameer Kolothum" <skolothumtho@nvidia.com>,
 "Himadri Chhaya-Shailesh" <himadrics@protonmail.com>, "NchangRoy"
 <royfru44@gmail.com>, <bpf@vger.kernel.org>, <sched-ext@lists.linux.dev>,
 <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
In-Reply-To: <20261202182648.2239421-4-arighi@nvidia.com>

On Wed Dec 2, 2026 at 6:23 PM UTC, Andrea Righi wrote:
> A paravirt transport, such as pvsched, can share guest memory with the
> host without a file: the guest registers ordinary pages with a device,
> and the host driver pins them. Such a driver needs to map the pages into
> an arena, and to revoke them synchronously when the guest detaches or
> the VM goes away, without waiting for BPF programs to free them.
>
> Add a kernel API around the imports of the arena:
>
>   int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,
>                               struct page **pages, u32 page_cnt,
>                               void (*release)(struct page **pages,
>                                               u32 page_cnt, void *priv),
>                               void *priv);
>   int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr,
>                                 void *priv);
>
> The pages are mapped like the ones of a memfd and stay the caller's:
> the arena calls release once it no longer maps them, whether
> bpf_arena_unmap_ext_pages() revoked them, a BPF program freed them or
> the arena was destroyed. bpf_arena_unmap_ext_pages() returns after the
> release, so the caller can free the pages then. BPF accesses to revoked
> pages fault like the ones to free arena pages.
>
> Suggested-by: Vineeth Pillai <vineethrp@google.com>
> Signed-off-by: Andrea Righi <arighi@nvidia.com>

Only half of the patches reached bpf list.
In this shape is unreviewable.

pw-bot: cr


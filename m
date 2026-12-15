Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371286;
	b=fnGmeoUvNpjVcW/V/IMGhgC72ue1Wg3Sf6XU1m48Q/hpQTutoLTeVyV/kDVdfeLzl6aP
	 cFlCMG48n643Etgu5jbqLxuzDmiJdCWJxDF5pzFyM8hUPlduC2Hup3HxPyVX0jEEhc2X1
	 ov7MFKdU+4BK8zmPxHBykBz39gD44wHYi9Kh7kQcKnBIphdGLzLZzxlrtDM3mPsvURHCS
	 /r/2BfjuxR4x7ccro1P5QjGgZOAifmVuKAO54Ege1UC6ImP0pQ7i/BkPYtS7P/UJZIOPa
	 wP8SXPa4Aw6CPR3Dj/z3BekvLbojCnqkpbtaKQLop4a8nzqvWx/NCu5Pq7hObWIzhHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=iFUz6FqQzMB75xZ0WrHfr45iZNn5U2UrIOh0K27cGw4=;
	b=JUa0dplM7YL6Wi3pXmaQqPQiJ0CX6wM7ffR4xtZbuHdBeZcb1n/iv8GtCf55eD2hYjvD
	 NhSXryxL0wV0G2tIywQeYFLCE8gVeW9LuNCF0OKJ05KJvN7Zi4aaf7J+5aZvH7s6OULMU
	 d1tWxrV2bl9aYjIqFTN2Yq2DZmJjZu8erwTOAUGyXa3TzK8g8yJ/tbzzaQSr7G4I5mldM
	 KPYmitUYONu3J07qp3m6zDduccP2KWoXZsQyLgoV7Tq19rGbe92mgqC+Y20aRkzQpLVBM
	 +k4lWFADrTPf2EMgvtJmQYwrBpBk2vhOooMaeJUnaDntjbS6ys72pejEJpyGCZ3ExXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=k8+ugP6Q;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFEC606A683
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 21:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFEC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=k8+ugP6Q
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-53644ab1f7bso9721931cf.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 13:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797371280; x=1797976080; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFUz6FqQzMB75xZ0WrHfr45iZNn5U2UrIOh0K27cGw4=;
        b=k8+ugP6Q+kroOokcPxjv76ERdJXZ7kSWE2QFW2LIUL5KmbuXogIlxhF4B41uYUHpQm
         AmbvWdjb5+QhVgvQNP7NUMLHwj3Zz+641bqEfmEHaINLn95SBLF8Jx2EQ6egV6WZzTXH
         vnkaIoX83Z2yteF927+iQpTl3/z2yvpiH0ybQEU1mPleXQwxF1lRpGl5/VMOtz6GwiDJ
         7x0FbPZ9FQWMduEe5fKqj7BB9u0nJtjG+x+iYh94cVqgjLrBoPjV17foOQZeandUGJKO
         ONsz/gwHD4AId6TgwujZ8+Xyt6AFPHwLMtsns0pY2Zu6ZpA4DJUh5lkaCyjNF/5hwRV4
         RE2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371280; x=1797976080;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFUz6FqQzMB75xZ0WrHfr45iZNn5U2UrIOh0K27cGw4=;
        b=INT5r6DiSPVS1+3sK7G5zIRn0gOV/ABpCBHTCyZ3wmcUr6LHuUhnPvbyDKCSV9Swna
         zsJa0B2f0QdtkPKHozMZAbwXhMmXEqeesQkoewIV0U20SBrXTs4h/UxSaM3d8TwEJx4Y
         YrYprqO5vojxREilNa+hB5+yItCjWkGHdTbcR8T92Smdp/l5q4WyXnu13gniz6rMS6+I
         2OCO6Fk6fS/W6zoZ34siOd7VaWgOhMGBGvG6isBEGLeIwkMy6BrZI0ir+JrQ2Y8pvlSq
         qNMoZIkwBoWFVru7FQokQ6w8Le/en/LbCzdgjI/xduFghZ0qUOHQhb4WTu4Aad5qj+2R
         TohQ==
X-Forwarded-Encrypted: i=1; AL+hErG2C6unbThHpKppb/H93d+OXRCzcN++UTNLZdLMYMNxATlJb71c1e2C03wC1jtHsQ5BpgLDwyXxMNlXZEs2@vger.kernel.org
X-Gm-Message-State: AB4q+uEVpjGbx/Pz/wvDAHbsFHbSpO81dIlvMyfHXxiihh7OJb4UILpG
	JFtLYmy/xa0dRgSgp26843Opu9Iz4t8/pzXTZFq7+0QbJpyo47BJ42TDp8+eVV2HDsA=
X-Gm-Gg: AZFdTZfUogXDgD9TeR5clTCK34+df/t8n1l0YYrtiR8UDB/AoaHDwjHBk3tCIdXuVkd
	sewUc8rdV4KCBaALyTdUiZo4OtR4RCv6y04d/djWkTrWIv7SiR8keovYnx8sIAX7Jwo4mGFyaLY
	J4jKGy4Arwt8x6jFv6MEq+VInk4KiaRw53DHwG2IU+uqA7g9IRnVUYRqz1eYnAM+B+37lzLYy5S
	JuG1ANKPNt8f728yHLZpjWRpRcFeSLNb3kWcqvjRB7SAzhtd7RPwsJ5QRJuuvQhqOHmoIwjwt+v
	VPYcIi6Xk9KXldsyLe4FLN0f1LWEjepHAJBXqqk0AjJI6l/20e9Fp9sJqX8OPhUUPEHn7Y4agVo
	2N/rlKOSXiueaURjOckVNX9v5MIEZKqyaQqsSY22maE4hViLFsoiehNNjpuzqLu0n6OlWHqSRkb
	kvMxV78QYl3qqNJHgpoSxdkk1ljF8ApCzrnl9O1L1Y9Q2Zq3MYtujckiDrZKhv6dSHxryvFGkvA
	KBh2S6EmvWJ4/1KIDjn3XCh9YlHOdgcyJYdL+Fyxu9m/7w7baJ5cUk94ThVocDyyz+e4WFAk3pC
	9kLBW8yg8ie6Led9kZCMuTl5v4Jm8uA5LWnLGMUyShNBDam7vZtWHM+A1B48HW8f7FP+KJ9/G8k
	pdoe6jJKeXGVUZvkc5cg15/1Wqho=
X-Received: by 2002:a05:620a:a808:b0:94c:9152:66c2 with SMTP id af79cd13be357-94d49342b79mr84008885a.57.1797371280081;
        Tue, 15 Dec 2026 13:48:00 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554883sm41593685a.18.2026.12.15.13.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:47:59 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/4] fs/proc/task_mmu: do not read young/dirty bits of
 non-present PMDs
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-4-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-4-8973fe8293d6@kernel.org>
Date: Tue, 15 Dec 2026 16:47:58 -0500
Message-Id: <179737127894.1830275.15131915959803548290.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> smaps_pmd_entry() handles both present huge PMD entries and non-present
> ones such as migration entries, but invokes pmd_young() and pmd_dirty()
> unconditionally.
> 
> For a non-present entry these bits are not meaningful, so the referenced,
> dirty and lazyfree statistics reported in /proc/$pid/smaps[_rollup] may be
> incorrect.
> 
> Fix this by only reading these bits if the entry is present, as
> smaps_pte_entry() already does.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: c94b6923fa0a ("/proc/PID/smaps: Add PMD migration entry parsing")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532386;
	b=gyN/jx8mXMyhfRhIQR+gmidGTj3uRjaFzstQGSMvf1HYu8qUefL+TkLdhunLKzlC8+CX
	 tgLeOOgcyS8LIVLCyc0QCkDgQfg85qsDP3gUE7YVweDKnjyTSpGc1X4U6FpQYZAwXfRgZ
	 b25cdO5c6iWYLXECOXDMK/YjkoeHCqLnOjHyMXbV/k8CrmzrKMz6fwBbA0vTfq4wz5v3y
	 xXUxwsOYgMJ2e3Ps/p8zGR9Wy6fGDXH4b3jo4QXm0lahT3wvQXKi4SJM2USr+3LQ+bg9l
	 4UclOvC0QRBA3CoxP8t3BbXhj3apiC8RwW9pspu1NqtQRAskJ7QGaQrhsmUOYBAiDpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=2iVpYVCA9KHZoSolqFfvx6HqwvUWMcjSI5O3GhEkIyE=;
	b=RP1vJISRU2mh8KmoQrrRRc5unl2Joc0GmROjV3YXA9x5o64YI5nDUKcFAV8Rh4iy8TY6
	 KoNWW4c8Ja6wVFyjJ1SFCI/TEEeU5ijz9VsUeDss3ttzv/SW4NYoyROgYg3LodbdGFOiq
	 k3OL+pDx06G9LqLetEbJ7OSNppObfKUZvE+OzutHzUIMxo3AFvZLT5AzpWXQqNdc6iJGw
	 705KCgh4KHsP1mVpk1/87CspG8uibcsj3KoxWMr7kwSclxUwpTFs4CkquGQKNBMOTgStw
	 sSYr1OROmq4VaTa3YthIWJxurM93h5MyczAE89ELbuE3gcqDnSK66ocBNXg0fW/ZK4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gJHKCzOe;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC4C606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 18:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gJHKCzOe
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f20b304c0so86881785a.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 10:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797532385; x=1798137185; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2iVpYVCA9KHZoSolqFfvx6HqwvUWMcjSI5O3GhEkIyE=;
        b=gJHKCzOe7VNt5giiBIxyXQVvsJ47TgVqWo7DkFKv8NPiR9OrSj/oJTT03wQX5VgDTm
         efHzxVmcXWJ3XeuxcDj2k56Y2Dk4Oj8JnkS94tkOav31XwGnoXPrLKllP0UgAwSfT9wX
         kMlmUjjPSyViUsx837k7C1V/H30v2a0pfyVuUdlDCclE93L1W6LjZPqngkS27AjoYQIC
         OEISgua/ICQnSWAN0BawKNS4aOBuEDvo9vRqaZ04HIvlQjJw358UlQxqKGEvo0iBBhHE
         hK5jsYNYi0FD7PJ6/BUiW8zUetj45XTA3YvwyV1YkKJckG9yh82iz483riuXeCB59xEH
         3seQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532385; x=1798137185;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2iVpYVCA9KHZoSolqFfvx6HqwvUWMcjSI5O3GhEkIyE=;
        b=rlIarwWyTrVBq9/MRaIpDmP7BxjcLyv/SZzKPYvQ4qJz5zw8RgQUqlPH/XjP5ciN+F
         qRryXiLWf9Jznl667Q/dHLkkkwcHPRklRfImiE9MLoLNdBVXicSI/xu6b2bmEUbE3f7H
         GlJS7H/7ZYCwsuk5WVQYq8C1HsOpiIlS7iLYGsAJfSdoGNnSDxBJ/VCN9PS1o7idxbFf
         FJzLNx5KuQGZ1YRNfAzBr286G6y/JzwisMqAypjptdfn8VApScB2QAlUiSPkFxUKlVQm
         +ibrTu8nPd90RgDMLxjMAf5fvQD75+I973IhEoWx7xp0zeNRM2IVZEeT9xcViWOJy59t
         2gwg==
X-Forwarded-Encrypted: i=1; AL+hErEdR2Mf9dN8OstD0D6JQrHT4B/3BAlOQ3kJREm58HS3xY3W/I8LwACukKQEBW4m7UYMM/lUIHdyOkRfeE1C@vger.kernel.org
X-Gm-Message-State: AB4q+uGKFNBJenwL37QJrKhNZmyNDVu6iQ09cGuGpB8frsRgV7jaoYJ3
	fyuAbivAw9Yd9feAgJErF25951e7zJQT9Nqgn8SgrB4yVlG6VZdh/xG4WzSqZEfPpLA=
X-Gm-Gg: AZFdTZeTHwBdQUYMAuBMCrWcIseOA3adg9wacPCsI6Ydl9Ljw0ZeiE8+GCfnAkXI81S
	S7A+kLitDzbPbO1vWCLb8QxSWDc6TYTmw7mVOi6zTtt6m3megFHUu5AqdWfuJVzwINKUxOT0NO6
	aI39JYB6P8Fppuo1bNsTRau3afSurvg8KgIHA3qR6S9Fkj5ko9Fny97whKAHVQma9Ghv24iIuxF
	AF0LwXnEYlhXytxF32qK2YlfteIp4KZ2zDqfIxW5e7q4CNFqs6yA5WaBPyO3tnthxBNbfXrtFf1
	a11LatOjhsnkbEs0pp7D+4HNZwuFC5/lgzeqObGtRqT4bSHCOdtb8s0/o3uvSvKwfAH1fZfsAk6
	GUvUbJ98XfhxVmPuW3xHF6KW9K7cUyO3A0gP80DubLa37U8OceCxQidZESlzgThQ+LTIIuBPQGT
	dmcIW/UYfvyYXnqEh0IQSbHOfKdKsZTopnZpkXwQCN/x6sA3QTLxBjTlXW19jTD+rEGewV9x38n
	EPIOfe4eR1FJUzzFqFAy1ByyYehVpBifacicH26y/rXJfcZLJIvywbQZyh1R6z9NW7pJaTkUekD
	TnPN1hn2TbpV5A9U3zbkVY7ZPlyJQfqqC80RXo/mOrXm6l9gq5OGKeYlvO7yeg4C2S5UcfREugo
	Q1b1FAbplgFeQpI0f6aEZqKvwWAo=
X-Received: by 2002:a05:620a:4447:b0:93e:746e:235c with SMTP id af79cd13be357-94f1161e071mr472005485a.15.1797532384707;
        Thu, 17 Dec 2026 10:33:04 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm470623585a.36.2026.12.17.10.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:33:04 -0800 (PST)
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
Subject: Re: [PATCH v2 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on
 partial hugetlb page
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
In-Reply-To: <20261217-sashiko-bug-fixups-v2-3-87011d1a841f@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
 <20261217-sashiko-bug-fixups-v2-3-87011d1a841f@kernel.org>
Date: Thu, 17 Dec 2026 13:33:03 -0500
Message-Id: <179753238355.2329398.11813575849614586957.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 18:14 +0000, Lorenzo Stoakes (ARM) wrote:
> When using the PAGEMAP_SCAN ioctl specifying PM_SCAN_WP_MATCHING, hugetlb
> pages cause a bit of a headache in do_pagemap_scan().
> 
> This ultimately calls (via the pagewalk API) pagemap_scan_hugetlb_entry(),
> and if a written hugetlb page does not fit within the remaining
> max_pages budget (i.e. a partial hugetlb page), it skips the range by
> resetting walk_end to the start of the page.
> 
> However, when it does this, it still returns 0, so the walk continues.
> 
> Subsequent smaller entries may still fit, meaning that pages beyond
> walk_end are reported and write-protected, and walk_end may then be
> overwritten such that the hugetlb page is skipped altogether.
> 
> Fix this by returning -ENOSPC to stop the walk.
> 
> Since the range was reset, do_pagemap_scan() would then retry from the
> same hugetlb page indefinitely.
> 
> To avoid this, introduce a stop field in struct pagemap_scan_private, set
> it at this point, and terminate the loop there, if set.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

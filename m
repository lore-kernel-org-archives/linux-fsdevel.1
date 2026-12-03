Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325114;
	b=uKbt2RIV8OsgMWYpxkTFWOe0iB7kB3Dtm0xqX8UHfBTCd0PY0dM51WwTNs6iKNIybbve
	 hG6l6o6VcQpbaKcC6GfbBsbZ6FBcm54scuJ6jJ85F9uor1VBLS3TzfiDX/S2sDR2kPvIK
	 q9kNb6AOEn1WVxhgd/TqmGDMGfMuXQN8iOa8lm97BmQ5u1DU/jQvbZKJwghw+9TLVgtVf
	 +3DXzTJyszq4euhlLIYiBjUjEwEZHK5nz/ZNyXYTlkAUE6z159CBHO3hHcL4TBUzEphlZ
	 gQOs75Mhvbb3j76p5Xehheiizf55+rgXTIGrTCOdY1w9G1XTXyceXJHp0YZ9CYZ4QTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
	b=InKmVkN1GlSe+eQDOYN1Bp+6hzfRIdHgT6iLLHqU23Srh/3i1xppS6gOeNEqTTq0cEXe
	 QPq+hvixl+4lxktBp7lczdIJ4b1zB4UVNIRg8sKYMFci867Z4sxl1OboSC+qzyNRilj1N
	 KP0gYDXL12CbTKV+v5fCuttH+ncDQ2cFxxa2QTOPAdS1qwHAsBV42Zzuf4gbWUgCXce1f
	 Fw47FIjOoLAYCkTXG5wkQDR+hHyZfJnC5hEbrhUKupmXFUiS1eg9H+EmJvOj8Hj+LuJG6
	 TCWKi2BGDgCwKU+ZHnpDRMikw44pIdtLDEXULA8HQnd/FCPUVXA6IbXiIoxvmeMRV6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=OJHQi1v9;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCD660A261B
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 19:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCD660A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=OJHQi1v9
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so17596a91.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 11:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325113; x=1796929913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=OJHQi1v97yujZTcwcQ/6C7KQWQJFyb616QGWH9S8KlTseqv3h/2WM8VkiluXszzrWY
         g83w2uPfCouuiqEY7TDo22ER/z/RxpHg7SZhu2teQcGt288dO0Ar8fvs+iutYz0HYFu6
         V0QNvOdeZ7VrNLlpMtu1LeaimQONuzyMoisyo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325113; x=1796929913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=14YOx/Hmd6PKeTLUzsU1NYed3Qa9eOPi+DPP18fITK7Dklj1XeUyNAWixYLfxoqLCc
         MyJwcgk+8Sp4JR4u2Y5eRoZcvrxu2AJ9ZIBypu7WBgmnY5/LnKbrOcAzMkdfjqVwJww/
         3KSNfIirISY0YjeMILLeU+xR4FZxWltyG+VidZf3n5N0cTRlCyYDEqhVJytcLo5izpix
         cVDAqk+0PFlAafXmta8WkZF8oxFdEOtiKok739XgI+/LkNxa6P9/mZBrI9rjgmJn2zOp
         GTuEbdBnpEUoWdmtqVYuVQIhMhrvonBRkSHTqWO0gqPBGBN8UVB8z71yP3125Bxn0gPZ
         x4MQ==
X-Forwarded-Encrypted: i=1; AL+hErEdwOUdL5RjhLye50BTJLxbgsqwKcghtoeQZWteLyAyujaqbJQ48Oud3jWrJbGZOzZwWUc+OTBMp0QrwqyO@vger.kernel.org
X-Gm-Message-State: APuU4Z8pOoosv+0lRGiYOgFdy0C0uh0XDzzuB21wY838Zkfu5GWS8QAS
	O6ImQS0AkSicSQ412yghRq8NEHxjaibw8qRsN90aUBR3rXmWIe9C+DcVdg15RMAJOg==
X-Gm-Gg: AZFdTZfd7Es/yXE065GgIAXKNhI9qk0RYT49LDZvIswvEZrm7TAoXpsbU26V7CfPETI
	4zSr4pR+npQi9yHzMi9jKawaJICq6ZKcPkgPxT8tNSGCUSyqAaSyqq1rhby+huTinPV00OVgQdh
	NNMRA+RKdMiCDlJBfLqu+colKpp6VSfHL9Oe+cJa5H4lA63wxdOHDAYprt51vcZk7HmEUjMZ37L
	ahnEGerq6DfsQ3Pe+9zEcah85o4y8XkryZINQONqPP0Xrs1LGXDPrEIoPZ4+9Bq2dtq5imedNlI
	5gFWDySmj/kZVk45gyiz7QUEYo+G1hdl26mFuablU45TEUHwjvwZAQGm3sGcjGC8UWKFmDDrWq9
	JEmhfNNGn94HYhTGANtPxd6mWpqToUE4NyEOYiIoSj0NT4BUYBHELWVdaVlYhzD0k2PGZM7aKv1
	coEqycqLbIVMUATpgD8Y3OV4wnNEnPZTPsQDZGB9v6S5kuOADYU9v1yC6gGuIkRK/uusXI11Rcn
	S7LI3BQJT9wRCa6Ek0KUeZRzGqaOJ3fk15wdLttiFIKJJlOzyO6WpCu3WC8qoUvgAdQoDfCsv/V
	XtswpNtsPc8m4pZvKCWryt2quFrgdiMtY585Cd8+N621uKtP7rv+t+0KT61pVQzr8WSkMg==
X-Received: by 2002:a17:90b:1b02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b5ce2acb97mr3990474a91.5.1796325112897;
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5ddc732b1sm92256a91.16.2026.12.03.11.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu,  3 Dec 2026 11:11:48 -0800
Message-ID: <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org> <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > /*
> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
> >  * free. These pages are meant for userspace data (e.g. anonymous and page
> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
> >  * and tagging every granule on allocation and free is expensive.
>
> I think the comment should say that pages which user space
> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
> is what guarantees it for these allocations.

Makes sense. How does this updated comment look for v3?

/*
 * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
 * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
 * free. Pages that userspace can map with PROT_MTE (such as anonymous,
 * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
 * otherwise userspace tags will mismatch page->flags and cause KASAN false
 * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
 * allocations. Skipping tagging also avoids expensive per-granule MTE
 * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).
 *
 * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
 * pages via page_address() or kmap_local_page() use the match-all tag
 * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
 * Callers that store kernel data structures in these pages should not use
 * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
 */

Thanks,
Jeff

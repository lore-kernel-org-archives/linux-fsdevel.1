Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442174;
	b=Dw2w/pxwhu6MV0oDGXGalsEso4vIA95emNpJCjo4E6gnBu3kb3QSb36DZXNgEWfGQb/1
	 jyy4ajFgm9Fh093jOe2kiKm5dIF5qOeIRMrHQbWB46iwDg6fxBclSjEB1YkQx4fIRkoao
	 LqvJVhscBrHuwPSwN6/ft98HEa2DYDN+3oOvren8Dy2xDlsfuSbV+u9cqsUnegUu5O5ew
	 K8VavPGI42xDQtWmt2O6/cD3P2lP/oJXdr2/LicFhj8/IY06XPV06vSJ2yjLPPAFW297P
	 0kxbfCBSLgd+v0DAwXK5ovVm5ZwWqVSVs+ITH16P1U5g89PS4VHxiGk72R8Lxddc9eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=9cOJowtQZSwdLnwLMJkBeuBd283kIYDs32F6A1DRpR0=;
	b=qZ7QMEMVgMGpWZ8HgSBu+b2ICy67BqD9FxWhaQ6gSruz+dN+0ETr6tVIQQSeu4AGKxih
	 F6cp9p9P3r3tcoHY1zUiuGomjwawrtxZpkpj/2YlMGaNP7rwC463K/iDRmxPjsRV1YHBH
	 ggP+lfA45ClStMejczMGcJCr3pUlK4WA9KnKo6uy2ivtFkG/hlXb5WRjdcJPMcwA4I/Ab
	 4+6g06j1ts94aHTNRuXqToZu00tIQQ+DJc3xwhhCwFbzAblBoLi9FE56iAwsXEqdR3VPg
	 o/QXqbVKCLY0bIjH+j9e2dBJl5OozvpaHH4psTiYrQPbaitoMNk0vb+SlYcOtdvpLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=u0zMMBFq;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A9C606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 17:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=u0zMMBFq
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94d593e82e8so94932985a.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 09:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797442172; x=1798046972; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9cOJowtQZSwdLnwLMJkBeuBd283kIYDs32F6A1DRpR0=;
        b=u0zMMBFqj9/YWPfHEQiizc7CNgKAMnB2P73/cGHd7CWvRITVICV/LQ/yDz9tSNoHcP
         5WGY+nuSPZAOH0rGB5T3e6sx0h4OjBSuRlurVUukbrg417Xx2VBpcGRiN/ywbeclp7wc
         se6j9bGjtdnWmLrXjD5lP/fgkGP4BR0MNCeC1P4OrbNyghXVaK4kDlRZ9/HMtXDqv01Q
         i/u64Wmb27PohwTaiV4FuVi3mth883mDHIqcNqQpX0WN7cN0vVDcdqYguc/kTMBoll2Y
         YXyn2Sv0lJBTmhB8GdqW3PHtN4eS062GcEkGuY7OEC1r4EFo+zxU2HTbYO/+Ig+kcoV8
         ctEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442172; x=1798046972;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9cOJowtQZSwdLnwLMJkBeuBd283kIYDs32F6A1DRpR0=;
        b=J2jE7TKGNK2qRp0m91R/HdmI4P4SljaQ47qczpMXzcVE/kat9a1mPEPWKbw5F0tLOl
         bXRSCZsVzuGUA0inOEnyo4ogn1p7dXcv3e9FMbU2HkMsc8ipLeyqeqvWshNZQPXMpqCm
         pecCOy6TfONAuizSkewEyjpt+bIzrPzv1Cu0Zle6COzvo++zx6X4mOnNbhJnZ3pTEoeN
         lS1IJ4mQQ7buTSpnbiViFkE0+1hCHTaZRlouiyZrX5grPyC0rghSmRlXFGUsQwVrnF04
         eAoHaNJc4lp+Aajf4KtX1KKUOGLYirmGhkK2IG9kOZbyRwNc0oJz88z8loW24gtCYcjZ
         gJ/A==
X-Forwarded-Encrypted: i=1; AL+hErGhhgRsn9i9kRicgXJVhF5E5pEMCCD9nBerVwq+CfzH7CUqGjt2u220cKnaQrWcyjfO8p9wBDkDmM76E0hl@vger.kernel.org
X-Gm-Message-State: AB4q+uH5qzGpLtT/IfKXrHCMGCTFbZG3UtlAPLvvMydW28ah6CQEGDx9
	FoenOd30VBUdg2+rNSnjWP+RDhYeENEDtQTquK52jOVTVzJiuRNLoiaqJDe7it6mXRo=
X-Gm-Gg: AZFdTZeJq1UaMZ1M6FW5Lj27uihKLsCrq4wP9eiRqu6UjC63RBpFE3v0kxib3nPqHo2
	QxmtvQnmLwGS9QaQjr4DXUzvTDV9t3f46VMO32qDlidmhR7cTtF1ufhhrqfeBajHDYMBCqEKNcS
	+CcbGSaXCYtO/1/AbNjsqtpbaH9cjmSXL5TpY9E+5eSVdNASaFKSK1gId7MRc0gOKK29WsfjdeX
	SDG0H5DUFx2LUUwUg3BfjHT0aXohpDXzh0dLKffuqfGMov2P8ULaBZ5if49jIpz7gvR/cDcgz8V
	N5cLUo8k/XQTxyTgVkosmmuVDi2i3RNpsiNFlMbGh73rzElu9I8zUGnFNLrHR+KGR7r2hPercwD
	CMxZlzdViviRVEktK6/zoTdznN3LOAh0H0gObzWGppn3WehCDj/EeYf2z64dq+D96Iv8A/KWGU6
	2NVzi8sAOQvOavqKyXBLh4FctdQ+wVHHFBn8DoHQVm/YWk72yGP8fTyGPw7Ld1FpPULzZMVIFW4
	cwrAHxgBhntLJFZdookW9yLp6se9PT9XgrEBTGaVjnYMChhblGMhZMAdOpJ7MfhJKKJaITFwM+5
	akWcHHn9U2ayB51aS+KM+VMV5C7anCqi/uCc4ZVDYgz1PLW7JrgUPYv8YK5rsafbFR9Olo6dKNk
	gL37LKqzKvriht7M7h+EPa+ySlnw=
X-Received: by 2002:a05:620a:1a03:b0:94c:9e44:190d with SMTP id af79cd13be357-94d80c01c5dmr527343585a.72.1797442172354;
        Wed, 16 Dec 2026 09:29:32 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm223665485a.2.2026.12.16.09.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:29:31 -0800 (PST)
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
Subject: Re: [PATCH 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on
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
In-Reply-To: <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
Date: Wed, 16 Dec 2026 12:29:30 -0500
Message-Id: <179744217098.1830275.13523947604172975022.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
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
> same hugetlb page indefinitely, so also terminate the loop there if the
> walk made no progress.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

bleh, looking at sashiko and reproducers, seems like we need something
like pagemap_scan_private.stop or PM_SCAN_STOP.

since we already check p.arg.* values, maybe pagemap_scan_private.stop
is cleaner?

-- 
Gregory Price (Meta) <gourry@gourry.net>

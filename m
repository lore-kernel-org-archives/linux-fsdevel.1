Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371364;
	b=J/qqaFTOqP7X6c5HdEVN+9tPlUw9FIftZWCY5N4K/ggMo9iuEoZu6I3KKvnv0n1zttXT
	 c9aSJGB/0rr6XY7psYf092q6voZ/DDg/LqjjBlwunQYhDodayfYKgX8RSVhmHBjvlBYJ6
	 bIOJGA8RLPO7F+dO8vYMr6PHLw0jZ4Rjz6GWmVtKZ672i3tNcheUfMj8iUsJZVEd3g8qe
	 y5dxsCBDEEpsfLy4IgcOFeC/b90B/go4GmuAXlVERFCyXP71d6cpvnKyZtPXH0Fwvszbe
	 DSgcLZgSMk4vcmLqUhv4xC0WlG8lVHDgJ3kZulE/bQXyJ4tzKTu+v5ma5TzAIBLgxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=WQWBNqnxD2kvXmdQkvZ2ZgynBD9ukKc0xQBXk8PVrNE=;
	b=nG7JY+4asZoGe1FlJS6JCDl/UDz5wLN+76dHhBTXXI5KiCFY8CSy16gZ9FBERWw/C1w5
	 M2fwuPSrHrCSWPhqR8QZevBlE5LeqVgfalI02HAYQij/faZZuLcRk06AGWfpufwrNpVSD
	 N6rYd3LDo/vCT5Bu4o2XWyXCzMyn47U8QhOs3EyBpc2eq+NJd0iuRfssXONQCPNrHZNoq
	 gmUmD7SgZ9QwwMQtQhl8vAlnL+/qlAQZJrH2KTM+sdBHVY0BGrVkW5f08XGwzhZzfa+yP
	 00wDxIgmVmD4JSRy+DZl9Yjvu5r1EOd/GJh6N1WKyDzvraksBXOOccekLgTOOwi0Jqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=JjfcBUUC;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFD9606A69F
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 21:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFD9606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=JjfcBUUC
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f2f2edb19so115972485a.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 13:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797371358; x=1797976158; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WQWBNqnxD2kvXmdQkvZ2ZgynBD9ukKc0xQBXk8PVrNE=;
        b=JjfcBUUCF0FyzA9kGB6E9POPYRjZASScT5GXGTJ3iRbzT5blzRqTSLgt/9LKzClWbO
         /DwIXHGZHU+jXInonhoz3JiUg5kmSGZW0q+nqK/4RUbqHq7D+cSa28sfEiFdNJ3d/KAr
         Y2exN9iou5nuJxeEzaB3QW3G9fHRby5tF6xXiedok6eRzXD+hln6GelIlu8GOVD/09q8
         On92/1DoW7ktf+xW6GhZdfhohzZy1M7DU/Utow3JN7/Zblp82KTL+klU4MZI3BNmVK7U
         bBc9d8BcqGWJRTVwEMC0S+6vElPacZgmzIeuQDengy4Xc4wq+WRqPKdOmh3H9aGRCaTl
         Y1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371358; x=1797976158;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQWBNqnxD2kvXmdQkvZ2ZgynBD9ukKc0xQBXk8PVrNE=;
        b=qV14irlKkgB3pWN/uGEIL9xKMYbDRio69LEghg1EcyB39u3mGIPyOEHZj7Tzj1HJLl
         fjljfS+xv/mM+9nx6nBVkHybsbVVVim4eWC6osKU9JcxJnD20gpScJ1/arYVAJV0AiFe
         3Tl8gmssHVxDU5HeDNxZw1RFNXBcFieshVsNkgRxR9Y2MjwsDckaN+AxzvULPPooRSOf
         cC2SIhzlQw71lAHPcpv4yHSVfKOY29nDcAD9cswkNksQollvU/JtecYMQKggGRzSf09J
         RUPVR5vkV0TsF2EPRfSaxYdyn/X13M3pGB0zzdVDLfuxDu7EY5rXbTSKToTMvDt6c9yY
         aRow==
X-Forwarded-Encrypted: i=1; AL+hErEIDlxmYZHyQkvojajBIvZXBsJDYydQZecdzk6LCLLNVZivTXW+eSKb335hHYHu/98vL1BWY9ySUgJn2lsR@vger.kernel.org
X-Gm-Message-State: AB4q+uHI8GX5NQyQewlgy8NkBH8MyT6O5AcO1BL9HObVnys4Qld2NdfA
	aLuLZud/7v7pH0O8BugNfo1SJpIvPZZ4X2WM/g6chZwpsEBDLy0SEYUYJ6aXxovuMkE=
X-Gm-Gg: AZFdTZdTkKks5u5wMZJTMfRkkZ955ZaxwS/we6woH+yvCUHm9C4KgTt2wuE47iSu4/M
	FdGfDTsXkB4xxJuzGQbZ+rFmyYb77f9oSXfe7QBh4+dDqWNoVxpQ8+z5urfmD/FvBho0HSKP+xi
	h/qq3RZD3/H+UczUO5b8X+NvlFoswih1hwjDnZwa0tlCdHfx3beX4aJol3dBeWqfnbgdxZzQqau
	qvgUF39ENJBcIrItjrTqKrEGkxk5RCcUmpAsSRe3VuGo0Ju09D1AwIyqCiLlGW8A2Ny+cwQaVfT
	k0zjxh3Xais7QRbknbMdS1C+9pCtymlfTVtuPZcKGEi1eLMRExbxo50ft9Zy6GDculHCTvfLO69
	fI885NzA7k6SnQVVyJKYWCbmDQZD/JYmbS1EoP5wLisNihbDW+PnmISMT7boO49aHBLeiktorYO
	N+GjNSkd6PHBPuwfaxLpeqHQYoKyq8AJXGYXakulJqg7WOpAOHHtQTeM5N5EkkUM6j+9n/WG3fv
	gbbrhN81CJtlgE1y9Ui2l8D0ovHgUM5vB6qjbl1WL9T4X9RVD57hmiBnBM5PF2RAWYSTB+7nB8R
	aee3tZWUrDp6PcJb9/PycY65diiAqUX81zT/UMYCk8IIMUMGdfEHnF52XdM9vsUorPB3RB5HM/8
	xwpWU3Pg=
X-Received: by 2002:a05:620a:25cd:b0:947:b201:fabb with SMTP id af79cd13be357-94d49343fe9mr94487785a.58.1797371357494;
        Tue, 15 Dec 2026 13:49:17 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554c0dsm42034385a.20.2026.12.15.13.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:49:17 -0800 (PST)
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
Subject: Re: [PATCH 2/4] mm/mprotect: do not add error to page count on
 page table alloc failure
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
In-Reply-To: <20261215-sashiko-bug-fixups-v1-2-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-2-8973fe8293d6@kernel.org>
Date: Tue, 15 Dec 2026 16:49:16 -0500
Message-Id: <179737135641.1830275.10699053583235927448.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> Since commit d1751118c886 ("mm/uffd: detect pgtable allocation failures"),
> change_pmd_range(), change_pud_range() and change_p4d_range() can return
> -ENOMEM if a page table allocation fails when populating uffd-wp markers.
> 
> However their callers add the returned value to the running page count and
> continue the walk.
> 
> This means that the error is either reported to userspace as a bogus error
> code or, if enough pages were otherwise updated for the sum to be
> non-negative, not reported at all, leaving part of the range without
> uffd-wp markers on apparent success.
> 
> Fix this by checking for an error at each level and propagating it.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: d1751118c886 ("mm/uffd: detect pgtable allocation failures")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

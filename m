Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496223;
	b=cuowPZK9rXx03Q1j2gJTjh88G0MnXA84Zqqn2fdrSKouijqXGA1mCk2T4Fsr0QyTrxd0
	 cxN0siit8H9jsGr2FkasAnLsziw9LS0aTgDHvcefpSAxSbuvp0QqcMbiwPJxH4v3JxJXg
	 drWqpIL5M3Z7l8a2wG/fdFZEVeeaR2H4G84fz5pnuDc2yf08qiA6DxKfdDPlUsXJJEfur
	 KjNEdLVflc/oUrpClto29T8wCGOa7dvLJlkRa0YeC76pvXlbA4vKwLmP+Hsp5VR03HBkw
	 v0TF5qta6eTT8/cD8U7SlrwXV1M3kuNOWrfC9EVDFVbj/A2qZ2CHL7uNmP/N36uD8UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
	b=DXRdkdeKtYK2kpa2xOGVY/1m52htYwnNg+M2nkS9PgqRS4vVakwxnJ0ebMAWipKVrsf1
	 Te3iEebMvrZcrWuIazOh9L7gSHF0tlcUsL4G7vz7xC5mZ9XhDH1ihXx1gO0URNr7ioXUW
	 /rwdAl+uv1FtH+wkdBleD8OukREAslrpssOmA5P0UZ5d3/Ev2v12Dl+WsuCH/8uE8G/Vn
	 h7LeHkkg+E6ZQpYLZSpms+brD3JTVh6UUtmPp3CTA+/tzCpdnwR3WAWO+3mubK0rk15lk
	 PyNcX9/dODptGJKwh2B4xl3yKMb3mI6HQ5Wia90B89Ms38OkSjG+9gpLx8CsT8Uo9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=h0szk4tb;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E271A606A32D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 08:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E271A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=h0szk4tb
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53644ab1f7bso4961261cf.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 00:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797496222; x=1798101022; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
        b=h0szk4tbAeEGDOobAIBHf/Gw97ZSWevAWGDbgGrk3GqhwHQjyQak+UTYYiyOgdOTNc
         z2lKTBIqdgrin/7y9mv8g98FPx5gSuAm2f+lG6f4VqfaN7gFBRqHryWV4SwhuKaOMTh2
         1ZotOm6zec9ToUWiIlucMvccqqO3JxW+Mg6bC1tkjtZ5xwp0hNVn9CCc40xEdDRUfpmv
         SkVDlEuOiKpid7/MagvExRBqzq0IeKmc3dEjGE6goE7Zqh1IqQDG4U8KzIOawAK5giCb
         w4IONg6/8XGNaj5LyLChVZrseJrjr9htIl4/WStsmJ0hWcVXfznj4/0+Ai4uG3fryvQC
         s+eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496222; x=1798101022;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
        b=UbJF3BGBRT4zUh3/b5itunuIKNBwOj8wcdYb+H8fn0UNw9VXEgUPMAeBB1xZsMNYeb
         V2A9VXainAtqtXL9cyIUY5PI2j/FyvAVYPqUwf3sSvWptpWDJm61Hp9vnr/Hthgrljrs
         vGdjj5bCVP6fExhOwFCdfRdfMlzZHYgYAicqX9TF63jo3Tlvmn9PQK/ISefU20KZqDGQ
         12EWM/NaHUvXj0ed9+A8SR/CcbsfGx159TW/w77hcIsCy+g+GMZBlH5jeBTFFS+345rM
         Nx/DpRq8x+yurj9X8VB1rU+vruczi1/Vhy6Kwt+87jQH/xIGQmiUBl4Ge2Fl3lC2kwYo
         aJ7Q==
X-Forwarded-Encrypted: i=1; AL+hErGrH2XTAUs7IkrV9wu2Te3x/mUHE+cn7sFjRhbiOJtl8Fx+335p+o+IKQqcEaQeQw7ba9kKGZORKu3eU+Yb@vger.kernel.org
X-Gm-Message-State: AB4q+uFHCB7PI56eS/birf8KW2CVdDNh+pJNBIW+apSKqQNsKcTeA0O4
	FLgSBJVgzof5EEt9FSAcbQ1iujbJrumE8w9YIKq+oDQXd6aGB80jSJeptq+verJn+wA=
X-Gm-Gg: AZFdTZfEzV6dinF3z5xUbQomIXs2wpGF+BffV1CaH26XlvEUb3Ts07bjcE578hq+LS0
	Mx9Qh3JfdojSEQJuIBCeUgYRH49oFQjmyGYYemeHJsY7xNDP1WLcSGjR01rBNxHurQP8TfuNqjy
	HzaAr2pkQmgdnbiHNj4FnLFRbHNdIObFS7l1PCi5hN27jgkEOf4tJ6CWZ3hB7tRMiEHs58lf5Dz
	wSXI1ZdsB8BAhRU1z3R+gJlpSyiDQ+WFsDwSYzwhQWj6qaBr75RoAUNjnU0vAYgNJ7YLOhZU5Qj
	0MmV2ZgK9cN7V1aWZTXxOSGsYLb1IjruR0e95w3edA1zEzE4CQVcZ6nwZrYxHGtsN/HWGEH8JAK
	0i/BVs9RC+xW+kGp+2lC7p1gqDxodit3c5tGp0Ia1zPlQZnXBR0CzE7yI9zBdRKYVXVru7f8aYP
	vHZYvt8hy44SAgLMz1MkkhS84wbJtqfjy91tapB+VbaXpiWHIQtFfHE/IueEgMESHj1G8gf+fJ6
	04MgaDDiHrqOIjSnXUEG9HxljTL1B7EAUjuTKXo8GqmlagxcLR+Yiel78zWL8Rs7P6Df/9ITJnd
	syWUOnIcnu5OeY+QHkKBLaZGNh5poQSm2vYeGpLKv2WywspmnXscynZ2L5FFv2IM58H8ERca228
	9Gvea8xKRZ0AbmhPk4CdQLVfpaoY=
X-Received: by 2002:a05:622a:313:b0:560:3e17:2d50 with SMTP id d75a77b69052e-560508e93edmr13182151cf.2.1797496221608;
        Thu, 17 Dec 2026 00:30:21 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm38513086d6.38.2026.12.17.00.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:30:21 -0800 (PST)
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
Subject: Re: [PATCH 12/28] mm/gup: fail memfd_pin_folios() if folios
 overlap
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:30:20 -0500
Message-Id: <179749622008.2329398.9076644073235406422.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> memfd_pin_folios() returns contiguous folios: each folio starts where
> the previous one ended. Existing callers (udmabuf and iommufd) require
> that we neither return holes nor overlaps.
> 
> However, a racing truncation (e.g., hole punching) can remove folios we
> already pinned from the page cache, and a large folio can fill these
> holes. If we then also pin that large folio, we return overlapping
> folios.
> 

this hurt to read

> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Otherwise, i was able to reproduce this with some targeted kprobe
nonsense that shows it's possible - though not easy.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

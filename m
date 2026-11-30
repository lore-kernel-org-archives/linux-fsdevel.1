Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077281;
	b=scD0hEFGyEIWPee2VWBxFtNNrHzwIb4ryowozCtU7Fe2QvQhwCrQzhcLbtVONFVlvnEi
	 ttP0c9Mo40k5Y22O/SfW7IAfEDrIp+nc23AFB4xq/YSHq5P2px80pmq6thSvS/wpZBnMM
	 mpU92V2gF+wv/XnA6gAf5XZMVbD8/rYHm/m9IITDef5Alto1oYfurARUylHDeCd8DivnC
	 Cm/yL6FQYvZ4w3/HVNZHkcnqQSr14YTHB+aQx+8OArpWcgNtvJgWaryspu2gDQrMcWj44
	 ZU8I+FnJa8IaWVatFyQMC6TGuZzEWtPOsCQU6Fcex5n+sa6jcJDgdb88ouVoGQSKBiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LAvZ50FkgsPtZT9tsXFDarjYKciOWSo12o1MJzU/NSA=;
	b=oQUkCXUW3jh5S5UAbSOVQTJii6BGTN6TNoZcKRTrtLf4haU03UIf2Gi64hZwawuSmyOY
	 JYtPP1TL2Azi8O2Pcu+LkWQ6wNOpwOA7c26MyoXDCbxXsVNwsb4wXQAoGw30kxxC7WFEY
	 jfJYpYmASfhJs37S7T2tYDDHTVdmNCJbyX7krlDKxYLvmeP08Q5OiRXwL6QLa4ZEsnguR
	 xzvoN8bvUBPfi8XAO9PVNtvszjWRkXNbDSVrBmSLawAKAGS4z5rr2DSeP8R3ePJQpHj77
	 LrQz++rlZwStA+/d0TrsDUOTGs1sLK44AHzT7srGCWWFkg1CXjmbDa6g5aueCVtz9/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il3Vjrf0;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0E3606A320
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 22:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E0E3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il3Vjrf0
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso101906355e9.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 14:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077280; x=1796682080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LAvZ50FkgsPtZT9tsXFDarjYKciOWSo12o1MJzU/NSA=;
        b=Il3Vjrf0q59zlYpBQxihRlMwQwCMo1HaUuA9DgdkSMziD/Yh1OuY4xEo+J4ooro8/G
         8HC95bm+KV+sp52bVQBbvBkw/VoVFA8CcQAQboUF72l6lA7HVrRwyO8wy0HQ+14OkUhv
         ss6Tkq5j+8Fsacmyg9X5q0hQnfx7n0o6uB79jVEtI1qlGykkqge9GZg2Hh6j8R6FsiMx
         cM0vPEc+GK4ByAMJoBg7n8eOMgKg3yz0U/KVlvU3PzHVi40DzoohjmEhsXp4kLb4lnoX
         R2RDaMqF0AZ133nzFDE4dDxgFZqbjbi+/Z55JsumOAE7LsJUOQ5jxkHAmCVVm3TfOVwp
         +32w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077280; x=1796682080;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAvZ50FkgsPtZT9tsXFDarjYKciOWSo12o1MJzU/NSA=;
        b=HwYdm8dA7FSGZhXybrRJn/I/w2zqE1k/FVWgSooPW3EDlbY3AoZXzglywNeiEuVJlD
         fuS+wTVUGVv/yQP56tR8AX45G9MCIhUIirfw7RYgUBAJF6t3p2oBgYK1nASutzE6s5Q0
         1FFVvl6irONwWlcpekHF4uFcvl2pt1BoQ1GybqUXOt7BRNHaC6JMTazhNvXt8j/mbFAM
         S8hMFSknF0KLV59G6gidfonTPSJIzq8Q5K7CjAVnhC69wzVV+xXpSLivXSMiHrGpsC4T
         /aNOchrICl1FIOeETJID6vgD2hVUsT5wBg+5V550lrexOdp8oOLUcAHc1XEZ/1awGhQ5
         tp3Q==
X-Forwarded-Encrypted: i=1; AL+hErGHcPeSevOvHl2tF5Lb7v+nItS+H2C8Ss8jg9c5gIgbUV/UYXts3rZhT30wguZf/dfhhE7HrWWvOlx2Mc2I@vger.kernel.org
X-Gm-Message-State: APuU4Z9fJO6gZ4ilyi5rffIycCyoRBkiwWMn18yUsI8VVpdb1PQGZZut
	jXZeRfX1Ny6una5ojFtKDbNSbTcT1spspAviK5Kgv7gWVxGdfxXZVMsb
X-Gm-Gg: AZFdTZdg4DNfSYoNa6iVWV1FWtxizmJbLlEwBUwnOADVQgWzsMkXL7v6j7TBR6vXc3t
	WDNesvjjVkzTjhv0itAGpjMnRcph9ytMxp2S/Vpr0beaRyNWcdtGv8CgBQt3uSZ8I2KsTvl2Rlc
	Y64rOWwXSfvbGxUM/UM4dZ/4/C/Wdp6cLA0jk4bOowMf0OlbW+0r8Wkdv4Zb0uwQzW2v8XgsmM2
	MGzYgHVw+q0UohKCxNtJikggz7+DAj8+9EL/bgIbJaBQHDcjFL11RL6oolBMnmo4RuQBuTJqeVg
	0gILaDW7gJOcV7d8aQjPAYYo+tA51NXtU07OSL3jTIkmW/JnUsuOw3nD7CjiFIBenFxCOu6Glef
	Mv3d2lQxa1Uh5zKRdMhR/3qu0+uoy7+nF5c6BGe/MFrw4FIfxdGX0SLzAEVwS4MDCIbkp8whVnn
	ycvgnEfoo7N8Qsdg4HVegKEreMcY+lTfabNL7SKHfnKnXcvG8ds0W8jewb7WTR+5MvnFuBIoFL8
	9oT/2GIGhM+2/Rug9mF7UYgZJveTdtkT4yipS1Y+YxyDQHtAqkrPsff9xEV14b6ZACjRehM79sY
	h/nWu1M7gbJ6g9QrvGDXwTrbyXvKldg6UFw5dAApVN8PNVanChvHVh2D
X-Received: by 2002:a05:600c:1911:b0:4a1:7c56:d4e2 with SMTP id 5b1f17b1804b1-4bb8880cf84mr706794265e9.16.1796077279654;
        Mon, 30 Nov 2026 14:21:19 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm491468025e9.3.2026.11.30.14.21.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:21:19 -0800 (PST)
Message-ID: <667eee5b-03af-4c29-8860-c4b911b4c48d@gmail.com>
Date: Mon, 30 Nov 2026 23:21:17 +0100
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
Subject: Re: [PATCH v2 1/3] mm/memory: allocate the deposit page table with
 NOFS in do_set_pmd()
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Kiryl Shutsemau <kas@kernel.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>,
 Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-2-azpijr@gmail.com> <aw2-nfMdne49Mf0l@gremlin>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <aw2-nfMdne49Mf0l@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 7:33 PM, Lorenzo Stoakes (ARM) wrote:
> Looks reasonable so with changes requested and to commit msg:
> 
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> 

thanks for the review! I'll address all of it in v3 :)

[snip]

>> +		/*
>> +		 * The folio is locked, and reclaim or compaction with __GFP_FS
> 
> It IS locked? Under all circumstances? Presumably so.

yes, finish_fault() and set_huge_pmd() both hold the folio lock there.

-- 
cheers,
jose a. p-a

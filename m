Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380817;
	b=Z1bsjo0cAeKVVGsCQ/dFfSIKLEMBExGcTudR14BDSGY88gLQ6LQYwokluysfEXqCmzw0
	 CTo3V+G665zQzDLT5yn552bfNNXh664CZTh05RRSFCVDYM1doEVWnHG4un7Y30Fl5v5xj
	 I9C0rmlx1XruDiL5oinfQGJ/CoWtI4eyBQYI5MfSioBUn7ARKeHXmOSRNblwmXtFDOfZA
	 SbbuDT6mu6ctqRHV5i7ygHhHXp0gBf4G6M1iQWO2lm21DyoTQuCmC3t6jOWmVa2thBYNu
	 zvwBBN8r33jGC8Wjgx60hozhSJ4Q+gPs1cu3AYhI4dJlv9zzsEvdcNUgDawykBefc9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
	b=yZfhPyUJj3DYQ/kC/VrsNiPGKcT465vd0jKOgaLuz314HXOvaSbVYp/85SXpDOlJAu+g
	 Jm+/mMt2wYK2vw86ucngzczo2K3nhvpHa7BK1bU2iqU+b1U0V5u54W+klfxZrojQtfmv0
	 sVOHamH2Cyku7rPa6olgpE7BUoOP7+ZZbtnnN/oPSrDh1cli3Hg0hfeCPUXsxjA3Lz/h/
	 R2lCoqQFNxwK7sXpjLsh2HEEDa8SO3Qb+tLYArP7osK+pI+kr1iEOITWW1RKuEF3QxWNZ
	 4laaYfiw4032M1Fw5bb4+kIFhCw9Yj+a07sYOMa/hb7E0bRlJEFilszXT1Pk9V7lBQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYjwjuk5;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95316606A332
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 10:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95316606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYjwjuk5
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso743453f8f.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 02:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380815; x=1796985615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
        b=RYjwjuk5H+wEqhweZ+dALeJNuDuW9NNRUINH4g1+eg6u6PJFhi3TojW4rBJx3eupmg
         NAPpVBCXaoBw8CnJkG8tZbC+d7WtdQyOLdnLuLoF+7FEZdsrfzEh67XBPj/sBOZw+1ty
         vjIS5XnL+wWJ1RtHfy64SBR1xtY+iqKwGg51QyrzAFTI5cvaR+zRqFrQEDvQyjNm/7QH
         0H/m2eSbeQY8gSpj3kWK1KNJz5JmA6XR9KswciGxtdcvDPcxMsFbhXB4zf8XJsh6yglG
         fIGYQf+lh464Ax+GQE3nIg6g7AS5AoehcHeoQQMt2qCVd2bhA2u2ehlioTe6sWSVAJWa
         VEqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380815; x=1796985615;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
        b=HVb48Tk7Iju07E6lCFpwZAFJG8TrixCZD14d2rLnpPirYTED32RRm4goakCGUgshTv
         MSu+4zG5I6A47SaF8Q4GEWsSOZPA8wnQyvG8Xw6P6rH+yQybPZiXs2iLSOjCL7VZCE69
         uZf9PVt3H7oWWEVK4yMbqGZT7ndbFjA5XbvMr31GYu2OLSHDMNs1hRvi7lyL4ceq1hHk
         o0Hza5xUVLBmTaNZ4BJfq2qry6S1j+SrOmmc2JjNLbuR8bit9W0dqM8jbbSjfd41z02A
         WguF+BM0HDEdrm1ya99AADit4HaxiTbzmfR4ltIdg/C9/gmXhjkJoBL9JkQIV4gbC4kP
         Jd4Q==
X-Forwarded-Encrypted: i=1; AL+hErGsmiTrnOeMf1Rc6ckmFzeFlHeZaL92o2m1G8c47zsrbI0Oru5WK/7803xiY2arPVlDl9tWjxJysL+ZLM7m@vger.kernel.org
X-Gm-Message-State: APuU4Z/vkxIgIGKek2MmrYBG/8Mlr+X0r/tfQ8G/EjFcWARf+tq07pj0
	7ZSQHRsuJan/yfJGPEShIODnKzO2YDB/XAG1avLPui6XCTnTSrZKfsWl
X-Gm-Gg: AZFdTZcThq1/gokWMMFE5aSof+PZ9tKuECzeDZSmdhVfErkuD1lHiKu30TWZSiXC32q
	iEFF6TCvOrWX9OACoBAzgKefz+SX1v0xWr3Fkd72WK0cM6zE6KpdrtkWETXDmnhrpGtG0CQwkks
	Vzyb1vbDE+Zw/hWo511ON2GvF6+vy6RrG1iSnUrnYfroJ1kkn8byGRfvRxzxiLS6BRQdgOWiltU
	68q5LxtyScJVuaUQH0f9/snfcpxsQQ+GWj1gUY6hMxQCB8hhqBkhYjqBqxA2zXPHFfvHfIj8LZG
	M9EglyicDF6NYX9lE4zU3Qaz4bfDkWa8UVVS4iCD3HjdA6RnwqoYuxOY4g5kgiQwafBhBn4pgoS
	3S9MDdZQ353XcpsiloeCynl8kCy+rVTSCIXakGDNAr2d/AjsluOKhZN+RGKltbio3NxD1yisMgQ
	XQThRAXbKBdfI2uiwSktGFmi5Hdk9T5QHTg04udxNceegRMdm7HeyZQMnzcEVl+urtfeb74iAs+
	717bx/ywl29S13y7AxQBWPA2AUUNIPe6W4/30J09bJtkln+tSHfnRHSxx8rEhUtwccJLv60camo
	/7GwN0M5OfZrtIwWKWcbpQfNHkTeLpmnSeiTK1yyc3oAKGIj0G768aU=
X-Received: by 2002:a05:6000:61e:b0:493:8847:841b with SMTP id ffacd0b85a97d-4d1e8db7bafmr2818374f8f.19.1796380814929;
        Fri, 04 Dec 2026 02:40:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm1058068f8f.6.2026.12.04.02.40.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:40:14 -0800 (PST)
Message-ID: <b51445b1-c983-4de1-9c84-e97b8bcc913a@gmail.com>
Date: Fri, 4 Dec 2026 11:40:10 +0100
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
Subject: Re: [PATCH v2 08/35] mm/memfd: mark new hugetlb folios migratable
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-8-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-8-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> memfd_alloc_folio() adds a new hugetlb folio to the page cache, but
> never sets it migratable, unlike hugetlb_no_page() and
> hugetlbfs_fallocate().
> 
> Later faults will find it as an existing folio and never set the
> migratable flag.
> 
> Such a folio can never be isolated for migration, even once it is no
> longer pinned, which breaks memory offlining, alloc_contig_range() and
> memory failure handling.
> 
> Let's fix it by setting the new folio migratable after adding it to the
> page cache, like hugetlbfs_fallocate() already does.
> 
> This has low urgency.
> 
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Cc: stable@vger.kernel.org
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

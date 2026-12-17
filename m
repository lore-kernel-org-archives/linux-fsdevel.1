Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489673;
	b=tYjYe6j3UFTjZ8RKRi+N07ipqeBrBd8nar9U2+Bw/Z9ARpaBQ9A7uRJjxborLrdBhBFM
	 qDzfJo6Sw1xsPqdha7LQ/iwsb/CDJeO5uquuvztJYOQQWIITN46AunsF4IOaf6YZyCTaf
	 OvmN4VqV7IiyU13xM3gJHb/pqUIYXC7XkBHusbmdbF/0GIUlUFkRYwjpmdKQMRQqcUja/
	 Jx2FmYCxnJc6WBR0mLBdSNuOJkLFEtj9MWW7qTb81zpaZ5HosK1caOKJqCTASxaH2umL5
	 q6ful5EE7iuMV1c+vVZpquh3BKZsDx+fM79vhXb2zBiNhK2ezJFJkOVYyzjHMy5ngOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
	b=bebBcKdTg/I1KebpK6Kmb2SEiqpEklacYcScYVIy96pXz9ix/bhMMS5/eCHXaku8o6xk
	 M5lEeS25DdB/wZC9PM++AZNhldT+8FgJ84IJhs8+9RJdv1mCrVFS13koAgn52smrWf81w
	 MicspbDrVwWY5o/jkSIr6a+d5vPOJ9jGNicwBLuJw40kGrEs1q8j0B9oJMRv8z25NI7Mv
	 YwxWvsIqIEZA35in8bXcsXP12vZJo3S4wSKMTwcWywQE3++goFljTuhvbugACObB8175O
	 qE/dLavt49ZStcSTGIOWU1v0E1Rg6qeGkcu9ooDHxLMee5zodtasNdPpMchiEoo7T7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gcpifb66;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D046606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 06:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D046606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gcpifb66
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5361e313e63so4600081cf.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 22:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797489671; x=1798094471; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
        b=gcpifb66KvrD4RiyXRZwTanuxH08+hwadbo6G//0/wIsihRJ1mRj8ylPoQ66ceyoKL
         uWwyS72ubfcvYAwavOp0TppqnJ3O/9a5nCGiBu1NWfgsHuIYkxFnF3HTC3AqFQ1qtZbW
         HgZxQ/vZwcMZYVXUC6Fbq4vKLbEl0IqYX9AuQLAIiEhL8i2C9JNs4XEVY4bZV2t8BzRH
         GQe4QmGMgd1oecP0yZ1mGjwCYXuMM6NJhrLnhfyLF+Rzhpbmr3WH823ntRvFL0LDXMjn
         wTm9vSfoGsB74mppyfEXLiCMnCAeYbfPJi1NNkdKEzPDfpLhiY3f+uuQqxy7i8Y5iYDR
         TcBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489671; x=1798094471;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
        b=BoQlYAKf8NbqpzUMb6qAp6K/gVmjsuccLzodVfqyCdb8xBWSZCKlkGDYfhT1eXfk34
         AbrCriDcA6re4oQ82Z85qwbpdoGpLvWnaWvKPnCyZmc/FQ3IeI64iz8IpYwsIy7kfJxC
         c6wlIppmwBkYZBvUgsuWTl10fA4JiXy+Ov0iPcerhQrehNf8r+aXAldumrhNUueOdYGS
         uyF94ObGMY57YMvGn7WXpHS9FipI9yPeWoIxubHjlvyV8u3Z5KtTYQFlHznmFgtJkPjO
         af4dVZBnY4fQckrwKzojZ3ukkdQAh7i1/mUhYLbMbxesGYTJOfmDqsL48YtJrf41Be5Y
         xgpQ==
X-Forwarded-Encrypted: i=1; AL+hErFwTFCD4+UulfCgW7yArhFjFGVTgWqCsA04KedBg96v61jjoIlnfrjqQusZr2VWluzHUhhIGDhxwEbDog+w@vger.kernel.org
X-Gm-Message-State: AB4q+uFfKnNFeVqOWjwKmq+vcQyqzIAxM5h0SLRApqFQIP7WyRYQ9+xJ
	rr/YZ6/7KkbtX8WWCHi/WH3Y62YNlb6r/dnQWLO8Gb7u7voUQFpBEqS5seEimz6Fo8Y=
X-Gm-Gg: AZFdTZdTTWWqhiXilUrfAG/J15N0OKk8RLLnYKXSPsDgxlw5GSP3/C9ow3QlD81FmCO
	XVynjB1nrwp/b3OaWwX7zxvRJTcsuZUr9emYbUTP/IzCHWIcydyxN8RHHTQAhSU+u0m+Qoqx1M0
	nXOZBAquk0NOVCu3IYTlLvXrHS4+ESm3gpV31035s8y5FtecZPMt6E4AT7nKlhIkuFC8EB99la/
	3QgO8YHBcAM6MfFVmeOxxPQ7CVpH9UvS0Nm57KCfT/d0Ovi40xo2OWuOHDkdOkJy03TN2whox3G
	zfmjrbO3wTpS7lFF/RIfp5SWowRizzbHFcw7TZGeW0FiJYlgXfEhcLOTYPfpKVS0Vfc2GyuzF5o
	R02O9sT2TgrIMnLTWwoF7TD195GeZTsn84bFQzHvFl9J7+VOO0aDxOBfypd8bP+GPH2PsgfMN7v
	5NNrXMrHTXrc1U0bFMSuVVPFUmNUTW9g9bPQExtg2PVVgYIwY4kn00V5HGTzUx/UBi05TTr6PpA
	2n2qU5NSUhvvAlxPnn9tJSXiG0ZzmznrGhSJaX+0B2BCBSptNy8Q9p0MAnW+yvb0SKvF3VfV8kj
	Zh4qOZynNiHxwDSxI/5M+hM5AxHpxYO1vQQnftzjM7Ps37hXopATZeGgt88mEJRBijVBWntXob+
	mlvUyR8+VT7l7meSOd4FL4gBplso=
X-Received: by 2002:a05:622b:307:b0:560:44f0:a902 with SMTP id d75a77b69052e-56050ad2684mr8927321cf.60.1797489671500;
        Wed, 16 Dec 2026 22:41:11 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm37479981cf.19.2026.12.16.22.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:41:11 -0800 (PST)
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
Subject: Re: [PATCH 26/28] mm/mempolicy: make mmap_lock waits for write
 killable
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:41:09 -0500
Message-Id: <179748966985.2329398.7316982823145222031.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The OOM reaper reaps the mm of an OOM victim after grabbing the mmap_lock
> for read using mmap_read_trylock(). With a writer waiting for the
> mmap_lock, mmap_read_trylock() fails.
> 
> However, mbind() and set_mempolicy_home_node() wait for the mmap_lock
> for write using mmap_write_lock(), so killing the OOM victim does not
> stop such a wait. Consequently, if an OOM victim waits there while
> another thread holds the mmap_lock for read, the OOM reaper fails to
> grab the mmap_lock, and eventually gives up without reaping the mm.
> 
> Let's fix it by using mmap_write_lock_killable() instead, like most other
> syscalls already do.
> 
> This has low urgency, as it requires an OOM victim waiting in these
> syscalls while another thread holds the mmap_lock for read. No need to
> CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Fixes: c6018b4b2549 ("mm/mempolicy: add set_mempolicy_home_node syscall")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

was trying to figure out whether we could make this exit even more
cleanly because do_mbind() is already kind of a mess, but i think this
will do for now.  Not a big fan of `if (!err)` but it's good enough.

fwiw i was able to reproduce this pretty cleanly with
set_mempolicy_home_node and SIGKILL, but it's very narrow so yeah no
point in stable here.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

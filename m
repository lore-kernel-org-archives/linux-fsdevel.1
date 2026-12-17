Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493170;
	b=Qq1zckZOJ25szFR6nJuz1pAzarkhjB3laJg22Ak0b+nR0nTQDir1c3PCcaC8cZxWL27H
	 x24YDJ6QMt6jcnltP73DePvyUpPW0JBwxlo4Ds7vhKqIe/cAYH15CMg9sKm47qMqj2JTg
	 3Vja4D6TX1ybpeSxPNpJ5XULvFTRxJDFeZg3CBmljoJM3EgY7ffeDzl6IEkPrTlCeacyf
	 Ti9ZpK8QOxqL8p1JV1YwxFf8dWKxdTTcSRCnXYfy6de7xx7XRkIntU2rALwDxtjffvIt2
	 BawRPClfEG1EiPFnQxXehlAWyJuN+lEvqYVfb7sX1dvhxTuTvR2DCPFHwed/HxJE2lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
	b=Qob/b2oXQ2jU4TDdlXUacMC7VnHcuz9G8PfqHW3zVtRFAOcUSkD5j7eEI06JM9CSZu4F
	 M8fsAy+hNwZW7fmrmsTr2en65rJc0NKGSSe4FBk20Y9qeAwcVNNu4Sp/JkBQ2dQyPuXmo
	 PkCPj7Xnwa4hNAQIJgzb5qG9nrUW+JbDQEw+Nn3ohIhwxnyt9z0FOOZSJMWC0L8BbjVKc
	 se5LU5CiUN8Q2lrEkMsfMXZPM2uEbIDvPd6SAWgW/UTJIaHwTODAZ2XOzZPFIQfQjvC8F
	 P7Ahg+AK1hU0WtUfnkCC9BaZCpbcUvv/rbMaSpYRcsIBSiKGS/bckD90MxHGHEj7yrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yn7jR6mB;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DC0606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 07:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yn7jR6mB
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f20c3aaa5so42547785a.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 23:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797493169; x=1798097969; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
        b=Yn7jR6mBV+pKWG8rcrCNd+ai8bGWakSEpZgox0VEpL87kzGZSM3CKxGQquAX7A5gzB
         DZkrYsA8XSNu7HHQsNqjNBLvf9Rb/2rqu0vN5dV0wObHqZOVees2iqSVM3+m2w3lATie
         CN/BzZMeI/iQ49F6vPw8+WvBwwRoUuKJPoUv8M0DhfpIOs70if24zESldU64Bl+5H3LH
         URvvbz67a8YalRQt0feE5qC5lNO+7Uzh7rG207CWjEtI4B0oO6jRBT3ORO/6LcaE0mJt
         asV7wMTAso2/5LGF5qSJbw7jcc9LSOBNuegh8Sqwvyrmc/OMtARjD/wMt6pZw0Q7aIMz
         3+ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493169; x=1798097969;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
        b=B5HhwYNp6XxN0IJQW9WSq/h05a1ScysDFZ43nlsF1I96QdZcO6Ges0hSU/N576r8jK
         rmTwoGXvd/sgnfur2iXEiuLAo1ngBlWxGwxM+GkJ7iB5l8pK97jxCBWXY04GaWU7XBTj
         ta2hyKAgPqXNvsC5Az87KH7jEGvTJpAuTQ+ala2iSIoef+aTLV2FwNE/1SWlYwJOEWiZ
         RGFzfUe0GKjkLQten/8TpaS+TRL5aUkmaf9rrtKX+eqss973kQHmsmVygWPG7bdN5KpI
         p0JCUSjY7PHx172/rf4S2mkucGdFRC8F7i4tPLT0VsOX3e/hIZ8TBL7GL4jhoA8ukAlt
         zadQ==
X-Forwarded-Encrypted: i=1; AL+hErEyahSEb1aOlEhKyz106Sow/bYTFwc/kBORyf9fYgkV2bFDdod3nPgbecwPMo3vLTqyRO4qsMwnkPudziS1@vger.kernel.org
X-Gm-Message-State: AB4q+uHufzOLJNFuRREWOvzGb3a7lOdQUPJG45ojnIDKPmb77Y65Tfqb
	H3HIzm1CnrVB9/DcIn1IWOAGorbFr5CPNnTfqu0WxlPW7YWd79HirS6H07PgD3MPzWE=
X-Gm-Gg: AZFdTZcdAxmc7TKd3F0kqmSk/xj6Z0P3P+S2oVjRgyXXxZAUaRQLLzZivUmpBoD1JSD
	4GXbA6aHcuduBgmMrjuq1IM3NzMdFJPGK+qwRAHfg05iSfpQKeFbkIUQh9L8TH6AsfLJKMmvgtG
	kufPkPfCEnQELLZ8375zT+TkLjRmQJDBd4PIsJKlIY/1/jWhcpC5SVqOXqz1K+rz0ag5la6jALl
	UJSuJXS7i18yxKUBNuh3V1DIwczVcv7I/EBLQiatrOCVRfExPie507miAP9MqImKC1u4envnzBZ
	ahhO2/p/IahJMzBVNm9uswWkdw7aoZv2WRw3TexmfRt1Wg4Kebmw7oIwHrgAh7sVSuWyGgNqKyk
	t0fM+kAcHcTfCA3NItjNjm32o8JKknrR3EYpmIzTY5AuRFxcUhvCCTI63ZHP64KzbTtNpZDM2tt
	Ynyh1E6EvGBlhKjljeCW2jSzCun81lBWnuaJW/KFsMlzI40prJeLnaxOLI/LZ/LqoScPRWkQWfi
	3MgiU+DraXOTTvDmqMz9u7hufmV9bfbxEyxjIpPPMLTq9Wxi/jyLuWvyXkIF/rfzubkrnHh2i+r
	zf0Tgw/oxHyn6vfNwi9ElwBHKqglyaKLxg55gYTaGEQ3L7ZfiASmwWWKjd7c16yERe/sMjxtVXm
	y6aMr1ovjsGYuyxIunrxVUCgg+FA=
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr150974785a.75.1797493169069;
        Wed, 16 Dec 2026 23:39:29 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581b1bdsm38132986d6.25.2026.12.16.23.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:39:28 -0800 (PST)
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
Subject: Re: [PATCH 19/28] mm/shmem: don't splice zeros for a hole filled
 by a racing write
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
In-Reply-To: <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 02:39:27 -0500
Message-Id: <179749316743.2329398.6992676448439197861.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When shmem_file_splice_read() finds a hole, it splices the zero page up
> to i_size. It runs without i_rwsem; therefore, it re-reads i_size after
> looking up the folio. If the file was truncated concurrently, it will
> not return zeros beyond EOF.
> 
> However, a concurrent write can fill the hole and grow the file after
> the folio lookup. Consequently, we splice zeros up to the new i_size,
> within the hole's page, instead of the data that was just written,
> although these bytes were never zero: they were either beyond EOF or
> contained the new data.
> 
> For example, if a file was grown using ftruncate(), a reader racing
> with a write that crosses the old end of the file can end up with zeros
> instead of the written data.
> 
> Let's fix it by limiting the zeros for a hole to the i_size we read
> before the lookup.
> 
> This has low urgency, as it requires racing with a write that both
> fills a hole and grows the file. No need to CC stable.
> 
> Fixes: bd194b187115 ("shmem: Implement splice-read")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I was really confused reading:

shmem_reread_isize(...) {
   if (folio)
       return i_size_read(inode);
...
}

I was thinking there had to be another race condition here where the
folios get replaced in the middle of an operation.

Found a truly contrived scenario:

   Reader                   truncater
   get_folio(folio_A)
   folio_unlock(folio_A)
                            ftruncate(...) # detach folio_A
			    pwrite(...)    # attach folio_B
   i_size_read(inode)

if folio_A has i_size=1 and folio_B has i_size = 4096, then
we'll read beyond folio_A's i_size and get 0's, when folio_B
would have had data.

The race condition is so stupidly narrow it can only happen
inside VMs - but i did reproducie it w/ a kprobe to simulate
a vmexit.


I think you can get rid of shmem_reread_isize() and just do the i_size
read just before you drop the folio lock and put the min() case in an
else block.

have to do it in both shmem_file_read_iter and shmem_file_splice_read
annoyingly, i don't see a clean way to generalize.  So this probably
replaces both commit 19 and 20.

-- 
Gregory Price (Meta) <gourry@gourry.net>

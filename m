Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249147;
	b=SD7xL/vqjUF10qCeDEYPxgu/TuyuVBU079ssEYVn6PI+3h2e+/bwR9uD0wJ9UpLEuYde
	 LqmBNtDg+6+SR1iGL7eboCplTOykNLuLSDXGyLqBxVBCagel87Fy03Z8lFOBEiNbJc/sM
	 d8uC6+uahbbBSp9MIbAMSiCBrnhtOqTE1gUrcx6kwz8Aorm3GwO0gPdVnCYp1NO7/FPrN
	 c79G++cLgnH4PJCOW+oLJbX1py5DBaVTI4BjbUboilwu8j8Sr2BQ1fxK15Pdxlr1eVTpL
	 eqcGWclTAR/IJk2zn7uZqEex8N3ifO3/Odqi0msW88srb0kv04xFl79A2NgWM0ZrSfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
	b=PNa+Nsd+4mV/YGB4EbkumscqVyWFASrsvXVXnuSABsViIBCEGuCZQ8JlSIcjGtFe3WGw
	 Wx5rBJNxPcY355SHteO02fk8yDWE13S1zlmDFFTHuc0bBezZcLk/eIuy4C/shjVhUEI4v
	 NAi0lIo+R62NQ550FrcoQEvPVEdrPuZd+UXtPFs4wur5I7DOX1SEU96fBoQTZppeU9AnW
	 redxHY8SHuD4RfWaRc9thvHH0OP6bX6C53BcC+2sXWIvUSn5bDTNQwM8CD6G1cQ8KhCuZ
	 yTJq6dAx3IT3UDE1q4k6MKqNueiZkKKKSsRDGjxtRRw7GNo2JFEgPIjpfpKwd02Lvng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TiMrGq8C;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4D9606A32F
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 22:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4D9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TiMrGq8C
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so117088126d6.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 14:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796249146; x=1796853946; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
        b=TiMrGq8CFk/y8VVQfnQAaTgdJXF56BJfYI/GdHZ+MMUvvJX/hBJVHHKSPTupspOJeu
         wjEu2lc+cJPocxE3LwjDBAot732hA1m0dfVHi898m/zqbdxXdQtR6SewPbIGQY3X9IRA
         Y1d1nc0w09E9smZyM49dhnWqVgvtaPFV2Q8Ky1o6IqCLI6+WF+6aCfbKCcVEE6etqHoc
         27q1wbU1WviFI7yEK9nDXeA6+5cifuMKnqMUFQqxJnJsM23pFo3GZ9EI6L8N2ucUxNPL
         ugPSMUpaFbD+9FAyr+2qi6PYZqjDmyHf35MHgdCtOTpoWO/7qV0ZX40AWxtj+VJ/JoPP
         2plw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249146; x=1796853946;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
        b=UHgrb7k6u0phAmumSHE7Yb7Z+jsM1pNQm6t1+Et91VKlPAUXLQWB7zgfuBRcJvlI1q
         XsZxS1hKMjKCw9L1/vqPt4RbZ2tXm90fgzzowGDlS8CpmYpAX9wwEPu/Exy8/e+zkL76
         +1DKXf98Cr46fa+ku+GuWS/RwqyH1T0xRcprwdhElAzs7d5dUS80H+JYvqUbZUTqeddU
         +tn/PdsXgPFzWr8RiMKM4i2KndhXhRsDz+84yKAoo2CmmNx1JXdimrJeDlUv7WhCDR/Z
         yHxNbTUw5/AjdKWGa3V3ODz90jU7XpfZUQfWrHsa52uhRfTgXakzNzpRgI8NrTbZF2JX
         tAmQ==
X-Forwarded-Encrypted: i=1; AL+hErF6UE8vH5fWskkia2qwek6T6JBdJPu8znqjBN2Xo/zR5mq8WnqwwM7oBq5IBMYoWCXc0W9nOh2m3abAtwxX@vger.kernel.org
X-Gm-Message-State: APuU4Z9wWO6WrzPBXWqtFKOkybOTp6MfpVUcSmMW7/4g2om5kOnpBOjE
	flIj2hAIlVWMpTA5ZKPCLUdI+fYlFCHp9j+Z1CGJT087iRGnRZzJpCOpy7tyJZjAQr0=
X-Gm-Gg: AZFdTZd67cVLW4pe0E0V3OUg9f4+P45OCD5WoTZvjuDZqQ+6rgHkTCdrNY0ffOzlZ3w
	fw1HSU/ACwTNKOO8KlvTf4NXPolqcHWS0VQ1W8QPxiAfe48umAGubPFiFMD82eRw27go6XfYefs
	Wur6kjS/DASOM8RkraSfaLxI7qtw76kuT4Uq4uXWTK+Il5dMcEUrjWoK4MCvF8qvmAHYvExOAfo
	bV1RY0naTJ3fRdnScKOzVfg/2/GiVK5r0UjQ+hOtWqEX+OCFoLuyaSfmPRAwt7VTpnlhvs5ZQuG
	gya5cEWBOrh5gK8k/Q4WNF6jqOqttFuJVrlb/7ptGZaWHx0MMxXxasdJrk5Tms4cgycSsU7NIvw
	9aTQ79k5xlMJ/buZJH0dLnuvFbi0XYUN1TTBdOucxKgKz2Rjqz1anbIHFql1V10P+j9VwawjT4E
	bhPt9tBX5Ed+GhefgmVUf7rGpZAudX70e77aKo6stUnFyqF70/ARRj5aS8B92dLELdOWbvP639a
	s5Lh+mSHC5vCCz/g2EiNdzZxkznrXvSn6q7iWv9iArM0Zelac24YHsbH0aDFeUadihhQhWYOz1a
	OWIUQX5zqCr6t6Mjb1xlLh3T89P7ZOkZkqDBjCxPLHOiRc2l0UKehYFuzEBEuEBcvWH1mswOkkR
	MDzf/5TE=
X-Received: by 2002:a05:6214:40c:b0:91c:81c4:e662 with SMTP id 6a1803df08f44-921349d1bacmr779593116d6.8.1796249145707;
        Wed, 02 Dec 2026 14:05:45 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217c38f19csm214766566d6.26.2026.12.02.14.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:05:45 -0800 (PST)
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
Subject: Re: [PATCH 11/32] mm/khugepaged: store new folio before adding it
 to LRU
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 17:05:43 -0500
Message-Id: <179624914335.2841792.4127747354008823986.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() adds the new folio to the LRU before adding it to the
> page cache. If SHM_LOCKed, the folio will be added to the unevictable
> LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
> evictable again, and can miss the new folio:
> 
>     collapse_file()                  SHM_UNLOCK
>     ===============                  ==========
>     folio_add_lru(new_folio)
>       /* unevictable */
>                                      shmem_unlock_mapping()
>                                        /* misses new_folio */
>     xas_store(&xas, new_folio)
> 
> Consequently, if SHM_UNLOCK races with a collapse in a SHM_LOCKed SysV
> shared memory segment, the new folio can get stranded on the unevictable
> LRU.
> 
> Let's improve it by adding the new folio to the LRU only after adding it
> to the page cache.
> 
> There is a more fundamental race that must be sorted out to fix this
> completely: check_move_unevictable_folios() skips folios that are not on
> the LRU without taking the lruvec lock, while lru_add() checks evictability
> before marking the folio as being on the LRU. That affects all folios that
> are added to the LRU, and requires a more generic fix.
> 
> This has low urgency, as it only strands a folio on the unevictable LRU.
> No need to CC stable.
> 
> Fixes: a2e17cc2efc7 ("mm/khugepaged: maintain page cache uptodate flag")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>


Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


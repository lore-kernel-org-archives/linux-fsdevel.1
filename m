Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982886;
	b=WOmjhM7I28um+nzDmUI2UQTf9ZFoheySFaAveBlR2Pf5dF/7THOI6pjLJ5LYoIMc8cuG
	 i0j1uoiaXhz9RvPEIrU9Wg2fZDzl4/K05dymj5ayuQINpcZhOQ93bQy+pC6bJEXsSVxjE
	 YU8uk23v3FzoYGi3QZY4hRkRR6hQZzr/kVo09Y5HvwYHLFXh18bLIDS2t5NHQQU1jEAoh
	 sBy5pVmRqhTL+XnL2S+rVcLxUHIPtJvc0dy9k8GeOHLGpdHHZMcv6No9nX8UrwivKkv/g
	 iaisjNuL8VyKCB5ir+NwP0WNwRJmrqENdlDoRmItBUgUOAK54GlN9ebmzmOZ2+B99Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
	b=FtcNVv5cUNNvrapeWqKDvBULPhjW0f7mLBxe3szud5sPKUDfz5Ffgl4Oa8ITnPap1pMz
	 E4GfUKsWE2nNZU6IKqhMe7YfJsDL/zY0t4KbYw8ba/CyqzoBxQYP0ipg0pnwKneAlFnPn
	 MTSHdwFqbD1nNjGsKzpw0TmFjqYZSYeIMd0BIFUuXggBbddAblCc0UKf3epjTYBKe5AM5
	 1AF5+uf1MT6UmPT5L0yHPl64eZnd53AuzrdU6uQFTn3178LWIaYuxcib24Y/WQr13igeT
	 R3vLF+1ru7KDyGOOnX1Z/V9bz0+HAj63iKcuRRFkhMl2JhIgsW+yhv3fCJeB8VQC/AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5Au+v8z;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69C0606A31C
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 20:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E69C0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5Au+v8z
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so68672145e9.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 12:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982884; x=1796587684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
        b=W5Au+v8zPW+75/DdgAjqAGcGDqYnCH/h6uXI+5Rve8PlkL8pzUQH75if2c8TH9QaI1
         NYXPpdpEMkUK8+eh13NgkPzlXCjf2+nkmBHd92Iq8YGfphmYn+HrLUhFJw26NZGI1ZpW
         /OH/aPIw7mMy1SSgBAzAv167/6FDHir61QG9UY9xJENfecWjCcrVKvTvAPyDeKOc/NsN
         ZW9u6VQqwEKjUaGWAFw9aUaGYC9/C/CkGJ4ZfjUXK5OUWvuK9/lOTU1E2XGKf/k68Boc
         UW1qNkLa4rwmyDTHjJnIF8tFkXENvls6AlCPQNd5qNrfhnr7F6zU158SQaAGuHVFzYJT
         9adQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982884; x=1796587684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
        b=lDCMU2KgAMyQfykOWzEkuqt4umpeluJ9XNhCYAtNiS1W5pqY9/fHnHeDZX2vFeRmcn
         VhtuEmUs0CYtX7XhD4onVmo15y0bAfnGiD9LpatPozDIiY/MTOprAHj1y0ID2H6doneZ
         i/ZcI6+/sOFlvin5AjHhKCYOiiTu0NgT07YDgbKv7C4Ooyge85t7Ej7am8RbUmlWNbZP
         2RZ32Ut7dPsXpLBFhEhnW5s80LFM/z/y0N9+tCRqSHkKymvrOaU9XUEC0JgXGZ6r0LNF
         KTcPLXTWgVocwXMfE8f8yqdPUTezC6G1sQBt11AlbZafi4L3/BkUPMaPVdWntji/d1IW
         SsLQ==
X-Forwarded-Encrypted: i=1; AL+hErG5uIS4MALqHNiUmZsor4lQdXS/DNUhIsM+ju77pFriO0M73357G8HeWOMe61a3kGJdFmJXsngSpKpJutxd@vger.kernel.org
X-Gm-Message-State: APuU4Z+oxNZfH9ylOZUEBMWzCe+vd+1rHco+twR4ywBIepzzbe4f4yhy
	Vilihov4uHjo8xGve3E4Dul5TxXjL9RGb1/2GrQsQs7SRU+QDI2/JZ/y
X-Gm-Gg: AZFdTZfU0up1j4HthXCfLoH/Mr3XUZ0uajp1yGykebqmY6M7ApE9UZRgD4jKWayThk7
	hkTxxfvqZCFD4tjcchAeYVWc52UTwxGqpANbwpZnHpbv+mKqcLIxg46K8D9N1aJg7/3D8zbOcez
	qtVIcOate4gSMRyUfWdv97ujjvfwuTduxufCy9G9n9uekh5ixTWuhaji1eBRsWmNeq0RELylFif
	cmF/spVsbe0k/3uBFsr8c5o0SUaUo5DN+6F7F1Wdt05PitwYfJFwaGHbfnZ8skk6UeBVDDQwHH8
	7/vTvm8yjwQ+XeElbDagiUS1GUL7qBYAaWOu6L7Pry5zvyxhgmVYnb9gOg0HKSCdKvSQM6GkXnA
	BgjBCNoLCazlJEPs36nOheB3TYN1q4shW4PNu8v5XqPiS+gEvEsd9OtYrPwY/Nm0z68t1pJB1h7
	ooYEMy47CwUP+Gjs8aNVAAknbKwFpP7XUB9QqFL93nsQ/93Gxq8Eu5GZJqZ0U1b6AIuHLPQd46Q
	qr8G1u9OJHjX64d2LfjjEBqCy5oBD+ErfodhMvww7UZJRX5lWJ/6l7neOJuJGu8Vj82TLFprN6y
	X5aXzb6TZM0oq+LQCmP3nFfxZFM6eoLHpsOp66pkha47SQ==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr653389555e9.35.1795982884129;
        Sun, 29 Nov 2026 12:08:04 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm835478825e9.15.2026.11.29.12.07.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:08:02 -0800 (PST)
Message-ID: <a68e5d5a-fd96-458b-8d0e-97380dce0f46@gmail.com>
Date: Sun, 29 Nov 2026 21:07:58 +0100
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
Subject: Re: [PATCH 09/32] mm/khugepaged: check for uffd outside the i_pages
 lock
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> collapse_file() walks the VMAs mapping a shmem range to check for UFFD
> missing registrations before filling holes. It does this with the
> i_pages lock held and interrupts disabled.
> 
> Consequently, a large number of mappings can cause excessive interrupt
> latency.
> 
> Let's fix it by moving the walk before taking the i_pages lock. Hold
> i_mmap_rwsem for read until the retry entries are stored, and take it for
> write when registering UFFD missing mode on a file-backed VMA. This
> prevents new missing-mode registrations between checking the VMAs and
> installing the retry entries.
> 
> Move hole counting and retry-entry insertion into
> collapse_file_mark_holes().
> 
> Also pass end - 1 to mapping_rmap_tree_foreach(), which takes an
> inclusive last index. Otherwise, a UFFD missing-mode registration
> immediately beyond the collapse range can incorrectly prevent collapse.
> 
> This has medium urgency, as unprivileged users can trigger it.
> 
> Fixes: ac492b9c70ca ("mm/khugepaged: skip shmem with userfaultfd")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

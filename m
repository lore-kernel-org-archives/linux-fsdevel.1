Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984388;
	b=fRauJohh6CbRhg4vaQhABDfpG2jxxaUXvhMgmfq25FHYJrEiDMYfYy8I1N8MLrCzfsF2
	 bV/zfKb4FKkDmQQIs+agnqdv6fhfl8xm9LmzPhJ+2bHVLibd+SsYg5BjlxyV8vjFhKZ63
	 cl3IV9SXl1s1epeL1KYEBOBkzI2D8J2u7J91zFtj0KFsQHokwMf1gULsDXjGflygZQukC
	 rpUTWpA0w8dOLjt+Yx2VS5va/ZFbWjc5De6ZjxZZTfrVM5ANzZgEHQSs3zTdCctLBMdHp
	 vdF/UWUEOw4CCF2ngjZtNy+KGt0llsWsEW91azE23dcx6rwByxujJIcHogJrfp81XkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4k0uZBXd6h1HrgiDdv3UL7fM8P3iQFAgbzHSgHs7TKg=;
	b=NtAhNHhaM8OVuzJdF/TQ0K8T/uacVTNGeLnJJ0ylQc7LOXfzonHOampkYMcrh/ziPxYp
	 UDMYsE+zx6vUfVoF16BK7d+P7Xk16o2iqUocTa8Fj4+G9A8zkZvINEH58I5toN24v5+Yj
	 s3SVCK2h/2C0G9A5Fz8T8g5sF+oiajPWOGcAUIuzInRn1biXU/MQnM2wkOIFEMgFvy4UB
	 VB/DAuvSyxa0Y0Qd5TiV35bZ0cFYK2eotr6CuXxu3WqPTmOaLQWuxvgukm/U9RmDl7i0p
	 bh37M/2UKD9u+xVhTM1SYxnucr2sAOI3wOIaf58MQWCnJXRS5I7BlUrzuBb8FWSIMNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e1Zg/tsk";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4B6606A327
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 20:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4B6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1Zg/tsk
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a357b1c649so5551475f8f.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 12:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984386; x=1796589186; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4k0uZBXd6h1HrgiDdv3UL7fM8P3iQFAgbzHSgHs7TKg=;
        b=e1Zg/tskqHurzixCYh59DIeikjGq/20gtlyrNkXdQmBiaNCVe3Vcxd+rRCUMEzLB+x
         b5K/jVon+bLSLMRPe55DthtomOUXukca/XCssct5ELUzGhqDUkq0H5xyQAVKYmmGQNEb
         IOqpErET+qbZAo1bS7reMGCgSiRfEVA5eucn/SmYHRHUm5EKK7JWzAJwihqelemBeIa2
         d8pnWgHv2zTlNXZJaTtumuAvf3zUJgFdQwai0c3L2EHp4gCTaQJTD1goKEGSdqDjhFNg
         9+w8i4bICd+SzgLkNyo+/rTmicYh16GDfsGL0wScWBT+Hvz5jlZjiuhABUsusY1P5CZE
         UBEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984386; x=1796589186;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4k0uZBXd6h1HrgiDdv3UL7fM8P3iQFAgbzHSgHs7TKg=;
        b=FpWlilff9I0brxFHp60MRzi0JBbOojjCJzVaEUYxP4kyhymr62jiTPaYDtmfh1Cuv1
         IFLzDVyhylY46K+uOiPtYEirKZ+gctEHRQgwKT0qMVyN9hp4G99TxUrnIX2jRtcsFL0N
         2v+V4N0hhNT7oxzLA0rSMtu8+5wKQinBe4LwjD8rFM3jqmU6Rzh2tUNvxC9O8AhbCAf/
         bA3oSnuP9GxqCiQ+HsupuDm1TmQa2rFLYEzQsqBJS0pbOy7BKhSiXwM/EBWXlcGyZSZB
         uIJkNh66tP/ltqlb8D9UWWpNV52CCaKV1mlFRPYMrlwaOkBtVFq7TVve1ZAH7yAIj9lg
         +2EA==
X-Forwarded-Encrypted: i=1; AL+hErHLAxeNAjGlFqmmxPkzH0ey9qK9p27PIkBbxypWo7TdeTAQCBIV2nEiTS/g41Tw6m4MHeC6Pv/TbGb9gV1I@vger.kernel.org
X-Gm-Message-State: APuU4Z8vx7RvZfP5X9TIFB58x3MUsOI59jFS7gkB48VG9f8+SDgYbUEr
	yY78dkop/mzAIIYwEwFPqwPDpFo1ix0z/BPQHou3DJxbqvAVaMW75Ybs
X-Gm-Gg: AZFdTZfaAAYpocC1Ty+MAZ+BAhZZI1dphpuhOnbt3apMkgg4X5nnGCMZHWPJvCpyzrc
	/SVuTS4mSltLhf2+7D9DIUXtW1zy5j6i8Veo+50FjipyBcW3dvx1EID/RmTFaGN0XWr22qz0f+B
	EccNbzzexwBG5fYGeYVItZFJo1pj4YA92ypn5H/ey4SLJlf9+d2P8oVZh0tIBK9QYRP26EpqTEw
	GN99mP6B07GsCSvu73neYmh8GApx0R5gx4LP3eiXN20EQvAYpe/Wf+8uFv6QULMklG+g24Ah5R0
	u2yfg8fFZhKsJhZIQCSbxLSZnjXtE66fzuBo7Zvqj4QOpGJqjBuQy0wS3v4gkZCQS/GB+20PmYL
	onuUCjg+IV6nZtO6xl+n5p1KzKS/viWPZshIcfsetf/32bJE6oXZ1lXcuP+WM701/KGN8t9dNrP
	eoC6ymzCIJr58tY3o2XQxw1vw/RsAHL4pH6fZXG1Xl6q9Z4iADo0pepwaXknSIQea/GfKFsSCdb
	ExOnCSzDpC8BX9scqxBggasNxiR1rfP0KLPqwViCegSLF8bwwgrhpg+yvT5im8htyDZ6NujEXAR
	OKfShkAzy4AP0ing+MVmaPbS
X-Received: by 2002:a05:6000:2883:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4abab02c469mr59645294f8f.2.1795984385748;
        Sun, 29 Nov 2026 12:33:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm62177808f8f.20.2026.11.29.12.33.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:33:04 -0800 (PST)
Message-ID: <15179680-6b0f-48a4-8100-ba63a0e58927@gmail.com>
Date: Sun, 29 Nov 2026 21:33:00 +0100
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
Subject: Re: [PATCH 14/32] mm/huge_memory: split huge zero PMDs on unshare
 faults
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
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> FAULT_FLAG_UNSHARE breaks COW without making the mapping writable.
> Unlike FAULT_FLAG_WRITE, it must leave write protection in place so
> that a later write still faults.
> 
> A read-only long-term pin can trigger an unshare fault on a huge zero
> PMD. do_huge_zero_wp_pmd() treats it as a write fault: it marks the
> replacement THP dirty, makes it writable if the VMA allows writes, and
> drops any UFFD write protection.
> 
> Consequently, a later write no longer faults, which, for example,
> bypasses UFFD write protection.
> 
> Let's fix it by returning VM_FAULT_FALLBACK for unshare faults, so the
> caller splits the PMD. The PTE fault path already handles unsharing
> while keeping the mapping read-only and preserving UFFD write protection
> and soft-dirty state.
> 
> This has low urgency, as it requires a read-only long-term pin of a huge
> zero PMD. No need to CC stable.
> 
> Fixes: 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

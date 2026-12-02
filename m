Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233854;
	b=pRrQB6ZEiLDOMC4sVyfEmZBXbIleP4l3zKL1+/DxC9Rk9NjeDfs86tMch6NIAR5PpA3i
	 pwE7zhSDNy4548FrryZ98Y9hbVx09/IswoGa7Vpt5ZcXDaHTLbrnUBXPFSnacAajvp+8X
	 s2zrB1COuas1HAvaGaX9pmh1nS7/CVkPlQ4dNvEPEGXauwnkhDr4PJ+ncIBXAybo1iZr6
	 9neOLjE0qBFoF2Vn2qpVQBZ1xzHGMmfxaIxtnm2BCVNa+y/swrjDYZjIAzNwBxK4pLtHq
	 ZzMqdnf0YLxvkb/Tt33EH+RZAZ647BiERszOdhoKTW72vnQtOzsReuG4JTrjEzClEdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233854;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sdMCfJjGQWTE/JQzJ4FnEGrNWVc/e3Hh6V63QQhJdNw=;
	b=HvN3E3aLN5nxAAED1VqNK/XoX9TYkdrYqUehBXvUmxT1Awa7C3ytTgtIUG0BXrwG3T2g
	 +Qre7nEkimzSa12/Xb2LPFKnOx/OKHDvYaCJVZNRce+lm50s55H/TmJN3ZCxyzoRuQ3ED
	 c9NIp3bi/XO+HkUWNqUxLWKC5WnWLphf62il1CBFrIaO4pQx204mgDbW9gmh6qRjOjmfT
	 NUcd9thyplP83ZxLt/p7bkrH3zBd9SA0esm1Xtg2oplSXQLc8Rrroad9Jk7V+XGIjbg1h
	 9e1M25CaJrsct8p5oQ0KepyQKUVExRirFpyQRbJaSpy6/1BliZrxVNNABbe/Z3vEECQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cw3dqHYO;
	arc=none smtp.remote-ip=91.218.175.164
Received: from mta0.migadu.com (out-164.mta0.migadu.com [91.218.175.164])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DA3606A32C
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 17:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DA3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cw3dqHYO
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HuB+UQUheMCLRULcFqTTzhzMpZcmK4pvi87hkQ491qU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796233852; v=1; x=1796838652;
 b=Cw3dqHYOlqdfPrGpSHNcQxl4XbOe1OkpOjzgG6ckhbpSyZJAedyRzPqFRcHRfLok58xuygIn
 jYO8fC5gXYKb1lnPShLhfCOqM+pahVaLeCF0mgVqFp8tC/CFMsYJnpxOtPr7gDvIRUO1iyiQQYi
 3u2YJ4mpZ1DGlM9d4GPN89CU=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 049d7c3ff86b7275;
	Wed, 02 Dec 2026 17:50:31 +0000
X-Mizu-Trace-ID: 049d7c3ff86b7275
X-Migadu-Flow: FLOW_OUT
Message-ID: <47d8ddd1-7056-4707-9522-21cb70c99c40@linux.dev>
Date: Wed, 2 Dec 2026 17:50:31 +0000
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
Subject: Re: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with
 interrupts disabled
To: Christoph Hellwig <hch@lst.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk, hannes@cmpxchg.org,
 jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu,
 ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com,
 bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-4-usama.arif@linux.dev>
 <20261202162144.GB4653@lst.de>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261202162144.GB4653@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 02/12/2026 08:21, Christoph Hellwig wrote:
> On Wed, Dec 02, 2026 at 06:24:38AM -0800, Usama Arif wrote:
>> -	if (in_task() && folio_trylock(folio)) {
>> +	if (in_task() && !irqs_disabled() && folio_trylock(folio)) {
> 
> I wonder if this should use similar logic to bio_in_atomic().

I don't think it fits here. bio_in_atomic() answers whether the
completion may sleep, and says yes whenever it can't tell, which is
the safe default for deciding to defer. The drop doesn't sleep: dirty
folios are skipped, mapped ones are kept, and filemap_release_folio()
gets no gfp flags. It only needs task context with interrupts on,
because folio_unmap_invalidate() takes the i_pages lock with
xa_lock_irq(), so preemption being disabled doesn't matter.

Copying bio_in_atomic() would also stop the drop entirely without
CONFIG_PREEMPT_COUNT, which is still possible with ARCH_NO_PREEMPT:
there it returns true even in the workqueue that BIO_COMPLETE_IN_TASK
completes from, so RWF_DONTCACHE writes would never be dropped.


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686118;
	b=lGIfJMMHchYQwKf0WZ3oCeDYzajEhHeiBnOpSSZt9nleuZSd42MD5iIdjK0VvoJEBJQ6
	 Wwux0eEOjXFOHvnYctTaOx6qzMl3hFEsP+UPw0WwSe1JtV37mu6WFed4DBO2alMYpPGOy
	 4oJOF16pUreBJ0NbTHKXW6lrh4WcrYhOcXF7qkyB4JhSjCAZ38L4yEX12X4iBsDf9R1MA
	 495UW3HwCxZAkxt3LJ/X+mfgFofC/iwerCvu+C5Z0rlPQEmsXhyECtiOiAZ4XUEDYKMfh
	 HuCSDME5wiohmkRg1/BU+J/NUOJeA7cqYRSI2dR6HgMpcN5NETszjyIw3B/Eui/KK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686118;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4Nv6l+JpcfJ6/C4C/Xx18omHmcYP5JOnqx8Mo6F75nI=;
	b=dCVYqtefHqUiKQ2t4zWlR9ze4e3BQYx2i+yPkScyczuv9Q9veIRsmk2uhADhQb112bDV
	 ELNVQ0sP0YWjuMeQGrW0RbWqLADApkj5iR4ZbbgYNftfBUwSJcEk1SzuQvy1wek4AiU78
	 dWOn4AbNYLiDUQsGtMq+lOUFOIywG6t+lpVj52QDdGvMALdP079nfD8H9RctpHAyvRbcs
	 j5naOzt6TU4qOXVX42u/z7Q3yxkhU8xhj9aaUGSjKOYWUmoRhHPheBvJW1F4AuOdS5N6h
	 3HQU9bIySETC/JDMWqRmmM8cxkzKyO31IxJjoNlzf5h7LBXJ0VvbvsWk8VtGcY2mcww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="F/vUEkl9";
	arc=none smtp.remote-ip=95.215.58.144
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EC3606A334
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 13:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51EC3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F/vUEkl9
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4Nv6l+JpcfJ6/C4C/Xx18omHmcYP5JOnqx8Mo6F75nI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797686115; v=1; x=1798290915;
 b=F/vUEkl9KTA3yCVhpqW8VnmXP1qA5/zcIvzipfheAILo0+shsyz6fvYNmj47mOlbT87WH3a+
 J0/EjdMWHRZDql8KVYFqhGlS1+lscm5LOzgh6Xt2/uVitAJ8yRbOJh73PxwGMTtGC4hniRIDl6P
 4cVMyoSQ1QKEkY5BFGYtCZN8=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a8ea9eeaf45294ac;
	Sat, 19 Dec 2026 13:15:07 +0000
X-Mizu-Trace-ID: a8ea9eeaf45294ac
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
Date: Sat, 19 Dec 2026 21:14:41 +0800
Message-ID: <20261219131441.36408-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Wed, Dec 16, 2026 at 09:03:03PM +0100, David Hildenbrand (Arm) wrote:
>When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
>device-private folio as a whole, it tries splitting it.
>
>However, the fault handler already holds a reference on the fault folio,
>so if we take another one, split_folio() will just fail. And even if it
>succeeded, the lock and the reference of the fault handler would not move
>along with the fault page. We really must use split_huge_page() on the
>fault page instead of split_folio(), like migrate_vma_split_folio()
>already does.
>
>Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
>so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
>splitting makes the check for pmd_none() unnecessary.
>
>In migrate_vma_split_unmapped_folio(), drop our reference temporarily
>around the split; the lock and the reference of the fault handler stay
>with the head page, which is the fault page for a PMD fault.
>
>Factor out lookup of the fault folio from the fault page in
>fault_page_folio(), so we can reuse that.
>
>Reproduced with test_hmm by faulting in a device-private THP with
>HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
>-EAGAIN.
>
>This has low urgency, as no in-tree driver migrates only part of a
>PMD-mapped device-private folio on a fault, and only test_hmm falls back
>to order-0 destination pages. No need to CC stable.
>
>Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
>Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

That folio_put()/folio_get() magic gave me pause for a second :)

Reviewed-by: Lance Yang <lance.yang@linux.dev>

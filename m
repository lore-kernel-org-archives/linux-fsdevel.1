Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861646;
	b=XtBlypcTZfzUlTR3GIw8PIq9Hr7I40q+1pXRgjRlySEZEI+1U0U2/dlRbwXHxatIPIHI
	 41Xr60VNCF58s4UQzHxMsUxsbo1tiCjcKdHEfwKO6MsYFs84T9MQ223r3H8QnPL5WwwTW
	 Z7czxnLMDiFxHoZP8fyb2xuQRwP3h0vfYg+oe4QYWpT0i34EpmOer2YQCN84jAHgCzhQQ
	 syN8q4DvIqBcXgbdrs7RZDZoh2k6bj9ywGR8GN8y5t8MvMOACOEeFTpJM0Gg4XO3mfSPF
	 L9odS1UwkMmAnd8RLBqSPHEiZS/63/aUhrUKsbXUsEu/ODRRQkI453i9sFeBsf18qvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861646;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+qDLpaH0FbLKUF9e97Ixl+Zwk8DBHqnqfqBzLHmwoBQ=;
	b=4sfzSD7A+r1xkK7D9ke5KWwhjwigOaTOVaSTN+WvvvLh3ATxk645KCXRsVgACUpDbt1/
	 RJZih/zEaKD47gvnkELz2RXc/MggE+TS/mIG0lDm6uQiVqXM0b2ByA52S7RUnbxDtZIN9
	 LCrF2u8BqzeX0GTYSFipOb4+yzNVmihsw2Q761opFClImRQMqLoSNI8jvpc6i3GqfWlyt
	 v3fC3sjE2CG6U/p8oBhtvAASMP1ldXtDuTCbbftTa6c0W0+Bn7zQN3IoiqaPhrvgs73PY
	 E5OWIJpW8Sa2XnjZSS11rvJXPFIbdA3tct0o2DpHnc4CUUp774VGBKzk71c+A4MFWYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPXi4jeC;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945A2606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPXi4jeC
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+qDLpaH0FbLKUF9e97Ixl+Zwk8DBHqnqfqBzLHmwoBQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797861643; v=1; x=1798466443;
 b=HPXi4jeCvVjFha8ubuIYpmBZ5ezDcxg1l8HcDWtYpQBXcTFxqkWmz9nYeXlL9ryOXAnuDheh
 jZu+7heayqYblkdajWiWcYlmpM2LmhHFa4YAXIG2kD0tM9ukUTlkPCdTgzxJGKVJO5p5QkzCleE
 7x5d0IDCOZifn1cNDQNaWebg=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5ee0190c104cbc56;
	Mon, 21 Dec 2026 14:00:31 +0000
X-Mizu-Trace-ID: 5ee0190c104cbc56
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vishal Moola <vishal.moola@gmail.com>,
	fujunjie <fujunjie1@qq.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that move backwards
Date: Mon, 21 Dec 2026 09:00:20 -0500
Message-ID: <20261221140020.40770-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 09 Nov 2026 05:34:10 -0500, Qiliang Yuan wrote:
> A reader that walks a file mapping towards lower offsets gets almost no
> readahead from mmap faults when the mapping asks for it.
[...]
> MADV_HUGEPAGE
> became much slower in 7.2: since commit 0b9c0aeba938 ("mm/filemap:
> count only the faulting address as a mmap hit"), the PTEs mapped around
> a fault no longer count as hits and PMD mappings never did, so a
> backward reader's mmap_miss passes MMAP_LOTSAMISS after about a hundred
> folios and readahead stops. Each page after that is read on its own.
[...]

Hi Willy, Jan, Andrew,

Gentle ping on this series. Patch 2 fixes a regression from 7.2: a
backward MADV_HUGEPAGE reader of a 2 GiB file takes 42.23 s on
v7.4-rc2 and 0.58 s with the series. It still applies cleanly on top
of v7.4.

Any comments would be appreciated.

Thanks,
Qiliang

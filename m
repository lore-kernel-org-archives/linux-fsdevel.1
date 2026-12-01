Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129280;
	b=ilPuq7lnAXPorJjpuaS7X4LePgVfG2t2EGROyIleDflCpq9t/zXsAZubEo2GoY3FjpON
	 FSjjBLrQWOBXhN+HOPqfo55thIJkL+R6iv8Li7kdasMExmlk6658txOunJ+1LsLGY6DAo
	 hp1C88KW2EH2Gww/bY2dhg8gRZQYpS2OQ6jyEvQNT/4Gb0A9qeqR/XWLwu+mk0/gXY9cu
	 ydZTW0hXSQ5gBcoleNfNM1+dpxEZ/QHZAEsiMkBEBmsLhFP/GUFm/TA9U1S5k6DrL0XMZ
	 9gZ2OkWE4X3+UECb2ugih1e2Jj72KITxupp2cial2CSItWWbSUA7naGM2J55gQCZBQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129280;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=qSRYW8Y0RJgHMuYmlcjPTlWIESBywsg41Y6ccVSVxEs=;
	b=HgbQM7e/YG0xP/TzuMnEx/DC9adHd9Ue7TQuKPsmJzxwH467qYtuvCxpMzfxcUJMXomN
	 ppv6KBSTMCShB3xnX3g99tyAjsIc+JbuovSl1u86efh7FEd84QrClwVtJef60ESi5wy/O
	 R5M+eBqPC6QJFVIxbZzXR/cZBG2ebe9FtaqMa574e7pwnKQfY+Q1Fk9Gdt3xqSUzgz5NW
	 yYbJf3s+Wf1vVDSaNGZMNwd+q+lD8Alva352eOVJZ2RHsdI8hm5STLO2ifjXRR7bEogq8
	 +e7xN3ly3eOdNNznWcIhI4hNz3ymP+7KLOfrwSxhZk5NgdrLDbFqu+MzuYeMgNMqWxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vbqqvs+V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091BC606A320
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 12:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vbqqvs+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8DDA1F00893;
	Tue,  1 Dec 2026 12:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129279;
	bh=qSRYW8Y0RJgHMuYmlcjPTlWIESBywsg41Y6ccVSVxEs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Vbqqvs+VV/C9YfGOw8dJ5cnV6ntcxMVjBiAz6ShJChL0TXUhjwMnU4tIZQgxl20yk
	 J1FRZtnaM+0g4rxW1TaNh6DytodspuCXzUv9T0Pjzrp+3/80oN5t7YGJP9yMGSJNpM
	 D5IqUzZHqIp+/jkuoospK3Htt41pBha8vFyGUmsQESTp6LX0K0txLY3Wt9fA7ttTm+
	 Qe6EJ1/B7KrberU2JqvUZ6U8DJmIPkt3hsc/Ime50T+vYl9y+MesCnsefboy85OvOF
	 zD17P6NfXIttH8ZF568p9TZJ658UWnKXG2w1mYgq3yiiXVlxzpOQE7JQvSJ2ZUO3pH
	 TxxZZmpX94ezw==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Zach O'Keefe <zokeefe@google.com>, Hugh Dickins <hughd@google.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>, 
 linux-fsdevel@vger.kernel.org
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
Subject: Re: (subset) [PATCH v3 0/3] mm: don't allocate page tables with
 the folio locked
Message-Id: <179612927164.21369.2577887215549705002.b4-ty@b4>
Date: Tue, 01 Dec 2026 13:47:51 +0100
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
X-Mailer: b4 0.16.0

On Tue, 01 Dec 2026 12:53:18 +0100, Jose A. Perez de Azpillaga wrote:
> David asked for the remaining places that allocate with __GFP_FS while
> holding a folio lock [1]. The fault path and khugepaged still allocate
> page tables that way.
> 
> Patch 1 allocates the deposit table in do_set_pmd() in a NOFS scope.
> Patch 2 does the same for the tables set_huge_pmd() allocates.
> Patch 3 makes finish_fault() retry the fault instead of allocating when
> the page table went away after __do_fault() checked the PMD.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: thp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[2/3] mm/khugepaged: allocate page tables with NOFS in set_huge_pmd()
      https://git.kernel.org/mm/core/c/5e61c548

-- 
Cheers,

David


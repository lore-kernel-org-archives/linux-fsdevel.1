Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132040;
	b=jwCivZphG9AprY17s239t/zw3fn339590Q27awjnFj7Dffo/AL55Ch4CwRqoqncBMb4j
	 pMogLaJGQmOWsSCs7PkWTTzorpEfs01AlkCxqGN26WjLR/JYW4O194Vl6J7iPMKnFVGZ+
	 uTUqHCHjVRqYBX14WKH/EMxeg5X7eFTp6CEwI/3aET5c1OS9hy3AdqhgAkTzl3MfzFYTa
	 Fkvx5vQxZP5RwV3wk2dyjKb6UckYaMhPSaPiNMCB+L/kx9HeoLalttFDlOC4akTTFRfTx
	 5GTLUQpyC+DYOJpsYSe7z/aWSFJ0kIQF4VFIt+/lNXwAsZtootMPvp3DiyQ313klEtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132040;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Lzj31zt+wR8e1TRzvmv80i1dPkUK4rceSNbOXLsyRu0=;
	b=TWJyjq+VRftxUHdqOhl9H89qCT7jV/Wfqd1v0UhTGs4IP3rrjU8JPWuy1zeEjWlgmEOV
	 tA0NsdGifY9H+abNBiuV54fomSmttgwFqzOocM36DCtvcehttJVJ6cV1BVtl1WD3E5H9h
	 jQpUfBqWZCR3KpN97gss0wmXlixh2uFnq2s3N7GBkbAq7Yl8xJteDLG/jtv+6LKvJvrnF
	 9ZsKHHJEoTslRECFXzv4++r06kD5FHmo9PPbaf659Qi0kbvprsw/K6Ta4QBDQN+rHU+3g
	 1H6gl50V6/TDyXKZEs3DrrRn5QP6LYbdIJTcvPv0dVhgch984eiiddlF8sXtttl104A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2VeztYo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8788606A31A;
	Thu, 24 Dec 2026 17:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2VeztYo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22FA1F000DA;
	Thu, 24 Dec 2026 17:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132040;
	bh=Lzj31zt+wR8e1TRzvmv80i1dPkUK4rceSNbOXLsyRu0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G2VeztYoBQvU29hYk9T8wzO/+w4XuJfP5ZHfomyn6NQAsRNNrLDQLCl7oLyPlqjHn
	 qYekzPJPsDJnay3L/JjUh5HvoA5xn57PBVDvHmeyAABVC+WNXH/1AYqXm2YRIY7jy+
	 LbeIc2498X8KxJAfqTeNByCmvLPn7I/KKypP8O7KprNPDG2R2sIxuXxj+HPo1ekP3G
	 S+Em0pRcZVk9L8QSZQe3Hx+CSdfvHs8XosFyzzh/GluLGngfja8DbAXLf4CfTA5QRx
	 glyGTWIc6mgXkV+dVuod+lLK/q3B4ioRShJBl2WnIkL0v0Z9vAZYk4fZiaB9qeibGF
	 8FdWDvA0b/BdQ==
Date: Thu, 24 Dec 2026 17:07:12 +0000
From: Lorenzo Stoakes <ljs@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	James Houghton <jthoughton@google.com>, Peter Xu <peterx@redhat.com>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
	Arnd Bergmann <arnd@arndb.de>, Andrei Vagin <avagin@gmail.com>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Ying Huang <huang.ying.caritas@gmail.com>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
	"Gregory Price (Meta)" <gourry@gourry.net>
Subject: Re: [PATCH v2 0/4] mm: various sashiko bug report fixes
Message-ID: <179813187716.759256.13558561189207008831.b4-ty@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>

On Thu, 17 Dec 2026 18:14:13 +0000, Lorenzo Stoakes (ARM) wrote:
> A miscellaneous set of sashiko bug report fixes, various edge case stuff,
> probably the most interesting one is that I seem to have accidentally
> broken nommu with the mmap_prepare work and seemingly nobody noticed
> again :)
>
> But that is fixed here.
>
> [...]

Applied to mm/vma.git (for-next-fixes), thanks!

[1/4] mm: support PFN remap mmap actions on nommu
      https://git.kernel.org/mm/vma/c/147bd5b8d575
[2/4] mm/mprotect: do not add error to page count on page table alloc failure
      https://git.kernel.org/mm/vma/c/c9a03adb8216
[3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial hugetlb page
      https://git.kernel.org/mm/vma/c/18b6d86bbacb
[4/4] [ dropped, as fix already upstream ]

Cheers,
--
Lorenzo Stoakes (ARM) <ljs@kernel.org>

--
Cheers, Lorenzo

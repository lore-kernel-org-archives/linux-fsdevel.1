Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007127;
	b=X8X8AQwPx1ydLbB9VqfDfiNkk5PSwylnfhEYNIxsSUC7uSgfihqM8L0r2HPym5MMgMnE
	 JkbtEU2QeMtSLUvUFCkrzc5tiybQPl2zgVuylLQXxJaSgmx0z0cYq46GrKxTQPZYSg620
	 h9BsqifGfuFyYgjeCxvk4pS9UK82G76UQO7i6QiQACbkB7WdtBQgSlRk2KuKNuBOsn4oc
	 +iUM92w1FdcNQdowWS+8C7darDjNYK5h5pDs4rodQHlwPAZwO27qtuYKMCWOAgXDTSwvT
	 iRPeaVmMOeavVzt9ha71o/m4b/gHNorRqqfxhzW0cx2JiHZMZ6alxMKON1IHKUWa+AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007127;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LCYwV2UZY94fogJKsEGUwRYwzPHHcWizjMco9U4N2JA=;
	b=oVBM2Yl87sKpvpoixwtHXt82t6ZHyOA6mY3kQkBvh1ozRk7qYv4b+QdatqNZsanF9mCh
	 j2GniDSbHNqgx+HgFAIIZJO7cqGPH2iLN473Yv+7U+a+AkAtYGWZ6BA8erc5VBhFZm3fo
	 SMCGGyUBRKtTqGgc0P5PgVgesi/T8gKpo7R37szKR5JV9tziITtDLun9z9knbDehpNOuC
	 onL1Z231qqYtBi7o8Ffu9qzBKqLYwUWD8L/+Cout6THO32yEyXWw3uWIRffKxVupnlNq9
	 XC7qOsSeu74/CPq9m09qxmpYj1rqVAxRzPRPJ7PR+8AcShq3SyZXzWXJDRgXdJZxgeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NaderJnT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE098606A327;
	Mon, 30 Nov 2026 02:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NaderJnT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04A3B1F0089A;
	Mon, 30 Nov 2026 02:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796007127;
	bh=LCYwV2UZY94fogJKsEGUwRYwzPHHcWizjMco9U4N2JA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NaderJnT+1r8YxsOLT+tIXmHVGbp4tykE9eGBZqSHjzPtNTuDl3SL8rVejtwjHsF/
	 KdCHqeGX3Q2XxarV2NnfFHVHkGJLBMr3syaUtSGGhCEhx8tJN2EMwkLqTSTwT5v9/9
	 +kRP2IhnV6bz+XWW1k2JoBP+YbEy0DpQm9p5B2y8=
Date: Sun, 29 Nov 2026 18:52:04 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>,
 Andrea Arcangeli <aarcange@redhat.com>, Mike Kravetz
 <mike.kravetz@oracle.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh
 Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>, Vivek Kasireddy
 <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, Mike
 Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, Dave McCracken
 <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, Adam Litke
 <agl@us.ibm.com>, Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel
 <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn
 <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, James Houghton
 <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>, Suren Baghdasaryan
 <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato
 <pfalcato@suse.de>, Gregory Price <gourry@gourry.net>, Zi Yan
 <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim
 <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, Matthew
 Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Wanpeng Li
 <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, Kenneth W
 Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, Michal
 Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>, Joern Engel
 <joern@logfs.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Michal
 Hocko <mhocko@suse.cz>, "Aneesh Kumar K.V"
 <aneesh.kumar@linux.vnet.ibm.com>, KAMEZAWA Hiroyuki
 <kamezawa.hiroyu@jp.fujitsu.com>, "Kirill A. Shutemov"
 <kirill@shutemov.name>, Sasha Levin <sasha.levin@oracle.com>, Guillaume
 Morin <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>,
 linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Andrew Morton
 <akpm@osdl.org>, linux-doc@vger.kernel.org, Chris Mason <mason@kernel.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH 00/21] mm/hugetlb: various fixes (2)
Message-Id: <20261129185204.20f65fa57874e1243cddff42@linux-foundation.org>
In-Reply-To: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 25 Nov 2026 23:32:58 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> Hi,
> 
> some more hugetlb fixes,

What's a "fix"?

> this time not as horrible and confusing stuff as
> last time:
> 
>  - Patch #1: a hotfix for v7.4
>  - Patch #2 - #18: a bunch of non-urgent fixes
>  - Patch #19 - #20: two related improvements
>  - Patch #21: an RFC for a hugetlb cgroup fix

I queued #1 as a 7.4-rcX hotfix and presented the rest as a 20 patch
next-merge-window thing.

> I think patch #21 is the right thing to do, but I am not really a cgroup
> expert.

I added a note-to-self to ping cgroup peeps.

> Patch #19 deserves a closer look from our VMA locking experts :)

you know who you are.  Added a note for this also.

> Patch #1 should go into v7.4, the rest can wait for the next merge
> window.
> 
> Tested with hugetlb selftests and some targeted tests that reproduce
> some of these issues.

Slurped, thanks.  I suppressed the 1200 emails this would have
produced!

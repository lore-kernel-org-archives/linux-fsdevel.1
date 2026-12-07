Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687151;
	b=MMJBXN/qf3SSr4O+af24/lYZSjKT9DyqW4DxTv7qUxGmDpFKpRSouYOfuOvqGzdnt5A8
	 fjLP2VLNXgHqWHLsQoQBwF707vCWw7aTbSSdSf9nFO7Ty22avmknjihByXaKmDDz0XpGF
	 B3JyaiMvrxAaiW9CsKIe++8jGoGweqJSKlKpXeZEXvmf4axvI27EVIt6iDCRVdd/UO3Ev
	 0VOso1hEcMXjVxot6JBi0QpnLLjSnbY3xwOwDx9pFmLZOz5CL74pO3jUvYZBpn/1/Vwci
	 btfcHQ9RxBcgU1SnjWjzfvTdbYet1sbku0+1hfmDkYCiQCtampa/4NENI/7qeM9Dz2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687151;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nqYwu/Zi9W6O2yZeZS1XvlFbynRW7KbiRDK2VnSIhm8=;
	b=QZM+RhysiuTzulxf0OPYNwjacNkZbbKwdMtgHaHdA5mqMeD2aLq8zrB92fZ371YE9Vol
	 ruLdCdvA7z/umW59OIyM//AzAkrWbczBogG8wKGjgQjQQlKp3esT61XYEznn+hOUAES0/
	 wpd3LVPgy/ChADgTVQheeNL8OzCe0EiFst49A90GHNuBwFO+/UV7t484X2TlbQksLDw14
	 I0lvsLU6rRSivmu3sUiPltmiaKdm/cHQmqjJlw2QEtxBJq2uwqBUnTX4+W2zMAPR+4MJ7
	 97PWllMmIcJHrs4rAnBpE/bbRFNIq630/2vTjA8Bf+Pg/g3KmshOys3v81N2sa0AHaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg+PtNw2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91426606A32D
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 23:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg+PtNw2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648831F00936;
	Mon,  7 Dec 2026 23:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687151;
	bh=nqYwu/Zi9W6O2yZeZS1XvlFbynRW7KbiRDK2VnSIhm8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zg+PtNw2OVVEAU9BBtBuHcEu+xnOwUD7bGTYK0JG9mv5Y9+9KtWTbO8YbL1RzoE4Q
	 fvbbjTW52VD2iNbSpFZicVd1LV4WBRJqcbP4Ckjnds9ebxPtGo3GD7zQY7A/LgzGZC
	 F8x223q9LNewNNsIEleKfqMh2/82XnNBRV7RFXgqXKGjAW7ZUP8psxqv/BrGFzF0+W
	 tSCWvh+lnMNDklXLNoOwQ2kLW0ZtxltVasCI3IQdck4dKqeL/4V6T2GjlmhKedUdC+
	 z+qzQLw3SoPQoMdu0BfIHfktAWjcKZ6R4WwLqqiji8W+wrtTyxjOix9KNvErFwAYz5
	 /xDLEmT9CTZ2Q==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id 51E3E198004A;
	Mon,  7 Dec 2026 18:45:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 18:45:44 -0500
X-ME-Sender: <xms:G0UXa2qRhqrIcFsQC7n-V_92LLWbpkGgU6FrfGzQeuQ99lB20kSFOg>
    <xme:G0UXa1fCDmmyfTTYgh4wWN-Ws9Y41D2rm-qmlCZRCS05e3yL66iBnd-tZUDW1jMpp
    s3ms7rWn6RhxpqFvsuUSdEPAK6L594jNv5Md_4Rxfkez94EL6n2Kl02>
X-ME-Received: <xmr:G0UXa-Snw2npesQd35Hw2ZU-OjkP7mrPBywisC349qfh9B_CaWEVs1fk3EU>
X-ME-Proxy-Cause: dmFkZTGU9KSYWmPyINFg7Ti6gnhLs4soMFQu4hdrgmaMTkDPaVntmh1cKUwdUJ5nsv8U1x
    /KNBSn8kwqVtiHgxHrCnCw1qgWJo4PavaCWHchxQ/kCGxdXGcQ/gM18Jn7xRkiaLC2kYLD
    jHyromsU5qPJ6XrLD8/LSEjycVPdQgERE1d42iHGSDGpCTmmtt7iuljEUMKO5PgBicE010
    MJh8rj3eB5ujzt2A3ER8t5v2vD97jgYdHDZ5sb7dJLRhrl8O35WxzlWOee6h41L5fDkt4m
    28+H12TH4IxTO9ycVigfwCOSu8DC7EkfZRXQoyWBXKTaf54NBB8OvDO1H3nwKGRNPwpeEA
    1bD7Glz0TTd+NDnC/i15ycLJ6UEBR0Tk6dGTaTpBqQdWS5UZj4sHTHnh6YJ+uHpfIIxT0k
    WfVMEUIhAEPpb1PPFTbnEkcZ1KZg7NC0raqnMycWu6VBoQ/KgYZ+Up+9C+ICVgbdEZWpar
    stct0u09Lebbdk8EYzlWx5xuSyq1AVxfDXwsQvYp+rJ9kYPxeavZAqj5xJIdp15zATAu3c
    ZFHmL9pd3Rm/oA/iX88rc+acVJb1b3pGMypkGV1RHBgWRzE6kLXyE5OhvpmWwotjJ8p0hI
    3BUhLkA/NY+wzOqBLVzlB0Oj9PzHB8yq+5e/nvsWjotfxjlaMw15q+8Dtb5Q
X-ME-Proxy: <xmx:G0UXa_DBj_QfswhforuhjmB_7KmrYBpGMjTSU-aZlBf8VfnvCDWSbw>
    <xmx:G0UXa2jzT0yLf-x9NXH9EtOCUthuUhhmVSHcYC8A21G4ldQ8ErIomA>
    <xmx:G0UXa0Pm4hBRMlknyhSBHkqBAFYtAHMzhs6dW71trfEOgXe5RS8z-g>
    <xmx:G0UXazgdhufl95O7JkPG6ptC7NdzmjpvqZjVgCAqcMJSNB_fzonNMw>
    <xmx:G0UXa6XQuVxTIyaK656q_S0QHAIA8rpm9i1AytXWEr6AIZGv5g9L5AJc>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:45:28 -0500 (EST)
Date: Mon, 7 Dec 2026 15:45:27 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 13/31] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
Message-ID: <axdE-nyKDqWr2ASo@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-13-9aad65727632@kernel.org>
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
In-Reply-To: <20261204-fixes_core_3-v2-13-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:50:04PM +0100, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Acked-by: Zi Yan <ziy@nvidia.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

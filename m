Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365763;
	b=ptDX4fa7PHKx5T+J7hTZjXqcg980Jk08MXXHnvCGXubON5wR1ziVaQXDrv3hVhHKz3nG
	 bwGmbibwMXTOl00laz64RnM+WFvqr4KhQ5a9QEdElP3sA9xvlQ/cg8YmJ9uIWs/uI62+V
	 l90lG1nxkTIl5VcSMCagJUi451QW9TPHQIGniQbgX3nUsqRuhnSNJnqbktC9LqjYmoFTz
	 RWgQ6B+JiJjsmBOqsB7jCYvuEEf9yFuQ91WrzDTae3hQZsPo+PhxgDT4/J9E2h3esnnmZ
	 zhmYsXJgRlnLJeZspS/97qDA1DybFA3O0L9w3VkEqYTHz5D3ISUdljQlqNtg+saDwtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365763;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=LT/0deorTJha7HXAptIh8U7ecnVRiuyLAM0mxP43slw=;
	b=ih09IhieQiDgEqJ7hhGmOboqfCh5zoJwwwqMydVJ2Z+fMAfN54YFWM7RPsfAHcpxmA5o
	 s/+EfN9dSlsYTtPIUv+HEMUNhimlGabLLbl+oAUoPuevofVOAXPnXUgJcWeMF8kBx0t8I
	 7BR4X1JgGWrAGigZu1NHBK8lRKWtGwrvv/GBzWi76H2qC06+4S3PI74snohRSxjfnZYoT
	 TDzkoi+EGNW/uDWVKJgn5zq6dGWMc497WoAcjW9PsN5m/0/7mEc8xjtBCkbStvg5KBcZw
	 9o50KfqGjdFu96g4H0xNgicRyDLyOSbfujLYApJoGJWTAfywYeZhp52aLKNEKuDIVvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jZEm6MT5;
	arc=none smtp.remote-ip=91.218.175.22
Received: from mta0.migadu.com (out-22.mta0.migadu.com [91.218.175.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A82606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 06:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A82606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jZEm6MT5
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MBmBEHl1ZIPLPZGRUaaUyeKJNnoQbDmXzi6ns9GsAKA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796365760; v=1; x=1796970560;
 b=jZEm6MT579tCBd5xzNVv8VRr0psZZYfu42zgoLGkXBYTFThNpAXlVNgdd7UDKGL61JAwNp/q
 6XVc2pa+tYHnCmcYmrhFxa+8jtZyWV5LHU7E6dIYqkR8iPodV2vDnnBxqM91ka7GQTu0PNZqSrP
 p0hGufwBNxlRs65lklSN1Ats=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d2756b9cdd82d3d3;
	Fri, 04 Dec 2026 06:29:19 +0000
X-Mizu-Trace-ID: d2756b9cdd82d3d3
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 24/35] hugetlbfs: seal SHM_HUGETLB files against growth
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:28:53 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <F1B6EA18-215F-44A8-B450-C71635B0EACC@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> From: Chris Mason <mason@kernel.org>
>=20
> The size of a SysV shared memory segment is fixed at shmget(), and
> do_shmat() relies on that by mapping i_size bytes of the backing file.
>=20
> However, with SHM_HUGETLB, the hugetlbfs file can be grown through an
> fd obtained from /proc/<pid>/map_files with ftruncate() or =
fallocate().
> Also, remap_file_pages() with a pgoff beyond the segment can grow it,
> because hugetlbfs_file_mmap() grows the file to the end of a writable
> mapping:
>=20
>    shmget(key, 4M, SHM_HUGETLB)            i_size =3D 4M
>    addr =3D shmat(id, NULL, 0)
>    remap_file_pages(addr, 2M, 0, 6M >> PAGE_SHIFT, 0)
>                                            i_size =3D 8M
>    shmat(id, NULL, 0)                      maps 8M
>=20
> Later calls to shmat() will map the bigger size.
>=20
> Using /proc/<pid>/map_files requires CAP_CHECKPOINT_RESTORE, but
> remap_file_pages() does not require any privileges, so we focus on the
> latter.
>=20
> Let's fix it by setting F_SEAL_GROW on the inode when creating it for =
a
> segment. remap_file_pages() beyond the segment still succeeds, like =
for
> shmem segments, but accessing pages there now correctly results in
> SIGBUS.
>=20
> This has low urgency, and likely nobody ever ran into this in =
practice.
> Let's not CC stable.
>=20
> Fixes: c8d78c1823f4 ("mm: replace remap_file_pages() syscall with =
emulation")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


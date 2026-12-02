Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248667;
	b=MjW2QupmAXFZSuPc0dCZn1FVnMYtChf3EmM5zUGHaGzeITgn0d+HpZ2WiOfWN7xF4lon
	 2jwq1nbs//LSQ57qcW3SO4oWHGmr7AguVn8JMCIkKj7nu8LkYBV7Kbnl5YLhn9z/Nt7qV
	 T2as3uOW1x2+o8mg7E64oHx8SmcMeCJqOH92yBadyDzVjCsOS8BiD16mbzZPW3DsNfRJp
	 D39Jq3ltaWvZk3zNqPZfDucR6wcuWmLuYK5RzUxPVd8GebxjUSZB33NOF/nFXajiPRsrK
	 6cXai55to8wsdrSfGRWJ62gFMR9m3K+GuJWIYIAsDFwvIGJ4qu+eCIFaVGvg5KB1i0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
	b=p5vqgXxO1ngHn7uphu/VWxmCZlYF6yf5hDa5XMlPYPgfjfmvxvbknxvaszxIxtkE6IvY
	 IgHachVoiaDOf+OGZRBubltj60saAocFSjOBsjwcSlOvX0lyAjWXy723A7Y2RfVMpaFDv
	 3B6nGB8QHR5HFBrnfdIsSeuIa/MSl19FDK5ywYCZ7C+kL+QhtZ5TsnyQj0j4UTPXnw7IZ
	 tbo0DmAgI+gGt+dt+0dLgPc7ndPtxkp3LYrBo94z+Uzwy2HAAJWJp7ruxQOQkJk5ZfDYN
	 sCZE8oLk5YlriYVaQDAfP8aem422A30lMJbSVTvHz8lh229JHe9phpU5aSt+5m4n+jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="IQTuT2x/";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269F9606A32C
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 21:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IQTuT2x/
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949680e6d83so1255897085a.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 13:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248666; x=1796853466; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=IQTuT2x/BXDDO5qJYgBQj9u/8CEJvkXPYzoUQx/3e56HkvDa3bbJpxrdWp+1kO8rMk
         CmJA7Ett001nzfYu+ZJSKAfEx+3ddMUwitCasIME6UEBj54a36JJiDYS8DK/NnacXOGd
         gpLawfmDU5a5vLw1bnDm4EYm92xdOrBOfUiGPZJyrOKazCz4pREKuuyXHYhnaF4TLflH
         vIGcNbaXOKLCvec7SphjiFJU4/knPYsFg/s+VZTKXQeY71hyf8nVDjQ08+6rHt5wq4s+
         reMcJ+Hu0OrfE+ZhdYvG74O27N/8h4mLVuyPZnm04NiNy2405g1Dv6JcrrcWzaEt9sA8
         ZYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248666; x=1796853466;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=KRg+q2dROF9InjawsptKX1vFL6GlF24kWnjY7tOE/JDprwi+mwqRG1/6AIKwi2BHr2
         1ymuy43s81gWtS/he3BIbc5I/WkxnJS1WVvTjxK5GGxrDa2JsQgpXUcW3K/IGSWaGfcF
         nuYAeauzg7Xz1Zw0NnXeSK1xbg5kTpC7eohr5FiGC0Jgf20xbrUc/FlIpXnFWo+TnpYL
         bnn/hbEn3BP32iSadmz0278aPQiSwzg8goRPTbLh9gulzgIiJaIXFvTrOp66L5C9qn5E
         ONAy+AtwrObS+Hcc2ncqmeI++LRE+w9T20F5gMpeEzcXNrRazy4SIXmUwPKw66ZOOldj
         pZOQ==
X-Forwarded-Encrypted: i=1; AL+hErH20gzI3S5BprTazacm5QscyF2O3JE4Z6xblbQeM6Pln//nkTv5R6cHAGl4VYT/TmV5rC/KvcSjjhgP/B9j@vger.kernel.org
X-Gm-Message-State: APuU4Z+eHxr2rGabXw4nF6EUt9Vp82rh1YRcg/lhnW4Goje2qADin0um
	Y9XRGiuDo/h9Qf6C8wnkVcvbkrHudbEMBw+25LtKr9gSF1a1VXP/33pk7Xh8Ap721Yk=
X-Gm-Gg: AZFdTZfNXe8U//I14zFqkwtSmu+T90MHP7ffxow8MPnURE+BRjBO+cbhvPuy61p71F/
	VJKF/iPb4u/gPRAv2Xy6YrflhTmZiKrksocHSiWZa/klHlA/czAcw7TDKoznptFdxhN7AHq9vEy
	xLaYGdPT0tXIB6EkKPXjtFlmlS7Dqk5moJmQNryBTSAR8F28KyTcFxmwyHPKE8v8eCqlq2h2loE
	yF3gXceE9IxCKXmPWKgUF4PUFq4SV3/a/XyKYS939Vx1xN5Npy8ZJLSaS1NEhpwltop4SIIELYU
	I8JF7EslwvCAY0pwyp4wwBdvHRmF+xj/gpGDrT6lKN3KS9Dbq6aA+Tye9pT4AMzodZUtP41B4KQ
	CNMbm6l/U2QUgjteDlbNAp9wRM6d5oiX1eogO/BEnzN/RxuCYPKKlm/ct/+IBMvn1643i81dt1v
	w4fOAyxRu5QDSWZf0n+nDdE8kmuux3p5xHekamglFlJUAoF6L8d4AX+iWqIn4fksvyp3KEuNnup
	gHjMwTPx9N5J5VAOGEPazEumvzh+/99whL5uPn1uFSOZ+csE5d24mJrY+k0paLmZEhrXWq6TXts
	ywfrweT0+FGzuD8/lWDqGJu+fUtpmEMkPfru8jl3DCxOdnDGNznfZTaklD/32m//KVesdP+9UyD
	C1q5t7dc=
X-Received: by 2002:a05:620a:1310:b0:949:7270:b96 with SMTP id af79cd13be357-949ba9a3d0cmr7322744785a.36.1796248666041;
        Wed, 02 Dec 2026 13:57:46 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2178783285a.31.2026.12.02.13.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:57:45 -0800 (PST)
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
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:57:43 -0500
Message-Id: <179624866372.2841792.16383095983733005960.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 
> Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
> if user space never resolves the fault.
> 
> Let's fix it by rejecting anything non-present that is uffd related by
> checking pte_swp_uffd_any(), just like in collapse_scan_anon().
> 
> This has medium urgency, as unprivileged users can make khugepaged sleep
> forever.
> 
> Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I couldn't reproduce the actual hang, but I did reproduce the
bad condition that can lead to it.  Seems pretty difficult to
hit unless you're really trying.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


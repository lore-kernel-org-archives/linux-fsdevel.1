Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133185;
	b=237WO++C+wsjq+b3Bn1GMdI0HMJVIhGLBsbFrSSiDHHMYSLbUl8PquVnhEiXdXxylsHi
	 Hwt1VNL/p0gvbPa7NFIB0q8XO1W+54eDyQbXFP2kNTJyITC2F8P2/HCqrkJ+svGoqPF/L
	 zA7scGmfCBd2yjZixgxdeVP6TCF0rgvzlWgDAuIBDTbzbC2wQACD109X0t+3up+tTFByJ
	 A+TgIavPYiTMUFoAzVUOfRULekMJBYnhv0yrbfKyeBc4KYlqfArh7yUcLu3uaq5sLTIZg
	 wiu6/Qa0qF2+FhNb24DEXGhAf2gVnpAecK5gMGPxojIHehNjMEuy7MG/l/oCIDegtvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
	b=v9Di1AUFB0erq+NINdhqHDntGZUlqwgZI0IqLX03QKCuTUILi4Dy/8enwR/cZK8ye1wo
	 O/CXcE6ePrFyFEUt84jx4rcrU9jndxUWhldB8Uz9dwlwPYqA8VJunOZvo2QNrjwea8ZUJ
	 zXJRUNVtEVoeXeZ/OhYYeJmlSGU7DqFRc8ac8R5ChsQZ9Z3wdzkZ/Fbga06Qx+53ZmsFC
	 nTjEGb4ck1Kr5kkOMvMr79D5APAqmoNXU8eqWvipWioHVk4PbLr5TaP6Fnjzgk4K4vNZ4
	 cXAVNrp/3xO7JSNQEY4FDW+patprytdqGTZJa78iF/Pc1KMxlndI0Iah2xx1XLDa5+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=saNpFV9t;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503D6606A335
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 13:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 503D6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=saNpFV9t
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5361e313e63so163653751cf.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 05:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133184; x=1796737984; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=saNpFV9tMRIdnnQzkQ0Zh5JHARexLNZr+ax6crBC3GTy0xTZc88OKSknN42wYZcK2g
         x9jFKfx2ukgHcmIOwDT7ySinPtmEMOnz+gCRO/n+26k/250nqEt1XJ+z4fGpvhtBOIrX
         1nuYB9KiLwvT9KN7weelQC0FsvGsQkDmDQemSCDyOagKOPbmk1s+5udGlLRA8lk0jlMv
         sfCOSRbuv2Bvf4S9112O1+MxSNwnCx++dk/b4/j24DkzlUoCV6lKsmqXHCpYUO0LdXav
         CPF78kbqnBZl9+tO6eCHZMCtqKcogxJymQvRizVey8kDIqHLEmKiYBVZnXkS2ylrjJxl
         ghmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133184; x=1796737984;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=Ga4209LCFuLMCJt6fbWiQ1dmxoUzaXkEOQZjgMT98EOBATE3wDpRgYukKDzJUiRi7x
         FbuPFyhchmmlL2c8KIFI6uuBrQHspvrQG9hcnS8JKCAAQZI2w0rDJm5jUcjsRxNL4Rp1
         YVLWhq7EnYj/KqnbuN4mx+8hqwdSVDbi8AUR+8+D5j1qmchUYj1sx4BZej4Olxtpl/Jt
         kA+R0UlBVlxBuZu2hUTbvyWum4Ki5Ny0TF5JyfwYQ4wRo05soHoT14IRpd0PdF7Bwjlw
         sTQfF02V68X8EovtXsxszs02EXqYqlxRUA+9kjR9YUKl3+rG0P8REYj8dTPxpDB33bl2
         sMew==
X-Forwarded-Encrypted: i=1; AL+hErHoUUpo7Wm038PGW9TLlsHVpwdLgrr7sjiFo9mm40RQi8n12v1JIV3ybh71IYAIm4iOLaUBIbkIctV/yD9A@vger.kernel.org
X-Gm-Message-State: APuU4Z8wEjJffbR58vRc5E2H6hNhJDT9VWESKbROisC06kL81syTbwTV
	JGE3CXMH0BqaOAkzt1ivXYSAClRHjykG6j2gJOS0c7NDxl0oyMKaLUkHz43HJcWxL7I=
X-Gm-Gg: AZFdTZezce5suz+JndMpp8v7xiD59T1GaoxxhV9E9ZSAgB0Y5hmCAj5XEn56dneafYZ
	ov13TOrpS1ZeHOnt5ItJAR0FTzjeRwSlD6BQZ7qw3V0kOx9ADxgJX7kC8sPABTBJp+RpHftcp0Q
	XRU5AVJTb8zBv68ODKc5n7EmiwZZmQfVziO754/tvTXTX3zvh+XpaBtrydgAuuqZ88+iW7YQXLu
	Kqen2QJdD0XWO+SHksuJOG7IF8jfSd8tTL+I6SU7hVM0LQQ/7suuwp1WYDHe1s4o7R3ne4foB7W
	ylCYjdvJnuwZMbpde2G3pVl8NSgRxB+QYHrJ1SoDk3qKIDRGnKH48CzK1w9AzX5AhkAsROgysGB
	TWbqYYfKqLlnaotm8cNVNiUgTrDcvzSomiLgW87kojgeuQSqiCslzPphu3BCHV8k7hO1r4fjNLp
	KEp6P0Bz7zNpIV4NEnbuw70+OHy7OEnJmWSxaFzUbio6bQvJLf1jtR8glSrhZ4PTW5B29yCwq9V
	ZJA5OLD+TKHxwRXHQljwPg/6kmTueNStCFD7T2Ue81d+gqHwlztUd7DI6lK624aea8TZt9utQYJ
	QkktMIMIEHTKo9OEddxaXCgsWwxJ1tjhCSp4zYyhNmniuX0x+gC2tJ+MbR0TYWDyLH0L3s7HKuN
	Bgnwcy+vvYsgzTtYwu0G+yy4ueUUr
X-Received: by 2002:a05:622a:ab0a:10b0:55d:bd82:16b3 with SMTP id d75a77b69052e-55dbd821b79mr269923321cf.77.1796133171485;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8absm304792731cf.27.2026.12.01.05.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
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
Subject: Re: [PATCH 17/32] mm/memory: drop the swap device ref before
 do_wp_page()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:52:48 -0500
Message-Id: <179613316879.412063.5173966058931866821.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> swapoff kills si->users and waits for the last put_swap_device() with
> wait_for_completion(). do_swap_page() currently holds its reference to the
> swap device until it returns to the caller. If it ends up calling into
> do_wp_page() and triggers uffd-wp, we will sleep in handle_userfault()
> until the user space handler has processed the event and woken up the
> thread:
> 
>     do_swap_page()                 swapoff
>     ==============                 =======
>     get_swap_device()
>     set_ptes()
>     folio_unlock()
>     do_wp_page()
>       handle_userfault()
>         schedule()
>                                    try_to_unuse() returns 0
>                                    percpu_ref_kill(&p->users)
>                                    wait_for_completion(&p->comp)
>     put_swap_device()
> 
> Consequently, swapoff hangs until the user space handler resolves the
> fault.
> 
> Let's fix it by dropping the swap device reference before calling
> do_wp_page().
> 
> This has medium urgency, as an unprivileged process can make swapoff hang
> for as long as it likes, using a UFFD_USER_MODE_ONLY userfaultfd.
> 
> Fixes: 2799e77529c2 ("swap: fix do_swap_page() race with swapoff")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: minor code cleanups, adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


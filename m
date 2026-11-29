Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985422;
	b=qooZdn/aiEih+1JRbUou0tzl8QM3oGD/1Y0GDCIgbfBgye/Gmrn1VP4xTQslWCaiYkx0
	 OYUx/lbkdfPI3d8jOQE5affMfUETXuO96nkCx1hc06qNBh4TSY6Ys3KWNU9o5GdlepvLN
	 ZVoJ5U1YKNJOgmUyNFT5mnapwbzFZ0yOpczqhhiTUCGdGPtX28Dl5GvLj/xZtzyDnmWRB
	 Rjn6QrDI1WJoNDAcx9vPcuUDNjLwA/Q/HqIBv2EzNWTnYDCewbf6BUKhwq4GkNc12HB2J
	 NP9eZi6F6PWbn84xpFMS6j8TswKplpXz+g0F3dhLFISdNCwntOH6BbytRVw/lwpEpkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rIVFcBVWHzmBKjJmlHw4Xft9KMriatAB3nThKox5rgQ=;
	b=qJby1eSYm0zut/pOfRDehREeEtaIXBe6n6pO5LFVwhCCH6Gfxe9ZmTTgYnfG3nlB6GyW
	 +ikZ7EdP0lsvXF+Ia9P/yXCrboEAt5t2kn067OidsFdP3OkLDRg6G/Vbwkkomi2jDAlxg
	 8GXbhCBE49cpm8aeWGK8vLw9HK1wiiuBYJ/24N337u3MG0LF51lFZgMMsR/p13LaFdMSs
	 KZaSbhkOF1oDs2n2kKpj/zBM0wL+ict1fZ45hEGsaIGYIRJ8W3zPz+l6wBh08mGkex5k5
	 lxci+AYwDrVTLzyHqEmbxLa9SfXTYNAm8lg+nq0CEK7+I13ahXQDcPR8K2I6uDA2OwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ9+3eRX;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C14606A329
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 20:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C14606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ9+3eRX
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a357b1c649so5555938f8f.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 12:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985420; x=1796590220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIVFcBVWHzmBKjJmlHw4Xft9KMriatAB3nThKox5rgQ=;
        b=uJ9+3eRXt4kl9TZanm5Wo8mxHJ3jaFKyxZAlJukZDjxzeMyeJL0h7AI/4kZ4Ku2K3M
         ezAarllmhoKtsskwzQuSrX6zgEKYGHPb34dREdL1RfoDWJOnhwoyM4oEDSgSIpna2R2Y
         JVCGxgbJTp1xyhWWl10D17xYVDXYL30xL4+BrhoLBLHbpQfa/lhOvN+SFYsYEY+PgLZI
         W2EwrkIs9NM3c9hvrrg7aMsBBgqoyOYVWwybo/ObalhW2p+dfgASVB5b2fP7wd+bQIG7
         woDSryaYPxzRws91qPd6ACrDcK5dc1fcDC980BEhhX66F68vDHXqtI81MaElUH8UCXzd
         jiZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985420; x=1796590220;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIVFcBVWHzmBKjJmlHw4Xft9KMriatAB3nThKox5rgQ=;
        b=s5FVzY6GQ76yaKeTyskSJKH7VbnWQUV13XSdF6NiWsBG5o7V4+AiFkn76/aquqVdoS
         vArQJxt24RD3wC6HTAAeGB3pAzF2pAfbP3QyEsAY223NezZ11DYDl/mtHxb+C1LrTlwX
         6sbqJ8R4qMe7n3gB4SMwtbyU/7eeelo6qxXlttXV8Ua9WG3Ib/tW9o3XXawwThc1125S
         JovIfXbsS7T1wmA87zBbS5W+lj2GTpQs7RwCZE9hZ5aKM5FLw6Yp4Dp3rVqFUqzh8fuB
         vjgJ8FCJJwfIDQddGG6MkNP2vLb09LHdaoSgS1Xp+YmTg+0Uwmfdd60oACF90lSobzhS
         nMig==
X-Forwarded-Encrypted: i=1; AL+hErFUEoyS6nNurD0n79F2h/3/Hwf4AY/CGGKatMW+9uUvhWuFqd7mFdO77bFK6bBZ8SiwpEi/pTSs+MuL3+AB@vger.kernel.org
X-Gm-Message-State: APuU4Z8iqJbadQJXASEecnOHNgPsHsvym0ipxLdzi0vQKhtgppbgQSVs
	xM5y5iiEjl4ZcHtqr/lxui769pnbbghLudZhq8WJVKFIvp4jmI21BTrN
X-Gm-Gg: AZFdTZfC+nWOqCfvAaV5AdBjGLWvqXmvKTGoPhmUwRbfhLl5cjznHMwRgzyGOhqf90D
	RGOHGwGyKC6t2OFpUFPP2TQ3ChJJiyj7Ic22RagHJOmQsnkcIJOhmM2QZriPcgSGlfy9TeWVIir
	CL2XqAq2D2sk28dBGgt+qszXPbbAw22OKkdcHMajAPGNsska1Rffvp1JW4uNnmtSCyz1N0aMEmg
	YWHfYr0m8jL60SJA7PBaku7F1rmuP68wptoWT08cx5zMeuuYQ3nxBlU9oz4vJ0XqMG0+OclbqUS
	VUs3UUJrXlBRV5wrnsm7NHLo4kYGqeZXtTjPK26sQKceeqtC5DGN3gZQcmPgILTjO9i7ujWzhJc
	G0c2cDQPEdsa5FuUbdd9wotnZ2XkMLlInwQGWNmgstbPh4XKEGCA/O6QGpApc8A9L9rsOkxJgvn
	ttZ7BRZM3PdcMOZQLsbvHVc1mdvacyFnPpaJfoGHzqVOD25dn1rruMGXUFSD099689kcAM6F+DM
	Q+4ujk6aEdSExHZ8WTJpC4+yeNwrkTjvX5A0y1HkC7PD/6vjQ5OHbx8fDZhPL7/374zBcj2ipai
	UkKDCd11MEG6AwOchG/63kEx
X-Received: by 2002:a5d:5e02:0:b0:493:1004:96f7 with SMTP id ffacd0b85a97d-4abb4c7aa66mr50775423f8f.54.1795985420122;
        Sun, 29 Nov 2026 12:50:20 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm55034956f8f.23.2026.11.29.12.50.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:50:18 -0800 (PST)
Message-ID: <766c753b-0fe1-4bb6-81c3-0601e59177ea@gmail.com>
Date: Sun, 29 Nov 2026 21:50:14 +0100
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
Subject: Re: [PATCH 17/32] mm/memory: drop the swap device ref before
 do_wp_page()
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>


-- 
cheers,
jose a. p-a

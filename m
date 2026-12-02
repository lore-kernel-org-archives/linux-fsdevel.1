Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247130;
	b=s/g5Sw+/GVxYad4S3O/+aaKVhR+IUWCz9drAM21l+BFNlt3CR1EReROJvGvO0ui3Ro/a
	 yidwtAPnJu20Kuochspr2whMzpHTovy7qgO/zM9EFkuvE7x9Xwc7TfnZEZCxUX7ZeX+1a
	 enxSTvbLh50V+9jLIynkiLSzQN4Bhh+jtl8r1tC0zNgvxcTFITjZ5umti7rsiM65oe5KR
	 /Kav97BomDGpGBF4/De2qSc2L8CRvX25sHBmw/lm8cGiPO7wRif+Okj294J/Ukmdsb7LR
	 NrEgfKx+Q6yufFNjMk7H/4BbnXJxRgpYpZLK/EJ7CXCUmyWa/4A+Q4HkQyX4KhTc2fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
	b=Dcgq1bph1nYu/b1BStHP9gRE9tn5Dc3/GVVvtrAYiym5hWutdnJ2dy92q4ue/4tt4DEc
	 qI7U8VWQvil+c2XbANp9rx0is/tQfL2feblm3nw/bCbUSq1N5heYL/puJo2DimtxX2CbE
	 /Bh2vHWHGLOJYp2z3fCLmSkflalimIQPbOzh7V0UkspmbxINWVBGCXbkrId2gmCAfAGa9
	 576m5TFeyGEmPTtX1YKFqAC/hiiA2GNosaziDfAwePA9WwBrOje/jwWy/0NFgEOodJlX0
	 hFDOWZ7uYWIxCo0L/eUV2uQn6P75CN76fGWmVxg/TPI/vkUySIlTPaQZXxkdgIJafjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AhEO3s2p;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DCF606A69E
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 21:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20DCF606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AhEO3s2p
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-536c8f958d7so103122311cf.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 13:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247128; x=1796851928; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
        b=AhEO3s2pFpAN+HEb4pNVQZyrsoGtNsHlROLhMQ07Sa/vSvcYEsdOSRsQsl9wLyn/zT
         yfmoLlWt/tIx4Up8qi80M2BULVBoN7PFfICgVbaqfbHDHbYvU5RCnkH+qVcv8+EL9aJI
         SMUohELC9RpxlfOR5YHiikjRPzlsASOinXpYx6T5ujs2I1WrgS+cX//rLHO5DRFM7cW8
         Gx7OLuUotXORAeERfCZY0iQNhdNV0k4amtJdq0wQSNvbD5nK1rpRCC4W8e/LtugCDP/I
         uRG/tAX/GQWU9MrOfrRQ3EQwKBFPalBWftAXupTMsw63QNbKDdwt2kVarJ8oqFSyJKNd
         S8FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247128; x=1796851928;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
        b=IVzu+gRj5bPBhW0z7xMYIm5SBM7Bv28L/vK0sfWP5hMsE2RHWA+pIJKQDVmYmUo7cT
         EwEwTe4XuiN4H+xS+oBUPKAS69pWFdqUggivUub057hPMzdBFejmv2ri/BaKXXEsPmb6
         3fEoXZZNYCXPIwDbz2y1ueMM6NwE5Bt6rDDrS0jEF9R8JNL/9FLvFZVbmuqqDWQ3ABWX
         bbFrG5ucdsX0KIFdlpI7R/IpIlyJo1Nr9ih/9uSJjoF1xumihX8G7621r+adGT1uv3pU
         lWX945XeWaA9OpibGtb9uQrR3+COHc1hCvUYadMRapTj0WBtuWyxXVda7yBjnIOQYuZD
         OClA==
X-Forwarded-Encrypted: i=1; AL+hErFOaJywXLK5vvvqMP8+N8UNy8cNNvWoYCe2fTCIoq8kpw9Uk+JHhr/qcrQoAARb9xT1UxB36QXjG8ZPzX56@vger.kernel.org
X-Gm-Message-State: APuU4Z+T1eOEHQElewIEqF5UOtzFhM4faBGXf6ZipPxUDNQk/qqrxZgy
	B7MZTuMA1s0d+MmCgz7RcN+MD7zCIwzsrthZwT0FVbRUDlEDcIFTMbJYTZPwxjQHuro=
X-Gm-Gg: AZFdTZehZpRqEuGEmphuPCLDj2kX9O1XzKr6gJZrWZ+4QzqDaLVQvMdk+vMFz2ssJcb
	hxWuwa+HS2/iml6JKIXjRjhK/Xu4GRahmgUYA2LGg9VCUA0Inb7Lm/v8Os7ScDLtwiz14osn0Oc
	ofYC6BBhEov196fY44X+g3OX2CS1Lduc+hmW4tlZlKNsl8xHKxpGG5NxDT1DdkCPTiiWlq3gPT9
	7B2RBqUSd59A5A/6ClllUiZrTGqYeR/RwVaWC5vTd5PKRc23omajla9jf8VivFXgqQkyGpkHIc1
	kOP6pJOtwrOli4VA5bbsebw62jDWmx5KM2N8WplmIIl1OjMuBHZIo5xL/adGc4PEVOLA6S5I/wF
	jZHLMwfekjWje/gWp4Qhy7Cx/GaPYCab30hnKMnq7e300W1oMnG8G88sTjSu8cH0+5wgT1N0DMG
	avPqhEAmDB6DyDSCGELEw0M8LfMMX7QEYkT9Qbz4Tq/S89CL367dqXurrfWBcXyQMyYkn5uPRwK
	VHOapv553gzsw143QgRAPo1ZXDQoZkemP6Tr8w7YcB5o3Y5mJVeFkQR+ta622W55x8xCfj07J/c
	ag5Z9w3ryIK8j3S7QnDQsXdo781H1pPh2j3RBAMQD9Fa07NYdCO3tfLqqCnV/C5SpUF77AoyjZX
	nnnkRCoI=
X-Received: by 2002:a05:622a:178b:b0:532:f0a2:ef4 with SMTP id d75a77b69052e-55d769b8ec2mr873495081cf.26.1796247128102;
        Wed, 02 Dec 2026 13:32:08 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7888fb27sm341828301cf.25.2026.12.02.13.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:32:07 -0800 (PST)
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
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios
 in collapse_file()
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
In-Reply-To: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:32:05 -0500
Message-Id: <179624712584.2841792.3669492131184045443.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
> 
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
> 
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
> 
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
> 
> This has medium urgency, as it can deadlock ext4 in some scenarios.
> 
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I wasn't actually able to reproduce this deadlock, but i was able to
confirm the dangerous ordering in a contrived test at least.  Were you
able to produce the deadlock yourself?

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


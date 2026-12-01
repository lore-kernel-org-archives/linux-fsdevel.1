Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133615;
	b=eTuIQjQl//FJMRXS/l9orgccbhuCJzSv0V9NB1GjgJ2/vq60jP5urGuXtqoJTQEJvcCB
	 nU25ehwvXxLee/HPMpSntecFn3GjgeC8+Sfhq1sElbg0QtKQRXcqF7XRbJLTn/829PyIc
	 vvp9TA1YKlKnIZC2bpjPy7ur+e3JUckfFOD3pn+XVOwBLcJas4RSluv3bwueSCehQRXch
	 CrxW9vFR+3KofpafXNqBuvV3+aOH/eIoOz4DL3T7mDjyPX+ssofN45yOS75gYlEQW47ow
	 50FWNGEZHsPAPNkB35ZiOsWDc1Psz0PW0f+wUR1i/ecPp8oOT9mY/OauGSOqBu3qgiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
	b=WTcM8tdJ7o4fwRCwsXPyGRzj1lCAwfPhKHUU+4Vm7Zhc22NFXDEr3cOGdUUAogFGrR/F
	 cm31lP4q0emkFMkwXvENpBsuDwwk9HdbhiIdi9M7bLL03JS4VeGFbE05HWYfDtZ3Xyy2/
	 JXk4crYmrHqPCYZEEKhEOzdb0jqCsmrm4r9PI6mXr6kF6vieJ7qGMLPDH9QIqhKU57ZIC
	 wqcCHjsp9ihKx0Cr55qk62YCpFde0k71lSYaZqp4hGxNU6F8qpTRM2u5ER0L5/iP+4mKB
	 lLgecKIhVAODbNV0qd7pegCpyC7rXJZn8UjJiP1v/F0FgPwqugifMrqk8WcfjTRevYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HOYu06gT;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA20606A320
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 14:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA20606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HOYu06gT
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94959217274so1193369285a.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 06:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133614; x=1796738414; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
        b=HOYu06gTwDq+Q6SRACqbyqnHBt7345+A7iHcfx+b078mTVIAun/2Qk4d3/VPstyyi3
         kiyW2OXt+/S6BQd20npmd9a4/Oh8bzFQ9uD8jv1dzvtKZx66OWsRHMGh410iLKlgUoON
         S2YhKFcVABGJYtM+enhLrRDJEWDlGmhGm1jCooTx3Q+7dEUULQxWj1semgd1Xp5OL1XO
         wFI1fDCYgFD/GqL2mjvGTcZWkQFc653M+ah26vqVEEdvrS4tucXqmo6UWciyMWYsdLj0
         eysHnNFHWgEOKW586aqxajZ3gUyu0ZOsqUlFaLEMUm48EMLN618sz1fvnsXsQBsKfsNy
         bdVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133614; x=1796738414;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
        b=JU9qrbur8YVicvdjjtuWMhjigl31uqWxXVYQMVc2AxBGX+dT6ea3S5d729pWzfZ68R
         DZ0UQxg07ZRnEoKDMRlW623iSyrFBtSOyGnFW2Y5I1Yc7kt9MaszvG/KJyk+WcIztrY8
         23NCN6oBC2TanqeHgUpumfKt5bDReoTgTE27AT2nPXrEBU5NvY7+0iWko28mn5ioDFJJ
         lfC+VLouptdL9btaJ9xK0TXcILGPx165Hve0zvsa1JTm2sqbxTeiT8tYLcNWdK6M82pm
         MrbYJXvnQ3DT0I5i4ylNmXn+6o1GCZGhV/Iu3uTwUD2ZahNwXxPt1x2WWElX1ESFUOhp
         IaXA==
X-Forwarded-Encrypted: i=1; AL+hErHEB1zCqKvUyCfgFUD6WfKeDK3g8sbin0BuhmVlGL08Yet8EFNcbeDHika+9hsbUJaC6rSAJM3oSyejqWbk@vger.kernel.org
X-Gm-Message-State: APuU4Z9PGvJRy33efujLCVFmEXyX7JBq0StkS6aLgWsYzFF6MYDvnyYN
	mrCOO3VUc3GAQvqiGeI03xntNcLUJXfiVACQyzIKfhbz1mPISQxIAFKh4DJCz45NmGM=
X-Gm-Gg: AZFdTZeqLR9ljPXkzVrPskGuu0Jb2dLpMQ8zc/4i7/94SjvWqbDPiK2/lMX4PmtWBgy
	wmyPV9s1HfcA0iYE3Mu/9YacrjmUfjbCl9g8nzZoN+NcMZ0ojfWaL2Pezwa0ftAQ65ztKg0HACK
	ejOQ+PNIPUhpJvKJL2SEnSj/dCbZuBIgYNA0/JK+IymYep0tInzEnQoBWGc+Sz6q7J23MtF3sEf
	CbyHX5MY36nv53YydfJV1LoltJbsdf4vbrSex6txk9cBl4vKnP6BAcP/yi+7yvyY8d3QL5zLZNN
	wmmSPDHvmXvAPueUrUjN7KqduHORs2KTWn8ed64GHJvJvpjJpKWZq5ZGMlziDsNne5aDpt11X+A
	BZdqPevhuYqtt9Vdse90RhIYj5fR9eh5igOE2wnNTbSFYw1n3elkpv6wSGCYmAZqtUrCTTp3qWa
	L68wFsjvfY076rVPA9PCSdIA+YLE1lGHhadbyqSHS9HI2No7zn2AH82uj6YfwP74LlDBkD/+9FX
	W1UTZODWVk3xl1UlUDfyGAtCvDWBYWiQMIbP6CNQORhZziqv3Nfb8RhgCe/w3FtlstD6t0y+Y5+
	P8Oeralzp3Gk5nr+KISa/SNTnjCq6f5qgXvXDvj9QOkSPk2pamtgENOUyIWpd3LVzXtlmghMtn5
	utZiElJY=
X-Received: by 2002:a05:620a:4492:b0:944:14f9:8ef5 with SMTP id af79cd13be357-949bab1290fmr6686616985a.59.1796133611048;
        Tue, 01 Dec 2026 06:00:11 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a536b891asm231625485a.9.2026.12.01.06.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:00:10 -0800 (PST)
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
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, Hugh Dickins <hughd@google.com>, 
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
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, 
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>, 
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
In-Reply-To: <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
 <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
Date: Tue, 01 Dec 2026 09:00:08 -0500
Message-Id: <179613360848.412063.4518613320510841501.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 12:58 +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 12:44, Vlastimil Babka (SUSE) wrote:
> > On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
> > Gregory Price (Meta) wrote:
> >>>
> >>> Should we just blanket ignore mempolicy when spinning is not allowed?
> >>> If another mempolicy gets added later we have moles to whack.
> >>
> >> Yes, that's what we get for merging half-baked things like kmalloc_nolock().
> >>>
> >>> I think then this just becomes a slub.c-only change where we ignore
> >>> mempolicy is spinning isn't allowed and always prefer local.
> >>>
> >>> That also makes the behavior consistent - no-spin = no policy.
> >>
> >> I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
> >> this?
> > 
> > I think it's fine. kmalloc_nolock() are usually bpf allocations from
> > tracepoints/probes that do their own thing not related to the main code
> > and its policies. Preferring local makes more sense for them anyway? And
> > if they get remote allocations, the bpf programs will just be a bit slower?
> 
> Cool, could one of you take care of handling this in slab code then? Would be
> appreciated :)
> 

still recombobulating from the holiday, but yeah I can.  Vlastimil let
me know if you've already poked at it.

-- 
~Gregory


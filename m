Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189783;
	b=RV2rjQhBIv67+kB1crmkB/FBTN8/c8mWHg0H/SHROwXoIs3cptmd/alS9zFR+3bTf1tf
	 03BJYOpA4vJJAw+kpILJVzUh6cNne7h6e22rLUwzeMcGnnFYPNO73QpAVWknv4ApZUOVL
	 4X2wNL19EX2L9rrlpOmQ+pTXQ3NTBGt+cGrtsiSe6Dk07VvnRqfNHdadvNDNknuN1+rqe
	 SGH51FwvNUC4TVd3Jf2KxbkI4hGIgZbqvRGCB2xwr991KwqQm6UrzFLxaxuz9xrTmGZlx
	 RFkgrwlsnzwTMDo8yZ1G89kZ/57/ZJTsxMlRYYReqCpDKJ3Q6SXsUamDqrNn+pYZ7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
	b=P8ZuD7kcMsq2t87YO/bCFi3vv19y+1XuYY1L6Nd6EJR+JQOTkD5eDxDJMuJHPfLUa8mv
	 eAUDk9PJBNF6ptPA6I4iNfWsFw+67tEzNw1NLVDizLDog1gY2iiYJEY842Ca3M9ksj4nv
	 ZxF1uEnFb6W0416nVZ2sUkZYOpjSJg9fLn5Hn9dS2g5KtD/AH8CKo6yrSCE43w29zFsdg
	 8yZlRD5/uvTunW2Tk9nUn82Yb/cYhMu8pey3ewvMARqpvdqsLBS7QirSZNw4NnEV0IaZw
	 51e8/6WhqQ3xbtrpPFH15WLPDt1/Wip5P0cW8kjap0Gqs66m91VaNkExbg14sydI4qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="cT/SZ8Gj";
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB1F606A327
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 05:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB1F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cT/SZ8Gj
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53639b8903bso152705041cf.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 21:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189781; x=1796794581; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
        b=cT/SZ8GjVUZOq8mBd69DYBJ9Zxjt57yWb9NH7Ryhb8edJsRPPoDe3eTCHhkepfNp3m
         AkZz+Q7rkSh1hykjieHEe6IlRQp4EfqXm23tlrPFOid/jI5cN8RWfX2ePurjEyvA+eFy
         cXM/gs2zA6KHUm40LhZz9uAhXidCHnutUy7LmhjxyCZs7NsjMtvDjthCygdYLAvMRS0T
         bNYn3PVLh2HgjQdSeqmGunVapihssRFKxnyu6LNl3+VCQc1n3T8SYZz1eJ0IHngqRYPo
         LdgnMjATi4Q6fecYtHeOUGf6aYktKp+S8r0tdzxSVI3btQfG5Ulq7jmild4nDP9Lqjuo
         CODg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189781; x=1796794581;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
        b=NrAwh9u7pO4RtaLhRJVub69yKKpiN4RzrmkGty56FGv6ZQ3X74y3tAqwIXzcGYP/e9
         qqxz2G1wafU4sxGtfmPRNN2VWZYBvXBjI2i/7EPMBbYrMEex8e9ai+gano0EIsVB3bJE
         /KyO/g3KFCoHY/yV0mioV0CO6/MY2enUJW/o/CZQ/mD+0WmD19yHN75LTxyk1CDidPar
         /0jtTBi9ouvhyFXBe95oNg8ScGgqcAbJN4C/l5juioS05QstP3vBuNm4tGRR44G+oWJx
         BgN9RWFFAnPwJJqMhF8Sss7Nsr/HIBYLjnC0e4GXA4Q0E7UhtEOUXNW9zjfsyJOROiCV
         EhyA==
X-Forwarded-Encrypted: i=1; AL+hErF/4wJaut85/DEN3+M4BEKJZN52KoZhIklQ0hMSE5WC1lqzjHYXCADVIiEKiV9CavS1uPiqJQQABxvMi0x5@vger.kernel.org
X-Gm-Message-State: APuU4Z93T4Zyk+n0j0gg2cpTsBy/Srga5F6asTQM7Mt8YMA0WNYREB8o
	xGkqY27SRcfiYJZHAVZNLiqS/yyZwo0kONq+61562EB8R+cuNdw8sTboi/4FB7x1mN0=
X-Gm-Gg: AZFdTZcmZLdEkGgsUW0kgTrnp5iVLixC0d2MCnkPERFhUwgrVYXaI1wUFIGgyX4PpWE
	MmW6Bbl2xjOxH0q+cWw+obrasvK04SXy3toVJf0DkirnKzthKbkvPupSrQ5mfRekz4Ka7bGsCgr
	taoA36UftYvddmOxLSvFYGMAFgVRSaZ7xY91yv0Ys/E7Rj9HptDsBzWK+D0ZT1gcama7eN2b0An
	X50iWFH9ZmToqFnmlobgJ/TByWz+fsBsNBKFDevxlG23RFoybop6ORbrtxYVLnTj/6p6wAETvru
	X9mc8Vs+dsEjvyHNKBWrgLTufIpLpm/WoSFnIkLSquPnDtquaDtC6UrqPRWVZAE7e8aZ044t1sH
	8ZXHDe9KHNYj2Cl2r+y4wOXOkg2f1vrmKrvjSqX6yua9HW+Ih197TdLmAV5atCIw8jg4WkRjdIl
	dXCXbKGYk32zVU6pINoDACvP+donvfgC/fkL7Wt15CSC9XCkwaLO7n6wRI0TDpEJKKh3Iqwf7eI
	VU/sd24iAxIUh4tbH3VyaIBR7MoH0mPQWRfme8I1oGhVSfS8S2G2rvk7wPMrr6ks16lmzn+M4l9
	V3FYub7hTmzNCeImkY59j3aVYn8igXcKNH/dT9pHrRU1zTfLHh7VEJMY62fER3N3Wfk1MstvGOj
	I7Rp4AcQ=
X-Received: by 2002:a05:622a:a38e:b0:55d:3576:dfe1 with SMTP id d75a77b69052e-55d6fce27f9mr601919781cf.19.1796189781434;
        Tue, 01 Dec 2026 21:36:21 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm241148926d6.24.2026.12.01.21.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:36:21 -0800 (PST)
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
Subject: Re: [PATCH 09/32] mm/khugepaged: check for uffd outside the
 i_pages lock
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
In-Reply-To: <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:36:18 -0500
Message-Id: <179618977885.1767256.10130010747849968545.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> collapse_file() walks the VMAs mapping a shmem range to check for UFFD
> missing registrations before filling holes. It does this with the
> i_pages lock held and interrupts disabled.
> 
> Consequently, a large number of mappings can cause excessive interrupt
> latency.
> 
> Let's fix it by moving the walk before taking the i_pages lock. Hold
> i_mmap_rwsem for read until the retry entries are stored, and take it for
> write when registering UFFD missing mode on a file-backed VMA. This
> prevents new missing-mode registrations between checking the VMAs and
> installing the retry entries.
> 
> Move hole counting and retry-entry insertion into
> collapse_file_mark_holes().
> 
> Also pass end - 1 to mapping_rmap_tree_foreach(), which takes an
> inclusive last index. Otherwise, a UFFD missing-mode registration
> immediately beyond the collapse range can incorrectly prevent collapse.
> 
> This has medium urgency, as unprivileged users can trigger it.
> 
> Fixes: ac492b9c70ca ("mm/khugepaged: skip shmem with userfaultfd")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Was able to reproduce/validate that adjacent entries in that off-by-one
overlap can now collapse without EBUSY.  Also validated that actual
overlaps can still return EBUSY.

Hammered on the exact conditions dealt with here so decent confidence
this change is correct.

Otherwise seems pretty reasonable to me.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


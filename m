Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484253;
	b=PpVn+XoIcX+iDbnA0JVk6USel8JBJVYbsQYKgjrAti+iDlju9n1edgA07X88gRdi9NjR
	 2sRLjwSnwmGwh/Sc1CGAXULWgfEsSIg3tU5cPzPF2VmiPms9GmGH+3/3ol/dD2FBaCvFw
	 xUN1edPCyFPRGvsrApBgOWWOpj6GPHR7LTrcqBtK9l472lUVOCvCLYzb73aufp7rVwNNU
	 JC/GKsg1W82Pg6xrWFckUEG3q2ediEnJ5bc+depRxJrQfx1cSJKuc8JeW8vpoV8Z0xy02
	 1seahoeAfWXT5yBg4AL1Dh3Nkz/vRjiksEXd6qh+u6m/9PTewMj6HuyU5ntGlS9Ot/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=xIUlQ2UOE1XsMLhtm1GHQjMEWfBsIe4RaCJioinGJTw=;
	b=hud8P+MTIKUxq2XAuooL9SFkcjOeG9BbfgucKo4U+xQGlfjYSUBnMLEiP4ZyoEi3FvEl
	 0AQmPRLZ7ibvXUVbYNfnIijuTqP2Wjgnku0pC4kZb6Yv9ARYqN/6fa1Elv+eAreeEgbVW
	 hhGNlCKBty9G1Tie9kXB4/zXg1dmvTSQTYPg3an/JB0jMgATTR1kcN+PlUvwPXXZFCMZ5
	 xdj2zK6yOpxB/tCmTq2oCvVToprC03LtAsRhHVv7jBLhrfUNlgPe7stuq7HHP4b1Os8oX
	 ymL2/mAZLOKB+Rq9BpsJ+uSr/sdW262V/d8adAwapIrNqUzJadKVDSWvyi9upv/mLhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=L3TqYGOo;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A538606A333
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 05:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A538606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=L3TqYGOo
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eafee7931so5391981cf.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 21:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484252; x=1798089052; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xIUlQ2UOE1XsMLhtm1GHQjMEWfBsIe4RaCJioinGJTw=;
        b=L3TqYGOobPpTjiJ1gz4VqKPfkYPQf3f9Adxam/Umoiow2cyaA8FWze2gLlgKtiQp+t
         nqKZo0ekZdygLIJuXG3UpGWEJRQI1+FbhFdctbLK0DvL7+XRnnK0sBpSG/spdHtaEoZQ
         nCmxgtaoXDjkc8K8KGI+j4LF2k+4Lzv3TbotW8Nzz2+aa4Dc6pDHsxhBMdmJI8yioQdp
         OOr87yMBAcuavdbBVfTcmrkt5es3bFnGJGexKOslDCmQ2dUH46WSLSSpVUjn3vjDobTG
         /u1QSgbPIVt3zICXJKi2cPvMViJoTgsJoUduJZg5tRqKmWPLlhn4BfinOsu6nqS4UsKv
         PwRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484252; x=1798089052;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIUlQ2UOE1XsMLhtm1GHQjMEWfBsIe4RaCJioinGJTw=;
        b=ntFtGM9z+a9bdyRwbxrKioAMZWaKPaJDM1sxCC4hv4J+EkfZcoh0yeNZ7bt5XXB5oY
         FjcLalV230xNqXRQiJl0n8narl3knX24TqoC1dHFSCnXfy7HtDeGpZpamRnKNd2PV7Yn
         +goXiY0KW6s5LMMAwSk+w8I5nfIBY3snJGsNueAjVvkIfEpvrgHBs9eDkjdWMUKgrM0w
         GjuFU+UiaRWkujeiQePtfJ53GNx0J8YGffdKBzy7KvYfXPrZd1DYTKhbvqSnjqd+vmpb
         dBXCzoMHBKY/ZBhHHnySdo9wTg/OwSLro+mt+5PZHsk++wp6onYUZt/5h5D3jwm0LzYN
         poqw==
X-Forwarded-Encrypted: i=1; AL+hErFf25k/iOr66KtN18iiK5vMfmkWvKm1R/JC+fgNmNFqLf/MaqtaiPJ4oXWiz0qi7BJQOPS2k1JPtxYW1p2o@vger.kernel.org
X-Gm-Message-State: AB4q+uFcw8oHJMA2XYJOF75ak25kNnkcoFnnzfW3y681oRqEbDSFHUDf
	kasWmK58xOqYB/7mEhxVVRo2fTmqB0mP1s72ZblnLEaGFB55hyN9JFKXXJieR80XA30=
X-Gm-Gg: AZFdTZen1E0sNZztgvOgpq0jUiHHbEn0VMy+1k2E3KaW+wMhU3ziTQgH0yCBhcabVdw
	TAoC3F2x50WcpcczMyMC00XwU3FhJJQ7oRLN+RaWnc44y7bH8Zm50l+45aKNSvrAezRlMgKSU6x
	GWVzinSXR72HHlvTLEbir3aKNpM0XkaBlYuGxinR0nBCnZuj1C26Bc0rrgj8Bz1swGBD0KAzPp1
	nxqxk0qsAYqkUWtUBKGebUpUsQ4jHXAeVOPHDIk4JUGitdc3Fd8FnrgvCeboY/kFr55F0p36UO7
	ownREItmf7YIN4VetDTtydw3o/8NZMPyqJjO3ywzz08jnDblvS0iWzctYMIKhZQMuWzZUpg5Fk+
	K5ffPa3qAvm0xQdaQYP6jaKfS8Doabhz2/Gx2qCUXQceX0RlBLWa3WZ4VMq/C2iMmZP6fNDI6sN
	MgO22O8U+dCNJCIWgsk+Hdjbf+N7WVbecTNJSYbb/p8BjISGh+vTQCT1o12ikN2mOPAGoTzrIJp
	A2a+ThLGWPxFcpAZthg9N7VUCT58unFIs6Snjb3AhzLGcmjbDHzaHhjZTwRmMJphzhMfomraUCv
	6A9OC53514atoSwMKM+MxeuaegkygnmPU6z2YU7gPQYMul6b8t8cWARt4rP2KV/XqUd3ebTFuT1
	ku+1vQ51kcCmPIa6cqTRgSjYdOdE=
X-Received: by 2002:a05:622a:350:b0:560:4001:cc1 with SMTP id d75a77b69052e-56050afb590mr9030511cf.29.1797484252066;
        Wed, 16 Dec 2026 21:10:52 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0a31sm36946591cf.26.2026.12.16.21.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:10:51 -0800 (PST)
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
Subject: Re: [PATCH 23/28] mm/memory_hotplug: abort offlining when the
 system goes down
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:10:50 -0500
Message-Id: <179748425053.2329398.16556641939539473639.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> offline_pages() runs under the device lock of the memory block, and can
> take an unbounded time trying to migrate pages, until a signal arrives.
> A concurrent reboot, power-off, halt or kexec can therefore hang waiting
> for that device lock in device_shutdown().
> 
> Offlining triggered by user space is usually not affected, as user space
> gets killed first, and virtio-mem is not affected either, as it
> fake-offlines all memory before offlining it. However, ACPI eject and
> pseries DLPAR hotplug events offline memory from kernel workers, which
> are not killed.
> 
> Let's fix it by just aborting offline_pages() when we detect a system
> shutdown.
> 
> This has low urgency, as we haven't hit it in practice yet. No need to
> CC stable.
> 
> Fixes: ecde0f3e7f9e ("mm, memory_hotplug: remove timeout from __offline_memory")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>


This bug made me chuckle. Didn't bother trying to reproduce.

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

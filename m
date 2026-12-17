Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486428;
	b=WwJdSH1a0Xor+18L8Pz40+vUUxlty2X66ypx2qkMxg+0ej01ggc11PQrC1LHbDbWywHT
	 JWuyGKfIDBph2wVQ8gC78sV6VZ9bGQeuQlV/GbjUYyT4LiSUGa046Qr8lmFNcWw8VBPpB
	 AN8q72RUnKDwi0bUxX0BxVcj3Y7/xwJaCQgs2o+FR6QyPWEhWJeQwAOa2VheMcu7R9hVO
	 oeSdvy/+Bp6Qr28mK3tXKvPOu1nabJxpD0p18gamsYAvAnyQU9mgaKEoGXYvOAHPzyU/n
	 ITczlcmBArNEY/XMP6Nqr9/3pEKyFswcxFFVVI3vlMC7V1t7lUsSxhuZNnKLWHg/9Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
	b=bBZeXpme5Z0pXfidBrEyGqCW+HuXU6IEIlKICtJZ1p6qLS9975Q/JF7W74toAyFWcFF5
	 4UJLUkAFUH2eNrMNvRB01WlAqE05ZQzx4UrHDl9WPFEt+496IuT+kEL07Fx+4HPjLSZy1
	 88amLcgzXQOq1vsjMqInsMBKR8P59kzAC+GL1UdbS/DiniBSsZ9T2xfE+aw+GuRAlZGIi
	 GSOInKGG0YdLi5HEoeFO4UBaNIY9nDHkrLT5EBu+zYwtPBQxmKqNLNr6SQhxuai4RqO2g
	 hIAWbSseVq15gVbfTMSAgQQF1rPvrxM6bwN3rdBYbrU3avwrQSOtk91EXyki3xaT0wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="nE5/bIFP";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747B9606A337
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 05:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747B9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=nE5/bIFP
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949589c1495so36072285a.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 21:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486427; x=1798091227; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
        b=nE5/bIFPLMUFfrjhcofCwIfN0e3x+ei319Wxc1UGjSby1kNW9IUbwkYh8jt3M9R3V9
         Jr0RNqa+q/QDnD0kZxIkfwjaBrBsJ4lMdsMybmJbWuv4pAwOnAaqp4sH+DpF52jxugom
         bpVKAJlgq5fVoAf/W+JwPmo/zicrXg4jItK1r6euqoPcJorYLuGiTjMjyJCGUnQNmxDC
         y3W55ImSBE4DqJiCKGBbig2opWm65WllQpKqB+jo2NM/w1T9h6DdNWafnW9LKgO6afml
         tk5OMbtbZJRTDpNt0toEB6ZNqEh3Z5xHLRuxUGHIkR9Te9PZXoP7AZ9/dX0cniOyarJh
         j3ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486427; x=1798091227;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
        b=kiq15ovsfrznUNZFGPmo0nzDYBoQRSSj+S5Eqc+UId9d7S+Kp+4fVu7kxRJm36EMuj
         tu5zYNpDZjpWwDGAQhPcVYITDCRr7csJvk0d5C0Q58B/E44Do1j1hEdQaRwBbVGjF9ci
         HxYU7mvkPIyAghDIqYnQt4db7G0ITocq65qgDzAdq49bepT3a0RencBNFT9c6gkhijZd
         B15Z02rSBEFswFekm/ZbKbHGvYMlZZh00u3N1SRlJUekHeQwEVtOU2kou303dfg0YTpL
         87sjc+9e4+XwToXJu6F4FkVzzZGVF/J3uFpJGhHrQZz3Cton0jHucBZJeXMCMSu2gTq9
         JliQ==
X-Forwarded-Encrypted: i=1; AL+hErEssmkzbgh4hATQMgJs676mCw9JlPm+njkovowCgFJpilCFyosLrrbqPoG5K/b2BoG4LXce85U/33vb0oNl@vger.kernel.org
X-Gm-Message-State: AB4q+uFc9FOfFg+IjxYMEsMFzmB1CPUsUEYiBbUF/nlkE65Y2flJgjpM
	D9rjx+NYQ6H6xFWr7YypOguu2TAby7cVwfW4XwglTjV00anAQs0kFzJtMJSNJsw6zL8=
X-Gm-Gg: AZFdTZcDz4O8UHmYlNN80pecQRPbhzukkarndayC2P+KgTkvZURhpbiz8MI2tGQ82sy
	vRWmt08/BGy4GLFQpKZotyYay3tXZFUeHfiI09JRida1miP+Ii7SOjU7xV7hwfa0RMTWmSd+Jxz
	Za+JJqJIy5k0jqtSYPw+quXLYym0T2xCSugenX3FULrbs/FlDfTt1vl6Md76zVWTajxEC2eKswd
	i0nXbJMiiKDBrQso1dT+zJPm5oFxyiaEC6p6vzdDoMRbucnOvUIB3b+HA1lPWdhj7AZvH2evWmE
	imBxhRlVvTz7QbQAVxVJ9tzI1DsR+WOk1bepfoYsrozlgzJqoLtae8+to72WxhHAO19IMSqBVO8
	TSsbSUvLjqyYW5FFAjw1CVLa6nJ+y9d5JwgWsRXrvlXNcZN3U8Lwe6idttznFVtIpD5LRiC6qby
	fRaZBv6+D2TqOYUvN/69cMH3LmzFT5/N+vbioxRV8PZGUkB7eHZcdnsbTlE8QfB4TNRxg9CLyXh
	VDgBiiUOnAqsA5VP0Dio86Bzz+LAnKVTuFb+Y/1B2Bkkj+JQXCT5LqHZnLEcY5p2bovPegL3RYa
	VR97Ybn1BQB6uUrY84bsZkZlvc0LQRipQ/ghdGt/6clWGCWdLtFT7gHx0GCkQ6JL4tNjYLsEt10
	ACPtOJDIWInbIZBnfFNR/kkqMxRAfh2h751KMwsTvdxHduXbz
X-Received: by 2002:a05:620a:4544:b0:949:75de:b22b with SMTP id af79cd13be357-94f0f3280bfmr118339285a.2.1797486427284;
        Wed, 16 Dec 2026 21:47:07 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aec5sm343984685a.10.2026.12.16.21.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:47:06 -0800 (PST)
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
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <179748524767.2329398.3161392343075495502.b4-reply@b4>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
 <179748524767.2329398.3161392343075495502.b4-reply@b4>
Date: Thu, 17 Dec 2026 00:47:05 -0500
Message-Id: <179748642568.2329398.9929616419284630670.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 00:27 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> > Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> 
> bit of cleanup below, but 
> 
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
>

after another attempt - reproduced and validated as well

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

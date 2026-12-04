Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382649;
	b=LV+E/qtLTfijXHmFcVPNuBFbp5Qiwy6NGv6tYNzNhFHTcIcBkbgIT1xUiwQo/lr/K0qP
	 FJDzYhKqvzK9l/G5bnNY2ufS1wXjcxhQcC4JimOQHDGOuZ7J2aSlKTUJrRsGGgqUxT49I
	 45yms7UUw3GT8rIS6eTqs+rOqa+MhvQjLzZ2x4grSDwqifOjFhPAGdtvozGTVCVpK/7Z6
	 ZJioCQPCd4QzlIE3r436CE7NbtE3Hyo3EWqIziXY28zIK9JctyOKGQjCiXb/meDdNfarD
	 g1Q53EVtQ/w27ywXScYNfRN3KCyq7dCSFkDjGDDzMVD0+/l+67ip2G+66AaEnPOGB9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=s/zWNcH1PSsehJBxSy4dQlrNnt3oyJH4gbxF8Vsc7vY=;
	b=eLkot0pLF9XAAncLTMKgSJOi5QeAAKVuNe3D+rpG1t3d3QhQ0PtGV85r9J3KGtU9DkNU
	 7ipgo0HY9bHqkcHJgh6rU10+woHRfoFkCy0+DcBYd7bTuLmO7viGocIxq1nayd8etmAJT
	 xoz6o+o1rpM7Yk+WedqV/lSAL7V3Fvjp19oNKHm5V5Ps27TDIXiMEtPhLlOSTCRRF0fIu
	 jyim/b4gCCmT3EsPuG3qojnGlKyB5I8/rzoBsaVnGINAI3oERVQniOkRkjg+JJUkMAEul
	 E9D2oj2sgPSdwz8Q+0/LNKBC3PqULdNZIjlL7uOY7WlcxRhOXwNCDIkOMmWp35EXyqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AonxsZKk;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA7F606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA7F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AonxsZKk
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb606491faso3031285e9.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382647; x=1796987447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/zWNcH1PSsehJBxSy4dQlrNnt3oyJH4gbxF8Vsc7vY=;
        b=AonxsZKkG25vJVq/EaD/PbxaCkaNqfIpxuvX3luDcCf1S7O55PmnA/CrdQ6ZwSUwWE
         Beg9etRtE2BofNtLMJForjb4XWUG507puSocuJTOqD2KXre22Yx3tmKuGVrMQSnuL+Rg
         rildyApkXiq5AgzcMPZRcWyS0l5dJmVyt0lfwlD3eacm67+yEPhcVoD38EQjNsGf6zcw
         48LqT6hkpTxrpmndTZjYBLFtIdW6p8x3WnM63GuNNtjFdxG44uLdI266jCqEGLCObw06
         tZAOqVhH6/rnBvnNKI6cv3THHETX5LpJd3hE0JXPLJO1EciwXtkOIfxAmXdUMe7Ojp13
         EoyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382647; x=1796987447;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s/zWNcH1PSsehJBxSy4dQlrNnt3oyJH4gbxF8Vsc7vY=;
        b=Zgsqz5wz4PEJ9NRPtDPSZ6hkY/a6jzHdcsf+Li3Md5b7+YaErUFJStP8yaFWdhxAT5
         u24Cil/dPwbckJfHKmATI1xf5fnrayd0X45FMCFtyEMw8IcuKlLhAbSdPYh7g1+pcG0B
         jNMkAKXdEssjWf+D+tOtrtBIFlbfkXl9eawUIYF2uNvhTWoA+texDVX+dCfk1G2SRT2n
         W3HMYZHlFw7X3vQOsNGQI3Y+hod84nmPoiysSQORdfiMvRO+cwTRbW2lVoZ3UJa75sXC
         TFMS1TdznK8r7UNzFG80+4a493RKzbexDoz1VIa/6HJkybA1it6ppfJodXolrNk2tGIX
         Q3Jw==
X-Forwarded-Encrypted: i=1; AL+hErF9LF0F00wmsglL5y3GYLuXxBSWNCg1s546ms5ctaAPWW7qV8e4PWglMSw93TsCX7oSib1r1z51I3iIX5Xc@vger.kernel.org
X-Gm-Message-State: APuU4Z//PTlLIS8HG/modvh8sp9HbymEG5aqvgD9muYgePqTKLP2G8zp
	oY4yH6OH9/Hm4IFqZSMrW7gP1ndXluynrQXDJBdr3CM2GSGH5WlTXcS8
X-Gm-Gg: AZFdTZdyiCpUJrkE8mdbaP1rESeN9Yp1U+kT2wvJXacCtrXT5+s6rB1T1EL2uTfPcxs
	xhIv9Xx51z7l0bYYFAW7SbpuDXPAQRppJDrD3bjlV6omVHKMzdJo5gC/GvBQhjc2b/3fNkX3dHP
	5xFEUph/898C7DrqxDjvgo+EWcQxBMJcpTAMh9bIXt1ADZLEhBmQYeTox9oh2eDw0WYf6G/0N/w
	h7ScJqFIcUvjEVtHSQmYmtgVrmBmLsjv52Rq/QkMEcTspArI5QC7liakkRgQcMLS72GD2ErMYZ+
	eLOETDYffnSKDZrr0JFhCNQdrIIj4SU8nwSNRj+VoEil+8A2eNMIIdc1Fb5ugAlNYLwx31qQZQI
	UFieZjlBWLCsHGLGIwe18DIsuPgnzADkKp425b0fGS/gIY5au4xHjKGOUv+boctxrG8qnX9kZzJ
	X8NkyRZd9fl2mM79LuJ2RChUsKNxUkcS1DCnDCKO4huhne4orqrFwQirkT66JkoaFJGQ+1b3Whv
	w5pZBKf2V7dcEX8uQeUJP42kCTwJ1OejJ9G7OVjnJuNSfg9rdAlBZrDt+ly961I6LyhBD7LWR7i
	PuJwYCqjHdX+csOPP3AdJAU6LcIzPi8lTQytnYRRhOD7W6o4N2BhMoE=
X-Received: by 2002:a05:600c:c8c:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bbeb8bd834mr30904045e9.5.1796382646855;
        Fri, 04 Dec 2026 03:10:46 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890bcsm140246705e9.7.2026.12.04.03.10.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:10:46 -0800 (PST)
Message-ID: <e4096b26-b8f5-4ebc-a55b-826426cca1ac@gmail.com>
Date: Fri, 4 Dec 2026 12:10:43 +0100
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
Subject: Re: [PATCH v2 18/35] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When truncating a file or punching a hole, hugetlb_vmdelete_list() uses
> vma_offset_end() to translate the end of the range in the file to an
> address in the VMA, limited to the end of the VMA.
> 
> However, the end of the range can lie far beyond the end of the VMA, and
> on 32-bit, calculating the address can overflow before we limit it.
> 
> Consequently, we might unmap only part of the VMA, or nothing at all. For
> example, when punching a hole covering the first 4.5 GiB of a file that
> is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
> hugetlb_unmap_file_folio() later unmaps the page cache folios, but
> anonymous folios in private mappings, and for example poison markers,
> stay in the hole.
> 
> Let's fix it by checking whether the range ends beyond the VMA before
> calculating the address, which also simplifies the code.
> 
> This has low urgency, as it requires 32-bit and punching a hole that
> extends 4 GiB or more past the start of a mapping. No need to CC stable.
> 
> Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to take a range to delete")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382499;
	b=M5SkwVP4MdKXsvoCgCFMkd5pPI9TS0gzjDtH4Tatkyh1oO9GM2yNGBUbvA4Y6lvWYWOc
	 bohzHw9R2W1Z9WbJbjUculrAQS+X4NN3JqsLAdZKZzSNwn4yNqA1lYCTxn99x5pad0EEN
	 aAdc7N7W+j7aM8DQWK0iloJ/fh4LC+0kEEqRJWdOAl0r94XCpC61LUt/B4/RfWzwBFS81
	 VKwyrQxDF8pnygm6eqyTa45yJJ0ty2ZCwywXv5spUEJzkZaijOO1Hbt7JL24vrDb4wshr
	 GTswp2gRjHczaw8m6GEt5qRANGiaAMUEkX1+gY0uy02NxWwkwsU0j0ucLgwdBQyERSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tPmHjf+wwd1yN5NFmUUemYASY478EB3ekSD311DnsFQ=;
	b=zM5YgiLgH5Rb+7zdECDtYnFQ/T6K70WQhy1H7wgo12RijZ8PnforUWEPBkfVjoX5pids
	 D8uxUDjPjy14+chBfYTLP/H6r9SxPy3tltZaLtAri2MDuBuElTz7E8+gNRk0RuOJaNoFV
	 WXktnXkVZnXlKt3hgmit7Elm7FxWHQUT1DD5sqWqRFZWzjLUxuKJN2+73XBQ/aYOYPkMF
	 ZaSbc6rQl3FK25W1IO0TwTfPpXfDulfkWsi3b0fouiQIiz/0rzU3ZkA93kwyPeXWjr7WX
	 X/aQAJlLc5qRaF9Gid4OMZjEtOE2sYPBr/9PKXaeKPsu3+bTJuY2JVsMe4KiI4sRsnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVmbbv1r;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A739D606A68C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A739D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVmbbv1r
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so4694835e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382497; x=1796987297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPmHjf+wwd1yN5NFmUUemYASY478EB3ekSD311DnsFQ=;
        b=SVmbbv1rWvyj//KO7aDEU5kW5n4vtm6w8zGWQKafl8XykgqEP+MZP7+YcyBXZpqCzY
         JG/EFsU3DZ9G/utG/ReP9kA/EZ3hjHqz1wrPkThP8dFM3/IWVDHqoGa2US8J+5SIvuaQ
         shhVabnmAJ57HsLEJZ/zXUd47iK5skcytEROZHd1hTIYwP68ooGUQxKhhnaBYOE1NPyr
         oh1qlqahqomvod8At6SHzIqAYivmFRsl73wHgvqXTASUa2fJHiXcw4bMiKkA1p8IkDwK
         MeNQgjvGBk+vcEDfCEt9VPwg1iEVwmrhAmzYd/mPxLkNq8vvnt+AvI8XsRBDzH9qYbed
         xfYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382497; x=1796987297;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPmHjf+wwd1yN5NFmUUemYASY478EB3ekSD311DnsFQ=;
        b=Q6xorEtbawRAKFao24H+5+J7dxbjWw2HukPYhg6nUAf0TWCAzPPKXvw1xF6gZ7jb7/
         DwiNfRcySfzx/IDTZFEI1zZrwj+rEdfsAgpiajsDBLYbxBYqDLmCMA5VW0g+L0iWRCDi
         FqEIC8i4R41SFXW1hfXQRqUoZuvmT98gRcC5doXMrQTNKNUFwx8BUMQN1xh/RPO2mSC6
         Ueg5XE3iOU7DmZEy/WpNzzqIIbW54YY4Rx3NGFpUmCsNmslGvm0fDn7Op555eLOS6wQ4
         3MjRmoHp7VmXocXdMTu4FKZrWPkT+8pPXQzikXBPmr9H9Wm7oJDYdgF/1EQBKNuFHYqn
         P3bA==
X-Forwarded-Encrypted: i=1; AL+hErFErPoDwxLujRO4dj0sIpXBPAaYpk88aWq0XkpbR1fY3ums/ALhZPKFMa3MVPl7Re8/iyMK1iWUNSeXde6A@vger.kernel.org
X-Gm-Message-State: APuU4Z/5SaFqTkWMWUJq/jyuVHt5LLfxf9Txog89sWa7He7wQpZW6e74
	J5ZGtht9dyWSb+PIKnzHOLxt+GrKH/7Jf8ae6yJoHc7urDVSs4lZDat+
X-Gm-Gg: AZFdTZfDHzVI/usxAhSnq5DDWu9bHMBw1I2ANMK+UEKtu1RmClVF+hbgeBflKl4c7WU
	SULGAN9HX3IzXjK3cDuHWjkZwFQlnOPvXbCInTCzfyvDKUvB7i/IpmbGDeym0ZO3TEz9mnAc9st
	jG2QJAij9bsGoNg6DdUHsNY/N/diAjGqb+lioDYdN7RfNLePt766xNq630odgINCwbt2vf/F350
	poZP1Ot+D7NtKXpq7WbSHiMi3o9am9mobHYYdYoamu7G6s2IKnBSQA3euiTCN7OOG7iEedVEpuS
	Na1YuNEVt/WwSK+US5AjuydRxGZLhxYd3M8wmO45pjKzG+vESdcG76JeCaX5+Wn29vbrj3kup1T
	uULleUhSd4M78Un+ou5lOTcYIXWBn4qCN2RTyOPnCWZsNPiIIsT29SykCSv95wat2NVGWM6wNg9
	E7FVjlzBvifioGx5ryM4Ffhg8DjIpwijbexSdC/J+OJIT664iRJwoyivcsaU0iqh/RLOIf8IcET
	nwhwYnMpFngGGyqgjEx2bez4nSW/Aa2FtRkVpAWLAYS29ErlMPCjIKn64altVGKO8DRaHbPbjtp
	OtkUUiPnUza2/GBJQ8P//FLEMWSUd8L2p2iST2dYTagXbTJFiIvarlo=
X-Received: by 2002:a05:600c:1153:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bbeb8df244mr18800325e9.24.1796382496954;
        Fri, 04 Dec 2026 03:08:16 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm158817905e9.9.2026.12.04.03.08.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:08:16 -0800 (PST)
Message-ID: <5d1510c4-0e42-4bf5-bd46-8a3ec8bfecbd@gmail.com>
Date: Fri, 4 Dec 2026 12:08:13 +0100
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
Subject: Re: [PATCH v2 17/35] hugetlbfs: don't overflow the pseudo VMA address
 in fallocate()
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlbfs_fallocate() allocates folios through a pseudo VMA that starts
> at address 0 and file offset 0. It passes the file offset of the folio
> as the address. The reservation code then derives the reserve map index
> of the folio from that address. Confusing.
> 
> However, on 32-bit, that address overflows for file offsets at or above
> 4 GiB, while we still add the folio to the page cache at the real index.
> 
> Consequently, fallocate() of a single hugetlb folio at offset 4 GiB
> consumes or restores the reservation at index 0, messing up the reservation
> accounting on truncation and eviction.
> 
> Let's fix it by setting the file offset of the folio in the pseudo VMA
> instead, and passing address 0.
> 
> This has low urgency, as it only affects 32-bit kernels with hugetlb.
> No need to CC stable.
> 
> Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

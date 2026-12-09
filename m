Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808213;
	b=DB1a1pOpQas4AJ5gmFl6w71KKAyFwK7orDf/TJtd41B4UOvEw4I4MAY4VAchbKBw9i8N
	 NnI+CVWIBz+QSGrw6tpPKWl2rua3hdsj0XVdl4xyUnBoiLc3oaNnMGXRiGwigz7wO2JMA
	 S3xfU+PiMAzX1COnfhblEznL08r1wzlcbLVRYbKLCDDa3OU4KMbqXarsBAPXoyOkRjqY6
	 QEU9f+7HHaTnSo4owgi/AtMVWjhR59awRHxcKRI0KyCaUN/cC/RL6ZUEgwgyndU1lf4Vs
	 kmSbxPPuG9dUbYm4lyTg+KBp6vuoQbE50iYjO26pShdm8pixqrMVSNeXnPD8v73wdvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/PSdXdGWTp2m6Wt62k+mBXEcnhH2L+l6ZSS92VpwIME=;
	b=kMsbfQykouLMgSO3RMo1oGLTuaZn+dxave+baxeCuPS/l8XgnWY+HGmjIZNXQrn6VimV
	 HZGt0MgV5qIxGPSSqSDgoyN66WgJqAgl1Ke40Ay7SCt9JKD9Of3nIX54aB69xOw4qqoSR
	 vGIg2Thz2zVgrGFqD9jB9g/uw9+wrN7TR+a5XHrz7CniJ9N9N4e+9UmfZKwW5taQ5fuM6
	 4vGhvX75fgVaN75b4dxz2IAt08NQXQ4PLgkcC5fAY+dIE7PEcYwXRNzutN+4IMyHBjQ0i
	 TJrh393WA0O9LJWG4oCYYFFRXnGOW3fNlNbwiQqswtwzAmGyfUZLMvVBKYBGt6guVkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugkTtKa9;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADF4606A32D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 09:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADF4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugkTtKa9
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso401585f8f.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 01:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808212; x=1797413012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/PSdXdGWTp2m6Wt62k+mBXEcnhH2L+l6ZSS92VpwIME=;
        b=ugkTtKa9iG4n8Qk2l6GUndcWB1ZVJFHlIHS8wJ6EPxE9JaY/n7hT5xryuBD/ZqGYrl
         pBKsfJlOBohFMgO43ESnRmU8ejwvygb4NDhdsRNWXDmFQrOYl0Jrr/PyzUd0E++NSs3N
         o+nYThJA7dw27swiImX1bvUw5yd4u375iW/slj4NAanpR0jCibU8lMwPvQJvuwOgu8cJ
         p3Ltm0K3CXoQheRBTNB84OuSJVMPdyaRD4hjZfSorsWPgdTfEyVDEjRS0b3kmfiQXYRI
         AhGNBld1iLrwZIOPWNomQpoC4qqjdy90pV3nX7/M2voadxLwPymnKK8pX/mdXNTxc0iO
         LESA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808212; x=1797413012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PSdXdGWTp2m6Wt62k+mBXEcnhH2L+l6ZSS92VpwIME=;
        b=HNenJwO1KC4fdw0paOYs1DEUILS9CQNf2q2ebJbb9tb661vSl6d8JCYlqs/697Gqr7
         axKIAzXnOCvYws1MatoAWTjZwlB4l+79XHzrfb8EY8QphNoDgIrcRAye6hnGeCQemv2u
         LkJ9N3M3treBMKnedi0zC6aIgprQwQaT1x+fdWVfwMD8F1siOxA2xDcfAxezsu0kf8Vq
         GyFXCSTZ1Js70mfjlv0jcPV9cAILxrF8warCvd9IKjnN2tXL85VblJyxSzlZwybXvZUB
         cm7VUAKLLCIWNCd1jGiuurAbUVWnnWmLgyURby9x+t06Sqp38LPVWRfYMlQqNPziDRaZ
         r88Q==
X-Forwarded-Encrypted: i=1; AL+hErFoEpOUKLZSwgpZIZtNxHx3z8GVhHlAy9vMQqbup0V72OsTzHXXVRNHJRBhjbgJWoq5Ynb9NKA3brP9oDyh@vger.kernel.org
X-Gm-Message-State: AB4q+uFK7vGNEQYnE0+AoxWQoGvXbdeAXAT7WwTLz8az0AwzJN+KKQD8
	tnPpMcR60osD7TSxgTaZEXHSM90ehigN79MiO6ldaXpIBxlbu9IuD/iE
X-Gm-Gg: AZFdTZfGtIxPdoyJyQ6M3Ad6xLFA06X7ML00UtyDeA/Pn4Z6FmS7Wr5s7idycKXZ8Je
	+boWxkrcdFGAQ65C/7J7vAqyx52ih/ri9JGItMeJNv+6Y8/KdUHqdRztEYs++bC+cpU4vgL1sjG
	m4fL4QdrI+pQjLkjieTtN1AQuP8KsjXYNXauwUM2t5oP8ltBLd/XESl3ZQJ+YjN1pw7gySH5jEU
	ItufCqcIReXstYIt0PxQsZOXMVx7xLEnsegr581zze4Cv8mF+ItqLxGRUVYy/fyoiHP+LruLbow
	3FtgiSBkYjDyKrjaqcoYgqIbFE3JlHqPxaGklv8AkBUvFMFZzbrbwkKebenkDbbxB4GEoX0vzlK
	P8g3UFeq/uHIMh12lLmbLJJNUOHXf3v5NdEpYWpX5f4G82zGldnM2kpkmSh1ch/X5YX8Y0nN2O/
	ZHoSC664W1U9DEEVIrU1kVXjp895Yjc2d6AeIZCBBUJBHHwT3iEYreCzOCuvHZR3l0LUaIsQzm8
	rsMEDBO4aa5t5us+iyTT6oS9qiBkwTOadci2xtJsdgbzlqloDX54eq3pov5/WdWW+7o9GW3pyjw
	MupzSk3hNwWKa8MLvvFjYfayw54oBTlIRfeWwMHfz/NeB8FPzSCetd0=
X-Received: by 2002:a05:6000:1b0f:b0:4dd:8439:cfad with SMTP id ffacd0b85a97d-4e04aa1696bmr2588288f8f.47.1796808211632;
        Wed, 09 Dec 2026 01:23:31 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4732081f8f.21.2026.12.09.01.23.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:23:31 -0800 (PST)
Message-ID: <b403e219-7f88-4381-85c2-23fe476cc281@gmail.com>
Date: Wed, 9 Dec 2026 10:23:27 +0100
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
Subject: Re: [PATCH v3 13/33] hugetlbfs: fix integer overflow when punching
 holes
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
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-13-c58829b0625c@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-13-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 3:50 PM, David Hildenbrand (Arm) wrote:
> hugetlbfs_punch_hole() rounds up the offset to find the first full huge
> page in the hole, and zeroes the partial huge page before it, starting at
> the offset.
> 
> However, if the offset falls into the last possible huge page below
> LLONG_MAX, but not at its start, rounding up overflows and hole_start
> becomes LLONG_MIN.
> 
> Consequently, we will zero from the start of that huge page, not from the
> offset.
> 
> Reproduced by allocating that huge page with fallocate(), placing data in
> it through udmabuf, and punching a hole starting inside it: the data
> before the hole gets zeroed.
> 
> Let's fix it by clamping hole_start to offset + len on overflow, as
> there are no full huge pages in the hole in that case.
> 
> This has low urgency: hugetlbfs supports neither write() nor mmap() of
> that last huge page, so only something like udmabuf could place data
> there, which no reasonable use case does. No need to CC stable.
> 
> Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

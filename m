Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380349;
	b=ctw02SGIq/ZpR3Ai1bNlLDQdIx0gq3YTRqBVuq81QNZWTQ4AUbWmhSepccjmTJb0m4Cx
	 7+jdhXeL4KsBlv0w/K/qDqfKzYG/nqFmNa6BNx4OT+tvInGLhDfNzScYwP74dPd0SpShC
	 qgbiWy66kembiyVdZNCBqzS79oBv/e3xI4nllifjr+w6OoUyi0lPUx4HDnYkiL2zeBkut
	 J6QiPWain0P9CMJwcNR+79SGb14wG5hzR/qxe9vDVeBQAoOdnInZNnezNjPd1VjhKoOZs
	 O8R40l+WFxAtTK5EzA/4fqAr4LChn+JLrBz+ZZki5zf7kFIbu9kPECP0daBPAkAGf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
	b=GJ4hiDlQWHAgrsArEpOWLxiVtAOoIJg7h7JyXx6PetaUrUmTgaY2pv7y/NQFtR22wk4F
	 +L4em32S46Ep0ERs98dmWRCyjZQy5bi/h+18t5be2/dbfAFsi5GS+ob87/xwKMUryMtXo
	 YHgTdP2iF63m6m02vdmp0cXg7Fk1y9cLFvbUaNK+ZqmcUEXfvzIWHX69A51MqjTpG90Y4
	 EWFGaclGlFyLHXQpcZ8OcJZ18oFmEWJ5kHsqa3/hVoxMSE9Y+o+vzu33XUO/WVAkk5jnG
	 pX3+osVWvxLdM8j9MmpbTUq7OFBeXR/oit8Vbgr2OzSLFPE2melbd7LVeQvWwcIWZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pK6mWhkZ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D55606A337
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 10:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D55606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pK6mWhkZ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so455423f8f.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 02:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380347; x=1796985147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
        b=pK6mWhkZvGtI+mo2bYzkMKZVzSEwcVHaRsF54QRq1qHTHEZgFqg4Jv/PxHFsW2cP+Y
         6aOuSySv9GPb5BWlFMe7hKZuU616k/oo2uaHg/Cs6UGpeBcvij1mm5oEkiAaRea+w9DH
         DpKUMHPqwOdOPkNil0Xxy0EvyoO7kDFXUWUUnzGE/vabJiD+0iP7kQMPRMA3lRX2om0+
         eVxaNnsnbLSXOsjb4/b1Cc+w2t0GOlXMD4lgFMKApjghv7pSj1n/QAPxFYtylYme2ID+
         tDB0d2NQF5Fc9OfxKQ6n8eCIpoE5wyCsDcSoRR7ylhfHsF/f3lHS0h56D94CGctdlO+L
         2jHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380347; x=1796985147;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
        b=fM2HEviryM93B3yFKRbAEB3aZt3iTtUbrS+Z2WFaDXiCirRk8wKWn8PKqHOdtHx9TO
         upcK3Jrh4HMuiXKwa/4MA8i+tgCRSfyeBtN6uskEJ0n1kiK1U78pBLLU1dEgXrJUCbnM
         L/GImu4CZjm0nWrYKPIjhdhwiuZHvblnC7U2LPmRJh0LQCxEc8/mTUcmOr+jr6FKdB51
         oblOrAi03T8JNS/6BV61vVKAr1LNaECBGHSdBXBjEetXEr6k400Gn1/rJ7h5KLEXVwa+
         sREp7Yz5yutZRfIdHHcz/AfI8Ufb/OtzaPARpmkiDx1VscIFbl7IEOJ8AptlDnu3hVBE
         KZUg==
X-Forwarded-Encrypted: i=1; AL+hErEU9rSpBnOed6AXakNYIkHnpRDYZu48bo6zW0a0Tw5SjGYZrO9u3/tKIThIiCocb7jh3wUeJB9ImQrsqYjH@vger.kernel.org
X-Gm-Message-State: APuU4Z++TrjtPYj65g3YsIOe8y22eMVg+75zY1POUrL3+c++YJutDxRF
	leNTOiSl8WPWqn3HOO9XJbh6qA+3V2BW+NUc2eJM9DhaUZyJ/bsYHhNq
X-Gm-Gg: AZFdTZesVkfcMywJFgziRua6wiqFaFgu4yJmhamnXrjq4Ttenjqb+txeXus9aQq80Uw
	YsASZ6Gqwn6BaTDXGPG2n38eQzflUA1m4d0RTo6lzi7maMY0n4f7HddDAEvGqCYC0mf9pHeUT2y
	kpSElfWpgGUUXD9cpdoWI43pLljRgeSrcdG4Z58cX9zf8Mbz2U3ny/kWHZallB48VRMG9NBi1NT
	oS8KP04Z8ojCa1nTDL2BufizHZl6PzkqqppEgU/6pyOaL0/Q89wcpcGhiB/B2dY+lbq8jeeMRGi
	MKJOGzJCp7YwOiZdTXctzWEqmdAcEk8pMLDLo3pbPHTAIlvfxk9G5n82kEEu/oc8ZHQ8LhrOB/i
	CEyQcWyHKUGmUgJoUqDwSVXzIkFJNOu4YiSywHhCVeyVukBxbdYH6hkwRMfBXa9i0dc5NOBWKtP
	CllmPHlNhRIN1O8SmNOSQqF+MKcHV1OfA7Te8AHaNDCQH3IyinoLKJQrbxbQk/81/iUj9fthfPy
	fvOrDlhjex6n4E5Kc6zassyjPrfQ4gK+CiDDd/3nDSqgymNhCa3hiv/mDXiW72MxumaWd8kTIsB
	JS7YO+tD20MHPUVIfFjGd9Qfz8XQMf/qxKFcpB2QtgkDs9t1OmQfIjdS0ohdg29ShUf4Eab8oyz
	A
X-Received: by 2002:a05:600d:82e5:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bbeb8afe06mr28985035e9.17.1796380347133;
        Fri, 04 Dec 2026 02:32:27 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm1029408f8f.6.2026.12.04.02.32.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:32:26 -0800 (PST)
Message-ID: <c8ca8c96-c9b2-4f2b-860a-3252fb46f064@gmail.com>
Date: Fri, 4 Dec 2026 11:32:23 +0100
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
Subject: Re: [PATCH v2 06/35] mm/hugetlb: keep HPAGE_RESV_UNMAPPED when
 forking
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
 <20261203-hugetlb_fixes_2-v2-6-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-6-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> If a COW fault of the owner of a MAP_PRIVATE hugetlb reservation fails to
> allocate a folio, the owner keeps the folio, and unmap_ref_private()
> unmaps it from all other private VMAs that map it.
> 
> We mark these VMAs with HPAGE_RESV_UNMAPPED, such that future faults in
> them fail instead of looking like the data was lost.
> 
> However, when a process whose VMA has HPAGE_RESV_UNMAPPED set forks,
> hugetlb_dup_vma_private() clears vm_private_data of the child's VMA,
> including HPAGE_RESV_UNMAPPED.
> 
> Consequently, faults in the grandchild of the original process can map a
> page cache folio or a new zeroed folio without any signal, silently
> losing the data.
> 
> Reproduced by forking a child after writing to a folio in a private
> mapping, exhausting the pool such that the COW fault of the owner fails,
> and letting the child fork a grandchild after freeing up the pool again:
> the child gets SIGBUS when accessing the folio, but the grandchild reads
> zeroes.
> 
> Let's fix it by keeping HPAGE_RESV_UNMAPPED when clearing the private
> data of the child's VMA.
> 
> This has low urgency, as it requires a failed COW fault due to an
> exhausted pool, followed by a fork(). No need to CC stable.
> 
> Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

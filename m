Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383522;
	b=pXwSA4gXuqVbYqoJw9ZTCAspHj3F8logbPAAS3k2+g8mwguYAGtvOfFUOaM89sEROrPi
	 ZO3S5naKuTuR/1qHSau1U0jP5RMlziYDwEsMaMjAk2JcF/gPIR2TSSzGp3xcVD5wqU7yH
	 4AFVdmDs+5Akq9u6Z6/9uuV3zOo91MvtUMbL7+FcKFxUqbrvkfcvZ8E0KMMaxjN4taU9R
	 Fv1UvB1pDC4kMSpT1JKAo9F7ZAFOUSucSMsqsiP6y2M96tt4mIhAByo3BcB9jZXVJYIlm
	 u1LNLaUZrktb/5CH6ursb95Z45z84khbQDRX3ys40prJ05NILgRboAJ4dEivCXqMCmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=M1RMcdDVxTJgNAd3V4MccfdAXnKtuOYMzDItBrbNVUc=;
	b=r+xqbiDfq0SUfFem/x2Kxd6h90jCNnSbFGBwX+MaYHIxSAFZwfNKLz22oxO7o4gAiO0Z
	 xSg53NPKzMOkf6OKwMgP+h84LESTRI2k3e2ejZlugq4gcbvOAkHUKBcIULr0oQTBBdBBM
	 4lSYbp6+XgGXfeScDlpzx3+3Ng78oqj9kZQTm3FOrtxumzb8lNwkripqpSlz/KHw1wNPH
	 I0IXlP4ZBFrMPftO6QhSGV36dtkuJteM+IWpgq8dXs/8dYwI0U2bongU8uwkXzyMuGCHi
	 XKx9aTDg0TP/kzR1zdqK6PPELiRsEB2T9GGv8KsISwzbA9XMAANJFS6dUVS6L0AvcbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddk3fZD2;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DF4606A32F
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DF4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddk3fZD2
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso4486605e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383521; x=1796988321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M1RMcdDVxTJgNAd3V4MccfdAXnKtuOYMzDItBrbNVUc=;
        b=ddk3fZD2g1hUyK8ARb7V0HOlC/4lUCFaimpMS5l8FnHbwAB6MmoMoLKkUn7I5I3PCL
         0lfXbbkdf1fdKm1LTNzJ21OG/oI2R7miO1NNXspO+5DSBjM8uZIF5xhlvcWgSa1nC9dA
         CWED30KtxwTNioWhHs6Z4v1WG/zFmyDt239MknOvm/oAOpYuI7UWDlQVm+C6Q5/raaUn
         Aq7e0JP6yhfsiHiTdCzici4rtuZpVKrvgdlByZXXudB5FpNib3V3Ya3M9yPOYnexQbZ0
         Ly/iZa8re52O69B6Btsh7IIE/vhsaPXnAVzpMC74zDDY7/W0M/aHUQ6rNokkV8lNt7a8
         qmmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383521; x=1796988321;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1RMcdDVxTJgNAd3V4MccfdAXnKtuOYMzDItBrbNVUc=;
        b=qNwpYB4eSXxRHeydNabHXq1SqqZ13j8tERVl4MrKzJe+GGayymd6yeLoOK3Klntmet
         TIp3jbLgna/ykEOz4i9uHtegHYwCJIzCih6IAFC3WI7zxEIbMj1iunGsqWzEJb+uz3tA
         gwTWp+2kE2viuoV/KnLKKr24OGwk2twVe2fP/+jz74s0UuPPG/WC/+dHd2dM1KaqRgXf
         3FdkjIcSDOgaOcqyKWqJAgCzPpIECgbccQ9n5r9CLUQXkeYfBSaxK04haU53PXgGvDnT
         kp8BY+o229srWmNIFTTsSe3r/VJOxApoj2W6IUG5dUpwP89QPWBGV2YOFhSS2NshLrd/
         JcWw==
X-Forwarded-Encrypted: i=1; AL+hErFZc4ch1B+QX2J3yAUM8zIqDAOXNIxQBerQ+IW32CxTtdpqs9XG3KtjhWYhCzqlvUgYs3XwQp0nfaiLM0TN@vger.kernel.org
X-Gm-Message-State: APuU4Z+XvZZo8eNHNdGPoxOrW5trwiYsXJF7MTkSvY0yYgwJF6zi0d0t
	5+aZWVX4/P3IhQzpnobJcNFKnH7F7lXbwwEqq+kmxwj+X+N3i8mE9dVM
X-Gm-Gg: AZFdTZdL2uginz+MxR1zTZs6DRTD8gXNJ/1uQGBOuuvTmsfOHXUeJ43e7safXJRU1RS
	exM61NDjUYBZa32gvyPLklGIMJY5rIRF2LOW+Jd98Y3fnb6Z7redKOUQ2QOvNleJjx1DC2eGfTA
	ukqRJNx9DJkv1Tv1nCwbA6ox26P/ChLxGUS+B5OQWgIGrUCtjTgvVaToTeLOlnkBiE4V+UX4yPK
	WmS5EH2Sz2ubX0QZ+BQvmmDnl3o4AM5WU23gNRZfNPg0CzP6u0J20CvEQ6wqC6rSlhWCbl1FWX8
	LGzvm6lxH0wDFwViEHDtMTUzr2skOLoOhdtbsKLFReLR/y5WgXC9sVHjExfkHIHaKtV8iQfFA3A
	DsflfoUe2TPMVoKNXZtYd1t0iviKIZm8dm5Kzbp582psaoq5gGQ4zZUisqMXEQLepdpC10R5uXZ
	qN+ypmk3u5ONwDVK0jmsIcee5HkNgbL8fXXQjSOM2sEKreIKww3GO71wuRY15+uP7Qhz/6idqtz
	nC0KXclMnVHx0hjiElqHHrOQjPyuoH2xCkICNQoWt7Jwht1gwwR+CNf+pYxmVnrGPPh8FZISgkp
	Bl2BtaVm0BCMj+iQyVHjb9LKhuSs1R2H2KC6tuixoD6Qp90nGiSiov4=
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr32560875e9.27.1796383520553;
        Fri, 04 Dec 2026 03:25:20 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm4738037f8f.28.2026.12.04.03.25.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:25:20 -0800 (PST)
Message-ID: <e47a9751-8950-4c0d-9eff-6de24d1a0b1e@gmail.com>
Date: Fri, 4 Dec 2026 12:25:16 +0100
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
Subject: Re: [PATCH v2 23/35] mm/hugetlb: check EOF for UFFDIO_COPY and
 UFFDIO_POISON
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
 <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When UFFDIO_COPY places a new folio into a MAP_SHARED hugetlb mapping,
> hugetlb_mfill_atomic_pte() checks EOF under
> filemap_invalidate_lock_shared() and holds it until the folio is mapped,
> such that a concurrent truncation either unmaps the new folio, or we see
> the new i_size. For other file-backed mappings, mfill_file_over_size()
> checks EOF for all userfaultfd operations.
> 
> However, we don't check EOF for UFFDIO_COPY into MAP_PRIVATE mappings,
> where the new folio does not go into the page cache, and we don't check
> it for UFFDIO_POISON at all.
> 
> Consequently, both can install an anonymous folio or a poison marker
> beyond EOF, even without racing with truncation. Accessing that range
> then maps the stale folio or reports memory poison instead of raising
> SIGBUS, and once the file is extended again, the stale folio or poison
> marker remains instead of a fresh folio getting faulted in.
> 
> Reproduced by truncating a file and using UFFDIO_COPY in a private
> mapping or UFFDIO_POISON on the truncated range: both succeed, and after
> extending the file again, accessing the page returns the copied data or
> raises SIGBUS. Further, artificially delaying hugetlb_mfill_atomic_pte()
> before allocating the folio, while another thread truncates the file,
> leaves the page beyond EOF mapped.
> 
> Let's fix it by checking EOF under the invalidate lock for all
> UFFDIO_COPY and UFFDIO_POISON, and holding it until we installed the PTE.
> UFFDIO_CONTINUE maps an existing page cache folio under the fault
> mutex, which serializes against its removal on truncation.
> 
> This has low urgency, as it requires UFFDIO_COPY into a private mapping
> or UFFDIO_POISON beyond EOF. No need to CC stable.
> 
> Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
> Fixes: 8a13897fb0da ("mm: userfaultfd: support UFFDIO_POISON for hugetlbfs")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

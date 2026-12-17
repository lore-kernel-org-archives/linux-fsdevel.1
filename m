Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500909;
	b=M9ALOkIVjg4d+1w5MpAMqNDdL/GxLlkGE6AqF1hBHN9zHauw4WVjJwqba7qw5++CHyo1
	 4D6e6YQoww5GPl7Dq2HJ1Pf8+TemCB6Uin59AIqKwBrwFfAhqjq/mC5vRc7E2nvstibVo
	 HoFnAnp4g/v9MNc7zGnlxjsbyrmJerjKyGpT86nE5/SywbVtUOve8jpobMRjpqN1wTkJ/
	 5IY0BT78zI3kFSnY5OaYTmHqlN+I2Ab1RL8R5SwRx1OmfBb+c0h6Cw864I0K/4m7vHJ0o
	 OW+DVkhJnGGaOUcQPew4bI6abX16BBLC53+/qYrEcfdXMpIO9quSIxtgz2X8Bi9bGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
	b=tL4pRx93z+i7V94ctQ30ykVrnCSLZcvCnDIezwKNzT68W26SOJQGd2/iRh0/eWkH7wCz
	 E/xqB7uoQK+9HBscldw8YsZKoFlUigU81LbKD81Gjajx/qISUiFtyL9f1F8Yub9lw3Bo3
	 aHTj9w7O0lIk5bwYY7YwDKlvehCN6IDKj7O/Qp+kYdPzx+v1z17OnecdgIcRYiJhhhbGP
	 SgjHH0lu+ti+rLHP08d3uSnbdw3Vf0U3Nj4wr6IxZuGRCYju2F+JThCdeSviufotzs9Si
	 rVHjgAnZCYhym2xrIh2Svp6qcodsa351YwfSwd10KxUxMadtXonx3lihhvPiTgfPs5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bz3lnfTv;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8691D606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8691D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bz3lnfTv
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so3775175e9.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 01:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500907; x=1798105707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
        b=Bz3lnfTvcLXrfDZnECmRQqZOpTisqIwGmB+B0cLAL7zOkSgJoqxmas3NHtppnSMrBA
         NJH47ln+S89aFrI52Ig1+D1k9SvCZyPXmAdBifogCC2RJ+krgbZqaB16nt73aFNay1F0
         4tjGYF0mtaKTlrmhxv2vZDBXQaIYImORPGaCIke3oqUwXPMlLDeK+aFpq9tKpP5HP01Q
         gIpMGU7KZaFsViVzSQlQ4HQPPINIVP8yC3Cac3lLzIr/kLEd0Vw0RPSNmi92BJVsI4Ax
         SCerd9Ch2nz+8U9kOt/KWzx51+1tDJUamgx2gkoP91vTerdtKCs2APZF3Sj20SRg4PEF
         meYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500907; x=1798105707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
        b=SPQvizSsusJhWlQZ765DxI0aIMzJbwM3PQq2SYOurIadS9iqt5JcoH8L2E7kE6bwCY
         //Bs2CkDuMZL409D5TpiPgtNzi6XZQtWqd+TIthVISBT5fy5dqdflBvGvdKoeehVLLNh
         RBXvn43B05cGz49e96c2ZxHf4dXDRFJM11gudcn0j/wVOuYwoXJmrwnm54kdEGBj8und
         FJSvp2V2ajanis1NvTyY42bNsFT4fLNZmXAlZmBBMPEjng0qrFLFsAIiCGDjK1iDwI2r
         Vwp2CKRRSkAQQ65T6AKZZIOJ8JUuIAsOmLrMwftzCXuN569ziDZ4JYtM/v6eeF0rzqc7
         1e+g==
X-Forwarded-Encrypted: i=1; AL+hErHbikN6auEie5/O79RhCp4gCvHggJxPKoO1wSLJM7rY0C7/flWHqw6MU9taVF+NPYE+lIX5z6pddloer1WU@vger.kernel.org
X-Gm-Message-State: AB4q+uHehXRUwkv7ddW2Jx4IiUcHs+2FxEW1IYJ43wau13zEd4vMyYxj
	NY6SzS3e1lJJiAuuaarLT1oQ3GilCOlQEfzRLJvw7/u7OqXs2hb9dcKw
X-Gm-Gg: AZFdTZe/mXMQ6/AZDSJahjPFAnVYbtABXOL97ANVh7ly2nuMAEpsFziewWkPzhLLrTH
	r4QUZoOS21Y+dNMrBelNAc8WWm9cntRj71ww4XGD6zeGCSiCp7/mpH7qOc8+02z4NtgnWai+rjK
	zRSka0wJNBEeJEOl5sqgCt1ZAS/ju9+R7MW8fxPAmdKIzRqllN2iPbmfgHWwzcoqg8rMrnw9rDu
	artbIMNPGtv9WffnkdecxJj4r0tyiY/3mlOQ1ijIX6TOjglxGSQWi8nYnBbU4dQk6QWmKXOVT6H
	iOXirYTmKJduf2g9emlz8bOk81AUBbjs+leB7bzMNBfPcsjs7BXtk9dB95LfX/OtqjXZ/HXHhTH
	bPit72Qwz4ObSZQf8dyuUbxSnfUAZgy7WLAdU1/PArl/qSXDQMAqjVZn+pVmd12dR1Ff0v4BNtu
	O22v8quo2vXlxjCLThkZ0FavolBw9Ci/2W2d0IyDE74vfa+VBp4wC43opjgNQCm3EDsMOzBvdlZ
	k6Y0SGMby6Q2Osg3aKK+NJknb6PiR/H9nmpZSDpQJK2rVxKfzRPIclBrSksVBNYOmd943j3bqJX
	GAgOwuek4rJ8TSWtz0S1DLm18hnTz+Q//8W+19TMVrEtcT07QkHzDMYmJs/WVDxzSpBOEpRO8is
	CHg==
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr23836645e9.26.1797500906729;
        Thu, 17 Dec 2026 01:48:26 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm201507605e9.13.2026.12.17.01.48.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:26 -0800 (PST)
Message-ID: <4464e3dd-d204-4e68-82d6-7c0840dfdd75@gmail.com>
Date: Thu, 17 Dec 2026 10:48:21 +0100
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
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
> 
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.
> 
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
> 
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

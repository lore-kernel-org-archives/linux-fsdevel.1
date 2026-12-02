Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233927;
	b=zMuS3Xqp9Gde72oyGvISYk+W+v1OF+w5UxROEwe6Z4gMbb3CtfFYA72+zfymtrirmR5R
	 pext6JaGY7s2PN4onN6G8gj9trbDUEA7CHuqKJg4yZeFxFKoOsnbQk0iowzmV1tCu+Qpm
	 CJCEYeSzxS+Kk5wBG1/HBqMiKn3j7eZgD0IEzAbtUHMLB+gqedEEeIQsZvq8hiiyPP32a
	 pdMyAa71ci8kfL4eeAdYPKwtnFniPUsLIpWvZfH7uMQRCdYEM2z1hGUtM5arbeyFqOHLv
	 /fFoAat43saL7yaUuBDV1w1bwnPHwB2oxc2HYmkcDEEVULmT5ZDcgDeoPeq9sV153wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233927;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Td7bp/YVShqkDlCksouMUVs3CumNTW4gDbLByLqCgu0=;
	b=r4Ebxb9d0/rUF931xOpz+fMFIhdp8RJsxHBjuog9M/BYa9edg6yxTymO3LDczPpKq0lE
	 mFMjv0kCATLDpYG2DiP82ksD3/CZIVgAK0IJZZbTdXdJqGSvtvRaF/U5lQj2jh8dGxqCU
	 lgU27Fz2pF4pL+Kj4fGR+LgfWwi2fEBjPsunT/hbyro6W67RdEMjoWe0bs9RDj7EVImge
	 LOg8wbuKQ9PeOF8NvLocZO+fMnqZst7Lvw2Kqhe4jZm35eblW4no1fGNvqZztfyITsFQ2
	 /fb/STzLuEt7YJ7T7JWAOS7Gk2vuHxVewPRlNYtF5Mv9qnET5jKII9B1NwY4B11n3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tskh39Gn;
	arc=none smtp.remote-ip=91.218.175.185
Received: from mta0.migadu.com (out-185.mta0.migadu.com [91.218.175.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3659D606A322
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 17:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3659D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tskh39Gn
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9bR774K3TuSmtwEatgh6VG0xKSQEuu7JIU2gj+8Z/zI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796233925; v=1; x=1796838725;
 b=Tskh39Gnjw5i6Q/TnMBTusSKMMeF6vFTsiGIyQU+MuP60lFZjkb8iJr8JgR0lqIyputDpI2v
 bdbvperu0Sxr9AZI23f/cVW528BwnFjpUUkoJIz7XQ6UWCkkxVJjNNQAP28kMyWUQw+We51ZFid
 B+NkWU6oBnfJzn4K9Rr7zl1I=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 136306b4099eff60;
	Wed, 02 Dec 2026 17:52:04 +0000
X-Mizu-Trace-ID: 136306b4099eff60
X-Migadu-Flow: FLOW_OUT
Message-ID: <97c770b3-877f-47e5-b094-451d10a3c718@linux.dev>
Date: Wed, 2 Dec 2026 17:52:04 +0000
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
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
To: Christoph Hellwig <hch@lst.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk, hannes@cmpxchg.org,
 jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu,
 ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com,
 bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-5-usama.arif@linux.dev>
 <20261202162609.GC4653@lst.de>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261202162609.GC4653@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 02/12/2026 08:26, Christoph Hellwig wrote:
> On Wed, Dec 02, 2026 at 06:24:39AM -0800, Usama Arif wrote:
>> POSIX_FADV_DONTNEED starts writeback on dirty folios but skips folios
>> under writeback when invalidating. With large folios one writeback bio
>> can hold hundreds of megabytes, none of which leaves writeback until all
>> of it completes, so on XFS DONTNEED right after writing a new 256 MiB
> 
> s/XFS/fadvise/ ?

XFS is the filesystem where we see this. "on XFS DONTNEED" reads
badly. I've changed it to "DONTNEED right after writing a new 256 MiB
file on XFS left all of it cached" if there is a v2.

Thanks for the review!

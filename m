Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874555;
	b=5QOHjmiSiEcq2oeC/A+DaYuVzn/6cGMGH7aG7U5bxZvDJq1DFnViEHxOqTuTfB8mRIiE
	 R+pXJ3uQrsujb/I2k5E8sgDnJMdDkaqbD2TMuncdhM7tg6nmqCZqh4W3vhNBbWMnjA6Mw
	 I+Bng/SAf7Woc8/fZ23T9YUBYuCgPx8K4avjeLPw3eofsQHhQda4rN7fG904erfNY2aHU
	 68SglsBbvEJWTIupr8V0+gbw35WarKFK3TZ+o5P8Zgo4rCjPC+E8BbG6oGORO7qQ59QXg
	 C9y/qpepkO/AyKFFrnKFrh9xsYG+cdw9VsblSrXXZfw4Apg2WYfm1ynY+FKpEBRLuxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
	b=EIFXlCVd02iTHawhIab+gUAxW2cbu4iLod3Mww9Jz6skjxJaOPbGPON6iUq9BnABTMsn
	 ohzNqGzc8jXC1jSqYI1Qkc6IgQnlVsadgSYS9QmZN11PXpQVVpP8wzvjRo3CLdt7eQFrX
	 rWlq7bRirQB9yjuYOEpe5Up+mFT2lVdkbvrgZ0oiV8yFqSIWAonM//c0MI0jUQHdPEQSs
	 U4GMtI8uWG2shu7tL7DY4+rmqe0Cofl7dVv4H4M2BKnValhjnpkhWLiZMlv0ujgrgYAWE
	 c0TVo99hXtFsbZVYaqPs/MgI703BaiuoayFn8E6eLtL/IZ/GrbPqzaH9YWJwuvNEnWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hyK2RioN;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25112606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 03:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25112606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hyK2RioN
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-677bc4704cbso1648896d50.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 19:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874554; x=1797479354; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
        b=hyK2RioN1Hy2LPnsOLX5vtMdN01R8pU+4q9RQeXTsP6lkI5kNiwSjOG9bjlecMdYwH
         /9MPE5GVta7efgUhX3pIep3EMNOjMNe68/R5umJG/z583D0Jq1Gs/+d8hRbTc+wAzV0w
         0iFh5RPMQ+4vEl7MIuYYXKp5rBhcKK8IoWKZA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874554; x=1797479354;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
        b=ihFfWy445aWDgsK/mxhkpy/uM1aJm3qgWrakfcQVaoq1GZv+3URogutvmLFXiNR1+5
         fOIxve6Y+zGjbrGxLA7FC4GJ+9K+dS6i0JcjvARWrZx61/akxBc5eZ5MRdeb5psdOpmd
         b3C9gAqUpzPtUp9JeOxl3e7bUwdTnigqozVgw/sFMNcJPS2cLGYFpY2qkXN2d+P2OY6Y
         kdtuYfJdzGiAtR1iMAxeRkCCiP95j+g7WU4TFNpdPnwkHSIpuSUPUPqk+vf+L+jMhNYT
         RIHTln7oZoUItS2wLHQRvnoAjfei8vs8U/sPZsOUtAPuOZiqXIVVVfL7aHvAVZq8J1Jc
         zd0g==
X-Forwarded-Encrypted: i=1; AL+hErHrgxABKgRRxR1Q79zNUDqtTdg1rH3mLp4upZM2BfPzKfh2ISI6xhK66MmaUVAfhp90bJuu5Q8mXj2toBqe@vger.kernel.org
X-Gm-Message-State: APuU4Z/Pb3qdCMU25PtD1fVyzlFljK9QErFL92gXBNwmgHH0iGfkriaT
	6S86zs4AO9xYPWk+I7Ccl8ueZ+E5IatpW8yHDrwBwrCu9a2hJD7UM1zmLoJbtuIc5QQ=
X-Gm-Gg: AZFdTZfnt8A7VkdGX8DpsiFEzwa0yNP8GnY7lfMFVtmkb6zZ9olyTKGek4J/cyq0+RW
	JOLkuvS41r9Z2KtE+8WFzybGEH8ODWNoA36WnuFyfDgT5p0/JQ77uW8vNtUx1GI4jWO6FDKIP6j
	gUizZNpGbVj79nn7PdwRTNkUam3fGpZM77ZixJb1gI2wdxEf9sRN3lk6l76E1RugFrb1m1ASZ82
	qHANDzaV6KQAgCaB+1gKR0NaeGEZtzNeqPuCxc5gOIoPjjuY4bzjTUnYxO88sRL+qEX49H2frDQ
	Ik1NUy9cBCuZJ9dYHVdJoLRr28K/WWXP5ZkRVFjFc2FmUg9cDp3th8Cik9Sy583D8eYLKPPgUrw
	+CIx7CWSX5H5y5AwprUK1ZaaXNRQ/O0DBi3vESy9EJhW/iJxNHP39IB2QMgKFqvuWjuR5mAmcyv
	B17q+yApvM1tjjaMgkhvUp42m56po6PCowxoeygxA+FSaZTA8Wp/2P9FtR6Dq/HWb8j3JdEWy8f
	tmWO2KA1jLDqV1VCDgSWybOYpM01RLW8KIBP546yKyw/9LP/xJGfw7ttxPegEs0jfZ5Tt6oLfQt
	LZAP08nfUVK17EbE7v9He22RsuNkArpQK9E8LN8Xn52NrURDu9+oNZh2oyCqqiYX/DeNglynSnj
	1mf62d7pe/lXz3zmRKWHasX1VVzB7+f9l+DnjAJEIJM7Qdd0yz9greOwMdlQ7/Pn25Gm0Uq88BF
	baJg2JxxVGDQktEkhKx5Vk54wHEutKZ6hbCe4K3hEzdU2XnrSeRPVOg7PMhylurp22xgFFLLUwm
	xFRdugMU0a6N/+4qcY=
X-Received: by 2002:a05:690e:4002:b0:67d:b6db:e65e with SMTP id 956f58d0204a3-6802db0e517mr1842367d50.44.1796874554176;
        Wed, 09 Dec 2026 19:49:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364eb5fbsm19260037b3.6.2026.12.09.19.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:13 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Jan Kara <jack@suse.cz>
Cc: Usama Arif <usama.arif@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
 hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org,
 tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com,
 ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under the
 folio lock
In-Reply-To: <wv4ov6hkk2kqb6ebn44dqnocy4bil2rkcz44xd6k2saoxxogxc@ygzb4qhokjf4>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-3-usama.arif@linux.dev>
 <wv4ov6hkk2kqb6ebn44dqnocy4bil2rkcz44xd6k2saoxxogxc@ygzb4qhokjf4>
Message-ID: <axohNmbP1Q7wu6CL@chrisdown.name>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Jan Kara writes:
>Although I have a nagging feeling I've seen a fix for this somewhere
>already.

I suspect it's probably this one [0], which does something similar.

Chris

[0]: https://lore.kernel.org/all/20261112190911.84702-3-snitzer@kernel.org/

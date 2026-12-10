Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874553;
	b=V5DZvYTVZjWWo2P7hvzaiybHOHqPN7ZSDkEzb/DFhLN8rRIG6xnKSCRLaQdENNK043Rf
	 sRq8o+s67FpzkbKwPM9+dZUNUDBNOgnV08TDwuMIuFupe+EwhkxZch8OmTOn7FiUSswo3
	 KrdBXvAVy5qNHu+p6xQinHdUMEVvmGp/hvFzV7HDeFjcR0kYl+HAZGk+MZgZByuA529pd
	 gX6NUFRGKhBQOB6a3bg8007QK9x3883COFUfQfUefjA8smWJ4Q8hQ0Uua4DNhUgdB9HC+
	 BPlUd4+L0l7dn6v2IK9F+u8YOaw6FxYsg0T9mqOS7MTcOpIPk8TQ1kjUUBs7cYxJe9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
	b=NHaxZjsPLS1aTgQpxSakKmbw/7K+IlHHM38qJzL59H7MBsi6e1KNhR+jX6uCqsnHGnvK
	 Clb5BJHggOtJfMDXrRQdgEch1WSb3yzUTr6Bv7qJ+2MGx9lUg0VBbvoLi0k7Q7/tQ35DB
	 xEfSwmnzurx+a9y+NZs5fXH45oP60h5tBjuoZwuk4tO0l9M1nYcuSV7/2EqPG4/FEdluO
	 WGUxy3pUWaM9m48jj7P8nz7u3yHQwA5Iabw23H7v5pjE25uDTPOp0SwvXEDEE7XT22d0D
	 3fPnl5Be9lFntfzToT7X0fPiYw9yFXPBCOaoSlN07CmdY2M58SaezAL0W3eTbhx3ISg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=auyqDitS;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDDC606A327
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 03:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDDC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=auyqDitS
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be1e468a8so1248354d50.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 19:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874552; x=1797479352; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
        b=auyqDitSt0VDEhOpwkq3K/ZrTJ/SVyyFEQI7INSmasyfa+WZNHifk4k5gWLzGCzGM/
         hPYJFHR5CwGCVb6l6Xtqs2w39bMk3r198x8wXbQMeq+8BYBjeIV2RKbIvhI28nYJ/SoT
         W4TM2iRiArCFYxjA8kAIqh7iCjBJTCpZy4t9M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874552; x=1797479352;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XRgpeJg4wpelRN7QsiwGuAbPtmziZziSOc5O4i7TR4=;
        b=R5qk3WJ+Iq+uu26yRHlTItXkL3c5vDBXorIa7EdAI0pEq7dlKqEW2lKr3RPfBYPfB2
         QMm3IIBBdv9vho2VcV3US+p8n/OrypjkWlDB55FIpsXAoV1v1j+AxplT7cJa74r5P/FB
         pDEITil73alx5BvqWMLXULqDeKE3GaEG+vIu/N780sGUgUGgin/bb3GO7sbM+FOcAATT
         FJrXnkSYwRmLHXEOt076pjg5PocOuG8klKTUA1Ly+4bx8n1jVepT+URH1G7EpoSljVho
         Yed00yEXghAzpVszqUowJyyvLjVpU9hWrRIyjKPlnM56byoUgTADILL08IRn22LI30wW
         OFgg==
X-Forwarded-Encrypted: i=1; AL+hErH7FnrUbHIwOQqKma3xEIptlSKqujtqoyr3Pw0HRo44VExtgLosvokory1fPoi9oHgIeTs7kBaUYJvwnK2s@vger.kernel.org
X-Gm-Message-State: APuU4Z9D5SQaaQRZl4qrZ3dunfm4T/zRClQ05Aqo4Axefpuv3fsqDTk5
	EXwH0Z9UfDOhrsMGEKO3XSuEgzpRPeNm6ZfK5Vy9bjziyK0Z83Z7zkcX445nMPAcBdo=
X-Gm-Gg: AZFdTZcn2KA82F+0l3epT9K60ZQTzoexJmaOEOQQdOlI37Jto2kl+StJ27PUxqiviu5
	Zn4JWPs3sSpRwvwMLyEmLixD0I8L0jf7pqNejhTKxtQZPp187Y/HDmfwX0XU2dnoW83XtInlz2S
	SsOiGxrgUOTUJi1LGy5mFO0syk5HS614tdfaQhzbX1SNn9hEnL4M+HEkBrmc+R4IHQ9SrKNcyV8
	WcPqiDuUTaxXI93s64jsY0otzsv9FQoVAR1jB66sLehJhI2zKkcFJQgH5iP2o0EVVI5k9ImukYp
	+0Xb5bPp/IFq0D4RacZ47paSw0GaphQ4j44/w9V8Rko7iYn6E+Bxn6DY5nk4qLwe9F7Ipl2QVWj
	OeUtyyjjVNXG/CDDGxEVWzr5WqSnUngRJF5qDKRGdVWjdgx6Zudp/NV5d1B/u0vyKtfvdd3AFNp
	N0D7th65hg0DogusT7EyVID2T8yekfcDYxCSwUP+LpvS7fmH0fL5I/M0HdETeMiLBExB76ouFrD
	PK1HHGm7ipLkTY1dxDHwiu8eSbX+mSuBAC+2loUhMDSimdDtqcmN+AH+Wh7Q0lNH6cJKJkzrxcq
	SuEJlJJ0ojS6xuqW1BL4TP0e3nrC1zC4BBeNy9IKCX/tThfXx7I0RdCxi33QuIknbIjD8fcs9HX
	XkRyByu0bnRaHV4rC2u//uB1JXjwGm1FAlaIPvbLZ1UdWJdAoDtoJ2xbTt1VJEkrbGco72qWXVN
	dr+y1eQI7EcbHwBPAS57Cs65d7EbpS4SVzfPpTo2yEGctq5QPycNuuGKEZjtiGv6FYohVyJFuQ3
	jjMjFNkpVXN0kNg4nU=
X-Received: by 2002:a05:690e:4006:b0:679:941a:5b74 with SMTP id 956f58d0204a3-6802d9272e9mr2501265d50.9.1796874551778;
        Wed, 09 Dec 2026 19:49:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb13cb2sm2372721d50.21.2026.12.09.19.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:11 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:08 -0500
From: Chris Down <chris@chrisdown.name>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk,
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org,
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com,
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net,
 joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio
 migration
In-Reply-To: <20261202142513.2951661-2-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-2-usama.arif@linux.dev>
Message-ID: <axohNN1Q9qF-xuAy@chrisdown.name>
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

Thanks, I've reproduced the WB_DONTCACHE_DIRTY leak with RWF_DONTCACHE
writes on XFS while compaction was running, and have verified that this
patch fixes it.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

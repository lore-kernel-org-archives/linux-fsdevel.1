Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874558;
	b=ojwpRoFBn9CAmxT8dggaDcgq7L/F8EYAoYIsmmba2DBgst1rkKTkN0x0HVc04szm0jgT
	 +L+hc2xTMg88eH6VrAy1HyH65jNUWRVkUUkDJilPGm/Re5swdOA8Q8rWBlMFEv60uEEvc
	 WGvOdLx0puDW9w72RtTfSA2xKkJFRIgNlUSmpZpRJCCKDbbOgcuxBZ4a6FY/Gsz2CswXT
	 LB6Gp73in8a4Q3Z0dbc70cg6Wv4Y4kPpr0LTYFClV0mG9EoV2sgrV7sDJiWMPwkxYTPzd
	 jkwYG8nP8vWFMDPSEb+B6ijOArKT/9+yxwxemZ6dLjYYfuihSRMUCLkh0CZ5EChgUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=Ew0wMDCmVxkRykCWlHjO2LInFWc0o3adrAFFOuS1yBTi1I+onm6WxrZEgvzWYpOMyjD1
	 m1AoOzxqVrtxX8HDovR+S73c73zvrWljWY5nrdqNrUUmLevQslrhP6Gqh1lhK+rE3yVgh
	 PbI6hjfAg3F2Bw8mAznttYVEu3Y8QdTJpMqLWw+7szj2AflcnD93uikaR7TpgiXHy9B6c
	 bZVUjX0JdNZkWEweI4y/f57wf1NsFFOkNgd/EhiCrI0KAvuxAZYP4ecUs9dQbyfMFaTZD
	 orgUJoSHMC3iZimbkznD3qJbFO6WeRLZct1ezjXPpSAM1Aq6n8DSzaziotWU8Mp2QSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UngIOApT;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96618606A325
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 03:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96618606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UngIOApT
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b5e346b658so18505367b3.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 19:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874557; x=1797479357; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=UngIOApT3Xsgj7mUV0/dt/6aI1NDHelHk5UT7emdORmv4HBccmJggDSF9vm6oeUf5+
         cbCMkT/lUQHdBWe3K/zjImpg8uKHVDJVBSu0irKLPvLbP3TwV4NESS6bMSdB77Q6UQi7
         ZoirozJ2zK+vaFOuR0nbEXRN29MQ9JvtZhmbA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874557; x=1797479357;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=Xck32vmJY5ot4+1O+Bc/ST/BQzusvi7tCbU4hoamyLp+6P+K/btfk+YOwaYik1VlLg
         x7Lj41G/B16smeOCQpeJU9uzc4I0gWR0TCdwNEoyhkjroh69hSv7sXX52jodcD7B+Fc/
         9p1dv+8AsK+0hmVtc1UDb0/94YwXvIylK7pTIrsZjN6K0MYFA/xkzldZthGfO96QmzWw
         mlhdyogUuHa/RmGN2IEcHlOpICLi+61E74qbQgzh45YIR6PvrHniu/YbtyUE6TNoGOqi
         AZQoxM4W4IFs0k6p+PehduU/8Boabe1Qt9mZPxf1H4eMGU/8WSCC/0Bh7CrZbkCGQsBF
         CVKw==
X-Forwarded-Encrypted: i=1; AL+hErGXneOlhvFK3Goi/Qujfbt03zeILdGsn3tPqTdw/s6uXJmFhoR3Sgsn4UQZVts2a9ahWZFpbsL7txBOynBt@vger.kernel.org
X-Gm-Message-State: APuU4Z+JkxGJCVS/sFYFn/mKcvzlLrCs+lDfWStuyWlFhRM1z5F4spBx
	1e6cbvGGzAWZ6r+UJ8sYWKvTUk5iJ7aQzSiWCZ8kmLitSB95QyFuDt2RwD6UAO8veDc=
X-Gm-Gg: AZFdTZdLsLOoWIMz7xrlMae7nn1opu+eg7NL6l7gxzuVewTiubFr8/G3OXDbRec0y+T
	YgJfSKGlVks51gpLvDSvpyeSpxxaR2Ra0Hjg0pLbgMKOTk75TUTRFpkx8WjWIitg9+IyeXncWOs
	k5FKe15ASs0j9esUSR5oBwLgMn0nFPTJjlscsQC9WbEbDFSWSvCVzLiyuCVVHRBMCxmjW+DA+47
	mY1w+d51i2AAKAe1RYAeRct0PSvN+w5q0fftrzaTGJl3hpFx97BxfYpzwzTcubp9/kMKW+YC7kG
	uxVEFPAqrRfiIuxCeKki/TQwTh6jsR4HOJl4dt2CxLaFJbTaehhbVPn4JXJbJDfG+hbch7k1ykV
	Wm0oDhj+ktqSYrVk+uTXOXrCePNqUCMxUF0inLxU32Q5TY7Ow5N1erCde63p9ZHdHXqDCb0r8DI
	GrlooWlcCKuBC9Jb5uad/wUv6DpvaGyXLL/PgqJTnfyx3PzvA2GU7YQJ2jfgPHl1LqqD0KaO238
	MJdte1CWfeFqNg2SV6uwiPQaCz9+GYRlbFp3XPggbm1HNX+9yi3EfrSubvDk1PwdjvWedmlzhSa
	2QY2Ltu0s6Rqo2a0JPp5owlx5c2VP0vJ839RM/CrsjPjM3LZyry6rtPV9xueJ8bXCpLkOGiMGEG
	ncdo8ga+jI6OSsd8jpqVwMF0CFxnbA3Lq4tfJH+eWx+maeAgxfZUm7I4NrsIfCcE2rYMLiC6mFq
	5r8CNRKrg5+KOcFAqaCTRL4lrlQ8SlXoKwdS35KxjVjhuMzKrgigwGGfvC0DVW9x1nUlE3ko4pv
	IdrNkSeS2uNjpUZCL4=
X-Received: by 2002:a05:690e:168d:b0:67d:a7cb:7a1d with SMTP id 956f58d0204a3-6802db43afcmr2717183d50.64.1796874556565;
        Wed, 09 Dec 2026 19:49:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6b3asm2366840d50.8.2026.12.09.19.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:15 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:13 -0500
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
Subject: Re: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with
 interrupts disabled
In-Reply-To: <20261202142513.2951661-4-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-4-usama.arif@linux.dev>
Message-ID: <axohOZZzSwegDjmb@chrisdown.name>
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

Reviewed-by: Chris Down <chris@chrisdown.name>

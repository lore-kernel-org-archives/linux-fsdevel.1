Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745335;
	b=K96H6lXNCw/CeOn9Ih3Yd3r0sTdz7lS5bvNkawVbYy38VnKjI9YrBcFNNzFoLYoXxT8g
	 K3QRUeykE4kBjuERMGmwzgP0voM9CbLA0h0nxYNu8NS/gAymZYUp8SafgdZTrrsYlxDZk
	 V91hnV4yHSp9pWZ03DCchbYfi67mnaMRn4O5yG7UkYd/g1DbQbkEPABagWRVCZCrzCqs5
	 bDiGCRXeq/QO9zugCER9395D8wsuqBSs22Y6Nd8Nwf/XjM49RUpcR6Tzk6pTuvq0nyg/f
	 MXwMe+cFqLIYQn8j4U/HjY+C+7hfypctUT4l4vou2uzc4+rVKxGoSHPCKILD2IAuEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=CSV+xKz+QHs4RWd7FDdrFUxSo0Vd86amxjI+7yLr9vc=;
	b=yVWv7/5LzlaXdx7PG3dOTUrnVLfUNryMsMYF3q7Q/eQmNzFlwOZsN024FkDf4IxAD/PQ
	 xcLJWXIUw0z6QUnDpzYfNNUVBFwgyNFH5tj8Sf3ZDZXndgCY43lvNNI0rrG3Bh7wjLmKd
	 e1RLdtg0BfdYgM/x9bVjCKZKxFRhGttKpPead49LbAl9Uucwlm6PMVGtzT4dtiJQNTltm
	 TITqqn6sE0qNWZ5f0V9nOIYDqiFtF/zD9vWwc1Gl7w0lYYS4q3qNAxJrZeaMSr16aWw9b
	 xhGSsGCvWfdf09ykTKJk5TQQ1Awb5bVPDse/aTFB7ADabQbiy21p0qoPS+0yZ6yfdoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j+4kYVPE;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64502606A6B2
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 15:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64502606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j+4kYVPE
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4fb5d96b3so14804207b3.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 07:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796745334; x=1797350134; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSV+xKz+QHs4RWd7FDdrFUxSo0Vd86amxjI+7yLr9vc=;
        b=j+4kYVPEwGwl4VNnYRyInD5XVmyHymmoxZNyNFCJsGNrTk71rSlaexnnXTlOJKyZ50
         PPwi77ZmWmS3DqWIW/+wwHhAcIxV3qrZOF5CTydiMbo4TiRl+IHIJZ4LyvaeqNyeDmh1
         evxN4DIdMfuHUEjWuO9PmKker2Qje5uKlh4JE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745334; x=1797350134;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSV+xKz+QHs4RWd7FDdrFUxSo0Vd86amxjI+7yLr9vc=;
        b=qTR8TojUns6FFWlUGmyNw+kzLQwaN8OTIiup+15sN6htlA6setrTDmN1O2XpUkPc02
         d/FSiKpLe0alidDqQdP17UE2dxvEJxjGoA89FEYZBeqp5fq0IHyAFyyZsdJR4VUWsW3/
         OwUMOIE+XQNWYIXnEI1+jPFS/fz8CkfqPVE7i6JhMZ/8ZsmWf7wFZ8HWEy4A9+uFbANz
         pAxwoiU1AXcmzq8t1Aendvq820p6KGARdjzb2YWPA0H/oa63PQ50mrBF0puvF5N1R+RL
         ZqxZF1mslcZ1JR2V0xCx3UbpE/T/DvhhPsJ9+bf7fkLXvPnQ3FIfqGMjhSpna6JnRHZD
         2E+A==
X-Forwarded-Encrypted: i=1; AL+hErH2Y6bilzXb1X0zpYt9bkaaKq3uXSpbhee8FyEIG8iTIX2RKSy95tljg7Shx5Svv/Jb5Mnqs27HxKO9GCFU@vger.kernel.org
X-Gm-Message-State: AB4q+uHFtoiVTjNjQf7hzMuYUtZGiwNAqXZN+2RA/PPQ8EuqxjfuvYPf
	dqviYHZHKMrYAz4r2HAe8G+GNIQGncU84NTaiffx5fhL5txlbMGORIOS0QQJK6VltWM=
X-Gm-Gg: AZFdTZdEV2TbHOzfC70MNnGhSTmpoyy72MUPlR1zWkToFM9It8ROrhdi/p2pxJTIsgW
	NW/IZoCRVw/TRN4jRPo0uno3Ss5Ostx8XaJT3rw7r8SSrfuZOHgdCGQkHoMBtZX+FTUv0AhVqtt
	vUByKPkOdIeacOb+az0oB8RqvfiG+xg0mhLqSB9BOYg+5izxsIVa66wIxuee55y9w3Y7CBnqAUb
	1bMLcWNPYtuWmFgN1rmOhXN0cDhQYKOWZxKvRM4jv1G+RJlsw2NohSage6Rv0gRnE/N74RVD/G4
	UWhsGlj0LxiFuvPRNMeF8uSEZ2ifX9lXiUapxayP01zdfhmb4jd/Rs2RyoikrKeZBIREytCr7hq
	FCSP4In2hU5Nt/7J+1NSTL/mpAQbRTAUujb90Z2JoCGFs1EEnZz5kRjy+uRDAVu78k073BrVZRW
	Hwl8EfppSb1Tvo7tWxN3sGb5PuRYDALvB5g4ugpScReh8hbrFWvreAmiW/Dh0ZuyeBB7sp1x8HO
	BjL0fzL6jVXZ7Q60m1rRz+mJAK4UhekairzEoFJKewvVyj6ix/IYAUNhYvj/S8R/ON+y7809pcZ
	Wp5Ekr+gi5BrgP4F9mJRnM+8GIpf0fTxknzeapwuYKmpXOQg4Yg9mKS7g16cUrnClP3R54zLQLj
	WkWWHbf5+SsP0LF/G6H6byxUseRxtL05UbF/BUg2ug67SUGrGO48FV54NB54mTpKjMNaCnbUQMI
	rwXSzABhXHHDHH8dB0CzZ/pbE18nKHXowTZq3bxb0PFSl+yePF99S6AHaYYV5kJGiQKNs/v3mf3
	Qfa1SgWdmW7LoYxCjE=
X-Received: by 2002:a05:690c:9d:b0:8b0:e13c:2852 with SMTP id 00721157ae682-8b724d8af55mr14513817b3.7.1796745334301;
        Tue, 08 Dec 2026 07:55:34 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm61079057b3.1.2026.12.08.07.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:55:33 -0800 (PST)
Date: Tue, 08 Dec 2026 10:55:32 -0500
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
 senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: consoles: Stop repeating the last console when the
 list changes between reads
In-Reply-To: <axe8fqVW2WhYbG2V@ashevche-desk.local>
References: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
 <axe8fqVW2WhYbG2V@ashevche-desk.local>
Message-ID: <axgodAGroPsmHVpK@chrisdown.name>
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

Hi Andy,

Andy Shevchenko writes:
>This might be problematic when the list goes over 1 page. In such a case show
>simply may not give all the data. Also, if there are sleeping functions the
>output can take ages and produce stalls. I believe you need synchronisation
>of seq ops with other netconsole and/or console code.

I think that might be a bit outdated, perhaps? seq_read_iter() takes care
of that.

I also manually tested with 152 consoles which gives 5328 bytes, and
reading one byte at a time still gaves the right results.

But let me know if I missed something.

Thanks!

Chris

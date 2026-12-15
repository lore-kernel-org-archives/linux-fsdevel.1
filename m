Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342710;
	b=2t08TPUzBbqFYWeeT+B6PFTED9GSpWBB1P8gT+kMe7GgsL0m+hxVPzYT7Y1GgE4ExZST
	 OxEKJ2ZGgW+NugJD2IclfB2edoY6KC2NYtOYxftt6oZpweVWLbZh1Nzllh2ZZQMHzPCdF
	 OIcmJgrChaMRbMR9fi0b70iVTtD0J9WoRNFnwPIF9rsUiAr+vT1rJfm+x3AXRaliwXwkd
	 1uOC+Uigp3KwfFOzzVKPau8v23nP0IoPXlMjPdD7vsXW3gA8hAvqDi3yn5zHaUrtvOHrC
	 7sCmpaVTSXkeiWHqZEwEZk/AEXbHpVIjKlm0R8WWPUgsFjbyHf1uGMJO1AKeo8zWq1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342710;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
	b=4jyU0B6hur4EALY0LZ5cjC6RMhiCkt4eMYuIywgLZZ2/46CexztVZBbfwyLjluf+YL12
	 DUEZpy8MnhIs6gvpFYbk0ArEcbMjpZRVD0M6cxQmtuWi8VrBRCeh2lxKXgiPDHckrUymy
	 Hl+6OutbBO4PtNstWaUKTKi8jA/fOxepX8VrzE+OHt9JgnJAMGbiFigGtuxdN9Eb1uPNh
	 +5kLPlmD8x9nSL2oxNctza613/AyLkGb0ZFAtG0oFby2MxZAxM1ZnrZjfXmc4pmJOuouE
	 8R/ufNUXdA8d0KlGanR3g57miMLwrATWVzOtCdAgeV7p3XGO70enlI76f3fzqPoW1LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dVBl2OLp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="e/cYeCHo";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DA6606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 13:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dVBl2OLp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e/cYeCHo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342709;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
	b=dVBl2OLp6cLLCl0LTKc2hNWaDQqe8AM6aropPNV+3GhLNhEWCmSJakFPFJfBMwc5MkdA7C
	kMM41e9dYyuGPSefh/STI31ZD6WPmu8xGlfoSWlWgUWDVWnF6Rnq4U9ChNTxkxWNnI205z
	e2DOz8GuJR0CkwpaFYvwIhCRGKa9uV8=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-606-3vTZATTBM3eAdPevjzSC_w-1; Tue, 15 Dec 2026 13:51:47 +0000
X-MC-Unique: 3vTZATTBM3eAdPevjzSC_w-1
X-Mimecast-MFC-AGG-ID: 3vTZATTBM3eAdPevjzSC_w_1797342706
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c55ca99608aso63342466b.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 05:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797342706; x=1797947506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
        b=e/cYeCHoblJ6QwEcoBUYKc0gClJUDaU3kTQpX3ZrOc93xxt6QuvfRCo9lMCNQlbcK7
         hDSz8zuZcnxHkIrGbW8BoNxZKjcS20xI4RRyR2wueU793zlqadXLyPMXlJjeU0BbmsEf
         YVc35msmbHCsr3nxkAZIcQMvVKvHFkzeZtz8tITw9VNVbpEaU/TWuENPHqR3Cqbq/Lpn
         GKu1ttXXX1JaFKeXPFWaploMODFi+IOsHHuW8gBw2MQOV7PrbIbDux8RLo848Il7L1tY
         ATlfDsvbvBFbYQHsD9jq9s9Xd76Hg6txLv3SFrqRbyVB2Mh/615hKYhZdfb1Uqr18Zeu
         pHOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342706; x=1797947506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
        b=oLRnLBNX2TYFWlWq0B95+oma1NqOOFuvYQqbH2P4HcVuJ1gqzI5TjRdKlojrYgl1Uu
         g0G/qZvKP4ySPuVeLn7u5JJJYs9N1TyMHy2PzbF7sA1ND84OkvzU27/je2QkHVByv5wi
         dp3NxDYJ+/8iVV5NuG3ziDMxJWdYZ3yhkf1eaewBTEyd4Yrnaq7VuB6UjYfGrIHZlYCg
         w5J03rDdkWakm4ohULwPKTSpQkCD0c2joBzjAoWRzwnVbyvdgMqiEOSFp9S6WglwN8IC
         vT1ICi986gRx1KcSp/KvA4rJ8Oj025KxF759RfTvVYyZIpePWBAXEO/TE4exr2gy6MlB
         7cig==
X-Forwarded-Encrypted: i=1; AL+hErHO8dTbSkj2/Q3a0Dmh4+CrKkTSDt10kwBU2X8QlKGQHfR3Qu4hf6LMaF/3Krt8Mq+iLj0QyEMrrNiXqv84@vger.kernel.org
X-Gm-Message-State: APuU4Z80lueZslw1Wb5/X2iMlJOHVfV2HY5eQKB+dKvNLPfwkwluZepP
	BSZOZZz6jqT1sL4khk4Zi6ddYtMuEMq1pHFV3bc4XA7FLi3VghJfCw5RWqtgDAMkfEbbYDYLkS7
	2iT/RzFCGT2a8qrj+Hev2MH1eiVY023o7x/TgLgkGC6kEdiVLE0jpsPJXauHiiHGmv1s=
X-Gm-Gg: AZFdTZc/OrevdOr31xK/3e2ihrrPDceSkO9cUgFP2JwkVbEF62g4jIITui6CzfoK+WN
	S8S6RogZCaVRUm+NEKA0YHAqTDRyB98Zsl0sCK/+mfm9BmPY+xuuBUwOxKVbbB/meKyxCQxu6Uy
	nWFNWfc5X3J+If0k/GuhYHjCx4O3cjGpT53jGsqInEvlDzAZ67bLMnuddhC9MJa0Wa15ywqdFBf
	7gH0bc1BoWR0JfMo8lXnt/7n7PqDHUbr+1c/3SfaGOHe2JUsK8wKdxOu39ldrhXsyQNBlQoI94D
	BdHDwBIEknP85/96oLmUqRIHGFIMXW15CP7zV15lavr9N+t7rKHyT/GEhSkxP2IFE3q0m5swUUv
	yvjl1ed0UpCRwjRLTJ7/PoUMY0tNjYKqJpO5m+38Qur+YILgxPxP81kBKxC4M3fIbnpDb4jno4a
	uq6gNeEzq8qerg8gV4xne5KRVMGhsjOUNwjv7INDPgWgD485LmloV5UTOZvr0yz7oRzvKL0Q9p8
	n5r1MdJ5OR9waqV4Pk2PIC3OqALLGvv7yhic/erhnkDtt8TnlUf
X-Received: by 2002:a17:907:1610:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c55f39aae8bmr689666266b.46.1797342705956;
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
X-Received: by 2002:a17:907:1610:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c55f39aae8bmr689663766b.46.1797342705484;
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f89aasm64411766b.18.2026.12.15.05.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Aditya Merchant <adityamerchant08@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Tue, 15 Dec 2026 13:51:43 +0000
Message-Id: <20261215135143.3661608-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Aditya,

The pagelist pages are private message buffers, so they don't need
page-cache spreading. Converting both allocation sites leaves no
other callers of __page_cache_alloc().

For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex

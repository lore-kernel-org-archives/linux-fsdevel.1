Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962094;
	b=vPzBFmsyDwwgvMFsJTugeIOYSKswE0ST3AgEH/JlsOvLubUgJzPTRDTy9lk6duPO6YnF
	 Hv59U8o5xZS1KKQSkD6hdjnz26lF05RC+5v9fbGrHDX/z/JxRt7CLjIlz2sJFmji0SPGb
	 hhz2eLTPQttOza6LcJuNmvRtTEb/2JJAYn3JVkw/QEO5NOhFLIU1nd4wp0DzK7/pL8nGJ
	 AjPs9LieSItp5YZhEWWR49WiuHhQeBnjRJcMRLi7FX/EZajESMSRyJiOWZXoEaSDSzD1l
	 M+iB2i4b2wXkMJ13LpKR5dWwwnnOJj/gN499wVJR7ULnoTjddeUPNW7AEweIku8PwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
	b=FWD9HTBCsxhe9i6Xhf1dTHBOP1l0hoaWlaYVmpINsPwrJEKysYQSRE9ZnMOvpu9788Ra
	 XK70hnKysif0jI1WlxyphTdA4v0/WnYfz3h8h7yMT3e5d83pRSMv9Nr7KJmFe5r7eALDO
	 Pc/mbL8bxkHzW7lCqAs/UFjehECk1vCD88BrZSBPSGCbrPcB7LQnPXrkm7gc7R4jw8A6i
	 SfbxSSL18lWGAZ5srYUuM0tTaP/PywYrb6c/HHM4dWrGrjqDXY/41aoOSKjhgYNXGgNI2
	 lTOgaRihP1rMXPFC4mXJkWSKWarQmdZfpSsqfcTC+QgTC0dvjry8JtbfX6/lTP0F3Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="IU/U5gJw";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CCC606A334
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 17:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CCC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IU/U5gJw
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so2027076eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 09:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797962092; x=1798566892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
        b=IU/U5gJwWKnH4jJhqbjT3td3zPTqBCDBGfcgMcQNnm+4x9pL24E6sjIKXsDK9BUO85
         Jazd3kh5NG1DbZzz1Lcv5JLEH+JhOIPcERadjH9om6SZKDW+WEg6PRdc4osWHDl0lM/p
         nCGqBL3gZrk929KxKBwQpebVaK7N2/Tu4we7zUJWjO8kLEargKCbWZdiEdwHCvsqTbpF
         NjG52S1ymsQ5UD3RXw4xZYO4XjMbrNUGSqpKX+wmAnndyhn89DVKp71ooatDHQ21q4Dd
         WaDihB2A21cn8O6LGA3Hr1DU5/YNQXrRI9F0JHB2K3lPfgQIw4pnXlDhRtCbAlB6TGuh
         +Rvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962092; x=1798566892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
        b=dc27o5wId8gKCzz7Ophq4JVpN0zh59xyfUsKr/Fs5LVWRPPAJGQMtV9urv0QeIrvt3
         PnibjxvPBSS1vjKPEz9k8AA+al5UQ93sYWVJhFZ+XkX8t5oNkJEbVAh/aDAX28QWK0fk
         Dvhb6chGBQpnnhK6TjlE6YIIsQpD/wdHV44l1GQtnAy2JIIom/0MmSDs6yr8bmLhyZhA
         WvxMVnAHehmefNRo2hBlSxww9Kk9L8nl/2HhhwFBRAWshOHnqtZGWC427chmY5aIPkIk
         wqovOSJOlD15w6A4SJB/psNK3+ZAn2hrU3AN7BJ7cRN/Jj7bq1H4pvKeRwQsfPAO+rM2
         +89w==
X-Forwarded-Encrypted: i=1; AL+hErH56eDjkJfrRCGXcmTaqTxEiggxh4s7jR0YOEdLmevcctYK+kCpJjxbpvpQuSsFzg355cv067wBvJoWhnCN@vger.kernel.org
X-Gm-Message-State: AB4q+uF7hxZkLlYs/rHW8M2CtbZpg4dylA4d5j42Nz2WFYVhSw+UL6GG
	2if1hvF1aK9vy2WA6h3fS4+COf6Efwpvt5Bje9Idq0jDPCklpTv2CD2l8U9elSa4KUM=
X-Gm-Gg: AZFdTZfuaqzyTbhsbLEiUfKCn9KrLQFW6NGi4713j9uninQF61UB3RUIzZcVDpfLag4
	jRAQpYeHN1JodT8iMTI5UFB2AgQhS0GOhmO2qx/Yj2ElDs4rS4y8V7jYPyDCTE1ik3Bw/UmGU2t
	Ir1KOLzXU1erOwtvuWCAW+vIgAQYltKrz7SMeMhU6kR6izvYHiWQrDhnG9GJJcuqd8CUOvnYpT9
	/O1CzCsrsKFoGNz3il/znDHccNA7FjcQilI3Wq8YVZchCqHlFBgv8GuDi3pBa24mafsEqSyi1ml
	rFGfVIsXrB3LXN+RseTvy828r0HW12ph5diRu9rb97o7YROpCMVOO2aPSCBdOIFiykMZ5kbTxlC
	XrPlhyLOTyqpIugd9O4Nt/G8yhbFjrySORIVDzmx2Pjlop4mpeZSufPrIhSl1eg110XDDD2/FQJ
	gsBcxvL7pq4VOY0xy3JgdZgBUgLRgPk+fGoKR+c5UhHXnGOLVwiyNumAIuBmbwCOQiudbwhmVUm
	QW19KbDcCdIARNbvFy4gK+2aL+LmuICFYAmhHnFK9CEL+nDUZvMPHX5iuZKrfnn6bl29sB+txex
	JJU541dF5abgs+cYS/bDwl2jLGqXqS63ji6i1+s9X8W2Iw77FC5HBVzRA08jZTT/84LNpm0NKqG
	l/xhlErSFUsd7tad4jO4+EVJ1Mwyq+etwe08gsBUaGf07rrQVC4UcLGOb6lkOF6yJxlZdQICmzI
	wM9xehBFJ3
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr3695924eec.21.1797962092436;
        Tue, 22 Dec 2026 09:54:52 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm28867657eec.4.2026.12.22.09.54.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:54:51 -0800 (PST)
Message-ID: <f6de8809-a120-42ca-9859-5fa8557aba3d@kernel.dk>
Date: Tue, 22 Dec 2026 10:54:50 -0700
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
Subject: Re: [PATCH v14 00/23] ntfs: delayed allocation accounting and stale
 data fixes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Stop spamming with back-to-back revisions, nobody needs to have
multiple versions of this patchset in the same day. Give review
some time, have at least a few days in between.

-- 
Jens Axboe


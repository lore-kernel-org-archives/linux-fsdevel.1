Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333834;
	b=hoI/OBouhqnGqqVDXOF5gXGQrS67ZTBBZMee0tnyjeky5EXLLK6Xs0Bq40bllVGCqNnS
	 9wm4s0Wp86r42Nkzt1C6jUINxUjn6ItSsVTXbS82+goYQmvOiX6TswJdzIbAQRh9UWuWl
	 tYHKP1oMqt4k+JacRGaWMfZHuviiVYGWvOHzChzNsdJTOKFfuXUf/gx69oeHfO7j7gx3t
	 qZJ0aKyY7KbuZPwvXN5FvVA1nBKprWcuSpEJky7jTSQAmrI2O3GLt+0ipyccNBcM/N0hS
	 IviiwMiV03KfN9ChRUY+/DI1MS8Cj/lTGvLyz93Nonr5peFficHsGjNnBzk5yNZVSNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
	b=KngmR+2rQborOi65H0QftWQW6Ea3O3mLLYE+GblwRqMWg+NRmGdVhE+k0cXI736J0cMZ
	 jOhA8p2KO968XTrM3GecTCu76Fk7kzfTMyZ+sCAemVD+BfCPXx11EeVjSaf7E4MrOQPsM
	 UOZLSjfXXfjHDEDOhgPTST9p71ZF5cC+hZTWINMWmsQhdoL/G1CtomvobnneqIedqQ3IV
	 YBhNpMyNGIQBdqeAmlVL36+npjhFRjoxgaagZGhARMxBOmfJuI3JP6wgYthsr7R2NDOPK
	 ybE+LtSSxnNn7CHsE2GgtQLtITmTtC3ru40vRHi8F3NX6C0qgzTLe0wVCB3nc0Yx7ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmIdMkTn;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B7E606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 11:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmIdMkTn
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b877050391so317873a91.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 03:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333834; x=1797938634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
        b=JmIdMkTn3CUtCdjDtYDzWdCugxyfiLWunvlhC6BQ55V80AfTNbAJHGXnME4jg4bPHP
         +8wwrcDmz5ENNPrJLgNnOTJMSQz2SWKlxf4KS20f0tMo8o7TivRSsZkuvzbEoHU7eQhx
         8NCngR8CvFY5bRLr2Ty225bVQM08Kfq9eQxaB/IaPTRwze19fw/Mva+lpI7ItcDKAMkY
         BbkMXkMWodEB8mE7/MV0T1EyTE85oY0d/BBIeD6IQrjHoAYshIOz9LioxQvy8iKhRdhL
         2sUwaXynYbUKiY5MABngxEdVLZF8FBgsZDiqqk2m0BuHkz/rnmfOqS7yoACsea0YYlHX
         omAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333834; x=1797938634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t/UJTx6W8775mOjSB1UUw9eNsM4RR4gkjMoXlrWt++c=;
        b=zsyrFwtY6QJFa5A6/mJQzMWFI4LaB8gYINtiYf+fiE5Ys2YqlC0k/tgEpVzLFcvaOn
         UgEfFXojXA5jB761ym6Oz8bW7BlBcQo+4BsZK6H4a5ZiJbQ3xkuvDG5B/mjydk/1aDAG
         V2uGThk5dGD3SUbT6STOVCr7vxvq3TdqPcvE8TM2E4QahuOaVHmEOC4aBCYguiapdtOf
         HqJPFC/WmMBu0IONf2vQA946vORUp6+nVHAAU21Y3eviBfNd4bRP+One7bhD2GXg8L35
         1hOVM1OFBT4gUwBDxjaCPu/l/hGYmp21XW/2/9LO3uMEI18XRwn5NkpGKIHniQH+r0RK
         8OrA==
X-Forwarded-Encrypted: i=1; AL+hErHZA/TzeaK3rDTByex0YFU+08kT5DhA23GL1HfArHY61aTHyHsLTHfang/LmAcyqmf0zGj89kwl7FdeevIV@vger.kernel.org
X-Gm-Message-State: AB4q+uGlUX2OxyWixFMsZ+drIw4yJRUoKJ9L+HHSg98xV0aE0p1zZ2iw
	oTftRnbcmCCJo5dvx9BLNqDxrW5D9rA0OfORmH4c/fWfYqNUwituR9ge
X-Gm-Gg: AZFdTZcYFRGTRvUw6PiTfc0fPG3rfEUEbJ1vk5MUR5tYUdaWjy2U0M+hmn2nPswwfhc
	He/iN/I7aGmc6bZG+T7oDtR69BG3NI9mW4GtSyl9PPBUhzLA1qm8HbuDzy1LVjhzwbVPZWok1cF
	u33HIsz1GnC3L1eEO6t7uRZvWWdOPC4L8no9xMvpkW/5PnO3qs6Fh5Q4yfAR3/piXP1ycGnyemZ
	tWqC9GN0/YGfDwBgyTCKzk2/cDbJe0BEwDRPnT9rhcfvXDCHMeIcmoufrO5/8xnkI7ELsByvQGk
	WznU/DDFg989UqhKTVsBAYnl8MWmDyZIe6F/fGgoqG9eVcQ0huUbLvcvQkEmdv4lxJtHTiRNQQH
	OPgtdn0H8Xbp9VBPDbFUdn3LV/HQ8Zq/y6Mdu/ozYmsLKPhYBrOiNdznsUZIZC0u1PiFseEBBzG
	9QnNO3Q8w4hOcoVkMyZ0HOwY3n7mYfvjT3RC1f2c4BX6P53cAsDDSh9DqtySGh/oEFTkQVZ2o2p
	XBBt0rIJ2tHcfD7cTa2dJXqqNgqAtmqqaDB35r/p3lAUYFim+zwHM92dG9UjPZMyjIKH6iJPDod
	EiA4z6Ot18bIXfK5SbKCCQcYP9NuWKR0UuT1A+SLF0HWHneD5aa4ivTs6MkEXJkUpRA8DCvlsv9
	cSEVF3xjUEFAe2Gperyx2gmgrIFDiOPbGE+mZqEa7Le4AWqqxNR8Z6dYNndhKh7H5zfDzhEZ2vu
	fhbjQ3aC0Wegsei7iVCj11pOi/xw==
X-Received: by 2002:a17:90b:2e0e:b0:3b8:ade5:7aa8 with SMTP id 98e67ed59e1d1-3b931cd9babmr1196890a91.18.1797333833711;
        Tue, 15 Dec 2026 03:23:53 -0800 (PST)
Received: from localhost ([106.222.205.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm14090623a91.1.2026.12.15.03.23.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 03:23:53 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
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
Date: Tue, 15 Dec 2026 16:53:46 +0530
Message-ID: <20261215112346.12098-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com> <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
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

Hi Xiubo,

Thanks for testing this on CephFS and RBD. Holding the requests open
so you could see the pages in /proc/allocinfo was especially helpful.

> You could drop it in the same patch, but I am fine either way.

Agreed, <linux/pagemap.h> can go. If a v2 is needed, I'll drop it
from patch 1 and carry your Reviewed-by and Tested-by on both patches.

Thanks,
Aditya

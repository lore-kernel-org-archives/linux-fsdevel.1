Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072891;
	b=jYatBmqCRvfVgW37ZsnbW+YNBuW93wsRCRMKEzUnqmZYso/NZOJcVqzeeXTuX9vg57Fh
	 eS1EuXFbQey6ZzGiMzhWVxbDegfR8R/PVEFruc9VUtlEGFK+wL18YdfqbFpkZLQSwhZhx
	 jWnrIP8zuGz7IxXhO9CVOgA0OxFa61ur291Cz9LlgmtQBui4RrlxDVsgae9Rk3dH/7mRI
	 CAEALckfCaJi6PFZOX2/PEzS47gF5gbl/CE3YfoO8Hh4+YtwMPCp8dqVIjDYFwf03YV1C
	 cqbJCKNVHOqxO8JMNZuqX9zDMJm9Q2i64OR+XmdvcTO5YZ/eKBPEmkjWLU/5+uqDiEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
	b=yT2M7ThdGSulhhfCm+JPSjnrlSHeLVgpCneAfaomyxLIfj9kf8oR1/xYbkPVHG+UWrYq
	 wYGnYhdOMF9bZY3BVSwolMSPqQrzx8hddfwrTFWb4B1YUjU0g+QBn/e0q/hy6J5CYjyFA
	 prtluRc1ScYTDh9Uludh0JbjsFy/nBq3sDKInnMEOWMaf1nlBCc4sMSANUiM0JM6MbVJD
	 +V1fqlOofQPsSUlXb1X6M8lA8G+JZtIchDV8Dp+646fFXP0VYiIa0MqDxkm9kYljmqhnX
	 ZGq3CtxEMIN/reUe73IBGDOWYunwLrXo0gpvwQlJcZGqrJfTBoLFECVXwDtPnRacm3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=E2P4OTT0;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D81606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 00:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=E2P4OTT0
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1468691f8f.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 16:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798072890; x=1798677690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
        b=E2P4OTT0V7uleYjHmYGtzCiTv7eQVW2tiKbq8x2g1OnHgUlZ2TTe5d7hlK5sMV3x6F
         iCCFn5HTz+c28sIlWZ3kewz2NmXXpo2PUnI/PJgQZ1FMV9DnE/foui4QX/AuQlmT/sJN
         +ULTPGvLPuF2EEaa4z1kk6tnCkImFsTJMF9wpn/ahKDaCJae+KZ5XKnr+DjdUrbMMVE5
         mzeIFHQwDFoq50vujNCawpfOjmiX4jUmdQgBAAeCih+F5n3bHYmkD4pRpGFHEfpXauBE
         9BRStXk4cQ3oQcqE0Ri7qiVfh2Lws3qX/M5cqY1HzDypyaZW0sKA/9QGf42w+UG1My08
         rZkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072890; x=1798677690;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVzi4L3R/c4R7DqpZXgOWGLuE9BYgNPJ3N/ZF0p9TTY=;
        b=EL/EuXecWcLZnDQZqT1pN99cP7mtLv68x4yB4F+B3WpA8U8hKvqZGyfK24KdKnk6DG
         LRkra0CMFUboAzeic8HovqylaKltW0HW50z9gle8FSsiXLUcsNDZmGAoxxs77wAQgdEO
         VWxbasEcl46YuMoujzDWg6TuvRzKeNhGJHu5MLiOadTzX+MBmrbjQiiVTURbWPpa8wie
         Y37YseINf3fiN4nyMT9mFeqL81MAXN7az4zUYLr5jRwyk8R1ziod6+OqM6gy2sZpyVuw
         0UeF+IklZ67/miXC39ChyO/uWgdp8mvi2tKoGWEm5SDVrp9QpL08Yl5CGIOebrGgaS7r
         pigA==
X-Forwarded-Encrypted: i=1; AL+hErFOON3WZtlCZ8Ql1wTgMesodTSIoXRF1Ov+aKcZ4VuzVd2C03NoPHlllwBWjBknaVWquHcdLVRiP4n0zB9Q@vger.kernel.org
X-Gm-Message-State: AB4q+uHcqLbeJLLSvLtWhizuEtZBFP4VZgbJQ8ut8Z4Yv2y62HNBPOMB
	nT5u8r7fTtdTt5ISVFzjawdQIcgZ2+uoL2DQ2TXL9OGCYD18gXA81PWglLBVMbhMfWg=
X-Gm-Gg: AZFdTZeTq1BUR2FIoFgHA5l8T3Xe0snz2T/n52RK4UO1gYjb3URu3ms2OpxLV9Qg2ya
	TkmwvcJiVcH8FlAQvvix1LfMLv/+20+EfUI3VZY/DZXC0QrJVuQ0LYT7t8Her238whR2LY+NEgs
	xCrr4PtI7vegUUNxMzQHM0YEIFsfBta8XGujRI5xWMFgzZ0cZWhOHa+XW7XRojBAN3wOIjiYSFh
	sGv3dIBdp346WVQJsP7bXIb4NzJP0KH3RtPqL8TDj1q/dFJqZRyY6Zama3erbq74WxsRFlXHrkm
	zTeWlq8OaNJVdvVAt34mZotMOr07bCmXcCgg2ekJTg7SXEBm1Xahv1CsBkV9HgV6otkLRbhw57X
	dF/1hYu8WVQ6D/Yc0l9oHmNztsD+BkI31fOsyOq9zKLXR8uwoplAd0QqA5ccjKRvHZKiv2rabB+
	tx6OFUlICLTKSR9RC9PljQlTK2Wr2i4M/zta8mpSkaBNwTM1TOXjyNV4uJ6w9QT9vxvNhvhZtS6
	0xXAhodV5A/96KzvmZnmaGoch9BEiAueOw/XGyN2FcmGqPGIkOV8yCcvwQHzDv0XEakDDl9XdTy
	dzvUap4avvTtavFEMAsslJnO4g6yXe3HT9JYtXyBg6AQH5OjJtCvmyk5NMGlktVKUok404HI8sK
	aEn92NLVpllWbAAjk54wuHLbdSlKaUTpwMAqIzmHM4ugIu2mAUfrMuEa7ra8DC5SlEnD9Q/CQGP
	CPRs6yyzQ=
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr133599025e9.34.1798072889713;
        Wed, 23 Dec 2026 16:41:29 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0115sm104501895ad.9.2026.12.23.16.41.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 16:41:28 -0800 (PST)
Message-ID: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
Date: Thu, 24 Dec 2026 01:41:21 +0100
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
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of
 __page_cache_alloc()
To: Aditya Merchant <adityamerchant08@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Viacheslav Dubeyko <slava@dubeyko.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Tal Zussman <tz2294@columbia.edu>,
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
 <20261223102126.39446-1-adityamerchant08@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261223102126.39446-1-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Aditya,

On 12/23/26 11:21 AM, Aditya Merchant wrote:
> Hi Xiubo, hi Alex,
> 
> Sorry for the slow reply, I was away last week.
> 
> Alex, thanks for the review and for picking up both patches.
> 
>> To be safe it's better to send a V2 to address this.
> 
> Both patches are in ceph-client/testing now (7ccf52823ddf and
> 52117d176e39). Would you like a v2 of patch 1 that also drops the
> <linux/pagemap.h> include, or a small patch on top of testing? I'll
> send whichever is easier for you.
> 

No need. I just updated it.

Thanks
- Xiubo

> Thanks,
> Aditya


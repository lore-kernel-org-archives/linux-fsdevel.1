Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338746;
	b=fl/Q+lSAZcm4oQo9qR/SrVdMPCG3mvIhE9JV48F+tqml9QCHzySA3cb9wdV5ds6fPjtC
	 sMfW6bQrvJeXSwAu09t0CSL57kczjTjXxlrLsybgUSKVVLqSPZB0rc5x/pmx1I1LJyfFF
	 ibpf2JpSw1YgqTsQ01iX1KZzX17pxmRjEyHgmsEe3ouk7NIvW9HeYgJBUvJv/n5YtY0m3
	 t73ttlC788lvyjtDdGRGah+Utm0Z+O/XTly9BO1jFxmNqMSXPu2lJgp1c2ptqwVA+3DbW
	 GmebHCAKVzU1Gbbelk0MdbrUy+vD8d8mQqpe4Z31Bg8KYarYhu10mq2a/TYs9b1rzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
	b=wXQPJJ13d5PaYEy0ljmAkqnEJDuUnYHyu+sRoIWFEoV4320C8APSIIB6FUKJn3CvMQls
	 LqAUmAdtnOdv7zKIMYc+/uiXq71hE/2OXxaYFIKNvcmiumfQPGkbVfbYAlpMMGn8V7UA2
	 Kp/pME/VzNVaMged995O+/4szxS4A0rBNld0Pv8w7r6rtzpdPohEwDliYSH1dX1MXulEX
	 rpTsKhQdOElRtDulzoK1eMSpO5vqWJgy/v3C74t+n6kRJCu2v39b043r02Xh9O0veoQb8
	 HthYfa7OKkkatrVX3M2NPrWLTHJvUNQCLL+uXzb98+77rIqLf6O9nvwPHdSkbu9uQ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OZAswz2C;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A5F606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 12:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A5F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OZAswz2C
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso743482a12.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 04:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797338744; x=1797943544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
        b=OZAswz2Ch59yOQM6sP4bf/RZsRd4UvCFDQdQ3+Ed6NovKfYWW4SFM1Yi8KqwFcizq+
         0L4RsnaO2ScPmyQAD4nLddAXrn9WZeGGTZ/aYEjh2mgx3LHarBEX1Dqp5zaz2i0Zxec3
         qwJ+vqd9JHIoIT8kcoOvaagvmqNPBce5pjowerFbqj76MPf3iY4vaGBIjOuMHLCydTUh
         IG+PecMmqpwm34OJ5bIaVV+3PKEm0sMY55HHXSKzDtfoWmRoFsqPNmELojlGFwK5axpb
         TDaYZ1U0AYSRsvoJsjNmVbuP7iZiCi02BLjUqsx8UZEtFa85lJjxLuNOeMxWIVucakh0
         dejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338744; x=1797943544;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
        b=ME0HYH5v7XEYCQgbOSBzH1Mo1nir5Ac3ay6NzZAy0tU89yy0pP8wmkIk4BpK/XXAnF
         qHudQaD3IAJM0g5MuwRRWQWoeWEYyu4PLRISOLJnJQwf63vsLYVJq84Vac8fTLCDuecv
         X5IPN0hmvSdZy3fGqf3jQTm/EBqG+3N7UG73rrYSpfZ20ZQzrJ1pkjiJdIG7VP69ya0J
         aNjxM/hAm18uw0xQl1FEUUwjrPQelFq0JG/RISdUnUTu/pdGoOYWzDiB4eSxCWf0jOFc
         TK1+NUcn0FzYhSO0sAT3WvyRP5zrdlhWvFwPrc8ZgCP8wIYwtiYeiSnQxBrqNev5BhMj
         Kldw==
X-Forwarded-Encrypted: i=1; AL+hErG8vUt0QBLNNLQjIsXZBVloAOFx2ccCfy5p/a533myHT81M6Xd62hDB3qTA49Yz+pZTAyoV38aV7zdjpmWh@vger.kernel.org
X-Gm-Message-State: AB4q+uFO0CGdet5hHwpDpWwfit9sUKwdmhHxX8Y/gqCK1wo/ylFHxC+K
	8HJtQxs5n6RV/KHTRvIycW2xQJFbIqiFCr50fZASuz9NzZBiH3avJZaWcQYbpkgh/Oo=
X-Gm-Gg: AZFdTZeZ3VgVD29wKnz/CvcSP7cNoOtjl6QxdQEnP+krl04Ghl7s/rQm4LNgdQOmVkj
	dibHRivCwa4PJV+c95IeIlTqHcqXdLX1WLu5oQ6vNwAd7HYV8FBYMij4V0c8b1UlF7ZIYUaGN/b
	ad9i0ZXqNTozldxe2udGtgu8gvrwVadPORTErlRlmyyv2oUnG68CuGk2VM9rPrkJKe1o2APjjt1
	T/UHsHIQK/MgULBXuJVLmV83WMD51VXSYvIoier9KzeYRw71ZGyPKJI0WdUQSrJ6hoIGP0R5VgZ
	J9I9sMUD6VRQwfU2UbYSBTD8wwVWq7BsakGdhQVfi2cKJ5yTsW40d1t8aVMPTTyhpFcTjx1SWLN
	zEZ2mNkDsppHVZHA+W/KjjZqPYSIa0LIMZBH0uU25VEgpXApfNIppq4nLiAFo4us71tuciIJJ4u
	MxT7YEb8gC5WizWisKIUuzRjIq+ELdPuHVDLC43SCmsXU4zJXKxb1JlNpTykJgL6HdW85qJaN6S
	Ii6Htxdr72zU/9okyt/fibnuSSSnnf2I8zF6gW8HjEPf3mFbAOcevEo8axeC3XTeNfAXmqkobpH
	5OdzzwckF4D57S5F2QBwyXxhgNDZSjw+9zqgH/vCvVc8PkK4J4C9VOyzQ6zsIbQFV0FHOgeWxvE
	3k4EX6rOvGpoAM/Q6Kf1E1pSt9xKetpyIW/o26wear8vvyY567c6abj+FygCKbJ4nLoCgqabB3i
	bzIyatHYg=
X-Received: by 2002:a05:6402:2b91:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6c3c72294d2mr5659362a12.37.1797338744112;
        Tue, 15 Dec 2026 04:45:44 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm3713480a91.3.2026.12.15.04.45.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:45:43 -0800 (PST)
Message-ID: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
Date: Tue, 15 Dec 2026 13:45:34 +0100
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
To: Aditya Merchant <adityamerchant08@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Viacheslav Dubeyko <slava@dubeyko.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Tal Zussman <tz2294@columbia.edu>,
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
 <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
 <20261215112346.12098-1-adityamerchant08@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215112346.12098-1-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Aditya,

On 12/15/26 12:23 PM, Aditya Merchant wrote:
> Hi Xiubo,
> 
> Thanks for testing this on CephFS and RBD. Holding the requests open
> so you could see the pages in /proc/allocinfo was especially helpful.
> 
>> You could drop it in the same patch, but I am fine either way.
> 
> Agreed, <linux/pagemap.h> can go. If a v2 is needed, I'll drop it
> from patch 1 and carry your Reviewed-by and Tested-by on both patches.
> 

Yeah, since the sashiko-bot also reported it as a warning. To be safe 
it's better to send a V2  to address this.

Thanks
- Xiubo

> Thanks,
> Aditya


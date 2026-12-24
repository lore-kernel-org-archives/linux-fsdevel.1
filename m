Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113301;
	b=oKB3cqMUGB17wnrKLALTgkG8vZnFuTO1M8jshm7m8YMVz55f3epOiJq6xMUzupMSPab/
	 LVbNBhKNbBAA98F2sQSKCkqEAFDE1DjZtEydOD3cnqEbCUHKD9ck+Eruc5MKQk8T2qB1J
	 +Gbz/OI4ZcZMIoXBobU9Lg0L3FdqIbmwzH6y9AIPTFkFwygT68umGKrlgL+XIGluDR3pZ
	 EVTxQI2/YeJTDcC5+kJfGMwp4uA/uiTs84t1MbfIu0Z0qyMMpsl+DsE/96uZapPZqGsDs
	 0yEOxAM2mZA8u43enuYlN55lZcWry715Cjv+Eu5yBWVx+ABxUtFQ5/n3T+LcOhIM5ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JULgjY5rr7gee/9nDmEXcy/Bo8fP6MMo/dAUjwFYzXA=;
	b=RteK3o6PU28av+LcXHL1nZWD3OLzfWF67zAxV1K/+oWW96UklbzLNyL4VFYrvVDNZJsZ
	 lkAqvjA0AhC8fTtyOzGhWpN3E9VMkkwlGBUp2wfrL6CtJKYPDF/amhdOna4pfos5yD6CV
	 Ezwn6XOhNxW2mQebI6qyo4XtIlsKLEROsm4NxqkAZ2sJVn3xqDEyOM6racTO2Em4Opzga
	 Z1zq7b/qD3N3REQieaLiJI67zjyA6XN/WjncVEJU6VQ5ufjpcpNTxbOWRWxGQCt60hwU6
	 x1G/pe4c1wNEcb0igSaZY5McthVO84BZav3RPgYqPIPtCeQ3O23HKc1CcEnbf5RwG/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e09oY2u5;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D7A606A320
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 11:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D7A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e09oY2u5
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so3815907eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 03:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113300; x=1798718100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JULgjY5rr7gee/9nDmEXcy/Bo8fP6MMo/dAUjwFYzXA=;
        b=e09oY2u5OSe49kR2n+SaRh+37a8hiChmzpnl78AtbJ5eKYTTjU3jln76UvV/kVqQzy
         z1mI4Jisnen7iJlvsIfWg1wNwBNzrqJnPBTBtth7E494RPIhYziD2h45V4jtDGeTgiFI
         lCmhBpfpITm5MSAwgZOqYyZu9To+GNeWJvS1+Zj/WV3IxraHg3JLxM7VjB+HEdhERe2G
         qgBI9afdJvEqsEkSzc5uSh9xKmxrHs9Wsl4aYn5O1NSE4ylo+WZSQ3J1p2Kx5taBWbQX
         kHBVNH4sTsQIPlW7yfKRJCpY6TWtaEa8kpJJI/D7Etk55rWHK+Fnemb/VIgjDvkH5htW
         djkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113300; x=1798718100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JULgjY5rr7gee/9nDmEXcy/Bo8fP6MMo/dAUjwFYzXA=;
        b=bkvDk3pPpS6y7QIKSnLN78OYvMTcU6odpPY/mS2yqCLH17hSpQ0yZ/UvWAyL6hg6eF
         qnkL40CiQ1qtzrmx3o4nuqAzQT5jup9I487Y1gDQVcySCfajDv+iOdMLnL6ef0GwMSrV
         arHc0lHKw9/N2jM4/8APo4KNu5WERe/ehCoPA6EDZYlv44PPabTlx1KN6F8NSxi+XIBi
         7GkRPkiybHXr/CBVfSDXpjv3kGP3FwzKOaJB7s7HfKQn3NhTlYgo32Ei0v/BZy+XC9mf
         3tBiLmD2CVdrzQgU8UsPlnExw+XhpVGuwes876mTHvv19woThzCoL9nfV89kzHBdHS2u
         6ytw==
X-Forwarded-Encrypted: i=1; AL+hErGDZuVa/A9xhmdEF269+U5AMjvNjXitaRidRPneJm00D6AMd7fgNO5XBFrydWE84irO3G4p7szEDgNSEyim@vger.kernel.org
X-Gm-Message-State: AB4q+uFZS/EZ2Ku6H3cTkccNiLRv8Ur7hNWgDwuEpfr5IqlleeZdqVhr
	/PEy7EnPg69/ZYUF5Ns89FY5/HunZbWDwULc/D49L5E+C1lWXDlb3RHI
X-Gm-Gg: AZFdTZfiwPGQioIG1pul53FSs0PIT6Tg4kBb5nD4LJy/3V02NKQMNbtpPU6FPA/nodl
	wOIhPv95o7TmFQlCfeeKrfFvTv+AR0K9kK9m08rGNVZQE2eVmfZncssKRQt+4hkcB7vSOR8DOXx
	mxx3rXUCjHUVW8vmwUHPGp5IaBbZxQL4eEvnOoCe6RzedL4QV7vDuRjWjUPGcirDy3qgEaIJ9K7
	ZtrulTAqHTVcXCni/E045YJdCkNb+j6NTMR5u9A/QRZv4N8fP7Cb4biI24NqwRdqoDHxqCokm4O
	hKgQXkdjElT2GeomPxDPIjtugX0BUACHDcqJzD8e6u5eDoI9W88bOrNMPM0qYuEsBSlNOezWSkh
	0bkBBpFQYlbmX65wk8BHYOeGJQTqbANG2QND7vYuzCOJjglvq99gBG2L+GDorCAQlpWtDrR0RIx
	NcFEQI9ipI6G99Ip5JEvUMd4yr8pDSVT7AHxnTIeYvVa4lVLGcaaLIR9jS5u177WkI7ajz+Md31
	0Kdlvfi2it/6pN85oLKlvlIuXkpmGAr7+jD/iaRIPdWa3onB25lCS39rl6EyBsfHM+MZSdxwhJ+
	ICmLQINnJKdzRbDQtDfn9ZTMnG5jrkLh4l8a6GXJxLrBytzviLqGd0lM
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11934357eec.8.1798113300349;
        Thu, 24 Dec 2026 03:55:00 -0800 (PST)
Received: from [172.18.0.1] ([156.229.166.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm3838219eec.27.2026.12.24.03.54.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:55:00 -0800 (PST)
Message-ID: <8d5d1997-17ed-4a21-87ce-df5f1f9f9bc0@gmail.com>
Date: Thu, 24 Dec 2026 19:54:56 +0800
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
Subject: Re: [PATCH v2 2/2] fs/ntfs3: drop the mapping pairs when a file loses
 all its clusters
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 Richard Varone <rich.varone271@gmail.com>, ntfs3@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223-ntfs3-03-0-v2@snowrabbit.org>
 <20261223-ntfs3-03-2-v2@snowrabbit.org>
Content-Language: en-US
From: FantasyKX <fantasykx10@gmail.com>
In-Reply-To: <20261223-ntfs3-03-2-v2@snowrabbit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Showta,

> When a non-resident attribute is truncated to nothing,
> attr_set_size_ex() sets evcn to -1 and leaves the old mapping pairs in
> the record.  chkdsk on Windows reports such a record as corrupt:

I found the same on-disk inconsistency on a dual-boot system using
ntfs3 on 7.3.9-1-cachyos. Windows flagged the volume as dirty, and
fsutil file queryfileid returned error 1392 for all three affected
files. On the next Linux boot, ntfs3 refused to mount the volume.

The files were in a game's CEF cache shared between Wine and Windows.
Before repair, I saved the three MFT records from the unmounted volume.
All three had an unnamed, non-resident $DATA attribute with svcn = 0,
evcn = -1 and allocated, data and initialized sizes all zero. None had
an attribute list. Each attribute was 0x48 bytes long. The mapping
pairs at run_off 0x40 were:

   Cookies-journal            41 10 d1 df f4 07 00 00
   Reporting and NEL-journal  41 10 bf ef f1 07 00 00
   QuotaManager-journal       41 10 98 cf f4 07 00 00

Each still encodes 16 clusters (64 KiB). CHKDSK reported a highest
VCN of 0x0 where it expected 0x10 for attribute 0x80, instance 3.

The last-write times fall within Linux game sessions. Two are about 9 ms
apart, just before the game exited. systemd logged a successful
unmount about 22 minutes later. Windows detected the errors the next
day. I did not trace the writes or test the patch; the volume has since
been repaired in Windows.

Thanks for including stable. I can share the full $DATA attribute
hex dumps if helpful.

An AI assistant (GPT) helped analyze the saved records and draft this
reply.

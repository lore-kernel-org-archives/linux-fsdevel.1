Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387674;
	b=Qz8GPtgsGjkiRipMFZblXeEbyfsY/v1oeP2WOc3tHAZ+3JznzC7NqcsQmWxNr1desJWy
	 HtzxceIKwjWVSwKBdYDZ8cFaLFx1Cbaf8FfItwWMa905I7oFyDOwHU0ofynB9EWSfymXi
	 GcaIA0KJf2u5p1sN9cjM1/pA+8LDPkRKMIQCNiv5hcfxGnwQkUwy8Q0zB+b3QXoXmtqOl
	 Gv8XuwiO+wVsmxHTQF34RKu8Xj51/++XqTIUZTGEcgVeEMkZkk0ag8XH4NgaksGUm4Qjq
	 cyApXiTXIgLwWinMSfcKL1+PXmUuA689HTJqpUSWVSSDWYq0RSGLP/VdeMT1nt1LCAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ro/iBizD97k/6BibfDcYEvgVJJGwMk0cG9foYnuh52M=;
	b=MdMD449sGaZ9Muz/o+EIA/wR6baM79jLhUt+8QuhtsppRY2K/4abWq7P+ChudaltMdVx
	 wEuJTwaPmgDtQEGYof1FVk/q45MKAi7Ka5gsNgKbwlx0ERGOZ/c8KWp7ga3pz2pRkDWh6
	 rfny2GXwl21XDCQfhlDS/UaFtgLhpRlgrhSIcBfc4JADvwDLmIUWS0G9Puj73TyRZMzws
	 kIbltASjEL5w+0qUqPjTG+v87f2LmnyUU9Yyi7lhqvUiAJ4tyK00afq16j7ZxYvjoQRoT
	 j2CjjeoWPj2e5RxaO+znYGmfeBBTNIn7UN2q2XsGvTyWzrdwaig9sPi7bHaaFJiJFCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4hJGdXJ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13467606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 02:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13467606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4hJGdXJ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1113204f8f.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 18:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797387672; x=1797992472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ro/iBizD97k/6BibfDcYEvgVJJGwMk0cG9foYnuh52M=;
        b=b4hJGdXJ5F5IaGMkmU4H9jtDAPNCrinWtNeFpUYj94D2vkSxjguDKRLFubZZdj36rs
         6IoRf8YEVgnSPzzGwGVwU+0mP4teeOtzRE6Gssf86poqYSlaJS5Keq7EdIHow3GbPpcl
         HM8IUgPJF7w7viCt0hrZFH3/i0dU+lAzArqZcyZHciu6pwyaa6gt6CfBZlke8f40p4Ri
         FU2yNoT/cV6k5CMUgtpH9cayL9i7Mt80WviHHkj2WKuogpBi7LT97xJVpnaK/c0HGZs4
         JvXpRNo4Z4vE68pWT7sR+iBGBKx4cM7IWLaKgDxk5YS2vnH/QmGq3EfpJCS3EKJ/hCXZ
         Wdnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387672; x=1797992472;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ro/iBizD97k/6BibfDcYEvgVJJGwMk0cG9foYnuh52M=;
        b=NmoVpRX9uUYDD+fHGGAhXtMvFOMdgZD0jPf2n6TbOO71oaiJln1ba0n5PIyhRB6qm9
         KybxI+CY7otghg8yCT1uVCcTNoYxb2XL9wv0NIMS9jvE+hWOO90CAG+K+zwKRavhjbUN
         /+/5OtnY7g0l4RGj7GP0n2I9Ad4mF4wy6/ocUeK5kLpJfspHIlWzRuCFCFdgV1SixxeB
         RUVN2g884LI/rH+lTG9Ms6chEarqBboVsJc5bmV8bCnxwxyfW6GgznI7v8DD3iZG6i4l
         la+b4LZ0HIi/8Ja59xSc4Hq18+4nmeBULYMiL1qDzpt3n1KaP8qQ/Tb+tGpR0AUD7Wq0
         Y4cw==
X-Forwarded-Encrypted: i=1; AL+hErF624lDwUOzNi0+SdbNY5p2jOzcZTRDrF7Fz63A6ry9f8Owwkt2JyCfFFXox92zgVR+aP1loxFZZ7R2rrP3@vger.kernel.org
X-Gm-Message-State: AB4q+uGshcy36MaNmsMY/xSNPjFHBk6+tHZ5YToBns1C1+sni6iBni3R
	z97OD6/B6llX7KpIiHSLmrpH0XfFTMQOEa62Hvc/pjBqVfWgnxESwIep
X-Gm-Gg: AZFdTZcuAsL4twKkpwWDdRsGSSbh0CWe3o8hCTYvuHJ79jeNRWHr3rww+Hq51Ck+0Ns
	+fiHbnuPC0Gl8oHgLbsO6fJ2kgUvW47J6zDFA3Y4Txn7x6GszazZ7smgShfPCJVUGzV3VzeNe/B
	yAYdu+j0YlqjgeYdyTog0Xp6DjzRN82Tmsj8E3vhmLAJmLOzzj/FOvELiv62wfSK0yh9XuG+rv2
	KN0AHY5T9CCktRV2Vm59/ey8WvLhEiRCD0tOUXekOaYdA1pkZGi1znvq4PRV2ZWzEsui+0WrVXc
	slW94tDaL6hxTPP6aYkddbrizwfF+zAhOZJPPfSXKmbFtK/oKSz8Jrk5C1UsVoGNGAxStxDF5DP
	0g9vxT0ovB7qipdrduloTVh+Dm2aX3Av7lMS8oOVmWd9CtsZzQUYCP72NGdlDudhi3TYSwIKeDu
	jcq6AnBFHR+7l+U97EF4a62KbbdsM2ByXMfOdtYCdURZhGFacgxyyyVlgmAL5CxV+p2fzKQWuCW
	mk35uiIydTOFpFLNSYbcSaPtDyaXWphZ3gwql6QbIvxB85X8XlVEbAD1bvpMHXAABzdKM/1ThJh
	xTcI0+ZJDAfROt7E5NZLusglYIu3YeS0CWZWGk2sgtAWWSmpjzrDI6IDwy0Dk/bmZDyClOwqobL
	tlwn/qVt0NKRWGCAsF3FYQeVMMZhN5CyLRJWO8ZkqCMXS1QKW+YM9sIXSA+hhIcOgUgqe7pRjhg
	wd8Gm1mKkqAzE=
X-Received: by 2002:a05:6000:26c9:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4ea7f856b96mr1092150f8f.55.1797387672294;
        Tue, 15 Dec 2026 18:21:12 -0800 (PST)
Received: from ?IPV6:2003:104:8f02:9100:90c7:d3cd:99f0:854f? (p200301048f02910090c7d3cd99f0854f.dip0.t-ipconnect.de. [2003:104:8f02:9100:90c7:d3cd:99f0:854f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm2267474f8f.0.2026.12.15.18.21.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 18:21:11 -0800 (PST)
Message-ID: <30e14803-02d1-4426-b620-6ecf3451387d@gmail.com>
Date: Wed, 16 Dec 2026 03:21:11 +0100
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
From: "Saverio M." <saverio.pub2@gmail.com>
Subject: Re: [PATCH v4 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796980162.git.wqu@suse.com>
 <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
Content-Language: en-US
In-Reply-To: <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 19:45:08 +1030, Qu Wenruo wrote:
> A false csum mismatch does not only output warnings, but also increases
> the device read error counter, which is persistent thus should be avoided.

Hi, thanks for pointing me to this patch :)

On Btrfs RAID1, I found that the same race can cause read repair to
write bad data back to a previously good mirror.

On a 7.3.9 build, I ran 20,000 pairs of O_DIRECT reads into separate
buffers without a single checksum failure. I then ran concurrent reads
that shared a destination page. When I repeated the original test with
separate buffers, Btrfs detected and repaired bad copies. Every block
still had at least one good copy.

I included the reproducer and console log in my report [1].

Regards,
Saverio M.

[1] 
https://lore.kernel.org/linux-btrfs/e8c6bb47-b218-4f8e-a7c3-ab0df4df5e99@gmail.com/

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675707;
	b=FfCtnljxY3ElRbtC97E8rrdfi+X0/6bCCUNFjVSuU60yzDToc7ti3k3+TKkcybiFL8KM
	 qWkbPSbkOodt/RY/3ko2dTs3lTp5pFmFk1pdwi7JOCUYKCQNupBf+CTxaHcJ3jCxdbSIj
	 ojpzwDiFwln6uEudZsHGKLYOgD8j4xcyXFRDAPnGPtsMmpqdzraM6OmaIfSl35uD9enBD
	 CWMI7Z7zYFJ25v/7Slwo2VbGuwPt6vb2wzmu8fbMIBt/iq1Dy7JGqwPGxqVGu7ytl0PeK
	 0NB71EtnmrMSg8qoVfrX4jL6x/7XroGK1P1pWFTARNjFO4J93trqczPZCoYjBgsLr2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zntmF05Fe1jF1bwi2sDteze8c47EUdDn9S/I/cb36Iw=;
	b=L977RYTphrlcFXoLkU1EVdjWde1dkWQeSwZNz4/RXjjDDnZQBg/naiIU9lbRkY8upNuj
	 42YP2PlO1A3feL1IMv5P66PqTXkCwiB89uMYqAm9E5gzdfqcgsFMa9EuGOpHxrGOzL2lT
	 bWweAu3QLAkGGeStI6rZVpX18Yt4cnFFHnUK5BLDR36cTCsW1vN/xKbWYcRzeE8dtqo6a
	 qk9gGtJSgVHzHI9+X5cILm7J/6W5A933Y68OS2V1Ew160/HbM4qEcoxTGcrFelfCYDY65
	 ly3B17emDtLUFhSq8F+ke7U0D/ugpnNJdUt7Eo5tXsaNwkkc8COt4xtkJDXOb3s6gUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tOB6b9X3;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8085C606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 20:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8085C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tOB6b9X3
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67990a45e02so3558695d50.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 12:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796675706; x=1797280506; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zntmF05Fe1jF1bwi2sDteze8c47EUdDn9S/I/cb36Iw=;
        b=tOB6b9X32tkQxh9SIUz9MNivXyYBxVhgjd6CTbYy59ODUOxaKsDb+C1INVC+PSNJ8j
         +Kay2ATAHh8JlZcqXKPoUO7xk8ffEa049lXQkO4c3W0tJEE8QpMjQcCEKVElUg2oQKDM
         8WU1o73pzKUYR6Y8iv/EB9Y6uyFd0UXcPS8DFTr3ubA6NY73e5CL445vi/OwAkFBrVW0
         P0ic3iaDzYrHnbBll6mH6WqilPvtAtj5rLcU59jO5HSsd9rCZMisiM89kiTbecKZxnY8
         HlWY5LVjYVKcTXi2TUpJ/ZyHcsw6vg3fVU/qQHEf/KoCoq4B2EA2bwQhfBu/1JY0M/8c
         AMuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675706; x=1797280506;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zntmF05Fe1jF1bwi2sDteze8c47EUdDn9S/I/cb36Iw=;
        b=QbfIDrF9DIJwwvW6oTJTgNKZ9Fui/drgzK8QgCYbtFglgerWAsZo4W/Nm0lusWsWfU
         oG+x7NRa00gfNhcGFVHo19wIOfOm4q2Yylq1LGZAyE1hxTOGLTlkeuJraWp3VgJ8Qkgb
         56Nl5lDfBY0LQIMS8VvhQUPcNyfWnL5s5DKKCewAJBeoXVh6VD1AkKLnrHurqEevTCaA
         RpYNOMnHr+boMq3jFtfXG0VWQ6ayodbGf0CfrZLedaQipTt7ksFrfQLQHM+/YN1A61as
         lK4m71babsHrW9djkTFB61nRQqqbsG/zNRwMZ63fAIBvSJo/KYRUQeXQBB/S0F0lW+oK
         ejUg==
X-Forwarded-Encrypted: i=1; AL+hErG6aA/LJTIQvkkm6LkhxVc2zXTBSRiz2f2v5+lhojcMMAYEeaxenLh21ejPKaZG6LRCX+MzZNP/SDNhfHLB@vger.kernel.org
X-Gm-Message-State: AB4q+uEQIdujxFXFCWvRVLZZNvE5ODTmzd1UZnStv8onqNW54mmpZ9l+
	RqHQMc8XG72hFOkF6+ptDC6fgg609pVjWzpvfAdAE8dZFujLzID/tiEtuMw3Y55V8MU=
X-Gm-Gg: AZFdTZdYMtD3ngfI9PXv6moF7r+y8H8Hn1DHPATcWIoCtM1fpFaX/OE/37XtZrTUBV7
	n658rZg0g8Nio62sEQL1Z7O76wPTUrllLeCBawgDRfigL22Es6wEZKAevODOLyWVeCBT3JcJ56U
	NFu4jl9ASPm0RLBs1wPzut7VgLYIxSH7ybcUH5G86ANVPaPdEtPVZm/7I75oTadnAaT+1SN31cK
	YEEFSI6fhdWhzf0iXalK1DeOZOw0k6PKf+Iy7p5rOf3AXSumOBbIMm9qMvej7+wroWKF58whJ3L
	uLyBhHQ3xa6VdvEabGiZjXcTEu2mTEL4XFCYVoL+OMiCaGnKYS8Zp8e/3Y2WDSTJYtFnND+OcEW
	UEZsr/46M1yk96IPM+BtmyEpI5HmvsIDWle8qsktxCpWZz/eUDufC74elw9aBvrsBnv/jXQIrrE
	Vu8WJPfjT0/Dm96Rdofl565cAMSBk+IPxQoG1+G0ZVVxz/+zS05eWrwzlujVKqBrr1FPfEW5WGa
	LMnkGnPw156v7TnoTAy5KChptr62Bl0En60+InvsnyxuvDDkE7cqLX8ZFrU23kxnkgJn+QrCcK9
	piCfD6h98hNabGAU5j1aZjH51TZhksQayNGjkS9lTghYlv7NSD5IaKM8hBN63FpehMw/akU7odx
	A0EHnjtXvexkTbT0xI4B3eecp0zCjIQflgAG0E79CpHV6QSqI28dc6sFjRAa9r9cvpQUTrLSKD2
	5rRUKrqjVveCrNCDd+oDtW
X-Received: by 2002:a05:690e:12c5:b0:677:d023:49e3 with SMTP id 956f58d0204a3-67f72430aa3mr6829447d50.65.1796675706317;
        Mon, 07 Dec 2026 12:35:06 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:e6ca:1dec:7395:65b5? ([2600:1700:6476:1430:e6ca:1dec:7395:65b5])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660869004sm50608897b3.10.2026.12.07.12.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:05 -0800 (PST)
Message-ID: <e8e2a29dbdfd93c7ad01f0ea1fe262567c97a0cd.camel@dubeyko.com>
Subject: Re: [PATCH 0/3] hfs: fix writes to b-tree nodes larger than a page
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Mar Dominguez <mar@talkjune.com>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 12:35:04 -0800
In-Reply-To: <13C30uJftWBGcsLXeedCzRVIfMjV8yaRbGM4@talkjune.com>
References: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
	 <e2914a3111777fbc7cabd6e4aa9ddb68f0418017.camel@dubeyko.com>
	 <13C30uJftWBGcsLXeedCzRVIfMjV8yaRbGM4@talkjune.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 22:22 +0000, Mar Dominguez wrote:
> On Fri, 2026-12-04 at 19:32 +0000, Viacheslav Dubeyko wrote:
> > Please, correct me if I wrong. Have you implemented support of node
> > size bigger than 512 bytes in HFS?
>=20
> No, patch 1 didn't add a new feature.=C2=A0 hfs_btree_open() has accepted
> any power-of-two node size since 2.6.12, and the read and node
> creation
> paths already loop over the pages of a node, so patch 1 only made the
> four write helpers do the same.
>=20
> [...]
> > So, we should support only 512 bytes node size. This a difference
> > between HFS and HFS+. HFS supports only 512 bytes b-tree nodes and
> > nodes share memory page. For the case of HFS+, b-tree node cannot
> > be
> > smaller than 4K, if I remember correctly. I assume that we could
> > have
> > issue in HFS b-tree nodes management code. But node size should be
> > 512
> > bytes always for the case of HFS.
>=20
> Agreed, thanks for the spec references.=C2=A0 I've sent a v2 that replace=
s
> the series with one patch: hfs_btree_open() now rejects any node size
> other than 512 bytes, for both the catalog and the extents tree.=C2=A0
> That
> also closes the out-of-bounds write on crafted images, since a 512-
> byte
> node never crosses a page boundary:
>=20
> https://lore.kernel.org/linux-fsdevel/cqBIXnOxXx3ey7plxkEtHUghzAOub4g70HW=
j@talkjune.com/
>=20
> v2 drops the KUnit patch, since its cases were for nodes larger than
> a
> page.=C2=A0 If you'd like KUnit tests for the write helpers on 512-byte
> nodes, I can send them as a separate patch.
>=20
>=20

I'd like to have the KUnit tests. So, please send the patch.

Thanks,
Slava.

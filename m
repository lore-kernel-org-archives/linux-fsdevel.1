Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285670;
	b=p7Yx3bRtbN7GSqk7bYePZV4ThWBLhr6Y8+rR1LiP6tNqmdz/XJATeB/4A6UCtKd3TudN
	 RCsBBHFtf9jSWwVow/FrEFwtEDwJVxo71C0vaILl2c2jW6N62nQRSZGRWKcIUh80/a/td
	 WLpdHhSt4pRq/3uUWfpNkfZMciSF/LAVz+Ap8ajt8STr2Brp/IN6d+iU7ZPzheKjWI+0I
	 0Hz6ALMJgIPoOPamfsc48n3Xv7WdwciiaU8bj5ITUBH1u8HnV1YVv1vExZUhoaRSrIV+X
	 aoGLu6s7KPMKyQ11gOsgxVe+0jb7a9Iq52gEhZPlUi8Ilqm7pjnE64sUO4cv3QXGe4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285670;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=9F++VptIxHYMYE5LXmBV9HSZK/HWUHfugLLbCg73G1A=;
	b=lhIiRJ3nDWc8ElLj2aL7kcAP9bGIAyHI5AiSO2E9qOwLuaRNOFFbuNaQ3WmXlU0C64l5
	 n1w/DQ3nTmLu1QqTF61vrJTewbc2VncRIRiPomoNqGdZb1jmwwMHA9DJuAmFbv5BjSXBy
	 Cu/jWnFGaxeSX8PtQnGQACu3XmEAH4SYttT0tTNGHneK0Rfw7Lhj4QAgl2PCQLYJlZoBz
	 rLm2vfzCDdhipCzacmckRUKt1Cl/Et38b/iZSv1qAk2wS6KVAei9FKQSgFts2cYLVuk2Y
	 rXPcUe0uzpmiY4gM8J2ON5KkeXH46qd5Rpq/Fx52whRBPusOsbmbiucjaHTOdtfZqpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=MoJYchls;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C77606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 11:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=MoJYchls
DKIM2-Signature:  i=1; m=1; t=1798285667;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:N5JHdZM7zkm97tszBIWWoHQecUNo
   J9COcO/q+aECdQJ/80+v56pk4uceJh6wbzAomWr64AfbLpf0cPr0cdldeJmlv78j/s02szMpv5V
   qeAA+HF+TFXpywppZig3qoLdhH5NmvlfaYLvbVQjYJRGSh5jbvUWdKWu2JNY14vn7ZLH8scij67
   NTtjykiyNRToNRI+iPChGHmPzH66PCsuPqEMsKDDprnrgHMsguEwKLanN1p3HOfvTXluv0oukaL
   jRFbp4tTEUJfpy+QG8HvzDZt6uJGG8E9G/xwf9/35ePzpm9KfkXAqk5iISk9dQ/EE2TsoZ5Q/8n
   2tUNSwpAxZvHfg==;
Message-Instance:  m=1;
 h=sha256:
   p1Klr07W2SkffddQHgCDV5vM6l+cSg6ZcY9F6XGHr+M=:
   GOYyAM/u2D9EHoSjOj1snyvTOR5pMREnTIE6xhQ8Gn8=,
  sha512:
   ypPlMz9K70Z4psr2D5ZvEnifMhNgcptViODgxAo93oMPNs2o7F8vJSr4TEwWBev9Xm26ptrIlR4wnZh3k6BBfQ==:
   ep8WuG3CdVEmWqMj4bOurlrEZkwXT+J+DxTWP5Kkn0b2RDaSaR0WRUluzR0bhTVo5OlvavZuZuMj4fh2D497Cg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798285652; x=1798890452; i=w_armin@gmx.de;
	bh=9F++VptIxHYMYE5LXmBV9HSZK/HWUHfugLLbCg73G1A=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=MoJYchlsYMSrMxiu1kQfuWxshL8KMZRP15fDDEffyzzDigXfbcBxffJ5WGwaMSxF
	 mvwsWql54gAVRGZt5BewTLIc7BGJo/gc2yEFK8ghmKCwAH53AVoDqCHXxC8JpvItv
	 pILhSLOvaxLPnofMGkMBEUvgHiYqykqoTQGQ69zsnVlig9bGfpCGsHb13LDXgwIIT
	 uBsjtDNjDybYlkNEKLMkorWoBhvJ9xVgWCPs+hqlo3c6vPD+CE+2L2Mx01MSXtgGp
	 X+an/A/N5w6CT8SDfdjdu9vHqDDKG5mpwa4QyIDXpeEeI07SWoXRA7Fp0WGMAGJz5
	 OAAUmGtCiGy7VI2fKw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mnps0-1y9JHi2fsI-00mmr7; Sat, 26
 Dec 2026 12:47:32 +0100
Message-ID: <1decc7f4-0cdc-43f9-a9f7-b4a4b73abe71@gmx.de>
Date: Sat, 26 Dec 2026 12:47:29 +0100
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
Subject: Re: [PATCH v2 0/3] fs/nls: clean up and annotate the UTF-16 helpers
To: Mohamed Lamine Karaoui <moharaka@gmail.com>, jack@suse.cz,
 brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com, HsuehBo@126.com,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224072435.2834522-1-moharaka@gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261224072435.2834522-1-moharaka@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:HuHYxBVcFyAMw9Xv7BoTJmhSTg136yrGmXvKvcsfzW79g1jwWtT
 T10Y5FJp5Z3V1x7aI06IWVZnnn2PhhN5+ATSVl8LsOx981bFCTovPNSFyqAmw5BnLDOajyH
 lfMEs6Xe912Clg3g4OdXkK+B68DtnbQhFuib+OvJIzr27s3eI+71q5C5Om6OpFSTBDGWJ0T
 I6nvrtgVaU/mUVlY/bFog==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+5KsvztidJI=;T8SMWuQYbKtjyxHIEWeBBFVvkpT
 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
 iis=

Am 24.12.26 um 08:24 schrieb Mohamed Lamine Karaoui:
> This series cleans up put_utf16() and get_utf16() in fs/nls/nls_base.c.
> It started as a single sparse annotation patch and was split up after
> review of v1:
>=20
>    https://lore.kernel.org/all/20261222134959.2148853-1-moharaka@gmail.c=
om/
>=20
> The review raised two points. First, why the double-underscore byteorder
> macros are used; they date from when put_utf16() was introduced
> (0720a06a7518) and the unprefixed forms are the usual in-kernel names.
> Second, that get_utf16() takes an unsigned and returns unsigned long
> while put_utf16() stores a wchar_t, so the two helpers are not
> symmetric.
>=20
>    1/3 switches to the unprefixed byteorder helpers
>    2/3 adds the __force annotations that silence the remaining sparse
>        warnings in both helpers
>    3/3 makes the get_utf16() argument types mirror put_utf16()
>=20
> Changes since v1:
>    - split the change into three patches, as discussed in the v1 thread
>    - use the unprefixed byteorder helpers (new)
>    - annotate get_utf16() as well as put_utf16() (new)
>    - make the get_utf16() types consistent (new)
>=20
> Note that patch 2/3 overlaps with the get_utf16() annotation Hsueh Bo
> posted earlier:
>=20
>    https://lore.kernel.org/r/20251112083324.60209-1-HsuehBo@126.com
>=20
> If that patch is applied first, I will drop the overlapping hunk and
> rebase.
>=20
> Tested with "make C=3D2 fs/nls/nls_base.o" after each patch; all patches
> produce identical object code.

Reviewed-by: Armin Wolf <W_Armin@gmx.de>

> Mohamed Lamine Karaoui (3):
>    fs/nls: use the unprefixed byteorder helpers in the UTF-16 helpers
>    fs/nls: annotate endianness conversions in the UTF-16 helpers
>    fs/nls: make the get_utf16() types mirror put_utf16()
>=20
>   fs/nls/nls_base.c | 10 +++++-----
>   1 file changed, 5 insertions(+), 5 deletions(-)
>=20


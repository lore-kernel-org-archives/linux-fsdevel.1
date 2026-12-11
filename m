Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976710;
	b=qtGRXG6DMKUoroZLDV/q7BgDy6G0SSzdXZgXQbjpPZj1riDh9livPpLlARbG9A/oQ3dp
	 DR4fZ9mmhOo5n8bMQWdrRL+/i21ql+iHb/6tg9yyiqou/WMLbSUE3onkCtyF2p0txLig9
	 xE7XJ8vUTARWsCYNUgn/iY8Cx+Ug+NNSI//YLTl5wAQ+Rz2SNJR8K4aqSuuaKcyilIZSt
	 k6EqvTuR+mvMCgZHzs9zcp16PKfh/u8oAAVQMV4KPLjf6dSBUevXIPN8JXm3q2PmuQEQp
	 tYY5dJLou3B074WaAHf+PTo3HX7u6dnKY2z71GaZieTGGN8K/AsGMUrz/0ClKJGJdXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ct6ajNJ3CkYmxaiSHv9DqgEfV5a+bayAYDiqNcfjWQE=;
	b=DKVv9D+hYiSnMzFoynw3IOfscX1R4zUknkqD+zogRVjfjsA96tOxLZV2cnnZKjtHr07f
	 dlhPwRml7e0/gBpRuQJcm8DtCmvT823Xcv9ZfzJTd6i5cNMZYnCd0S3PIe6g/++9GX4IW
	 kEGPFX+dTTz1etwzCbab2QhZlUWD6LNi99JKz5WJ+jWCughGI/foxkVW1aFliLAnvz3Nr
	 WNHjFfmjGgp+hJVxzmQ8A10fz4+P7TsycOvAp/f5djJcJLZaVwDXFmFjNOE3QUXVu9ajT
	 t+qo/QVXmIzoPTaRfNP/ETsM/xGYAWXu9YRmvR+/TnbarLTLSbr3Hbu8YhxGWakMxhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gxJrNDBU;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A36606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 08:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gxJrNDBU
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525b413cceso75286266b.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 00:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796976709; x=1797581509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ct6ajNJ3CkYmxaiSHv9DqgEfV5a+bayAYDiqNcfjWQE=;
        b=gxJrNDBUvW4bSRO86hTNi9xI3+7RRSFMfUyszXuyV5U2K8VGhlTCIMp2XFtxmLx7pz
         fwHc9Q4LBDe2mpKRHXzquUwPKwwTHwBSiADlU8gOf4gO0cOQe9ZWj3C9mAQRxUHdTMay
         6JjBGxoELDxL/b+ZXz2EPtwD4/OZSEtBzrED0+GOawMl/A5gA+Bogjp9s68mvXtEpp9D
         yldHpjaows4ySGjwpB8lxTdYX+kDAIrqt89eGT93QJJ0GRkMIBrptu/FrAnubBJ6W8pP
         K9ClsdLiG1wlRXSnUFi1RUwsAq5McuuFpA1Q9MyssDmLvApFSA/qrAS4cdPwOW9M8dOw
         Nd7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976709; x=1797581509;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ct6ajNJ3CkYmxaiSHv9DqgEfV5a+bayAYDiqNcfjWQE=;
        b=OJrsn5yh0SB9cl609+ZoK/MZlZ4GPtMm8xI6l4WfleO3pY6Sk5Qs4TqNAuL3HqLUmB
         X9v8FRx9NFunf/WOGZdten78l0rvxNKBD1wEy7YcJ+IYo3oNNypV6zLuY/xH7EmIrDze
         jE51UZ88ukuv4nGFuXNnIlMkK3P8xNOxdicuaxPtULAEJUb6ZIYHpL0u+nNYIlfCHnOi
         LTXn8kk3XzmQL+HBFPrpVnDVMeTe9CkX+SVYbbS6+IkpMIR1AX+vfG2kUoSD6iCzthol
         fgut8SSexWlqV2vfdbAHtwkJg5bfAcwmPVmNH8S2vDlJav3C1qcW3AmsThTHIiuXpkFY
         /qqQ==
X-Forwarded-Encrypted: i=1; AL+hErFyKuzfoydJHixwRQpt4Rt1uNdDkuvpaJE3QJZixdkpo44eBIDCJmhd3teCfohvYDO4HGjC9NcGKlTDZzoX@vger.kernel.org
X-Gm-Message-State: AB4q+uHA0qWlI27yfpq0W872pehNv7ve+nzvQfEwVefI0+oveiVSSyGz
	dGBJrhT42LRCJ2FoV2N9BCn1KdjJmwphwOaMwxOXlaRxgmWqv3DxD2uMmzzZdBB6xzU=
X-Gm-Gg: AZFdTZdRPSnbO6cUzTg/syCofJlacsYOB0QtxFoV3qaNXqdXH6Z1pBXlA+goYzJzQxo
	+og/8Xy8Hhc1MKhBr1tvrmL8gmq1RQl8fiyDglE+4N0NAmHj90LCo1oJtpQgzNCag70ETorDC77
	X/VsudPjbRuyuCkmtqb/9086Lvup6xupG1gFu8onu19rBDfhQ8cLgn2hkEe0NpAU9l+IcTKqICo
	Cn+18qIbvHEnze74X9j0DSYnUDSu0N0CeH/uVfBwscyrCR0hq4pJRuH+6FLr4az81uQ+kUpLnFF
	SmvPilCNWKVDRMPJZ/JBFIoLFIHhXw8oJxnlujTaDN1RLRNZyUKcOO9oXavFcHNubV6qkwEtbZZ
	qrLGejJPxAaDJGzJtplyiL/0WoLtjw4otWR+iK87r4mrEI8cK4vcD0AN+Q7IkEdZePbwrUudphw
	V4d7OnzOTQWTvqbRJ1U/aB4TtkdUADFlwr2WWXhHdUfdr/DAylixuclzSQLkCEmWxHotK2J3Py/
	4E+kiaTU4bFda5J9KXnulgZQRvf+vov3hxvTFuKrrf76uxK6m41ZG9JJaoWgeqTJi7va/0xfbnb
	mmQTJXlK1vo3zD+KbH3Ddw==
X-Received: by 2002:a17:907:844:b0:c55:8918:ef26 with SMTP id a640c23a62f3a-c55d119f60cmr105457366b.36.1796976708467;
        Fri, 11 Dec 2026 00:11:48 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25501d9sm1153191b3a.40.2026.12.11.00.11.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:11:47 -0800 (PST)
Message-ID: <a7acf7e3-88c0-4a22-88c0-408b7e7ff877@suse.com>
Date: Fri, 11 Dec 2026 18:41:42 +1030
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
Subject: Re: [PATCH v3 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796772463.git.wqu@suse.com>
 <ac77b66a63b26aa60f72ae19f6be463bc5a8c7fb.1796772463.git.wqu@suse.com>
 <axuvXblif-Fyx5-p@infradead.org>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <axuvXblif-Fyx5-p@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/11 18:37, Christoph Hellwig 写道:
> On Wed, Dec 09, 2026 at 10:01:53AM +1030, Qu Wenruo wrote:
>> - Always bounce direct reads for inodes with data csum
>>    Unlike the XFS lazy bounce, we can not afford a false alert to
>>    persistently increase the error counter.
> 
> So don't increment those counters or print the messages if you know
> this is an unbounce read?

That includes the buffered read.

I don't want to make the simple data checksum to be unnecessarily 
complex, especially the performance penalty is acceptable to me.

Thanks,
Qu

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239839;
	b=IE7LFo73F5BMMiMUUX0DfiyNOh1cX9pWdYwzBPFxMc6e+fby8Yxi9TvezKeOe5/q9aF0
	 J53TZQaFA8QvjOeRoLliwFqeyA3Da2Fw034n6OkmKzFrgWMUng/xDecxt2Mav2UXE5qRg
	 T1+j4+ID+RE+ea2BTdj3CJPa0n4TBZOOM7qtRR9i2JPsT2oRFBQKlrfvWBbvoYP2S0KeG
	 mlgRjc3akxmn3fb8jKtX7LbXsJhmhDUxRMvwO8dmK3jD2v+Yk3IVr32ZD003ByG9n7HCL
	 0eWRW8kR8xF2QXMLIkyGbj0h0ZnmEi6zYnRzTAk0kPSvqlnLrNIZqP3cPLULft5BCig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/8tWSGrA266pncu+835ERi48mMRMw78lcj0ojrcaop8=;
	b=FbI6emYtqoizWweHOb/hnO4DZO883b4QaU2IOlbLVu0mPsxLKXmYGrMpY+aFLvReO2I7
	 0Wu09tSJ9IM6rcx3UDdVsmFgi0L41LxLSoLQljwLg5+9lgVCu+Pm3xFuwqlsw5NE4Yd29
	 j1nHkOiEqvNreaSAN4qUtjyBpgcyfqEyi3Kd2lDQrs3ef/H66VhoS/Bf7AkYmUhixM6gm
	 wMP5l4yBlPKKKMgtWXWhpbQpBeuHxH4eMmu85PfXE3nBaWgoaYFVEdDYKYI5DHeT7tf6g
	 KY/wGJEe1NIUv6iT+CMg6z/QUBo+NsFztM2ppu7uc+nKJj9u2ecPvC5Bk4jfgVmpEFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gbLaoDuR;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B705606BF53
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 09:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B705606BF53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gbLaoDuR
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso4071565a12.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 01:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797239836; x=1797844636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8tWSGrA266pncu+835ERi48mMRMw78lcj0ojrcaop8=;
        b=gbLaoDuRkl1C6owJ1CpKkQXHS98Ncl/HNO/pHeZ7GHK6ft5dALxfj2L50RxkO510ED
         Bs438dUTiaXhCYNlAS0C8y/a5bPq/RC5LoM2PC+Vw0uQhcrY2l+qLzgeOHO+ebS916Mn
         v4Rk51smp4hMhdWKgpe+IlJT03qvUJ3XcSmhVH6Ku8LRUun6q03HVNawbNP/cPiKNDUb
         xsHuIw1TaB4GqRZo4DIddV/JkHh4T/Q9NQt12HU2X83TpuiWrLQv5nHI/yPUFmYzT8Di
         qqvgOfFQ3mZ9EcCCTsq1RnQrQS4zvPdExcT3JYxVILnUDfBkzmNXjmt3kqHr2r5kvkWS
         voCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239836; x=1797844636;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8tWSGrA266pncu+835ERi48mMRMw78lcj0ojrcaop8=;
        b=umrvXaOf6WbV6GOowmTCtqkwVoYKlVUkDzbmmppZIn1WdBQw38U25HlCt4tTvLQJcv
         2PllJ1QOhySEux6djlPWqzp2CPBSB74TQ9DbeY/dOaGPKWO9akx7HDbhjVVIASktUcxJ
         DP8832e9XacAfYGNLyPXZJcTmcfHacVFWpCjsu/zfm6TMvCWjxkEhP4f8XkbD3VCK++B
         VdmAMLsDXXZkorVpYhvtTa/J8LspBid5ZKMOh6bdG/iLRKGkl1Dz2KQnELg4myMzIRmK
         FUIqj7OnnkMEUglJomcEknWYQOpINqibVx330SQKfd/N5wGu8jLTQqfa4N9LDr1WFEqK
         FtMQ==
X-Forwarded-Encrypted: i=1; AL+hErE4eMx5pNAWoSR6VM/uS66Y489784gvCSYRI42Chr3b7nt0fm1zEDh4UdfbIOJNCf8IiT+r4dy640W5CnBC@vger.kernel.org
X-Gm-Message-State: AB4q+uGVpcWeX4V3/o0ABMnBUDlyYUfply08IWPUdpoIrcNLVr5bPSAy
	4llczeE+Qc8O+LfmEIc5bCe9kXzz8zbg3GFY6OR3qBm9FaYXccicIxyCiBWl6nZjjKd04WqhgPD
	9NFZ5m5f4Tw==
X-Gm-Gg: AZFdTZe0XQ/xbH/fCdUgRB/8ksYBSOy4usOn4hB+mlvTIMlSkKpn1kF0cs+/brbPPrT
	a3xidK2pSh5NNnyfmWdHN3K3Gbt/s5j1Uiw5HADu3ZqmUjTOh+ICOeLxjVDFSwxtxLlxI6V1XQU
	zOZvI2j0uLOXCtzxYyN/3SWN9SgYJc1y0AsREnFk/Mtk4apnQNCWDDjIsbulWiK5SvvkdaLdaDk
	F03nRrE09xG+mkdK2K40f94Gnff09zW/up1TkXZVnqj8g27p1iMoKZVb3CphecEpgLYBtYJ6oo2
	KMqP6E81D5NtH8fp2CgwrmEy5cTlmGLc4cLyMMXntNe/oc7bwljlTZtvyyQgv2+Z0k0LKljFQMO
	4NBwYFpYZeEuw1Urs0yRdwqlebTiMt7JjuDoAdCPL64Dggvva/KIGC4R981iNewzVV4q9qD5F3I
	v06Eg8FdAWSfGAH0oPg1KjwEeAbQimE1uf2SOF6ebQ51nF93binoiyPJQO4PqZrlP0MSj3pd8fl
	iZbtnUNUZsJkVZnNO7FLKcZvT2XvK1okXnoaz4yFc/yTesT0QH3OQ86wZd9+E1AdAr7iR3tB1XS
	xRq0VIiNh/H7xFypbgW88yWXG2UYxx59X9I9LrJA0Rg=
X-Received: by 2002:a05:6402:2355:b0:6ac:73f8:2e4f with SMTP id 4fb4d7f45d1cf-6c6fa6d0217mr207636a12.29.1797239836453;
        Mon, 14 Dec 2026 01:17:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff558sm3078964b3a.4.2026.12.14.01.17.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:17:15 -0800 (PST)
Message-ID: <282670c6-5dff-4766-b8bf-fca3b064f0b2@suse.com>
Date: Mon, 14 Dec 2026 19:47:10 +1030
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
Subject: Re: [PATCH v4 1/2] iomap: don't rely on bi_vcnt when copying back
 bounced reads
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796980162.git.wqu@suse.com>
 <9eb539b16166a7d18f4cf1e4bc282a7fa3deb564.1796980162.git.wqu@suse.com>
 <ax-u1Jj5uPnElfiU@infradead.org>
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
In-Reply-To: <ax-u1Jj5uPnElfiU@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/14 19:24, Christoph Hellwig 写道:
> Looks good:
> 
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> 
> But you forgot to include the iomap maintainer,

Not sure if nowadays maintainers are still happy seeing patches CCed to 
them, especially considering how many LLM generated ones are already 
CCing maintainers.

> and this probably should
> be a separate series / individual patch given that noting in your patch
> 2 relies on it.

Right, the two patches can be merged separately. The btrfs one doesn't 
really rely on it. It's just exposed during development.

Thanks,
Qu

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526502;
	b=jsV3AnX3o2g60quOeAx5otDC2aOmrBRm4J/mQNaxOVKLqEDS4DLXErnekHvVfun7kS4J
	 rxSNGFQteiQHttydiZ6ntond9eBJ4ofO7QEBRb2+8Fj3RzMd238l+XWB3Pk1haLDO+pxn
	 wy+sLprxm0OE0QP0qraUuNsZ8+ON1wJXprC3nKF1BDZkqOKvAd/SbPIP/HUtKtMKfer+b
	 CJvy+MG+4cmmRkDteq0zSAdXgbYWVE9PrgPrLBWdSLl8u3K/26BFjSjTbtJm7yJaqTPav
	 +bT6x9oiO6/ZkZO12i9B49ou9e22JdQfiS5Nw54KU+D6g+pTmyxdlf8OsW9CA92BQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rsSzvXNDs/rpTfgI69EC3I6gZwxFc6nko8IVsRizKkU=;
	b=ow6Y5H7y3JnzasbOMKwM8Npn3q+JMriV/rCjlRx0/V7knQd+e9GvZ8IcxoB3XVKPdb+C
	 OdfhKVsNcFBa+zcP7JhbJug8UCwQtYTdZYQPST1osvIk7WXgCO8KA3GRNOOMsUah5H/JC
	 RnNpdTBYluVrhLdRrSFPlm8pO5MRexkkLlTh/w5AkBs8ouvilL4jgz6k4NEMIA7MubDD6
	 wvARNQm+ZxR9QISeYfIn886VaMlVXgnfd/mz46IGH1uryzrVCu1P5f8UGESkgfUUdApUv
	 09qKQ0FvAOOZ4qtI34KpTyH5ZYVw7B/+wyoDWxNpbzpxjTWhy9i3U8Rv4CPJW7vrn7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Hm/s3IrC";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20258606A32E
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 16:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20258606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Hm/s3IrC
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-702fd86d674so848816eaf.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 08:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797526500; x=1798131300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rsSzvXNDs/rpTfgI69EC3I6gZwxFc6nko8IVsRizKkU=;
        b=Hm/s3IrC2Nz/S2reFk2wODwQEp7Kfijbe0fuv2UCgjzj2+Ezu1QQGugcLXPvTUzzrq
         GEhTIR2IHVunHIsBJcqmOa13IKXczN5HKQ2Y1+iDPgUKW7s8tsk9qfd9XPCP0X51RJub
         C0lSyVj2c5geMH5gtPekY/P2zt0l8t9UM2SFqSmJzUAxf4k1xn3oauUBLGfBFP37vanf
         p1C/SsFslqcrCUg6xTOO1DI+fBVZFY4hBm6pLoHjlc8xGDOlDzNRqT+suyNMDFmm+HUI
         NVxU8lZz3nSOTeTefmC4F0pFFAqysXUaMYA8OI75Zpa9xie0AhLknMjmo8ndeE7JKU0U
         RmDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526500; x=1798131300;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsSzvXNDs/rpTfgI69EC3I6gZwxFc6nko8IVsRizKkU=;
        b=jShkAgG4E1RDdHsrIPhs/KT7SoncoWRsR8bT2sHOXPCKmOjAyoazHa3KCWsDrWGeTV
         fB+pISzwwNozFVD/+4IQrHO/LtQSJksG29dcC0DpR1RJUqGYdc31ZHKYGhXsPW72F6ou
         iPCOzjYHaIUGA+VI9tELCn64n5y3b/M+Kv42CDdlUufv7C7hoVOd6wL8J/i98GomjsBB
         o6MUc6Ov4orfOXceK1bnjjGT4mNdLjEqYb1DBiTbfTYr8oTe4h4lXIk/nZG8aNwhSagy
         IIJbr4Ltg46ApL7Rjvk2vkeWe42s6jalmGUIhXJKCMxudown/vQXQbW03ugB26q2lsmr
         lieQ==
X-Gm-Message-State: AB4q+uEXGxhaoXlRE18ZoEk+/3rtMVirY0J2nIoflHi8a8EGn5mYnc3q
	nIvruRbp2jPwsA/Vp566loIIEkLeNWfMTa3ChBHeh1hUaV8rxp9gO9g6vNUVqciJ4Gi8iTcmIuK
	fhDgOIw4=
X-Gm-Gg: AZFdTZczmGbar6MBuUqRXzCOjYfD74ILOvriNcypG7N5wRLiWU+3cjtJmTm022hobhe
	aqdCysh6yzy3G48m3sbcgPbM2ElCOofCmVns9/62PERI8Snowg7BIliWvx5v9JIUQHA8F3g5qhj
	FXZgqpL30go/Cw1ssvxIPcE9Tn/sgU9lGp3M7Xt03a4qsdPNh+CACB9kgHoZbS2fonH8LNJeRd0
	nzCmyK1WQulwRsfssBCsSwwcvePR3Pf5Q0uu+sXD/gcg9JDOfXCn6yPAFIBOI+W1jn59T18Invx
	5nLVylX12CxalwGFuzEnUYGRtStk2ysc+gk+87dxBo9DC3VD1WxtcGl41XbCaiPL28DNoxnbtDY
	QjX/bU+f0p5OqxZkQMs4UgO/wUGJFoAxJYRYlaKhA+yb3Tit5bYUYUhY83xbsp3ZsoeGJvxOCic
	Fzdrf9vHu5BmPdtCJtYhcSWc08IhK2RCafLhsH7r/f8F/736xfnUH8O4R52C9spdFyFpFPHfGjB
	RuOhy7zxJxIrNro/EJf9R3RqYrgI/oKqPPt3dEE+Ajio39h6RQwlhkiEQIRI0R6Xt+Exaxwdu+J
	ZPdDjCBvSZnGDYHBd6GmLLyhiGiYZ3dE0ol+9/1J7r2toQlMbRovopef89T1RXkq7rdWw+xagwH
	fPNUh4tuUWR+OqzE++ue4uatBfeXi7MotlQfqtTD9ISvECwuFked3AVIJ3/62y2N8HJDq
X-Received: by 2002:a05:6820:c8c:b0:71b:7bb4:bb70 with SMTP id 006d021491bc7-725e1d8d798mr1665743eaf.68.1797526500043;
        Thu, 17 Dec 2026 08:55:00 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71df9eb97b4sm8343916eaf.0.2026.12.17.08.54.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 08:54:59 -0800 (PST)
Message-ID: <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
Date: Thu, 17 Dec 2026 09:54:58 -0700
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
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Jan Kara <jack@suse.cz>, Matteo Croce <technoboy85@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>,
 Paul Eggert <eggert@cs.ucla.edu>, Benjamin LaHaise <bcrl@kvack.org>,
 linux-aio@kvack.org, io-uring@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <20261216165236.49641-1-technoboy85@gmail.com>
 <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 9:49 AM, Jan Kara wrote:
> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
>> rw_verify_area() fails with -EINVAL any read or write where
>> pos + count would exceed LLONG_MAX, even when pos itself is valid.
>> Such a request should not fail: a read should return the bytes that
>> are there up to the maximum offset, or 0 at end of file, and a write
>> should write what fits and return a short count.
>>
>> This breaks ordinary programs that read a file up to an end at or near
>> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
>> the last block, where it should get a short read, and cat fails where
>> it should get end of file:
>>
>>   $ truncate -s $((2**63 - 1)) hugefile
>>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
>>   dd: error reading 'hugefile': Invalid argument
>>   1+0 records in
>>   1+0 records out
>>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
>>
>>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
>>   cat: -: Invalid argument
> 
> Err, guys, is there a *real* usecase for this? It's hard to imagine some
> application just for fun accesses a file close to 2^64 boundary, has larger
> length and expects things to work... I understand that theoretically things
> should be working like what you write but IMHO it complicates the code for
> no practical benefit and only opens avenue for bugs where the shortening
> will surprise some other code in the kernel.

Agree, I feel the same way. If we could fold it in with existing checks
it'd be a lot better too, if it needs to happen. Also not convinced
that's the case.

-- 
Jens Axboe

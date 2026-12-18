Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604918;
	b=Y8I8ax1aVhaZXTiQ4kemdB4tDQHfPHIqB24RnaieR1ZZp5aAvdpCdSlj0wkcT/0uKYa7
	 vhRIxFgL5lnZUHf3qfg+uUyEYp0HbeIMxBTztC6jFvOsqWzImSUWbXvXe+5MeZp/QgsxX
	 gvdZymrslDMHCwcldduTOBMY39vVTIQWg68JcLitRfqY6JtMofELWUAwz4NFfzf8MibrS
	 qKuTTYEQKwOcSLFL7Vl9xFnbhuWkNIFIzjBB916euoarnTGsHGY10koLOkKZaX0+ezIcb
	 MmRtucVVNOkay6DQOSQ+9RqGDbNkECB0qKK7eCGlFRTuYfGA/dfw2f/zuQXUmJro9Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604918;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=OFQ/8uIBoH43r2TGwtcX8VV86kCMELho+ihua1ZT7hE=;
	b=AfLT8yAwpvsodD33mtcdroZi4lMdi5E+Z9e57pUel0pEKJ/GtFJNJKKp4CMDofuy4dPF
	 hPHaiKgQzJwVEW5Eq2xjtTelts9g8OmVdjXOJN4QM11ee8qXUx/f5i7XFGssLpsiiCz3t
	 z+F5A/1Q1Zjxqk+c/hTqEVaw1WFmwTbjx7jA3uVV7ese7dpfKp+3IWHEN3WUDwyRBZny/
	 0rhGU2PU4zEcWzxbNlbpfQG4BF3Be8rkEA4B2sK8tUXIBEilHRP/o7GPAa8IpYv49rgi7
	 fDjSQbbmib2NkwPvrcK14frM2hM1VKPEOHCpAnPYP2+ySwkEudM41FjzcKdxeNm4O8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=SDcRIuch;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03B7606A32D;
	Fri, 18 Dec 2026 14:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03B7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=SDcRIuch
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 1499440663
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797604917; bh=OFQ/8uIBoH43r2TGwtcX8VV86kCMELho+ihua1ZT7hE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=SDcRIuchiLF/LO13ZrgF7//qfH+/xaLCbZJRzzZ+EhfnM4gwL8x0ECBXc4eyYKhoV
	 1xrwu2OInXuo7l0sHdkuhJCRjwMByaJmCfBW8t4LsUnj5KsFBJehQEIA3qkZSgt9ve
	 VWzqVBuxw6GyDeclwqBbsuvEhCH3Sfa6pHPMY1CeSNh+waaAGCZlo+CH40IW4s8zkt
	 RT6svckX4t1FW93X8Tts7sPwCZ7jwDTamnw3cfBZ1BKz1mEfU0ehKBTGiLAjR0Johv
	 EkIFddplFU89iUuizHTDEEidCpVkyKzb0av2g++bVGF5OPwbAGP4cMJe9oRYJOnSdN
	 OMtuL3XW7EniA==
Received: from localhost (unknown [67.162.132.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 1499440663;
	Fri, 18 Dec 2026 14:41:57 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Daniel <florindanielflorin2020@gmail.com>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org,
 linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects
 CommitLimit
In-Reply-To: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
Date: Fri, 18 Dec 2026 07:41:56 -0700
Message-ID: <87y09mmz0r.fsf@trenco.lwn.net>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Daniel <florindanielflorin2020@gmail.com> writes:

> The /proc/meminfo guide gives administrators only the ratio formula
> for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ratio,
> so that formula yields just the size of swap.
>
> Document how vm_commit_limit() adds the fixed allowance to total swap
> and compare both settings on the same system.
>
> I reviewed this change. I found the issue, drafted the
> patch and commit message, and checked the example.
> Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")

You did not provide a Signed-off-by line, though.

jon

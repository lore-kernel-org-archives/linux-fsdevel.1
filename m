Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.75.121.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615711;
	b=MURc55E/FLIinSZSegsrzr3Yy5roL9jhTnpG3yAA24nzGTQK0Lq0QFGGrigEAPcPzTk1
	 wDUHDp+TLQzmSVHpR8n2Ko3L6eip9/53dnnYyg+oqhDxiz2k359BRmyq3LEpJxAXWIDot
	 NUn2WXA6BPJC6mUombcYp0iL5rKoHQc5ZL2WSPEHjSzEiYaobE2HGEFvJQoga16ahzZVj
	 z7XfEvet10Cty6qnjcQC3jlOmN5xy5Ipm0EZgcf/505C7i/81yyB6s26K4utMBDsQpVOk
	 XYc5cYwpLioasDna5a2NrOXnY/AKVhXj4o01qZINglaIQqNALxWx+RgA2drl1yxZ+BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615711;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Date:MIME-Version:Subject:To:
	 Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rosieuXHEi/1LEo6dC5F/1miCR8hgiuOTM0mEEo3uhY=;
	b=dGX9ITc7Z3x3yI+r4DqlTySL6Q0a5DGkb7UY2/DqkmoyJ4FBiF8qraAXRR9weGQShra3
	 /ss4W+/KjIE8Nk3bZA+xcdTmE5qpusbqOFm59ncKWVNXYVqVz/8XaCQwOiRsLBbmyEgal
	 Tm0D8hgEIZPQyVUbLlMP6WJ83pfdB16uec0FhSdb6RJaVrQGYZ7whaHpFbgzUoQWeQjA3
	 bpbJqGAlVDrFeXqdJ1vRpwmTzcKMGX0aZDHceYtFDfP/48JB0flQGq7PvplLqa0joXAXS
	 G/PqhfG0oOyA7AIA4eINd/IMPsIgpdEezZ5LuTiPHcX455p6jbVChuZxBrZHtTJhd6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fmap.me;
	spf=pass smtp.mailfrom=fmap.me;
	dkim=pass header.d=fmap.me header.i=@fmap.me header.a=rsa-sha256 header.s=mail header.b=jj6xV6xJ;
	arc=none smtp.remote-ip=51.75.121.85
Received: from fmap.me (fmap.me [51.75.121.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F6E606A682
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 07:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F6E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fmap.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fmap.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fmap.me header.i=@fmap.me header.a=rsa-sha256 header.s=mail header.b=jj6xV6xJ
Message-ID: <d6f6618c-42e6-4976-8366-2ce111166cf1@fmap.me>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fmap.me; s=mail;
	t=1798615703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rosieuXHEi/1LEo6dC5F/1miCR8hgiuOTM0mEEo3uhY=;
	b=jj6xV6xJExfNvpHdz0HWMmi3DZX3AGzf+1BStT6ENq3qMQCasM+vJP0EpGZxu2+tvVYiLT
	WhgU7SmMTbs+1pQtbntSYE65j/Askao3P20YVDqE6rnxcHDh8jzyrBp9r2CLKKaz+iEbZr
	H4o4cwAZV4gYmg/vmkLM7Vkn3grMuag=
Date: Wed, 30 Dec 2026 14:28:18 +0700
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [fuse-devel] Debugging a stale kernel cache during file growth
To: dorian hoevelmannn <dori.hoevel@gmail.com>, miklos@szeredi.hu,
 willy@infradead.org
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, amir73il@gmail.com, shawnq1@163.com
References: <CANNEG3VfEAuGDUk=pqWjLKSGfieTr-WV+G6L48F4FsZ_B7-B9g@mail.gmail.com>
Content-Language: en-US
From: Nikolay Amiantov <ab@fmap.me>
In-Reply-To: <CANNEG3VfEAuGDUk=pqWjLKSGfieTr-WV+G6L48F4FsZ_B7-B9g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/27/26 01:26, dorian hoevelmannn wrote:
> The change in fs/fuse is close to Nikolay's patch from April.

For what it's worth, my quick update. We can indeed also reproduce this 
issue with mmap→fstat (https://github.com/abbradar/fuse_growtest). I 
have an LLM-generated fix for that, but I didn't yet wrap my head around 
it — I need more time to build an understanding of how the kernel page 
cache works. I'm all for pushing partial fixes that at least cover `read`s.

Nikolay.


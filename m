Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431325;
	b=Dy3WR6x7gQGVWRL/C1jdqII+/Kw0oDGVl0UqEp4kUuhmwHvLY1aNJH66yfFwFnBK1/6S
	 Bm6nKshL/CBghiBlMlA9Ng3lDOyMs8qse9ppamV7Gans/cF0G6n1AB48xJrkFvNYm6qcj
	 wex2MLPkYOTy07oR29xKAS5XFxB/Q+soquRLC80slDbN3roNHX8oySESsPzJhAsrjGCRt
	 +CgKGDiuJ2I+Bt9cc4GgKWxyRqgDcYeot8cfi3z6jLjokfmpGflCZdlF71H5FJ19NOZlD
	 3jCIPlYKZonajZpTXWBa3zG0mrkDA3NzQNbLKyipHZxHL0SreyV2uY9v+rBe4yyBAcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
	b=nbrGRdsbPHlOd2XsAlBal61kYkE4HKSJJmaw5P+w4net4Frt5Vf4iIOdB88v5KM+IMVa
	 CbO+RA5Cltd/Zh5HcEOMux6GNanMynDUl6AcuKfDlUKJGJM6anSvBt/5a8iTw/FFL0HsW
	 dxBWNZ76GqHPt30pw7G23tCpPj/HyIy8rg8RULChCZkke1+Amg/XsPENRsCILcPuh0uYl
	 BLHXFdMqTIhuPg2knCMi1PO/WRUOiUd/KSxtGLxgVJ4j/KVjqC+MG4iRdFaYa5ySgEtbB
	 u5LhVGSLXV6NbE2UFUsyeloSXZ19mVU0Rw8HvYUm+W82zQTB8RPxgQ30yY7UWa/BLhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4dEffjL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC96606A321
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 14:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC96606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4dEffjL
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3084267eec.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 06:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431325; cv=none;
        d=google.com; s=arc-20260327;
        b=G09bIHGh9bJyL1LACtwdyEvIDBtibuWljB2KIo8QwAvYvjmRA56LQB0XHQ56tR9TA0
         yh3A9MHvPQAg3C6nh+n+FQJ3ScgDkvatA+ym/gOFruKbfMibBowUyaL0l3ZnDkIKR7is
         bTzBiuHI9xgyaqj5E2PhnW/kQFfsE0HUfEBV/RMh/aeO9rt9xceGbcsu/2Nbn3+BSDXS
         N3zldU0UqAkk73bPIHa4yzpJk20I5sB7EO2gzPeMHYd1PEqZnLBASToJ7Riu8qtyk0En
         KW05UBr8F6bRXgIkzjfs4u1CCdnVFZdr2/J0GYPEbvbD1IpPrmX7Wrm3lgzFLedi6gN/
         /XYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        fh=TJa9Zwb5/725zZJWW1itm2/6ltFeFhe1hdceUc3MBQI=;
        b=oieuSif4p5nUDkGFMxxUW+Yr9+yqT79U2yJNNkzkAdixP5HYhpbWQAOaeIfYgzjkgI
         dVOASyaMWCnui7V4a9oR6WMsnIB+vLOf0Cmb9NerUAZi8C527HmO8L81kBR12yA7WI6C
         0fHEYzd1yvKoPK//2AUDIsA/D2L66ulSm/30anUHg0WQ3Ujfiv7y+BUReFyJSXSIVeaE
         hz9GN/2ntRIY5p/NTZOtXp8YLE6y1YOCBztg//fhWRakwYcLeVLIm1/Q1ON1B8pOj4KO
         jfjFRtphOmCW/9c8F8/hwUZ8h7DkfxfJmXsoehncQCnPYScI3xyZqNuJjLyYWrubpiZn
         A20Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431325; x=1798036125; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        b=W4dEffjLjec0CBlk5MA05MCdSbY9lxNeEWk6l13QveSFF7WNTBxo/WN3pUXbbhTSfq
         kl+f/o3/jYJekgiDrFnIZG1smPiO/ZUaCLOQbDCzja8+AlygIke50yCpEu+po0Y4crzR
         U+pKIzIxD/HMM87Gimaf1jRomrcxNAYMid9T5vabhI/3w4cnvYN/ds+w+nd2KYUv9UhY
         1yv4zl1yylibeau8OJp24sldVBne9yf5spLSwled0T9qEGS0/YYbRNz8y9x7Or3U4ym1
         bTU/pRlvNXxlbDbjqrIyseE4g78t+p7rqrr56sJCAN8kcHpA/JdmyZTZUCSmdBxpbOHj
         Jhfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431325; x=1798036125;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        b=xdgGmsPn1rwA+2nkvW7afsINwjpK4jvFmY5QzRfrTtasCWv7S5M+WSTQJkUAQ06RYb
         gfhrXf7+ffYmh1azdsMk/m8C6SziPnJgkNQnUuMq9kvdBlTs5IuCMHnwldZ3RkpTyF99
         oHPxjBDGtFWv52tWks8OZLKIQwo2I8RU7KeiHDIIRZxbLGcnZ6USUmdHzJHOnjpebqQZ
         MUD9uVixBGKQbWa4u1X90T8Ttz00la2bho9VOUyq8rp+qUrm/13bm4aGtq8kQDOSHPad
         fub9q90KIxyBOhjqO47pMJ0zyDM/oD5/zjd0dzkbT+5QN0uzPfnhBnEAe9mNWQXfaiDt
         RljA==
X-Forwarded-Encrypted: i=1; AL+hErG0Xaj0GIVUdj4DpScUqO9jrJY+Ggl6pC1G+/70odCH6tB8jVM9I5iAK98Nk3sykPgVb5ekSy+Q2AEup48G@vger.kernel.org
X-Gm-Message-State: AB4q+uE9esZgpjdoFY4PVu82bTgzkq4QJs6PcrQMFZrI06G0d1Z9YvnA
	58DjZ3rDqjMAqFlLTCmcETTekRvuN86sFZ79U9ZADcCUK6RFj3v/4lZAvMz+k5MDQ/bKX67s7R5
	H7/5FzO2jw2Wtkp7BpvQZw1LmwXIVAXI=
X-Gm-Gg: AZFdTZc4wTBBi+JhEav+zffIvA/9EPkTCa1VRfugkKdticq5PkWTXn6ZsVqpUOxt95V
	8QYQZR/UqnVqMhrhU/hoAtP9BSNEODZm5UgmzuWwN5kBHSbummg7EmWumkhLjKsOi1qYGcwDzKi
	KIqxCTH93YbXEKQm6sm3VnjqzMfho3Y4Tz0KQD10EOZkOtw14YmW0XOJjW007B0QgfrJkgKC8t0
	qo5DpPlxCQ+PRYcKhKHhRoW28Y2+OF9rmvx3B6pKcJCbKUbB5QbBClWPMEgUnavWTF90n+yBfZI
	uBTLj2wrBaNst+XB6Dl9zCmVOJCgcbcxJKDJum/tujI5TgTSCWeX7+bgcQ6hwnEaj8iOOVwLjnA
	dwpKEClImBhNmb5UXXF5IRoMiSuoGQ0sCR2I1L+O2tlM9NsC05ypriFNY9Q==
X-Received: by 2002:a05:7300:2201:b0:38a:4b1b:1b3 with SMTP id
 5a478bee46e88-38a542fb013mr4543872eec.20.1797431324593; Wed, 16 Dec 2026
 06:28:44 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213062917.1520799-2-oss.patchbox@gmail.com> <5e28ef30-c8e9-4e86-be0a-910c7a4179a2@kylinos.cn>
In-Reply-To: <5e28ef30-c8e9-4e86-be0a-910c7a4179a2@kylinos.cn>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Wed, 16 Dec 2026 09:28:33 -0500
X-Gm-Features: Aa3M54qH5NAIwpxXdKIJtKianOcK-bQT7h1TLYBIxgJFgeFRfr0mZ22FUKnSZe4
Message-ID: <CAGG=RgCvT=xNPQKvJ3voWStxpRY8USx2Y0iZB4azRoJYfTguMw@mail.gmail.com>
Subject: Re: [PATCH] virtiofs: flush the done works again after resetting the device
To: Li Wang <liwang@kylinos.cn>
Cc: German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 06:01, Li Wang <liwang@kylinos.cn> wrote:
>
> So I suggest rephrasing this to: between the end of drain and reset,
> the device can still raise interrupts for completed requests and queue
> done_work again.

Thank you for the review. I will send a v2 incorporating your suggestion.

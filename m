Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821227;
	b=4BtrIEK/R9sZuT1VyutvcNRiYTK2isbX2aCb9UWYXNryNfBhh59x/o0ywq0ha5EYY8vs
	 wFu7lr1ZAKS2doLEg2pcFalCPi2owvZaNjCBph1R3vnZJ5+qFIrpf07c58KyP3+HpQJ9C
	 HmnlXRDrX3A3mQ1UNqURw25SOuyyZC2HLggjy3hVU4B8UDMbgdy8/1QqsQ5h8d3xhSWST
	 jkvnfkX/Kjq9ku1jPZBeP91/HUHQ+wNr/GyyXmuUjImSrSk90XpMo767cLzGH64BbR35O
	 ggLLPOdT1hsmqNHykXKs/7dFX//fEtCp8csyc/z51v64M8ZDw9jWt7e6L/0Q+HPTEmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
	b=343PS62qVCa3x2MoxufNLfvlBP5eciWMfnGvdFAYHEVi6ch2vRPV6YtZic4NeMYpthHO
	 FgJzWeajzYE4NRKMu3LWnH7y3DxOYAJzWTP5EHYAMVnlc7PpRwnXUAoyInJx8N2fv1vj9
	 n58BdNULAitKK3eVahJZAPBAP/qceo221+JnrodCgll/SukHezwrd7nWpWTGHah3ped4J
	 gKbo8rGGag6Nd186mWrEHFJ00Y/fbT+mppG3cWRi+vPUt+fl1MTlCaqI3UXfOoD5K2s4X
	 1x2HdUpgzSFHxIXPKGX9qxSzifsG1pAX0bZi/FOJQ5a8PZqzg+0u/7E91STo2vNLglA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=hryopZIj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B70D606A334
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 13:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B70D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=hryopZIj
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-53664b4860bso8309361cf.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 05:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821225; cv=none;
        d=google.com; s=arc-20260327;
        b=l5r9NOws4nqRReIgFakT9sma72lf10On2/KuwAcxS7jOqSErzxlJBOuyYUpxFJ6ewC
         4UL3mUvzRShMj3M6UZ1V3vq0sjfkWWIT9f3ygX90SppUt9RtVEOpa2EZA99AuNCcBZk4
         43PTSzEr8t41QWAbtmU6wyH7tGZzoZ2ydRRlYnbKDpUpbtCQo0+pQZSPBOiNVwJUfyPX
         RtYu0SGsnPrLUCkzklm8IfO5vuRxPoUGFkwd5NUgDfSZwZm+Xt0G9majH6lr4pnhPIIJ
         w4u0JWnNh79I1Q08ZuNTBnsR3EJaLOH8hFVOZ5RMViMeyVNOSBtCbAh5hpTJKPx17+W9
         fZGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        fh=2BtkE8mUwYRHvtjBJ0BPgc0Sx2IDWHRkYAPgYF2MQpM=;
        b=X6pAC1tCxeaLT2l1kdaITqV2j0wmyWexkRsu+2R+SUaoLQPFk87wL+jX6ZlMzFIa9n
         UhAQRYue/JOA0uJgX1uBBU2FCgStki2bnxbDyKZneuKTeBChA5oYRAxXgIPsQ05meQGH
         zTJ4ZCWamyIXCnCndCjRDjqdIib9Sy7k5FMf6GHTpoBKGMBQ8siKsLLqFD99sXc8talr
         lAbV8W1GfWK3VCTgHCOsw7/d+Iqt5PS+ICjk7bQ85ztKjIbvOsHa6KHGIZRSsSatiY11
         cL5OVE4Iq2A9up2+NSoHccGSZEBVmHKra8RUhQapz5nWceM91OIkS7WqIEtHecZLJwZu
         vjnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796821225; x=1797426025; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        b=hryopZIjnOYIo9a4UvNbUI9DORzHeciymOA2o+ZyFrIRaJXp0BK4xGhnTXVoULhB0x
         BuDmmEXm42ZPWoSVcyZa+RnWU9kZqaLwyAdguFVTcjLnhv3/MgIvkjnMMiPN75LJSNXu
         4PqnTVBNhn6/I2XQOVYQUaM6p8SErYW8Z54NQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821225; x=1797426025;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        b=iIX7X5gkrcRw7LxxH66+N2rPJR3CVIJB/SmBIcsSfqChJLqXEKJQbGoDbmHC4qjHn0
         //70fhmienwXB625JjqhpMf/ALkdAD/GI9oyZUjjs3ceNN1AN3kdA6DXUJ8gctPGaJWv
         OKNQrOQ1KRQWso9Zvv5RiiYZ39J77IOXKFrSv/UXs4I6JxLF0gG9VTkIaz3xu/ypH53h
         Mrof2UL1ek4kx2pM6vddspS51ZSwih9ZAqhp0T40I+3pHEKyDbXiHqEZxYVj+dPWKvSu
         kvj8GCVk4zAcDVDOGKOkOzcCORkaT0m/NhKBrUhb6dFirVSsN9PtwxivIWn5/jF0Uu7m
         oAWw==
X-Forwarded-Encrypted: i=1; AL+hErFjGXsdmd59gtjUUnlK5TOdNjjZpaJrEKUgpgkq1bse628Z3IVUceLQRjp1545jxjxRvrjYLmeAX0Rmi9P/@vger.kernel.org
X-Gm-Message-State: APuU4Z+zTIXLXt4MGFZ5zY+NjF7dxKAFwkZ0BhatKO2wSo4j2HlGn3v9
	gGBW/z3JvqO9IZutyEeQ5rWna782dirz13xzkl45DwmEjboddAmZxLbjmZKgtfe1vfHJDJgXHrn
	wl7Y3odVxDm4OzOhqaGlaOBq4gNUP7ThnPPY1MXuCPw==
X-Gm-Gg: AZFdTZekkq3l3YVtXYiooZhrxndmTjskhXHoHZU6fXCyVpZ9bF/rjNX2woiPcMkxgrV
	wkatLM+2R/n5D9u8ARz/YvGuCZm6sy2zYgMmpAPZGiYJfii6IPW0SkKQjLbEIflTK3YFAOKHXyE
	ShY3f+DEs+TluHDboz6R2FEtzqWmuMhONy5yQKIBHaTM0nMbv28Whz8g51yyXiLPRUVKwwPw2Eq
	wXn2Gs7iYUCsqx+bmecdOf6bABE4pqufODYKo08p0qdsuOJhRtt1b0ynQ3VySMkjWpE3b6diGjA
	aX5pTCTEcvo1T7qPSG19o3xx6EFprlFO0SN5IpJj21+D+os0QwakrD31kjn6G/VmXTllD/CW9FD
	I6s5NeI/ThuVgl3OgfSJEKHRM05oNlrnYZUzqaG8L59YVXHMzVbtLw/DORT1BlTnhPOa9IrmEx/
	1xfK3nvhlW0g4gr30+
X-Received: by 2002:a05:622a:1cc8:b0:55d:3648:a107 with SMTP id
 d75a77b69052e-55e7da59fffmr31507781cf.38.1796821225442; Wed, 09 Dec 2026
 05:00:25 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev>
In-Reply-To: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 14:00:13 +0100
X-Gm-Features: Aa3M54rI0Z05spZtEyShBU6fxTZeH3d3-wD_e3z_ooyJJGZ0ucTO0V7Rw6XHcRA
Message-ID: <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
Subject: Re: [PATCH 0/2] fuse: fix data loss when writeback races a
 write-through extending write
To: david@exe.dev
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Joanne Koong <joannelkoong@gmail.com>, Shuah Khan <shuah@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 27 Nov 2026 at 05:09, David Crawshaw via B4 Relay
<devnull+david.exe.dev@kernel.org> wrote:
>
> Since v6.17 commit ef7e7cbb323f "fuse: use iomap for writeback",
> a write-through pwrite() that extends a file inside the folio
> holding EOF can return success and lose its data. This happens
> when that folio is dirty and writeback of it starts while the
> FUSE_WRITE is in flight.
>
> The mechanism is that fuse_perform_write() unlocks the folio before
> sending the request and only updates i_size after the reply, and
> iomap_writeback_handle_eof() zeroes the folio beyond the old i_size.
>
> Patch 1 keeps a folio that straddles i_size locked over the request
> when the write extends the file within it, and updates i_size before
> the folios are unlocked, like iomap_write_iter() does.

Please see possible deadlock scenario spotted by sashiko:

https://sashiko.dev/#/patchset/20261127-b4-fuse-wt-eof-v1-0-e055e2af652d%40exe.dev

Thanks,
Miklos

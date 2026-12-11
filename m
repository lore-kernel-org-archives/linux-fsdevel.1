Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990035;
	b=I7W1C9pGUSyes4hwdQKsOMAR+CMd5q34VMMlF0usNNHS4MU1rXvXgrVXbdWMDVMapAna
	 1GDOOJSEJJJdTnI4/LUzGwhbdoM9+tY0ENasDnMxR9sMdQVPYdP7JkeD0ANPOK/OnX6AB
	 u7/3q159AC17+I91MPEOxjAsBGQadahCG8mJqLO4JbmBKgIv9O0SJzEFO8ZpbefWZjMvf
	 0O9a+1JVOGQB3BOaaayAxeNYEXup0RdgREuIWt3lDi7Q4eYpnN9wVM172YSdNwWDKPaHC
	 t5sZabDr3rHkPWl4We3o4UPao3rDYG/ypOixOKnkMOToZdiL42XkLLtXV90o2s4qXbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=LxYBf748rptkuIZ2uxQyDqofigu2YwgARxnUfYUnyd8=;
	b=FT9svhbZWly4Xq1sSe/hbVjr3fQ/WDwX50FJEsPJnKJDTyrn2ed/XY/l9igfignCWx6v
	 XWyaActj+DmmKKx3KXe9TwnF70WMj7OBKT8g0idUYbNw/XgZ8vPr9ETy37ZezHs0M2MQL
	 fh6gABECPx8zBV3ya4ZkpkTaUUQAAB/d+MLgYKDf7VdSwLdmcoNRDj30IWVKShO3o+Ker
	 mvRhhNgclVWanKjJsm/fWQc7sng8jpRn67ACwQ+sypXVdu6Zn9n/Uu63mXKxhiFaf1Iqz
	 93Q1/amHdCrm6zqGUtXlzDq1g2pTu0odwgJLj6Uvk4U3pxpSasLdOm55VtbjjpYVJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NCXXlQV8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF13606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NCXXlQV8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so3540845e9.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 03:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796990033; x=1797594833; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LxYBf748rptkuIZ2uxQyDqofigu2YwgARxnUfYUnyd8=;
        b=NCXXlQV8zHswyFGzE73Ed6cW2C+dZWoYdGRakDQVq20TBoQ+KtSxugtSqitPwDyvLS
         4lrORTJSWnmANaqpzM1e6jPM2UqjT6crnj45+vqEgwmIvi3FDn129SSnTRHJu6oCSQWO
         v+3wzlVSHk2Lmqw+ZIdInnOy3v2DcKBAOiIv30K758NXzNy2lv8/KKlnGBuwExAWKe8y
         HGbSypsBMeJFndmLVHShHDyF/pkyplYAzmvwRjfr6BeRtMfKDboVOQwmc46pLfq0JVGB
         pIpo1xBuHdZgvikR2PN5S6Rzolg7LdhCxp3zggev08Qh57ruxlXN1poLvtf9DJbhFolx
         yXKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990033; x=1797594833;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxYBf748rptkuIZ2uxQyDqofigu2YwgARxnUfYUnyd8=;
        b=joxooM7jYUk9XSS9fcnq27s0FjdE4OmCcNn3l/nFfxef09Nie/KsXAjrNnS74hUgrw
         IZ0lXpn3zdRpEOPWBr+C35FO13XHhYjb6oq6v/PNDm96Q3Xg3kF1gQXtreKr1N/sVi0F
         ruXCdI8uNCX45AFhALwoujQ6D/9finWfO7pnXrMgOAbmmP3Zt19Zt0r3ttm48+Vb0iK3
         ivZZqh9B32cNBIpGpEyWN+NQTxtA5sVym4Luerb5dvIdY0EeckpCrL8NtDo1EmxLOBpO
         6W1YXXoYa/arrKf3GZZcXgQCNrmuZjBUEn8EgFOzfbh7Zq0Ex4nshE6SeUiacPYkNA+I
         nKNw==
X-Gm-Message-State: APuU4Z8L8kXQJt7JrxshkDLXsosZNISwy+HYm8oWle7dRzIBuCawv0ef
	RhYsisYb1VYlZj/5SBLC/8o9lC2/UhnelrUInGkPS4H0xqJ7ZYTfI27X1JK4pXSpiRiC
X-Gm-Gg: AZFdTZc3wFfHgkMIC1SCz3WaJpdhERyA7SpoBehVavk9LneaD/CJTK9XfIVznW0m2ZE
	ZthROpFKJ4iQXn4TAXbBuSFO1Qtr0L151R6TA2u6l/qK+LEuRy73APCN4HdFZIyOspOpcqSJFp7
	km+wnQAcx5a5qFkEQNi5qN9axopAC0n7tkJrzwn9U8iV9UTDqP+d2hX4pd1Ut12zUI+DbryZFXl
	Lpv/Sg/DSjQi9s8+he1deu3sx2xRGMG0sYkiHgFusi16Eyc/cWYFrM9LkcEUuP6IqJX3bGHFm+6
	7UWKQuStaA4g8hYT75YWYzw61YOWxMfEHagItxEKKGn864SKzvcVqIqT+13ey4xLm4aw/HgTd65
	7gflBZC1vuah11sItiB1F9PcFOy5bBNwZ9a+muo5EupfCpDwoE8ivj+F6UJDCrbSMUHVQwMvZ4W
	ca76Q9WydrGD9uMlcjZdFLTZaJk3BNkNZwGabstzGMsVRYqkcvcmNBaV4i1onAJte63N0Ee2skg
	5BwuE/ebkOyqpE0/x3P285pkKs7K2k9+vRLB/q5Uf3NOz4dETH9bhzoJeLB7/a0UpPva/+IrA8b
	0TqB0a3Di7Gnw9vxydLSPyu1Oi4NGJqteKvXrYEqFBJ+OqNMSQOZdpsU5eaAGfg=
X-Received: by 2002:a05:600c:8519:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bc27a543f3mr44974785e9.35.1796990033205;
        Fri, 11 Dec 2026 03:53:53 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm34623955e9.1.2026.12.11.03.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:53:52 -0800 (PST)
Message-ID: <0492a03b09ed36e72adf5978df65a41ba47a3682.camel@amutable.com>
Subject: Re: [PATCH 0/2] pidfs: Add assertions about historical versions of
 struct pidfd_info
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Thomas =?ISO-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>, Alexander
 Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan
 Kara	 <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Emanuele
 Rocca	 <emanuele.rocca@arm.com>
Date: Fri, 11 Dec 2026 12:53:51 +0100
In-Reply-To: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
References: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 23:28 +0100, Thomas Wei=C3=9Fschuh wrote:
> The compatibility machinery around struct pidfd_info only allow the
> addition of new fields at the end of the struct. Any changes in the
> middle of the struct will result in garbage data in the fields after
> the change.=C2=A0 Currently this is not enforced in code.
>=20
> The invariant was broken before in commit 701f7f4fbabb ("pidfds: add
> coredump_code field to pidfd_info"), breaking the supported_mask
> field.
>=20
> Add more assertions which will catch such modifications.

Hi Thomas,

>=20
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

An entire series LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> Thomas Wei=C3=9Fschuh (2):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pidfs: Move the struct pidfd_info assertio=
n to the toplevel
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pidfs: Add assertions about historical ver=
sions of struct
> pidfd_info
>=20
> =C2=A0fs/pidfs.c | 8 ++++++--
> =C2=A01 file changed, 6 insertions(+), 2 deletions(-)
> ---
> base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
> change-id: 20261210-pidfd_info-assert-5e43af07e620
>=20
> Best regards,
> --=C2=A0=20
> Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

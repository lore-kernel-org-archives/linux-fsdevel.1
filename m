Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204195;
	b=llOHhfNOEZlaJ9EAlDvunCSvPxy5bpuBGyP05QUBiyjhV6ZpEOTeH6qkcHbs2JmDEc8x
	 K3LXnLj6lF4qCGN7jhV21nDYiGAyu4JGUXG3b/5YkTpua52yer4azlErJwHVXeWnQOHDU
	 1ZksNY4Pg2C2l/8iMacOG7E9oApIupgT6/doN9TyGojJpHVdyoMzS3IYpk7UM8EUkZ9HJ
	 3TiS8rjOrOa4lA1YeDgn5wSZhcUJU6mVfL/U2+RuUKB4cXsRbeqXbwTyNmotb+wH1n5/A
	 9YHVOemVT06HcmMq8oelk/c3Ul0gNXBVm1EZrT2Ezil4/w0TbaWefoG8PGmEhlFpdEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zpMskU9XrOhUkHfrKRVBjQiXnHG8YLD5Oei+tu1DySs=;
	b=TdFdOzK/gCY/WmBUU0W79B8BBZ3Ij0esPW/t7s3veM6pH0ipJizJH4MdohsBQJr45Xe8
	 YNqbdvzu+3fern29m+RlYSq5pqwXFuhossW+KcRKd+TP0zQT6eJNsA8ENcZGVnOzX9Cyt
	 TKo7iBX5IstsIIJN9jNGHFGWiFuYkPLqPmyQsWF5i3ZBoT1BsMQJGiKkfUikSdnK7ohcN
	 M1Y2bG0FhIyxXJtDMss9DPYdnwq5pNSfoSkhH/NDyWNf+QjNVdtrINr+gxcfye4jzaj4A
	 wo4Fe4q1ZPS5cQ3U/hFWno8lr51gRlM9k0UiOKVI5wG8nXJr+GQUmmKomY72yzgB0yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BQuw1yDZ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D4D606A322
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 09:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BQuw1yDZ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso112919455e9.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 01:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796204193; x=1796808993; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zpMskU9XrOhUkHfrKRVBjQiXnHG8YLD5Oei+tu1DySs=;
        b=BQuw1yDZvae4OO8fPXfimAoS3R7CbH80yyGpnoKWTnjxr/eOeIXnhXRK9nFNOGDDOa
         BpyET7hzbgx3lQgSdfCPyeA3MIzTSwFTAGiSMniGnhUk5jjVBIgzoI1eamEU/PimvyE+
         uaHeyjiV2IHd7BK3kX/95bIMuVWth0LPyl4kYr+XPrgkSUTke/il1S1zuHt4II7PoCg6
         zzxyN0nGjTp7VZFKBENQxiKz0UtAMmrrs8LdoD8ciUEhwp5Uyd3g0EFQd/jrVD/svwoD
         p/vIUAdhD7AslUmZONh7YZPHH9k3aoPhFFK4Xm2w3J+wv69na/GskHnopUBY2Nq1CBGa
         pinA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204193; x=1796808993;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpMskU9XrOhUkHfrKRVBjQiXnHG8YLD5Oei+tu1DySs=;
        b=C8OwAWmdSGAxJhjZQSN7aJ276Djzc4AK3mvN+0jwQXY4r25JGAtYltV/++Ponnxjmh
         2SU/YbeXxOpEZyj7bDQyrrp+cAjt5clj0YVBXOp5oaUf2Vawgk8O7vNxZCjAj+g8q31L
         fh15wO92don4kFcg3wgQ2XeTWjdVKR+DZEoZKM9kj43sxMP1LTAxTU4oAqrUWbf81+k9
         K9vCAAoHlnPUjyNZ04aHqdm8TNhe+t/HZXh3c/uchVgx7M2zgPfooHPr+rZMFPoCvvR3
         MPVKNfx91n9F6ymuILPce/jd3Euy0iHV39E/c4wn7Gb1PYyli3ewTU9E6nNLii8Qt6ed
         xsMw==
X-Forwarded-Encrypted: i=1; AL+hErHrQVffCzHz8a6I9PRoljkRbeapO+VMTgGMykOs6RQpNivnPwJQCYW+HmH1Y0hfUiu65cQaWECzE5PTy/G5@vger.kernel.org
X-Gm-Message-State: APuU4Z++edMUdwfSMrecb1wJ72hBlPEM9Mtsw1Ull8J9lCIrHS1QVIgp
	e6lVaM/+xmoVmPPntxSXr8oyGdYaa1N4HEyorL9jsAMVtdSHNWzUksIM4vqbwiyvt4FG
X-Gm-Gg: AZFdTZfRZf7GS7ybAccpK9Zl4dzSLkgKmKns6o45LMr0yPvjvZ+OfQz2fjYQWEvcxEj
	nJXQ+QhJmZypf3u7Mx6aV8B9FzuwrV8EGP6rL3TaoVJI+y3XkW2rMkS4eP8bATKwNogMDeEVRjQ
	50W8oe4TyM2H/l1bJ0OX8FV29JWl/asRylcXO7LBBMYNmoKuf8hDGD8M92FlFkG4wzu9qMT7ZuS
	Y5mLTFCarsdYsihb9m92mMUCYEP+fg2y8FXqsXaRBvjsRAtFKWKrIMmhhD92CWHm95iA88wyAKf
	pKKcN4cQV+7MUhGEeNO6RN0HHb9vCTb/gkAhWGqpU8dM5HBtC6v6CcTn042ke2M3wkexQeRePZ0
	jot4DwaDB3lwzjT5Tkw7YgOOoycDdaPANya/KtMccDMWrE0YfuRQrzJBzZV8LHJV/lhJb8vYB++
	kUwuslk/afKav1Ur9JfbVR0VawhyxaHWYetTr3rqnlVwHy7wXwXazuOxZg5hTISAvbgUTS0owfM
	DLuFZj2Or2OUfikT4nhlFRoB7EBgpbEMNWDypId+J4ZiHS3M/Al1wbfU/zll8Uut8447C+glByM
	MoWBRDyB274HdA2/za6XzCjpAiDXE6NzGDTPLgvUKnFCN+2ebO5Jo3W/Eey5xyiESQ==
X-Received: by 2002:a05:600c:45d4:b0:4bb:6994:abf0 with SMTP id 5b1f17b1804b1-4bb88817d91mr818411555e9.23.1796204192297;
        Wed, 02 Dec 2026 01:36:32 -0800 (PST)
Received: from [10.0.0.233] (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm52020106f8f.54.2026.12.02.01.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:36:31 -0800 (PST)
Message-ID: <bba1b9f6b74f08c6f68e8b617a8a759e6810a04e.camel@amutable.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: extend the namespaces entry
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov	
 <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Date: Wed, 02 Dec 2026 10:36:30 +0100
In-Reply-To: <20261202-work-maintainers-namespaces-v1-2-2844db1bc43b@kernel.org>
References: 
	<20261202-work-maintainers-namespaces-v1-0-2844db1bc43b@kernel.org>
	 <20261202-work-maintainers-namespaces-v1-2-2844db1bc43b@kernel.org>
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

On Wed, 2026-12-02 at 10:20 +0100, Christian Brauner wrote:
> We've covered all of the namespace infrastructure over the last
> couple
> of years via namespace-<release>.* trees. I usually get all patches
> but
> some I get forwarded by Andrew or someone else. Add all the missing
> pieces. The include/linux/*_namespace.h glob also picks up the time
> and
> cgroup namespace headers. Their implementations stay with their
> respective subsystems.

Dear friends,

>=20
> While at it, add Alex as a reviewer. He's been working and reviewing
> in
> this area for quite a bit and decided to help out. Make sure that
> fsdevel is Cced on namespace patches as well. We by far have the most
> overlap with this stuff.

Thank you for your trust, Christian. ;)

I'm very happy to help reviewing stuff, especially taking into account
how much more submissions we have these days.

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

>=20
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> =C2=A0MAINTAINERS | 23 ++++++++++++++++++++++-
> =C2=A01 file changed, 22 insertions(+), 1 deletion(-)
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ca6d3e9846a6..7ac6f8b878b7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19253,10 +19253,31 @@
> F:	drivers/net/ethernet/myricom/myri10ge/
> =C2=A0NAMESPACES:
> =C2=A0M:	Christian Brauner <christian@brauner.io>
> =C2=A0R:	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
> +R:	Alexander Mikhalitsyn <alexander@mihalicyn.com>
> =C2=A0L:	linux-kernel@vger.kernel.org
> +L:	linux-fsdevel@vger.kernel.org
> =C2=A0S:	Maintained
> -F:	kernel/pid_namespace.c
> +F:	fs/*namespace.c
> +F:	fs/nsfs.c
> +F:	fs/proc/namespaces.c
> +F:	include/linux/*_namespace.h
> +F:	include/linux/ns/
> +F:	include/linux/ns_common.h
> +F:	include/linux/nsfs.h
> +F:	include/linux/nsproxy.h
> +F:	include/linux/nstree.h
> +F:	include/linux/proc_ns.h
> +F:	include/uapi/linux/nsfs.h
> +F:	ipc/namespace.c
> +F:	kernel/*_namespace.c
> +F:	kernel/nscommon.c
> +F:	kernel/nsproxy.c
> +F:	kernel/nstree.c
> +F:	kernel/ucount.c
> +F:	kernel/utsname.c
> =C2=A0F:	rust/kernel/pid_namespace.rs
> +F:	tools/testing/selftests/filesystems/nsfs/
> +F:	tools/testing/selftests/namespaces/
> =C2=A0F:	tools/testing/selftests/pid_namespace/
> =C2=A0
> =C2=A0NAND FLASH SUBSYSTEM

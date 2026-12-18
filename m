Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596149;
	b=WsVTuAr6fnLmriZ1W+sR37ikKzK0qPJGgU99RrYZMiceHG1vO1MijjcjxKXoE2McmJpR
	 G84jhQWvRs7HfWeEmpbYu8r896GBn315tnemgTufUAPCePy52jRvo4aFS9I8kXhAYai9x
	 a/yDK3yoAtPcnWSk6CMTHK8V653oMcW05w9Ne+lFOCetSPlDKE6ls7GLrW4rQWgtDkqZV
	 A5W5k/EfQXG37pKwMHGrr+nYamVMZCpT1iLWihi2RTe6IXXRjEEoNHWeKLbg2ZwwwzXGm
	 cRtk3c6q20J1OF8gS8HBjhVR+piNfarNvJ4MuYdp0nq3KUAIzu0dnsGs1TJPy1EUMKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
	b=FlUDPulD17euhjdreqq2+wCcdZ8iM8ApFqcy2h6WoaZbUsLgxnY1Ru88ppqXP0TDj1zl
	 xWQZP53ukjysqvWtLxcfX/x28NqJI8Jv3fn+uKgOC6eqqagwXkt8r5gs+o6+A915WqAg2
	 DL1XzMjgMmE8g6Ry+eUC6tj08eiyuVvpGCuljuQI9QhGEYhkYhz5ARodGLuIvZ8C1dxZ1
	 kUZotSZoAgnnwEKaw3zHdEyM8BNYLsAHHUS1XEfCfxGBIRuoVIGIZGQCkNXwaCSL00KlV
	 v01PVsuE8h45mA0MOgYgzQAff+H4zrvVvE9Mm7g1NK428j7LJRakegXclPeda41CYtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pddO9SgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F078606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 12:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F078606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pddO9SgK
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so976729241.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 04:15:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797596147; cv=none;
        d=google.com; s=arc-20260327;
        b=f/Mcg/4T1pOBJmG57djDImZ1RSLOZqjCHHabjVelRKcS1nhb4B7ojyLP7YmvY2E4L+
         nwKnHHOX8KEXhX+7O7S3xphq6o5p+2ijJlEBPeCtE1tlkSUpWZ6+wCYN9QLEV59AX5h2
         9Pvqnjuu2katiuCMkJaRBWlKdWkblOD8iHpXKexSryNJ0sQQ7/xTJiVX1/R7d7Lqek9L
         fZ+Ocw8yiL8j3+uSTSMQux5ilwcEZW+40WOWntsAHxT9779IJPzHHxgQqXu5ZREZPcGS
         xdfnHLC+edqT/AogE20Qyl2PUf9NfWWJv/Mn77ZLL9H41c4d7lepxeIkbf3vlNPsLUgY
         Osng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
        fh=UzD4jyN0a7vgLLF+8yU/FmnQWWNLLjOMfoLlfTiuHNg=;
        b=DFF9liU3HZ9qkbrh5oWFnailhtcMv9AWHRUyGoiZd0apNgFtZpHpDomQ1bMzUY1voU
         JsDe9zbVu9GfpwaleS3ADYBT5Iwkr4fzNx/YjHmntiwJxEtThOdtvoUGc0J1Gqz16em7
         7h04Ke/FPv/v6Np6j8J3QTwYJmeN7PLWEbMX0+bPK67IX2FGthD1/7KW5u5xGNpCoDEz
         wFT4Z1KdbWgvR885nnrbt+4j1CjLEyHna01asR7kx2TVoyb1nIKP228WmpGhCY9xzYSe
         xU73iLrVnYr8+1Ex8cF6fyMh1HQHpu8RU0Rv0mLEtX5UDJwkzidhAMcCh/JIdUXBqZxt
         jPKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596147; x=1798200947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
        b=pddO9SgKSErX12NDoMtopGQAPLLY3NOCYaDzLtd4kz0OI2CbGwjWIYoFgKOFZBAYJB
         xlvk241CmNfDPBZKwd52ns+uZEDTcuoLyvNR7FCihT25L7K4fO7qBXsp06j+eSFtVilC
         vWY72M+1T7Urb5DGioNSlSFmnW8OT+kn62xXMRV+WbxGXkaMQApuebOUba4lmL7m7+Jv
         gfIsj035ejoDD1AAeb+uJ951pVcnPNqPMvAH3UCfVfjg8W1Hxw09hEaODFzyIYZl3k7Y
         uUM5KubFwCYhJ1GEMk8+I+oLd9M5Z/RzKTuB5nZCS1ejAyG61yEErzWCpDKTwkNVeuer
         K1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596147; x=1798200947;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
        b=lLq7iF0mIuL3+pB4TEg3RqxjTjIAlJ8+RQetCyHuaWg62r4MqQSY75/QSUiTqyS0qv
         T9bEvgIKVibfuDJUIZPCK5533ssOp4+0qpTVFyzx0+9WrZuG3p/nEKHPzavjBanu2CW1
         jODe5QJQpy7yHrCH8SL3LJwkPoIw8oATQfWzLuuYlE2U6amAqR97PeCSIGee2YjbMFwH
         WP/E/FI5lnjmN4N1adC2NqMwbQjCuwjY2AxM4fVDF9r8N09Q4eE+7hwa7wtJhH2rMC88
         xyjB/6CPYHmzoeH4U0RsVEVaT7XLJPdOeH48kCjebXswWL1Be4ShHecGr3YTld5S1flR
         ocSQ==
X-Forwarded-Encrypted: i=1; AL+hErG63Z2QoxmJFT0x7DOBDxcNrugXhkfSLQsGqoF9zH1+tyZzAyVMnM3UuyatSxz4+InizceRD6OvMOCO9wlq@vger.kernel.org
X-Gm-Message-State: AB4q+uFzkd2AYhriTCH0djt4Ke8sq6+h+TK+hvZcbqtNTFXmOxDnZwND
	Tqu5j4p+cOSwrG8osrAkaCVDh+FUqeeS2yhmWv89W8JgnhfTJR89lyefNujd1+IUomRWCUwBThE
	AzAwosJWPCyQe3JUONbB3YHtLkvOJqbM9mWS8IrVVrw==
X-Gm-Gg: AZFdTZeBlWvPxhErp/Qevyt8j7NweXrnQ5gnXctVbvd2xTAbq0+Jccp7QfuKrH9V3MN
	CXJRIC8HNTixNu9i4mGFcfQr1v868DxLmeVxzWX+h3fygeJMTTB52PUvPt5L3yWwGQB2e7+7a65
	8smCg890IgZ51DM1Vof04QISahhwbNQ4GJ76kuXJM7OU0Y8jdW8TUdWh+vEHeBmrlRyMi58pA3L
	teCD3/Xk4Rgo7EDrparFxkdfoLQ0umRRjEfaTbHORdyTb3uYil+s/oRu6EF8IFpyXIJrlkP5gLD
	JN4ck2VwDTqUBQifG4i65mwDCsMyM/TZmoFKdGoLVYFTuL3wEThCPYsCzx8aEwcWXowACPLgpCv
	7XZv6LYbDF4+XLkjMYk0UE47vgdOFGqn4MwO7ZFbdJB4bCW82iZNeDXqdtxGrSim+hdtj9qJanf
	ZJXbVSILUYyl3Bi1M=
X-Received: by 2002:a05:6102:2d09:b0:7dd:7bb0:7e01 with SMTP id
 ada2fe7eead31-7dd7d0fb7b4mr646457137.23.1797596146923; Fri, 18 Dec 2026
 04:15:46 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
In-Reply-To: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 14:15:34 +0200
X-Gm-Features: Aa3M54oJg4DqyIoNqRvQ7lSm1sDh1gSw-VumPfkemdByKIYQXqKPufON1S1V-_8
Message-ID: <CAO=70tTbK2ygoshBUHwyKgTWosdvgdmw4jPsNuzO5Nh+wuosnA@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: "corbet@lwn.net" <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: virtualtable email: whatmanhere@gmail.com (main for github)
https://github.com/virtualtable

=C3=8En vin., 18 dec. 2026 la 14:09, Daniel
<florindanielflorin2020@gmail.com> a scris:
>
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
> ---
> The arithmetic was checked against mm/util.c and fs/proc/meminfo.c
> for 4, 16 and 64 KiB pages. No documentation build, runtime test or
> checkpatch.pl run was performed.
>
>  Documentation/filesystems/proc.rst | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
>
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1219,23 +1219,27 @@ WritebackTmp
>                Always zero. Previously memory used by FUSE for temporary
>                writeback buffers.
>  CommitLimit
> -              Based on the overcommit ratio ('vm.overcommit_ratio'),
> -              this is the total amount of  memory currently available to
> -              be allocated on the system. This limit is only adhered to
> -              if strict overcommit accounting is enabled (mode 2 in
> -              'vm.overcommit_memory').
> +              The system-wide limit on committed address space. The kern=
el
> +              enforces this limit only in strict overcommit mode
> +              (``vm.overcommit_memory`` set to 2).
>
> -              The CommitLimit is calculated with the following formula::
> +              When ``vm.overcommit_kbytes`` is zero, the kernel uses
> +              ``vm.overcommit_ratio`` to calculate the limit in pages::
>
>                  CommitLimit =3D ([total RAM pages] - [total huge TLB pag=
es]) *
>                                 overcommit_ratio / 100 + [total swap page=
s]
>
> -              For example, on a system with 1G of physical RAM and 7G
> -              of swap with a `vm.overcommit_ratio` of 30 it would
> -              yield a CommitLimit of 7.3G.
> +              A nonzero ``vm.overcommit_kbytes`` replaces the percentage=
 of
> +              RAM with a fixed amount in KiB. The kernel rounds this amo=
unt
> +              down to whole pages before adding the total swap space.
> +
> +              For example, take a system with 8 GiB of RAM (including 2 =
GiB
> +              allocated to HugeTLB) and 1 GiB of swap. With
> +              ``vm.overcommit_ratio`` set to 50, the limit is 4 GiB.
> +              Setting ``vm.overcommit_kbytes`` to 2097152 (2 GiB) change=
s
> +              the limit to 3 GiB.
>
> -              For more details, see the memory overcommit documentation
> -              in mm/overcommit-accounting.
> +              See Documentation/mm/overcommit-accounting.rst.
>  Committed_AS
>                The amount of memory presently allocated on the system.
>                The committed memory is a sum of all of the memory which
>
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

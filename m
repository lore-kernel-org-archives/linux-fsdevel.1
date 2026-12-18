Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620224;
	b=I86Eb6rREbvV3H1r8jTOw/nEtlu8ODVRJKr3Z+NNTJHxpi3FpwPe79tlkZv1wXvB9Ymp
	 7BtWTTFFcVU+Kxj+F+0CF2oqapBkfCNh6os6zO4b5YIHmtRHQoqjAa2Jfok4qyrZPA/iG
	 FSWEoNqueRsnLIDFK7DuNlhw3qoyW4k2kJruF65nZZ/7PseRm6JLeXQnSXvoBj5s+egVk
	 G8i6/5Y1mmse2CgZYLnj8qIstBkOj/38BQRbFRK7arX6C/k/vHqhLBj9SnMMWFabA5nPp
	 P+wnmp8XihasdXDODNyfd8fwU1ftYNw6JgTyNi85eao59y+3EhApz5j+Cfn5ntS3z0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
	b=5Hmh4xLJgYiNz150Vfra/rFbDBpSfJSNvMP68yse40Yq/dDshakM+g0EyVVkL/PwrxEo
	 2Q80edMCY1B++DTmUqaP6w2ob9xLg3EUxohLMz0m/A/lMUJgBL8azEOHwfbYOT8XHy+OD
	 UjKKKX4k60RRCM9W5rP5TDU0Y3nInoFQj0fUh9ZbmqHThoHBOrZQ5K/baA1a3MM1jzfoI
	 Ljc65CjeqWvp7cBRtFM+GOS0NNMqOcyE0GJVFS6x1Wt7H4GE1FIDDLm/ZzYznserO9TE2
	 xTZq960SiEZtiGyJRpgLtkmmDSyNTjxf+Znq4DHcnbGwOL9M6evBvraWeUy/bcZs0cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGv5K9xC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D81D606A698
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D81D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGv5K9xC
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a103509210so436806241.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:57:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620220; cv=none;
        d=google.com; s=arc-20260327;
        b=j7YCNvsI3i6Nuni+EPt67GcpqGRtpXHRxO9nDUYcbjlloawCKvIUI8rRZgsGzKXZZm
         4Rki21who23dua/+4Juh+VKzp7+DcaEpLCgNL8cx91RQR2xql5688ryeO7a0NhkzsfrS
         u+An01dwGmev8hyhcHo4ucOFOh+fbviByr6Coea2yY6m5SE/Z+GdNmJKTeI0TDRoAX6w
         hSjeQudLqPPLpHdt/HePO3hjGgJ2+ZJNe33nLdkSPtaXlOixa79i2eaZ2gCtmVoQQmAW
         K40Oh0h+PFWzJEExqRo8FEeiU2bqsz8Zk6pgiYJvTMEYo4Npqc0jMyPrJDSeHdgbCaZo
         9VHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
        fh=G+tP88Oy2LQ7tcZ1Wc+dleUv7OIM0YyWGg2dJ94lqRY=;
        b=X4mVJClIHUvXXyYkqyQ/rrYKA8k5+yQJxgjP5xEDqCQ33YsDctXd/mD/I4rpRAOWR+
         A9r73Qxg4rAFIwN7Z398Sl/uyhQw5ylIkmC0viOBM3YUZDdKR22Fk4E+ELDad9benVNx
         fJBFWZ4avMY5Ajfu4IKVU6d++tmmcsWneczDSL/nrQwEQ4itSvz75m0v8A+WrLJiB8YU
         HPkDsirxrVthbMzxQSjS2y81C3nc+R7U78k0TGT682C9x5x6EgtEseCy+RMRUOnkcW69
         TgMyuXCCz9Qp0wmqSb1KDbJJ3c8+9go/xnvOOuN9MFPMt5Guv2/2r71uvnh6iSmtWgfP
         jT9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620220; x=1798225020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
        b=CGv5K9xCxACcIhAQfuoqi37WNvyi1uybmceIJonkGBWHUmZnnDj27iL/5uym5Xat+1
         wi1AuRuq1Jm7jE1iBRCFSMdx8vmAM8ts4wPHSYODR+R7FcVC7xWYUnRAxYp4UXATrG9L
         hqOT6yWrgBgdn6nTlURiZMd0IDlryYqmvLObEPhtnY+Ddc7FAEeK2yd5lr5s4ypDRd+s
         6z5R81tNnc0wBquuzJrN0e6T1sO1UVIfSla591SewBL/vyyavA51h+xq129jp4ar+UQ3
         SB559KmKq6MsRPNgMi+L3AJVXsOYCP6DpTsUwojwVRiU/nWKSiB9G3tNfQ6YsESUvLRF
         kghg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620220; x=1798225020;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
        b=RCpFwekxpUeydTPk4N3ITH2HTUJXQACU4WK+qDRCPPgYKAf9fhjGmNHDA8e0fZkJwH
         ug3tWqfqSQyKLeDJFYY2J+5FSJzX2QFJ7iJuCYures5NYDkbfl+5d7R/KA1ITOlnMcml
         9Pxgd9AT6anz3XuEkJT6Vc92LoeyekgbTsMSfgHpRSW/J2f6FYUaWa5i1rbbnJKuav1v
         VWKcJ4/wob2vdZQOkTwZOcNIMC6Gt3nUUmPGxtYAxAPrSTDJ+F4HGURVve3wVgiKcJEN
         Fq/4ye3YDv0SNYG0wxeimlXNtPGBOjHU99bmsKlrtYR1FzzD9zBhBHSBKAWbbuyySyi2
         oWhw==
X-Forwarded-Encrypted: i=1; AL+hErGJP/3zQrNiAQvQ/GXMwhy4aDGTPaz5Ti5KDx20hHGuVE2yJ4HC7PR+IUW9jLNZpUOdLQ+yyqZQeAzi/zCA@vger.kernel.org
X-Gm-Message-State: AB4q+uGsmfRptBk97qpS9k6nyA8NOAYC8xdSr9PRKQo3TOtkBaXOrXGr
	mSbp1IsR1DhecJOupPklgvPIYT79WFWweWCDT7y9pmbSdGtr4vihjHv6Ns4fAe+YuKylwosg4j8
	1Z+3E7DT6hXCogZKUUoSp8olwCxMpn48=
X-Gm-Gg: AZFdTZeqqu6fz0uuoZNKV0/SxQBsC8DoJmzs/AE2KpTBk3FrEV6wbYnYAPG8vlDuXzv
	MPJNlok4ElwVddciwsO2IDt4Kf4rlmtyDvyqiFR8NZXZ9X9erLaXCUyNOVNcqV9/37GQTPM4DTw
	2PHpnGPOSjlktFYWviwXcx5hosgPY6ENuVkDXxfnEs++Mo+FOvkdlJ8q1VPkBCQ8wlfRD5FZX/E
	8debEOxoHoqJ+1dthKlv/Uu2umYBeM63ZzaX99DiEmn0NW11lISexON3eKSm3XgMOSvOyiyLA6D
	5426RyoYpFrI5hmi/K241l8OpP/VKaRCUH+3Msn8x9Mt6UUZYx956CAPxQbBLZMG0FKJB4p2b5h
	YzoktK3gZnu0QCZehK45Lz7owrRz2Eldeg5e4kk04RS8fLTxD73j6InLFTzbtN94kAf6m5+VAjY
	6LZ04pGIY98gyORZMcbEWXD6DM1Oniuj+qncyQ
X-Received: by 2002:a05:6102:8658:10b0:7dd:7ae2:4566 with SMTP id
 ada2fe7eead31-7dd7ae2541cmr1189883137.10.1797620220252; Fri, 18 Dec 2026
 10:57:00 -0800 (PST)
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
 <87y09mmz0r.fsf@trenco.lwn.net>
In-Reply-To: <87y09mmz0r.fsf@trenco.lwn.net>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 20:56:47 +0200
X-Gm-Features: Aa3M54pJYwLAXAqfmhOZuRaFac91UcG1_UcZUBFO19OtVhnm-z_W6sIUdRSh_Tw
Message-ID: <CAO=70tSh5+0iECwcrNyxwUJsNCMMVoUDERdpBt5DNsXLbsb+FA@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: Jonathan Corbet <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: Daniel <whatmanhere@gmail.com>

The /proc/meminfo guide gives administrators only the ratio formula
for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ratio,
so that formula yields just the size of swap.

Document how vm_commit_limit() adds the fixed allowance to total swap
and compare both settings on the same system.

I reviewed this change. I found the issue, drafted the
patch and commit message, and checked the example.
Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
Signed-off-by: Daniel whatmanhere@gmail.com
---
The arithmetic was checked against mm/util.c and fs/proc/meminfo.c
for 4, 16 and 64 KiB pages. No documentation build, runtime test or
checkpatch.pl run was performed.

 Documentation/filesystems/proc.rst | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1219,23 +1219,27 @@ WritebackTmp
               Always zero. Previously memory used by FUSE for temporary
               writeback buffers.
 CommitLimit
-              Based on the overcommit ratio ('vm.overcommit_ratio'),
-              this is the total amount of  memory currently available to
-              be allocated on the system. This limit is only adhered to
-              if strict overcommit accounting is enabled (mode 2 in
-              'vm.overcommit_memory').
+              The system-wide limit on committed address space. The kernel
+              enforces this limit only in strict overcommit mode
+              (``vm.overcommit_memory`` set to 2).

-              The CommitLimit is calculated with the following formula::
+              When ``vm.overcommit_kbytes`` is zero, the kernel uses
+              ``vm.overcommit_ratio`` to calculate the limit in pages::

                 CommitLimit =3D ([total RAM pages] - [total huge TLB pages=
]) *
                                overcommit_ratio / 100 + [total swap pages]

-              For example, on a system with 1G of physical RAM and 7G
-              of swap with a `vm.overcommit_ratio` of 30 it would
-              yield a CommitLimit of 7.3G.
+              A nonzero ``vm.overcommit_kbytes`` replaces the percentage o=
f
+              RAM with a fixed amount in KiB. The kernel rounds this amoun=
t
+              down to whole pages before adding the total swap space.
+
+              For example, take a system with 8 GiB of RAM (including 2 Gi=
B
+              allocated to HugeTLB) and 1 GiB of swap. With
+              ``vm.overcommit_ratio`` set to 50, the limit is 4 GiB.
+              Setting ``vm.overcommit_kbytes`` to 2097152 (2 GiB) changes
+              the limit to 3 GiB.

-              For more details, see the memory overcommit documentation
-              in mm/overcommit-accounting.
+              See Documentation/mm/overcommit-accounting.rst.
 Committed_AS
               The amount of memory presently allocated on the system.
               The committed memory is a sum of all of the memory which

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

=C3=8En vin., 18 dec. 2026 la 16:41, Jonathan Corbet <corbet@lwn.net> a scr=
is:
>
> Daniel <florindanielflorin2020@gmail.com> writes:
>
> > The /proc/meminfo guide gives administrators only the ratio formula
> > for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_rati=
o,
> > so that formula yields just the size of swap.
> >
> > Document how vm_commit_limit() adds the fixed allowance to total swap
> > and compare both settings on the same system.
> >
> > I reviewed this change. I found the issue, drafted the
> > patch and commit message, and checked the example.
> > Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
>
> You did not provide a Signed-off-by line, though.
>
> jon

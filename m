Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003186;
	b=NcN7/vTzb9OX9jDGIzxEDGsIKMFOwFTJw9oqeBvKaUL1fQAbmCylq4Uwmbm4wYvfI5yg
	 uY1EKuphyb8Gc4kZKLFsRo+Ci4jVqfQRD3XeA+9JeTJrjb2W5wAjADOxgRo0MVqLnfXfT
	 vgvcfcAV3/kzic0u3F/Zl4Pk9DVGLFyyiKT1yQdRbPOrPQvrRE3NWok3rWt8+FKAF7VzG
	 HHrXsAtl9Unci5gwtOizGCF+af4Ox+e9/vB4lMpuEkNsJEGVnHJhdEvhdwX9whsEf8F9E
	 q1rALDF30XNJCiAs+rmdVGqy++NX3lPQYqndz3rhG+iIaYtrkY8i3wrBrTDeCoAc/uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
	b=W+SXWqWpDVRXUijasO+MSI+UqPsYHiBqO6c+11n43ZMOZU8aZDcdZxa1xO3XttKhhkUB
	 noKugLAfcAL/FVFm0L6CIQeVv1qWPttXA2B4klfyvUi0iAFy9h29EvFnDJcoc/gwylhOE
	 kCb1ZcokPdnJOSs3FYlAvW0s+ScZj2Y9aRtqnE4SCx3XcEj8A0RM+b6DgAIQ3fVTPUki1
	 6pC19i2i27CBEjElaM2kJyMYrRXOUtbeLpt5Xfv+AiSw0DD4V9IAdADO22zeeBDGhzas6
	 iHdo+dKT+ub4Ns/m24et7hReRnw4KS30+ND6386CXatKbXds2PZsVoS/O/b5fOJx3yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C401C606A330
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C401C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ceef2408so164614466b.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 07:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003184; cv=none;
        d=google.com; s=arc-20260327;
        b=P3VsZmDPMg/TFrzT39NPKarUh2It1gINUZ+bVoMpMl1znLuBUzkr2OR5Vtz2xQJsL8
         1EaMO4V7LkuVweTvAb7GM5Dig6PbTWD8H6EWyJ7JG1HJXfh4brW0vWgDO87nfFAL8RAx
         6k0I5khHEUItmd41x8fCMQCKk4NNQIRuKEg7sxIpQiw8u3+r4h62TcRWzytkPqjtt5Lm
         EYRyAtpS771c6vbrPNOoC/pE1XN3oGXarB2FImTTxCd2Ow3B6uiIdxPY0fkaRcV6o8i4
         Tx51gUL49DNC0d6pM5BbRu5nvq15biHIfjwnLvitQQhh76k9/tg+m4OfHw1Jg5SxWKmF
         EZPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        fh=fbTzBhKupYiIzTDrvlA28m1y9NIdbVlDD6Q+dv28XXs=;
        b=MIwzHi2zBuSqBerrym+BIK6z2ceg8Va1LzEKy3D+ycNS8KDUAiYaeliXZvOTevppSg
         VbKRWZY8TA5tIJiG7t0U9CKeO0lmByK4ZPBZgOwq5ZX2m7bQF8fDAYGjNHOC/bInPril
         2VDZVY0jt1i+nMLITpnxdHpTSWliRvv8e5+2tWh5Fy6QQRbin06MTv9cOsmYflefAaox
         7q0Py4t+CbYrdbSxPWptY4qY6SMzUjY5NCMhJBnBQFcUHtOUBvZSFKfXCFd0I74M4pDN
         QNClilBRbEa0ohaQhSkupoX2GV8Aw57HblbEOG7+wxD1NcG08hpIep3yo/HJp1YUTPit
         ZqDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797003184; x=1797607984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=F1Blg80iZFR8pzuqWYTeyOja/RJafKBOt/ibgM6YLtZWOc02R247H6vKj5Fk9tzEtW
         CHTUVmTAcpMhB1XGdBPulmC+Qe9zJfZAKKd2sq3rVd35i84ZbqTVArIKpKUHUQuPYHo1
         r/zHNMNITXaZ/RX3im7f51v8L5V/e95Z/10vYykXLsHdNVzMOraBOPFU3wnlrIPY2GGo
         K4c0REyVy+Dg7DdEQfwqc5i+NUiZgauLZx/9kypA2dpSr/ZSZAjwp4MYPcC0m473GWzl
         /+F6FkgBC97eA1jETPRJ/340eTF0+tgKDz2q2tPg2GBhfx9OWZD2JzZ0A5WQvOqU4zxQ
         cbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003184; x=1797607984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=0BFAaASGYs3wWfdORjGGzkdtpKskUM7sgKl6nyfOLjPIt4IJGSOw52oqHYRN99U7gK
         EIM3VlaaxBrL+Y/wUrAF9wks4GYaXUiMFY1pn80km4jHcQX4NAv1aVGeTuiOogBmp/Pn
         hEvnL5eblgqLji+A6N/dZr3lE1WDXGLJ/rtluFIq3wFg2541ePiXmtdkIB1N4kvOIr/F
         EWjf2qd31ssWt/HovKRGraaaKYPt2SxDM2KF9u2UJJFaC6mpOg9fGd0tUDnStg60pz+/
         RFXNc+tNf7cNFQyjqMeH3PU2EsRbbK2oWksK7xDaZpU1x0k8c/+zwxOzTWnWjCT10FYK
         4JHQ==
X-Forwarded-Encrypted: i=1; AL+hErHTPRxsdvKCAm/flrB31F6tiRX4riBN71Dv7T7WzvFDYqdPbWz/uNx1u+QFyT5etbqgj9+1gWVVk1Y5/mpr@vger.kernel.org
X-Gm-Message-State: APuU4Z/T2Rqf8gawWBvTwrWh7UBmmvLg/TKFVXCCTZSOA7w/0neZ7p0m
	2s1lgLoSxBISJ73WAMMgNd6ocFnOvQXG+HP03o5YTKvHjCyDpJL5da4436I69ipnZMZruo7s3kK
	FS7Y2BVTLnDviMMAY0bxAgeYV13mKs8KmR5iYmnqK
X-Gm-Gg: AZFdTZf2WUwO0cqvx54oXfp4f46XwWJTZZdiRG1Di/BWmJkXFSH/TSAlFny/qCKazNX
	QQZ7780Tif3TUlSz8oo9tX99HxtUcDH0ve33KcSAN0A2pRT+3J64Oiiu+FFGPGSiLDDvU9LntOx
	6Iad8Mxigm5P95CvfXAW+0g07Vzye4Eq4A3ICWC5lYMz1scgdhVg9mC4cyuUeT+5lZHQ6dJz43I
	rKeHhkph0RCkS2UWrT5a3ipgTH3KMbtOMu0BGVAA4OjHj1avERnIs8hdotOQ/9N1d2xFKm2KZmg
	Ue/MUIXOmDj4qbKAiEsnkB2xTQlMqNANmxNVWA7JP45daAa5wNuT7PuTA4BWlVle8ybC5E8yt2g
	6nXGrtNpIVS8VHy7FuWvrUjh8nosPJVWRFhGUqQjdPiTzIYnZfObW0xr80onvQVmijAlllW+FMc
	VFL/Z1MIhlqyItKbEjA30Pf816z6nNkmdrMpis4BNoKUNskTHV9BgNATZQDfw1j8581hE+ut5kF
	E3HPmlQ2Fx8rzfBT7PCIDY35sxXiB2vsgBa2oaKEI8I6Vb27jYOFWV4
X-Received: by 2002:a17:907:1a91:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c55d1145e06mr243311166b.18.1797003183654; Fri, 11 Dec 2026
 07:33:03 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com> <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 10:32:26 -0500
X-Gm-Features: Aa3M54rLwQmb2uP-F6HoUOIM-gJLZPjvobrJ2xVT-fVDfcC_IBYqb-kTx2tAHuE
Message-ID: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: Arnd Bergmann <arnd@arndb.de>
Cc: David Laight <david.laight.linux@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> >
> > If we could make "runnable without an mm" compile-time enforceable,
> > then I could get behind the static analysis argument. might_sleep() is
> > a useful preexisting analogue. If might_sleep() could be made
> > compile-time-enforceable, then we could make the current->mm check
> > compile-time-enforceable too.
>
> I think I'd also prefer a compile time option here, but perhaps
> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> turned off in distros and mostly used for debugging, while
> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> and by kernel/configs/hardening.config, though the default is off.
>
> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> itself, as both the current->mm check and the object size check
> deal with runtime detection of usercopy bugs that can lead
> to data corruption.

Putting the new check behind a Kconfig (that generally =3Dy) makes sense.

CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
on failure (and its checks are more expensive). I think many
production kernels will leave CONFIG_HARDENED_USERCOPY off but would
want the new check.

So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
EXPERT, default y, in security/Kconfig.hardening) is probably best.

(To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
which adds the current->mm check to the nofault helpers. The nofault
helpers are meant to be callable in any context, including without an
mm. So the check must be there.)

>
> > +static __always_inline bool uaccess_should_fail(void)
> > +{
> > +     return uaccess_without_mm() || should_fail_usercopy();
> > +}
>
> I'm not a huge fan of mixing these two concepts here and think
> keeping that in the caller is more readable:
>
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, u=
nsigned long n)
>
>         might_fault();
>         instrument_copy_from_user_before(to, from, n);
> -       if (should_fail_usercopy())
> +       if (uaccess_without_mm() || should_fail_usercopy())
>                 return n;
>         check_object_size(to, n, false);
>         res =3D raw_copy_from_user(to, from, n);

I agree. I'll fix this.

Thanks, Arnd!

James

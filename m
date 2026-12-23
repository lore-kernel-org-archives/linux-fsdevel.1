Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024249;
	b=1K51zsk8fBinWYyFQl0qH9iY5+VxJH30oaEAkWBKBO+f0CHTX/dnRip1K2qA5MJFAlGf
	 TaKofjjzyMOMqZEw8isSVI1hLrL8g/HJeNustjg4S5ovYd5FF25CzjerYgkBSgImyc6AG
	 lCCykbDnJyt9Q+/949ZJ7czUnMR2WHOUzIaspoYVXsabgN6416MXI34uzhTgV4ZjwmDp9
	 6AXqfPXvcq4ZTz6uyBb3VrIK9pXgBc9kTSRydz0UadnZQ94dVYiu2w+X4a2VU/Vnign1B
	 pJ5Kx6hAmQKiUBkhdtgTRkC+riyM8Fm+uhJkioBfJxXz/b1TePjvZYFO6EsqOJU2rtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=agPi+e+B+eoTx/72FQNaUVN0+L/JEJsgTDq/J3mTmjs=;
	b=RszxFsc4b3VCB/J1ZHtk9kic6EW4zrHZNmd6IXm1+w/79GVNsV0Wo/gkmkCJ0d9pEt1U
	 DuyL9OESh8Q2KSaEn7jXgwUaTUXRcxXnNjIMWl//f+SyFjvSbaKqZUCqlZAHDBIHuGlYg
	 b53C0QsPVhOWZE/uNzUMID6RKbbBtaZ6qB1Fm4+Zl7wCEx1LODINvXocmojzEIqf7enSk
	 m9HKvqPcdbh1Bq2Atkk0u/pY0xEsGZiDtwfcTUdlycjRad1LxOzERkZyLenIZDup1vS1p
	 nsN6nuFBW7nTHWtmBChuYSylriTOh+GhcL/VmsBv2sUgGZZfvVtmDa320xlC7i01UtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VX7J5hlh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD6F606A333
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 11:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD6F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VX7J5hlh
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681d7999c8aso1393913d50.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 03:10:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798024243; cv=none;
        d=google.com; s=arc-20260327;
        b=Y3CJ4M4+Upx5x515WTamyp6S7uXzJv/HU9jssI3x8Vh+/T1lZUdcYO5zituYSEHCyx
         RlDfhKw0Ob59Bhjh4HkSemNs7YXrTEN6Km62MTB16auPYaL4NPoP2XnkcPGd+GDHDyXH
         nLulKi88uC5m0k1gO2aPDCYxtKYhc/aD8YXlnvQ70YjA5EL9gZlLyvu1hvowJ1AYO/w+
         miGIXBiTJJ3pio+P5RaMvQgZ8txvPRlMDrJ9YilA5LxpzNW+ctSGsu3QJq4QE21xqqjC
         rDr9eUp/sQyuWEGEezpIrGdXhw6fXLoQ/tG0eXNLGGAuZztzYL2Rf9OZhdkmPFaLCY4t
         lnsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=agPi+e+B+eoTx/72FQNaUVN0+L/JEJsgTDq/J3mTmjs=;
        fh=GdkY8oLjwRVSh6L2C9SDAvMqsKkEm5oTB0ghNxLpF7c=;
        b=h/zR0ov141uou+e8QG2e31SCnBIQXk697eSK2B8gUkD2SxyoUOSwNVdX+GX9Fms8rq
         Dk5D6GhOlWwmIefbYhkIgGUgQ3NLgTtAhb3FUc5UN26B6oojvnOGR/W+/2dXb4Tk9W81
         ldLOIKSfV0yW76S4BMzgCcKyanI/QzehRMZXaPauYHTjXkEZ5FuFPTK0GuJ58kntEmbx
         HXCYrjaXGDRiUFhVTnxhwv9qrHz5k8Z76tKeMDfu/zkiH6BIkCrV8ef/k8lejXZrEa1h
         c5Zc+bs75FxNlLcaXLkiiRf3f/7GyrAAteLwjBhhIq9VdoFP7sAZ6sGJXofoULUuHM6w
         ZxQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024243; x=1798629043; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agPi+e+B+eoTx/72FQNaUVN0+L/JEJsgTDq/J3mTmjs=;
        b=VX7J5hlh/cLMAsqKjlgJdlvztzs8pOj8bTxWkaZnuo+RkluUbsVRi+uVbBekCjVx3N
         msIrRXjomh4enNRb8+s5Bx+sF/iknkRey7beBMNdlFoCsn8x/NWN5T1/I8VZJgD6MF0M
         sv54JdpTvVx9G4+niMhj4TikWvh2oLH0ZQbgwB+xbuiUYBba+VFYOaRrpDsBs/572NZ/
         jPTVdd+uZyllKcYlkoxyKcvJEev/SvyoyN1xrsDMSfydUg2C0hNk5CWCW2bv8UlVPPQU
         lfxVu4OsVVfGnaxkBEqgqTd6ftD0KWP/+Uw47hFepUL33KOQMyxK8QkA/tm6Sf8KdtFP
         EBvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024243; x=1798629043;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agPi+e+B+eoTx/72FQNaUVN0+L/JEJsgTDq/J3mTmjs=;
        b=Pz6IM8rTF27oPGdd8omaDBzd0SYmdS3sVEUYNXqJ8A/ETLGjjQL/nbtLhQ6P9pSKPY
         8CjtpHNKnCWD909uWeOFPan4A+s8lhiFNBJichQgGZ9bmWuRKLrrLXA1ht8g6oDfkKTm
         DInkHW7G2D+fr3He0c5birMnwppDN6CSjnkQNlxNVNjjZ27+E5rkczxrBAsYpaskbozP
         NgRQ6l4XYfYbaQk7Vr5+rrVIz8FEVE4oK/V8QCrH9qK5ZtiJM84D8q8e58S4Zr/R1sF2
         Bl0+x2VJ/qortgFnpatqz0EhR26duhVgE9dlMZLssyIdVKfvgAeg58mY6PNx7G2ouBKo
         9ASw==
X-Forwarded-Encrypted: i=1; AL+hErHYveraNlhmW4XTcLxIqz3VtH0TS6+DGCHilNACN2gZplqRr+/e1nes7jccMSVt6KSzmftZpTNv/Oq4cfAf@vger.kernel.org
X-Gm-Message-State: AB4q+uHzTf7iwWQVnWpY0+rWR0SFB5XKqORSZ4iPd2K6EIGAbFBCQ7Sa
	11GcbPHn4ht0fprEWxv2BnTVKzOtsszSF42Ce/tO+91IRdJu6gyy1zY791ePpuUVmAdwctNGgVq
	x/aicggxi/jRp3NAV6d6cs7apJocxDQ8=
X-Gm-Gg: AZFdTZd6RIgmF4txHgnBB0wpNdBQN5A3XdhqSot2TnXFhGubDLT2yLY8pxTHaFYm2EO
	xstwTVmeCoutB6leQ7NiyghbPFdp4S/aLQsdKTGOvz1CLYPJhu52drfSDDI+Elo5MC7oGUtEjVL
	bPoozeXUB/AKiyfEW/xq8PRg/d8bdATSPnVRkUDRauaCCBjroEcHFBW9UCldBkQRMkQNZBCQP9a
	hstjqA3osFp82PHwO+YAMdb1ibGwsVsXZvLBPBdDUwubOpJ5chqqGbryEK2y22awj1sRtGfItG4
	OrNpbDt8APeyqulnIHeRAhuPwjO15kxJ0zUq1R7D/xcYtqzkZBziPcrtNmZd5lU4MkZvitr7zT2
	f/bJUgAnbz/eFr5IANFPhrfWA+OS5okI3DA5guT2jeJsQDlsJTukLoJq6l6M=
X-Received: by 2002:a05:690e:12c4:b0:680:4750:92a with SMTP id
 956f58d0204a3-6820eb6e4e3mr1324886d50.24.1798024243079; Wed, 23 Dec 2026
 03:10:43 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222134959.2148853-1-moharaka@gmail.com> <ayqTLX6ZwHcLCDZ8@ashevche-desk.local>
In-Reply-To: <ayqTLX6ZwHcLCDZ8@ashevche-desk.local>
From: Karaoui Mohamed <moharaka@gmail.com>
Date: Wed, 23 Dec 2026 12:10:30 +0100
X-Gm-Features: Aa3M54pBfq6uL17bNgw1z6y4MYil8Ge7v5hn7KgvAh41OpSXqUAftKri5QNJPec
Message-ID: <CAEEuMqeL+huQsGMnxye7z-qvdd6uS_YhvSdUJu30mn-Gw4AOBw@mail.gmail.com>
Subject: Re: [PATCH] fs/nls: annotate wchar_t stores in put_utf16()
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: jack@suse.cz, brauner@kernel.org, W_Armin@gmx.de, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 4:11=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 22, 2026 at 02:49:59PM +0100, Mohamed Lamine Karaoui wrote:
> > put_utf16() stores the result of __cpu_to_le16()/__cpu_to_be16()
> > into a wchar_t, which is a plain integer type, so sparse reports:
> >
> >   fs/nls/nls_base.c:127:20: warning: incorrect type in assignment (diff=
erent base types)
> >   fs/nls/nls_base.c:130:20: warning: incorrect type in assignment (diff=
erent base types)
> >
> > Add __force casts to document that the wire-endian value is
> > intentionally stored in a wchar_t. No functional change.
>
> ...
>
> >       case UTF16_LITTLE_ENDIAN:
> > -             *s =3D __cpu_to_le16(c);
> > +             *s =3D (__force wchar_t)__cpu_to_le16(c);
> >               break;
> >       case UTF16_BIG_ENDIAN:
> > -             *s =3D __cpu_to_be16(c);
> > +             *s =3D (__force wchar_t)__cpu_to_be16(c);
> >               break;
>
> Hmm... Why do we use __ versions of the byteorder macros?

As far as I can tell they come from the original put_utf16()
(commit 0720a06a7518), I kept them to keep this change minimal.
The unprefixed cpu_to_le16()/cpu_to_be16() (and le16_to_cpu()/
be16_to_cpu() in get_utf16()) are the usual in-kernel names, so I am
happy to switch to them.

>
> (It's not directly related to your patch, but just an observation that mi=
ght
>  need some clarifications.)
>
> Also with this, interestingly to have get_utf16() returning unsigned long
> instead of wchar_t.

Agreed. put_utf16() takes an unsigned and stores a wchar_t through
its pointer argument, so for get_utf16() to be symmetric it should
take a wchar_t and return an unsigned.

Would you prefer a v2 series (1: use the unprefixed helpers, 2:
annotate with __force, 3: make the get_utf16() types consistent), or
should I keep this patch as is and send the rest as a follow-up?

>
> --
> With Best Regards,
> Andy Shevchenko
>
>

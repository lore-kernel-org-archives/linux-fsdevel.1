Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843082;
	b=3o5i74cX8yhIJCkZITwGUNTE3fGNNoSLS6IK+CzkXGoPS3r8bIy3YJ3Qsv1CqTvNyM17
	 FNKJRsH3U4hE2vlIHPyLbou81XmrTEnuLSm2ZxPyv1FU/ZQbBPE9ohcnriUHoFZQNIXtV
	 lH+wqYi1HctqS3nhcM1m83dXo0e9HtxcLi5B6d6PZQ8VZFiAd4yJMoMGgIVqPRF9YGUGd
	 XNbDQTX3zJWyk+oZSHH7o9y/Lt+k+uxE5aYKaJHK4SAbEu1QUMca7+374YKtNU9DK2e1Z
	 kTZzTQMDqqhc/OjP6BrQ43gRVDn/JjVSH0mFC7IADWFnxMiyeJlJ9mOPTL928ULPzog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jTCilCK2cyhPDQEb3f+rOqHOtknz8IPR1W0DbJcCDPI=;
	b=PteLsgUaYGFJB4ya5ck98NnafJLvZCqtbYivG+CwGpDKk+FkTDSmBs9tjCEUkK1MBXL9
	 /4s7w34paBVuI1Ok2oBjZaCXqSYBkPzNFpER78Be44LPNW8vmwDLSabR84ByhEmQCILFm
	 nobZix4BvxozSb72VbjJuABk4oZDaOhK9VZYIBjbLgZm1cCPVpVgUUvfaiaTWT7cHjo9i
	 l/GlKaky9u8OYhs11f3QuXhoQ/wep4kwYhwQTUuckD202HlnisV301DvUiFgjEzqHsZal
	 xaWgLDK/UXbpuouyjtKoUlJwvgsPBwQWQORXakmdhckdriW1UuciPCtIt+lRzQeEOCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="HJLn3M/8";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935A9606A33E
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 19:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 935A9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HJLn3M/8
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55b2b09e44so8820066b.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 11:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796843080; x=1797447880; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jTCilCK2cyhPDQEb3f+rOqHOtknz8IPR1W0DbJcCDPI=;
        b=HJLn3M/8blCW/mtHp7BEHbMGy+J7F9jNFpN1QfrZtfzyS8CMUzwW+pO+45oTikgyPA
         cIjTrI6NfMsetGK+XmwNLyby78ggc0Kfnl/U+/rHmllIxpF88OPWISQW5ST2/u99Dnyb
         pY6vwhFeVSqEO6WnOig0XznygGh0Z889ncv4s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843080; x=1797447880;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jTCilCK2cyhPDQEb3f+rOqHOtknz8IPR1W0DbJcCDPI=;
        b=PdwoKpuKlFu21kALnc9vtuTDJMV6Ncs0R38qC+HcU375s4qHz0u/0GbLw4E8CN24NV
         nOqRWSl/VeUnDlhwJif4dT5d9K9o76u1pfY1NVHyfelSFZl0ifJ6UlZSh0XG7axA83/o
         jsqBy3xKt0xlotIR2rvVNaaVV0s/h1G2OA6FgwtKoZ3wes0WkEilSfSYsZ+XXaplb8Ka
         ACVqjJLLMuQhIOODhll9s3NvirnJ89hmbcQ+7lKYkpD1vZwG+X1HFr/Qcoa1rLN52GWI
         xX9rMpCgWy21c0AO2zC5+4GgxOfrAgc9TFjAM3zSUFaDYXQAddC12/Ke0jpXYeQIU/6y
         S3Fg==
X-Forwarded-Encrypted: i=1; AL+hErFTQB+mqB/5+LPtK0ZiLgq67L0mlWrHyWELN28G9DGy3EgLIT7bz/yGs0VApL5AWajCd81QPH1L6XL/GsRC@vger.kernel.org
X-Gm-Message-State: AB4q+uFXdz3O8U9O2Q+2PtmvPSI98vg0zkK/JXg+OwxldSTv0NG1QVCb
	efSGgvPadThkL2EUxdcu3h+ylZ6dKlLroEhknJ3Ezug7ralxFxfIszBzyuyODuy3mwUwXHF1rPb
	EkKtlJ9s=
X-Gm-Gg: AZFdTZdvz4526en0jdvZn8D/7kfpxs8s5QGyhcsqtqG8SlUMAJkwS5Hg8vVbkqOPMpT
	rkc88eRrY+wUvI+eoDHVyBKu+TDCzSBtE3jJ3h0KeCQ7n8CW9BLHTBnmJuIDoV59RHqGDQD1Enj
	fAWcgOzSwtt8j+Mil1YV/e5ELUFav9QkMYDmgJhFojVH6+4t6K39dyRLDIdayoFFcWfk47xFPOM
	j4Nob+UR5ctEo7dkisnzgaM+i0CbZ+1Ty96xc3dTvHWmpr7qc7gZrI2H9N0fBhY4WRZR88vZNul
	ffVvUUxCWhmmjBHqoSJOXwpkoXF4h3CDcAF1p/egMUgU4g8K/YHTjyTRhpoYkxIcdqb3EAh76p8
	lnAU+oW5LF99e5j8ciC/Jn3FRJx87ceowTu6qURSqfxz4W2Fn+IhJNJsnifQVDrpqCZYAWMHVGf
	OohcstdFbbGzLzyUisXo7PBD2XyvqRrhUxLc6hur5HTHRzx6KDBCXVI2uTIR9MTSDgiEJtmr38/
	tnVvfBP+eIOzEHbts9/O6i8M/ftQwVZxF8qjJf8+Z8oaKvpx+bAlFgf2tRHxUj7L8ysZFOrUD4H
	lpq9gKU5qwavzLDd0rdlNb9pR1FK7A2tePa+DnxWzV0iNpcZF2+HAoJYH445AaaCX9dvACSgTr5
	DXg==
X-Received: by 2002:a17:907:3f0c:b0:c55:49ea:20e3 with SMTP id a640c23a62f3a-c559606277dmr315232566b.25.1796843079842;
        Wed, 09 Dec 2026 11:04:39 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55a8ae4177sm15480266b.78.2026.12.09.11.04.39
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:04:39 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c553fbacdfbso139454266b.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 11:04:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGd+5kNm2lsHSfItaX5iAPNMMoFMux79OPzDAGXRVTCYTlOT65op+NX0dx7se78UAAoL4q1LsrxENVmC7RY@vger.kernel.org
X-Received: by 2002:a05:6402:501e:b0:6bc:ab23:9866 with SMTP id
 4fb4d7f45d1cf-6be6600f509mr2240703a12.41.1796843078883; Wed, 09 Dec 2026
 11:04:38 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
 <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
 <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com>
 <20261209-haftbar-rezitieren-zeitdokument-a04be71f339e@brauner>
 <CAHk-=wgny=0YHw5=ptM1=9V3jVTG4Spm9bcpgUy-017jdwnx9g@mail.gmail.com> <20261209-vertragen-testphasen-morsen-2a898122c40c@brauner>
In-Reply-To: <20261209-vertragen-testphasen-morsen-2a898122c40c@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 9 Dec 2026 11:04:22 -0800
X-Gmail-Original-Message-ID: <CAHk-=whsgmBJoAxvu2byAYL2s_HAQ2qU-GT8d55Sfac+4pjsrQ@mail.gmail.com>
X-Gm-Features: Aa3M54qUYHkz0c54eLLc-CEJVTOJbzAhlCjHNN5Rop5XlzDLjGTjmDh27idvx-o
Message-ID: <CAHk-=whsgmBJoAxvu2byAYL2s_HAQ2qU-GT8d55Sfac+4pjsrQ@mail.gmail.com>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 09:30, Christian Brauner <brauner@kernel.org> wrote:
>
> Thanks for pushing your version. I ran your series through the same
> tests as mine. I think the easiest way to combine the two is to take
> yours as the base and put mine on top

That sounds like a plan.

:
> Your series passes everything apart from one:
>
>         return copy_to_user(dirent, kbuf, count) ? -EFAULT : count;
>
> count is an unsigned int so on 64-bit a failed copy returns 4294967282
> instead of -EFAULT. LTP's getdents02 craps out over this. I've fixed
> that up in your patches.

Ahh, LOL. Shows how much I _really_ tested it all ;)

> Yeah, and I was actually misquoting my measurements. The 1-3% for the
> empty directory are what is left with the per-cpu buffer.

I don't think the empty directory is all *that* interesting from a
performance angle.

Sure, it's a good test to run for validity checking and to check the
edge cases of performance, but I don't think it's something we
particularly have to optimize for.

If we lose 1-3% on that corner case but win on most others, I'd say
that's a clear win.

Honestly, from my "run strace on real loads", I am 100% convinced that
it would be a much bigger win to say "add a flag for EOF, and return 0
immediately".

Not for the empty directory case - but becasue the "user probed for
EOF" case (which returns 0). Make sure we do not do *anything* extra
for that case: not just avoiding the kernel buffer allocation, but
don't do the indirect call down to the filesystem either. Return EOF
early, and just make sure lseek() still works.

And yes, it requires us to have lseek clear that flag. I think it
would be worth it (rather than requiring special lseek functions).

              Linus

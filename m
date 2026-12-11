Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007102;
	b=hzIH5Y950OWQBBagFVrKpPfy7gICFowRyxqX0U9ey9rpGxWSnrgDtSD6GXlZaF8T3jm0
	 5KjLSLnqqZ7W+dR0MNbnbcy/2RrbeI60xqVKelhG3OM4CS7mnUjgDoUqCHhnP6jeSnZQR
	 KiNUNtSmmj8mJ54X+BvKoLeHXnyFKuf3wbbmfQouJl1kT712I7r6YfkQvMUK5+aQKQwMx
	 g8nKgY2wtCjyqg+ZPVJcTNXq76t0ACHPLk5NBCBORYTewpgt4Iq/jL2ixY30R15Gb7TPE
	 +Q/s4RhPQ05VtuJPojKkyfOrnjXTn/Ouw3lwcnMHkosIZjHyoV5My2+t0VDjv5FBn0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
	b=vAb4B9gOFkP9fnOuw25cTGuWrtF6JBgevH2JV8U0LwTVYjaNJvcjtPP4QI7WmZxm/u58
	 HjNG3/OlwYnfsIgKOs9c9qMvYokKNz7iRVeB0iPIlI7Oux+I8OrXcv6CmYFxaU30vJnct
	 NS0oUzeEdYiZoKZgKb3enX4IEsYl6BXR/57O2yF/BUIygp2J5ViFMMqEUyCEo7ziEeJVF
	 +TMe8/cmG6oDp3JO4Ca/AuPIgzuvhLElWvgczWU/ezdHXdCxh6naTUAKQCGBRcGOyQwM8
	 qdw0iLM9lsdE5VvYLtcuVF6RdNBZR06i0blwV63i9NSAT6hcDjA4lfZoqKkLkF+YKjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD86HquE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FC7606A33F
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 16:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13FC7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD86HquE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so10618925e9.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 08:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007100; x=1797611900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
        b=oD86HquEdjsyvWfR/ZhqfV8Xwv3D/vuZHuLD4aOVkyrvAwI6rU4KQ1hxTGdVNSsbGU
         pV0QToe6KD2spgNxRvdxwjsvQjS8OciOus2VB9m/wShTTnazhXXyDPvM3Rfi5HGfF56s
         0ybROR84jZM7F1w+xKf/WTcjWZ9TYll5Nj7Nb52xfPR6H/DY3FcHcequzD7KjFIQFJWm
         EWXlmUJ/c7kPFCWsbMc13Lj5snrTbuo0eeUD6fg7dXMVHJfDXH3Rz0kd/pH5yI6B7dj3
         m80RoJugnk9luYhqLDbEx5gOraoAwGBL/qET5q/YPx0udIAADq+9LBINsjEndYG/x8jZ
         EWfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007100; x=1797611900;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7VuwrUaih9IfODKpAZNtJB3LGjrhIx9yymaE1cGXE0=;
        b=DYL98SOVmOhXs5c+ziASc3nwoWX5q00ZnCD3LJpCYDSRy0QwYgYEXR/ZutXfP9HRWP
         Y/oD+mBnOp2Lm67b2jH9E/EzpEbtPH/LpJoa3BG+iyoRhtf5bfwkcspoDupBitojovO4
         wvXvtLTjydzxV3auGOfzYZ33JuALNBZxM/fFom/Y7aoHOxlzciwnEc8PabOj59gWPnWl
         DKD5sU3ZuVnsgUrQeUXQNmmBHqnADz6VuWUt/R3ecuS7iCHfkItkhN4EN0dcso+vPzcT
         wTe7u2oBi8tITWjFVrnbbV5SrVXZUm1XlxFeUQrdwpaqmRM6X4sVSAxbZxmeyH3yWoPU
         WVSA==
X-Forwarded-Encrypted: i=1; AL+hErFeVPknxuM+CmIIyS2pMBJ7Bss5ijKj97quqKtp/Q/Gtd4FPleTGm97S+kmPiKzz9ds4D5hkVdau3wtqzwE@vger.kernel.org
X-Gm-Message-State: APuU4Z+KFxCuVaxFEP02/dxny68GhkpcQJbEsrFRTtU5KLzsRBA5m6Ig
	2sxJUHx30sUo+TpXlYnu5TGPwgEl6CYhdCpPQsMAUKpZZjmmwFqIKXgJ
X-Gm-Gg: AZFdTZeeQ31ovxRmtzuqgpDqOuHFcpO5Fi52XIhHlopzcGPYUEOuTEyKWq/nzu+XTx6
	rdjiJg+0oqB+kplWGilcL7iaOiMZ7ER/IUw+pN95roF1mjwL6aYZUOnbWyOonFCpiNoDX2rvQdc
	6lervhI6RBV2y/eugYxDEHQXX7O06S3H/I6xFoDXkN3yPuZfN5Rk4y7g1hKHfIzdentpYvg0RX+
	HoeNqeTBNSOEj3H4Z5d8Mk66BNycsgy1UMc9R3ZCsgfbeoXVo0eI5dvKthI6PA7ebuh4+rj0TA7
	swMMW1Fijf5p0VU7W5G8z/58qqfeVopsON0ZQheo43EyQU3qR/QYbddjFzxODs1jNVUXlBoq8kn
	49E6kj1FmFYiRQXLuEkYulTeoaNfOmiNkdwNCxgQ3As6hDpFPpzgZtx6LdTrf2VaCMIZI6D+O7+
	zFBjVR7L7jKC8a99Dva/jHK7sQ613JHNTb+maTjPejLdz4KuDUaW1f5CPgqCBCJbAEkTbbj1GaS
	0ZKY8hNZ+hbmaLJIVOwkqdvs6RjUzkDCTGVqha0ATIUK3Pcusjy/gcAnJ6EV0PqzSRBL08NjFMG
	Rzx8xYrc4CffM6f+dNwfVfM8H7GBjla9Xu4nGPEFWTv4aBKziG5nB2tgggDPtE7l8w==
X-Received: by 2002:a05:600c:3f18:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc279a1a21mr56619805e9.1.1797007100279;
        Fri, 11 Dec 2026 08:38:20 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm49102275e9.11.2026.12.11.08.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:19 -0800 (PST)
Date: Fri, 11 Dec 2026 16:38:18 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, Christophe
 Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)"
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung
 Kim <namhyung@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Masami
 Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
Message-ID: <20261211163818.108a6263@pumpkin>
In-Reply-To: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-8-jthoughton@google.com>
	<20261210100636.08ecfdc4@pumpkin>
	<CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
	<a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
	<CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 10:32:26 -0500
James Houghton <jthoughton@google.com> wrote:

> On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wro=
te:
> >
> > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote: =20
> > >
> > > If we could make "runnable without an mm" compile-time enforceable,
> > > then I could get behind the static analysis argument. might_sleep() is
> > > a useful preexisting analogue. If might_sleep() could be made
> > > compile-time-enforceable, then we could make the current->mm check
> > > compile-time-enforceable too. =20
> >
> > I think I'd also prefer a compile time option here, but perhaps
> > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > turned off in distros and mostly used for debugging, while
> > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > and by kernel/configs/hardening.config, though the default is off.
> >
> > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > itself, as both the current->mm check and the object size check
> > deal with runtime detection of usercopy bugs that can lead
> > to data corruption. =20
>=20
> Putting the new check behind a Kconfig (that generally =3Dy) makes sense.
>=20
> CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> on failure (and its checks are more expensive). I think many
> production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> want the new check.
>=20
> So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> EXPERT, default y, in security/Kconfig.hardening) is probably best.

Hiding it behind EXPERT doesn't seem right.
Isn't that usually used for options that are likely to break things.
Can't you just make options like HARDENED_USERCOPY enable it.

David

>=20
> (To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
> which adds the current->mm check to the nofault helpers. The nofault
> helpers are meant to be callable in any context, including without an
> mm. So the check must be there.)
>=20
> > =20
> > > +static __always_inline bool uaccess_should_fail(void)
> > > +{
> > > +     return uaccess_without_mm() || should_fail_usercopy();
> > > +} =20
> >
> > I'm not a huge fan of mixing these two concepts here and think
> > keeping that in the caller is more readable:
> >
> > @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from,=
 unsigned long n)
> >
> >         might_fault();
> >         instrument_copy_from_user_before(to, from, n);
> > -       if (should_fail_usercopy())
> > +       if (uaccess_without_mm() || should_fail_usercopy())
> >                 return n;
> >         check_object_size(to, n, false);
> >         res =3D raw_copy_from_user(to, from, n); =20
>=20
> I agree. I'll fix this.
>=20
> Thanks, Arnd!
>=20
> James


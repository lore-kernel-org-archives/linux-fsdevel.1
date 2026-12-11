Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009666;
	b=2LaMfpdK6vJctNyv6nG0lbM2kUbf/2QKEiVnvUewmy/6KAduvhLR1CNixc106FEOS7S0
	 cnaDDcjWAhm3VMfSqa6k9Mwsuu3dt2MwayyBFCZYvl/ay+qhVvwDj+pKBhWmaLzy6elNL
	 HUNlWlfVFuUVwNiHO00eVWaRepU4gjr0Gtfs17c4ypUCxBSIo55Tzgw5iaIdUhxGeMhH8
	 hNBxD+kVtxWBE2jBSQRi9UI4Q+S1oHt4SFUzvoxO6KZJksZ2Fst4eNi54LEPajEPpQFOE
	 QaOYlhBa0GkHAw7ZW4W2QG95EKDPi7AOPWKxPceIV4vdy6jb4OehngRWsHxE9F8RL7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
	b=soMvQNF26CjKUfsPhQGFyR825ASB7KcdxZUGjRux9YDxmibuhIK6LEW2OE2xCeiH/eXY
	 UjOTWaEhfMWELmJxof9bU4yla9e7gDd1uQXs+xMRavqBFqx+Z8rkSZhpr5+7/xkl61dwd
	 AvDJVLHznMs53+kDzL7hR80rEEblu0Q1pfpkamAnTzSBLfOlvR7l2E01jHteLsl1Hf+SG
	 /hFmgyJ9csuuq0LXC7vOQVlvT/96QKeue4Fu6lbqHokUCK5r015mem8X4g8kqCpanrX+c
	 Ur5ZcpGVPXmQ1b5RRvM2gK3FxmEJegbWvgErtpGBoRmjtE+x37wp2+D4zNgViK6YU5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AC5606A32F
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AC5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so206281066b.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009664; cv=none;
        d=google.com; s=arc-20260327;
        b=Uoh4kr6vPcHF6niwP71yzTxMo/AhLGyZeCSZQCrTO3eQJQlNzCHmnMnRLRHZ3lpfJJ
         zeKj3G7/T0r5E99o7uYR8o4OuMqtLgI+w/5qAavHT+K4thctoTFwGQrOBmfra6N1FY94
         HGRVeW7UcV53XzzE6ImvLk4Su+R54TK+yt8NDw5GwGiaTn1fVvipS8XD3xhouJvFqPp9
         anGUa646R+m/DRwy454D9ybNmSUolq4PQmvLcnFziblv4BmLyp9bySsBlNiOzat8/ATZ
         gyoZp6nnQ1HPwSsZtubuZKNjqbG74jYEUBOsiuCPlx572QgnR8taeQemufDwzgvhjoGd
         UqTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        fh=pnBuhCXE8BaEQhNDVD1Be8kGPA/T6UNKDK8pI7gYbrA=;
        b=Qbz+/ATqkfZJ/ix9Pg6e0GDZDd/oK2v+pF5pf+j5CfiqaY47o/0IOEqAc3sUNgiL5Z
         6zoUXCsuE6VV5AytY0vY/XzasPqL9KPc7wIN0ATkQgYmRCUJeDIZ+1284GtExsfNPj2U
         B4ZFLuePz78K0pvKkzfEHdujVcxfPhoJB0bQlLCNrOKLyrKNK5h4Ok2L4gchuDGflIxY
         caVJnhXXVuBBBCm6o02S7UdRvyQk7ZXeS7q+ZyPW1pLp3+B2nftY3802s3S1ZbXaL+f3
         qFwBSbacNExreEflDYXYNAUkcMLnQvGRyd4Imh/YyJvTv/WStQCf12bs13zRTnT7FyBg
         b6hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009664; x=1797614464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=nVPyvtLZwdidl3yU9FTvZPZSrVTx8GyReQ0r85GRohFbyfgcCQWX/6sorhOdRVBUuM
         fHaU+lKbaM24W6AuXcMeU114WDlHGuMlWu8tep/PGyXRuC753b7ADCbLtd4zP4jpMGAr
         UW9hyzJKxtp0FA62997qGVpxAO6vJmWWgj/zJvpShHm2E4EElRNGxNxeH/x7lwi34Zvv
         QKZ+2ceKt/UpvaGS/RoqFiGaUaJ8J1vyyOWwYVBNJxytG8pwgV5XcEmXo+4urRFJZSQe
         HXAbXe90/G3cOk2s9DADQLqATEMuiE7TnxGK0ASYC3/RQuOIqo85WzrIW3eza+U6zMl1
         nn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009664; x=1797614464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=qxCHkFmy2MFtKA89RmnrfccXkGWWPYC5xumAyzYW+TM/imJTLhx+ur7pYtUw+YXFtz
         XBaaZyM7aKv/9pd50wujxhDaPPvHvLvogH4n3m35J6QHDaB62KF2etlskxdknR3VTT6S
         3rgWHOjTTL8YGgtl7FDtwZ1WLKPiEds9pRU8eMurJgorlDNOe9jP8MvmKyMmBJHc+xtD
         hTyrM/6bUyhRmljvh0heFeAv2/3097mKSjOlT+ilZk8On0YLDieprGRen8v+hrVgwKqS
         CV9yzi6lxqIA+/iX+RzzCE1SPIiAVdVOGxcXIiGBkZHtS5YVuieRHG+/2cv/KifxEfJt
         +c1w==
X-Forwarded-Encrypted: i=1; AL+hErG7defwcIHRYzzYHNW4JfeGg3M6uzwUjfmOVeEXJDkorAvzW21wjJkkNtt5FexsNpY7ZOZfMM5AujxgS/ch@vger.kernel.org
X-Gm-Message-State: AB4q+uGJh0BpaHCUgPjp9On8aYoD0E12cUmtgiSy0Rmi6IWBZjhnd1qW
	hNhyIVZNuNxhAOcMvdZaL8t/70s7CN4HxMWn3X7oSJquVjJLfzJBex4TmQngSNBSqbpNbf6HZ/a
	hQptmY2/dl5GUDxzL2ZMxXzeI73vV6jVyR1Ep1EKJ
X-Gm-Gg: AZFdTZfhQhPoVH711YVlkUgthdDizuI5ZMk5nxJnkM6Y5M6AwMvibkDbVfDWIhI6fDk
	QFcm8okW77e9ATPxUanwz18Cce5U5HO2lg60ebtIg985q6PZh0ydX6JTbPQmi7x4FDJA8xVX7Fi
	WxmPm0AhirCnuJkO5mjaGUxcZE6b9PX8ze3C4aa2t0MiBLopEHzdPOUl8koEaK4ujG4VDTtml91
	7IA7EFKhowD/GRR2EzAA0JbVvzVCxqRbnaRKhAxM9zu3F8ZypIokNqvB2mQ9skB9phJUu24Ebw7
	rujnOIngbwh5NTpSVDgaWPrCEHOL1McrZYMLkuiAy1oAmbqjyyYToo5iCEJtNjaubATYaIoboGo
	vh9PXp6vQLDfR92KV78DlTfRwTWKm/2h/SOkZEODx1WXntqEUvtfDAk/Fd0M23CQQZBTEYbHYLQ
	Q7R8lmxdF2gtWLGVgyi2gfOpbNtwuiS7ftMKrHc97pbF7Sc8DRSXr9EsGWiiWgFYTnWXU8gLvWp
	JYBvu9sNrQ7i35L1+Ew4DKrTesgU8l5Dw==
X-Received: by 2002:a17:907:3f96:b0:c55:85f4:842f with SMTP id
 a640c23a62f3a-c55d11fe36dmr222304966b.30.1797009663642; Fri, 11 Dec 2026
 09:21:03 -0800 (PST)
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
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com> <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
In-Reply-To: <20261211163818.108a6263@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 12:20:25 -0500
X-Gm-Features: Aa3M54qsjHjxTqzYDoAfcbGz-mGBEzhz0uwi-ren1SKLZ8ymQQYO8R77pdsZHUk
Message-ID: <CADrL8HVhn9aTT4v9-QuAfbRbyo6M_iAqBAym0xDwUEtsrUHfSA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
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

On Fri, Dec 11, 2026 at 11:38=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri, 11 Dec 2026 10:32:26 -0500
> James Houghton <jthoughton@google.com> wrote:
>
> > On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> w=
rote:
> > >
> > > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> > > >
> > > > If we could make "runnable without an mm" compile-time enforceable,
> > > > then I could get behind the static analysis argument. might_sleep()=
 is
> > > > a useful preexisting analogue. If might_sleep() could be made
> > > > compile-time-enforceable, then we could make the current->mm check
> > > > compile-time-enforceable too.
> > >
> > > I think I'd also prefer a compile time option here, but perhaps
> > > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > > turned off in distros and mostly used for debugging, while
> > > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > > and by kernel/configs/hardening.config, though the default is off.
> > >
> > > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > > itself, as both the current->mm check and the object size check
> > > deal with runtime detection of usercopy bugs that can lead
> > > to data corruption.
> >
> > Putting the new check behind a Kconfig (that generally =3Dy) makes sens=
e.
> >
> > CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> > on failure (and its checks are more expensive). I think many
> > production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> > want the new check.
> >
> > So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> > EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.

I hid it behind EXPERT because the new option would just be an
unnecessary extra decision for most kernel builders. It's a pretty
obscure safety feature that kernel builders won't know if it's okay to
disable.

But if you really feel strongly, I could remove the `if EXPERT`.

> Can't you just make options like HARDENED_USERCOPY enable it.

I suppose I could make it `default HARDENED_USERCOPY || DEBUG_VM`
instead of `default y`, but I quite strongly prefer `default y`.

James

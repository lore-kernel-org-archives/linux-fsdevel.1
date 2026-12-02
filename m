Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235286;
	b=ijdbv/M0GTrodvV5PybaVGA4HXfOgRHn/IpjHvSRN7zQAcfVgCB+DV+kSRVsC9NeOQql
	 2JQDjETDNZ0d/9EEKLd5mKeHOIndnqHzJLaQn6xtw4BsiGaPkmWS5PQVdA5iLW52XHubF
	 n7oufOKKjornSH6ZTsY+VPYzwlRZJLGiDtNuEi5epvKsGWUvLtEYDCjg7nQtqMEG7hdbo
	 lAzZngyQcitWkMb/r1YQ45XP8/unnNE1TX6hfk/y9INNb0ewViwm71iGturkw9QFMzH89
	 fZkl0pjJxq0+i44yVA7bBHu1o5h79OwicGZyDsLRj/DR77pQ4QFNZRytz8VpFI0SSgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=s0Yf8C6yDmG8jkKUkzvJEfMtt1w1iOQvFc7TayPTPEpoZIKOyfRetGzgBO0s014F9MX+
	 j1un3IV7wvegdc5Y+I/8bLd0IR/4YlAaY4YeNno2s3zaBlbFspa4b4XBQVxHL+QHmSYQo
	 lpm77c1nujutubcYAOM7urd+5pCv2qVG+UTYqb58aDvJFyhGQNqlfZAGrA3rqQAg5hLvc
	 2Zqic2vsK6MeZzLaPAEjjfsb0cSWxrgCtaj+kiBHL2D7WBEJQa6MIVKiwXr1VTESgUrNr
	 imGzWEvMXUZvptl2jGK8NDWrsD3e8lbyjUPawRgFvhYz2r6CqdJjmOi+pw7jeAK0y0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758C2606A333
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758C2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c515369b627so1533505966b.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=K3Mmctp8R64cim/mzegBcHaofOuJ7LK3MugQ69o2h0VUjhN9WebwRYZBNwXV5n7a8T
         DiefovvyC0KzIYQcPVOEHzl1TvfLJfXVpxTKENCjEBG+72XKbnfgUlPK+0LSVlLElINc
         aTq51RnGOFEWI8nTTtC0ZXpfpaJzvi8tb9mmtHcF1mNLkllIoNKVrCaW2okPFruWyUpm
         sleUH8hhk8zI/1g6ypxRZKQaR1ToT1dTwzMeEeYwTgh4QjIeSOk5Xq+FriS6rggfoJh3
         0QtAk6GZ4QkZvXma0z9dKcfd+AjDPU3aj1JBBL8g3iibgW8Lc4p2mubfOdgOIwgitlWA
         zkUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=oz4CMKtQUu9Fmlt73ngizhXy080ac6cfwwAqXbLGV5o=;
        b=gk/mSpp4Q4o61qav7OkaEAcHisJXg3Ws29oHr5BYNXjytoCdu7TWNaWNdikWbYBSPL
         Nk+QnBG0JyD404qxy4sO0ANOaYEsVAYIR7lTRCLgayt1zEDAP3OLVIgZ9rdszTuhgJLN
         /iiQDwVCuuBq8OblJ6WH6PQUIBOlv68gbLuAcKJPrweqdq22MFFXUuJs2jmxgwjKH6yd
         SwXk4mv24USQzb/LcFNNr+nNF0wjhosdCBBnszQFJSOUFfHLT3OzZueKZ4Naf17i/eha
         fLmSJGTfsM1dKOU9n/TXwd/zk+MJyKylj8X0X7XQ1kHsa78zzqQLKGjqlvfFpXPc0NrR
         qUPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=HwNg62a8TZof+xIkHUpS3c9POLexjOwTiwkYtnu4RnJq/DkELuLiHZ1r9d8NrRdHll
         p2+LFkY/ZdcaX1+TkXhoPxXmbXVx4rb7QpZMeV44nsK9ftmh0AV1c2/QYCZNwmVJ+E93
         DV4wqNqkusiL400pr5t+FYedLV3+/8ycyKWTxXjIPiaAGRUIdFW2gNwi53rR+r+otbrP
         3QTIpTZ2Vpp1MejnFzaQsTl9Yilz2QYkG2sEdPsm9Dg/VZJYtFqF4ns4OWehrxDmTdIj
         RjtMiS6LFusXMuMlxH439JtgS1oQv6Qm8lsL4pXS9RBqAZ97imAJAYcAZTDZLvkZisKb
         cOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=IP9mHyNsli6hioJS14wYbAQChX/WcJ8vxOQd4LYPsZGZi3Qm1rt7Y+inHQjlHh2KH4
         Ls//BNK/QUmKXqVGPU1wzb831YN6WrKy+3OGKyCPSb+xQj2fs0S5Hf01FNJOd+sWeq2t
         cq4bUmHONUQsKl+J3WsSr/I6VV5c540VaRdceTdX9MThe84mDwKkgrwfeTZSmzEvCHsC
         jzs5NY/Yz6oIYJSuiMT1UY+5NXN/yyZlcY66cDl6BR1f3NbOLB7U8aj48ByvMkEMRc9x
         otY1irdfXeqrAZwqycELLw/lLbtGGbS4cWmaFQSTgMlfZfT35+ycgboDwQKO1wEqx280
         9hIQ==
X-Forwarded-Encrypted: i=1; AL+hErE+1UcF3cKbZutDZEHTkABlpBwI1zMLdWi9dSx6f5MzuoyI49OqyfveFv7E3u/1aUy8oNbK/hKAN/yX0wgi@vger.kernel.org
X-Gm-Message-State: APuU4Z+E0W/DKjIJD4geG+as4SL6AaGBgQ8y19GU8wvxjgwzM7TEE3zj
	yvHXV2PMhb/q/CxWtaenCQ54rLEr9R6igIxPwmh3FEg0RPXWm8hIG6bcFyQJWKDkSK+/kfV4cAj
	60kGCsxtARuv9rAKKOsn31JGROu4YN1ioBA47APY/
X-Gm-Gg: AZFdTZf6EFejAMarp7ORGKcW3yD7kkTrVW7/+KHRbCjlEU++pekllPHq33OVhrX9sYX
	bw8FM8MhJpHJEt7sEa9s+0i23AZy3SjOfTgQSDgf79TbO/fElykjyru2e+nfVeqqZSPyIuAc6/m
	y1mduJnJFLJcV5XY2utD57oV/0qfbSZ3eFI+nCRuQpeYXf6EiPUcs6dNDygZP4IdkUQuR3EGrlL
	JgedsXC2LHejI1x7dcBDkO2cO8FgkA65Jr4i18DyUK9nWiUGajHweLhMyYy+7BtNpAVbRx35v6k
	NdpHLw8ImOr/vT06ta48V9+PTgUJgrzvDORnqlaKkGqvqej/WwMOoVgbclZb9EIuRkexnkwt7xV
	uh560RTxRRDKGW0GaY+Vt8KiETecDr8hme59DMo6nIGll2c5o7GP8Lhc+TjnjmPIgxXwXHYuga2
	KfchlsIAbTlOu9VKfmPjyPw+O5IjHcEj+R2gLddbBgY3oZwaT2BEL0wdIlcLnRBX2RFi/upwOGu
	wUiI6Qx
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!

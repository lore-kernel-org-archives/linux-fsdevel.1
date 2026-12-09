Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843002;
	b=B7ijhxgban7Y/Z9glR8vHlYvE8vQcU0ImeP92o5VUACpsOQLIh9mFyRX5RQO/G4oEx+9
	 PeZOOfufz7iT02myATAaZZFFr3MgkhCsS4UD6JGucEuhS5vYMF0VrUdCe63WwzhPiKZv0
	 j7OxUHx9w3oaJanWOfQPuJNtg5rsEk16tEmJGV3+jvJm9HeBIY7mwgFk1mWkup0U2YpzJ
	 oe6d0RvdRTGQJs51upbjzs44YXS6hPGPOtJgl48x13HhDEVFGBdf23SM4ZjtAx7aaMl65
	 u4+JmiijZ0HF4P16Zoxxv9SJcP7Gc+R96w4mQXOcdGwQY0y1/GB2ldzHJzuH0ItVv4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=wqj5nkHM3vEsQBBKl+uvYAQ2684KnnddhHxMzTnowdppE3zXz3eSjvVzXz1Bb2+V81hk
	 CwW0X9rSeO3lyWG9fCqs9aRQHYxtECFmJ/rpSNN0S6UTaBNUQfwWI7We79T2uPpnHyUxl
	 sYjtyTbNUrvuzf9X6F9h8s04Mvg5Zez8aMrtrgDRRnpt1aJYoNK/CWnp/AETd806HtkgO
	 yfXcLiKNWYuvl1agEtVcosthilKavy3C3NHQmrcE5PujCzcrzN1ax4Z9fFTh2mNG2PPAv
	 EBDZOHs6K50o0X1duEHd9ZLzhrhMXc8NvOsul27q5lawxpZp0BqovUM3mt2aiM/A6mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4171C606A680
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4171C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5552e47aa3so184761366b.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 11:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=Y68kgvdLZ5H340t4RtBZb715nQsIKOgNTuK1/eXDwN6OwdLI5DiIWVju7HUtfR/hE3
         Uq5Tiw70Qks4r4kv7As/CHkvcGBf4LocjWWjTxvTzDXdHyTrDDMJLhowPfiwRln6DY06
         3RSUO0xBcGEQMXpa47p5Li0zNJtzT8DC7itcY1jRK7oDuxekuThklDo1+nNGp3ZR9I4X
         bu3jcevQ6Ss9rGfDA5nbUL4+q7U97QKsfuRzVnDyR38m+JHx+XK3dpGz6lzJTGYDBaPh
         PPR/4Dtt6YcIRXCq1v3CF5NIeeAXsoFtSzx+l1z7xxVtyLhDQlpwVgqssSl2N4bt5Omv
         zfmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=RtcCqfm1yQ8doQawxWk6IlOTXbfH4ieThnup0+3eAZ4=;
        b=IPF8o5UzrXQCXGcweiE1LX+iYVEaqByAQ5zrMk9fwXFe+ktR8qW8GTmjVyTD9WBdxg
         Hkfky73RciHFfpTOgaonubZXs4P3daklY7+XAoy6UltNMr7hrZMf18ESH6pEKdO76Z5h
         ba9J+LhLAEArtgckjX2uZ1gSRg2G1NKlvDt4nVZIn7kj3nEaoWS+rnUHFF0MzzIMFHPP
         VZmPSTKf0zijdaU/GCekroSvkALn1dFmDGlmmrirELNeZXYZAkoCIKTzxNdxD2emmz5H
         5gUTYdclC6IFk55S02DIQgQPOo1H5gjDrjj9Z78CdnocSAJMMk5in+fzYrTYyNIWdWBi
         PlFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=Tv7abzqW9QSqKfNodX4s5PqblU5qrgN44yzORq2xS1+YMBLLK6/IwX3e+LKCK9rh7i
         1wnuaELYKOTdZ/j/NfooMYJENjKvYsg+e3gsfSjnGLxRyIyd6ZjeaR2KRUGXKZB3BI4t
         opQnUx8bCS9sRIWCa/QQgPg7f0kp/z+hDdqzceu0XimN1SjOT3h7zIawUBPv4wnd/LPv
         VSLfQNKGNWDm0aoz8jsSUWq/aXh/el+jNTyWMQSHk8J6P+G6q/hlmmFQ9j47VlhMMdCA
         jH+7MSetn8vnR8FovM6w1HwVQyPCBiogErBmVXS3gaNqMN1GoC1IDh6Il2FrHYe6XckH
         kflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=UJQXZxDRnsPzoilzbUTDWxIR7uFWfIIOIJhWh7+IaA0GuznJMhCGitza+/Bmq3k/87
         KL+H5djw2Ev9ypWAqE0nb+JGc6tBxyrjKTTA7vvXuottEzqasH+Uu/AmxiBFH+JdfdAT
         a3GX21MEwNJwPiqLPejJ7S0vR6o/qUskh61T+V1xAHbK6X3wFPHkm29qMgXabu+49/rC
         WmhnATBGRhnq8FrjfAP3+hz6dK1fzdNNrNJusXrQEYlXg3vEqXqc7LTsjspKHvKIH/ps
         GCyiZwvRTWDvgbus4wWWqmMBdK7PTwcXCt01dUJWz2SXpwhEAh4QpNYXnUy6hKQ1+lw6
         xnSA==
X-Forwarded-Encrypted: i=1; AL+hErEGmkRGZt+qO9KgY/bUzMFvUtxH1npd0YtQWtGAuNp8O9jmxTAfEcUFTAk7JBiSuq9GgXd0J+DF9R5Qa87+@vger.kernel.org
X-Gm-Message-State: AB4q+uG0zYnLv+l4VO/SDaFByjEVBKOoMzzjAAaFinXy+Ky37b1rpEhm
	uwG5LsCwSwSDi9k4JvTKasorb2zj7ul16vXQOw8a87GWx56/MfKkkoohM4rYIIwbDlra3pJGiTH
	0fbU6YhMmLPAjpQzXeo8/rKm0m67PSqKqUzABtK2p
X-Gm-Gg: AZFdTZcVNasjlCyLweN6yQOJ6oBtJzrSXs370QdGpECzakN6TMC/Lo3FnSLs0UzUvkZ
	x2406AasffnUqFu+hm31pVChaFXzFOx3QeGTL3Cj4pHefh/f0Y5K49VQ+lmwjw8fr6QgXiaJFQr
	ectqlJPC63TVzWkA4rHAW8L1rsCJ+VI15/X47nbv9Sd5D+gPECpmpwvgEUiVWo2m3VEJYNewGkC
	aXxf+b5WGEexy8rCsd+15FSAC/gFT0C5a1TLs1cT2yDqys9SHqWLm7O6Pz+6zVuVfabwskRjs9F
	sqRugzXSUvblrNIheyNpoQtR6CjyMkwVArFV033PLLoA6NzGv74mq/N4MP+HqzbzAAQmirJqBuY
	kDYQyyeRLcdAbF/0VPeZ6GFXC0UEDZ4x7YBIzyBpVzVZI0a/+L3nv2pTNa5+ivy5twBCUAnPhe+
	dwXO1BIDJb/LU06Dc7qaNPhF+L4cIND8r+qgFF25psX8xfDH+bgEQzvKqqOOxEDcsOxGcp8tDdR
	miiMlPrS0ZF1IukBz7dUzvZS52DuSnanA==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.

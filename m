Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013665;
	b=I7sXBlbzo50vOvJl3APCZT4iNe3QCqbA2peOMjdSFMad3I0CxNaSEmvtFn5o5e/JtOel
	 Fa1ERJ8ODfyqj+/FlsLOZJgH0UmwvIBlx8xqOl1HGoo1XHiUu8bdx92JNYCv8SbHKR35y
	 kKBIwU2nA05dh5IZCNAr5T80G58PNXVsDq4sPQVMmHF6CZ29FzZiVYKNE3BfPnSpGh4b+
	 JVxQGLd7MPJ1ruWEe8lkGkKtl5+MxC7n9RJJpPRgLXTIvKxSIekZNnLc1UddNPWix+29n
	 twW8I/fWZ3Zs6EhzapVpXSHehTcGHDOz9uuxKIzc3sGDSrJa8TK+IxvuZBboxADu92w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
	b=CbvXPy2BcABURYVM0N/N4DbMn9ZzxJL1O+t8QH4EcZw5bWLyNbigmzdM+XaqCZWBXrzl
	 QlHodjmP99FKGE/0GnWJBV35SCUdy+vKdq28FF3KbcdYVBKk3gk1DpmkT6xINb0bA9Nzs
	 XObvnYPXRkPbDfDxWRFvJIcmh3/cfaXZ+jb0BOBBaiAwk/2z5L2m3NlGtz3mC/bE0aeXZ
	 D8zpGvuWTIDryZzlisJRcZ6C+6D9OXQ/4uzQhbTja2yIw881CDs6x/28RN9vOy1CNw8CW
	 wd0DeFuBZedEPckbBA6f+Sm2ce11jPwsMT5hZRLpXWoMSBBDquTs59Rj53SDtgAshEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6943D606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 18:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6943D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso2668075e9.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 10:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013664; cv=none;
        d=google.com; s=arc-20260327;
        b=nsNArPFwtF4OoxeNZReHKXOb4hug/2NWgUY984va11TmGlQZMOAwbitBI1KlaMqLmy
         GgerylcV5WEnP/X6TF8A/pnLSEBFJ+o1SVDgkQqaiRxlhrBOHXojDsQU9RVdoi9HeOC4
         ctoXlOstp4DyHng5QFM6pnMAQNZ8eXcHBn0tZo4eKGmvf2zYUGQFD+raRys+g0lkPFCS
         BXzq6kwsVnUxFIodICJoC98U+nlMQSLJ2i0A1gKEYkFNJFntAP83Qoz1s/r7xnAEMmqp
         YHnAgy7ZdKiRqPhfXk3CXDQ3PRxaMjlfyKFHBb5DbeQWpcO6H/tAw3xYuGiZlYObTinA
         uR/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        fh=QXBNmDLIt+esUicquaLeY/mhvHi7g9VWhx8aT/GrCsU=;
        b=D6VT3hnrjnSPHp6e+nGG7MlEVjUa3P+9gmqEsbpJhk6fE9uVZu1w45OhUyy/DWSBCr
         nMy3CpeldgqtRerTsLvSKlzbHwljDQbCgpQtjnihBILX9hkAsYT54oh45fJ+L+Qz9xcR
         uBTGmr0xALOEvO0EkEggpI2uGRLpTZh/gFCKA7V56SKo3SY9O44mPZD9gLVpddwGXh+6
         Eg6iCxxG8hb+Y2KkXzKZmVYY8WR2BMW4MU9ZazlkVg7MRfu8jLnX+Pjwd5fYh74AYinN
         8p6iZFmlQAx5KC++5AOUgIj6PRCbbrh0yRuOJ3PpAkAExcg+EeleaFzyfz1Mi8SzPbW5
         sPwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013664; x=1797618464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=scS1LXpIVvkRf2J1OrLz7Ita5zuLHSi5c/iiFdfyUNCfCykD0xd1i3f4H/dWdYihS4
         mgSr1BfsBnYpKyJkW8nBhXWMMdh9nl0AL0ey7/OURBUDFto/cO2rGXksr7dnDS6hhIpn
         b9eq8Mp9nnqlYRoRA3eH/5hNDKeNEg7YC7zMTud2JhteGHGnF9ZMThbbQ/NvJLG9ltId
         g0wN2DEf2Yl9iLsnQDrKdMNoxyopi5un2Q47zRozbGVDwM/OMUNmOGovW1ae7Iup41BJ
         smIYX4Hcx1qJ3k6GXaaM7XJJo/TJ3JIP8Iicm27CT20mWoOpQSRgy5Pbp+RyjC8q3D6c
         WfwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013664; x=1797618464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=rToSBFXZNH52SOhhV58Z733dxI4/zCa4VVBSiFGhDixpzJ/m5s9KiBzS3JYsFgBKCO
         vT0Q8EceDyrSQU/HY6Jyeb0U9WEajxboDq50Qmk1G/msWRpvsgdjlUz+DoyPkA6TXp6J
         tTVH+AYp/UJXeg8sW5q8woUO1QeQ8l+dEw+IM63iN9GAf6814BuqQxsVLlW1AvGmvVq2
         Be302ombBSq+zm/UzFKQuWuDdrn9Sn2ueBrOeTjE1C7Y0F1FJGrFWViDq6Sp00cEQ+Tk
         b+YTrxgmrWAMgUWJAKLjW7o5iRFXrzex8rN0Y2N9TeIAqjoJstON0g0SLZar3f79S/P7
         oKuw==
X-Forwarded-Encrypted: i=1; AL+hErFSFQooky40q98phJnCBzyW5nKyuCvZa2/OFH5Dmo7NENGehkR18pa7GXmgWuhNP0cFTzIp5Pf0JJO3yGoS@vger.kernel.org
X-Gm-Message-State: APuU4Z+JB2h3cRI+OqNz43Gtpeyf/JYA6c1jzVzoticaCveRcyHh8+Ay
	oLvwdKRVZjSyQcKOZomW1hvifqeZS+0+2gOVDohmGi8+PFc2FpvMLaaA+FvQddLTQXkyRCnEtnn
	Z1wH8Nw7QOH8OydIO698AxHfmX45wd9E=
X-Gm-Gg: AZFdTZe1+KZh8GgJ7KE5Ab6YpMR9BUFi0vYOEYolKWhntUMjC32cX9gFfOm1ICHFpOT
	ETL36SYYFfbt3XRkW3xmm+By3ZEmCRnxuf/r3SJx894DBVa6m3GT5GQZmqTjh/HhTgDhJztRmO2
	fpaae0NxB0RvxREjzf2KHBGEJ980lzENRZm6SdlVxPMHzu4hcBgl7+E1EGNKvLcI7dK38rMgRyG
	e58fJiVMc6hivJ+f3zaQW1UXzGvtxruJmjRpIHY3ab9pbAOotXyGTGIC+g3zLQsdWT0xcb09xQP
	CidKq+kRxbKu3sAXmyYVx5BM2DaoRdhlqCHivGqkMR5bJ3P3wterxIEmi/vCi4DAsSdGncThTTO
	CXuWYOHxNXzN+n0ugQVgIClCr6dgUyT8P4tp7fLdLMeU4CT+f2if6cdpqsce+zw9i0WjggSlEGP
	pFVeRMoRMXnnkuMgQrD2NsEjhjz7rjGd/QIDHsObqGABWUn8y7rm8674uhZ/Jz
X-Received: by 2002:a05:600c:8010:b0:4bc:2553:87af with SMTP id
 5b1f17b1804b1-4bc27a4d92amr68946435e9.33.1797013663689; Fri, 11 Dec 2026
 10:27:43 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com> <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
In-Reply-To: <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:27:32 -0800
X-Gm-Features: Aa3M54p__EgNFNCAsHF2U11xt8-pkK9VikJwdJMFLnCFsEB1SIxgQHjE-QY2Z0I
Message-ID: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Christian Brauner <brauner@kernel.org>
Cc: Samuel Wu <wusamuel@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Wed, Dec 09, 2026 at 05:56:35PM -0800, Samuel Wu wrote:
> > Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
> > patch 2, would you be okay with the remaining non-bpf patches (patches
> > 4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
> > your ack?
>
> That won't work. vfs-7.5.procfs gives /proc/kallsyms its own
> file_operations for exactly these ioctls and drops ->proc_ioctl() and
> ->proc_compat_ioctl() completely:
>
>   7627a0f7e81b ("kallsyms: give /proc/kallsyms its own file_operations")
>   340f92d82f0f ("proc: drop ->proc_ioctl() and ->proc_compat_ioctl()")
>
> So 4 and 5 don't build on top of it. Both commits are in the middle of
> the procfs conversion so there's no small stable branch I could hand
> out either.
>
> Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> I'll take them through the vfs tree. The rest can go via bpf-next once
> the kernel side is in mainline.

yeah, works for me, thanks!

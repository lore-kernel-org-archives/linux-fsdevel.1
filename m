Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713692;
	b=FmtukOoDLHX42LF2ZQ0/jhKc3QsMM32AJCnfTMEuwlUgOE0o00jRfape5fy6gBcrZdnG
	 wOvRXZiQ6H2FLjIvCXkveEd/zFHog4TqRoNfgxJKAG8iUNUldqleyu0Dw3amGhNz5cqHd
	 MrePinrlufQNDc7W+GMcQoyTF+/PSPr2FnFQFlsiBgJ3OgXT0Fe9V9SEgesf6BeU34tKP
	 d5eLY0lL2aUuundW0F6HTN419SvdoghGQL2e5McLQe8CeZ/ZruZxzFwI02YSPucoVPlR0
	 9HDtDKFdcU7twu7bEi2i4dvbWrhA4ucOpTEYCF/nYYO8BhWcBohQcLbWvQVPaPnWUfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
	b=z69tx1tVCEfy+eIhj/Zo35QIiJ2FxJeb/J0xEdvAtYDnRTnLDfqCmkU3uzzY6Vi9drcY
	 2jvIUUhouNMQFSifjIKgpZzGAu28Qnzm0yXU9ag7Cgf5iIfGmf6Yx3wqorbFAXleTBO/8
	 +oz2xhF9dEjIQ4P8O8o9WuI3aMhFNkXeHi8oJsp/F9bm+62qQreCNO9SgG2s/zsqMLjsb
	 ShcYFS5RkRwfH4iqZJblNiCaoebTZ6nY4akJMR++ZeSgNwi0qVHMKSaJ0Vvjk7+pQeJVZ
	 7EYiZ1rN6bP/msvi++dPAuYTKSkHOJ98mFWCvdezgepjgGohUvQ+POT1qIrI2QH0Fgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RE9Kl/zq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BFC606A33C
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 07:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5BFC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RE9Kl/zq
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so34161075e9.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 23:08:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796713690; cv=none;
        d=google.com; s=arc-20260327;
        b=cJHNF8IU5Uo47+vmWY7yquSgEoSoNorxIHZNJcIRVw/VGlH2XV7gNQCi9Abck9WveB
         bG0QeCcgwPsVwh1ao2LKiBCmEdUb1HDlnbnUeZaKPQEocA4k3gcLGkgx4SDwKzfB/es8
         RrbhXTh9YSNsVI55nlxmFrWxBtMVYbJlZG6pnEWQLH8ypnjN3+5mTH2g0oAt4cjHDIz3
         c+WgMn/OeJkRMN7g/GQuIS/N2wF+mPkWbS54Coilf97FNsDN9X42Bhc4ZbTb6mA1mXyT
         FyuZyFmQP4bsrSTyaCgNyPIrvSvj4UBZeDmv5dFaelZtCRGaWeDiPhYnUzupXl3pKaDr
         5Wrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
        fh=2GiaDjuy8srp2Rzds+4P4kM58HqqFTi0dfJ2PMroSWM=;
        b=MrvFc1wFvSP3R+p51zOzyanGAjRi3AG4hYbtTIUBr25FhVJwG3PKL3lgXnMYu3bXpc
         C6qiiBQsQcsoAjmH8hLc6zvxExXwLJ2LPTPW6DV9XbTY/N+XGtdbuW2exoCpfVVnW18t
         3OCpfysfbWMI3E/ih1sDXzocO32hYJRsF8JiOQv3QvLHx4sRafZJ25qXQvQVdxyY87ws
         BzMBrxkTiFayK5MtVs7tiIs6TIbocgFLV/19hnT1hqjzLYRAakh14VvfdvO3+LmkWOqb
         N7dtfhBWhZzj6/MGdwF7b6wHrYOgvC6z3PwKz3TJdAkvHzmky0NHg5OzwlqLF8RX+CtR
         J6BA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713690; x=1797318490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
        b=RE9Kl/zq+ifbYkvi0qs3z7aIYaSTju+qL28bsTEnxTKBJFPv/vQ82rumhoZXEddVIm
         Cw1YcSauZJrhyaXecS53faKNiwQh2aCDNvk0SOnWdhqmGdiLeudcL/TZw8Xg+5200koz
         CqsNk3CK18g+xh8TAkG/WG6mil/4/58GJTbYwMQw8gjFOeiS+V8PG2zl0KjdPH69gXRY
         3EIGHKLmex5+3ZxsBNfTT0FhmKSYBTaXUgtzVXNtTJq6jDBZWrTaVZgO2meGSwn9VVC+
         round+07QnyYTnnRHS08BUcJ75ex0HTxN4NioJufpQOwitVeyJC372VvZBaRsOZKORFB
         ikPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713690; x=1797318490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
        b=Gejgl8/7dyqsMXXCX9loWaEz7F3TF/5amv+Ws73FfvfXjdUniKTlG2vqJ9zShdJ5QX
         0n4bSdhBIQaXsIRcb7Hj2ePdzKkmSpNTGIvj5sApG/f76VMPtbiEIY8K1mUajfCCL4EH
         5GylGBAZ67HsQGHuELBMBabJhkOb8ZrqfGRLcj9eKeXkqzazFquXEJP63FgXUKYKxgN6
         /kXl3eb6ZJ0avCGxcQ2G1QgcxhKwwahrjy/WzSwX0OwREd5IQ00xnOpND895UJzbA+Mu
         B2bIb8kCT0VMMstSH2rTzRJpBiY1Ip3/ylMd7URvOxZh64VJ4Ck1ZrjxTEum9ADAIsl5
         qPeQ==
X-Forwarded-Encrypted: i=1; AL+hErGLO+/TXy71DSw7ES8gqzcSgG75vXVQBW+QAC2mcYR2zCyhTWGqJvxdHCKFi4YPNhI9IYtB5yq0VVjn9SGE@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZhOK+iR+t/CEl+EV5rKHCmoiyUUv8Uexr6iXoT98mlCw5tJ3X
	cGybc0lkqekBn7gS6VvH7vIw2CAsZef26YOP24byYbS9NSzRm671UBDbjWHDNns15CWWr8K3LIG
	zbnjdNALG9wS8IeutZF8mEuKQCzvg1mg=
X-Gm-Gg: AZFdTZdZEOm919ZcfY2wAZc9jsgdd7AwZoj0aaJqTOHSv34vGUyv0HCMlrmZMO5sEMG
	xEaxlbL3A0SiF+1puqSB9dH8S2RZVmkv8TpV3S4jSDiakyS7RTv/2zL8QCyaLm2h6aTxZISTNVT
	UYmstZNBsEzgjCoOvgWoA+VTT7IG2Cldj/DNizJkQDSm5PX2HPBE/N2a7HkaLArzvsxlDj0t0/a
	oe43ebyBONYU1jfbml6GjrLUkjTB2+Pt/IwD3GfGDw1Fl+U7lJ20EWAwmKY0BrqE4XsJ5VP7Ao7
	8nI/qwxRG5RBTE8eADbiznXkv3SaNRv7dt4ckviQ1AtMM/VO3Ekq/rUFJCPOB/CbfuIyJxCI34X
	Qt3+gr3rM1gNkEyrx81Aha/rVbdJpT+JHOg==
X-Received: by 2002:a05:600c:3544:b0:4a2:1050:aff with SMTP id
 5b1f17b1804b1-4bbeb8bf40bmr259390545e9.6.1796713689879; Mon, 07 Dec 2026
 23:08:09 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com> <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
 <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
In-Reply-To: <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
From: Henrik Johansson <dahankzter@gmail.com>
Date: Tue, 8 Dec 2026 08:07:57 +0100
X-Gm-Features: Aa3M54rNSD9kddC3-dMjFSy9BXaeLvHiIeiVF9qprgGxqw9LceASTSaWUBPntbc
Message-ID: <CAKOF694nj6Gi4kkpQC4oj4c9nJVyaSX7N-g9L7ORwvuR4Xr9cQ@mail.gmail.com>
Subject: Re: [PATCH RFC v2] io_uring: add support for copy_file_range
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:09=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/7/26 1:56 PM, Henrik Ma Johansson via B4 Relay wrote:
> > +int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags)
> > +{
> > +     struct io_splice *sp =3D io_kiocb_to_cmd(req, struct io_splice);
> > +     struct file *out =3D sp->file_out;
> > +     loff_t pos_in, pos_out;
> > +     struct file *in;
> > +     ssize_t ret;
> > +
> > +     WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
> > +
> > +     in =3D io_splice_get_file(req, issue_flags);
> > +     if (!in) {
> > +             ret =3D -EBADF;
> > +             goto done;
> > +     }
> > +
> > +     pos_in =3D (sp->off_in =3D=3D -1) ? in->f_pos : sp->off_in;
> > +     pos_out =3D (sp->off_out =3D=3D -1) ? out->f_pos : sp->off_out;
> > +
> > +     ret =3D vfs_copy_file_range(in, pos_in, out, pos_out, sp->len, 0)=
;
> > +
> > +     if (ret > 0) {
> > +             if (sp->off_in =3D=3D -1)
> > +                     in->f_pos =3D pos_in + ret;
> > +             if (sp->off_out =3D=3D -1)
> > +                     out->f_pos =3D pos_out + ret;
> > +     }
>
> Let's please _not_ touch f_pos at all, it doesn't make any sense for an
> async API. Both conceptually, but also because it can race with other
> users/writers of it.
>
> And then the usual complaint on requiring io-wq to perform this, but
> probably not a huge issue for something like this where you'd presumably
> do larger copies.
>
> --
> Jens Axboe
Makes sense, I'll drop the f_pos handling completely and reject negative
offsets with -EINVAL in prep.

Before I send a v3 (dropping RFC?), I wanted to ask you about the two
small questions from the cover letter:
    - failing IOSQE_IO_LINK on short copies (like splice/rw) vs errors only
    - keeping audit_skip =3D 1

The current implementation on those two seems correct to me at least.

Thanks,
Henrik

Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797624118;
	b=5qjoXkxasCfFbZRuwiZ8fUAVYiSYEK4+wBSY4izS392FMvADai3GkmuI4OTWWg3WVrzA
	 o5m5fWglk8/8pSDeiAjs3nMrACLB1dtjnaSi1C4dELjbJRFO3If5GqdcyIsRZAwtjWHtD
	 jMa7SXp4ZnJLrGMXzwVzAY0hu11FpXm0Qv/qRZ7OJJhY25YykHRUeUDhAx9skRlKglWHF
	 7+UAr2eamBIK83a7JYXO3HF/vSuD9ujOgIgmJc6UpMCvk/UoVh1PFdj+xBUL+INefIy0s
	 f9jmtYHDOaNJ2uftUqY96nz6OmYRNK/Zh+jVnwWEu+Qz8b7awHs9fixrW6unIQEHyMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
	b=PYyLs8OZfC3XIa4rDoE2OwSkPEwMkj+otrtx1HigVmwrRhJr1EQpsmm8CVd/2KjHZnfw
	 jcO+HSr9puDoxgHoP1K7hxyD4EjRUYVZgk3MG6gfmWQuqi4zflVf82bcXPNnqE1Q+ez6H
	 n5IT1NiRFnlEByL/uhx+IM+JwjpNchcgTT/t1RmUIex9VYIyIfiBMepxtAqiuabTCRtnj
	 4JQ+ip+vquvTxboOjcgBkgMEMzvj0Ne6v2YRSWmXf0x7lKZszaOBHo3n+TObIYVvNfRXn
	 pwXxZPAS4n+NTJAHaB7XUisvpzQTrujxh9WZ/7zq3b6Z+dKtWLWqHrPj3nbu6aaFWDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCh6xXB4;
	arc=fail smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F64A606A331
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 20:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F64A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCh6xXB4
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so3479473a12.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 12:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797624116; cv=none;
        d=google.com; s=arc-20260327;
        b=hQDhKzx5kw+ijQg4No4AGkcUkm17a2HTdHjU3mkmN1dTwAGeimqmGPeqP4SxUsaKfd
         CDWqMZjNqcgVciHhakyWSMFy8xikJ7AbIZ0B2dZf4ak9jh7JxguXYlTBn8rTfHyQ0pdC
         6SBligba9eQO5vg0khbQyyFEDqv7EMrXJipfin1W5Rvihv3PeL2q06hJ603MdRUtO+w/
         WTyKX/OG5FgLfeks+wc/v5xaqcq+Z98XElC/gBcjGURd8BcJ0sR9gOckL02RqaXR6uy3
         trVp00a0xICvR0gaq4ioBYV1V9KjNmQ0hcW1zzGSe5UU1/EaXmUn0QqGJ1LwAvpIHfqE
         DLsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
        fh=WzAWXtTSxr8BkHMzknrVXdJ3ARBKocTCl3wdKYsVRqg=;
        b=XWeCeV19gyu8E9nsmcCNkG2HG2vDWxWvj4lgDHG7DBA7US//RRtNW8lgzWKfTbHxYg
         ZRYtcCm6+tZmBmGjQi+6JCGf8JBOdv+jUOuB9TYI/wh8qUUiuLn36l7LhQ0UeB9TkI/N
         wzY5iLcfmJ2ND/p+lbUhfBXPTMKP7j+ob0brlL+YiYJMeuG03pK21k5ggF4hX0ZQAaox
         Sa3c6B/FLVo52DAalOyFn4Q8aPPvg9zcqo+8P4i1wqdSYhGp4DCbzbvhtV1/Z4tmYWRw
         uIqByr0KUJ8USnbjBZy59kOdhEmRNrffbzKqtU6YfNUehisi4JvO0Dx+5mhuD3QTbx/e
         O3SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624116; x=1798228916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
        b=dCh6xXB42bO9nOr8rpqiLFdTjBpNI0JSMpYi1qs0R7Y3nUo4GbycX0aWP0HD2/FrZW
         sHKcQU4eTUj4HY9XKyfuNDn3sKgGFlas2O+QkJofbKPqIuJjweDYsq/f5fKRUbG8Mcvf
         dzdlwDW19Htp1T4cv8KGeZLmV/hcZaSHhZ8MdarcNO29rqRcQ16vz+zTBEsaA5mHinLx
         jioBNyB0JQsfLkG5oZ5Z/i8xzfEYzl+/3uff59iNxKVvwyCxWTKp3swSxHilWxijMzE1
         qpTCF+KUTEz6Wy1PugGzVQCrXJ2qW3vr2s/brTySF9vAS9rDZfzjwfxb8EIIc+U5UBk0
         166w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624116; x=1798228916;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
        b=EJrrZueyTvHjf/Q0rEuXCTr/c8ZpI8yn7FUL00vPfZFjF1QhWY2fLtqMgLs4Wi9m4w
         NKIZr6CDGStCipaungMtJR8l2Z59hDgSrqLMtowg2AI6qZjC/7yYOvynz7tFlAR4U7SQ
         oRQ2X1Ckw1oKcQugJ8aUWB/Thd7j0pvK8+3q4teHZP4ERHpenoSXIY+veclEwbuU5Gw9
         ewLZFpCyQzATsXjV7HlUDePB68IpdyhKzT+Jt9fDgjsn6gAjKussYz1ZUGjU+1kIH0+j
         JGVbG52pVJrxlw+KubZSPei7X17Wvkblb+BTTc1ls3M1BslBYPOY/PEpumDJCt9WeDeo
         nvjQ==
X-Forwarded-Encrypted: i=1; AL+hErEycXU+PvSGz2NefLgAec0okzRNqCU1V5larcZ3MDffKfP3OY91ruTEPY7b2iEv8GLSXfg0GWvaaCH6JE0g@vger.kernel.org
X-Gm-Message-State: AB4q+uFfq07PYS+jOdsiADpF1HIBiJri9OQOb+Vy40VAeEpNU1uelNVA
	x5wT01udbQXrYOsUzOOWMjAUb0kvqPmJds9aiG3Vz3UtLNDkHDWDtBQ+yAswQPulsbQR6mDYcry
	PgCjTGYGLww/vse7alCnRiwbBVj4M07Y=
X-Gm-Gg: AZFdTZdPfJcO8LPod/AFD2GjZA+kBq7xiEw8Caa7Y01xuxDU9TT/AyO4quuPx00Jtdi
	D3S+dAXZThhk6R7raRbfjbC0lfhT146QXcE1ImyoXKWkQN8SaKB7PXiyUx31AbiZ9PzOwYTxGdi
	sVXutpxr9WdE2FSzRp/ETPv4/AriEBfvsuAMQ7BVaWp5ftnMI7DqIPok71cCN0TH93zqCIoSrKc
	AghhD8xpeIkljsgqocKyYdKr6qBpcOwUrDUHl3jPF23+EgTd+cCt69OgvsjK0kpS+bGLtNNoHS2
	vYGZ3RfHVg11gag2ZFYexzlV+d1+SYCJXZ4xz5h+ax04qkMXWKoxego9dwMCP4bRSmI2FzlQA3X
	dWn5BzwhsTt7g771bd+K4/zjhUB6w93VzN+2M2EuYBpb3MUjBQre6bwmT6ABPzIkcpmoeOw8OaM
	A2Oy8yoi9szajCV5VdIQtguGuqCEUi9xb9qeeZ
X-Received: by 2002:a05:6402:ce48:10b0:6c8:4534:b242 with SMTP id
 4fb4d7f45d1cf-6ccaf49830amr1693043a12.13.1797624116096; Fri, 18 Dec 2026
 12:01:56 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org> <1797586802.7e8df8ff7dcb51c0@bacik.io>
In-Reply-To: <1797586802.7e8df8ff7dcb51c0@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 18 Dec 2026 21:01:45 +0100
X-Gm-Features: Aa3M54qpixCJHo4zIzUBNoB5hzuXkzwE0ophY3jLl4cfJKzitTkEzf8vmvz9VDQ
Message-ID: <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
To: Josef Bacik <josef@bacik.io>
Cc: Christoph Hellwig <hch@infradead.org>, Miklos Szeredi <miklos@szeredi.hu>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Chris Mason <mason@kernel.org>, Chengguang Xu <cgxu519@mykernel.net>, 
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> On Fri, Dec 18, 2026 at 12:07:51AM -0800, Christoph Hellwig wrote:
> > Leaving the knowlede of file system implementation details that can
> > change to the users is a horrible interface.  At very least there
> > should be a file_system_type flag that the auto behavior could be keyed
> > off on.
>

A file_system_type flag would be wrong for example f2fs with checkpoint=3Dd=
isable,
whose ->sync_fs() persists nothing, so it needs to be an SB_I_ flag.

> Yeah, we had this conversation a while ago, and sort of ended up with a
> "play stupid games, win stupid prizes" thing, since encoding "this
> syncfs does this specific thing" felt kinda silly. But I'm happy to wire
> that up and we can argue about that first, then come back to this.

Josef,

Your analysis of why ext4 nojournal is eligible vs. why ubifs
is not eligible gives the direction for the name of this sb trait.
Something like SB_I_SYNCFS_METADATA.

Anyway, if we go that route, which sounds wise, you can
have one patch to add the opt-in flag and fs and let this
patch use it for auto instead of the RENAME_WHITEOUT
hack. and then no need for patch 3.

Thanks,
Amir.

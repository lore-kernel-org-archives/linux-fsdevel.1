Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087748;
	b=RDa6OyfwC+kziwV8ILvtDUEfw+LB7jmSjTbl+dTT3RN4d4oMBeBXBm4u7tkbLgn0hRLo
	 YAdfgl1o7NvbB90RxNEyAkp+mi5uAw3ZqzuuURYNIROrfZbaeirrEkAy0/6tkGo8V1DzA
	 hU/YQDmVZj/WQ1EAAdmQjL9RQkGuyMD4b3uRverUR4vUAKh/zMlGzXScvQ+c2TrGL58Ld
	 SKGL9yvg0KGh1EOtw+QHgThV0XA61qJ4dLEhQrCyIEyCUZ/JPLGuMBhkm8kntXFU1nRsq
	 rjgxCOY8xjCL59DDDtgC6MpTvmFdpb+m2lGTECPN5bHPwSSvLHWcxV1aSY8MnBEy7wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
	b=DjQA71rbhPu6qQ74k+TDUoG79sHWgC7nmLddBJhrpkrQ2atPzAdxxMTmCRIjwqWFL+mP
	 RzoaRkC6ONCT/bWiIji4mJr87Z2vdy5zPQx0w0CpSov6T4FapnrsD05OlVXrRiMkD2whz
	 rgy4w4NP5ZwFt/5sdKYCQth+KbsD0uicNG5faonMSlQJWXsqxlJflslFNAZcIjAtHQ6cR
	 luLI5IrwlqbyI4VnTtBaepAFkauhZx4D4ExguwNFQeDplzctn0g2M2nQPEdvHdCcN6QXW
	 aJ/IaAOQY16ferniudHznQoqxfAjcH0i6IXhVhd8POZZlki1VxSSLNMtLUOGcRwgEvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zIMqPc2/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9C2606A327
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 15:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9C2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIMqPc2/
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so2718372a12.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 07:02:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087746; cv=none;
        d=google.com; s=arc-20260327;
        b=mLyzqqfTYFwYalwuNwoNbxaRRUlpRMP1iDy1zOx6a0dfZUzftyuvgLu8Xs9eq7fx4F
         vcHr7KcrCV9soDmJZtZTQ4vCOLVWT8Bn+TTQOcHidG6v3Xf+TS9qwAJOUbF8LwBgo/mG
         zq0CqL3O5DyCA4Cl6dQXNm75Yw044fIhzc8UKdX9Pqd/Tqr+Suz0/nsTZ/NkBRbaY5O7
         XFD3CweK2qnZCHNHqQ8I/CftmlrGm3YQzhnaI0iimC+fw9tNYUqrfjDEMPgS/0XwmXvq
         8t2CaqGuqmc02whpUocjrAXE8FKXPa5ag3GJxNk4hJgIqNSAg+taFsN0BqRKPf5MmjQ3
         W+Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
        fh=qaFjSc5AXSIvWqROeM9+iQJvSqmlVxe6baTdR13PJNI=;
        b=PqEFszCMVpBWaF5v7qs+0jMiJJeDRbWGGBnmUSdNsVolHaWDQLN6JY8Gr6GYiRvukl
         IMAca+CRXb3P58DLHi7ujdfy8txWAV+0XZhan3UiAjD4+oPeWv7B47xjhQ82gAYe4DvA
         /N67u2tbE3FfwVfhHYny6fIWB43SaGJyRHYs9oOFeTX7v8ElZeB7QzwHxRutpv+7XHPG
         WZ0zo2aE431GUwr962yNJQwWwy0ZLghKhEns8ONe/g+pVCfKpJsqblzrWxWRXPxf31xA
         G2KVlcBx8h3AqquDhrHtjhB1jsrdFuCcxxxcoMmTCw8J8YGrXV8COZ595hiNpGBZ28f1
         YuWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087746; x=1797692546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
        b=zIMqPc2/I3rcvQO/hvs3sFanwMsTxJDzJ4N5OUB0Kr5lQ3fQZJgZ+Y0q0dqnRg9YY0
         gEFDJwIuEZrIFXvPA/SBFGZZ0jgqwfpABcDxSbh++OIS6TayQPuFIRdfDyYtapyrljYv
         4+6GhxsOL3+/qinpsX+uM16KVeOthltIv4MV4A7z6yVda/E5rr2fA8ONXSfari6zoXE0
         sKG0dNwiQfELDNj4qBcZyKWhA8MK3O6U3TP2rtuN5nW6ip1MLQ6c/an7pSdq9GDNBcKw
         v2hzJaEYqMzU/98LVll7v3lk3SCqg1NN5h6f4UvhyX/8ktVthuP6j/q0JH9ke9Jon+XZ
         86yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087746; x=1797692546;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
        b=QoE+MIkZIDjMZA15PxrEK/vIgtd/uPPwybyJNqG8r1XhbTNzKhfnFQlGmGi0xpdjd2
         6wLx4UrQJfLn84b8IQd0b1S3ylYfkpLa6PLY+/4pyhjbaSOG+K3KP0iOxrXcC06JUaWk
         5Lsjbch1SvQY19t+uhO+50SWpzBJl7g390tbuiW1K7Im++KkTITZ7B4ugsMm2tEuIjxq
         WugHPYKTD/ZndqIXAd6DGqKd1H0bHXGcwnHsvECnm7Cu1qmpSc+BzS4ue7Dp3omDErrS
         3+GlOZYbZMlbRTv6ESIwJkolwvZsuUrTRLAPDCeT6paGLjbvHwe7x4H4HSZkTZjKfjEN
         phzQ==
X-Forwarded-Encrypted: i=1; AL+hErGnDaHl6D/yPSAZcqhE1jXv/8/anhz7EmDWwp++UwpaJ6Uc10XVkdvn5ZkoReu7HB7a8fx7Gq43w8wUcdo6@vger.kernel.org
X-Gm-Message-State: AB4q+uE3qPxZQ9i1CK4fw5XbsifeQMQzg2psAPs3Q7lBXYa0pXpRFQoi
	VX1pzWF72SvPyryCw6dVLvg8RhcbBMvdouTAcfo9nSmFVjNxbVsDDZG9PDsJC4PcYtjAqz7bwcA
	kFyu0YgUC4HWe5n+qeZaERly7azaR9Og=
X-Gm-Gg: AZFdTZdH4/Qa8CYiumKdnT7bCjln+0r0s3SZI6SYKUDodOby1lo975t1dKFFZnouNTM
	v0FUBMB4OE1vKtbkVUWJMIMWjQcRRd5mV2d7bK0C5ylc/9eVjADguaXciQWkJ2tFdU76gqaRd8q
	U6+fd4CKa8k5WVGLaza3g7XtmURUiEV/qrisCTZ3zh5f3Oiy01b1FiW1ad470mxWZ0O5YeWY+T9
	gM+3fuq5gDqkZpkYQHB2JMiheeVXrhIgglB+sbZ7PiWxImhRWerH5WQcWRlIZ2ihWOBhO480LdS
	Se2RSK4cDnKtxmxqaE49ZAanwh0mlwAvd5Kg5Aw1uMhScmqwVpFmR6KSzFFnVGiSSz755lM98Yk
	i1z6FMMFMmKb4au+jVs5q1HgojJQ9jMzazWyopug4kyB7DgrKsidYoEx2LSJMAHPlKXr5vA==
X-Received: by 2002:a05:6402:2114:b0:6b7:182c:5d4e with SMTP id
 4fb4d7f45d1cf-6c3c282751cmr566015a12.5.1797087746318; Sat, 12 Dec 2026
 07:02:26 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212124342.1477113-1-pointerliu@126.com>
In-Reply-To: <20261212124342.1477113-1-pointerliu@126.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:02:14 +0100
X-Gm-Features: Aa3M54qD9syIrxFAhp5lA8wH_Yz0Gn2nLA6PFEUaDWVOWaJDmjIvZZbMr7_Ws6I
Message-ID: <CAOQ4uxg_UtLjxHjr-sj_4J8BoLLoZfMx0dsy1Zhx-P8nTXT0ag@mail.gmail.com>
Subject: Re: [PATCH] backing-file: don't use the kiocb after a read was queued
To: Zizhen Liu <pointerliu@126.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 1:44=E2=80=AFPM Zizhen Liu <pointerliu@126.com> wro=
te:
>
> backing_file_read_iter() should not dereference iocb after
> do_backing_file_read_iter() has submitted an asynchronous read to the
> backing file.
>
> Currently, commit 48b50624aec4 ("backing-file: clean up the API") replace=
d
> the saved user file pointer with iocb->ki_filp in the post-submission
> ctx->accessed(iocb->ki_filp) call. Once do_backing_file_read_iter() queue=
s
> asynchronous I/O (-EIOCBQUEUED), backing_aio_rw_complete() can invoke
> orig_iocb->ki_complete() before do_backing_file_read_iter() returns.
> In-kernel callers such as the LIO fileio backend (fd_async_io=3D1) free t=
he
> structure embedding iocb inside ->ki_complete(), causing
> backing_file_read_iter() to read iocb->ki_filp from freed slab memory,
> which is the same bug class fixed in commit a63f17c4caca ("ext4:
> don't use the kiocb after a direct read was queued").
>
> Save iocb->ki_filp in a local variable before submitting the read and pas=
s
> the saved pointer to ctx->accessed().
>
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified in QEMU on mainline v7.4-rc=
6.
>
> Fixes: 48b50624aec4 ("backing-file: clean up the API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>
> ---
>  fs/backing-file.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/backing-file.c b/fs/backing-file.c
> index c601b27f0fd3..2f4b635629db 100644
> --- a/fs/backing-file.c
> +++ b/fs/backing-file.c
> @@ -222,6 +222,7 @@ ssize_t backing_file_read_iter(struct file *file, str=
uct iov_iter *iter,
>                                struct kiocb *iocb, int flags,
>                                struct backing_file_ctx *ctx)
>  {
> +       struct file *user_file =3D iocb->ki_filp;
>         ssize_t ret;
>
>         if (WARN_ON_ONCE(!(file->f_mode & FMODE_BACKING)))
> @@ -238,7 +239,7 @@ ssize_t backing_file_read_iter(struct file *file, str=
uct iov_iter *iter,
>                 ret =3D do_backing_file_read_iter(file, iter, iocb, flags=
);
>
>         if (ctx->accessed)
> -               ctx->accessed(iocb->ki_filp);
> +               ctx->accessed(user_file);
>
>         return ret;
>  }
> --
> 2.43.0
>
>

Already fixed by:
https://lore.kernel.org/all/20261116-work-fs-frozen_writes-v2-6-ecc4a2aac40=
e@kernel.org/

which is the correct place for the fix.

Thanks,
Amir.

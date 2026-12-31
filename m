Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735964;
	b=h9HD69UM4ntZe/vO71ezeTFaCQebCS8l6y7YTIBABTic4iEUe/XOOg0YSJ3QQ9LWFSBp
	 yL/igBjUUU5hDeG4QIY1zOd8qWPPZ2aWmmPMaFaAFZp8HkluUHYvAVQ4N5Owicn3NWcJc
	 9JlhmDD7LcJWAxn0m/C3QjLQz52IjHX8CxkPMattCcK7L5w3rogcH6Hm78JHGi0u+zRl4
	 ngLhCLbnXJdL4xtZ1KS0LKBWn+4QkCB4ZQL5vIuEeOq6latGJnxcuq6he2ZbOuOECkqjO
	 +7frgiBdnDV9vwXYkj7ZDegbkZHpGZCTfIZVDMlLaNRYbmEfppVcmG0GFKFn3/mH90Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=u/KrAVUX/I6cfJQC4z6f6i6iOYLLDoAKCvrLWEsJ00g=;
	b=E9TCH/SNbxsBdJWhszJPzyjUDd/zTFb6HMmsKvN87kjAMqW8BHqSSY5hR56UP8rcnSef
	 TN84OaAjL56h4eF+klU8I57qUXHtVZqxkLAKNppk9d0kZ/FzkZSaV5yQPCVgThpqJ39AY
	 MbgvYna3xMdXI8GaYgnWM6U3URgxFCZjDSq+4Vcc2X+s9cECaUSXaC+URR2L16GykptmO
	 BX6frQrCdycEwH69jwvEl/iGsMUI5cd9S7ouEZAIVvKaa5xZG/Z3IL6ATS/GYrp5OXXlF
	 CDCVrU0LLetmn9I9k35p7La1rz9v66ZVDRHrGeQHTs7RGIL1sqV5DkrCUIlgQZS4R5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XupB+yda;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994EF606A686
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 16:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994EF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XupB+yda
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-48eee44b908so4472039fac.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 08:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1798735962; x=1799340762; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/KrAVUX/I6cfJQC4z6f6i6iOYLLDoAKCvrLWEsJ00g=;
        b=XupB+ydaZQBgaZ8u7m9CQSj5duyIhgqnbWxUVNIkKXHpEvFfzUgabJJNtVPZL/jCyl
         x11/qHyNUvIVoILrK/+YiFCLi3Sr9fglxfNhrX/3xsrZ4pYlxhDcIG21yciRgzewvuO/
         AnsDvnLMYgx7mZxYyIMjf5GcLwsSYyz2qq9k3FT82ig/tHSzJgFBGySlU6n0Ny/8sVha
         hQvEU2M5istbH0yoFIYSO5q7BPTlZggghG7PvlqyyrX7rZqn2XqB1KPV2BSEP49VuC2z
         7Hz3yqQ0xlZqk0rN4MK6I3qBfD5Xl2eIyRk3ldtg2x142AFtQMTJ73EOQWWC+8/1VNdA
         SAPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735962; x=1799340762;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/KrAVUX/I6cfJQC4z6f6i6iOYLLDoAKCvrLWEsJ00g=;
        b=2tQlUQvzE1qfXet6OeO6gdaFHSbmBEDOWHD2wtDAHcjTacHDOR8N/UyXuXHaJghakh
         /dddtTeQlS9Rzo3j1bLH+MUHMRsdO91bM0on2Trfq/2TD4Ei8HbhG4efLHWM0s4iFTuL
         xln+7CbcCbCOACxObh50dEgh9DvznpUfIJLmIp5SXGsCdPnpc3RkFStuk1Sn4qWkhVZs
         5f4pqSPuW1CeJiiwsrYRq2JYWVoKBvR+IK5eL/NWTJpf/UtGEHLSoz6L8/Mi/ObAk7Mi
         Q57WRLfwXoHeUlEhcFUEHhEIabJAQmO3iJdD4kp0Xh4IlRPl3omCuq7PlXwEPSc4tITR
         G9DQ==
X-Forwarded-Encrypted: i=1; AL+hErGNixOgZMcy0LpHAOSRsaCCbvLuXiz4fjoQ1eigByiqPlY+Rj9pDpbfeJD5xLAfaMtISrC4iJsLc0NBHEb5@vger.kernel.org
X-Gm-Message-State: AB4q+uGR1bdrJcrHdN3YDolcVbuIQV0ezKEUmi+k/lpZrL4oICfv5O7x
	omSO2Qyx2tIu+7//jeRC/Li/nte/pb8TN3Z5/FRTi2mVSDQ4hUplJ8nnZjSwbPwCRQ==
X-Gm-Gg: AZFdTZcUdJPKaJiLJeorMOd5WFdE5keQky5F1OZiVdR6K9i2ajJ6dPLIMjjiHff7vXT
	rPa4QkPRDDZtbR8k/I9uvBMyXDbAq+SiMd2OG3Ggdeyb/BsJp9Ufpjs5YkLh+y0lyV0+y56O1Zs
	OL6UnfbZQsJjN7Vu+XOrfveQMmfWdcTXiERVubHvgFQU4HYzuYjgCSoP1Qh1YVsomUDNXJh6WKC
	rP+PcSKaVJSjVn20IFqpAV3nTw9Wx4F6x5E0AQFfw+WXkcNVKvpHBGKWZ0ChM7zJJDeydP92JSY
	ToYVWzqMa7ZevSKGoDXtjgyF6QOvXheD8uSaws+LslfhknkxVeEYf3WgFDkKHsnIqeCew+vJ5bz
	rad6deAfjQ4LVJiUazpVWiv5awpc/idOm+3FjfYpewuhRwJeNpmIeWMAGl0E8X30JtX4Rijg2Jg
	J3Etg07KrZI5oaQ0NVSq1gWffB/QQE3kk13oTl8+rn9GXCuJJ+9xz032952MgNUYpftPcBTKUm9
	6w9izdrRNqIL5clTss5MMWfbF9tQ0lVFsA+iNH0NsKoj3di5S5X9/9/208RJWicsMDUeU/PqIAq
	ip2FsRnLTb4dpb+NcTorALgWHr6LOnwHr7iCIUsnejYxCJsnF7oEWua5QK8YR3FgsW/6CvaB8Xs
	MfJX9
X-Received: by 2002:a05:6870:174c:b0:494:9254:5b75 with SMTP id 586e51a60fabf-51a7741b88amr24382904fac.27.1798735962538;
        Thu, 31 Dec 2026 08:52:42 -0800 (PST)
Received: from smtpclient.apple ([172.58.167.242])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b31a3c9acsm23307754fac.3.2026.12.31.08.52.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:52:40 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
Date: Thu, 31 Dec 2026 10:52:26 -0600
Message-Id: <0B59E4AA-3E2B-4CFD-BABA-86873AD477F5@amacapital.net>
References: <104f4309d22e1b78de64d7f2e73f2a9f9e16e91e.camel@HansenPartnership.com>
Cc: Andy Lutomirski <luto@kernel.org>, Josef Bacik <josef@bacik.io>,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
 Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>,
 Sarai Aleksa <aleksa@amutable.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Eric Dumazet <eric.dumazet@gmail.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Abeni Paolo <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <104f4309d22e1b78de64d7f2e73f2a9f9e16e91e.camel@HansenPartnership.com>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
X-Mailer: iPhone Mail (24B156)


> On Dec 31, 2026, at 9:20=E2=80=AFAM, James Bottomley <James.Bottomley@hans=
enpartnership.com> wrote:
>=20
> =EF=BB=BFOn Wed, 2026-12-16 at 12:31 -0800, Andy Lutomirski wrote:
>> On Wed, Dec 16, 2026 at 12:20=E2=80=AFPM Josef Bacik <josef@bacik.io> wro=
te:
> [...]
>>> - Only the process that opened a file can seal it now, instead of
>>> everybody with the same uid.  Otherwise a child could use it
>>> against its parent (G=C3=BCnther).
>>=20
>> I continue to think that this is problematic.  And I still kind of
>> think the best solution is to make sealing be an open/reopen-time
>> operation instead of something that one does to an existing OFD.
>=20
> For container managers that's not going to work because a container
> manager likely wants to do privileged operations on the fd before
> sealing it and passing it on to the container (say
> creation/modification of configuration or attestation data and passing
> it on read only).  If the system only trusts the container manager so
> far, the latter may only have the bare fd to work with and so might not
> have enough access to reopen ... unless we add some kind of new
> O_REOPEN flag to openat that actually does a reopen of the underlying
> struct file*.

That=E2=80=99s more or less what I meant.  Imagine a syscall like reopen_sea=
led(fd, seals, =E2=80=A6).  It opens a new OFD referring to the same underly=
ing object but with seals attached.

Windows has had DuplicateHandle, which does approximately this, since the ea=
rly days of NT.  I grew up programming on Win32, and this is one of the thin=
gs that I thought Windows did much better than Linux.

FWIW, Windows has handles that have privilege masks, and multiple differentl=
y privileged handles can refer to the same opened file (called FILE_OBJECT).=
  We could do this too - put our =E2=80=9Cseals=E2=80=9D or privilege on the=
 fd, cloexec-style, instead of on the struct file.

In fact, I like that idea. I think we will also want bits like on on cwd, ro=
ot, and the results of path-lookup operations that never create a struct fil=
e (all the syscalls that look up a path and do something like readlink, chmo=
d, etc).  Having a privilege mask that=E2=80=99s an independent object as op=
posed to a field in struct file might give a cleaner implementation.

Sometimes a good way to design something is to find an existing system that a=
lready did it well :)

=E2=80=94Andy

>=20
> Regards,
>=20
> James
>=20

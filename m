Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459952;
	b=VK/8XmSNYOvU6Nums21XFFXwtzKju9Bvr6sUhVa4dY07SIEggsyX561YKJagRPqNN5H/
	 jXnlXX09HLaRUZJcYqNX46QePZSDqyjhibC416ti6piPc9q71fdfu+QQHqUcj1Qs5unRZ
	 +AJffhLJw1Gbo0AbFnKDWqY8vYTJjbzVRDZlciEnN0zeQ482Qn9XZaUJJ3wpq3rvCngYn
	 fqY9WdWxQwHoiRJB93Df+Szdesfyo6AeOK0t2wdKlxzpCy2xUuVVxLcJShVJjP9yLbGFV
	 XFwT6CPaYPGC8/VxdikOZyQKwPUPJDWIfa+vqQSTXVoA2I4LhrvHxmyeJImSy6Ic9hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459952;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RjyyCEXlD79xUdc/vCZZM7nOxcXXPE/U8OULsn8GfEE=;
	b=uo5gcwmQ0UM5XUsBpxvz2AWoff+5RfZ9cKBFuzvKXbOLVBAsfxMCDVJq9+KK+yPcIfYJ
	 Zab48dh4g2AIxx/pkKJyZJKnqB1d8T/NP5GK78SPwB7S5ht5l6ZuCJgOk8BxHoqHqXVh6
	 RSSUq8EL/a2Xr6q5SfisoWFV23OfQCaUcMdyXocjXYglj0ZGWQ2TznlBwiBbFbG9n5uxK
	 nhSVSzQwE9R4bhzO3twMnhhJTrXlwKSyctSpqZEP1HMFjgb55KKyD1l0dhJHp/HWHsVGH
	 3wpGmNwaBJdESjOs+JPcoacsKp85YYoYufs9/RDV1zpYPbv7zQThkQA327wXFw63Qsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npEhjdDL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129D8606A320
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 22:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npEhjdDL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6A861F01566
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 22:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459951;
	bh=RjyyCEXlD79xUdc/vCZZM7nOxcXXPE/U8OULsn8GfEE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=npEhjdDL3Sl/vBsR22lhSASvKE6biLzMoc3jRwyMcnOnvzLrOEr4F0xPMcbWq1koD
	 caFYpAMgMXyZuqtfyuopB94uVF7pzk5cpoQzNjCSIspHw2F4P1erNhdkY5gjKGvG9e
	 5ivSj0Dl7oKYmApeJJmHnaqq7w3XOQJ59+VX5ouYrch7wsx1lsTbPnDPEJnb4sA4Fn
	 zY13yjl9BsvYUznFt74j8ODlT39VNYLtvRpvcoFwgkCAuYzxO0ldnyYve/kzxBV+GR
	 4JSTYN1juiogOxA8++Eh3AODCMISVzvm8GVC+FJXuHhy8XMIde8QiC1S1EN0teVLhq
	 FApG1xUb/MkxA==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so1450081fa.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 14:25:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGCgxLnUlR0l05+dmRW6cx9k+th7Y1bV8VCy/QvN5M6oSgcsxUCLArZjCmIwz+BzSjqFJmY3z2/Riubqcjk@vger.kernel.org
X-Gm-Message-State: AB4q+uEqPb4Bjrc+BXDCGRTrS2eJcJsmFAa5clrY/DtbjhWXnqoBwPPg
	EmStitHhtl7MQeBqNVWgnyU6+1EJZFjlFluDJNXxEmV0jCQrSzy897D/d0+FndJFH6y7BJws9NN
	kmzzQtAf8NHqwRMcmiFfHPbu/2ancSJXUuaQU4QBM
X-Received: by 2002:a05:6512:110c:b0:5c3:3ec5:8ee3 with SMTP id
 2adb3069b0e04-5c55ae8ecaamr2557e87.37.1797459950309; Wed, 16 Dec 2026
 14:25:50 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io> <CALCETrUXPdxGt4ziCtn5hkWByap58WSxZXuWRgxx-P0uOCjQhA@mail.gmail.com>
 <1797454996.4f95cbce3746e521@bacik.io>
In-Reply-To: <1797454996.4f95cbce3746e521@bacik.io>
From: Andy Lutomirski <luto@kernel.org>
Date: Wed, 16 Dec 2026 14:25:38 -0800
X-Gmail-Original-Message-ID: <CALCETrXEJdQLaQyiQR5+OejbfB2StSH9dzFg8ioXfOat2e2NEw@mail.gmail.com>
X-Gm-Features: Aa3M54q8_CAz7oI2GbTaECX2GWbboLLaJpZ6M_wAkbivgXSxjvLfUIuTodJUa9o
Message-ID: <CALCETrXEJdQLaQyiQR5+OejbfB2StSH9dzFg8ioXfOat2e2NEw@mail.gmail.com>
Subject: Re: [PATCH RFC v2 01/15] cred: add a cookie for the process
To: Josef Bacik <josef@bacik.io>
Cc: Andy Lutomirski <luto@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	Aleksa Sarai <aleksa@amutable.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>, 
	Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, keyrings@vger.kernel.org, 
	netdev@vger.kernel.org, io-uring@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:07=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> On Wed, Dec 16, 2026 at 12:32:30PM -0800, Andy Lutomirski wrote:
> > Doesn't the fact that execve doesn't change it (and setuid doesn't
> > change it, etc) seem like a further indication that this design is
> > problematic?
>
> You're right about execve().  The new program didn't open the file, it
> inherited it, just like a child does.  It already gets a new process keyr=
ing
> there, so in v3 it'll get a new cookie too.
>
> setuid() should keep it.  That's still the same program, and it did open =
the
> file.

I don't get it.

Scenario A:

fd =3D open(whatever);
if (fork() =3D=3D 0) {
  //  hey, I'm the child
  seal;  <- not allowed
}

Okay, I guess if I open it, I'd better be the one to seal it.

Scenario B:

fd =3D open(whatever);
if (fork() > 0) {
  //  hey, I'm the parent
  seal;  <- allowed!
}

Okay, maybe, but surely the right thing to do is to seal the file
right after opening it.

Scenario C:

fd =3D open(whatever);
int pid =3D fork();
if (pid > 0) {
  setuid(10);  // drop privileges (and check return value!)

  // I'm the now-unprivileged parent!
  seal;  <-- allowed!
} else if (pid =3D=3D 0) {
  // I'm the privileged child.
  // use the fd.
}

To me, this makes no sense at all.  You could check the whole cred,
but I think this is getting a bit silly.

I still think that there are two models that actually make sense:

1. If you want a restricted OFD, use a new syscall/API to create a
restricted OFD.  This completely sidesteps all possible issues where
we need to understand what happens if you seal an OFD that someone
else is using.

2. Only allow sealing an OFD if it has no other users.

The issues in #1 are actually real, IMO.  If I seal metadata, then
read the metadata, then I would like to be able to rely on the
metadata not subsequently changing via the OFD.  But if we allow
seal-after-create, then I don't think this actually holds, as the
fchmod caller might check the seal, sleep, and then update metadata.


There's a reason that my brain dump does not permit actually mutating
an *existing* capability into a more restrictive capability.

--Andy

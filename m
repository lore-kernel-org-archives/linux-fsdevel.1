Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065206;
	b=XbnIV4h7BrFy9gP2uWGU7lYL3MIsW3+6GputRkyqsNRxgQQQwDnd2WZhT853zDMjuQqb
	 ETRr75wTkReCWMabiELhYL6NqLy0n6uHryB920VplmkbsI0gg0Iq5poRhYeVzY985Qr/D
	 bwmokiewnJdGrKmg4kySJq0UU4o0fB33ovH1rhjqCzx4EwRez9Q4+HXuivm2Chd3rMzY2
	 a7RxvW3LXwrzm0PEGl2wydu/EmL2ugxtKIUNyeoRLgc+1xtetm1fICzKDm8jE3vz4p0GM
	 Lq/7mzFEcPk3UOXHRjTvDpXuu3Y++UsmzYwZ+jIw/76PjmShUqzbBDwZAqzG9XmCFjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
	b=gHVt5KBQkAd+Nc9EXwz3w14XkNDiZFwKXp3ethy5rH/kYfaZ8nV+e7KisX2IHnp/1QLy
	 CLTYYhRZeD6D1H6q30hOu0j8Kf+B0klINPsIbmNdfdP7Kpw9kZIjnx9ID5TDqvTuWTum7
	 eqBGZ3PK27pML0OhQlAzVeC47+XaHKyaLkWGlBP1dwv5LTOTzaVUebU0uCOkb6nZYesZ4
	 92ts75IHOKQ7bxY/NptYLoFCkIvZfi3/tKP5l2eNqs8MJUS7WNc9DSNlItv7VG8GHw0XO
	 uAwbSbgloTyljOLD8t8BoZiWxpLIVBcm5Pe8tKyXmj1XAMuVxOj3xCGUI0MAOQdsqCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DDA606A331
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 19:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DDA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso6302658e87.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 11:00:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065200; cv=none;
        d=google.com; s=arc-20260327;
        b=Q/epDrxchU0/8pG7eQ9B7cidcOwe0vEaA2OPqaaJGNmQDo9BBE7/EIVFY8gF3fC89U
         0wW1duHDbFvFTuI2TnkU1/0sk5S504WcLaIgARVoYGZSjV3O5ETgibsh+lnJf5PT+x0J
         LJxfifdDS9t/XOd/RmLmXbFNsfQPYOT9yS0X5TF1Let0S+NYOEzsZB2x7oRUonX4y39s
         61BQzrChHtPZqhpOcY8tDHAzdhPaNZXCQw+VlrJ0GbqsqXqZAM3fZwII+/n1D97wGde9
         gLI23gkIEdTV5zJfD2X+9CNqJzyGigAuvFezsbErj5Z2Zv4kshhLY+NT7/OlB93t/Z1S
         STIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        fh=hWWrcW519++xjcOz3xe+vPZJtMQRqAShu4604UEtwhs=;
        b=Xutp0TPGqV2vu58NlBySDYhRXOwoiaSQL+7Y/Ao4FiTn8+jr/CBhW6MOnvkHf1XOjj
         rq4Nm79Lkk+yR8a785xHnRFSFVv0Oqse/GTlL/bF0vCPNg4R85DhSXXM9AXmm8bvQvAV
         gso3w9+QDZnKtkutL3QW0xrCGBnoYawVgnDONYouX1Wk2jCUEIZ7/q8RdTr7JQpEbEhv
         yLY6lFR+YWJcVG9Qy3Oi8pvGiSESynTjvBYb8TXWexqmGyMKaXIlI3qGwNo1ajaDaapC
         QFr8TEKcHPP78SW01dY4MXoXxXzNmKoL9Kik1nfRLzqR+++JJqNdFr8Sy8zC+gNK+2gA
         znpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796065200; x=1796670000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=Bje+soTQMePnj9u2UBgEDCOMV8On8oeM/tsP4OqG8CL6Iue1K/eM9AkbXspN+lQJZ3
         QW9nAxsO57Pk/Pndj985fkyg6u9YusEvfAfIIYe6YmJE7YAfBONQF4RMfvob98E4sGEt
         thRGmIRQhVqNpQFpUk76Rh+nqiYB/0jNlTyZGPcmSW/bg7isMsRqBmNhnl4S8v5LFeDG
         7eiCf1irzm1L7P103YrZdiWQeFzShoX9sFnfhrL4J0JMu0SzjcUAKuVsUZAoYNVlUKin
         QX3eHwsBn3kA9N1KD2Mx2qfbAobl1dsefmiMUhyqrIxm8J0YTZmg78AGE6BnhEA03Grq
         N/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065200; x=1796670000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=fRFs2pAxHt2PS0qOlU1ASXp1L5DSka+MV10vrB8AIMg3mTNtB5HFkLhPEJVI14F8DR
         EDBz2Hagltk1ZYV2bCp18Ie6FTiwJ92tewgD24u/rF6h9Dzr24NtP4BO281qQPFeGH5Y
         ct6wWEwsDxNVEQF3mbvHZmzjrhndAPXkqj9qRoms8GaMjTvx4RgfD/gG/qTyhzRGwCy9
         Pbo+vPAwdO3+dzYvgzTLP+yOMmQMz22QiudJGENzsONaHKUINlEaHdq7zKxH6+CXbPBG
         ulkOTKZkXNUjAxe7JZRyBaTXzMphluEkoSDqvLpo3LCzkNkfu5/b8ePcZBqG/zKBObD8
         KM4A==
X-Forwarded-Encrypted: i=1; AL+hErFJfUi4uR8uulFsKJ/stAm+/q6xyRM9OmU8XUAAcx/hizEuXOtUj2E8imiGhRd1hPFYvaMT/OFYeo3PKrEX@vger.kernel.org
X-Gm-Message-State: APuU4Z8kvnBqenDhetqc8vKjauq6YaFjPf4Wp3SN0WW6Y2LOnQazlE9q
	cN649I16vvqTnes9OQ5TpCynVHij7QwGQTa5ROmLfxIiuqQHRSlmuI4XYvESumBh5jXxp/fnhIz
	eZ7kLPmkSMDp3iLI8aXBd8IECKcwnEEW9cdyZIgKZ
X-Gm-Gg: AZFdTZehFfpyb/Z3DYE/YwHRGSEDXCfNyO8/6St9a+9XPDeIpIiEw5pe9WZVVN/kAhE
	6AKUwGbvAsE7oGiQAapaoHnakjISU21M+dVDwLMMwNXK7zcDq2kAufWcvmd1FtLuc2Rka7KcLSZ
	8r+OnA7d0N7dh8cj3W5ia2QxddEa+agvS9wQcL6l9tQrk6tHd8WysZms+02aMdVEsQbLDzDTrwB
	cYC4FiHn0Lsu5LYwxmMxvGHgPfY5GxplZQhX6W4VZfN4ETFYTHBB148Vkwa2WmD7rSNUrIARuBq
	WtuygObWhOZU4xSGO97YlT1Ho0y3cEy/X4hBEQSRnfVrsGfa6w+LkVuu+Y1Fw9h3CSHwdJyS4ij
	QdTo79UGxyJdB53rssMdGGRkyMdalBVyUCd0d
X-Received: by 2002:a05:6512:3f0c:b0:5bf:b22d:bf30 with SMTP id
 2adb3069b0e04-5c1bc8466b1mr12059552e87.11.1796065199611; Mon, 30 Nov 2026
 10:59:59 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrV=zSxb6sgA08DLiK2bQovdMEj9ycG=Cc71mLn2C5Pgeg@mail.gmail.com>
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
In-Reply-To: <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 10:59:47 -0800
X-Gm-Features: Aa3M54r7TqyfX9Nbj1U-RY5BLpaEuHTu_WeFEQqMym5W_iCa_Jm4TZTy_nuPGHs
Message-ID: <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[replying twice because this is two different logical threads]

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Fri, Nov 20, 2026 at 09:09:47AM -0800, Andy Lutomirski wrote:
> > Define a whole new set of privilege bits.  As a
> > poorly-painted-bikeshed option, I'll call them eprivs (for exposure
> > privileges - it's a crappy name but at least it's pronounceable).
> > EPRIV_NET_ADMIN: may use traditional CAP_NET_ADMIN abilities (all
> > CAP_NET_ADMIN checks will also check EPRIV_NET_ADMIN)
> > EPRIV_FSOPEN_VIRT: may fsconfig, fsopen, etc a virtual fs like fuse or
> > tmpfs or overlayfs.
> > available, and that my epriv proposal captures much of this but the
> > cap_userns proposal may be too coarse-grained.
>
> I'm rather skeptical about this. It means yet another set of completely
> new bits that will have to be checked all over the tree. Some poor idiot
> (aka me) then has to keep "may use netlink at all" or "may clone a mount
> tree" meaning the same thing while the code behind it gets completely
> rewritten. So especially for the VFS part I'm very very skeptical. I
> would absolutely consider splitting various mount operations off from
> CAP_SYS_ADMIN into dedicated capabilities and I'd have a pretty good
> idea of what they would need to be initially. But new "attack bits"
> don't really do it for me.
>
> I don't think that plumbing a bunch of separate bits on top is going a
> good direction. I remain confused why we would go down that route
> instead of just breaking CAP_* bits into finer pieces and massaging the
> codepaths accordingly.
>

So I think there are two ways that my epriv thing is different from
cap_userns.  On reflection, I think they're actually sort of
orthogonal:

1. My proposal is completely decoupled from userns (aside from the
fact that I suggested a bit that affects userns creation).
Specifically, my bits don't have the complexity of being tied to a
userns and don't have namespace-related evolution rules.  Instead they
are simply a task-based upper bound to the privileges that may be
exercised over *any* namespace.

I like #1 - I think it makes the API simpler and it makes it easier to
reason about them.  The cap_userns proposal could be switched to work
like this, too -- there would be a cap_maximum or something, and
ns_capable would return false *regardless of namespace relationships*
if the requested permission is outside cap_maximum.  (I'm not wedded
to that name.)

2. I'm making finer grained capabilities than we currently have, and
they differ in a couple ways.  First, most of them split existing
capabilities into smaller pieces.  Second, I think it's valid in my
scheme to take an operation that currently does not require a bit,
make it start requiring a bit, and default that bit to on.  I think it
would be confusing if we added a new capability that was default-on
(included in cap_ambient, etc).  Third, I'm actually doing this with
EPRIV_TUNTAP and EPRIV_UNSHARE_USERNS.

If you have a way to deal with #2 that is tidier or more maintainable
than my proposal, I'd love to hear it -- I'm not actually thrilled by
the idea of adding a whole new kind of permission bit.  But I haven't
thought of a better solution yet.

I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
new bit using the existing capability system is straightforward.  I
suppose we could say that CAP_SYS_ADMIN also grants it, but then we
have sort of the same issue as with NNP: there is lots of existing
code, including things that will live in containers, that wants
CAP_SYS_ADMIN and won't know how to handle having only a subset of
that subset does not involve having the literal CAP_SYS_ADMIN bit set.
(Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
confused.  I even have a script that does that for reasons that I
consider to be utterly ludicrous.)

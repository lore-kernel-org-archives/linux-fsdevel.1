Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796921676;
	b=x4gLcN6IK34WoXrAvWe3pky+3SHeyMTzaRuBCDp1DO0vcLiENRw1Zzpg2ssh5MWsKjSB
	 Dtt5FEvA4M8E8WMWOySIaO5xWQfwirSH2u6p8baWEkp5q+VpLkqC0N6QKOjcOYKgosdgI
	 bs1T5WMGdjpP78FTzFmf3H+Kvz1WZIuIx1lShLnnbf0LOU3v563JlF1BiBulRvWpSMbTK
	 pOSsOyvzhXksFGmUKJjWuSDrjzb3ocWDoG1sXMGH48PFMpgMMeuaJgTOpe3YhjGVGcqno
	 r5UeAHSDRRbqF4apzBAyrqPTnnYev9tVIG+sxboUHjFqA5th/FehyZNA+E4y6Qy8zgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
	b=fJAA47AFFydNIOu3hAIASA6s02zNGduWRfmBU2vV5KabHj2YVJD6uBn4qB3ByoA5Nivg
	 dfmDcYXpp61KuMBXwOk76cK79HzUPjEkNgT5CWJ1tjfgl6Uy2dg8+IfPLOY1KQ7cG+wg7
	 AHi7uqDxGcV/0roWXE42bSbU7bc2NP04NGdoDLZRclOTo5JWlk9rygs6c2fDZah9iG6Y9
	 JO9j43cTelRt99EJwFf0YfFqIjOnAMznoS67zO+IdeBSWQKjHHuNbUoX0urjt+oOB18nR
	 cdsbfgZ8OZ8vuMo8z79Sq3q0Aio0vSq6LwSQzoxVu/wwskD3VakP8bnjwcta5o1UnnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FmFRJt3s;
	arc=fail smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2724F606A32E
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 16:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2724F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FmFRJt3s
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so348861fa.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 08:54:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921674; cv=none;
        d=google.com; s=arc-20260327;
        b=gKgshkz0oYi4qyv7I/Ydgiq2hZzVNybJjevczZ9p6O4ykTefeaxHbqSMFrwtJnu4pr
         ZzSmgVucztmXBqRzLPo0b8C33fVglbdVmF5WW4P+CHh41bpalExy6G9/Qmq4+HLtnqzu
         bUbTgRyrdsV5KidZImOEvrBWcl3LJVPDORrOjEclyoynY6FHstGiAL5nvLTug0y3zVkr
         ybcag6JR0+x84X7z4xTGb6iGsNpwCOgFwFv9i2kp6y24pKKEN4IRQEYzr8sAW0uT/eaJ
         oLD62xFCy9L9GKbQwH3cXpSm+P83f+Thv7n6PTA2/6dBVYEnyrkMtk7vyrAKsCJ4qKO+
         Ua1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        fh=iiF6XGqSDG33ERiifv5CA1lXufGG4RgLF1Rx6dOkIuc=;
        b=bIvBSDFACy6sgDyjV6D2weQrzy4z1cEW6sluWmkIx6XCLV4vwyJPnmX3UFJHH3Owuv
         ezdiQzE2/5a+9N8aMdTbbsdoG1HWNELqqbuC5qJFuL2QoXm9PPi5FJ9dXwx4wMjloxVT
         zc0Xr7YGurkDTNHZL9qTX3t8Rx1g2ei4lY6f42Nub/AeBUr24VLzsCIdDuLDvJzS4F2r
         o0/ieBBJoMaQmX2e1aU1/ZdQE5550iif21JqPW55PYhAacMRHSaNgUM7tGe8mWTb3iMx
         Q0gYewhTPCeZa2mlKHnPbqtTSKLcO3TBcPSZile+jJyp2bFcWIFSalxn2mwG9wyJ7K35
         wGRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796921674; x=1797526474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        b=FmFRJt3sySgtozFs0Xke2BDo9f4VXv8R6B+eAbvbCqazxkX3h8Ss9rVntYizB3J0zt
         AF7iHzeQwegvMgv3juCDTxL/uzyyn2WybwigDzk8BojgfAwIsqPPuetA1INioE0xuILZ
         sieYojQ970QuMZd0kgvl7N8lVI2PErUbCLZBZQ3Wu1P3b3wzK7d48oTlAdmPE9noJyL7
         eWa1ldXvZp4GwkdtO7Jp61O33bM+BI7pvVIn1X/uC8f59WMCaab1im/nPIHhDRzxo6P9
         6qr3nQJOgwtMtq5MSi/eDoRZx9A5dCCvGMcolcW9rY1nicigTUj82A1Zpa5wLropCO0f
         5Oyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921674; x=1797526474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        b=KW72Ap3EjLPXn+Ftg4/yzR5ZsZvit4MTGyGq6dD27rKgAX5xAW3QcaFpdJfiKqnoWR
         0dmAyXLBx44sI8XyoTF2Ez+Y+J4fHLSRaxvlafW6Q2OAimC1CwTLz9ETWqyt6T2pkNEc
         jswzQ6mHmooxLu7BcTw9rF1H3P8/2T7L1sWTFPX3WfrK+pR8EE7ROKDBvq2/u+MUj37x
         s/XR93lxy/gX9W96e833nerncwuOAa5qc9co54XWHU3yj8wSEtOtRmM2m5m9tYWm3H6v
         d8KgZ+49SuDRTah/9BzkxfPS5R4T3kq5pSA+vHjl1gQwfdKx94PjNOdH4kvqyhWTM03K
         EBSg==
X-Forwarded-Encrypted: i=1; AL+hErHx3OwWvF90y05uOYiRat2yZhKK9NGVawkHjP+5UHaO3dof/5OACFdwp/hezR4c6/VUf8JickZ3ppyRRts/@vger.kernel.org
X-Gm-Message-State: AB4q+uFnUH/9SU4rhfh571WRcdBoqaRVBCMyoD5uWHGIEMSPJxjPa2Lt
	aWHRRQ8GEQBOKpDL3/WOY/lW82iGmOqcV2i9OaKwwQyBUWSVTykCh2dqluI1EgRvy8IcADgDDO4
	VgQBO1tmhDJrKZGBYLYUF0e1/qUqZs5ZCs2Q+0ppo
X-Gm-Gg: AZFdTZf1YhhnibC+alpc9PK5qZW3s3a7Emyh83Pj7Fhrrw9I+KJfOw9obgg/Oy7OWcY
	zuGTL3cJAGvsMOA7SCpFC3TpAvnje8peIv4AqHrzR616AEkoTu5ekotwK04QukjGxloTbuQZbk+
	ltJHb3ub4GfbWFFCpg9DQmXx6IZZmBS76pjhQ0Rj7wAXLGfhUaCtmZCuyw22ukfHEEZn9ogRFjn
	PUSCqUYSILHV6ujYq4K1J1aU5IZMvLgmNY1uACkI+cHlRevpE9r03E4xCYs07IW05f+hzH81Wgn
	SBuypUKv48T0W/qaht8wHPD9A0tXaWTwUd2hwcpSd4hpDFyXY/ZHA3y8lblnPG+RccuHoFYeB9v
	l00nUn9I7DLiRiHJdCd6aKKhcYyJtxJa8lNJaRx5FQPxHjM30SDA9azc=
X-Received: by 2002:a05:6512:39c1:b0:5c3:5382:e57d with SMTP id
 2adb3069b0e04-5c3b4baba56mr1861780e87.60.1796921674191; Thu, 10 Dec 2026
 08:54:34 -0800 (PST)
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
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner> <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
 <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
In-Reply-To: <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Thu, 10 Dec 2026 08:54:22 -0800
X-Gm-Features: Aa3M54qtDjlj5hSih-09BfoYjzGEPlAsx74bAoIYhEFO6y9h8U-5arXBrcNEZUQ
Message-ID: <CALCETrV1q7_3cWhjcCVxXQYYn72NPytHrkxeL9-AnB92Ap=ayA@mail.gmail.com>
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
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> On Dec 10, 2026, at 6:19=E2=80=AFAM, Christian Brauner <brauner@kernel.or=
g> wrote:
>
> =EF=BB=BFOn Mon, Nov 30, 2026 at 10:59:47AM -0800, Andy Lutomirski wrote:
>> I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
>> new bit using the existing capability system is straightforward.  I
>> suppose we could say that CAP_SYS_ADMIN also grants it, but then we
>> have sort of the same issue as with NNP: there is lots of existing
>> code, including things that will live in containers, that wants
>> CAP_SYS_ADMIN and won't know how to handle having only a subset of
>> that subset does not involve having the literal CAP_SYS_ADMIN bit set.
>
> Hm, it is what we did for CAP_BPF, CAP_PERFMON and CAP_CHECKPOINT_RESTORE
> though. CAP_SYS_ADMIN keeps granting everything it grants today and the n=
ew
> capability grants only the subset.
>
> This means nothing that runs with CAP_SYS_ADMIN now changes. And code tha=
t
> insists the CAP_SYS_ADMIN bit only breaks if someone hands it the new
> capability instead of CAP_SYS_ADMIN. That's an opt-in by whoever sets up =
the
> container and it's on them to make sure their workload copes?

One issue is that some items in the list are things that currently
work without capabilities.  Very notably on my list is unshare itself.
But also ptrace and maybe clone_tree some day.  There is a whole lot
of software that assumes that all capabilities cleared is an
appropriate state for unprivileged software that should nonetheless be
able to access most of the subset of hopefully-harmless things that
Linux can do.

>
> And don't eprivs have the same problem, just worse? With eprivs a task
> has CAP_SYS_ADMIN and the operation still fails because some EPRIV_* bit
> is off. And since nothing looks at the capability sets yet can tell why.
> So with a split capability the task at least sees that it doesn't have
> CAP_SYS_ADMIN.
>
>> (Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
>> confused.  I even have a script that does that for reasons that I
>> consider to be utterly ludicrous.)
>
> --cap-add=3DCAP_SYS_ADMIN keeps doing exactly what it does today though?

I see it as a recursion issue. Today, I can do --cap-add=3DCAP_SYS_ADMIN
to do my one absurd Dockerfile line that needs it for nonsense
reasons.  But if the caller is running in a container whose host has
given it the split-off capabilities instead of full
--cap-add=3DCAP_SYS_ADMIN in whatever new bounding set we add, then the
code in that container can't use --cap-add=3DCAP_SYS_ADMIN, even if what
it's trying to do with it is something that would be allowed.

This is a little bit analogous to no_new_privs.  Right now a host can
run itself with no_new_privs if all its software knows how to work
correctly in that environment, but then no_new_privs leaks into all
containers, which is a problem and is what my other patchset is trying
to solve.  If we split CAP_SYS_ADMIN and fully disallow CAP_SYS_ADMIN
itself in containers, then those containers are forcibly operated in
an environment without the it they're familiar with set.

This isn't a fully fair analogy -- the host isn't trying to constrain
the container by using no_new_privs on itself, whereas the host really
is trying to constrain the container by removing, say, permission to
mount proc non-pidonly.  But with eprov the restriction only affects
container code that actually tries to do a non-pidonly mount but with
a capability split the restriction also affects container code that
uses pidonly but is unaware of the capability split.

--Andy

>
> --

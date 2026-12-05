Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796492302;
	b=mCn9sYnlCnJ3Nf4D9t2hto1SxehH35IpDkj/ErSRm5Q9gWzLtcfzOEzK/zeGheH8cCPR
	 avi7hDxypJngwkjhnyRs9U70iQhvqw0zFEDB9KGPm/o3SWDXKePQr80LDoPkgCncJ7DnD
	 2zzVuV4gvAYx5Z4am55AliGDBMSpw5oRwanbsZZaecomBln8SgoE33SQtLhHMbH2oaDPM
	 rLdqixT8ByegbcbewUOjxkNYDe6Fluc/DQ+Iay6USaPure+6gFJj5nU+aBi7aIyV2FB1L
	 s+Guw62HcdNnDfdmkGWf6nEi+MreWDoge8+EiMsnXwVvc/lkkZbwEAMZtn6X1bKrKOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yxa5l2oKcCKjjGoidBdyqTNKpUIxazpwBWrVzn/orjI=;
	b=GJutUSvlV2kVN/3PORft2BNB2CheioRVGX3P91iHoZye3h/HffHCUHAGeoyqn/GajAmd
	 l7zjx/gxDylYyLq8M4atNd50knj4lf8NmKi5fGCBg0ZlHXS22NhcsjclG5gXr3Ooomuqe
	 g84MLacD/vugrAOqHGofVh7wpL5bk2J1B+dkhMIu36wAa2aBUOjixadj5c89tm0K72HGL
	 wdZNw6SWNKxUnsKITT4Wykaunk9z8eGLtSW941Ckyax94mAXShcmH+gP0xWNrafvftWnT
	 /G2Js7+Ec/5yzKe1ifYmkOrOT4ZyjqWE8JvKWhUMTq6sHbQdH7CfdyFNoi0aLP91GuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0J+cNUzn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A99606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 17:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A99606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0J+cNUzn
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so2945212c88.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 09:38:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796492301; cv=none;
        d=google.com; s=arc-20260327;
        b=WmTb/CSJ/5vqiM9xgYG7ovEpMYBUAhloZjL5R7LGjaQhCFnllbQo2XIcmo4QN7qcBh
         ppItM6DrDIqUjiAfFEkNAWUKuJsVRz649RkZsUKpMGof6lucVnTRD28xtqB32lx0jIuA
         OHtzq/MatuSL6yk1Px2MmAQgIYJbKC5dUvte58KUFS2L522Yc63yHOTClJqXsyzxJg28
         lA+wqGr9pVqj8CQ8BOHW6LFu18Qq2bflqCKwiPuCwruKNzaZ055fH9JE3n/LyzS1RIW/
         W3P9fBjIyRxbzkKa0wogEigd695HALyKIuXJrcE6vl0TgO7/XgAZqLrbLKDhnJtFXAdh
         Algg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yxa5l2oKcCKjjGoidBdyqTNKpUIxazpwBWrVzn/orjI=;
        fh=9u3KdLPR1s/hBqZBk+RlBzCNSYMCXprNikHPoCQzLX8=;
        b=AuXPgEBl2Tcb2bbT9vkuib+V9QpJY8ywOwL+FlorSCmOzDXHsTpnP+NPNlM9i8W8oz
         i9AasbshOH1I0hAZZcde8AHok6JO9Tt74g0I46uEQwa7O1YpHONcgxGDBqD7pJPzZPsd
         fRTb42a8YtG8epUuttgrzAoeF5dg7GEX0MhoERt22c2NaqJ1TXb8OYBX99yqrc5vMI0a
         AbD85PZOF8BMr6F+KBjEe97LEAsrM7YrOesXmw8d1iMRGVIC9lGo37DiWh1ADiGENVrL
         wucOJ/ArVtr0jbtow5HCQwK5oAv47VfGOQkkFXEs35cJcGV+B3tdYj4OMAxVrQ+4eICl
         nrQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796492301; x=1797097101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yxa5l2oKcCKjjGoidBdyqTNKpUIxazpwBWrVzn/orjI=;
        b=0J+cNUzntxXZtSw3Nro9vw2dVKGkc3LafCTqsqwr3+abePQ8DjidM8/h2KF/V/Vokp
         8YY074D51fRF1Bdk/3GQ+jU2k1vFBdDLLNFQ2CRac6Xebjx4+zUSCkbNH0Fk6cxIMm20
         bbwrm2SkTE9Kir+pHJS/OM3jGVzbL8Eup40M6JLTPjrgtul5K1gk4E+1qLE9afxaMId0
         6s6188A3J/eFDDou1nSxCZm3T3+OBW3Af2t7x2vbfUnViVOkU43clWK3SuVYJNGBBaG5
         +pV2aSTTzMnfa/+Aj0G2EY3JKRhN9BG8bJ2PXeHHzOU3bgwI8AF+qdEMl8DYXCHdiUtQ
         pUsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492301; x=1797097101;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxa5l2oKcCKjjGoidBdyqTNKpUIxazpwBWrVzn/orjI=;
        b=qxecpIQTUIWt/iesOEARwTlpyUzuCYiTzYx5ORZ8bSUyowA7UQtHPKvDmqL69bOFJu
         5o4c77V+zGTaoJCP4xn+BI9SNLJMzK23aQupRaD+hP+oggDyO/MnkCsCgnkUFqAO9aFM
         troSAiV7vrrpmeBnOTk2QY4MlBiOKWk8CEx4z6kS/G3RWgWS6fyHxjHcVpV7BsQZvVfZ
         JwLt5d89rbkXckhAlDeg3J+GbPswrzshFT33C5U5zI8O1Rz6VVA70k2DIhcf6VeiEfdR
         gry8sK+H74g+C7aoTg1d/lTKgfWdIZWHy5KB35517RIhAGCvPdWqbS7s/CJY8IRRP0Yb
         TEfw==
X-Forwarded-Encrypted: i=1; AL+hErE2/a8Rf+dJMmfW7bMQJly/L+VaipQWToIYNmxmSq0iZp+d4DAYxYScAaA/UJh129gOS3SMDXtXg9LdJ423@vger.kernel.org
X-Gm-Message-State: APuU4Z/OFI2AGtuQTUfDgzvgeFmE4iqgtyrjavgjwRrhTa8IXLOyFvTV
	G3Sv0/72yB5dDiTutau1LGlRWVxGGxPTyAxLJ1AkjAfm15IHw0gzW9dxZDYEZonWSWhO/x4QO7y
	bpbGXiPrf0PYy2b/DPqxGW1JttgyR9IQ9GHa5
X-Gm-Gg: AZFdTZeOsyAt/70+A/XIPtbW4q/GG7I3ybYcc6kIpOv3kKpIbFpLLK235OPICEQo4RQ
	JarNZSUaacLKZiWJEuITMgPiQ20V5lTPWO5AE4FC7SmAZE+lkoZvscCBaKkmfXfeR6LXz8D8ugR
	F3wkNQ+EAXBpNEfEEx+5sqczShTCXGVn9iVEarc8HvfBKVnpYKoL8D40IR5VtRJhKMJNXfuxLRq
	1381ptkg3ZjLezcC1AZge1fbR7ETmhuOtT5PTpswBdRIka48KjYTPWujnfwsOWRO04lkSLFt80P
	42dXQoCIMS+tOAnnO2YbmG7pUVeR8ja0hJKP9nWa5n6FnjoM1nkXLdoCUyKF65XhYofeP6DzDP9
	AIbqFx/5OAezmqS83YJ9ts3Y/r/907nedoYcvSF/zelm4jJeLwuflxZnha9Io/AJ4njig5whn/d
	Kcvt9q8tqUO7jchgYxfoVRg8kLY+7U
X-Received: by 2002:a05:701b:42c9:20b0:191:a5b2:ef4a with SMTP id
 a92af1059eb24-1b5d7239171mr5621458c88.28.1796492300821; Sat, 05 Dec 2026
 09:38:20 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205132700.3482493-1-zhenwenliang@google.com>
In-Reply-To: <20261205132700.3482493-1-zhenwenliang@google.com>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Sat, 5 Dec 2026 18:38:07 +0100
X-Gm-Features: Aa3M54od2B4heswIIz5z44D089jKCrKdIr1rQSTPpbMrH3PO0D4S8uDuCuUZBa4
Message-ID: <CAGudoHEjY3htJnV8d-K6YsqC6YRHibpmgSXisGMOJfKSdpYsag@mail.gmail.com>
Subject: Re: [PATCH] fs: order the i_readcount increment before the
 break_lease() check
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 2:27=E2=80=AFPM Zhenwen Liang <zhenwenliang@google.c=
om> wrote:
>
> A read-only open increments i_readcount and then calls break_lease(),
> which returns before its smp_mb() when the inode has no lock context;
> that check is an acquire load, which orders only later accesses, not the
> earlier increment. So on weakly ordered CPUs a racing
> generic_add_lease() can miss the new reader while the opener misses the
> new context: a write lease is granted although a read-only open is in
> progress. The lease side is already ordered by its smp_mb().
>
> The window is narrow: the first lease or lock on the inode, a read-only
> open on a built-in filesystem, and no barrier from LSM or fanotify hooks
> (not audited). Add smp_mb__after_atomic() after the increment.
>
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
>
> Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg in=
 the common case")
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---
> Compile-tested only (arm64, W=3D1). smp_mb__after_atomic() emits no code
> on x86, so only weakly ordered architectures pay for the barrier.
>
>  fs/open.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/fs/open.c b/fs/open.c
> index bb484b0..f3a7596 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -957,6 +957,8 @@ static int do_dentry_open(struct file *f,
>
>         if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) =3D=3D FMODE_READ) {
>                 i_readcount_inc(inode);
> +               /* Order before break_lease(); pairs with generic_add_lea=
se() */
> +               smp_mb__after_atomic();
>         } else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mode=
)) {
>                 error =3D file_get_write_access(f);
>                 if (unlikely(error))

Semantically the patch looks good.

I think generic_add_lease() wants a comment denoting what it pairs
with in the open codepath.

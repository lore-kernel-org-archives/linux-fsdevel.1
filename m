Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832116;
	b=DpifuMru/O1GyN5wX6sL7Ffx6Ia68qPIreDKVEgGFKxw0gsHxa3c9zGL3wq2++QvKs9v
	 yD+zUxPZ9Nj4gCfjOOqIQCozpEnXxoxg7NB4Tnw0iBe6jO/lphykH+9iRz3gtUZK3/jhv
	 GbryeBKjVddQAD7i50dZ/qNB+NdAmS2qno3mXFhLfumnFPpHmjNUun9Vyy2/PXwOdG4WI
	 LO4KGs3trceM2mp0D49+7UKLcIdusdKbyOnHNL6lnOacQ8QDr1uvBOMJNQAzYLG/Yhf4g
	 yI7wzY3VuFexLYdM6+DgFVYwdWdXa4tIQyJ9ZaRsX62r+8vFyrSwoq8QRCnX+lUdInw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xtVI4BHZ9rQDl6wFjY0C2exeIEy8YtWJmJea6t+ozm8=;
	b=iYUVEg+W40rYsa9Bc+bKnndbI8A8xUvTlq9Y2KOs7sG6ks99wwKjuBVTmef5iIx52k9S
	 pknnAwPmhIJGjPsYpwKrwCDk+Z6eAZu7FSYJ/6rDByAGegOYaFkS26r2GL+QlYbacAnRd
	 EUkrcOAKKX4QHArWry0RZf0RoR9go4gP1ddPeEnX/V4wPJ+4CsD1+T32b/mgg0TLwOqu1
	 iRZ/31NfHmX1xrjmmLbcPUKUN0QmUrurcho3NHu1MGgcxLwXC/z+kD3BpxZiLR1DYx2Hr
	 vGTwmYmhFexN6Z0ul+tTrEVxh1G+Mm8acR2GkctYqtl+13V8p5m/DUOSo2Mk5+TqMtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=DmlSw9OX;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AFB606A330
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 16:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AFB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=DmlSw9OX
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso1506300a12.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 08:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796832113; x=1797436913; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtVI4BHZ9rQDl6wFjY0C2exeIEy8YtWJmJea6t+ozm8=;
        b=DmlSw9OXLZrdRYkZXdC/gu000q3pPuVP/ipTBeFSaVSCsNfoWmyIdeVZyuUJOucQz4
         j+0SDWPozh3AVM2orOnZSyj9uFLkJpqcA6lvTdE8DBR13Gv/fMTV55J7zpB8mlIbOCB/
         sprKW5akj6JIRN469pWsLTDXKy1de14xILeRA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832113; x=1797436913;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xtVI4BHZ9rQDl6wFjY0C2exeIEy8YtWJmJea6t+ozm8=;
        b=JR9kk3iGW9cQmBrJMUAsk60xsMS6SWrtv76gXHIg9lgs6HbdHZtax2qWEyx6PIlHzS
         V0TTTn1668UF4K+lVAGmq8Nn30sIQXq9s02kPXI4p7YiAKBVLrKYiw3TeDnlm1Fwd1Yd
         BmWEXCV5vwcIiHvVvMnImkMXDI0yzzwQQr9sf/iI/4zs77qavgkQ2SXh4P5GvXisDE4a
         AJj4e39BEJc0/KEdlUgBeg4RtFiXbIMF7xPEWHFPSxacPoyAJ+7r6vU+BNlBc/U1+B8N
         gd16lgPhrKL9rfVlhAP8IpEmMDqqXsuYDcsTse6duBPw/2JQtN7mv5YaNxNCvJLaf+Lg
         j8Yw==
X-Forwarded-Encrypted: i=1; AL+hErFzzWD2YcGRH43EN/BF0kFQy0GD5VImEdfZ0ere1fc2EzeaCKdfyOuiJ1jzUuIhQ0Fx2I7unKwqCraK+h+G@vger.kernel.org
X-Gm-Message-State: AB4q+uGTf1f5tNp/I8nu+u8OXlEi8F+n1sFVrXK9ViBZTtOVehrGAwN3
	Nv8uWXHfHANxIv5wbCa6pIeTgK+IZSaMYu2Ezl+jPACDjPAWibA4FVd3Q4kaNNb+sNTN+S7CtK7
	TvQDiv30=
X-Gm-Gg: AZFdTZdlPxiGuWLO8kpp4g3DLDwawa9J23CAhSQ+NbF3IkUU0n4cMO+vBZm6wKvzKFN
	7yJoXuPwmdpUJSaWrnINrEEvjUjUPDAv0KJX1A5HgcBqC0ZhgkIssSaJEsaMSGj1fnUzdKg0y5g
	V1CXLqW9yuLWbiXg61jdI9VEfz2nRk/zAqzzh8WERAoi4aVgakMOkGQTy2uV+8S1HbQdm2E5zbt
	cveb6Y7gh9u/QLpu037J81P1CEWyCWgIAL/a7JRokmskf14Tm4N9pIbaAjCMeHbI/SDA23wk2EH
	d/xFA+3ydFX4Ch6Gi9eFMLx4gY5hYZU6NrCluQ/lKInqi9yADbWgPBf6vAnUQ1MT4FqIubY1QSr
	KzW9Azcng09cyKQiBDQK7PmkaOpGCV7JvN+KADuogZ+06wWrwlrvoRfaelwum/LeFtphgI2OTx1
	Bu7A3DckFLcJFLlCzTFGW9/6ADDlH+cNWvyeQ9QlcPoVrOTvmps7xRbU2c8AydPTQYmiX3rikhk
	hI0JY57HYkKuo//1gVsSbS/ooAVZ+Q/i3G4T8zAoiwOzVnv+N1WtQjS/S3uEPFaKDfMhv3xH0bq
	fK2SM4psTIpCXExVtxaDLwZTwe+03xnOs+X9ayPiGo7dLch0X/3JsjXGlGGSYInzioRWtFZTlvD
	5HA==
X-Received: by 2002:a05:6402:1589:b0:6bd:304b:8cbe with SMTP id 4fb4d7f45d1cf-6be65e53f19mr2011743a12.22.1796832113549;
        Wed, 09 Dec 2026 08:01:53 -0800 (PST)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com. [209.85.208.50])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6cafc0ebsm864462a12.21.2026.12.09.08.01.52
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:01:53 -0800 (PST)
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so1502435a12.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 08:01:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH8J61iXnU25UbLK9b+QR3EZUt7plo+howJk0v6ffUhnu57lQAsR1G/1DSzRQ1c44pme7m4dEzyuzsymh7o@vger.kernel.org
X-Received: by 2002:aa7:d1d9:0:b0:6bd:2ed4:d0fd with SMTP id
 4fb4d7f45d1cf-6be65f7357emr1328171a12.26.1796832112535; Wed, 09 Dec 2026
 08:01:52 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org> <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
In-Reply-To: <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 9 Dec 2026 08:01:35 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjxbxwWhrnkZhQSuuj4e=+Po1dA7ae5mM4VLuJiMqcQ_A@mail.gmail.com>
X-Gm-Features: Aa3M54ppXImtx9fjKvtwiwFdIJnYBYd8lFp0bJpIu003_l3XgT078NpfSR2OIDk
Message-ID: <CAHk-=wjxbxwWhrnkZhQSuuj4e=+Po1dA7ae5mM4VLuJiMqcQ_A@mail.gmail.com>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 07:11, Christian Brauner <brauner@kernel.org> wrote:
>
> I'm appending the whole thing here so you can just take what you want
> from this. I didn't bother with vfat and ocfs2 conversion since you said
> you had those and they are irrelevant for performance measurements. Let
> me know what you think:

So despite me not liking what you did to that name verification /
copying, I'd be very happy for you to take over the series.

I put my version in 'review/readdir-kernel-buffer': that first commit
is the same I already posted.

The rest are literally "Claude, repeat that commit for the other
cases. Make no mistake".

[ Ok, I didn't _literally_ literally say that, but you get the idea ;^]

They look fine, and I've signed off on them, but I do want to be very
clear that the only one I actually did myself - and the only one I
cared about and tested - was that first one in the series.

The others are automation. I've looked them over and yes, they use the
same pattern, and look perfectly cromulent to me, but I won't claim
that I've tested them or cared deeply.

It's not like I have used an alpha in over two decades and the VFAT
and old readdir cases were also not exactly what I cared about: I
literally generated those patches just because I wanted to verify that
there weren't any strange cases with nasty patterns that would be
problematic.

That branch name has that "review" for a reason, in other words.

                Linus

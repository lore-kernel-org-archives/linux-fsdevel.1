Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797714338;
	b=cYajD+2uw6fx23+O/xYl5ywdSd9vZBBbSC/yh7SkmgDiEpUZcjvtmrWHSJhJG9Ba3P5f
	 mp7vQActPizUs8DpC+0EZMXRtTnExHWBVGu87AumkTk3Z1a+SoqooS7Fj2Cbnz0MuDQBB
	 Ni4Oy9xhn9UNwP1AMaHARrNAujImtg7xJOFC+cbzJaisE+FDZRcFecu473uf8NA5ocdMD
	 ks3uxNbejceauAYQ0jzvVJeaYsW+futRpmPInbOtwluv8+Z8KtygTCtbfjbk39cna6btz
	 GS3JiyvW2FdmF5JhNKLWNZkFFoVRTsrtNItKe1Yv6K7iWeNMQ85r8JnbII+Fu+RsLIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
	b=U4L9yITltIG0TWsss47ywGo/yBDpdhiMqCz7M8YkTXMLrsR7qaDKdqG52VANf6CWUtkK
	 dRDCblOf7liDszeXWxCQkOM7hXEl7yGwqDDnRaRB1I62BbC3ziyaxNU8ENufhqVCByPMe
	 Bcl+zKyr8W+WZwB5lmkbfzijfclmpVVcMOeeQhs3Xy6qqcJ8IqE3YYDw4Gktii9ajVrEF
	 EC0Uo6SOoxSuz9GuIV8WycA4h+6omzOUtrPWhfRV8f498VKRcXFrXzKfGlGBIbDATGgLB
	 9RI3XTXsytdXBCVUTxulxcxu91aLmahMl634l7mXGC/BM3r/L57YWl4s32OQmrZy0bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NjT39vjv;
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D774C606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 21:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D774C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NjT39vjv
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3977863a12.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 13:05:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797714336; cv=none;
        d=google.com; s=arc-20260327;
        b=iW01cRSwEgqjQ4NXH0aY6g5AxPbUpr0SXw6vV6ifnVEWi8Hrele29ER7/fVwyU8W3o
         T9y4qZnF4Jxg+vcPMWz+Swh//H5+6qj0fKZ8L2cm96CllsL0iYJxK1qk6okPPSTxk/VX
         VfuwpeU+LHXFdNX92Y/HM/9LMab/Y/tb3p9YMW2XKLcEpIV18m/Ia88pZLR7yGnV3Ndu
         SiCVeOPuUcMoJ5cWh3maF551szGhl2SeTeatcf3romaz24NzN35p0IsZDrH8IU+mO4zp
         09pyDQN9XHNRlhJi5UyKptOhgxoyi+LX1/JHQ/BgZ348aDfabK7EIXxSCNoAJG2E38Vg
         Jk/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        fh=SpegwdwQPgRzjAu3qX7ewGwd5rWX5UI7I4hk0CSSPeo=;
        b=Kli6/ICv7xBURZR/6as9e+sRgevwFOYR6V49k61xiTkPJGpI9PKHVmFrqJ0/WKtVYP
         r1W9hQara6JSdC0PgGVE/gE56QG45MAZ1LAkVk0NKPVTeSxdqGmtRoMtUxcqabPeQ4n0
         il25DfycyRvBkmAwLWNz9eSXcP0UlsYS7w31qqBquZYKaJ8fEA+OKjlfZlt2YPmPFtuR
         SrNfPVP4kQfq5fe2lLqV7CRzv663d2q/j0cZ8ysArWQ5HAcTvqVkfu6LOnsOcj5YLvNC
         kSY5qfLDHMwwYs83vzZrFKMhyW1TQYmNxHzQBf8iEvRriCKaA1ycjaxLql42gMv1s3zX
         PcSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797714336; x=1798319136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        b=NjT39vjvNX1xzuPEiWIsz5cQu44y7/g0zn2zwABMEgo4J2cOEOvHrGz22o2l4Epnm0
         J0XtVwY1aMW8LoyIhszwv2pJCRKWbWELzOrzl8F+Eykiy75BH+AxRo+UnsDdfVS4pDse
         ct1KpC2n0ly2MF99h4A9TUZrcpXgJ6MlaGP8AMjKZ6A2dw7wtHG7Ix3MoLlvYGiL6+Zo
         0HKe9Pi9rJZMmBJSHhcH2yPjsh6b4tgtm0wQbFBXr9EP+TOMDFLbPVODgk/1ULYwdoF3
         sGPPx3kczKRDxl/2ekAtqKNbwYm7RpHwkfVERCrHHKQO/ZERjq4vtsHvXs4tOOId9wUR
         hUTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797714336; x=1798319136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        b=v5R8m0QtigE+lloihidJODx2R4kbkRjamf/Kg9uxaCdFiDPPVJLoFDkFmj5fBNZh1i
         PQK+h6OVTolvXmPiVVcStp7bvBeuvX0zYqmtihlc19lH209vVSA0pfiPCsHkb/uAim+h
         FKuS80Iby7lN0WT9E/uL1GRJ16T0Yp7Sj9AGpSAijtC1tQouWjmcyq3AEYl7G78UsIkb
         1mkGMM+5leJONxZ5WyR+ZaMiIgBJIVSOeja4m1QK6aOgSTPXOgFj55enMWgt6KzXTWxT
         WP6PvVvXq3adX1h1J8kNWdQPrjzNXHnc74ecMEn3RranhJ7c2rPMaGagIwKM/3WLrlUw
         fApg==
X-Forwarded-Encrypted: i=1; AL+hErGb5goP+SzFDDYn4NXoElHuNPvNxHajXqN/YLbzrINt7QdqypnqhoapIzeEj+pSbEbIVHFA/+RMjwepNcFb@vger.kernel.org
X-Gm-Message-State: AB4q+uGWYZHJ42jgmjgPpQ8yvL9dW0tqLGf9gRJdslIo/xyrom0ANdfM
	1aeYLx9lOn14y8AqFHVSjzjL5jHlZnBh+jUfUvCKIifmkjvYX/ZIzjo9SaxEWjw28euw5GcNfUK
	UQomlkDIWlEBrxP1lOMbBqnuKeozNbh8=
X-Gm-Gg: AZFdTZfTwVO/ag4JYdrYiiqsa0j9fSuZZuUOXLsRhpDN+v1auNP5rEGFxXpqtuYCh1u
	KBzlayyYfagu7rM9DBeJHISpfaQaltOp6tAsfYRkVeIKTBbcZJPPe+5Bx8isz+JQlmb9+jCC7cR
	Ib261i3ejgcLJlq+rKETe9Kkgnkb+gP9B3ZNM/6AlnHEuptFfZ1iGllpiKGI/CvRdSj+8bZwPP9
	85AvfcQVIoSmrxf+LuX6I+DfXEYdQajT1T5WnVfJuqjRrKK0VIHzW+2auWG0Ej4YRKKDwr2a+CZ
	vzOAHMblsZslriazCu9ta7k/wpqFu+zOdfSAH28tura2z7COL+IT4kjhZBJ5H+FsJrXeRZuNBHZ
	ddcrvjYDNExIvpy+59JmLtNZ/EtAC5CSG7A5Nb4jON5JiinRNG4T09m8GPCSky7xkleOHDJ6ylv
	LfvO1hDxMXNMlwVEY=
X-Received: by 2002:a05:6402:364c:b0:6bc:ab23:9484 with SMTP id
 4fb4d7f45d1cf-6ce64494834mr1065865a12.23.1797714335874; Sat, 19 Dec 2026
 13:05:35 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
 <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com> <20261219042742.GB989762@ZenIV>
In-Reply-To: <20261219042742.GB989762@ZenIV>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 22:05:23 +0100
X-Gm-Features: Aa3M54pw8Ez0R9vWkx_d0hHBrjrZEfN6wXZgWuqT3kZYxxr8EfwUWrPG9YDHzwM
Message-ID: <CAOQ4uxg7jLZf2N5x3vmDXMnRZZ_V9Oe9F4GsnN5xyrvGW1ZFZw@mail.gmail.com>
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: imeoer@gmail.com, Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:27=E2=80=AFAM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Fri, Dec 04, 2026 at 12:53:14PM +0100, Amir Goldstein wrote:
> > > +               if (parent =3D=3D d) {
> > > +                       if (!(flags & LOOKUP_RCU))
> > > +                               dput(parent);
> > > +                       return 1;
> > > +               }
> >
> > simpler, before dget_parent()
> >
> >         /* Like the VFS, do not revalidate a root or disconnected dentr=
y */
> >         if (IS_ROOT(d))
> >             return 1;
>
> Careful - the use of IS_ROOT() is safe here, but it's not immediately obv=
ious.
> It *can* go from true to false right under you; what it can't do is the
> opposite (i.e. if it had been false, it's bloody well going to remain fal=
se
> ever after).
>
> I'd suggest adding a comment re apparent racy use, to avoid getting reade=
rs
> confused and KCSAN folks overexcited...
>
> PS: proof is based upon the following -
>         * all stores to ->d_parent are done either in __d_move() or to a =
freshly
> allocated dentry with no pointers to it existing outside of our stack fra=
me.
>         * all callers of __d_move() are under rename_lock (exclusive); an=
cestry
> of all dentries involved is stabilized by that.
>         * stores in __d_move() are downstream of the checks that would fl=
at-out
> oops if they _ever_ ran a risk of setting ->d_parent to dentry itself.  T=
he
> proof that these oopsen really can't occur involves quite a bit more than=
 that -
> call graph of d_move() is not small; said that, for "if IS_ROOT(dentry) i=
s false,
> it will never become true" that's not needed - these BUG_ON() are enough.

Already merged.
I will queue this fix:

-               /* Like the VFS, do not revalidate a root or
disconnected dentry */
+               /*
+                * Do not revalidate a disconnected dentry.  This lockless =
check
+                * is safe because a false IS_ROOT() will never become true=
.
+                */
                if (IS_ROOT(d))
                        return 1;

Thanks,
Amir.

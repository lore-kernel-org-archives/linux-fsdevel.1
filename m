Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797002450;
	b=I4F45zyxXf5FEZsP5Y1dGUuu6U70l1V7jJLEKV1JhXKHUAJTlOwfDv/HtSok/iJjq0td
	 +nbK4JerzfBp+o7b0tq8W3wX3CRboYYcnP/CCwp8yfXj4VcQpOAxf32IyMuS35IBdRULX
	 eWoaSwB2z4vTaHO5j4H/IQ1n1qAn638uyNSZdqE+PrF8gbwYXSlSm8b5AEyg61XKLGqOg
	 H6hddNuqiuk89Mh/Z+YUrGTb501RrwTjP5PpWtSRuoKQOvtg6n123mOhWnS7swNQQn6EI
	 2ifGxjWxJc6p9XR0ZqaLZFfoNqoN84ImNytJKiZOVe1vcRFM8xUwsGN0cSmumNwheBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
	b=blvL847kdyH+7Os7y/W4k5L9gJNce+zsca3dThjuRgWibZ/J0L5ffgqo8G+lC6XFCDf9
	 XPwx992DESnRD4h/d74PxDGggss+kwqxE7z4YJEsLS6P1nhRDKQLK6UzGg9jrFb1jWqOl
	 A4q/CbIYVEts/gSUjnx7FvQndkPKmUqbVErsVXVttGJeUFsxqs2T/3hbWw0Ywly66SknF
	 HqjfJLDsRLwiQvG3vDcRsgSUaYE9o/DVSM5z2WWib77NN/E4JsySvl2U/VqjzS8Gtp4oE
	 RgMDpgrYznFwbuxdO0NFS2K6fs2DtluDzycJN/XwmxXbe4SXdFOLt10HfPgbb3OEj/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SY1B4S4T;
	arc=fail smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA47D606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA47D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SY1B4S4T
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-99e740a7131so384166241.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002448; cv=none;
        d=google.com; s=arc-20260327;
        b=Pms6+b7gjXozgObQap4pwJgZteT93dpUTOHeLoYz8rRQvOYOcNeJ4Y7GNbtdS/ZCT5
         ur3vBVDkWpLlAJUwJ5MOBBTxA5N5AfE4/BMH5W24Kje5MRnwpLi2qkSGORsCjlJTc9Wm
         14LjwUy60dmP+Iwjeh1kimBSCeNm9mWKE9p20XeJo5k2+UNNoR0HVERYyweq6QBiVSvb
         yw3KX38lKzkkWlxeFPlCdjdyOpgyk/VX2H5ObBOwhehGdJ0gc2N81op9Y96YC74SEguw
         /X1H+Lk+DBhEehMO4+ovr7OqKAq5uJ+m/AhBWwklh5+EE0nHCALxVfZxVHJWPK5+jBgd
         ZiOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
        fh=yRgto5IuS1A3z/d+wcajgDWdPaBoDNFf+B1PnkcZwd8=;
        b=N19jBnZyRWQwCJoioMsH5pr9QdW4vrZjvwTHMdyn7D+1RFw6d92I0yN4X1zjwZ3kds
         iSkBcVEz3SgNZDGxIViKdsho7sTJ3+28k06vBGKmZyZBE/nzHQ5OniLmU2GQK2Ki1xyC
         bGjrdOw20fLBjlU0/MfbxQKn7bkF3qcjlg/YJFXJq5GOTvQMAK43M0GTOglvy6fnCczg
         OBCqB9rYS6mXp/RKZUZZttHUqqt6Aoc7x12JesGSUV99eRW1Uynmuv5NI8knMy2nyUOh
         6D5ks/FQm+m2BaIEZ5pAxne4zZHoo9CwnHC5EouA1DYI/MyTCVYVhmDUeu6eLOgpOcLh
         uuYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797002448; x=1797607248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
        b=SY1B4S4TwCwFf2qwJdKb41mp8/jeCghBFkzYY45KFxevEJdzrltiecoupdtPR5pE+y
         oyuReT0iOpG2Ygg4LOxpXOT1i9ccJS7EFx18Ojp928GHrXsQCfyvSOUOKE1lY8Nw7ukZ
         BZrxtyzVXPTCYc+tl2HbpzpJlmnHwyNFRDduTkUaCjiTvYWd4jL8PHTwJJDIpAVPVvr1
         9RsmQxqlCWMRmnOwxAyVt7BJUQoOGsFgW1x6V/oKfr39Dp+o3UI1f/NWGDT4d2oAc1Q9
         Qcomdu6NphiDDQ4u640OqdWbMkSmxVBA9h3Cquwumogs2/hUU8f07wY3AIvxOQxWDpFO
         D17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002448; x=1797607248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
        b=dECSIvOp4ZWFM07z4KrMrvFJry/0ss4Le2fCaf8iiSNSPajt0r4WsDV7xEB0Ao3bTw
         cHE2j733GfIMvLUZd1PNwTEg6I1tnSSVi26Ed98n/iOrdi3cYdcH7IYo2vcOeGuflmaG
         WEwdksnnWPefqfcLfF8PeZQPdeppmX3g9IKcm0CW3lx+hPFw1Ui/hLGTdf02Ojddo3Ay
         scjRJ+YRZDPEn5hdheLm+o2W++FqLOM094zEAtwjqYzsntfaaLbXADWn1eJczxbLfpEf
         MfGOJDJVkXs8WANSqTMLszxQ88wYaD9A8osU8DemlnKbaYA6s8WXELcC0+LwzsLj0kIo
         vXpw==
X-Forwarded-Encrypted: i=1; AL+hErE8TYdDOX35cKllv0N3Y+Y+sBDtbjoDjyFEaHFwMwM6P01uHxmx8aCNfymHSGvPAc6elLqq3oEsp+f9Vtma@vger.kernel.org
X-Gm-Message-State: AB4q+uG3Tmf52xcyjZ0WG33HZjeeqL+zpypCBq99U82yB9ZPLsaP+Fpq
	WVoMZqNUlBbfng8omxqK7ECrHsvq6jGZ95hz/FIkGcEc1VdnoOXkutVD9BgiVVo89di9k27C0tr
	fZ1vRpHV61Uo2c3zNHqdrC3k8IXoXMo23wMv5b4odQro=
X-Gm-Gg: AZFdTZcEXQ2GcU1N9YVOeTvE8RwXPJx44+Uz2b0AM2Vjtf7D3MS0TzGdysQf8nhZ9KU
	Vx+UM806NoUYZXrw//vzTDe1QyFzZOMnIYeLvGFnz0rWkl2zee0PXnhf27MFm9ddEXiu4aY6vw7
	gvgX+J+9kZh33dS5MxPbnGjo2WOitfYydQiT/5k1D4Xy5cQlj7oKKGKRD7d74UT6ah08QnxjFXq
	cum2GFnatCP8bnE7C3z8e4JmmCdnUpvdKLY85HVmWEtHETyzM82J4qFiPWW/nS39vLlezGJECn4
	rUDw7uIJXfFThEPu1IJO40PwRcz56FeUAH+upfg0OKgjU+TVTglB2ezpaF9GoulZcf1PjA1yJ81
	jSTxShmhbiXUQbPacUbbbzBGBhUnAL5l8Vh/vMzFTdanLHxGB9s5DsVBOGkOCAlg/S2Om
X-Received: by 2002:a05:6102:c07:b0:7c3:2f13:d905 with SMTP id
 ada2fe7eead31-7db72d5f65bmr2670473137.3.1797002447654; Fri, 11 Dec 2026
 07:20:47 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209145227.114323-1-alex@amutable.com> <20261211-exzess-trauben-kritik-10249fb2913e@brauner>
 <axwS7OPpClBx8yA4@hallyn.com>
In-Reply-To: <axwS7OPpClBx8yA4@hallyn.com>
From: Alexander Mikhalitsyn <alex@amutable.com>
Date: Fri, 11 Dec 2026 16:20:36 +0100
X-Gm-Features: Aa3M54qlNhaQ2cs5UaA9Ff1Vu6RDZIbUQu84tF8xcD7NIUpWdtodeN8SmoRd81g
Message-ID: <CAL65ydQ7Z3iQUS9MmcgodG-knQ5JR5pjcffi7EdcBUb4n33ngw@mail.gmail.com>
Subject: Re: [PATCH 0/3] A few user namespace/idmapping fixes
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Christian Brauner <brauner@kernel.org>, josef@toxicpanda.com, stgraber@stgraber.org, 
	linux-fsdevel@vger.kernel.org, Seth Forshee <sforshee@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Shuah Khan <shuah@kernel.org>, 
	"Eric W. Biederman" <ebiederm@xmission.com>, 
	Natasha Klaus <natalie.klaus@runtimeverification.com>, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:12=E2=80=AFPM Serge E. Hallyn <serge@hallyn.com> =
wrote:
>
> On Fri, Dec 11, 2026 at 04:07:40PM +0100, Christian Brauner wrote:
> > On Wed, 09 Dec 2026 15:52:00 +0100, Alexander Mikhalitsyn wrote:
> > > In this small patchset I suggest 2 sanity fixes to make sure that we
> > > prevent objects belonging to the user namespace from being owned by
> > > foreign IDs (i.e UID/GID which are not mapped to the user namespace).
> > >
> > > Examples of this principle include:
> > > - user namespaces themselves (when user namespace is created we do
> > >                               k{u,g}id_has_mapping() against ns->pare=
nt),
> > > - all filesystems (in generic VFS code we have sanity checks failing
> > >                with EOVERFLOW if uid/gid is not representable in
> > >                sb->s_user_ns).
> > >
> > > [...]
> >
> > Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
> > Patches in the vfs-7.5.misc branch should appear in linux-next soon.
> >
> > Please report any outstanding bugs that were missed during review in a
> > new review to the original patch series allowing us to drop it.
> >
> > It's encouraged to provide Acked-bys and Reviewed-bys even though the
> > patch has now been applied. If possible patch trailers will be updated.
>
> Thanks, yeah, I meant to reply yesterday.  I think it's all good, and
>
> Acked-by: Serge Hallyn <serge@hallyn.com>
>
> though I could imagine there being a user out there who's creating
> ipc entries as overflowuid and happy with it, and now may have to
> work around this failure.  But it's probably for the best.

Thanks for a review, Serge ;-)

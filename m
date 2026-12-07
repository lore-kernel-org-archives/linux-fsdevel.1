Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653764;
	b=Aviwh0C7Lqnn68WInnTXc4ZCgq8QNlk3o41FmxvAXOkGbJcDmwC2HCOOW+syYkxdw41c
	 8UYlPRfC7iDgGOdTmIvpizcCvkFf1vgAbv7gXAsxm4DmcVxuxupXRBSYFnaz9fVIJx2M1
	 OF5KjVjYntoXy4RM+ionCQXjNnalwBMGErqEeB1/pW/kZZm0XCJpgiNIDLmI94HBAV4u8
	 LSGW1FU4+mtQ4hSZbzc/fif2iE7Xmp9A5dgHJ5THT0Zfa4lbzu4Fyp6gqjtZpp4YPTE+0
	 4H6/crl2xILA+5lk143P4bd5hkAx8bxC8tGIgkrjFfTRU3cW70gmKAeCBj6KJ71dT+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+M8F9sXFob/3r1PmE8U6bN0NNINv/I/axbPAjBbPsO0=;
	b=IVNBe1bfE9z03pSOcuEnIqcejrdE7oLZAcUG5FosHW6exPIagUT0l1f6vozPIaTeQlrl
	 /BM9JZm7xEQLWRQZQeB8lIe5EnjRv0qDV0Um+Bjn8Z+zSb9avOiZ4L7Sz2t1ni434fFBs
	 JWtkN578N9HECz6tnmJ0rQVrtp/kk64JnyD0NQPRgzAIhOoBrkhCEW659lXH3Yy5kq7J1
	 S/tH8b93wLqLkMfI6gRcF00e057GApJ5Trowla/YhB/9F/U0U9w3egI19ODdRDRjrpogW
	 Hn4xkTX5EeSdyZdACAMog7brLHYRDzeUlx1RVG6wc/3LBBAfeEZAdqHXadPhU3P6F2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H9SbZUEi;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B82606A32D
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 14:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B82606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H9SbZUEi
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2826978f8f.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 06:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796653762; x=1797258562; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+M8F9sXFob/3r1PmE8U6bN0NNINv/I/axbPAjBbPsO0=;
        b=H9SbZUEi0wTYPhG1+zx9tWAR+Fh6AzbOoORY3d6uHEhKwr2rpCPRUKYMVmK+n+Pfjv
         dwJ+gEXnL7DrsJXODBpoQWh1xJf7LAxp8m38JXZzd4j8Ta0VeCOmwJMQuJ/5jS9f0tNI
         RUr/51oA0Eqz+3YygIvrbNSm3YN2mMomNLiY7Bpn1Y3T2gdjaVDvC9ZIggJZGonVuqbm
         Yf8n+Ro+sRM/mXoi0Eg1dUiU3mWVR3rt8rV3e5CbPdoOgnwwJ14HEB3GcON7aKbD7ECG
         1C3WGGO19fgMLaD6K3xG+IDPCm2nr8ckqC0nVh3WFPF3nPDKZbLpFK+eC9MsfkFMeywT
         riKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653762; x=1797258562;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+M8F9sXFob/3r1PmE8U6bN0NNINv/I/axbPAjBbPsO0=;
        b=z1rmgb6orWD1I2Q38+/UkH1PPaRZ6BVRiLJr22N7Ydzt/9DDk9dCVJGX7ydyu6iKyg
         w7F2x3pKBRt3Jq90At1cfMjgnNmkUqGf7lP7J3q1kV2eQqliWA7At1ey7NgGtsXZquYU
         fhnXuj7hzdNfy7xYM7sL1+cPylxwsovsBsLtbuYnN4JAHf5cbzCYWxeXR/HobYa830kJ
         O7l+7D0t0bW3hVqmffYFDqj0W+kcmzdHiFcWlqaGkgwbPhEH6K5+0Hx4VVkr3j7Bq4Wf
         P9PGGsDEIZ4d9OeEav3oP2od7PsUh+zIvFo40nmQeImPT3BHRVK90yF8m89IAvjq+0GO
         fI0A==
X-Forwarded-Encrypted: i=1; AL+hErHfz0If/ymQBWQw4xTxT7mYdQSUFLT/dfOyaFiVs+eCh9e2rZdCyfEW3WXvRMbD91N2Kx9bx5NG8mWZEeWa@vger.kernel.org
X-Gm-Message-State: APuU4Z99YbjXlEPvTyDpE92nElM0y5K+XJHQ2fWDRhTaGEJpsXvyfV0D
	lxc2t0zocoFPYzYuRFChtLPUzfBSVvKeD4ndVpR2TT9jcfj70JsVMzl7ORWdl8DPDWvi
X-Gm-Gg: AZFdTZcZi3iM6AAgfgeyMUUHrkxItz4S0kQmFjE5Y7GsY5Gyxj8lDaSuEC/VG5+r1Fe
	VrIe53c0ujd4CqKhMpcrOPjRRh4G9RM6rAyUXvdObVG9IO+oe3gO7+Su6pBkRVPcNgX4G+WiRz+
	Ye/ozwPnC3U+EB0KY2imfPVAUljamsBwn3eIkRdR0FMGezCOFQ0xQumqEWGAT7QAT06H26T69kV
	INtwkdUAV1JuJ9qt1tkpDWXf4+81OkCq75fkL+YuxbF9LmacL39BrJzNubBxc0q8VzJDqR11ZW3
	jZyqpR5IzL7Jw3XJvYzKFIIeUzxTg9OJnJA17rc3d8HEPskhtXKE38my5twrqD8LwMlbRmL1uef
	Ta5ozQZL/N3loX/BhRF+mDLkyMTZ3YFVEveYzaUjT3hQT18f9/fpRLIB4v1+9Vaj8khxWs4wgtd
	ofDhUnQep7XBT+HKOnWa3UuXuZpKeZCnyw/sCQELsJemaB+IZq1Fa9yPibO73FOVpjZyRXptntw
	OO7mPpwEwajNCGu27Eb0iB5tFpkuy008aUdbdpvfq9azVAWBnc5vZ2H2F0aJNsY2t+N6TB4BuzK
	Lg5+AXxaJ0xbm0zIMUSw3kD6yhL73aT/yQXXsseRewdzupiME9XislgVlIDwYe7C+2BeBZGO5Y+
	0X+YfWMrR35KwXm9z2xfmXFdOOU8E5K3iwon4jN77K8IY3JVRMauB3FVA
X-Received: by 2002:a05:600c:620b:b0:4bb:c9f8:aeb with SMTP id 5b1f17b1804b1-4bbeb6ece1bmr197948245e9.1.1796653761931;
        Mon, 07 Dec 2026 06:29:21 -0800 (PST)
Received: from ?IPv6:2003:cf:572c:2800:b917:6cf0:14d0:3cb2? (p200300cf572c2800b9176cf014d03cb2.dip0.t-ipconnect.de. [2003:cf:572c:2800:b917:6cf0:14d0:3cb2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm404061985e9.8.2026.12.07.06.29.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:29:21 -0800 (PST)
Message-ID: <70ae462e096720ad818dd69bd4f55af233e892c6.camel@amutable.com>
Subject: Re: [PATCH v2] userns: skip id map lookup for init_user_ns
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Li Qiang <liqiang01@kylinos.cn>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, Alexander
 Viro	 <viro@zeniv.linux.org.uk>, Bradley Morgan <bradley.morgan@linux.dev>,
 	linux-fsdevel@vger.kernel.org, containers@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:29:20 +0100
In-Reply-To: <20261205095025.185272-1-liqiang01@kylinos.cn>
References: <20261205095025.185272-1-liqiang01@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-05 at 17:49 +0800, Li Qiang wrote:
> Converting a UID, GID or project ID in init_user_ns calls
> map_id_down()/map_id_up(), executes smp_rmb(), and walks a single
> immutable identity extent. Return the input directly in the six
> make_k*() and from_k*() helpers when the namespace is init_user_ns,
> avoiding the call overhead and barrier. For (u32)-1, this returns the
> same value as a failed lookup.
>=20
> An earlier equivalent version measured on a 256-CPU Hygon C86-4G
> running a 6.6 kernel with user namespaces and return thunks enabled
> gave:
>=20
> =C2=A0 Workload=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Baseline=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 Patched=C2=A0=C2=A0=C2=A0=C2=A0 Delta
> =C2=A0 getuid()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 141.8 ns=C2=
=A0=C2=A0=C2=A0=C2=A0 128.5 ns=C2=A0=C2=A0=C2=A0=C2=A0 -9.4%
> =C2=A0 getresuid()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 366.1 ns=C2=A0=C2=A0=C2=A0=
=C2=A0 326.6 ns=C2=A0=C2=A0=C2=A0 -10.8%
> =C2=A0 setfsuid(-1)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 167.1 ns=C2=A0=C2=A0=C2=A0=C2=A0=
 141.6 ns=C2=A0=C2=A0=C2=A0 -15.2%
> =C2=A0 fstat() on tmpfs=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 437.4 ns=C2=A0=C2=A0=C2=A0=C2=A0 413.0 ns=C2=A0=C2=
=A0=C2=A0=C2=A0 -5.6%
> =C2=A0 fstat(), 256 threads=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 447.3 Mop=
/s=C2=A0 485.3 Mop/s=C2=A0=C2=A0=C2=A0 +8.5%
> =C2=A0 fstat() in a child userns=C2=A0=C2=A0=C2=A0 437.6 ns=C2=A0=C2=A0=
=C2=A0=C2=A0 437.6 ns=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0.0%
>=20
>=20
> Signed-off-by: Li Qiang <liqiang01@kylinos.cn>

Looks good to me.

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

> ---
> Changes in v2:
> - Drop the two three-argument wrappers. Check for init_user_ns in
> each
> =C2=A0 conversion function so the fallback uses that ID type's map (Alex)=
.
> - Drop the long comment (Alex, Bradley) and clarify the (u32)-1 case
> =C2=A0 in the commit message.
> - Identify the 6.6 kernel used for the v1 measurements.
>=20
> v1:
> https://lore.kernel.org/r/20261204064759.49001-1-liqiang01@kylinos.cn
>=20
> =C2=A0kernel/user_namespace.c | 24 ++++++++++++++++++------
> =C2=A01 file changed, 18 insertions(+), 6 deletions(-)
>=20
> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> index cd748e1cbace..6bfd7a0d1ad2 100644
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c
> @@ -422,7 +422,9 @@ u32 map_id_up(const struct uid_gid_map *map, u32
> id)
> =C2=A0 */
> =C2=A0kuid_t make_kuid(struct user_namespace *ns, uid_t uid)
> =C2=A0{
> -	/* Map the uid to a global kernel uid */
> +	if (ns =3D=3D &init_user_ns)
> +		return KUIDT_INIT(uid);
> +
> =C2=A0	return KUIDT_INIT(map_id_down(&ns->uid_map, uid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kuid);
> @@ -441,7 +443,9 @@ EXPORT_SYMBOL(make_kuid);
> =C2=A0 */
> =C2=A0uid_t from_kuid(struct user_namespace *targ, kuid_t kuid)
> =C2=A0{
> -	/* Map the uid from a global kernel uid */
> +	if (targ =3D=3D &init_user_ns)
> +		return __kuid_val(kuid);
> +
> =C2=A0	return map_id_up(&targ->uid_map, __kuid_val(kuid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kuid);
> @@ -490,7 +494,9 @@ EXPORT_SYMBOL(from_kuid_munged);
> =C2=A0 */
> =C2=A0kgid_t make_kgid(struct user_namespace *ns, gid_t gid)
> =C2=A0{
> -	/* Map the gid to a global kernel gid */
> +	if (ns =3D=3D &init_user_ns)
> +		return KGIDT_INIT(gid);
> +
> =C2=A0	return KGIDT_INIT(map_id_down(&ns->gid_map, gid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kgid);
> @@ -509,7 +515,9 @@ EXPORT_SYMBOL(make_kgid);
> =C2=A0 */
> =C2=A0gid_t from_kgid(struct user_namespace *targ, kgid_t kgid)
> =C2=A0{
> -	/* Map the gid from a global kernel gid */
> +	if (targ =3D=3D &init_user_ns)
> +		return __kgid_val(kgid);
> +
> =C2=A0	return map_id_up(&targ->gid_map, __kgid_val(kgid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kgid);
> @@ -557,7 +565,9 @@ EXPORT_SYMBOL(from_kgid_munged);
> =C2=A0 */
> =C2=A0kprojid_t make_kprojid(struct user_namespace *ns, projid_t projid)
> =C2=A0{
> -	/* Map the uid to a global kernel uid */
> +	if (ns =3D=3D &init_user_ns)
> +		return KPROJIDT_INIT(projid);
> +
> =C2=A0	return KPROJIDT_INIT(map_id_down(&ns->projid_map, projid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kprojid);
> @@ -576,7 +586,9 @@ EXPORT_SYMBOL(make_kprojid);
> =C2=A0 */
> =C2=A0projid_t from_kprojid(struct user_namespace *targ, kprojid_t
> kprojid)
> =C2=A0{
> -	/* Map the uid from a global kernel uid */
> +	if (targ =3D=3D &init_user_ns)
> +		return __kprojid_val(kprojid);
> +
> =C2=A0	return map_id_up(&targ->projid_map, __kprojid_val(kprojid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kprojid);
>=20
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374447;
	b=W201+XuZbgemmn1RtmlsE+QNCpMuifabYubey1ceMk4kVHsBKZkgWaPVwtJ88UbEPM2s
	 cklxSvKduRDBeE9yKglez9lYeH2ozSPr0FS1quCCGrqhPqAZL1EShZ7SNNxtl58AtO1uF
	 UpFMQABKirWtNm10VfsXc6dwRTNJn8qMVmnvDfI0kMMmUkRXvvyE9XHhD04bw9VYZEJ3g
	 Kk7n1/dqeUu355cn90VIgfe66PiN5nX8evnN07kC92GL4Z3DVj1f3SerlG8B+Utz6D13m
	 40V64wK2sp2CRADBvTpwLufHFh/FHAjE0MznNeXHE53IycVuNn9GOOJyODNAzcbKSog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=F+s7YcuCjBQu8VCRpsXsfyJnTp5uI6M5jkNBOniq7Q8=;
	b=fYna68n+gkS35IsC5gqF9GEe27nuVmM1gNbn2OPjCjYbhSsi3SAVsbRtx+I4CiO3+it4
	 1M2Lf3gVBt4Buj0f8jB8O6bqftljhM7YgYOgMkpkZhePF+FDyYhJWMyaaDMpYUT7MxLs4
	 F8lRseH7mUgyyJVNRNAWy60KG4WEPPnzFKanyRuJSZ+XFjNCEOtmvKfg1uca/IAlfn7ap
	 TsH9itZ1/HchGILwcWeZg3dMhrO0R8iVwATDpSVbCo08vLKv8Te1n1c01HgAh+tz08zKA
	 Gylf22C/uSXQB2VWyJ3QAxqo/T9c4E7fgIi6cmmEeuDJbr5PDeZAgkW6FphXpByFEjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WDy+AifD;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3443A606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 08:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3443A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WDy+AifD
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so5512245e9.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 00:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796374446; x=1796979246; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=F+s7YcuCjBQu8VCRpsXsfyJnTp5uI6M5jkNBOniq7Q8=;
        b=WDy+AifDFdq6hhQ4FTvEvkBcc+HvGbAdFbTVr/fzGD26Ul5/IavkcoCrS5iStfOyW1
         istDnjxRTa4+iam/Owen2X9EjBKPxG3uSuFf9y1VuPExPVmUx7DnI00H6ydfhsYrlVwA
         rFd88JiTmoMrt21v5jkRXS8z5+EOnVM/x1W1PdtinRrmMsejfiekDWzG256c/1SVy7Hy
         ZJJCdflU0eOg8kVD6kf96ngmtegg4/cyiFnNt+owTCcSrHwwIb7dKRX/QDJ5rh9nCvho
         43GOdz28O7IxB8pLc/sRqtwHjalpeEHZ3LknLBZWtwKz+IsEfAUhyOykNozzJIxCoS1i
         x8vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374446; x=1796979246;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+s7YcuCjBQu8VCRpsXsfyJnTp5uI6M5jkNBOniq7Q8=;
        b=zUSt9A9Hxp1CCu8v5gyCLFToCVQsA+py7N+Us4omCDyVyCatuKN/8/TMZlOeS0JBjn
         vSyelpVrrUgFjbyY0sgs3/jehCGRSIgqGf0wTousa/3xPfHxiaFk+fFpFPigs3hh80rJ
         Wo7mWSvMSEF0StVGCEmTrvds7OEPI2qU1K1TLXw/iJ0OwUXrhI9T4efihHzGhNNvclc8
         mNPCocB9xJ7zr3z74m8WyJwSpbJ2FWDSD8NRj+aBXxLFsKQq34QksNBXwh/5oq900RCD
         nPNxAOvNAVfN+gs3iam6ze8TY5j6yDTSQv5NLNul0lJlDpn8oOYDGRQUVcKWLPkOtLJf
         xAOA==
X-Forwarded-Encrypted: i=1; AL+hErEkoVCYDtKi/GL3/UotsaTmueKkuXS8LA9XQNwcw/p+PUqlUpx5sY/YG9quh86wt+7PRJFAbhnFgudTfuj+@vger.kernel.org
X-Gm-Message-State: APuU4Z8vBGIfNW7eUd8Tc+wU1Bn0FZNc2IieSRstsIBoZ0rxQzUY6LU+
	jy8DmdZFfQ1dFnWlV3gi9OiQ1yLTJAMUvH5O/rfkyvEszqSUW67uDpu53BlAqDQs7UHM
X-Gm-Gg: AZFdTZfvwiDKt7vZa2hJ0v4tw9SxsZDZFZ+KQ7DyNvY/MXIIQ2ZwqVHHO0BQSdusccP
	ra4caqQ1dxuvt+Pw0LNLXclRA3Oijo4hzSl8yo/CoFzY4CBWzwTYJxQQ80FD1MFQM7EGg1RFmU8
	sEHfea4u5z5hwlWYOBE/QrJf+8Nqxw1lIDkzHibE0SAVMETHneIBZTJq94sG6tAUZ+UvxTqq7aV
	B8dMIZrYyN5FsaCH5ezyt0QxHYjQTd8rgmaoQ6NbHCk380W+/o4hqPW8VQPXK4TJiOunBnOB8MI
	cR9GTgtNjfoBOsbYZLqwlw276VZbXGaoQINhKhP8MyqFo45iGBk9rWSHxUXWflUXq/wvrtG9v5a
	yDWMTLFqDkaBGXbzhe43ypXbY7G5yKYsnbXr/+Yc/QCzcO6lVSpDpa21FhDEuA7fr6Xkp7WyvN0
	aeU606KxvMc8kcuBzZRkKVlw1BKpEnzchJnyXbSe0jb3OE1pToXzWUaA9TtA27gyIO9CNUVHFmK
	4x+Hja33S45sAvHYOowrwc50/1uT+J218kTiL0pqYjpmaKCXdmAbz3WjKe4jQhnwuz4TjK7wH2r
	L1O+ekIzU5h5S+CmtNdsuoisiKhalSn/tlLPYMQkW1NuJeeFpNyaT85vii9cxH1yHNiFUKTF5vX
	hi3B8tamZYvc=
X-Received: by 2002:a05:600c:a49:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bbeb8bf498mr21654775e9.11.1796374445711;
        Fri, 04 Dec 2026 00:54:05 -0800 (PST)
Received: from [10.0.0.233] (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm4345639f8f.57.2026.12.04.00.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:54:05 -0800 (PST)
Message-ID: <197b33ecbf0b1fb9fb941f38dfb26a068cbc4d82.camel@amutable.com>
Subject: Re: [PATCH] userns: skip id map lookup for init_user_ns
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Li Qiang <liqiang01@kylinos.cn>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, Alexander
 Viro	 <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, 
	containers@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 09:54:03 +0100
In-Reply-To: <20261204064759.49001-1-liqiang01@kylinos.cn>
References: <20261204064759.49001-1-liqiang01@kylinos.cn>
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

On Fri, 2026-12-04 at 14:47 +0800, Li Qiang wrote:
> init_user_ns has an immutable [0, (u32)-2] identity map, so every u32
> id
> (including (u32)-1) maps to itself.=C2=A0 Return id directly when
> ns =3D=3D &init_user_ns, matching initial_idmapping(), to avoid smp_rmb()
> and the map_id_down()/map_id_up() call.
>=20
> Results on 256-CPU Hygon C86-4G (CONFIG_USER_NS=3Dy,
> CONFIG_MITIGATION_RETHUNK=3Dy):
>=20
> =C2=A0 getuid()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 141.8 -> 128.5 ns=C2=A0=C2=A0=C2=A0 (-9.4=
%)
> =C2=A0 getresuid()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 366.1 -> 326.6 ns=C2=A0=C2=A0 (-10.8%)
> =C2=A0 setfsuid(-1)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 167.1 -> 141.6 ns=C2=A0=C2=A0 (-15.2%)
> =C2=A0 fstat() (tmpfs)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 43=
7.4 -> 413.0 ns=C2=A0=C2=A0=C2=A0 (-5.6%)
> =C2=A0 fstat() (256 threads)=C2=A0=C2=A0 447.3 -> 485.3 Mop/s (+8.5%)
> =C2=A0 fstat() (CLONE_NEWUSER) 437.6 -> 437.6 ns=C2=A0=C2=A0=C2=A0 (-0.0%=
)
>=20
> Signed-off-by: Li Qiang <liqiang01@kylinos.cn>
> ---

Hi Li,

> =C2=A0kernel/user_namespace.c | 38 ++++++++++++++++++++++++++++++++------
> =C2=A01 file changed, 32 insertions(+), 6 deletions(-)
>=20
> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> index cd748e1..dbdf827 100644
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c
> @@ -407,6 +407,31 @@ u32 map_id_up(const struct uid_gid_map *map, u32
> id)
> =C2=A0	return map_id_range_up(map, id, 1);
> =C2=A0}
> =C2=A0
> +/*
> + * The uid, gid and projid maps of init_user_ns are statically
> initialized
> + * to a single identity extent covering [0, (u32)-2] and can never
> be
> + * written (proc_*_map_write() rejects namespaces without a
> parent).=C2=A0 A
> + * lookup in them therefore returns its input unchanged: every valid
> id maps
> + * to itself and (u32)-1, the only unmapped id, is returned as
> (u32)-1 which
> + * is exactly the lookup failure value.=C2=A0 As the maps never change,
> the
> + * smp_rmb() pairing with map_write() is not needed either.
> + */

I don't think we really need this comment, for anybody touching this
code it should be obvious. We tend to have comments only in really
non-trivial or error-prone cases. IMHO.

> +static inline u32 userns_map_id_down(const struct user_namespace
> *ns,
> +				=C2=A0=C2=A0=C2=A0=C2=A0 const struct uid_gid_map *map,
> u32 id)
> +{
> +	if (ns =3D=3D &init_user_ns)
> +		return id;
> +	return map_id_down(map, id);
> +}
> +
> +static inline u32 userns_map_id_up(const struct user_namespace *ns,
> +				=C2=A0=C2=A0 const struct uid_gid_map *map,
> u32 id)

Why do we need this function to have 3 arguments, when it could have
only 2 - (const struct user_namespace *ns) and (u32 id).

Then you can just take &ns->uid_map and pass it down.

P.S. This change makes sense to me, we even have something similar
already for &nop_mnt_idmap - look in make_vfsuid() for example.

Kind regards,
Alex

> +{
> +	if (ns =3D=3D &init_user_ns)
> +		return id;
> +	return map_id_up(map, id);
> +}
> +
> =C2=A0/**
> =C2=A0 *	make_kuid - Map a user-namespace uid pair into a kuid.
> =C2=A0 *	@ns:=C2=A0 User namespace that the uid is in
> @@ -423,7 +448,7 @@ u32 map_id_up(const struct uid_gid_map *map, u32
> id)
> =C2=A0kuid_t make_kuid(struct user_namespace *ns, uid_t uid)
> =C2=A0{
> =C2=A0	/* Map the uid to a global kernel uid */
> -	return KUIDT_INIT(map_id_down(&ns->uid_map, uid));
> +	return KUIDT_INIT(userns_map_id_down(ns, &ns->uid_map,
> uid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kuid);
> =C2=A0
> @@ -442,7 +467,7 @@ EXPORT_SYMBOL(make_kuid);
> =C2=A0uid_t from_kuid(struct user_namespace *targ, kuid_t kuid)
> =C2=A0{
> =C2=A0	/* Map the uid from a global kernel uid */
> -	return map_id_up(&targ->uid_map, __kuid_val(kuid));
> +	return userns_map_id_up(targ, &targ->uid_map,
> __kuid_val(kuid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kuid);
> =C2=A0
> @@ -491,7 +516,7 @@ EXPORT_SYMBOL(from_kuid_munged);
> =C2=A0kgid_t make_kgid(struct user_namespace *ns, gid_t gid)
> =C2=A0{
> =C2=A0	/* Map the gid to a global kernel gid */
> -	return KGIDT_INIT(map_id_down(&ns->gid_map, gid));
> +	return KGIDT_INIT(userns_map_id_down(ns, &ns->gid_map,
> gid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kgid);
> =C2=A0
> @@ -510,7 +535,7 @@ EXPORT_SYMBOL(make_kgid);
> =C2=A0gid_t from_kgid(struct user_namespace *targ, kgid_t kgid)
> =C2=A0{
> =C2=A0	/* Map the gid from a global kernel gid */
> -	return map_id_up(&targ->gid_map, __kgid_val(kgid));
> +	return userns_map_id_up(targ, &targ->gid_map,
> __kgid_val(kgid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kgid);
> =C2=A0
> @@ -558,7 +583,7 @@ EXPORT_SYMBOL(from_kgid_munged);
> =C2=A0kprojid_t make_kprojid(struct user_namespace *ns, projid_t projid)
> =C2=A0{
> =C2=A0	/* Map the uid to a global kernel uid */
> -	return KPROJIDT_INIT(map_id_down(&ns->projid_map, projid));
> +	return KPROJIDT_INIT(userns_map_id_down(ns, &ns->projid_map,
> projid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kprojid);
> =C2=A0
> @@ -577,7 +602,8 @@ EXPORT_SYMBOL(make_kprojid);
> =C2=A0projid_t from_kprojid(struct user_namespace *targ, kprojid_t
> kprojid)
> =C2=A0{
> =C2=A0	/* Map the uid from a global kernel uid */
> -	return map_id_up(&targ->projid_map, __kprojid_val(kprojid));
> +	return userns_map_id_up(targ, &targ->projid_map,
> +				__kprojid_val(kprojid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kprojid);
> =C2=A0

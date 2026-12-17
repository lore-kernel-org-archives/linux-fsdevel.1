Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498845;
	b=MJqoBAvb9UoxhcuDwsYzn3AS35kn8CkSSpOvLLdpcTap+jOeTW4OwP2QLihOSsxeWvlJ
	 6P9q9LpQkZJyN8nVOvcLiT+QNIn3mTBRkHHSHOW8UKpmD7EwOJaldYdcRvc4LQ/g0lSWZ
	 9dIzUZDM+nHhXkdaplAxSTPvlHaKqiYWAsgpTfUbERKX7HEaf+D2pDeVm1zgsEhVrkY32
	 kRIdjaWsY8Skp1nOEzvCDqkS20f6SFL102TaKJekolFhEFX4+08aGoelxDvWzOjxbsIDl
	 NzcWnFHf5AEsFOWhQ4bSVEGq6gxlaEoNp/gGzTQd+Acmb2Sk8J3VDMrOMUV3GyrgY0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=KPkTHqe48Da8LYXlfkxLgeQOpQmJrS8MkhfbUuP3LIg=;
	b=SVLI5JmzN1kM5cQYpchOaLB9W0IWvuRY0VBGB5UGO5JY3U97vKuaYWVx6oIRRd1lRCDr
	 zMyROgXbu8Q/PimutOVbaZUd5RKdS0ep5/w+LAZg8GIBqxrbqknh4lTJcl7VyABMBLQGa
	 +GLLsBEhC/pmbLKvuamBg8G6zUfiYNcB52Uj4QCmASVy+gFVp/P8RoOlZf9LtPEUEgRfO
	 4fJpdhrPWLtnZwFHZfs0XBFB2+zdfMWVDOP5yk3VtliP9QebnSHGBjAapZa0QuXigi75P
	 ur8ADz1jRcq/eLOikP29uIqcuAIfIswg3KoLPnuzx77UXGPQH6ilgKx/2+j+hOKCCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="J1yXk/GH";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99B8606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J1yXk/GH
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd81927addso4137795e9.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 01:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797498843; x=1798103643; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KPkTHqe48Da8LYXlfkxLgeQOpQmJrS8MkhfbUuP3LIg=;
        b=J1yXk/GH9neVb/wHo/ib+5BmXPJGh4mfSZhiaKOsFJUdqGZjYR228X8yLNUhbcGvg6
         XifJHRboqvtIumKwQWO84ceWVsBJAwKj5xxrlbzgsXH786U3caqiylh6CPH2e10XpIVU
         8Sg4Kuoy3dlAHf3hzbRAXc/qPNyxC1oHP0sQxcisCaUkIZH+xOFLbT8YmjHOD39J2MJP
         4gzeFbgRe2OvvkLec2FeyglwM0h/Z7F6dlbs6Gutilyti9QI7iEJd1YiX0MhUmWzcBmn
         MmEImGBcm66tEBthmxcT1OOcmCUgtE+Q8wwuM3Z4huV/3ehJisSvJf2nul5GuXkgfzkv
         LpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498843; x=1798103643;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KPkTHqe48Da8LYXlfkxLgeQOpQmJrS8MkhfbUuP3LIg=;
        b=IeaMlOoyxnS9V1AxGlLvFF93zoi6BrfART7z0jRRHgCtIZIsZU/lCQ2OCY3f2Qo1dR
         Zep7CqgtsdNkf1yZ/ceC8MkmmePWRbE/2tI4z0CEFhTHT0pJ7snQi/WBIwe27G6KcW+u
         XO72l/tCIh+uNRiW1E7PWp04T2Qv1HVAPBzZSRVzVOqjMbNTpkvwJxQ3LwZKRVr1ea7/
         G2wBe0yWIjb2RLHDLZgmnB8XC9JnvrZctaGySbeY7UW6FX5Cj52h8UgxgJQIpevShRVm
         fxhb20EwzYVI+APKeJ6xoE2Ay/QtxFt+H+xNN2qIRkUNaTS93P4Wib3GRBWHFv35huPf
         5zhA==
X-Forwarded-Encrypted: i=1; AL+hErHUdA0Km4nSg3vgVVgxFcyzhC+E3dzFLVMSsZ9SmuEtt5lxmNJvAicSu4pBQyhq0CPlzMH0kMxGLuCioXar@vger.kernel.org
X-Gm-Message-State: AB4q+uGwa/Q9lQoV9ZtlFPo+sNCMMdQ3pEFQErDf7P6DD9KiK1LeX4gL
	gG9rW31SSQZ8bfQkIRo3lR0zF6rZfVHzQzm3GW82GlVNlcqYZBvuXEEMenurWTI+Xs+1
X-Gm-Gg: AZFdTZdRhRuHsnOOyuzpsCZnwikdRlKcCO1ogPABsl72HAoAMz8WYsrjkc/uEZnuMfg
	x5hIrZK7QW/2fVnKEKzFRi4UtJifZTgCw4zddPGbBpFsWOzrIeATgq1SoDczjeL6s587coj3kNX
	q1oot+19Kvg0qoEQ5SZCjKrbgrPg0MU8rT1SrHkPto7m/CSCRMoodjiCjzGbTjWxN/IuEcHmw3D
	2BBFfviKny4i92gToHyYSFuMq0D2iun8x3DmBMwP6z/8ZB3//YqmOe7Ufv11SNPQ9M1F1T/xBCo
	4Fa9QOOqGNYaAExMiPifVCdWRQ2aH4VGjOT7Sss6eB+ru6KuvzFFhmtXpn7IzQ9o/hg0096u1xI
	Jetau/M1h+Qk3CoqVAkrLTcDUCewIlQqq0EHTQeC1daBxIFAd1YyBU/RdogvEth9AWQkBFsMkwn
	eh+CvVyOz+W5S8Es0U0ZEtL0nzWEe68oJ5VFI5F7xV82rQKtzh6MXcUPuvaOM3oRhXLbaYFKEI2
	bJvcFhUrINzWl7f4cgVh2JAo2fIaSS9FlCHumaoJLp/zjPEXYWQ1HuOa73VbskEOWUpoIS6Cy1R
	hbvQbsobJ52pKyuZU40khk4AowhoeBuLCykdyJBU4H0RO23IEsZVShziuCftGQSpzATcxm8j+EG
	sA/0U8NVe7nAirsG/adPizMYSwZRXLwFT5D07r+X2jtPHmzLlHQB0ncQK5BbAwaELaVhdQWdIL3
	gr+w==
X-Received: by 2002:a05:600c:3110:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda137ec52mr8989745e9.26.1797498842988;
        Thu, 17 Dec 2026 01:14:02 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:c5a4:667f:7303:bece? (p200300cf57139e00c5a4667f7303bece.dip0.t-ipconnect.de. [2003:cf:5713:9e00:c5a4:667f:7303:bece])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93499b26sm46759585e9.4.2026.12.17.01.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:14:02 -0800 (PST)
Message-ID: <38c4871c9bc995008fe966b876a9a2c6e6dac127.camel@amutable.com>
Subject: Re: [PATCH] fs: refuse RENAME_WHITEOUT if the caller isn't mapped
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Christian Brauner <brauner@kernel.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 10:14:00 +0100
In-Reply-To: <20261215-b4-rename-whiteout-v1-1-5e646a093c03@bacik.io>
References: <20261215-b4-rename-whiteout-v1-1-5e646a093c03@bacik.io>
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

On Wed, 2026-12-16 at 15:17 -0500, Josef Bacik wrote:
> may_create_dentry() makes sure that the caller's fsuid and fsgid are
> mapped in the filesystem, but vfs_rename() only calls it if there's
> no
> target.=C2=A0 RENAME_WHITEOUT always creates an inode though.=C2=A0 For
> example, on
> an idmapped mount, a user who isn't mapped can rename a file over
> another
> one and leave a whiteout without a valid owner.=C2=A0 Then nobody can
> unlink it
> until root changes the owner, they just get -EOVERFLOW.
>=20
> Check the caller's ids for RENAME_WHITEOUT too.
>=20
> Fixes: 036d523641c6 ("vfs: Don't create inodes with a uid or gid
> unknown to the vfs")
> Signed-off-by: Josef Bacik <josef@bacik.io>

Hi Josef,

Good catch! ;-)

Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/namei.c | 5 +++++
> =C2=A01 file changed, 5 insertions(+)
>=20
> diff --git a/fs/namei.c b/fs/namei.c
> index 895dfe2a9ef8b..78c8bae0c00ec 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c
> @@ -6231,6 +6231,11 @@ int vfs_rename(struct renamedata *rd)
> =C2=A0	if (error)
> =C2=A0		return error;
> =C2=A0
> +	/* The whiteout is a new inode that the caller owns. */
> +	if ((flags & RENAME_WHITEOUT) &&
> +	=C2=A0=C2=A0=C2=A0 !fsuidgid_has_mapping(old_dir->i_sb, rd->mnt_idmap))
> +		return -EOVERFLOW;
> +
> =C2=A0	if (!old_dir->i_op->rename)
> =C2=A0		return -EPERM;
> =C2=A0
> ---
> base-commit: 4ee2c390d71c910f9d981bd18b895e6b85f572b4
> change-id: 20261215-b4-rename-whiteout-824271c706e1

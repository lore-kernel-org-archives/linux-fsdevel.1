Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421543;
	b=joB3Djr3phE+t5zx2mVFyIESpP/mebVHhhP4KLO5SJn8BGPN7P6syYVl7RtMAJLP9by1
	 gxSqJ1og51aTWgsN44UeY+tgZYWP6j0xIjpqJBOIFCtPP0ytxNCCiYu2tXuGONAkIV+5S
	 qjfDFAQ9vXvaTY+GbvU8lq53Y92vP0srg3yFI6GHcn2wxk/M8JE8Hx/D/TyzAIyaPGmti
	 07lKF5pGJGwYaP7fJu6oEBHROxPYHh7WTT8VN9rV6cKX/Bfe8Ptm95gIpaQclWNPYzqS4
	 aAtOtIpykDCEOPpFGIW8sAQPkc+T5R5zwKPTpNOGT53ys49SVWgWKQLYePyGwyZeW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=6hAy/VuHvMar5yonYCfkQXYYmrvrPeEgfNgL60R4ZFY=;
	b=oQTy1EzPOPFfQb+8+R3yyr94XJ/YvU/3Qq1ps4GdgVKcoH1hM+aVxR8eS7IGHEjn9hW2
	 LTeKzFFJzmK75K83ZMMIRi5bRb+UVgVa4vXNFLi6r0VypH8qIEo4FgwuYrLE41UmaY19Y
	 Ce733XuoaIxP+0kFL+9XBYROfQK3WWus884BOOY4hsXUjG6c44YYnKaJVH4aFMgVWswoP
	 j/eYYH/jw3Sh+FWwJxek6ABA6vEBlAuy/Ds+s1T7NVu7cDrhB3+cMHN0wgDk2bzUiJlwp
	 VkQU+6z1/0k8SP+PqA1UJCesI4WIxd00OvaAhx5ECW4GCGU7a7Kj6/oMcFAwDUyua7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TjlFQhC+;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE407606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 11:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE407606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TjlFQhC+
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1303151f8f.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 03:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797421540; x=1798026340; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6hAy/VuHvMar5yonYCfkQXYYmrvrPeEgfNgL60R4ZFY=;
        b=TjlFQhC+Ifshf5jYX4RYHsxnfnaC15YKlD9OXEZ4QULEALd/TFEYGZu/hvIMS+VO7v
         6Xk9KowVk5Y6QJuJq7m74PqI852/7HLARQ8VFYL7XLbbCwkREpCl9ahHCgud3H91V0Sa
         S0qN27DckOZSgW55uQYc4Y+Fqx3xATpsWHou5LWPrMwleYFevGVen/ZX+1PFXTozw799
         e07SoAaaXTWqtSJttIKfquWhw0vDqD9PJQJXF2j3iRYBBm8U+IT1uW0+IeyWAYxzaLiL
         flFJtbsHtTYaenR5LfiMLTK2tZxX1hNGTC5JnG75PNxDYKmUSas7Y91aEf4IVg3uvcG6
         FF6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421540; x=1798026340;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6hAy/VuHvMar5yonYCfkQXYYmrvrPeEgfNgL60R4ZFY=;
        b=kQ+fOA07j7e/WvtkGAWg0mm3Z4NpUb28L5urNlA1Qj82/892qrXfk9v8gfE+97+u8+
         veKaibw1ok5pFK53GJCF1URsp+W7uswVhjKWaO5/4e1QR6dvK3HruMrjwTKC99g2ge1w
         CnaEmDSSIoJ3rBaNOs7B/jrKkat1v0Lq/l03CY5RaW4SvC2kEoJMfP+b3gtrPkI04dLj
         gjhUwsVMFLnm3pE60Gjxhe1YEHWMn/qyCFMiXXNl7v//D3NS9NBi9gisXWoeH5/Glx+s
         cLcTMFTxqGQsc57RCiFtqu/iJAfsf8Vm9hiY9hyBn0gCqnNl8cVDCyO4zr6X80QUse8N
         y2fg==
X-Forwarded-Encrypted: i=1; AL+hErFTNVJeZVfW+2kPy9j/DPd8n4R1Uh1mbic9nt9N/1Y2Sk7eRrjFvWINwWb+Pzbfu72zvCQtbSfFc4jKp7En@vger.kernel.org
X-Gm-Message-State: AB4q+uGylljlIXLtEJrWHmQXK2ZWzXvXCXhXr72Isb6HERCVZV8xQVav
	L6XV2qQwHNl/SNKvzuO5Y+mtwIhoS5Wvxe8Oze3szyyL21frhCyJykuR9pArNkx8nf1Yhp/Tkgo
	hcR1dsPZq
X-Gm-Gg: AZFdTZfJoP4uyyLbeOxmYKZIgpG7cCjVEocasvLfTGXoZKJ78MsE8H8IptQtOgwtWLy
	X5XUKDPUzPhmZQEC70k2a3sQmwecDfDbgnC59YH+cahcw5zrmo99AxCMxrPx0UBmEXVLtHFTsYo
	/ZNE8/Sc72ZF4B5HWgRe0p/oITgVVBikZnYFTnPC8S65ZpG/aee8F2il9tatV+IutwLmHaTT/GF
	RbYHjJFl5I3nsWv0m0rzP7SJgzECzbaqN3GBqwm00IFwLskByo6ZEZHTt62wvG5DMRP5aeyOT6U
	uwhAuuar9boGSFHI9ndulo4/8IDNvulnrqN6VD8NpzuGrylYJsl7qxqg+8yNcY7g6qVnisES74m
	zCb4n2qA+eKDGrs/wV/Xe+V/Vc8xhuRqNmeS8+YwhjE//EZq+Va/Bpiwt1lm/BbI+5kKLBIlmKr
	n3zJ0GcFoFiY1su76ESExFYelnYnJAwKekjZ32UgEzOFulxgLKqIwfZB9mii+aPlkaP0HIuMePz
	D5uTQAHy1mGEDyxRlaM5mZrm9tuVY9bpilXccd8yxu8ItHcQNhOT793VibqRuF5k22Oq9PA7ffi
	spKbv8rK2PldB/bO955NYI5vibe5nMv02OrT977HfpdJ/Ny5UwL5yd2P/EZE+ioCSJMeuCp6u+M
	6eOSk7M4Q
X-Received: by 2002:a05:6000:38f:b0:4ea:ee80:7fb1 with SMTP id ffacd0b85a97d-4eaee808109mr2529301f8f.44.1797421537122;
        Wed, 16 Dec 2026 03:45:37 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm5375998f8f.59.2026.12.16.03.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:45:36 -0800 (PST)
Message-ID: <32bdbc6d0c4b199359326124160dab8fe310d320.camel@amutable.com>
Subject: Re: [PATCH RFC v5 1/9] xattr: retry inserting simple xattrs while
 the hashtable is resized
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
 Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, Alexander Viro
	 <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
	stable@vger.kernel.org
Date: Wed, 16 Dec 2026 12:45:34 +0100
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-1-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
	 <20261207-work-pidfs-inode-owner-v5-1-0ed934e3fd23@kernel.org>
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

On Mon, 2026-12-07 at 15:36 +0100, Christian Brauner wrote:
> Setting user.* xattrs on sockets fails with EBUSY when enough
> processes
> do it at the same time. With 16 processes each setting and removing
> an
> xattr on its own socket for 10 seconds fsetxattr() failed in 11 of
> them:
>=20
> =C2=A0 task 14 iteration 101445: fsetxattr: Device or resource busy
> =C2=A0 task 5 iteration 463913: fsetxattr: Device or resource busy
>=20
> Since commit 1e7cd8a53b72 ("simpe_xattr: use per-sb cache") all
> simple
> xattrs of a superblock live in a single hashtable. For sockfs that's
> one
> table for all sockets on the system. rhashtable_insert_fast() fails
> with
> -EBUSY if it races with a resize of the table. When the table it
> inserts
> into is above 100% load it wants to grow it. But if a concurrent
> removal
> has brought the table back below 75% by then and another resize is
> still in progress it gives up. Before the switch to a shared table
> writers to a table were serialized so the number of elements couldn't
> change underneath an insertion. Now any user can make other users'
> setxattr() calls fail. Automatic shrinking makes it a lot more likely
> as
> constant insertions and removals keep the table resizing.
>=20
> The failure is transient. Retry the insertion just like
> lib/test_rhashtable.c does. All callers can sleep as they allocate
> the
> xattr with GFP_KERNEL.
>=20
> Fixes: 1e7cd8a53b72 ("simpe_xattr: use per-sb cache")
> Cc: stable@vger.kernel.org=C2=A0# v7.2+
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

> ---
> =C2=A0fs/xattr.c | 22 ++++++++++++++++++----
> =C2=A01 file changed, 18 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 0705801a62cc..9e55a1a0bc8b 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -1313,6 +1313,22 @@ static const struct rhashtable_params
> simple_xattr_params =3D {
> =C2=A0	.automatic_shrinking =3D true,
> =C2=A0};
> =C2=A0
> +/*
> + * rhashtable_insert_fast() fails with -EBUSY if it races with a
> resize of
> + * the table. That's transient so just try again.
> + */
> +static int simple_xattr_insert(struct rhashtable *ht, struct
> simple_xattr *xattr)
> +{
> +	int err;
> +
> +	for (;;) {
> +		err =3D rhashtable_insert_fast(ht, &xattr->hash_node,
> simple_xattr_params);
> +		if (err !=3D -EBUSY)
> +			return err;
> +		cond_resched();
> +	}
> +}
> +
> =C2=A0/**
> =C2=A0 * simple_xattr_get - get an xattr object
> =C2=A0 * @cache: anchor for the hash table
> @@ -1485,9 +1501,7 @@ struct simple_xattr *simple_xattr_set(struct
> simple_xattr_cache *cache, struct l
> =C2=A0		 * new value simply insert it.
> =C2=A0		 */
> =C2=A0		if (new_xattr) {
> -			err =3D rhashtable_insert_fast(ht,
> -						=C2=A0=C2=A0=C2=A0=C2=A0 &new_xattr-
> >hash_node,
> -						=C2=A0=C2=A0=C2=A0=C2=A0
> simple_xattr_params);
> +			err =3D simple_xattr_insert(ht, new_xattr);
> =C2=A0			if (err)
> =C2=A0				return ERR_PTR(err);
> =C2=A0
> @@ -1673,7 +1687,7 @@ int simple_xattr_add(struct simple_xattr_cache
> *cache, struct list_head *xattrs,
> =C2=A0		return PTR_ERR(ht);
> =C2=A0
> =C2=A0	new_xattr->parent =3D xattrs;
> -	err =3D rhashtable_insert_fast(ht, &new_xattr->hash_node,
> simple_xattr_params);
> +	err =3D simple_xattr_insert(ht, new_xattr);
> =C2=A0	if (err)
> =C2=A0		return err;
> =C2=A0

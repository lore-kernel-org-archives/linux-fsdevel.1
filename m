Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383297;
	b=l6lZsfCJsoocO/8b70LaFuQNpFd8xG8HA/6r2GuVy/8RMooItwiHa3kNc7Qr0KhzMgha
	 zokOu0+awF3Up/mqypYyvv+2gsKQieNtKQr2h00uQpUaxXyvF8ZBCt3jTgVSmKCQTSzpB
	 Fq3QoyFgT35RFiNjT55QRrRP4nmcVdjwe1XCAi0wUzw5wtWdtJDhMrY94fWVytJv3XW9K
	 KSAgJdJZRbZuZbBuf1dAy8a70y7xhJO+6AiB9CnreHdDpjKIu5J0polsSrp5iOV74HRh7
	 nD+G71Gx5Wa2ymiqlQIUQO2MEUGd56s0hnqJZI3JG6TWFgLBKdC1h5sTxUYZy8UrNIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=pcrBJYJuwouKVC/3h1Am9F+Mw6xpDGVroZHnt0uy2CU=;
	b=W2n8otq+ziK1Q9L0HRAyM6YjrpVK6m0sxSHgvwPLs5TwXzbtgfjCsTiePvitSACJRR9T
	 6Os7IPw2ffrhKi8szoHe5hVXUaX3/Np9t0zhWvW7ZOdKUlYSXHSCH/q5b9NF9OyTQRr0v
	 D3xNtLNwBV+z5xsY2qfO18AtrcJC1rDAwbdhdqHId7Nfo4ftm9Oa/t4d5XJpAhVpfZa27
	 yodCar5n5DYrepBAQtItoTsCGAg6xdx/w34GhZyabP8fzyifmPozS8tiKXZJlRmiArtoP
	 crMnYWe5RHsD/vZQ5l67/iuBx19gk9q4J3Et1lQN5DlVdaykho+ZZP1S4xBOeUufxwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E74Dg6IY;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191C9606A322
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 01:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 191C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E74Dg6IY
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d543b6b6so11845137b3.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 17:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797383296; x=1797988096; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pcrBJYJuwouKVC/3h1Am9F+Mw6xpDGVroZHnt0uy2CU=;
        b=E74Dg6IYEMuXhJlPq6Cu0d9+cR7G70JoXntrWRePCLeiGfjHDsP4m8gf8whnIl0KNi
         r9M3p1sZLU+ZgA510McVQXUJ6DeSiAkBzOXrzI+5zTkkxMxUcdxLSBoJrC9ULL/SBAm6
         mqUNshDwppjwaONbVHp2bh1hPmgyQ8sblPhRkIqMWBqq7AU6taC0/meVuwQvtRaozMEm
         iwnVPbqnd0hnSi5pHMlAG4kClCztIMCU0zA8U/GLttG/Tii5YNDqMjhHMxJjBzSloWpM
         nB0n3OTkC5vNcBI0Jf7W+CbJhXyRT8XTnqwtX7HK8ooAXDMt8IcCj8PRwEWOAXLLQvlP
         eS/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383296; x=1797988096;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pcrBJYJuwouKVC/3h1Am9F+Mw6xpDGVroZHnt0uy2CU=;
        b=ZYmm4InRS8lbrDvWicyhsRJL3/gLSXmPP31Lxpvmsmm/NTZ14QjUNsNZZYosr76MEM
         NGf08yl9tI5TZT74L0yR6Rys8Qypd5pgSBujb++9prC0gMazknx0ueAWPoWJfqzJUZIc
         BWzZeAGm54SqLToDHj29qmvMkjEH0XuhySqWXZO8AuoTxgRGwlZwypgXacIxXjYNySpq
         lRHeyT0k+tLhaT6Y6t+ygbt2UdgCH67O0QXfbJWP/bDFBqrItYWUspAbmI44pVXI7Cz1
         //aFtUHfTVEBVvBS0Ha+jb3lCYRC0PFUshGUUpaFHODX2qZseNW6INmlw1Nx8w4aIAkV
         F03g==
X-Forwarded-Encrypted: i=1; AL+hErG8aelim+Rn2QMJ9HxeB5W0AOO0lBrGDS+MP8YhsFS4xQF5I3BMxpQrSsmZ61h8W/P7fp+1Dcl8HnAd+xtx@vger.kernel.org
X-Gm-Message-State: AB4q+uEE+hW/3zDAdPDpWHuxUSNnGvMNAdXnQR5+c7EfLit0xiJq8D4q
	FVFI+1yq5S/ys8bh8i4pErFvfW9HklOj5Z5WUh2LEtQWHZhOJlD3GASDaC8QCSgOA/Y=
X-Gm-Gg: AZFdTZei8oce5F4v2aYPqnYSIsissQZdVcb2or48xVYzAht8ZIpkH9GaRn7KkeZWU3w
	HLegjSh1ps7QbSx9oUxizF9iguDQ8KEBTo7qyzKwg+BdGuSVlclRuzp+2SN9mqsLH22n1HIJswn
	eNCZYIO0nSZqNuLfw6kgIrbUA6fGipZ6O8i1GeDiJ08AKnuYftapl4/T4ku1hSanGJvOFmNNX6e
	SLyVRSz1M8lKnCtrd69fl0XHtutGKx7pJodwEj7cJezby4U4/P042iMbljAXRuyjK6wqs4Mice6
	IimCfygL5l7zSX9yc7opuRPcEf2XLAtm9SjbfzeF7n8OUC+5q89MNhxKOcKpg8JqukuJ9Bh04W6
	IB5mYhYUZU2SEM0GNOjWwmTF4lzts0MYrO0t+9JyCWIuY6XA4z8NQH0bZCf2pxqpjujavvuRAOt
	SXg/lmaSOn/DbfRbsVdywCmVLKLt4EMYyKSA5kVo9l9F/ShrVP2dQLPaOKR+Q+Bhci7VBQoNNru
	kJB7BN4NB5gOmrvnQCln9hyCLrbTakv1EObUGsVXLodAkg9eiIWfW0BS4WJm4pwjkKvlm1ciFSj
	g+9puDt0xJ5U5AUSE6kmLJy0zyvS3YyBTYZek2KBEXuDXwBrrGXlmEbllWgcI3nRIj+T50btL8r
	AutBfY7Id6GAwAJuukJgUlQIhkTN4jLEoFyR3N2z0jJHx3BB+lYI7tU0NP9r/qsi6EGddIFtu/4
	DOGtDDBzKrQ2L/Ft1w
X-Received: by 2002:a05:690c:a40a:10b0:8b4:aa69:a777 with SMTP id 00721157ae682-8b7bed8bba1mr1030087b3.16.1797383296194;
        Tue, 15 Dec 2026 17:08:16 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:98a2:b0d2:672c:983? ([2600:1700:6476:1430:98a2:b0d2:672c:983])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a84492e4sm17337867b3.16.2026.12.15.17.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:08:15 -0800 (PST)
Message-ID: <92e37d827d6b8a81d46f7fac817c42b47534f8bb.camel@dubeyko.com>
Subject: Re: [PATCH v7 3/3] hfsplus: return the error of inserting a new
 extent record
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew Morton
	 <akpm@linux-foundation.org>, Eric Sandeen <sandeen@redhat.com>, Christoph
 Hellwig <hch@tuxera.com>, Alexey Khoroshilov <khoroshilov@ispras.ru>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 17:08:13 -0800
In-Reply-To: <fa52f081cc04de01f1e0d8062e35ec9da7d4c93d.1797297023.git.kyuwon.cho@skku.edu>
References: <cover.1797297023.git.kyuwon.cho@skku.edu>
	 <fa52f081cc04de01f1e0d8062e35ec9da7d4c93d.1797297023.git.kyuwon.cho@skku.edu>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-15 at 19:47 +0900, Kyuwon Cho wrote:
> __hfsplus_ext_write_extent() ignores the result of hfs_brec_insert()
> and clears HFSPLUS_EXT_NEW and HFSPLUS_EXT_DIRTY even when the insert
> failed. The extent record is then taken as written although it is not
> in the extents tree: the error does not reach the caller, and since
> the
> next lookup of the record fails, later writes to the file fail with
> -ENOENT instead of the error of the insert.
>=20
> Return the error and keep the record marked as new and dirty, as
> __hfs_ext_write_extent() does in HFS.
>=20
> Fixes: d7a475d0c4a2 ("hfsplus: add error propagation to
> __hfsplus_ext_write_extent()")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> =C2=A0fs/hfsplus/extents.c | 6 ++++--
> =C2=A01 file changed, 4 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
> index f910699338e5..73c4107f8204 100644
> --- a/fs/hfsplus/extents.c
> +++ b/fs/hfsplus/extents.c
> @@ -105,8 +105,10 @@ static int __hfsplus_ext_write_extent(struct
> inode *inode,
> =C2=A0		res =3D hfs_bmap_reserve(fd->tree, fd->tree->depth +
> 1);
> =C2=A0		if (res)
> =C2=A0			return res;
> -		hfs_brec_insert(fd, hip->cached_extents,
> -				sizeof(hfsplus_extent_rec));
> +		res =3D hfs_brec_insert(fd, hip->cached_extents,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sizeof(hfsplus_extent_rec));
> +		if (res)
> +			return res;
> =C2=A0		hip->extent_state &=3D ~(HFSPLUS_EXT_DIRTY |
> HFSPLUS_EXT_NEW);
> =C2=A0	} else {
> =C2=A0		if (res)

Looks good.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.

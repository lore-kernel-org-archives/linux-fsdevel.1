Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499079;
	b=IzgHb7EbZWAbkSFfTzS8i875OsRSy8OG3QVQDmEaU2X9W+z0TZwKvzsNbMc9PBV7S3ZU
	 yyMv5odoAoHfyKmmEEflb0Tieq0R8J8ueN07S/LjRr6oKtQb8kpoVxmnQD9+oJMwhOrWc
	 QkoXBtjT2GYZIfloNsqrkncnnht1n1+JsgOL+O2KscHCCs3Io7SYdFUpWkuHXPwUtMIv+
	 g4BKN8pFHxzdvORnRQpJN3mLQ0QSJP4GcQNCX+q79Tg5rzIsC3ZOsFUhzQql27XZUvTz4
	 Ktsml1eb82+fKka4JyxObgS+sHRJeH518t2n7iVaC7kCiTEFVVmL7vHv0JSyv4zx4sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ASGKPRvbseimDMRWi1waRTvpg/xXfndyYm1frdHr1vg=;
	b=GfGzIkrnjaaVRvS56XIkDtBTFogDZ6+GyV4H0IoqhbCm6DIgOwknd125wJ3Y8O0BKmAJ
	 yN8XOjhMsYPxDw2NMcJPFxMBXgpj7Ix6oDtwqaFevDHG1YwYeqo+ia4MaVujChnyJUFNG
	 dzMc6J71q9MAqfTBa6qVRnE3ImFZHKDnJFhZ1JhjqC11AOjZ3dqN4a4U6yz2TglrSO61G
	 QAparNImX3JMgkkZQtdBx6jGlxnyh0Hwi5OGx2DuMArodffHS1CLXV+vt7m+ZOclPz/FD
	 S8xB6qtHV+49ZmnfHgtsNLH48LdoMvpfngk81y0e1Ci2aw1VAl1n1EQv3pd6itIfLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dRFCTL3a;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B10606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B10606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dRFCTL3a
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so371392f8f.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 01:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797499077; x=1798103877; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ASGKPRvbseimDMRWi1waRTvpg/xXfndyYm1frdHr1vg=;
        b=dRFCTL3aihvUoyENUPvCwKj9b3Bh6q2AMMRy7jJeHWjOjpt9FQbGhkr7q0dZpGzQHI
         YwqJOxhU9BlNf+hsOK3kAbaJNefYSTQ6s17vzHKE+XyWW0tI2YKatgjTG0Mm5rc5Rjkt
         QbkbdvryGbnXsGbPDSRCRj/VvvQnBfSOtGNOl8DVO/tXbnW9fKdKbu75DCyn6ZvSGAjE
         WUyZ01jI7Zr2sl8gkVgYCmgWaVgWCS97W2kJtu2gHJ/deuDETTboZmH/GcvY/OlVu2ZA
         DVYCg/amA7Xija620UYmr5DkgFVQxWzV11u0yHdT13Po6H6kEER+V1d9DXi0NEa+JBa7
         481A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499077; x=1798103877;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ASGKPRvbseimDMRWi1waRTvpg/xXfndyYm1frdHr1vg=;
        b=ZLAyFR2LNN/q4fuRi7wKH3v/wpVOFmyBp6iIQ+0DQA7Ln79ls44JIzRVF5uWgoBJBI
         4xb3pXYnnn51Yz42Kq6/TRTcacmBIaH4NRCK8RhL7bK5HUsT2rXk6Vgj4wmoyPUtTFoc
         2C7EcnvpxlxQsMcLKH+V8S2na0jHvR+QEXybL9oWVzPxmJBLe0iYp31QZrDCvs27AmYA
         yRUwZ3BtO1WORgrP437Xq43w3VKFqhzsAndmMNaQNhjXuyPdRirpzffRI/fqqTKhalha
         oo61U1bKW+pMeWTPNjZO2FOHbpyuaR0LtJuSSAJp+pwTrs37t2iM4q5qy0LGtN90S1nX
         fd3Q==
X-Forwarded-Encrypted: i=1; AL+hErHOf+gZOBR+kf8uAD5TBcy8lw3+fv/LyaMiPOoM0YTcdYEAxsgRQITZnAVfo//NKnsLIOAUm64OAqNVGorO@vger.kernel.org
X-Gm-Message-State: AB4q+uGwIbhKcHwuPTSLwqwgTEB3naz9hVIdmUErql+Y39DiQPTK+yH4
	dQLmcrOAq5RFyA01a8U6eMc9c21NAygOdl8QUiBGdIPCscuIc4wOhE0An0u+IPLVu15h
X-Gm-Gg: AZFdTZd8/qxsJReFfI0wzB9foFSfKEiSQFVEmnQiO9VWatF/jLOkJpW50sxF/ARXRld
	Im9rGaW2bUcrvCv6k/v+3ftkElU8X2X0XJhm/5noNdnDlYKsxfUR9JXAGnhqarLwn5I1zpuvN2M
	wE67lhWTO/Bi8Wyx4D1F/4E4LCXd3R4/RnG8qQgX27rnayIfIUZnylRjr+G8uPZWUolf7aQVKOx
	P8Q1ywasNaTVuFO25ZLdnV2qGn4dT1uW7+V4mEyqBcAZEPpY8d6Lsg3IsYfFyZj9EwiJKrRPswq
	SsfvJxRJelC3njc2kZ+XgHLhqr3BcwdSGg3JRdTkx7X16fqP/+/O2EYi8Q/N0ISx9tczFEa79zV
	3ou9A8hBtXDi2jsNhxqKby8RJ9Wa3CiszTFJNFRrYhuR7B98AnaDzLFoNwAko9zMrGVyeguWCzM
	+oJxziZ2x83jt12vKUFt/OuOHMEzbLhuRG/hvMc92kRSBaDYTzF8YT0Vv4dOiXxK4zNNjrkGISF
	JmaVFoH1FpbYtQ4/+KZTVHDewa6dPtOgA2jSH/OhAVJRI7nvjtN1QtuLwog6kusTni6En/y10Cf
	I+b3wUAwfsQWJsNW24cc5PCQGQMD2sWVtxd+fRDegCrdZSXBqNOEJB8Znm9IuxxQ8iXjJG7fv1G
	bHhha81qOvTjy7z2vdhjJwWqHLBqzJwu/fmT9AKOwXIWMukXapYZd43WPtlCP7tX2RpOKuQA0Q0
	9I9fM=
X-Received: by 2002:a05:6000:2c05:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ec1d79c285mr2380272f8f.11.1797499077192;
        Thu, 17 Dec 2026 01:17:57 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:c5a4:667f:7303:bece? (p200300cf57139e00c5a4667f7303bece.dip0.t-ipconnect.de. [2003:cf:5713:9e00:c5a4:667f:7303:bece])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11553862f8f.22.2026.12.17.01.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:56 -0800 (PST)
Message-ID: <53089fc828f01af4c49f7a94fb7844eb1eb5eb85.camel@amutable.com>
Subject: Re: [PATCH] fuse: use i_uid_read() and i_gid_read() for submounts
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 10:17:55 +0100
In-Reply-To: <20261215-b4-fuse-submount-ids-v1-1-4cc9088330fb@bacik.io>
References: <20261215-b4-fuse-submount-ids-v1-1-4cc9088330fb@bacik.io>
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

On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> fuse_fill_super_submount() copies the raw i_uid and i_gid into a
> struct
> fuse_attr, and fuse_iget() then converts them from the user namespace
> of
> the mount.=C2=A0 That only works because only virtiofs has submounts, and
> it
> can't be mounted in a user namespace.
>=20
> Use i_uid_read() and i_gid_read() instead.=C2=A0 No functional change.

Hi Josef,

>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/fuse/inode.c | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
> index 1868a9e22bc20..dcbd1c9faa1c1 100644
> --- a/fs/fuse/inode.c
> +++ b/fs/fuse/inode.c
> @@ -1662,8 +1662,8 @@ static void fuse_fill_attr_from_inode(struct
> fuse_attr *attr,
> =C2=A0		.ctimensec	=3D ctime.tv_nsec,
> =C2=A0		.mode		=3D fi->inode.i_mode,
> =C2=A0		.nlink		=3D fi->inode.i_nlink,
> -		.uid		=3D __kuid_val(fi->inode.i_uid),
> -		.gid		=3D __kgid_val(fi->inode.i_gid),
> +		.uid		=3D i_uid_read(&fi->inode),
> +		.gid		=3D i_gid_read(&fi->inode),
> =C2=A0		.rdev		=3D fi->inode.i_rdev,
> =C2=A0		.blksize	=3D 1u << fi->inode.i_blkbits,
> =C2=A0	};
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-fuse-submount-ids-6ddf451394b0

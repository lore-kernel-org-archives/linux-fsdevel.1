Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559570;
	b=THlLKC2DoCFSJzWcKIgyEcAkA8QQ0NxvLc4LFwGT2JWp7+7zPwIufCnDVnwb/CaZXWHW
	 1hGEnGUkRO/Or51KWPes4xbYBq2P/DNWe6k9vwmvAIcGVfMCc8b9glN5Ifnel7CHgnH4D
	 sXaBpXfkSrknU85sEgu9+6O72oNYsG0ru1n/plErnQTP0ey4A3CUAOE0SgWjFJCONjjyA
	 hk9LKvniNlbPnBg/wA7yr+qVyLtYdwSjZvkmG73FuIjCqS5QuQmAdSExb7qmNNhSrzV7N
	 Ik+irB9FapUrKvXQFb+UdmrCjFAGpfHfe8vbHsDV/5w8znu46jy6vG75d1/xhcoQKLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
	b=pwZzaSm6oD65gQfvq+tXYzUUwLh3kf7Dsm5LGFxaQm66kBJY9YJ7xDJMerrv4E/FQGMe
	 0NxgvRP3IqXtc9Io7WtIwg+C9VAoJ2hDQYupu9RqFSLcuHK/Y1yz3YFzdJnh0XbOvk+fq
	 tmVgMPdabJ4Pdksc555gmjXoL88VxP4g6vUAgqJytKSGv2RFhlkTDdXlb9k1aijxzExyB
	 Zrok9ahhuWrM1yxjEFUuqavGdAtKI4EH8qRajfSoGePybEoZpEX9LYoyUJBzp9q8uqWtM
	 Kxc+gB0Ymmq8eugP7tlUm0kbdHQcBIkUrRMwOIJWo9eSLEheWiYjYrzHlc8GDVHVkOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34799606A32F
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 12:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34799606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3402139a12.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 04:19:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559568; cv=none;
        d=google.com; s=arc-20260327;
        b=R6+kdSNdf4PrVrNG4crZ9LlRKX9KbUndTNS8KOU5HV1QmUCHIF77bfhZK0NrpbHLV3
         3Bzim9BT5AD1eCCIhwxHsFeBJUiH1W0unPKx4Ykgl+H2ApxEzcsL4/IC6TebmfU53B+v
         P6AACzB/2cjCivTZGwRnINVRMTwfvF7zIP6e1qqP90ml9rkrOyt+lbJ6dP8HoG87KNM1
         DV1XlHUorZt9ZGUQEgb3pjPY/AZLpm2YX2ZuoXq+2SaA485vFdwACcWK5AYKAXP8WyQl
         KEglP866//aJgkEEQdiO+wniaWXU8Mp194KEnwjJFBoTdZIV1ZkFcajJavYJWK07MqhY
         gQtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        fh=lZ8zmBG4FO8zcQjBBfT+lr0u2b4Njtwb1luXkrmpvJ8=;
        b=IP/zIo9x2ll/5rwb/NF6FtDlIeMta1uJo2D6Yp75DqAfjrCEMuldGX3+T2bVOfIPG/
         2x5eVM++oUq+27Rot4Y4Af0WwX8RYCCOmMSHLPueEiV+mPlGdHn78Hm2zEiZ3jPYkyD3
         HMU2oCMNPl1XBBAaFnnYVKMmbUo2oYkjFb12i5Qy71r89efpIfvsO2NqBrfe856ROMZo
         A0R8SJEQC/mBLoPC3gbOB6hUHmVzmNygGedFGqFxNikSvFvstZRsUM2o09UgoUWog7qj
         JiFbST7fBbLNL6n2KGWBTcXnvaLerlguIpMMBeOTmZ1/D3qphaUJACnE8vITW1F4QbwA
         Y1tg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559568; x=1797164368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=UVvsu+V7TENASsy+gY1aA0T4imbu/LUgWcsFneQzXGfg6zzA2S7YEpZ3zAFXmAe+33
         COQ4wooeonXO9fyEq8L72LW9rAgl1BUXenfFaiNPxyKt0+l76fS7wha/PXh/bB868Sc/
         z+y576R4VgIev2zlmcwX/LRm630G2Mvd2qRdPtAHV3Zwrv/3nAzwM4EzoEk97Fd4ARaa
         hxR195XNERSLIpD3UZpkWYlLBgTaPAtgqA+TVCM6PskIfMwxyS3TkWn7h0GikLjKeJ+U
         HFZzCrCTs4iR3zCu1GFVj51mfu0+IRBHRNeivDZrbqVYQNA2Nn0s6TCYKJVyrnRm9Coy
         w8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559568; x=1797164368;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=SIc2hMNmUU4KU5t8gnrd1g0pAxBoILP5fqC2Cr9MCGrpTehhWUloroO18i0wKP5uWj
         pJs6dp9wUcudMwYoyf6tV7hEWlE3n9AtMobHGnlCDZUoPxVy8OebzkAGCbQVtQ1UELqF
         RZ7aoGd5Gqbogmt5BvrpGtqfuJIF7JQCzDnMgyInZEDyiO24BeaI7+NcwBwvKVR4NyZg
         nnrFSucOIPwUfUaqdSn0PH4pWptbj9K31PX0/zhpfxz/D6QfDBXv5CnPTX2WKu5PctyU
         6PHLyhN7fENBLwwXF31hrX/P0hwAttkt2GziO/HEzamYAIZ4IAgAyVU7143YaLLXkr9b
         TJEA==
X-Forwarded-Encrypted: i=1; AL+hErFONjxfEJeuaf+QO50pZH4F7Ki7GmSmjtinIwVNjoVcQDdq2EJVwai2hJwhR1seiMH/O8+d13YLzyeKYUrT@vger.kernel.org
X-Gm-Message-State: AB4q+uF0W/yWjD5na1Eht9qprn1HKhwZAKxHSrg70QGw8td8iogOP9Ok
	WDxIrro9I9JZeJ1K2TPkAct+efi3A7GFktmc+mCE8kba4YCOTC3wp7clRn+GA06UKgnMw+SyyRB
	k4rQu1CcBHctK9zPzEqeZp7roGgkheHQ=
X-Gm-Gg: AZFdTZd1/v44sbFh8QDLoILeTLJswUiprSSR8/rVedIvpmoGN6Wdu5I6AaK2k9svgtX
	nyfISbHdKcAu74zzWdIXaKLpjsHtxR2zxZ8xZ6jmVNefW9yVPXfBxEHnLibQnC+0j3dMhhHKi5n
	LlqvKSkI6WH3fRjs3NXkDLTUqnhBX//uRJVBkgC+qyN2rcU1E6S6anywy7g7eAF1Gz8TMCfGeyZ
	0m7frPA7ezsd4BE6Z5Y3LfI+FJfKLs3/n4ekx6a6VSIePhJdf1IZCsMsAqUdvJhZ+AMsJ6EyQAs
	1NQJgjcIhN/Mf9z6sPf2iVS8DTyFUCd0EW08dLvuPvbCy0OSZ8i4JNHVpgLUUoaIdw6ng+WiaWI
	Qc8xvh649E5Y+N0GSvWxynrDqkdBhqvomsTzjN8YO9UOis2yZ9TXjuKeXCpKoQ14edp+S0ig=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id
 4fb4d7f45d1cf-6bcc163db13mr3738075a12.34.1796559568332; Sun, 06 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 13:19:17 +0100
X-Gm-Features: Aa3M54qt4cDok51z--rXmiZUfWmxMeYRWty-a7l5nSyem--5QseD-PMRatuN0iI
Message-ID: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> In preparation for the addition of masks to the fileattr API, switch
> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> xflags and refactor project ID value check to be cleaner.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 77e2f1bc22ad..c1a0272f1a83 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXAT=
TR_MASK;
>         int err;
>
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));

Why is this needed?
fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
VFS in all paths,
including the masks conversions,
and fscrypt only cares about a newly set CASEFOLD flag.
I think this hunk can be dropped and xflags_to_flags() can be introduced
in the patch that first needs it.

With that changes you may add

Reviewed-by: Amir Goldstein amir73il@gmail.com

Thanks,
Amir.

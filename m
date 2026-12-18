Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604354;
	b=iR5jDqIdbkaaFO6OCDeaiXA1CbR83kiX+LdEamfxzaJnHOpSCI194JvAIHYin/a8SCBS
	 jqVV6ovFM5FYuxCBOjyi09R6zm0dQJHSlFvZXRm6dkRZYLWqMVtfdes61pjD9P6mo7pL0
	 n338Buzrt/q5yFapb0n67OFfRQ2rZGRqXYUnPiEubHxtIFSVZ/IeFOvVF1H7pVjCEgCya
	 n04+FDQ/q9qKmn5jxFIi1L8t20Ly0bxv1x5e1BwqcEdXHoECElhbJiaCfGezjQwYW29cW
	 IMdCda/ClvbMnSe9Tt54iJB5aa8DP3vprEJMUT6k9406tWNiG00hUnJUY21eeib27oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=sfOcZFVLZ3St8NHty6+rPmsrmrRWzV96qru7GmVf6XQ=;
	b=SERtyR2fV/j5ADPqpG0WxYNBb81o+V2SkNMBMG5Jq1CtP4I6An1fsSV9wmD0kOI1FNnE
	 /eio/53X10NNiYvgwxv8P/Zw0mMvpNgRy2c6++RX30xPhi1g38z9aWv6dRpgX57M8nAea
	 hy17PddoA6OqIuLAfa6l8UI/FQHoSnKUsKCgnVdA6JhG8j9E4vSaOXbJlIVRUWBfnaHr1
	 LAr7+y+ffnh0lIszWZ1NawDyHrDyU8s9mbLhU8PFNbxDuJGjoEpClot0byEUrH42okjR6
	 qciWg1AjHI5eApd0EGE0+drkWZwnqtjUDGTfuefmF5CNVoelSnxaMfRGJrags2HD3QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HXRBEyP3;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60835606A331
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 14:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60835606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HXRBEyP3
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1288042f8f.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 06:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797604352; x=1798209152; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sfOcZFVLZ3St8NHty6+rPmsrmrRWzV96qru7GmVf6XQ=;
        b=HXRBEyP3oShO+i0HIcmV9C8Tt4U2Wp4BjOYLWBrgK5+mvZCN4gMjRL8hgNrSR137WL
         t6lkmxkwfLxX182BqFgAYFdJ4+OFtn4aUCHqNHaDOy3fKW0QCyX+zK2R0J4FH+XuM/FP
         P0P9ueHjwnnjvPVVtXy+dYomqJvCW1LYoB4imvaa0lmvZu+4N53vMaL3m1+2AcN5aOCw
         Ecd+NzE+AYdvzU4eLJqKaRkdL4w+HLi6ahvKMsUTETqYYTumP1aZa8MpCOxz6jYErm7l
         CFT+XBbonMd+OgBtDZFzQjotw9JQ15vUTDe/wPEL34V3k7h3L2AepeEc6JI737X3BycF
         h9OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604352; x=1798209152;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfOcZFVLZ3St8NHty6+rPmsrmrRWzV96qru7GmVf6XQ=;
        b=k5mZ8Y//bgQp5UYiQShyVI8Afd9sNZQUFpyswEEv/G94ANnJtKR9v8ULWlUK4CEQrz
         THsja3CMB3ORroOPsohG/sLuKvoxOW4ha+EQbMrm86ZDdmV8tJ8I/CVA0PbuMkvnoK7v
         lpylvs9kWYz9oaOnAm7MpCQRfR10FGtdEAfBYOgLzv+GSFURp6d/fpKzeTVefUneRR2P
         MZEyaI2gUpEmUTAFQNUvLhThxIdTqA1xKrpiTg1PuBsf3Yo6jm9zYTJLAtseSwh1Jq5J
         aNtV8VWzWoKLKO11cDEmRz8OOme+72uLDDJgNroZ/9zvWXozhqgJTBRKuypO8oBerqbE
         T2yQ==
X-Forwarded-Encrypted: i=1; AL+hErE/1QfT8QJCJH1t0qdOA24kMzdZmBy2qTCxBkyZbyP1paXlDxNfgHyrvqFqyFwDj0jWAgp4Tes816LX7kjY@vger.kernel.org
X-Gm-Message-State: AB4q+uEZRt3Pm+7yWMvNELAOYFbCktNJR6UIl2/TV7kAN72zqybZbcgU
	Nzxuc9Ru0k+IscNtVxAmok23D6KZ4kwhrtMxG418JZoVMctg9FgqVpVzMt93xrKUVkrW
X-Gm-Gg: AZFdTZfiah+J9g77YfBnDI08PQ/lZQbO6tKNBiGnC2MK2Raka1m6nbj0W5O680/o99V
	vyAcWnQj2g1d11LMxncjzRTU+ktXMQTxFxMazxPCyinKIs/2QZ2Gz2JdNY5rq39O0kNSJ3IldkX
	3b8GwszrRc0OwoAKHtM87C3tadDx2YrDXQFFi8ZZYnXNUgEhoX5/AtIMuG0x7D7TBxh1u9qAGAG
	DX4SFTJFb98AtsebALYfKMi2KmGaqHaJPmvKcy2USwF9OXT1VVUpr170cvupeMyFZ6/jtP9iFbx
	cV9NNKW+Us213WbSS1XuhDV58mX0CqZD0mY631u2XqBOWKjqZ+PaMxEajy67NCb5+2YLT43jw7/
	hF060/L+qazHqJcfQnWjwqkqxogSdpYNdybUIaO6NhaCP4s4poHM4IbTZM/8PzX159cQJtnhGLU
	7870RALDiSgHu/ZwDL0ZHBbkVOlAEkYjJyxK6m0ngslFA5gE92BCkj/QtV3WmFkaDm19xucy1Ar
	6uvcB4DScvVPhKfi3AEbrcWdz4bw1zqIdyxvJZ2UbwxX6649FOzvXGRDrv+3qzaz1qvZGlThH7U
	fzObUwjbGcTTXVfDH0PHZk91/EXKUG9ChGA2IELlRusDhRS5A9aT8KEWNmMdlgJEz58wglQYboY
	iK4TxDoWydZs7PzlmFx4a/YAFmmyfKQ==
X-Received: by 2002:a5d:5c81:0:b0:4ec:e142:bbb3 with SMTP id ffacd0b85a97d-4ece142bc5emr5990100f8f.4.1797604350573;
        Fri, 18 Dec 2026 06:32:30 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm21465285f8f.14.2026.12.18.06.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:32:30 -0800 (PST)
Message-ID: <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
Subject: Re: [PATCH] ovl: check ownership before changing system.* xattrs
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Date: Fri, 18 Dec 2026 15:32:28 +0100
In-Reply-To: <20261218112032.4010454-1-amir73il@gmail.com>
References: <20261218112032.4010454-1-amir73il@gmail.com>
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

On Fri, 2026-12-18 at 12:20 +0100, Amir Goldstein wrote:
> From: Chris Mason <mason@kernel.org>
>=20
> A missing permission check for system.* xattrs can let a task copy up
> files that it doesn't own, and change xattrs that the upper fs
> reserves
> for the owner.
>=20
> overlayfs works on the layers with the mounter's creds, so it has to
> check the caller on the overlay inode first. But xattr_permission()
> leaves system.* names to the filesystem, and only the POSIX ACLs get
> a
> check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:
>=20

Hi Amir,

> =C2=A0=C2=A0=C2=A0 vfs_setxattr()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xattr_permission()=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 0 for system.*
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_other_xattr_set()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_xattr_set()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_copy_up()=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 as the mounter
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_do_setxattr()=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 as the mounter
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 f2fs_x=
attr_advise_set()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 inode_owner_or_capable()=C2=A0=C2=A0=C2=A0 tests the mounter
>=20
> The copy up stays even if the upper fs doesn't support the name.

nit: Isn't this something we want to fix too? For example, by doing
probing via vfs_getxattr() before going with ovl_copy_up().

We already have "if (!value && !upperdentry) {" case in ovl_xattr_set()
to fail early with ENODATA (I guess for this :-)), right? We can catch
EOPNOTSUPP the same way to avoid useless copy up, no?

>=20
> The fix used here is to require the owner or CAP_FOWNER on the
> overlay
> inode first, as ovl_set_acl() does.
>=20
> Other tasks can no longer set or remove these xattrs on a fuse or
> NTFS
> upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
> EOVERFLOW, they now fail with EPERM.
>=20
> Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in
> mounter's context")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: Amir Goldstein <amir73il@gmail.com>
> ---
> =C2=A0fs/overlayfs/xattrs.c | 8 ++++++++
> =C2=A01 file changed, 8 insertions(+)
>=20
> diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
> index acc54f6138ef5..8f3d3f51fbeeb 100644
> --- a/fs/overlayfs/xattrs.c
> +++ b/fs/overlayfs/xattrs.c
> @@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct
> xattr_handler *handler,
> =C2=A0			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *name, const voi=
d *value,
> =C2=A0			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 size_t size, int flags)
> =C2=A0{
> +	/*
> +	 * The VFS leaves system.* to the filesystem, and the real
> filesystem
> +	 * only gets to check the mounter's creds.
> +	 */
> +	if (strncmp(name, XATTR_SYSTEM_PREFIX,
> XATTR_SYSTEM_PREFIX_LEN) =3D=3D 0 &&
> +	=C2=A0=C2=A0=C2=A0 !inode_owner_or_capable(idmap, inode))
> +		return -EPERM;

just in case: For XATTR_SECURITY_PREFIX we just want to rely on
security_inode_setxattr(), right?

Despite these 2 questions this LGTM. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> +
> =C2=A0	return ovl_xattr_set(dentry, inode, name, value, size,
> flags);
> =C2=A0}
> =C2=A0

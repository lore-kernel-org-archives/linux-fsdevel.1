Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620237;
	b=nvMrgvx0cvtouSrH+JvkOfV7W8IE7KHzvtigYNIbhX2g2H6OA5+SW/YcXh+oqEG6CAYT
	 b4JHiLkfibrd6z9aN5APkUje7VoPr44c3LlJFcbFzwEBLM6ooJEgiFLTaBdZRWHJYA1/M
	 DBRTCmH2WljSpQk1t/vL3uOk8pMn1s4UmP/T9oUqtlWVm51VIrhoJTuxozZUD+O8TZRDG
	 xO6yuxHfcJs9JIhqmCe74s0IozzlCddgSnTdADONemerE1ZAKDU7GICpplHMc0/7CVPPW
	 M6R1dDaWjCkT5Lgd/GCqCBaxeEi/ef/vnDzXzEvzDAQxv6AqJO0j3DLYiNckslEmfnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
	b=eK9GU3MD+cDSzG66fQ5P5FajoJfRpS20JIBn1L3l60kVl8TE6Krlivjo1d4ufSVRgz99
	 u2MGpxPS73753eAD3HWt8kyLpo933nERMjYds4dYQ3C6trBv10RiQ9qyjtl0SnTtYst3T
	 Cw93HZR7GaW0n6J/CBCJ5OmxyR1m7kMLZzQkBWGDwv+xUnc85UUGt+1QmSkY2+egHh7ir
	 7pJbZIWs/6tLePZZcXF03LdfsLQjbNy1lRHW7xxuj83u5uwIkyqt55WoaXuneqRQXrpL9
	 ARaO1QfCdxxE9nDWhE9sADFbCkp7h8l9AgGhM8ZIBMAgO0emK2S53Cq/2uru91x54oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUH4ACsh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4258D606A338
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4258D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUH4ACsh
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2567832a12.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:57:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620235; cv=none;
        d=google.com; s=arc-20260327;
        b=camy7Aesbc/uQCl1x5X4mWGVUk80g+UChYf7l+s+4Et4gj4Jl2L/PrXPfFcIHTrn+V
         o5JHAJ6TUhFJRIF19rlHn7wpjK7WxD87/BfVcMFrVjFmdSGGn+yAGhZ3a4eU8PxYWPNt
         dExGxroSs69ZEM79nhDX6EUxXucr8GOWeeMW3Z0FhcS+Cc1nySR2WGQZv0OD3H7xFZf2
         gvtdERHacBLQI1UirZPLqC/SoeVt+xkbPfaq+knB/psDaS+0KvmAZ0p/8l8/FSS4F7WX
         rdQk+b8DcBHWG1mf2l2uhmgZAyM0pN1gorI5QAE3AVzTDh550MbQ0YlnnGGOYeQU3194
         7x0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
        fh=wPgkn4VlBFWXtc17dIJx/YOYOFJKanoiwA/YoxruUXU=;
        b=JeA2Ya+ZIsm9QcDQUSLf65Wh1UtPBMHg25FQqrm/fK3DrNPg4XvBMI209jOlWQagY0
         GIcwz6S77gaZMtg3NlgwB2BK4bOYYkqfzKoN483AL6QYqhL2CU3jdlwBQjfy9zvYJo9a
         PBOpIN0g2wHIJ3qlB6VSsmvyNb8IDQ4JrezMFBBKi1uw81JxezkRONpmvhht4AVFrB1Y
         SSzQyPhqa7Zh+XpSV0VddHLRtQrLdC/MY0/iP2ByoCJeR40AOSH6bPcjhDGHw7YEghc7
         pMKau3BqQ2jZ4pOclsMhfESjY0y3lUzOwfvcXKY9v2HT1QPr9a4LnbVNHYSmlPB8hllv
         0oAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620235; x=1798225035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
        b=RUH4ACshLsJ06N1Br/qiDBnuCCOATOcERYmc6FBwtnX47IlE1MC//vDNLRq3bKN+Ue
         SdzY4WkJK2bN7sr6WGkMiYJh2MHOhTT3HOrCBiGb9Hvdl2NKro+NHhJP/L0DoIPvC3Wf
         WiKluqJQbBnaQWfajPXZVQTG9riqIn8KcMJQZF/UJia8lSmhzwYXXlyVfnCwYltP+b1e
         lH44C1JxY4PVh20CuoMQ91XmTEPWPu7frjFQ5YJvhRa5My0ExwHxROA3Zmw9J8ge28n/
         +VyOovknYWTCsMs6mf+GmpjrThMx4LUqPyFkMX6M8J6mbdg9VUGcyPV9CzK7xA/4CroH
         bIrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620235; x=1798225035;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
        b=AjSBRt3BQ/G/PKbbtC+5+zBQKFgY5zio7YdqwzxE7x3PAf+q5VIV6sZQVuk/k2zeDf
         gRfz49AbJyEcDwfIshqtL1NjiVpaDkr358J+bEmP6yrj5Td+DQlm5ZUU/b8UT6WDzilU
         ODNySb1MYkJLrhcnj2g9arxAvAnZRjV2uYSSWxIqBrWAjntPwaSx3oEtF8DvriGRLP/r
         /uf/4XqnTi3dEOUvy0K/MEGxIQdA9zw2g8BBufgzr+ThmXaza+pbqs9wFEtBch4d7vWF
         KppTZTscWK+negx8EjMH2dIa20kiIi2FzjJjV+kBXFHSqj5bZf7xUqcqKf5qsitIcdJz
         2Zdg==
X-Forwarded-Encrypted: i=1; AL+hErGbnoXhLKUxuMo0xsBozfvsuNxOjWCz6zCd6FdPnY5K0dDhnlbNuBPFxsiTGAu4nHJ9yjac+yqKGYAFIGqG@vger.kernel.org
X-Gm-Message-State: AB4q+uFRkdr3wZrdllEsJtZ2zGWBP4qtqpNTEFe/4xif/TzcJgJZDru+
	mJw3H+zi1v6+LZfvElDblaabw+afSc4334ZZzZY2/BOJewQcEv5Kav1nEN+UA5LHIQ854lHz/sY
	RxiUTbOpubZCk4op0heb3dS+tMycIp1Y=
X-Gm-Gg: AZFdTZcWB3YMabGbHx7GUHUJDQbyAS+eDufHSakSlmlfYJOlKxbRPESUe3V51R6a3g3
	JR3C41paEJZGO33jN05sQ6umiKaL/F0xawL5d9FC/iOt6VYmhi+cd+tB85udEFSIIWzikuLqYxH
	FTlb6NSqSAZqVK3WJAIloc/YUI/eP7FE/nOzVj5mQrZEkwwYkIWj3z7KlPiiu74z45XhlOycTK+
	jbgYws2hyOvTcm3MPg7J3MZ/rT5AR+N0FrStS5okH/kzX8RqCMv3h3kP3C/nxtSiABowtKUpxg1
	7x0el7Lq5WAWrTbDH2qR3C+x1bMnWqk/pEJiKCcqK5tZ/htjUMHzBXg1Z53dG+oBY/E+Srq5xit
	Kj0dOq7Le6XjYd4VwS6CFMrMbBQRsxidZOBJHFlFGHq3jHTOOMCICPYNRMAZ6WJ5jpgy+kTntv7
	0tqMcyJuJDKR4ynyE=
X-Received: by 2002:a05:6402:a2cb:20b0:6ca:3d42:f063 with SMTP id
 4fb4d7f45d1cf-6cb350a21cbmr3414057a12.24.1797620234496; Fri, 18 Dec 2026
 10:57:14 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218112032.4010454-1-amir73il@gmail.com> <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
In-Reply-To: <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 18 Dec 2026 19:57:03 +0100
X-Gm-Features: Aa3M54pPiia88Ut2wnGK7QV3UNlB1aQD5zxatPFibY1ViGrOeeHuoxb4UM7_dJs
Message-ID: <CAOQ4uxgvR8BFUC26pJrRoH2YV6PmYfzZZ4CkCFCx=+QrJABEEQ@mail.gmail.com>
Subject: Re: [PATCH] ovl: check ownership before changing system.* xattrs
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:32=E2=80=AFPM Alexander Mikhalitsyn <alex@amutabl=
e.com> wrote:
>
> On Fri, 2026-12-18 at 12:20 +0100, Amir Goldstein wrote:
> > From: Chris Mason <mason@kernel.org>
> >
> > A missing permission check for system.* xattrs can let a task copy up
> > files that it doesn't own, and change xattrs that the upper fs
> > reserves
> > for the owner.
> >
> > overlayfs works on the layers with the mounter's creds, so it has to
> > check the caller on the overlay inode first. But xattr_permission()
> > leaves system.* names to the filesystem, and only the POSIX ACLs get
> > a
> > check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:
> >
>
> Hi Amir,
>
> >     vfs_setxattr()
> >       xattr_permission()                  0 for system.*
> >       ovl_other_xattr_set()
> >         ovl_xattr_set()
> >           ovl_copy_up()                   as the mounter
> >           ovl_do_setxattr()               as the mounter
> >             f2fs_xattr_advise_set()
> >               inode_owner_or_capable()    tests the mounter
> >
> > The copy up stays even if the upper fs doesn't support the name.
>
> nit: Isn't this something we want to fix too? For example, by doing
> probing via vfs_getxattr() before going with ovl_copy_up().
>
> We already have "if (!value && !upperdentry) {" case in ovl_xattr_set()
> to fail early with ENODATA (I guess for this :-)), right? We can catch
> EOPNOTSUPP the same way to avoid useless copy up, no?
>

The ENODATA check is for removexattr of an xattr that does not exist
in lower, so there is nothing to remove. Whether the upper fs supports
a name cannot be answered by lower and there is no upper inode to ask
before copy up. This is also not specific to system.* - setting user.*
on an upper fs that does not support it also copies up first.
After this fix only the owner can get to this copy up and the owner can
copy up the file anyway, so it is not a concern IMO. Not stable material
in any case.

> >
> > The fix used here is to require the owner or CAP_FOWNER on the
> > overlay
> > inode first, as ovl_set_acl() does.
> >
> > Other tasks can no longer set or remove these xattrs on a fuse or
> > NTFS
> > upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
> > EOVERFLOW, they now fail with EPERM.
> >
> > Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in
> > mounter's context")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Chris Mason <mason@kernel.org>
> > Signed-off-by: Amir Goldstein <amir73il@gmail.com>
> > ---
> >  fs/overlayfs/xattrs.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
> > index acc54f6138ef5..8f3d3f51fbeeb 100644
> > --- a/fs/overlayfs/xattrs.c
> > +++ b/fs/overlayfs/xattrs.c
> > @@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct
> > xattr_handler *handler,
> >                              const char *name, const void *value,
> >                              size_t size, int flags)
> >  {
> > +     /*
> > +      * The VFS leaves system.* to the filesystem, and the real
> > filesystem
> > +      * only gets to check the mounter's creds.
> > +      */
> > +     if (strncmp(name, XATTR_SYSTEM_PREFIX,
> > XATTR_SYSTEM_PREFIX_LEN) =3D=3D 0 &&
> > +         !inode_owner_or_capable(idmap, inode))
> > +             return -EPERM;
>
> just in case: For XATTR_SECURITY_PREFIX we just want to rely on
> security_inode_setxattr(), right?
>

Right. It's just system.* that is not checked by vfs.

> Despite these 2 questions this LGTM. Please feel free to add:
>
> Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Thanks for the review!
Amir.

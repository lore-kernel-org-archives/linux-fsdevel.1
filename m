Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854316;
	b=YtqPu0UWBaz194QyxpdG5iXSHHbJgHzCYDwQztQ8tnbsLNiSCrqSLA/VgE0o/wUxDmof
	 Ut9aiZ7QQnSol4VBzs3mdI4IF9CanaAbaITsHzPAYGE5e9g1yX2Zt5wSybScqMLg/JFiR
	 T5bRSwRZ1qsJqcUw1dMQoG8SENLmNTPn9wnWRR7eqvhvm/KNJG9J3tNffFC6f9lV2uhKO
	 uGNH/CMw1RY9EqF/HuOS/jstA42qp67m9VX0cpjP7bgsHHyjnTC/3jtsEeGDdhS0jwUAZ
	 LUjQuoyDVPTZhaOY7FGZhxSfRYNUX5up5Or5tE8D4olxip26RpW9M4RC3Y/QF04JGVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fW9aOK0sKrWIFLPY/+NtA69JmT/9oBQ1/wBWxRWKUJo=;
	b=tlxh+3MLTCuTWD/nkiNQXB2rAVax27P1mVawtbT3VGNJ7D7F7rkel/v8ipJUq83gNTrn
	 aEN6z2KKjEPXiSt6sy1PsAk6agzGelJCv5fcEIsU+aJcXP9ZjNlEreMGBwD1GY9SFryB9
	 sCSuiUzWtagh31j64uewJ8oXPFX3HwySOYMZ8iSBupdKwP36/rbWFzGwWqC9dmRD2N9qR
	 V3hXYczWO5imEqJr7JeoGfhbju/xuo3nArpaaxoV47GQ4RPdLDcT+Fvgx0Ee1ie6ReYpi
	 CF3+dnenrWUK4Z4xU8ei7QpinxiMmRdbCUww1ab4DYSAkiBep7suZKG5GptE/XJm3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aFLmFrWl;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E827606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 11:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E827606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aFLmFrWl
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so40907045e9.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 03:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797854314; x=1798459114; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fW9aOK0sKrWIFLPY/+NtA69JmT/9oBQ1/wBWxRWKUJo=;
        b=aFLmFrWlUZSfQ9KnikONiR5p+A/byGQu2vE+yiDHLoHQu1yRB/LgKUZ0XyqbJjuNBp
         OqZMDSNMWgMyy2Q6ba0mUfRITpx++jHajDgVtsJzunrkwN10iHImZ8qWffyKERGpln/J
         kLRQ4MHNVgEa00MkV2zu6Od/uGIqTj2fyipIzsVWc3kcXWwc52Fn07pAlV4xB9+qUpU5
         EmGRvoOFhHqRwwv9N8bkoYSHJpaMsUEV71GD1twTanQXmjLZKjtdquLgjgfL6v0dEXvf
         Gl1FA9G2EwxCO/t6B0+QiM7ab4Jynu9wXndcyn4eBvurpsXi1WfmXM0hps7Hs1fpCkA3
         I6DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854314; x=1798459114;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fW9aOK0sKrWIFLPY/+NtA69JmT/9oBQ1/wBWxRWKUJo=;
        b=qjfxfbFp2Hxz6WssQu7nTmBMyGDPwwduQXoaV4BQqVjB0CbPaW9/zdmHrMy0du+nYC
         TLUErTPJNvu4Ht444isS655aYE2Hz9SLDZVTTD0fcefya1CzEKWC2Hvs2wHHkwgm9bKb
         7HAhoXIeK0EMwJDStTEQp7kVeQR/+3kkSXN/Vdr3x1+nFJB6ZzeOJccEJSDOnerAfNQk
         4qlQhzDECApWJtbsPj/sz/3gbFbftOKu5iUtU/jpgAkF1CqIHVJAiPNhqp+LUjrkSLs6
         cAcm6/7e3rb81Md+IR5ZndrG4ikODLxNw0Lwm2zU3Gd2HbYjO0oUyCajd+P+6lt/5XCZ
         bNBQ==
X-Forwarded-Encrypted: i=1; AL+hErH+3+gOJCmrk3OImuCUwwKmH9wwPokdymU4Lpg+V+NxwQJW4x23OutLVkvsRTks5VtQ+ew/gzWb7OziKZ2f@vger.kernel.org
X-Gm-Message-State: AB4q+uHO9ruKOGp1PSaUW9/MRA7OrmzpZjAPQp04yJ6pVGKOFsdW+MQy
	OxMBVshage6m27R4DdIXprba2OT7yLr2FNBs+3jGpuuSfDXes6HC8xKpuwePQUPqxn3U
X-Gm-Gg: AZFdTZdpkSQkzRCmlwhCiOX33SeQBnmzp/6aYsZACxXJAT44YfTNj17kiig/rUh48qn
	QQektY5viNRSILk8JkMWq6+19+nBIQGSBMCoLXh855mb4Hd/ZwGMJhFUUlDMMGqSGqO0OKJAM2v
	lMQDwSOv5fYYkD0B+ufFP2oEumD4oAG/LvZRQFCw/2feQbyFP1WiglA7cNxUjusZG2SB072iXe8
	zndv18UH41CwT7SDxrIutofdCLy+Mic/WxYhF3A67k1CI/SO4rkPsG4stRh5nRZtcwK6T4fS629
	P9mL8AUoRwqqDqh3wcvouk1GrPsE6UAHRD3D2yJqukaD2J/clKZq2r5wFOIxrAFeoqLmeZ7CVJF
	YOB6SK5UyqimkXH49Tn1CbtxMvmsOrn6vWz4Z9zVo+uEdR9h/ZTdvGceA+9xcqm9zKmvZgwb67J
	UHGOJn1Vs+ZVv7RC7y553Xj0pDbcabS2Y3ROefJrSS8YXpri67rE4jz/+6Dlta7oSwKtxtxVuMN
	EmDRtI5G35GX1F8fSn/Xsf7x5F61vGEYVVndF2HQo4zxrRuuXxADJnMuPoEUwE7HLJ0CAhJc3Zl
	34cbRYgKQN5gg15wjoYVHNYolCP5hSSdThgsaElxRdkv+kjOqPQfxUiOutfWrMBvU2H7afR9/BE
	tGOizTynC
X-Received: by 2002:a05:600c:621b:b0:4bd:ca5b:aa59 with SMTP id 5b1f17b1804b1-4bdca5baae2mr17052365e9.32.1797854313752;
        Mon, 21 Dec 2026 03:58:33 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm210049315e9.3.2026.12.21.03.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:58:33 -0800 (PST)
Message-ID: <514aeae1f2ffe189fde2ec485d4e2d6c0678b7dd.camel@amutable.com>
Subject: Re: [PATCH] ovl: check ownership before changing system.* xattrs
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner
 <brauner@kernel.org>, 	linux-unionfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Chris Mason	 <mason@kernel.org>,
 stable@vger.kernel.org
Date: Mon, 21 Dec 2026 12:58:31 +0100
In-Reply-To: <CAOQ4uxgvR8BFUC26pJrRoH2YV6PmYfzZZ4CkCFCx=+QrJABEEQ@mail.gmail.com>
References: <20261218112032.4010454-1-amir73il@gmail.com>
	 <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
	 <CAOQ4uxgvR8BFUC26pJrRoH2YV6PmYfzZZ4CkCFCx=+QrJABEEQ@mail.gmail.com>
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

On Fri, 2026-12-18 at 19:57 +0100, Amir Goldstein wrote:
> On Fri, Dec 18, 2026 at 3:32=E2=80=AFPM Alexander Mikhalitsyn
> <alex@amutable.com> wrote:
> >=20
> > On Fri, 2026-12-18 at 12:20 +0100, Amir Goldstein wrote:
> > > From: Chris Mason <mason@kernel.org>
> > >=20
> > > A missing permission check for system.* xattrs can let a task
> > > copy up
> > > files that it doesn't own, and change xattrs that the upper fs
> > > reserves
> > > for the owner.
> > >=20
> > > overlayfs works on the layers with the mounter's creds, so it has
> > > to
> > > check the caller on the overlay inode first. But
> > > xattr_permission()
> > > leaves system.* names to the filesystem, and only the POSIX ACLs
> > > get
> > > a
> > > check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest
> > > on:
> > >=20
> >=20
> > Hi Amir,
> >=20
> > > =C2=A0=C2=A0=C2=A0 vfs_setxattr()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xattr_permission()=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 0 for system.*
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_other_xattr_set()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_xattr_set()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_copy_up()=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 as the mounter
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_do_setxatt=
r()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 as the mounter
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 f2=
fs_xattr_advise_set()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 inode_owner_or_capable()=C2=A0=C2=A0=C2=A0 tests the mounter
> > >=20
> > > The copy up stays even if the upper fs doesn't support the name.
> >=20
> > nit: Isn't this something we want to fix too? For example, by doing
> > probing via vfs_getxattr() before going with ovl_copy_up().
> >=20
> > We already have "if (!value && !upperdentry) {" case in
> > ovl_xattr_set()
> > to fail early with ENODATA (I guess for this :-)), right? We can
> > catch
> > EOPNOTSUPP the same way to avoid useless copy up, no?
> >=20
>=20
> The ENODATA check is for removexattr of an xattr that does not exist
> in lower, so there is nothing to remove. Whether the upper fs
> supports
> a name cannot be answered by lower and there is no upper inode to ask
> before copy up. This is also not specific to system.* - setting
> user.*
> on an upper fs that does not support it also copies up first.
> After this fix only the owner can get to this copy up and the owner
> can
> copy up the file anyway, so it is not a concern IMO. Not stable
> material
> in any case.
>=20

Right, my bad. Thanks for clarifications, Amir! ;-)

> > >=20
> > > The fix used here is to require the owner or CAP_FOWNER on the
> > > overlay
> > > inode first, as ovl_set_acl() does.
> > >=20
> > > Other tasks can no longer set or remove these xattrs on a fuse or
> > > NTFS
> > > upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
> > > EOVERFLOW, they now fail with EPERM.
> > >=20
> > > Fixes: 1175b6b8d963 ("ovl: do operations on underlying file
> > > system in
> > > mounter's context")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Chris Mason <mason@kernel.org>
> > > Signed-off-by: Amir Goldstein <amir73il@gmail.com>
> > > ---
> > > =C2=A0fs/overlayfs/xattrs.c | 8 ++++++++
> > > =C2=A01 file changed, 8 insertions(+)
> > >=20
> > > diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
> > > index acc54f6138ef5..8f3d3f51fbeeb 100644
> > > --- a/fs/overlayfs/xattrs.c
> > > +++ b/fs/overlayfs/xattrs.c
> > > @@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct
> > > xattr_handler *handler,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 const char *name, const void *value,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 size_t size, int flags)
> > > =C2=A0{
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 /*
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * The VFS leaves system.* to the file=
system, and the real
> > > filesystem
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * only gets to check the mounter's cr=
eds.
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 if (strncmp(name, XATTR_SYSTEM_PREFIX,
> > > XATTR_SYSTEM_PREFIX_LEN) =3D=3D 0 &&
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 !inode_owner_or_cap=
able(idmap, inode))
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 return -EPERM;
> >=20
> > just in case: For XATTR_SECURITY_PREFIX we just want to rely on
> > security_inode_setxattr(), right?
> >=20
>=20
> Right. It's just system.* that is not checked by vfs.
>=20
> > Despite these 2 questions this LGTM. Please feel free to add:
> >=20
> > Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
>=20
> Thanks for the review!

Happy to!

> Amir.

Kind regards,
Alex

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566355;
	b=w4fUNtqmtfz3xL6nA7DPurtVzPzMC9v8C31LRekQkHo4CQrh4M/HZbzeswbRs7bBNNBh
	 MKVz/TcMjxMTKU5YD9nC5NHsiIVjOg9F0noLBVoJzr08xWwGPznqGIq1dBlN5SON86gdr
	 yqXoTi1gFyLWwKcRBAxDj14jPluclecekkoyrcwNo2dEqO/RUlVgvAOIP4xfmAH1eHgYd
	 MKkhQGD8rUv38/kDF1vSne0sBo3pkLIexPVDLKTxi4UyZFc8rajgHe48qfOS9u9YBE51x
	 CjW6d3Ogpg+Bs8qOZyIhjWxqkkEfECM4pvq0sdq75oU6Pdf/9d5D6uFT9IXlW0jFOlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
	b=VX5CxKIacfVcfh9VvbCpJmS3KAqFyIl4YwXnuxzCqZGkreZZuDKEiR2DyFmUKE6fVDba
	 XRR7RZS65BvKW4TgLmzS7CLdTLmjQGxGcgBss5uAJ/6IRKg7m5wJF49ZIShKJx4Qhju3T
	 XRcGD6Axj/MWxRqSAL9azc5KwuhLTesBarJl0ZEKv7xz62T7jKZlgdBc78OU4+lXoiZtL
	 Q50zuHdoyzVPa8DAUOI/04dDrVOuVfHlwAceohwrAFw5PUpq+uvAIXECSxxA7tuJo5ozF
	 VbBQOb7IWKcnY+DglCI7xmo2gV00x31esj9oHevqyn+hQib/GXh5BkVnNFoMQ0uMLVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467C8606A682
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467C8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3019704a12.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 06:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566352; cv=none;
        d=google.com; s=arc-20260327;
        b=Li9UL42IYZ+BXnnqI3LUXTQwfy1dXs5fSLZY9cW1ThMOtGtm7qo8mXCgYXxmL4fxf9
         OWxldLj8DhTeJsReiSAZ/V8I97rQjdZufc0mjx0njaPAriBah96TZruphqePACOHu6IF
         6BqTTD8YejAWmzxAsyep8I95/NTG7LU4aQS2xzcTerDk9iEtRI5dMMBwEy+lDmLHFhLw
         OEI8qg92zu79XdUUH6WpXRrMMcXjWxlukax6ZpkLmdhe9AwE5nQw7bthws3up3DSOw/2
         pco6Ae4CGyQhaM/wDg7tRihLyXNc7lNiv+Xx3dBx9Q8dgg+L+nVxjxys5kNEc2+7jYX/
         38tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        fh=gyQ/JDkBtabu+B9WB59ESvnV7IsbiEe7BWNv0DSpWvE=;
        b=QfuopPl1S7m/kOs+4OqODIxDcTeO0As7wcWoUNr0UsCEY6oU85jPoSVlIkkCh47Hpx
         klsZV2w93ZvuczwPzZ4Q0iDVpedFA/SwN1+uyoNQ/wEQl4tRZeAhZuwSQZ8CnmUfaatS
         2lk0OtJs/DWWOawA/SGUggEqLWonxF8ohXXS3ITG3pFBiaEUdkkxCw6wku22dikrEHBc
         XZLjP/PLeBy5UzYHmvbJMvlEh1St9UWtYTPt0/Mnr10Is+95K5C7e/CRzvtNzMr6yGx8
         VgLFshc8kkvPfdDVtv/ClViHLGoQa5vSXj9t+/zKGtKWIQRYqaRMkZzO154p4XrgNJw7
         e/Cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566352; x=1797171152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=hSpMwpIMYnbEDLSY0293CBhOICvHQ9rTpEGa0shtH5l1IyI4ZGb2ZxXULOYz+jXgMo
         EH18pAWVbdIimZjKaJJ7+S2nPItgtXn/Cie9wj8fcqwomRUWNie1nqAAbN6YjkQkf7b+
         Ykg4sP4GZkAU2FsoKLnjNJv9J15no7vt0gY5dM9v+u6nhPYs4jET+M9hqF8DchyYrdjR
         bWC2mWLRlUJUzuR29ei/DrOclXX3wJwkGfWrcCL6tkd5FSr33HXe8G4kRPeCMeFeloex
         ZWCVjYDsnUFskgI6aUuBlJoLri+9XGT9TagZdVs+N7fyJUmgSmqQZXk6P5IvDGIVJyHg
         fY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566352; x=1797171152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=A2lHk5R1OMCPXQbvnHcovkKkElIMaCNC2XeVE7cVjiXuGv6GSOAGHcQlG2gloSLTlE
         iDTJECMl2FuObKjP4mc4Ixim63yZNQOjiXgZ9sOnOb+x1xsjCJlA+9fy3uJkhjwx0sDf
         oEeUKwyNvuaEpYncdqr3btOEAiwSZmM7Br/y2qITePYMJZNDmr2sl47KRhZfWD+hZ5pp
         Izu5bYU1D5xPE1cPfSe3UI5auHvXmOc1LtQmV+kOYd598m4E1idy1j1hOt5Cz0H6ZRN9
         hH3nj3mg0IOmzWs2Ed9x7m1ZwNzrtDH0dIjVQn3bMNZCbtq+wNlfUI+RzOsFteKo+rP8
         Nrkw==
X-Forwarded-Encrypted: i=1; AL+hErFjFyF8Q7EiRBPNOKNk4jGBCCrQbg96s715TZq2A7j9TA/Oc83tuoDTX2AXFnRure8fdjURjmlEuJXi/hcj@vger.kernel.org
X-Gm-Message-State: AB4q+uH41Y/yh7Dv8DLrM1dxKfrfo0QT/wh9Op/GQia61nO23WkSQq0K
	dfeS6QHH1JF8T0a5Azp+TCDPKSCfL723UTsQeUNPIQNOJXRX9glSNinaX1Wm/nlDjeuoBBSk//I
	wOiozR8GDag8LhhduFlNj8TwY0OxxiNE=
X-Gm-Gg: AZFdTZeePvXVG01l02qOM3Tl/8mGf+sOgXZd25/wKqmxogk+ZjgCg1qBHiaITOzfGdm
	4TaTzvceHDnDf6qENiZZETUnP6CVKBsTciYahPuNox9oTPpvo5xN2VEusz8g3AeFEXaIvgYq4ew
	UjHaz+0aRuSvg5eyAK1326/+9P4bbD9VEXnPCTYE7pHUnFNmW6TmLqkRgk8Pv2xEIKWy6PgBTnv
	wstitDolknDaSIk08NzHoPGJmLMGf46evTbORWQMwhSZERthuxKuwZa9HQzGCwXVPKhnxYbWGm4
	EB+Y6rm+bH9kzWJt+pTb9x67jX/4GDuCz00p50G67IXRWkyGrMnEXzDHk8gHeM8RfH0yicE4+u3
	UgWtCsKw4qmJmBGcNtLCOvfWN/l+fhIkPQ6tdTQkXVy6dz6+qjQEJdoAsw7FmFxE9ndhCcQ==
X-Received: by 2002:a05:6402:5106:b0:6bc:a422:fab7 with SMTP id
 4fb4d7f45d1cf-6bcc2261149mr4206561a12.44.1796566351450; Sun, 06 Dec 2026
 06:12:31 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com> <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
In-Reply-To: <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:12:20 +0100
X-Gm-Features: Aa3M54qyRNUZABNDLrpk3jsv0g9mmplawpbwNmXD_vNlQeJtobBn31tpqmrL0ZM
Message-ID: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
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

On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >
> > fs: add initial implementation of xflags masks to fileattr API
> >
> > "initial implementation" is too vague, this patch implements
> > the vfs parts of the fileattr mask api so just say so
> >
> >> Add read-write and read-only masks to the fileattr API to let
> >
> > to the vfs fileattr API, to avoid ambiguity
> >
> >> filesystems advertise their support for specific xflags, like
> >> statx.stx_attributes_mask, and to let userspace specify only which
> >> xflags it wants to change without needing a RMW cycle.
> >>
> >> The masks have the following semantics:
> >> - read-write mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace:   specify which xflags it wants to modify
> >> - read-only mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace:   ignored
> >>
> >> And they should be filled according to the following:
> >> - GET:
> >>   each filesystem that wants to implement this new API fills the masks
> >>   according to its supported read-write and read-only xflags,
> >>   then:
> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk v=
alue;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >>     xflag value in the struct field;
> >> - SET:
> >>   userspace fills the rw_mask with the bits of the xflags it wants to
> >>   change, then:
> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_xf=
lags;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the=
n
> >>     provides the value in the struct field; if the xflag bit is set to=
 0
> >>     instead and the value is 0, this informs the kernel to unset/clear
> >>     that value (if the value field is non-zero it should get rejected
> >>     with -EINVAL).
> >>
> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mask=
s
> >> selectors to struct file_kattr, so we can know when a user of this API
> >> (userspace or filesystem) supports them.
> >>
> >> To eventually make both non-masks and masks programs interact correctl=
y
> >> with both non-masks and masks filesystems, add:
> >> - fileattr_set_{from,to}_masks(): convert between non-masks
> >>   read-modify-write API and masks API;
> >> - fileattr_set_convert(): handles calling the above helpers as needed,
> >>   then calls fileattr_set_preserve() if neither userspace nor filesyst=
em
> >>   has masks.
> >>
> >> Note that this is only the initial internal VFS implementation: it
> >
> > Drop "initial"
> >
> >> doesn't include any changes to UAPI yet, nor does it include
> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> >> project ID using masks.
> >
> > odd remark - user cannot set anything with masks yet.
>
> Should I remove this paragraph altogether or change it to something like
> "Since we have no FS_XFLAG_PROJID yet, return changing it as
> unsupported"? (or something else?)
>

I think removing it is fine. I don't see what value it adds.

Thanks,
Amir.

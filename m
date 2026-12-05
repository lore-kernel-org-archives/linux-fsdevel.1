Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506985;
	b=kbkg+2/D4/3JcW2SWPcpY0WPnP+KQQQ+NmQarpDs6QbrkF+CYA0Q6yegWqDBHgLg0yAT
	 RvgCJR9X2mHxf/5lfhEwvQcEIvlSAUsSdPcszuYhIV4T5ajCI+hy5PkjeK838grnxsckx
	 r5VS3H6Igm2aGimGjMPWDElzOTJrkL38AWq+4IbqVTBXR8fKm0vIOrQnxGTmKzV0Uf615
	 sTdbKjGm6H3MnCqoPybNDLABj2qzG8TmIATm29dEqRbxI2mEAJPBBY/QyqM/046Yhi42i
	 KugplCO0h+BwUunTXzmYB6/VwzReDil8tIUoXVlK3pTiSF6sc46ETcvZeQyN8cpA5ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
	b=s/BQZHRF/5YWE4ehkGQnBRIWcFAq7WqfQ/TDk89qtIOhwXfWgsdDSiSYDKvdxFPvKCmo
	 Ilkr00/MXKHpIUEi8OJLtYW2FdljPZgPKN0o1sCuozX59BtEk+7fZ+BcCsVVDjH0VkONu
	 y44UmZeu6kaFiOM1URpVrh97DdAfxvbXO8Yvy/lLOgQg6YGtvXuT3aQ9L6hl4VsZJW6KZ
	 46dQesLWRt0N3DwVatvgudNkv/drMleonm/TP/Po3mFiNWdYm2LEUprX1hdYNsr1N4/QL
	 4cvzZIb5w/RNfXR2BSMZRfPFpEnLHgpaVvTWMlZtt4SLebTdPcz43C2mmnew5asqdJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B06606A330
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 21:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B06606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2311693a12.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 13:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506984; cv=none;
        d=google.com; s=arc-20260327;
        b=QKZ5Zyr73a+Ei2r/1GtyX9/dxymVMtKfvgvej+t7G4pka1WNK/DG19rrZtStA1PM+y
         LvXVc7U84qVQDUDdL8+PiNiMtAgvuviQKkI+TQ40g1tDCMMMK6VXWPQYFAIOU0ZRbWcM
         AmJiATax8MCxu+N1zPe4F+9zZfD6XmT5yusQPpt3ncXbGKlXDqM1lxng3MkMYMy6VRIf
         +WFP+b0u/xtj47/Et6CMqsV6EqNoftwBhp1g0i8hlXuqwC+5bfuRDVRyeG0EPG8RfM2t
         JliwhlS0G39VAoNkxTNBvk1TpiAd2KHDT5DhF8H0cUz+JkaUPe8my0aFYbD6Ai/LfYYF
         J7rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        fh=7C0M3ahKmjfag05Op+9FKTwwRAmmdUHnVaFF6FhGAqU=;
        b=gJ5y/TvYNvRpAghNEdfPYPTQrHvvAg8xkh/v+ePq08hbnWh5n2zEQHK5ke+d+ik7R1
         44Oxk5YApcsCh0W8FU2lgWq+Wk7NmF4QG0rOcFkXAhtMujzGWTDRYCsxSB5gNqBkwwDV
         seuAtRvRnSQHBLJW+MBaR2afFU83w4G+tzKLPjusMG+BUrJmC3riS5x/mqfZdhBUHhzT
         wdAtQN7hsevVyYHP7vtmxVSlxryfv5Ii/1RccNIVfJNibzKe3GpOej8Vv+a3Fokij/Fr
         GCwdTHmhVFhlHMhvQzLYkgyuTiQGwE71b8NBCoz1hTOMxVzgc24Eqs9NCK/9ZvfHUOyC
         z0qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506984; x=1797111784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=RhxyS431yrkt/VPjJ5sgrWdnOMziZQ9+4gF0qNzQ4oS74QVOc/p9t26Ub8ggoKC8Jj
         ihubZZS8B5r1ZINrKzAU2mT0623o/XF9xqsFxDVrm8mDz62rNJYgIvRb4/gl0o1JJXrB
         3hNI7dO/ByPAxJJPv8+agt2GnBl4tQ99wyMl7kwbw+ZAUkmLQDhPokKqBfiELR3khz9x
         cRney5jSgesMAfWdjgFu90x6okJWYTfIpr3Eh+iSXwoDZYV00aaGA712zQ9t8PXgomhM
         swIS5MxcB57CHD9MmGBnEQFYomvQSzyT9PZ2dpHAQ9yfpFJOT9jVQIRb/7azyWjvZ4ZJ
         /yRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506984; x=1797111784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=Zd0ZgE4yBacIIdWmDPKf4nTFmVNZIljTEcGtIAEPsgapQ+dhoQkdJufOB/o27nVzkg
         4PskHXRh5HdR072MJguk/GnnaRBsN9Nu1Op3FU3oZkBdenoXmGqx6vF8ShUcgbzi/5If
         YFFhVzBaGYDw3YLY8fI3Pr+6SPQqXrBnkwb9QjAeIvT6Evqs1QCo9y3CXfTO11E2ub/V
         SB3VFr1ji1toNVP8G0KUKDpxIqsasVuz+HoqDdnzXqbdfbBG5BO5dPl+SMJqGaM5oOqH
         ROQ50dSQXUqdT15veATg3Xga7Gc6VUYrHXXkwZf8m0ATBjoojZfQGvly3Rsx7spTG0T3
         GWAQ==
X-Forwarded-Encrypted: i=1; AL+hErHjAp4YNRjmnRHIadbI24pAD8vRQLTJ93r39LDZUSnxnQEI34jgBe76/kOnboxQrI8QD50AeeH9lh5wadWm@vger.kernel.org
X-Gm-Message-State: AB4q+uH8DDHpuFTsKdjpYjmGRqV10j7G9YEFfEjpOXmr1Ic+0600+gDF
	9JV+POugsBoruxNSP+2bNL/QTRyArRKeqgpScxplmpX07tfwSRM3ZjpBrPuFk+oiOuXQPItTXAu
	PACKtNFySZ2279AI5Gjb3VRbouZ2N+/Q=
X-Gm-Gg: AZFdTZdrQOspS15FL8LoZtC+NG4akSta1TU78eORmVK6qJAUJ8etK0zDNWD7yXrYbuC
	i8VgByITU+CtX/VNpijWfpCOPFbK2z5HaN1sRcFlIR2T0WhoDXu70p87pSDMthhRmD/k0kZ1p1R
	42YUSNMQvNf+5oewTmoIF8GvNIwQiyiHpmdiOMy/Tk8zbPz39SK0uAezagWR6GzageXoCMdPhlR
	6fp4gQhihQma3dVun8RAt3aVyWzjGNQkJWy6hNw9Mb6V1Bmh+798QWPCsUZOFIzgckDLJ0uAZAF
	qhdDx60pe1vNwEuV59nJKZ/neFUon5yKC4B0Sm41YYyNqhUyypAw4wIToKbMTJ3G/qhCRW4ohb9
	viCA2C7WjX7RjDzM6515DD4vKeO6k2g3/mJPPaJD/E9vzAItWmaV+BSkiojuXhyxlMR3XlA==
X-Received: by 2002:a05:6402:4517:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6bcc1d0acf6mr3938335a12.7.1796506983647; Sat, 05 Dec 2026
 13:43:03 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-9-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:42:51 +0100
X-Gm-Features: Aa3M54r9SCAbIN57tojYKCUZjFcHZbMDDA--p68PAs-JgJYlOcZUxSHBJ103-JU
Message-ID: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add transitional get_only_masks selector in file_kattr for filesystems
> that want to advertise their read-only mask on GET but don't want to
> receive masked requests on SET.
>
> Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
> treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, is this commit message correct?
> This is what I understood, but I'm not 100% sure.
>
> I wanted to mention the actual bugs fixed, but since I haven't
> understood them that much I didn't want to just leave the robot's
> explanation in the commit message :D
>

It's ok that you framed it as an API patch which ovl uses, but in fact
there are no other users in-tree at the moment, only a future one,
so we can frame this the other way around, as a property added to
solve an ovl problem:

ovl: do not accept masked fileattr set requests

ovl_fileattr_get() reports the real inode's masks as its own.
When the upper filesystem supports masks, the VFS would send
overlayfs masked set requests, where fa->flags only contains the
flags selected by fsx_xflags_rw_mask.

ovl_set_protattr() treats fa->flags as the full set of flags,
so for example chattr +d on an append-only file would clear the
append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
not catch this because the request does not select APPEND.

Add a transitional get_only_masks selector, and set it in
ovl_fileattr_get(), so the VFS converts masked set requests to
unmasked set requests before calling ovl_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577789;
	b=Q2He5fKi025+4j+cwiFIeZqkPQd7VHP+SViVesvNwLow4rBS6Kk+W8sFVZ24cgJsB44I
	 ctQekchYRxxtQJO+IbGQTyD2ZLrwggrYaLqUgKSHLqZdJQ7+ubf7hw0bAgebIZcS4K+T6
	 rVcPIhCc4ddj3bPPGxIY4hUVvoqjnm/5ORRs984zTkcw91hh6l2hB3rUqRMLEwvM1N6PJ
	 vsvRSt8ypXbsaEYfWa4d+jdKZMsACnQrIEc+ehjqYtvUZVPH+B4dGMlWRUuUnbx2K5RDf
	 m+0eDFPyMx/GUN3TUIdiAWXnU2tU7VUf4zY1UvCqgvD8VpKoaeLLp8fEeykVtGAJHcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Aqo+DVuaXFS4Q7eo5zDl/26rBM7MpmNIYml37TaSZCE=;
	b=xQn7MfCaimAoXKFlBjRhVVRykOIeNMYXg5b3jHj21bZBmgVZj9VivVdeqrz5I2Tc1KCj
	 aWikZ5oim/FCP9h26bQ0ZGLdoj3R3dBuS/oAVjGgBBIxWKsdsPMHP7a8gig0LzrNBbW2O
	 6+IYnUZso8FnQsTkQ7EJL7BeChDytJdc1F8Q7w3riXZi9xzJC4lbfqIOeonO5TgXllH0k
	 Oi4pfNHFcjlryjT0jEP91M90mCJu8obzF7Sjmz/vQQX2NXBRHSIVqwh/cZJZLH6L+kbug
	 /Tuu+qJz3joeBoOc18dj6xRhhhcmcanQdTt/gVzgou/4mg1kaVu8qRYUHW8zLcxzAJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFZz5MH2;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88F9606A326
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 17:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C88F9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFZz5MH2
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dee593f18so2752393f8f.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 09:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577787; x=1797182587; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Aqo+DVuaXFS4Q7eo5zDl/26rBM7MpmNIYml37TaSZCE=;
        b=oFZz5MH209YoDh843k+KiInuJbpooJYqh5iHAUbuOWhAz5QO09ueTkgOfBlz0lXjQN
         MvNdJRLTZD91uT9oWO9UydWZiO3e51krr7BP2xcmATfOZmz6weGJKdDygVMAnnMTtwbf
         0SmD0HDJIeyEBeVcLSH2wqQ00sDBnNOMYd+RA6MclBr0yqID6vMM3DPX4eBxqv6LuEFx
         oSdN5M2HKUbHXw51UfVlPde4jEcP+YXSnFREJBDg9O+1zmTAh9lp6fxbgFLUb8WRihto
         Mkb5GNVSSkAJz+azwIndApBryppc+pg45K+wI//gujVloqUoaBB28B3RfTYVCQp6PX3/
         gC3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577787; x=1797182587;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Aqo+DVuaXFS4Q7eo5zDl/26rBM7MpmNIYml37TaSZCE=;
        b=sZlxojPmIhjMCD1zMFGCbcax+JbqI//SwxESB6pKdwvIBhYbA5ijIoHdyBllTJs14G
         //RBwUB99ZxfGHrBO73hXYOEH5+YOo9xCTfuBCUvkav8cSPhD+0hZaGqfChPVh49Y0tI
         Rz3zGjrBHuaHZLuvrDGavgvKXIRzNh6V6zOUKDdRp0JZ5NGWouLtLRjkeiN5Kcy3HnFM
         RtnI9gSaPK7LrLkTaLptw0to/bSWChJYIbQqM1yRhHxGP6/5aLvHvFK5LjEKNuir2PwS
         y48zCmjsMg3Z1k4wJ8XQL3GKgApdLh53q0soI3CsH1YUvkRl04EjlK/EQwYL4G7svU8Q
         rmJA==
X-Forwarded-Encrypted: i=1; AL+hErFOiODdS8y/0U9uJxLNwA8ClUeD5s9iurjWrPpKVCggZxk6Fps4LPSA3BiV7u3MvmY2VuGn90WL1AuU1YJ6@vger.kernel.org
X-Gm-Message-State: APuU4Z+DlNUX24pECrCYUASF6yQAAHvaYbLkgLHyezL8md7zBmh7bhCx
	RoRXfBKH3W48ZTy7MADGzXx4OmZ15YPBWsed1n/brEOM71E3xGuNlIb7
X-Gm-Gg: AZFdTZfZrvmSz1HfXwdeWYKw6TQopu33/rTQhXkBwl1jmTTNYlY9D8kDUlpDP1yQ4LM
	m7KPQAyHw7XQp7UJ2C1oLwtQMkIddlH8QVi8lqvXk7iljBWLznkYBA8ziIwOG2Ql5wgCv2aP8Vv
	U1mduuluP6KYr83Yjlmld7Ngr4qCFfVcRRw3TK1u1fIQ/FRZjESVTEYz2cm+Iu0Pn0TE6ddSKtg
	jKt3gVVBJOcwtYZfKcWP1WJT5ADuQzxiRVHIq8771Z0XqiJYqm9jP/yCslbNEqdqzsJP4zn3aPp
	azhR4AbmNXexTZ4XSgk0XLymrdlsUhvPjvVBfPG+C6NaJEAdgd1v6qXj/qfc2IBvF9AR3gfgMuU
	7Tmf9tOgBtsxiKrXxcFqZ9payf0PJRk1HNOAsvOluj8AcrEm+Y+WNOZbGbg1/waiH+qRUE4Bex6
	CMw6LGDOdyzOFMFpE1K6gxqpBby0S0pQqTUdUBvkqcpIL+iQtoplbVOZ0v+XXkPsEtxeAM9Q1cc
	xdyXvz4UhU6Fw+aoQRQbWZn7xtSNnNIphddw87tWLSHnYB3VmrQ5DhD2kF9g8n02q/GrHWvcJyh
	I2qmNhGxyj6Vz+Yk1mch5LudXw==
X-Received: by 2002:a05:600c:3e07:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bbeb6eedf1mr153096905e9.2.1796577786970;
        Sun, 06 Dec 2026 09:23:06 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c68f0sm91720495e9.3.2026.12.06.09.23.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:23:05 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 18:23:01 +0100
Message-Id: <DNDTO6YS9LR8.2DZY6RHDIK14T@gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on
 get
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
 <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
In-Reply-To: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>

--668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 6:11 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.co=
m> wrote:
>>
>> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>> >
>> > Add transitional get_only_masks selector in file_kattr for filesystems
>> > that want to advertise their read-only mask on GET but don't want to
>> > receive masked requests on SET.
>> >
>> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
>> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr=
()
>> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>> >
>> > Signed-off-by: koraynilay <koray.fra@gmail.com>
>> > ---
>> >
>> > Amir, is this commit message correct?
>> > This is what I understood, but I'm not 100% sure.
>> >
>> > I wanted to mention the actual bugs fixed, but since I haven't
>> > understood them that much I didn't want to just leave the robot's
>> > explanation in the commit message :D
>> >
>>
>> It's ok that you framed it as an API patch which ovl uses, but in fact
>> there are no other users in-tree at the moment, only a future one,
>> so we can frame this the other way around, as a property added to
>> solve an ovl problem:
>>
>> ovl: do not accept masked fileattr set requests
>>
>> ovl_fileattr_get() reports the real inode's masks as its own.
>> When the upper filesystem supports masks, the VFS would send
>> overlayfs masked set requests, where fa->flags only contains the
>> flags selected by fsx_xflags_rw_mask.
>>
>> ovl_set_protattr() treats fa->flags as the full set of flags,
>> so for example chattr +d on an append-only file would clear the
>> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
>> not catch this because the request does not select APPEND.
>>
>> Add a transitional get_only_masks selector, and set it in
>> ovl_fileattr_get(), so the VFS converts masked set requests to
>> unmasked set requests before calling ovl_fileattr_set().
>>
>> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>>
>
> On second thought, after seeing your answers about failing overlayfs
> tests, I think that overlayfs should not report masks at all, instead of
> reporting the masks of the real inode with get_only_masks.
>
> The masks of the real inode do not describe what overlayfs can do:
> overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
> does not allow changing CASEFOLD, and before copy up the masks are those
> of the lower inode. This would also take care of "bug 3".

Ah, nice, thanks.

> So in ovl_fileattr_get() something like:
>
> /* overlayfs does not support fileattr masks */
> fa->has_masks =3D false;
> fa->fsx_xflags_rw_mask =3D 0;
> fa->fsx_xflags_ro_mask =3D 0;
>
> This should be done in the patch that introduces the vfs interface.
>
> Then, this get_only_masks patch keeps your original v5 commit message,
> without the overlayfs part. It should document the future user f2fs with =
a
s/f2fs/ocfs2/ ?
> link to explain why it was added without an existing user.

Ah ok yeah, I'll add the ocfs2 thread link to it and move the ovl change
in the vfs patch.

Thanks,
koraynilay

> Thanks,
> Amir.



--668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxWZ9QAKCRDmj22qf5IG
XKHvAQDeWJtbFhcRcZoW4YB1TcDe6ZVF9U188dhuJDwf85VX3gD/UKv9OPF7qIIH
EuDLyrIHxgRrI2XSHrZh7zleG0xfeAA=
=sGcO
-----END PGP SIGNATURE-----

--668a736fb5304f833f0f1bda70cdaf39ce504a0aaa4672d0ee6520d1fff1--

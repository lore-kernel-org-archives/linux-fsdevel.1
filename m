Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093555;
	b=FM07r5NLAXf9W8DMoNJK810Zq3fqWuKFsO5flTqwOaqHggb1ViWRSsBvBugJorn6pdy8
	 MUJEe1BSVdC6gzzRWn2H93WN0fBj8+/RW1HBqVxM5vtNeypYitw8OqcHU/NtHsG0fUL/M
	 B9UZuo/2BTZdkNUrRqqRj/NubAfqTQOTUDyVhuuZgml2kog/7TSbNlSuJHJPCNiO6GMWK
	 h7GGzD1w7HxUKnyam3erY6wSPXK/R6YXvM85r7VYsRLjE96C6/N6l+BCtHhNVtkhy01xO
	 nlZFQrBnM163IrdQdLblhaE8MR2xkDK/3Crh0gtovJiz+zqRIVdcpTksAi/7Xs9+5WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
	b=Yk2TW3Je7I8BL0AOOSSKAZ1nijBgEb1MTani1kL5FiSvp+e7rn9u188GttxV+SGTT3FF
	 Fn2Ak6xb489nDHIShVw+v3rNUQ2FKn+q+38xzzc3c5UMcQBfP9Ce0c6W3jyUXKy9Fvq6k
	 U/MHZGYOM1JA5XWoIGs0jMAQ008cECmTw93IG4U6YhFguNCm6OHE9yUx6zJMGSdjp1OvA
	 x4ldrovXVG256MNV3Rbt3VlUKZ7P6LbLZleBy2Tfl0aCIpLkNulm2XR7CmTL4vDjsmzIE
	 JPtzMZR0bZaZtwA0VkrWTJRzPJk3NevBcdwNijezYpcC2+2iH4BUSQfuL3QN3KiDTcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DBB606A329
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DBB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c413d329e7so240576a12.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 08:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797093553; cv=none;
        d=google.com; s=arc-20260327;
        b=h45ZcU2gwBqrs6QNUUqxeDEvmF57IOfEOkwWbXJLsbYSv+A3W/XVvx2Ie1fEiYraH9
         lJOoEnVhS9Y3p7BOv7Pu9F8AGtVYPHURd6J8mcS2+uii0dipEBZY92WTwJlCXo06rxVN
         V1/+0bUdJ6KSELzPA64hplGaf/7xOij1jxOe6JVFccbgNFvIu4IjdM69Ad0tzZQahCLT
         NZp8McV+iVkBhRq7RAJH2huTYEZSgi+6tmz3t8F/e+IHAyk4BR9GgcjTJ79lMaT7ssfg
         eS7SgHzjEyJrQjlm7rBsX/LcOGwuQ0/Kz2V6ATFVWCcQIpn9xoal7sqLajyA3kSuOToR
         fZ4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        fh=SCVx5tIy0aCoDRpPhfkcaDQD2OUw4/tB/gSTwgpv7/0=;
        b=f4Y9EGB5UhQHH05KOaE4matY9oWZQxrNzAoBuS6S1L6EEkKUePyXEIERXmGyGNkE4i
         9Ozz2pkB6tknfhmFN6gvXo01LSJoBcwG+78ijoYn8q6JcKNMbVICI/PzXCR/UMoV8QdO
         6tjtHxwDWcsoDaHkjnDcDNDNI3FEcIB38XNgwa3T3maA8gR97ClUS9VvkTRoS2iAIbZe
         arPIeIaG7U2PPSNQQB2BdeWNPHpd9M+C3UyueUTqolXiEA+nrcgFaabMMlPaVvKmdRc8
         8QdMOfLxNqmp7C1MXzV2tmMoQZ+grIUgnDNWV7GkhFiObMmla0W+qADjFQaMCgAr/mL4
         vGRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093553; x=1797698353; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=la+ZZYwSoNSySr6wWppABvj6LMfu4WWn5NnxKjlRM0xQLL+iVTTSDYKVBcMeDXvWBM
         bz3f+BctxMLJk1rXiARz0TRSPlHY9O5xXe9d3vuy6Xs4SWFtICPuidowZ0rwnX/J+r/6
         1TwzykM8osBA9DdDAi6ICUwM9c1rz7P5mTWLe8LSHpt2kPt5FMGaugsO+PrGfoSpX4b0
         zvYJXOnTg6X9bNnSoZr/D60Q2AxmMTfOuy0SMKbVESPx1ZzI44gDwloGwUn9alDgHnpo
         fJ5Tp2YNAKOVPPnLUvxkqVC3V2qIL9T5GjgbAbNoPlC64hlsHU4xV0iuKK1Sl2dRnqru
         ZOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093553; x=1797698353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=URQm6yOtIQCJLkuH48XiVsNf9TY4toh/RmT1ENNBYwDgZGtTdAqZWWy/UNzf0EQiJL
         6A3320J9kfjGnFrMm41Ukkbf5tpwoHdkIq1HpQLbVCM37J7xpH7QJF12Oa2NxnyQiePc
         R1CQIXUnkc9G9h58szJWh/PJ2RENp9Ro2PwBaUsUqUucad+lIYbI89VqI6P2JkVwHI6a
         U66MzsO+0xJgUZqtvG8Ao7wYt9CV1Jkpen30JZRuVa41OquszKoTP+jPzPxALPx6IDpg
         PrQISpp/40e1HosZxloupymEsBxitK4vO/dHdq94fP/wnGeBmTXzyU20OW1uesVWWKO3
         st3w==
X-Forwarded-Encrypted: i=1; AL+hErFbR5CBNlyoG/ShvRfFiHrl+CUJGhrmf5lomXEeNyrrsRlstGc60i1/5WnnqZHXnlPU+jYvzmEgutvy/ufq@vger.kernel.org
X-Gm-Message-State: AB4q+uHwEELuaGxv9nRqD3caXzyREgzaZ+TXC5lNdeb0Lpf1VnWZKvKO
	WkBOeJ/QyJnDyFsLz4qukZOWRI4Ff4ia1ddEjIX46/oB4H31acExfsyWfXiKrjPrTgKAX3GKfUQ
	K4UIFuBGZeBUyH2eQUlvDCi57h3B9IlU=
X-Gm-Gg: AZFdTZcDS2Xmj4q+oPylLU0K4Z5IMrZgrZ/enH04WunwWkdpNQSS/nhL5SY7hs3X3FA
	VUmIAEjWm6GwcAc27hLdh/FfVNpoP5AmZxcJAO26mnfLoTeOQc42BZ1pVN9EmIVjEnjSeuoDTxJ
	cofngqxAilBNJd3NWPbZaFtG1+UHRd3mKqquAv5AwhGb+/CUypkYd6dLln/l/ggQl67rrr7XJ/y
	+HSYF64/2A0f91a0C4/O40TF4Tb5x+TcfyN/bu05wMqqU/d/aPoYxEji4t6nDiJtqjqA3FbfNFq
	OOi3Y3p6KC/EKDdlE6WjD0CEPrpooRMmRaqXnsb7bff3p5rP29GHFJkFTKDqmhsDlicgRX0b6zw
	smQDSE45q/spJrdpcdyDgDnV7e7g1kLRi2At1kxzrnJI4PjGFAZwW++4gqZ5YaEd/rs2Y5w==
X-Received: by 2002:a05:6402:90b:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6c3c58fc3e1mr638174a12.21.1797093552760; Sat, 12 Dec 2026
 08:39:12 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:39:01 +0100
X-Gm-Features: Aa3M54quFMqeV_uvHpb82bOvzbqTD8kjieoRRmgl3VYHZKxMpwonLI9AT0-cEo8
Message-ID: <CAOQ4uxi5Y3_jgt35JiVkAFOEmKnL0e7Q4Z68_tTkZRTdRBDoEQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: Chuck Lever <cel@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, Theodore Tso <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
> > 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>

Hi Chuck,

For my part, sorry for not noticing the linux-nfs spam, but for the most
part, I think this is definitely fsdevel material.

I did ask Koray to slow down a bit and do some offline review cycles
with me on github before getting back with v9 to the list.

I do have a request specifically from you though.

I have prepared a cleanup series to sort out some of the mess around
the semantics of the api and the new CASEFOLD xflags [1].

The main point is a change of behavior I wanted to run by you.
Moving FS_XFLAG_CASEFOLD out of FS_XFLAG_RDONLY_MASK
so that ext4 etc could set casefold also via the xflags api.

The fs where CASEFOLD cannot be changed already deal with chattr +F/-F,
and now apply the same rules to the xflags api, so a user trying to set
it may get an error rather than having the flag silently stripped by
the vfs.

Below is the full commit message of this change and a link to the cleanup
series.

Do you see any problem with this change?

Thanks,
Amir.



    fs: make FS_XFLAG_CASEFOLD writable via the xflags APIs

    Commit 3035e4454142 ("fs: Add case sensitivity flags to file_kattr")
    added FS_XFLAG_CASEFOLD as the counterpart of FS_CASEFOLD_FL, but made
    it read-only in FS_IOC_FSSETXATTR and file_setattr(), "keeping the new
    xflags strictly a reporting interface", while FS_CASEFOLD_FL can be
    changed with FS_IOC_SETFLAGS.

    There is no technical reason for that difference.  FS_XFLAG_RDONLY_MASK
    is meant for flags that are read-only on every filesystem.  Whether
    casefold can be changed depends on the filesystem: ext4 and f2fs can
    change it on empty directories, while on other filesystems it reflects
    the volume or mount state.  Those filesystems already accept an
    unchanged FS_CASEFOLD_FL and reject a change, because chattr writes back
    all the flags that it read, and the same applies to an xflags request,
    which the VFS translates to ->flags for them.

    Remove FS_XFLAG_CASEFOLD from FS_XFLAG_RDONLY_MASK and from the flags
    that are kept from the old attributes on an xflags request, so that
    FS_IOC_FSSETXATTR and file_setattr() can change casefold wherever
    FS_IOC_SETFLAGS can, with the same rules.  In the UAPI header, replace
    the block comments of the case handling flags, which say that
    FS_XFLAG_CASEFOLD is read-only, with trailing comments like those of
    the other flags, and mark FS_XFLAG_CASENONPRESERVING as read-only.

    A read-modify-write of the xflags passes the bit back unchanged, so it
    keeps the casefold state as before.  A request that sets or clears the
    bit, which was silently ignored until now, now changes casefold or
    fails with the same error as FS_IOC_SETFLAGS.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833440;
	b=eWl9cmQlblDZt4Cl62eE0kaxXbMdIPc1uZC0xKfu2KV5iXPz9ZauObjZdUHHEBEKqw0K
	 UQ6DaOyGRN2YYj9/RIBCwxEsWabgjYxLLGrYizf1UOs+yG9TvV+3rPluEXTI/ZQipi8rq
	 QatO73eDMB7d/62IAfGIHnhl+WVGGXI3STWErHZJvTzJS5bUDo/xQZGtYchhaA9g3K+qL
	 mstUXuBbbB8a8Cas3aGJoo+m58r9znMcimJtGx9Oyf+2IkzguXteh15V039WDw04De8Mz
	 KBHtGrWi1SpR+KklkQuETQsYK6gWscxESvZpkJqA7kQ/KkAo2E6xA9dPob7eLlRSsuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
	b=bd7cEkxmsqsv3VZaXiBAfns6zKsd/bZJFMWdZLBfHVAQpBtb8LfRMsMt1jAkKWPoWaiJ
	 279H5KZrUvrXzkzk/kS27eJE4bKUSQEPf0DXUKSkP4ac2vkEhXpcOHuvb2t586TuDRTrn
	 8VW/qrbz2YdNYQzJ6BRFj2XKwuveRNfGtDgTF/mX7BrYZe2WplRWOtx+uNW9h0fvtn6o6
	 XtDi+6Vnw+llbkgo67uasd1w/F0CVU5NDJQ30Ntnqi3pP03WaF2iMaBIsgTe8yWuO8LM4
	 J+DMvMgFY6UBgmg5xqxztWf8xTqZjHQgpODu9IuthRy9M9lzHJj6LNSLiv8guOJtbAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwxaKbcg;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86B6606A697
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 16:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86B6606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwxaKbcg
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491846221ffso1158707f8f.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 08:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833438; x=1797438238; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
        b=xwxaKbcgNsdoV0ttnCYPuE+P4Y0lDLzVVUmwzEu5xuej0dG2HXPyt+ut8AFBHvB6gX
         1Dp27AVUQUkKjevE+hMpftOjZR9Z5L0K7kGsQYYIkq7x7aTha4cBfd2kN5zavFBB4Qg3
         0s5LsiNSSPRomppjv0RNU8k8qz433LZCSpr/SBNVlSnbZ0LU8rVtjKLH/j/UaVdqbS56
         WDePJwsuaArLrRXj/kl0Z24mwF+dnujDStrtsVlaSaYOFznZeTJbEi6YYztovJrhPEP2
         bR7noIDbSC3+8KOdhIbsOdUNZQ1cj1RS2SfhHzx9uIK6UQ1lhw3YAHV2IC2iI/u+lXDO
         8PYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833438; x=1797438238;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
        b=QwhTFD8TN0uDV73r4Fe3tXAH7ONy//eFoGvN1Ux5tBP9pF+Yed4ObIuIKrEvRU6OE0
         shgpo/GfkhU7QJZ0XCKtG+94WBboKFQjjm9ZeYf1bfpNAPjbEVIDkqjUcYhuxdxIdnJG
         vdmIEN7vv+rLw39T7zLIXa2newtyZa0TXbPY4KP5MPK3MCxb1ip7AaebDsb6lmwdeH/V
         ivWYQy4jlm+l3XeNHVae+zTBA8FL1V/shjnmbhfQwHrfw5Rwg4V/V39oEkukIJxyMHoC
         qNgdjXGHtXtCIedWrw0M5oFYqNbrFimTwaBEgGN7mz7UPrteq8jt/ql+4Qgz3fi9crjD
         fCAQ==
X-Forwarded-Encrypted: i=1; AL+hErFa5TpCKX6bGOKC89wy9QAGspvgXgVc7ro1gJ3kHamF2TJ5sEFkd12x2TqQxpZPZcCpj1U3IpGlAjmvY2oZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGwo+6dPhsIpmYScnvYDBNZSMWkzk+PZ7k3YIyHiqj+wXB/m+O3
	cO1cg6wEI4KRRZxGRidby7baPQY/Islmb/mwXGLyVeESmj2sS57nlXlK
X-Gm-Gg: AZFdTZe4NBx14nk49qogLaXJvxz1z7ztZ/IheZWD+m1gEGT/3986U5nUIsbLTM/e98D
	ORZ8xB0MxZtUjN2jcZZJHmXraHI8jHg1dXr5SLJy4ZwOjgV5IIxhrJq7Y1S2P+VhY+T9fGjDdO2
	LHt8lAjVIMIZuhmsIbLnqX0jfdH9L/pJURIPxE8ojpMFrlDx/+QX/IX3/tMsYnINrXSAQZ1+Dcf
	OhM45VIAXbC/klkebZI72HwDZFn7XbT3j19OPMOjHY/kMSwz/pYwqxjYruKmEAvSOx3gpOjTYZ3
	MP6lbydcD91X7mRVHL1U1xYnZl/JWCfHio5PVENO+r7QIDdfF8BpLTQP1ALet8g4w27oicyrowL
	hf+AnYApMawXzCN30zjFE3z+km4rAG9mHpK4uRIcKzVsCkFFjTAx3ys2vCACNpbOeUc6cRmr+7k
	aoq5siPA0CqYR6jp37bKlWra7mzMfAxG9SQGOmWi4aUtt/YO0N54TJ4CifMseNc4bqlU5hBPFtW
	epBLwgB8iVXrvRIcRFJ44TLPLWTLC90Z3MU9ybvAQrXvHrRPGeELFquRLN7zb2s7T3CTWfH0THv
	8SMJZ+Og8Q5r0xfRdHgJ7pXnx5HEQ52mlNOHVseDjj6RPwK2
X-Received: by 2002:a05:6000:2c13:b0:4c1:4d45:f5e6 with SMTP id ffacd0b85a97d-4e04adeb5a1mr5922464f8f.12.1796833438001;
        Wed, 09 Dec 2026 08:23:58 -0800 (PST)
Received: from localhost ([130.192.98.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm7056162f8f.47.2026.12.09.08.23.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:23:57 -0800 (PST)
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
 boundary=a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Wed, 09 Dec 2026 17:23:52 +0100
Message-Id: <DNGCAJF95Z8V.20AQS0J7XWI04@gmail.com>
To: "Chuck Lever" <cel@kernel.org>, "koraynilay" <koray.fra@gmail.com>,
 "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>,
 "Paulo Alcantara" <pc@manguebit.org>, "Jonathan Corbet" <corbet@lwn.net>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner"
 <brauner@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Theodore Tso" <tytso@mit.edu>,
 "Jaegeuk Kim" <jaegeuk@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Jeff
 Layton" <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>, <linux-cifs@vger.kernel.org>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the
 fileattr API
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261209143951.211723-1-koray.fra@gmail.com>
 <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Wed Dec 9, 2026 at 5:11 PM CET, Chuck Lever wrote:
>
>
> On Wed, Dec 9, 2026, at 9:39 AM, koraynilay wrote:
>
>> (NOTE: the v8 and v7 changes are just copy-pasted from the individual
>> patches, so please read them there)
[...]
>> - put FS_XFLAG_COMPR in FS_XFLAG_RDONLY_MASK only (keep FS_XFLAG_ENCRYPT
>>   in both FS_XFLAG_COMMON and FS_XFLAG_RDONLY_MASK);
>> - update ntfs_fileattr_set() to apply only bits selected in
>>   fsx_xflags_rw_mask;
>
> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
>> 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>
>
>> Documentation/filesystems/fileattr.rst | 496 +++++++++++++++++++++++++
>> Documentation/filesystems/index.rst    |   1 +
>> Documentation/filesystems/vfs.rst      |  20 +-
>> fs/ecryptfs/inode.c                    |  13 +-
>> fs/file_attr.c                         | 392 ++++++++++++++++---
>> fs/ntfs/file.c                         |  98 ++---
>> fs/overlayfs/copy_up.c                 |   2 +-
>> fs/overlayfs/inode.c                   |   7 +-
>> fs/smb/client/cifsfs.c                 |   4 +-
>> include/linux/fileattr.h               | 136 ++++++-
>> include/uapi/linux/fcntl.h             |   6 +
>> include/uapi/linux/fs.h                |  38 +-
>> 12 files changed, 1090 insertions(+), 123 deletions(-)
>> create mode 100644 Documentation/filesystems/fileattr.rst
>
> It's not clear to me why linux-nfs@ is Cc'd on this series. I
> encourage you to trim your To: and Cc: list to include only
> those who truly need to review the proposed changes.
>
> Please be courteous.

Yes, I'm sorry.

(I kept nfs because I had it in the first version, but I'll remove it and
trim the cc/to list.)

Thanks,
koraynilay

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRJ2XvJtXGwULYEerQ0bnTtJTDoOAUCaxmAmAAKCRA0bnTtJTDo
ODDZAP0X1/n3LPhU5i1r8F+74bdO+yONlTFnULzzcH0aNAEe2QEAz4+aAa6C0x48
gApHXuTfusafbbzyi2ytXq0vWmYYMAI=
=TPi/
-----END PGP SIGNATURE-----

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d--

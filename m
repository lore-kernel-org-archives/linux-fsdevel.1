Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796340596;
	b=ydiCYjtKyRoFnIJuiiRawW/DErfG+gEyVd3stqZ8rQv3AXjCrQXnCXqIipDfoSPd7wg+
	 H+vNMR5uaSKHpbRND1A7eW8Hl3dCG/Sm2x9qLuucv5Yzmm9AiC9FxHlNX9/R9czJR7sl9
	 agHDgYw44UzLoHr/1CLMia6qKL/9xBHe5VXKUWPeBtvOtj+SchnhM+mJC4j35jpGO9Y2t
	 ygScQoeIwXEyLBs6i3KlhM0DU7KP8ucEgsw7UItfMo17V/+EQd1KeJErI7QbBe3/AHV14
	 YT7hz7Iyq4OcDx2p7H8gfJ8OLyE6rv4i9+HKe6QHd1hR51mZ948g2JcIyeUO0MmRNng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
	b=Z/cOoH7kyBSwgt5lbXsqiIGMNiksXt0rkxxyajw+cN/Z52D1wQZr9WDN4oMSUGp5nn/X
	 4eSdSQCJUzNpYrywJb6imZYNMX/vR8EDfOZKaz0ZeoS3cAX1Wy1UvWo3L9FQBXNI73YvX
	 69TifL7jM4NvEnBF/XfEdiexKLzDRpu3P+yEPm5JKOEtPhF5ijsFZ7eMGVvqjCC/sCmFc
	 G8yttC7EmGbyoV8LFe9QOv60pt9GqfTSXgeP1B+6ir6kJi8crTu0Len0Nz9OblKjYew0P
	 jEqDCGu0OfYS5g52EQnuSzGkFM//gaZ5ztpvGDHkgDKgB/PYslXacTAbr7+7nZF99jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o;
	arc=fail smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DCD606A330
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4DCD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2467013a12.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 15:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796340594; cv=none;
        d=google.com; s=arc-20260327;
        b=j2GaNN3La2K0Xl0ittVA0ASP3InffYuux+k6t2JZvuppRtJ6r8gdSdxLIaM18Oz/hP
         X1NMNVspZSi2MCSCjAlzG/Y8QOMSHDVMQzqc2I2983JhGM6bPz+hgDLRZ5iwVB6++10Q
         f9EL4UEoX519ZBOkA3vtwI//iLCJPwPdF+x371wVK/GSI227CQAIsMTnKhK4GqgJ4Byp
         WVkQamLXfuW7pyRaGN5kRS2L7bgUi4hUKLTHFL8tlhistclzbBNY6XhvV1HMQTCbRJfm
         9meX3cYl3wnvkCO9HXA8gjfK+uB080MSM2JOXZyQmSu/WrX7sPojhryEgdQFxriMkLxK
         7eLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        fh=PFI438lppvTqKq+Gq38DDSUN73ADZ4utN8gQfviBoSo=;
        b=oB+dAmAZg+bWa5r4dGKuBHjb04Sod8WZkHTp5dPmqrN4DPqcVQT/yRqODt6sZwlMvC
         t3qbSBrKtjYEhLu1rV96MvnultG3+eO5JrmNHfdfT7S0CTRoVXHgGXfUtBaVnfb8Td0j
         bYY6sUUBGJNlKc00V02fH4S/I3e2Dl6/gZ3DIyRqOdBWzLgDlD+HgLtDes9B0Mz+7cOZ
         Z/Sj2UZIbNO8npeI7WuwXmxpc6d41PUiw4rmdGY+mQwqRYf1wxflfkug6tWWm/YBzddy
         Dsiy8k+H3UlncPa6gpSWUNVhPCeoOiogAuXgjm4E1jTRKuf8rm1Th72NeDUN5AOmu+Gq
         sf/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796340594; x=1796945394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=O2Wy1s6oovfDNveQErqIF9d5+DmhZYSSsdVjzVT9eChor3MRNILzpNtyi1FGgdX0sS
         DDOVOf3KgXISZrcwuHgNYGdpM+4zJsCBK7oSmgGXgmByUHdHYUfx3h/HNmtG4JZZFIaB
         7jBAeNDxvNF1RLPNIkjNvNt5bLDNRKShTFAh8CAC83YuQYiWfks3C7nGhObSPQ5I8ldH
         m8C9V+e5o8SIl1Rn5LtBjg5vwiraV9VREerYYJMVrywkvnQcWpjA1poz9h3CLRlVVn8+
         7htOVK47NRwBy/Pl+B9oSzS5356+I9S9H6Mh1ceNEPvOSN9u6sOHJNOUzNuzTKj4Gi4W
         Az8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340594; x=1796945394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=gdojsmGBHVsomx3ogEtI37UdexirlCOIwuJwzrlkFZwxxsAbsML7ZTbTjMUC0qiaO3
         jaYVenMhjmtCqjIfIScfolfG44R3oVCgRene4C6XukBIxVkvWeJtmmWqCSCI8VVPz1eK
         OGBGZ36t6/79tLO9qao7O6F67F7rTzzDlcPCiODF1IX8VTn66y3DahtvRj0CKLwYq0yb
         RX7pztEztMK+DlDCXGaLMdApvqSsSgwy+M0fTbY/j+D4dlBjuWHn6WzKVAHZd9nzBvMr
         n++LhTJKkO5FwW4bquRbcLPsJckk3URbx0iU2Zax60tZIWcN/UI6+KrqvB2Vao6CUaeB
         qD3w==
X-Forwarded-Encrypted: i=1; AL+hErHNvantdMcr8a2tzM7d30V1d/B29FRWABMXc7S8nI7wjgmJu5bruhGgcojYvMfWaKrwDmV2pv80FpbR0p63@vger.kernel.org
X-Gm-Message-State: APuU4Z/e/FMwCn+vld1Eq8SU9XRr2eptd9c1y7B9atvaIfFlzb2qwlMq
	RjVA5Rwy6/Z3kW/KZ2yNiXxe8Q/0CMR4c6NPeJPJRzbFxUx5I2z6IumbLpxsp/wWypyS6I1r7p2
	LZVgwSD0PpruZKwPxmlhmZqREBS2LtGs=
X-Gm-Gg: AZFdTZd1TJWRB6eQFc2wI5aeW3es9QqsVDvOvkCH+EvbEw3KG+9DTkskBaRpUvwnNZH
	YdQAVlshED6liqFj75AKbf3XFK9omfSggrM/aU2laZvNU/wgL7q5uvcF1VWEJLWG6yYHnY4LtEO
	yXyzlZtAPqTP9XOxRNEtq+bTnZ+xsHQbzBxb8fnN3V5+TjarrLs33riO+Uij/FeSkGwQ+yNirCp
	IllFuI/BT3CDXpHNUwxx3SPacTPlcBsSCYVUAVSgFmKnqDKp/sKAARqlbG2eyjE/weCb72AKNxG
	xE7ZaXqMmehUTZHJh7IHjZXxirMy0QrJ65fBSUS34/0WN8wja3zlcBiRe/uuykQpQbrlD7zNjj/
	atFG+ZsW3EqkilZy9KZDvQmWoJwx3qRNTO/+7XtTd5xbKakPCrabC19EiWNDrSdoPg8nNOg==
X-Received: by 2002:aa7:d597:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bc9c465d8emr1701287a12.5.1796340594326; Thu, 03 Dec 2026
 15:29:54 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
In-Reply-To: <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:29:41 +0100
X-Gm-Features: Aa3M54q8eDbaNIfUxF3EMJBl4UDGcttQvEV1lrcjFz5DYdtfaMQY6DF2kqA6SSA
Message-ID: <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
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

On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>>
> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> ...
> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >>> >> ++------------------------+--------------------------------+
> >>> >
> >>> > Still very much not happy about this section.
> >>> > How about merging only some of it with with XFLAGS table above
> >>> > For example:
> >>> >
> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | Fla=
gs mode  | Description and Constraints                           |
> >>> > ...
> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-i=
nsensitive lookups.                             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case n=
ot preserved in directory lookups.              |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Proje=
ct ID value flag (VER1).                         |
> >>> >> +|                                |            |        | Updates =
require ``init_user_ns``.                     |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compre=
ssed file flag.                                 |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypt=
ed file flag (fscrypt). Read-only.             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>>
> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so=
 we
> >>
> >> Yes.
> >>
> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and h=
ave
> >>> only 1 table instead of 2?
> >>
> >> One table, yes.
> >> Writing all the flags there like this and their hex values:
> >>
> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >>
> >> I think it's just silly and has no place in this doc.
> >
> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vfs-m=
asks/fileattr
> > (don't mind the unclear writing in the note above it, I haven't read it
> > manually yet)

In my eyes it is ugly, because it looks like a page from a spec, which
is not what
this doc is about, but I can get over it if it means so much to you.

How exactly is this:

 | ``NOCOMP``       |   -   | RW  |  ....
 +------------------------+-----+-------+----------------------------------=
---------------------+
  | ``COMPR``          | RO | RW  | Compressed file flag.

Less informative than your expanded form?

As a design/overview doc, what is missing to you when you read this?

Thanks,
Amir.

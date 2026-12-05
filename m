Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503319;
	b=pQ0n0hEsTi8MEASsiDtLZ99ahULdFg4p07AmvvTCfnrEWAOFJJ2DHxfnxYbAp4nozcy6
	 p5dkimP7qkIM28ec87ihYuczEpFoqRHv+wgQPPgbqCNvM6MWPotDJMph/lOub7J4ZM/At
	 8oCCYJbzUrJ709qfqy300WwJi0Mes6CBBY7Ipv8tGOC33kgdAFhmbhSMkM3RR2xsN8baT
	 IaKj4D0pAdxVBj+nA1ikybjsyNBeh7bFlVNuWvmvmG3xBqvQHtZ3k/OOD8n3abC6LxA8j
	 Pdypx25KgjqeJSkGJYuoVAZBiHViK1+/Zh6Oej99WQ/8AbGL3fRKYX2dtZKv1pky4MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
	b=P+fPAdr9+1hC9fz6imLOoXlffMac2uD/TBDjGdcNVDTyfDQzSpLr0Epyenk+GNXwXnzh
	 sakzZESapv2pl0J1PLmw8SOEx9B8pYPieI3TcrxsMruQCPWqvi6myinGDOz2ATDr1xaE1
	 c+/l6/HCjYHLGp7+1eVHGOfeoVJEAouSu547QmrMIj3RJlZYMI2aOxD11tMwPoS4kC4Fz
	 KmQABcEVM9EQINnalrFJKxvL96l6ALwL6PcFIOXeklzImKWXympW6D48BXVmmab066yBg
	 +dNK9utwNAAN/wgGGSIpGCZTRMVZdHY/q1doLqsFYnbnmLFb2t15W2kM+QdlA66ciEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F46606A334
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 20:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F46606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2313682a12.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 12:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503317; cv=none;
        d=google.com; s=arc-20260327;
        b=SSZIIf8kb4jSc56tA3hTciczv9ALjeWLJt7h+XhGWwfIyG3NoTpVCm+JkndQGIt2Ku
         Wr5x5BN0kjkdy9LCL96UldagS6iOOOpJsCYckFDOtD3jP7I92VgtPDn5pmrsVX5DkLG6
         183C/Cy60F38MQ839QsmesZrPxwBUv/TYZhxUl2aNDLbvUXtKPooulLtkmPMAbU3/iE4
         +2ucZDYMo4Ht+CrGGwC/rTwz7b7NA6C9WLVslrrJgKe7Y+3kibRihZO9x+UgS1bewVJD
         ooL899S1Gj2qnO4u4FE/0HvFcmlHUp/mnPVY+0nJ7IMDYacVabCEWaATk0dK3xByhICU
         dWcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        fh=g4YkrQ0wgzEmjDovHh9mWcMs5CXXNCV3ceolIJcFIxY=;
        b=LW7TOUI6R3z8O7xy3h/26OFgkKDuC90khPGW8ub5EHRlHP6oUUxbywrKKqQyDVmHv5
         nXYRTzq9TZLqnJvlPS3nD/LGrmIrPyhxuMCqnmcU7EoXktLCQ/D7QTkImpEbAh1H8y85
         mT1P/UHP+JxxTcE6oPrSEz7nMtFtV3pYqNdrJdwfm0CfgPTLZvsNN6SMjMiRRa9sUfHV
         jAmJJgLPZAv9IXlyj2HF6ooTtLgznQY5oKjlofEUrm6KUuvwDd91+8xPcBzoykO+pSpQ
         gJ3cbwnUD1M2FzT8awW0U+yI1gUO+zahouHSuSDYotDds3AvPld9PSyK6urj+8eI/wI4
         21zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503317; x=1797108117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=rX396U7IYN5V2yRUNj9egh/Ln28U3+oqet4pos/qMAd+nSDk3U8zIZYh1InihbkAl/
         ET7DNm9AJS8CM6FS1d+kn0AlT8TyyJnSyvBC0fk1teQWt+/R8mbaTA4G+N29AEQHtvve
         uYXj4UwWuTD2S9/ideZsKw/Pn4H6HNLnIe4LgokziKCqRKknINst1t9Inj9yNiZiMXog
         hRkrk652LGeFwxL7EVVQmmOIr2glM/sGeyud4QbSO4zk4oi3LVcNxydxlqwGXisTUzvt
         mUIVf8oWdGwVw0DeAJ7rSpZhER2kCiuTWI7etXHiseARi/2acC/Drt5jSS4EkCC1+M+6
         XUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503317; x=1797108117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=cTN1ueNNVJ56UNjGWyV1bAAVQ5C2AhEu+vjkqmaoMX+8kH1WH3kwiECUGCfLeb+UTA
         zSsNdlpvELbKh/40ltLSCaloy7qQUKgKShMF8g+jqoLq5sRmQm2sIainaG6cXz8fl1h3
         NTYSITBWGlK7SpHuSXDJFd+r+5PmISlztiPmpaCqzJK4a2akOzRuoyEC0XSbI1XQDurG
         FmgrW5juS0p166B1/NuEl9d6ZoD/RNLjsYYO4Na4q7pzMjBm/mGePzSf+ZuhQMpIylvz
         p3n/z03l3/2Rzoxq/ykBOS3KR0+/mVU0S3I16lp0faOek32eU3RFp1tuH/y3Zh59Fgr7
         Le8g==
X-Forwarded-Encrypted: i=1; AL+hErF2c5A7r6rsCfdRmCHZ4HgJyTk2B5OnMHUI8k1HdzTV9JovHQ2bEDudCk2/TT3lNWLItvTYLs5yM09OkzOT@vger.kernel.org
X-Gm-Message-State: AB4q+uHymFJQWSQOYB71+feWDPjAO/MZy1ipFv/rSoo9YMAP0i5MKkUL
	eRDuMrTv5ylYIUEgp/YeBHVDaW8m2XkwCIOLsMiQYO9lxDJqKTrNoJeYyNDb2EykBKQFgwD6/Eh
	4aBHTsKCyxxLJlKZl34jjXcYjybkI2GI=
X-Gm-Gg: AZFdTZd9ENQyBBviOigEUF5CNyk4i8GJv/KJnL7um3z4g2gBOys6ef7prVM1mo1blNV
	vbFajsHOUqAZ4fAHKF46aep4/t5pMsWzbHEh9R+ePKqM16wnBkhd6QFL0jhIzc/4C/iohOtl/Dd
	IS/mtSHC5Bl3VMd4kSA7cXfXDLc8nNhykMaP4vn+w366q8oRu19SbZsLK502zNGFMLHqA9BuOJ5
	vvCqt8wfTaXLjYzGTs7I9l4ePVTdKyJ5F5LHPdQt928XILDIDzLNGYIX7XqT0acpnO6ljsov6hT
	yQqTTB3xZlj+4ALBmUT2jPkDJC77JzgJwGTfoufjzTpPA+N12x7GD8ZLjSDr0QkEIzPzdMY6mtX
	truUzGQ6/59sCgVFGSNZbDvC1Q0bH07myx/Z3tlg3qAmR2C+6ywx7XJI0OdAz0zQY9DIvIw==
X-Received: by 2002:a05:6402:3716:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5b9cmr2918548a12.5.1796503317007; Sat, 05 Dec 2026
 12:41:57 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
 <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:41:43 +0100
X-Gm-Features: Aa3M54oC0bp3nW6ovV_11FtQqC45XkPhVG6lASjgDgRWv8WqUnRdcWwObSa04q8
Message-ID: <CAOQ4uxh6acj7fs+Hjb_WqgUokLigjc8cveyE=NtFWgweBuB-wQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Sat, Dec 5, 2026 at 9:21=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> > fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> > advertise them too, in preparation for upgrading ntfs to the masks
> > API ([1] and newer versions).
> >
> > Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> > filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> > following the FS_XFLAG_CASEFOLD example.
> >
> > Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> > FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> > FSX_COMMON, following the FS_XFLAG_VERITY example.
> >
> > Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> > VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> > ntfs sees this as a change on already compressed or encrypted files and
> > rejects the operation. Fix this by checking for fa->flags_valid.
> >
> > Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.c=
om/ [1]
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, I kept your RVB since I just copy pasted your change, but tell me
> > if I should've dropped it.
>
> It's fine

Only the fs,ntfs: change it to fs: please

Thanks,
Amir.

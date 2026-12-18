Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632649;
	b=x078+2pECcMZ8p+tEd3H+UpkVisJnwSf27Hvi8StISxdXd5cC83y6Z4jRNI8vSywcBqe
	 7ScCcnUPKDWHqdtgRDDwgIGIj9D7UyqyopG8Ktpy5reuumv2VtWqqONSkUt4m0wmRblQR
	 F5p/t/GvnlV6YYIF+1PMbD0pPulusP1NSzzIQkxvgP6gBCli1yr9ypedTCWOxdaTsQm3m
	 smsFh05kjbfM8mOcmy2GxBiWC540ke1ytfuGLw7nfOa6/J+T/eePALSqfZLzvPrddmWXq
	 ApxNul2c7DoH34B6awAOxhW7IGVvrgCTfOY7M/9UKKr1aMhEZYmAALNSL3jJAeFD+Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
	b=je+bn2AD00z+v4Ocr0syCMiCPwDjNjzfRy2Ox5M1vFRoDsHf6TqBpNTE8TKgq3Kr3ZAC
	 utvkyxHL5JWznnLXgmqg+4SHz7CfJdcOeBM9QJkbF1Y9pDOoMsqCZs1BPNNHsKgzWGyhP
	 fXksgx91OWP9U5eQXnfjhRWcfIBo8osZiCM9bJQVGlq30c2HfYaG8Rv84ImG78JOCr0si
	 WW2bArG8QX8ZGPylTh60JVOrzyIvDcWXzUfqR5AZEdBlv2duqKMQMD9XtP4jWNxCLN99M
	 nGBQY4JFFS/2aTwZ3DEzvlyPKiajoeCcMy1Ae4jOSLL1v6Pi8cH7m70CjBOYjIyWJ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HoxSpmhq;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A35D606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 22:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A35D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HoxSpmhq
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7bf894fecso11050247b3.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 14:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797632647; x=1798237447; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
        b=HoxSpmhqi16pll/cTD3w7cDNelkJfwDIGXaqxCvSW+db71YKs02t5xJ2DPinXiZ7jM
         V6AXHXli8a4P6kQ2+oiiZUAwQBbUOKk6q9EUH0DI7O7XjKOTZAWO+NS/lf/jFsvRw/kx
         lgppEeCyif/ZQEEALxR+Ji5bZDNLVAzmkYGM/yOyZhbq+WmC2CRx8Ur24sM8IbzMwtCu
         u7h0WKGmEhHQUpJmQ1e/naiThPxbFYqkK9Crf2gQ9DpsD+vcLUs8ZtG7cUT2Rb7hDu1d
         TP4LL72g7Po234q71K1KYWRNQ3rnpT7TrHVPFlYCgPohsdL8ci+65zeIlVdJ9msBtyAE
         SXpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632647; x=1798237447;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
        b=fWJY0sg5z9gfeuYt5IXoqfsWYOADZSP9yt5DoK4NQuljH2HZpqHvsw79gkEVSfnwxO
         rW9FyihF4zb+05yFzty6MA6RprU+flECpIBm5+Jlac7cIjb0tLd9et5FCyCpOKDVkIIi
         +WIqSNu8sMacUjTrBZ06074ngdtk5XINqYsUusdk4QPj5cFmfsMnto69Sr7QoZAz145m
         Yd9meUQqAOEPIpwCwxeVaAiivdB/jf8HZFKCdgAtG0wN72QZ8IEQ2Eu8MD8+yCZtz3uY
         adIyo6tsX1nLxHeHH+XFEgq1loYD/p1bi4OoZuwIJqD/nYlBkWsXWDE1JC4LcL2Wr68V
         OFwQ==
X-Forwarded-Encrypted: i=1; AL+hErHpurtaijHn1Q1d3mXdNC+2Xg4jrrYmCSqlMfrOpe+RSs3xA7y7QxjZB0jdG7l755dQ/8T/KCUoLGmiemT0@vger.kernel.org
X-Gm-Message-State: AB4q+uGyCGX/uWpwrb/d9U7HqTxA9TiyAucTfz9sz5zVh49aGZSWVWcL
	KVDi6YGmW0awkh6mQ09+0Cp76zG87t5f/vWtHE8Sjf/v9tqKej5opuDAsrZvu//vEYY=
X-Gm-Gg: AZFdTZdyD+JRgOWVWdFYZiL95EhEBPytrnDOqnmGUEg8aIJ2LgV9xRlr8i8uQTpj3Ay
	ioE+5XebFVXM5Kw5G1RkxMAIswbw+rCj5HBnK+5oEMlERpp1HOmgZqXbv9QY59p7NOy0mh2l6On
	vrK//KiwMa9fSS+tVY/Sc5ec0S/tu0rbHu5esatF3LSQo92p8fiQX16sqtS07GUJhOwb8X5xYPD
	HYwcPNDSy5mfJf23mckqAi/KCcm7DETC99uPzjrHA7u8vwPGo2itHiwugMuAR/XVH3ahjsGsdN4
	xWRQQEJtZx/Rg0TDXyDbGuujxEYZQaRYMA3uJzh9EFCDLwREOTKdtiXNu/v1QSXTPE5IqIYLF+v
	LnOLDIANyRvcEsAkp8AizFIZjlmhJWgWUo4N8U3yjt5yO6FZgfc3/jVdRXE+gZ1RlQsKS02Y0On
	pRCexXoP3Tzoy8WyGiwP0hhsT2t4DkQOiyQhJbOE6wQ1ys6zMPkg3OZShXzlIA0BcF31roWmJOI
	prTRAMz6PKbtcrmYYsk2JbrLZPj/CHkyIJxKm9ONLvxCQPcpHOJ0k+WqKT0Roa8YnDKBQ35+mBC
	DrQ43p1kcOIPRtu2nZBS9sxI2vCEhgnY9L9pgGkXsNXGHFrqwyaiCt6K5uUHxXq5r9e87fIDaup
	yNVDtFKqjWYGcBV+8i+qJBnYezwEpsoi4VuGhZZ3qER01O/r6UkNukbQHZ/uyjdrpvD00sN6fxR
	vFFS6+o9lDgYB31SfL57VuUSFIyiC/K7A6p64=
X-Received: by 2002:a05:690c:60c6:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b8dcddeae6mr5171997b3.21.1797632647114;
        Fri, 18 Dec 2026 14:24:07 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm786287b3.4.2026.12.18.14.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:24:06 -0800 (PST)
Message-ID: <e19d8f34582cb5f411867ede94c69d117f9a1093.camel@dubeyko.com>
Subject: Re: [PATCH 2/6] nilfs2: fix 32-bit truncation of directory page
 offset
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Jan Kara <jack@suse.cz>, 
 Ryusuke Konishi <konishi.ryusuke@gmail.com>, Christian Brauner
 <brauner@kernel.org>, Al Viro	 <viro@zeniv.linux.org.uk>, Matthew Wilcox
 <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, 	stable@vger.kernel.org
Date: Fri, 18 Dec 2026 14:24:04 -0800
In-Reply-To: <20261218180946.77-3-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
	 <20261218180946.77-3-ndokutovich@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-18 at 21:09 +0300, Nikolai Dokutovich wrote:
> nilfs_last_byte() computes the valid byte count in a directory page
> as:
>=20
> =C2=A0=C2=A0=C2=A0 u64 last_byte =3D inode->i_size;
>=20
> =C2=A0=C2=A0=C2=A0 last_byte -=3D page_nr << PAGE_SHIFT;
>=20
> On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
> truncates modulo 4 GiB before subtracting from 64-bit last_byte.=C2=A0
> This
> becomes reachable for directories of 4 GiB or larger when dir_pages()
> is
> fixed; fix the helper first so bisection never exposes the
> truncation.
>=20
> Cast page_nr to u64 before shifting.
>=20
> nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs
> in
> its error messages, which wraps for pages at or above 4 GiB on 32-bit
> kernels.=C2=A0 Print folio_pos(folio) + offs instead.
>=20
> Fixes: 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory
> access in nilfs_find_entry()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0fs/nilfs2/dir.c | 10 +++++-----
> =C2=A01 file changed, 5 insertions(+), 5 deletions(-)
>=20
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 7686ca9228fc..ccbea092be23 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -73,7 +73,7 @@ static unsigned int nilfs_last_byte(struct inode
> *inode, unsigned long page_nr)
> =C2=A0{
> =C2=A0	u64 last_byte =3D inode->i_size;
> =C2=A0
> -	last_byte -=3D page_nr << PAGE_SHIFT;
> +	last_byte -=3D (u64)page_nr << PAGE_SHIFT;

This looks good to me.

> =C2=A0	if (last_byte > PAGE_SIZE)
> =C2=A0		last_byte =3D PAGE_SIZE;
> =C2=A0	return last_byte;
> @@ -169,15 +169,15 @@ static bool nilfs_check_folio(struct folio
> *folio, char *kaddr)
> =C2=A0	error =3D "disallowed inode number";
> =C2=A0bad_entry:
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%lu,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, (folio->index << PAGE_SHIFT)
> + offs,
> +		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%llu,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, folio_pos(folio) + offs,
> =C2=A0		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode), rec_len, p->name_len);

folio_pos() returns loff_t, which is a signed long long. Could you use
%lld for it? The value is never negative and W=3D1 doesn't warn, but
%lld matches the type.

> =C2=A0	goto fail;
> =C2=A0Eend:
> =C2=A0	p =3D (struct nilfs_dir_entry *)(kaddr + offs);
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%lu, inode=3D%llu",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
> +		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%llu, inode=3D%llu",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, folio_pos(folio) + offs,
> =C2=A0		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode));

Ditto.

Thanks,
Slava.

>=20
> =C2=A0fail:
> =C2=A0	return false;

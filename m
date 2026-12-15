Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332484;
	b=Hb3J3EOhXtocSuYE12hjZ/hAAtkHArblcTZPARDCyNZLifddEOMtuVnWynr41hMmOpPY
	 inzqtj5JOij54I0gMPGq8qfbmMC94KBsit7Gg+MsLdR9TT9IsbNkncfwl2zyjq6aJWBK0
	 fu6BCrGkfo/2F5f4iiPTZSwo9Moyakj0Rb1gMB47ESOJiG2HsjBkR1azUhHNi4bHoSiZn
	 gzzeMKtzyxPevMRhai0BsJ+xbb6R1xzD8zpyp9uMDxmG4asdefnun/prub+kJj9PCoxjv
	 OCF0RPYfVO934JS21w0/TbpEwYmjyAgvJ/4DpgXf9m5feqT2r5W5SQS1d4x6Lx9H5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332484;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OhbSSCR9xBwk4X5fVrPBA0p7aLbkUMYiviLWJ1Oyzqw=;
	b=r1HEc4oLculnv5///v5OIdMI4K6wrOX7nCCO2P8ljfxVotPU/z3RHn5V1OetH3AZBEeW
	 fVjEAjXBWKj4qlMxsdU+E9lKVfuQJNcPn/8j7RPyr+Aqaz34johKEiS0zFu+6zvRlBhiu
	 Lv6tykPeiwvNRaaj83O5cl/naOCYPo5ye6Ri4qUqjkz5uI4rYsk+ltBrGBKgqX/dWcMjL
	 680FRefjFyzVeAlEq9+H4Gvn+kN7D6mz5h5uK9qJ9R05Wgo+hXb8nP1cRM3Ni6l3rdtnx
	 C2vrnEu+xRfF/5MFvgTJIycVtgQMpoWj+Iq1VKCyru1i/WpgUdl6X7QaAujD8sYmQlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToJzdUD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28637606A33D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 11:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToJzdUD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDEEA1F01569
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 11:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332483;
	bh=OhbSSCR9xBwk4X5fVrPBA0p7aLbkUMYiviLWJ1Oyzqw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ToJzdUD3ZF0a9Y6YzlJYY0ZPpnDWzDUMGz9SIutv5aqhAyflGt7s88226NUsKEoEK
	 oeCIrgmJTdMVga7EcIE/CMyqk4KAcSqJp91SppBFEihSAZwr/q45c6J/JhLoBA/Au4
	 ImFvUIgpHlb593/QEEhavmIu9FFTNEwrWLvT5ABxbtwP1p9FGfeZP9gimkorrrx+UJ
	 AxQEU1cFRNyb1xoJe8e4OdTMZTo9p9sHRT2xVrzuhRBvwYGVAPw+oDN3cdsHwsDfG+
	 W9+BU7sYDc0UiwelI69zNEq65HjBfEC9dVgxrl8kllz71sPU0zJX5WvNKbKIOoK2LH
	 rytTR4YS1jCqg==
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso668775a12.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 03:01:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE2uK+t6ErMFcYI6r518p5cRdLf5jTD2fMYXTgLCJh1w0H/JGTjk2veHBRYxffX2sdnO2eroBeuoFnYIb6d@vger.kernel.org
X-Gm-Message-State: AB4q+uF6vquyDzW+UdnTSiWgLAOfosJeMjNQOVzPwjMRfEFALhgc9ND+
	WAUxXoTTpxH8ckUcB5kixkJYcZRxeAK54bPXNVrjL+5lsZYqPH2/KhyvKxnwPQ8BAl/6iiii6d+
	upzlw07KRWTG9r/KBUE2NP92BOC4cztw=
X-Received: by 2002:a05:6402:4596:b0:6c8:2588:5e72 with SMTP id
 4fb4d7f45d1cf-6c825885f67mr820261a12.29.1797332482376; Tue, 15 Dec 2026
 03:01:22 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215050512.547015-1-hyc.lee@gmail.com>
In-Reply-To: <20261215050512.547015-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 15 Dec 2026 20:01:09 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8NSAoqku+mzDBskt_gfzFDsTO9zza7=6+vEy+epRsXpw@mail.gmail.com>
X-Gm-Features: Aa3M54qmZ0nCqP89IM4V-qpRxM8oE8dKKN9CQhlE8KpH17ZRXdPF9DRfCuExgl0
Message-ID: <CAKYAXd8NSAoqku+mzDBskt_gfzFDsTO9zza7=6+vEy+epRsXpw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: require the root inode to be a directory
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Hyunchul Lee <hyc.lee.gemini@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, cheol.lee@lge.com, 
	DaeMyung Kang <charsyam@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:05=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wr=
ote:
>
> During mount, load_system_files() uses the root inode to look up
> hiberfil.sys. A successful ntfs_iget() does not guarantee that
> FILE_root is a directory.
>
> Check the root inode mode before the first lookup, as we already do
> for $Extend. The existing error path drops the inode reference and
> fails the mount if the type is wrong.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Closes: https://sashiko.dev/#/bug/linux-c99fd534-dc40-4d03-8dfe-0d19b8854=
2e7
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied it with Daemyung's tag to #ntfs-next.
Thanks!

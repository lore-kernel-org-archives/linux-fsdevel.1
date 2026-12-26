Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328669;
	b=mrvZymw8U2RP0u2q7FlCXDbNndI/fGUxVqFmCVSSS822VzY0JMoEIVaBtNL3ouHLPFnZ
	 GFdeOrM1t/ttxB9GN3Ff57MptWpqhh4bCsogdctjK2J51Upy3KezMjU10C3L/OYbawP95
	 5vYF3HTRHGbIBHwJDonILY0HtMjoR0eHhcTo2Q4xABnhWUOQKsrFP/5yQnsyP64Kk6MFj
	 lVrAMLJ53B0xfOiPpNp4mdWCQY0r+6ECwEQZOO/l80gW48kTyz+DrwKnva9oyjYrQ+Mjd
	 cA3sk0gkhj693k7xPxEkPRxbCpAUwCVNAlbp1FdDg3e/rinYJJLYo9mB1qG8fdntINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328669;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MK5Hj9cLqWGfsnWAOQy13O43sm+JRvLPA3wC/ydRu8Y=;
	b=DmgC9MSsnBnWgSGwdfacSjwGR11ddYXfCGI/ReVgvhlkq8Wk/+igJuG4vgPX6C1Rqq6w
	 Xf2Ds8HqB/onK3rf8vpiZzCf8aE5O7ul31Owjc5lzatei/NyrdpMYd9kXaC9AAa7na4mU
	 J+qqIYFDXD7NGYSu6mV9MrxmhMviVYvvwE0aTey3Np05S6QujxWBwgR8vFlZ4e/aNSaOf
	 jF3q6kXmuXDPOeI1SYGUAHpbuatmdgAekSaFW/M1KEKbX9OTw68YHYnqp3ikuMGlV1ivm
	 0//zOx+Qk0hFCL5NlHL9ml3gQSc5ITKKIVwFghy/4oGFDh8X7Zxrb7VgBHK2rMbsxUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQbYV2SP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D68606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 23:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQbYV2SP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BAFF1F000DB
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 23:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798328668;
	bh=MK5Hj9cLqWGfsnWAOQy13O43sm+JRvLPA3wC/ydRu8Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CQbYV2SPEdpRz1xkOi1AK2Am1Sc4OYKDhuUgw3wnImUpjJyt9xjlXggBoXxN5yq1V
	 imU5D2nOdG9wy6V2lQW6dX4i4sHyG3Rlmx7OPKJ0M1XOv7EoKCTcrsLImOH2JLnUog
	 oFtj1CRmWTYxANd5NfII7Zu7G4s2xU/RSz6YNdOKoiTpR253oo9T64Qx+vRBLzRFCz
	 ZYCMJfjavs5KUbxuMttQXNWc5ek7RNZmzIFp5S6bYEIaN0qzQA7g2yZq+tD0hkTqsO
	 5q5MydlKNNYjsVx4XL2suImGXygXXzXB/Ot8o3W3eED2M+J33Yk8yrqiPlpNAahdMP
	 kEBbNuqDOZYXw==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c559e9bf774so556091466b.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 15:44:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDaMks85V6j+wRjuJbfiskX2a3CKfZbPwBr3KP2p8gMBd9tC2gqHhDiquaQ2C1RDOLL6XCazqeWuvvJd8J@vger.kernel.org
X-Gm-Message-State: AB4q+uHaSrhkJ616BFbixtyIaiHGNH43cA0uKAfLbjGT/pLb0MV+i2kB
	SC7JqwtBmDKYx3dqn5/s3/M1lfZ7AOtzX4dke4cdPaFBxkzQXUOgjz+XpfuqbTkdbfM9lsWOxMP
	cmeiiuT09oNCJW2ezwi/iw8vaI6dgtRU=
X-Received: by 2002:a17:907:3f8d:b0:c4c:eb16:4014 with SMTP id
 a640c23a62f3a-c59ea5e3064mr876775666b.1.1798328667265; Sat, 26 Dec 2026
 15:44:27 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226065325.379610-1-xqjun0315@gmail.com>
In-Reply-To: <20261226065325.379610-1-xqjun0315@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 27 Dec 2026 08:44:14 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8hd6jDBRAuvXS5wCWEc4RdeK3EHBFJV5gRHW68n_ZTFQ@mail.gmail.com>
X-Gm-Features: Aa3M54po8SnQ059PH8vX85dSLwrqLIgKPK39qeqTnLyiF_-HU4Z-Im__ZfRRDEc
Message-ID: <CAKYAXd8hd6jDBRAuvXS5wCWEc4RdeK3EHBFJV5gRHW68n_ZTFQ@mail.gmail.com>
Subject: Re: [PATCH] exfat: skip same-block stream lookups in exfat_readdir()
To: Qijun Xie <xqjun0315@gmail.com>
Cc: sj1557.seo@samsung.com, yuezhang.mo@sony.com, exfat@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 3:53=E2=80=AFPM Qijun Xie <xqjun0315@gmail.com> wro=
te:
>
> Commit 6b151eb5df78 ("exfat: code cleanup for exfat_readdir()")
> stopped reading valid_size from the stream entry. After extracting
> the name, exfat_readdir() still looks up the stream entry only to
> drop the buffer without using its contents.
>
> When the two entries share a block, the file entry lookup has
> already checked the cluster bitmap and read that block. Skip the
> redundant location lookup and buffer acquisition in this case.
>
> Keep the lookup when the stream entry starts a block. This preserves
> the bitmap check when crossing a cluster boundary and the readahead
> at page boundaries. The entry set validation is unchanged.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
Applied it to #dev.
Thanks!

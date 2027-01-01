Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762541;
	b=U7UtdD9icAC8KmK/joHYrGpUQL2u2FBtZv7wWQkv37gskgjrAM73BF1jjlXjoedz+yQb
	 dgup78StYUMYlEY1nICbUkdQLRVkjU//GOAkg3Jsd68YI9C9KV8jZ3PeTWJROY00QzjZ8
	 cIj9vjo+cQMEvPTnf8iY1LvLoj3OEk272SA/KZW+vhUViFI23+fwom247xjNw33A9Z1hG
	 A6zJ0aBY1s53NcL9/pczHL9KGyZAu1Y67pJbp6RO6rddCZq92rK3nLk0D290QNOjbR11F
	 h4lj6nxmQYn7D/ZoPF5D3XWxU8HYunFzDgA/wAmgIkXF2RQY8PKdUXuiYqbdMpEo+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762541;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AtZ7tsrfn65Mhi++A8FEUJkJp6wqUPvCw1/h60R2xnc=;
	b=Mino6Rzh9ZlvRq1twpYv9C/ahH9EGnQuwPGFsVHhCgEL+QVWUMgc2uBWUmTvZ83ch0rb
	 48rbyilkHPLx/pcYdsLNewa1NdCEkkfJlhNATm82Un3I3G0EJPNaoyl8h+OInvfZUty2h
	 QQsYPPSPU9TqyKSubp1tEaMmJ1LNNaAohUCQRcfujwVS865nPzTdN1E++udIF80/1Z38m
	 WCuJgbghEBi2M0/sh8wuhLGutSeKet7wPCgTIPoN4+O22Q0UJVlRvT91RCiWx1i5ajCuJ
	 KP4yEsxtu3h9Guxm5jcQAtsA8NjYQ2L055a88pG1Mk9MHs6jGvsSEMPV4kqu4IzVIsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VntRNVzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0D7606A684
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 00:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VntRNVzK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025B51F000D1
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 00:15:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762541;
	bh=AtZ7tsrfn65Mhi++A8FEUJkJp6wqUPvCw1/h60R2xnc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VntRNVzK8dstf0g3Ga5YSUgLq6qFDYtQcGy0MUavchtsaniNvmyERqt/PeXrrkm71
	 G4PnsHmolLO5sh8loDxbrx7BtZkv83P8tvKxGMuZO7QbB9kHWRIZnsNNnzESQ1RNV+
	 0ufA7dBWBbS21qP2WDhKEnkdu0V+eul/PYwAWTnay9M/Ft0TqICXeItovJ+dc0w/Xz
	 BOrvGt+eRyYzwz+qUhk6XDR/UR0HGhUZ2Ee6PcgseKv6mnEQ6Vhs4OXtYriNvu/ATh
	 351LyQq+duLgV62KQ9QsXxmOKprCn5csq55j1Q0FCck2LDfe5bqsPhRF8G3JTgZYIA
	 LOCLveP80mYhw==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c566cf8359cso1300367766b.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 16:15:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHccatd+iEajvrSER3vvV2mTmPK+E0xUOzHY5cq/+XN0mbf9Gh/oOE1/NPO0PaLyixylxl6OXXfIVb37siC@vger.kernel.org
X-Gm-Message-State: AB4q+uGZeiBOn5ylVQYXgKb2kvSmVohiZ1iCUsLhaTMmVo/cmaG/VS5o
	h7hcYPnATARmvAEitOEem9QbeStGAijVvLrG/F9ZT5vNEX8k3vYAY/JZYTvq6jPq0rpXlhfxM06
	tp7X92ironYA45EvNegsFuRcw71NzpfU=
X-Received: by 2002:a17:907:9281:b0:c55:455d:18d1 with SMTP id
 a640c23a62f3a-c59ea80eea6mr1887896866b.35.1798762539636; Thu, 31 Dec 2026
 16:15:39 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231010216.255199-1-xqjun0315@gmail.com>
In-Reply-To: <20261231010216.255199-1-xqjun0315@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 1 Jan 2027 09:15:26 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-i1DdAdnMDk1T9wVJ_5qTrWBiCXXCkottXhznGyfd7Gg@mail.gmail.com>
X-Gm-Features: Aa3M54qBSfpMeJ8mVl_VD43VQTusb2Rfwww_iUguSHhWuGtI9KMKE-No9clVCn0
Message-ID: <CAKYAXd-i1DdAdnMDk1T9wVJ_5qTrWBiCXXCkottXhznGyfd7Gg@mail.gmail.com>
Subject: Re: [PATCH] exfat: support FS_IOC_GETFSUUID
To: Qijun Xie <xqjun0315@gmail.com>
Cc: sj1557.seo@samsung.com, yuezhang.mo@sony.com, exfat@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 10:02=E2=80=AFAM Qijun Xie <xqjun0315@gmail.com> wr=
ote:
>
> FS_IOC_GETFSUUID returns ENOTTY on exFAT because the superblock UUID
> is not set. Use the volume serial number from the boot sector, which
> is also the identifier that libblkid reports as the filesystem UUID.
>
> As on FAT, register the four bytes in on-disk order so the generic
> ioctl returns the same identifier regardless of host endianness.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
Applied it to #dev.
Thanks!

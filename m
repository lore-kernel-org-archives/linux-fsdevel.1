Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633856;
	b=E4KEVf/R37ksV+6y0/Emg0MwjGJCRlciN1czHhc5BK2r1THyz1cKQeVDweeBhn5lSrrb
	 VPS7uvl5V/fmiZwibmJFgN7HWxzZXF4o9pEtxTUbG2Wrorq4I4jkrLBVRRG/lcCGX4gUd
	 i/gyTUDCXzzxECnsZBb86pXt13ZB6nFbZla0sHkK4TgufseK0FqLcA9cPxjJwV9ZFxnX+
	 UPJ1jCUP6mjbSU2+qMj03/FbO8q1Xil+XUWrewkLCNUBYrgtAxcJX+gSxOli7mIoG99D3
	 2aMX/lo+rgu0YwsyXuvKMbEGMONNpIuT955GOVAmTq1Ii8+VEJdQpOEUg8OvMQMaBCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=vOGu3o3nLbouuFcw4LLJiExL+Y+w+lH7hxxAAv8e5Rk=;
	b=KDxaGmlDk4zJyopHjh+7d8uoC/EiFpv3HGXJYDU+0K0gTM1GgzrsVGUKSsRXTrngQSnD
	 haCZFzgNpXDYtFGZuBbcwUKS9+hm1b7QQyAP0smngZ6jgogcLoTI6teAvym53lrKhgARU
	 SHfEaHurPltDpzx1fDrxAu26BOLiiVMQTRUTzIZUdGv4k5ERLjdCojp8vzB9kgL5j5GRP
	 m3SyeUIepRFlSBMbruWDFGeGQG2G6Xe5ugG4PyehEWmMxIRzqRIj9bEe3wn7iLKzh2BIw
	 1tvpBnOSBovrt+1Cz120JqD+nlhmrEqE/H1T33fu7EGGtBZc6IhA+OETCnZLOPYhc7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uHw2eUen;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500E4606A685
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 22:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 500E4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uHw2eUen
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-680b0717916so2589704d50.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 14:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797633854; x=1798238654; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vOGu3o3nLbouuFcw4LLJiExL+Y+w+lH7hxxAAv8e5Rk=;
        b=uHw2eUenVnLFjzz9BoR3819Ztwmig1nxG443TasFb0wqtxykHWrqDnW/rGrdBZx8Ax
         UR/qfuNECSpOezb1oxVEiUzncqUWO9N9cA5nXTzi242DK16bC5auLWNghrMXo4lH8QeV
         NYsv+YRqa4ajQQn5uLdU3UylU0zGp76xMhBB8d0sxPN8aKhj1s8Z5vR5dmPLnyJSxWju
         P43PZQ9bw3LMGYpndlS3EwhiIqHWxGuVDJhfWz52OsNboL1TFjfI9ir7yrkrKo1KbjR3
         NW2vck7ZayS6UYL07fZTb+NrV45ADQjpTLQBSUzfIgiIhWC3cBp/Ptp3oE5KhnAJEdv8
         loPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633854; x=1798238654;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vOGu3o3nLbouuFcw4LLJiExL+Y+w+lH7hxxAAv8e5Rk=;
        b=ivf34V4JD53Jh5bdnRuzKjV9U5W8BXdxHoP1JY+oGI+JV81gObdnMcyp/tzSDhwn/y
         8nz0MjkMyC2nKi9o0S4EGdUH4CatF7/ZTgxFAwr1LRQOkFjrfWc0pku2VFEohI10QkMq
         rB7FgZh+azgHf1wFFpGmjyoeOtt68nEIVEFf3fFKHiwZpbfUmx30ewA0Y4AdnchXwu4f
         xFPxdRvGdYQDqjo7q7uJVLz555K/HrzFbWSptzPrAfF1pC9+GtoBMS0AnjUiQU1cRzod
         U2D3fkeR5YTrqrZ6CZvAjK8PtKAz/zKaloSmSJdPxe7hMqjaqS/065YDjZzrl8svP/tf
         xBAw==
X-Forwarded-Encrypted: i=1; AL+hErHPTHEKp3Pn2HqPuKY54nPDJM5LwW3fupdM0IS1IKRk19izpWmYIsGY36/UN9co2hAVaK0MnyJ0fbGw7x1v@vger.kernel.org
X-Gm-Message-State: AB4q+uGtvdqNlyTYPjP1Z+IYiqKRGrERqI6OtuoUeyTXGaQxvMaSbG5U
	m+zGNx1FCYIKcBtrvQ2StuA1ZPWNHFuRH/toyKNunLE4R9L+Q3JqjSHrxE8CHdzC2aM=
X-Gm-Gg: AZFdTZfCBasdldBU3/szcV9fcJvbLvVXUiAH4NVpY2DpZ92jHB6r9igURmQPIs7yz7r
	IbrrbZfHQ726X1Qw9Wy9hJIQowS4Fr4pW6GIFjqy40Phe9pZ7hVUtsdsxie/42gvEqn+romE8C/
	s1D/8GGq1t6X4+Ca1YBo89HjRNq3KkYZ6PRU0BD+3ztrISgwaRkTgveOqX4Cq/yC8pXYDeOdWLQ
	hWYc3z0lsDEdTz0Xz3lRFmEQIyQLKoUOaV2+pf3bXdtUjiH6l6T2SJ0FpdHmiAMcy25bcIbXAI+
	Y8W+n4MOdbEX/z4C2cjKU8Yvys+mYaa+oc9+n7+yfcwNK18N7fWxGy/kDuB3hD8yP1XEdIHWgsV
	MONlO5mnX4CWoGE2vFw7pTdJDANYdOkAx+168MiibyQm0un8nu6dZ9Xn1+iCDLLWlvS/WoXyS/L
	scAfJhbu199Lm/i04PIXdXf5OrL0ord42nCo2b/y8VExSffOYgf6JtCVDNU7ORRcaedMXlnts/W
	bEptsGF1c/9LAfxDnGm+ohx+3D45Wlg1EBecXfLq972egJznD61l9d5RE85BU2GEAsNC7VuQNM/
	1iKo1Zy4OYA6z9j/w3cumSsg7/hGaa0LWcgw19+WWX4G6kN1U78R84IlvIDpxIQx9VxPCMouknk
	waDjMzBCMsL+42n/TDYVqlZQuCOaR1EkJ84q2UkDBrBz5T8JIbHt72jaUmBLWS+OhVUpxiWxI42
	2qG0atBqRv2ucX9678oq5WIwjV9AyB0TITrFo=
X-Received: by 2002:a05:690e:474f:b0:67b:eaef:6955 with SMTP id 956f58d0204a3-680bd5ff005mr1780939d50.136.1797633854324;
        Fri, 18 Dec 2026 14:44:14 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095382792sm4749801d50.10.2026.12.18.14.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:44:13 -0800 (PST)
Message-ID: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
Subject: Re: [PATCH 09/11] nilfs2: report the direct I/O alignment
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Chung-Wei Lan <zwwe1f@gmail.com>, Christian Brauner
 <brauner@kernel.org>,  Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara
 <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, David
 Sterba <dsterba@suse.com>, Namjae Jeon <linkinjeon@kernel.org>, Sungjong
 Seo	 <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, OGAWA
 Hirofumi	 <hirofumi@mail.parknet.co.jp>, John Paul Adrian Glaubitz	
 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, Dave
 Kleikamp	 <shaggy@kernel.org>, Ryusuke Konishi <konishi.ryusuke@gmail.com>,
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 linux-fsdevel@vger.kernel.org, 	exfat@lists.linux.dev,
 linux-ext4@vger.kernel.org, 	jfs-discussion@lists.sourceforge.net,
 linux-nilfs@vger.kernel.org, 	ntfs3@lists.linux.dev,
 linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 14:44:11 -0800
In-Reply-To: <20261218101202.241119-10-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
	 <20261218101202.241119-10-zwwe1f@gmail.com>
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

On Fri, 2026-12-18 at 18:12 +0800, Chung-Wei Lan wrote:
> nilfs2 does direct reads with iomap to the block device it is mounted
> on, and turns direct writes into buffered writes.=C2=A0 Add a ->getattr
> for
> regular files that reports the alignment of the reads with
> generic_fill_statx_dioalign(): the DMA alignment of the device for
> memory, and its logical block size for file offsets.

How did you test it? A line in the commit message, for example the
xfs_io -c statx output on nilfs2, would be enough.

>=20
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
> ---
> =C2=A0fs/nilfs2/file.c | 12 ++++++++++++
> =C2=A01 file changed, 12 insertions(+)
>=20
> diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
> index d1bf52b00349..9baad1b8654f 100644
> --- a/fs/nilfs2/file.c
> +++ b/fs/nilfs2/file.c
> @@ -190,8 +190,20 @@ const struct file_operations
> nilfs_file_operations =3D {
> =C2=A0	.setlease	=3D generic_setlease,
> =C2=A0};
> =C2=A0
> +static int nilfs_getattr(const struct mnt_idmap *idmap,
> +			 const struct path *path, struct kstat
> *stat,
> +			 u32 request_mask, unsigned int query_flags)
> +{
> +	struct inode *inode =3D d_inode(path->dentry);
> +
> +	generic_fillattr(idmap, request_mask, inode, stat);
> +	generic_fill_statx_dioalign(inode, stat, request_mask);
> +	return 0;
> +}
> +
> =C2=A0const struct inode_operations nilfs_file_inode_operations =3D {
> =C2=A0	.setattr	=3D nilfs_setattr,
> +	.getattr	=3D nilfs_getattr,
> =C2=A0	.permission=C2=A0=C2=A0=C2=A0=C2=A0 =3D nilfs_permission,
> =C2=A0	.fiemap		=3D nilfs_fiemap,
> =C2=A0	.fileattr_get	=3D nilfs_fileattr_get,

This looks good to me.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.

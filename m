Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635795;
	b=INmzlsSQEQk0uBcKdlgRdnSbTlLs/3VmvSQV9e0CipibX6uVWyM52lQzwSW4xqkFPIPi
	 ducYITrUCdgvXIZU7HHYRB00cA1Uuzm955w/5vpIZ0rAgwhSBQrNxIUpdmhPAFBfUuigp
	 dV9H01UE6KcpafzA0jICIyX2pQaSncX0cOoggf3M1fwBdUh6cpTEzS2lZDaVom+unDtuM
	 1e0fBFXumC0vLUeJbFu6CJ+v2px3Ijb6i8tqyV1VLSM5DgLditIKovRk1004hyl9+VXXG
	 OYlgsBWzBTS5Ljjv8PBVOETqReD6zzmJVCMkSE3Qz/HpB5aN4gvqAf/8Fw7JAge+hiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
	b=YACNbwMRMMXJcoopT5YTjt3MhQJdGxkZD67Rny2FpARYOChy6s0IpRg1IzSGISPYuGrv
	 E+65LctnANZXZofvte4tJ2v5AZTMh92Jl2BKvNeZolFDfGEYTJiauzGzs+GQr2tshsdDv
	 l//uCsYod+E/LDWO74+Lg4cvie3xHAztB9uJ72gatwj5aPvLL9Qb/eOGW1BTfc1SDrs6g
	 o8TQk/hEMofzARhNu8W90pG0R7umL+7d2Qqp41lne2AuABDh/qlBQoIACQ5u6kaWlz1Vl
	 SQ4HvzpMynJYhdtmxs/cVpkN40hMkyfSvU/JQMwegUxlLSU6olY7x0B3NaWvXJvhOSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k8LpwnW8;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC7E606A69F
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 23:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC7E606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k8LpwnW8
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b51389f58cso24264627b3.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 15:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797635793; x=1798240593; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
        b=k8LpwnW85tE4CilwC3ETdsiowDR67OlulbBnsL6431SfgJQ2lr044kYAT2A4euuy8s
         U0RClqmK/2e6gZh5WXwxUcLgwca4CoiW55zJAhVm8YBiJgvlcsMIdQRhNvgmqVthjxts
         z0fNVBTj5ytnCxdVLyCCfgF3poWPO3Ai3nWfWSZdBgTwkxEE2NAjmaZhwOsIg1ycbvIX
         Fdj/9W9900cWjXlnerYNsIV1QuRPw/x96sIoZhvFgc2xpylQf14KBx/UnISOvptUfNiC
         4s1Mq+6pHr52R21ToWL1xe1T9qATfX9PcoJIkH71H9/hPMChrNpT18xo2nKSL1/8YYAh
         zhtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635793; x=1798240593;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
        b=D4ozQBP/x+VbrTJguQpsG3Ol7ZPw/eo6HqHaxlNa3KfoM3JTcltbZ6fZ8MGlRK9NXI
         xYmuJDDCGgLD6AdopW4my8FglXkXA/RotgUVsl3oadVVorNH5zBXIsf0FaY4mM4DA0qu
         uA5RDEQ17dWSw1V6bpsgeV5yPuLaPoM7xLBTwknhFCa5zQWCp/41vdRedyLxxg1pl7bN
         2WYUlSLAZA6hD8fXfUh2PuA7GxnT6M+IwHmbfBQzUE9EZSI/mlEHjtecDPYcam2hzfpW
         NBuyifiH3qeAl3Q8sKIG3pmseV6jnp75Ct9+XcR1sshZuZ1fRiVdlxiv/yaBg3+hk8fA
         Rs5w==
X-Forwarded-Encrypted: i=1; AL+hErEOGw4EZf0/2fWiz5i/ybP9IuSYiH6k6BpWbcJ1D6mAAw2ak03zcy+eLG2WJa03mzD6chYMdi/BAUPHGzBp@vger.kernel.org
X-Gm-Message-State: AB4q+uEZKmm5KFmz/OZuH5A7hRV1zdSs72Ly27czfTsFRpMc5sh+ya1V
	es9Nrcz5lC3C8zEP2TUQl8X4iuAdDA39HkiesAo7hPOEcNOl8Lj5yaVdShXPn2Rf4QI=
X-Gm-Gg: AZFdTZfUsOID/GDwEhzsbPEy6zsUMuAuZxmxt/6XYwJj2AEl8h8JlP50aiZGMfgTjbu
	qCb6EjxAPtM/+x18nhbHu0vanV830tS+oKEtJpuig2pnjmLl8dOD8WZwAl3c+FJqQ91bZ7BQKrA
	b70qoFtgRvDHJ/coWyieSAD1jJgQiTCFiu7yOg59IviBSAdiqmPn51K0MEH816MFstCWBIaIuwI
	ymtCcsWfHa1rBBpYh8c17Y3BCdoqSus7ck8+L9zP7oW31zqXwHKvXvZJF4eV/NPWdy24W69yzU7
	0SAjme9bo8DhK1qhV2R4sQJEQbhhpfwQupPzl00bQ539c4Y/es8VUA55OsAECAjKyYdBtwxCMcG
	pdjlyNhpaSqYYR/aGvX6l1Frg74qBHBSVZO8KmLJdlWegNTS2ZJic+GBOFad5BgdXBzMQ7Kfvqj
	tdvr1upzyHmC04ryWeEc/wY6yo8NvYzRX0gpIujautwClCCMEBASdgscfx4uqILpVaVzUx6T9q/
	7fH5R5dnFG/XWnFzUC8PvBSwLCzLBajhHZW2srgx5iM35y8bsBPau3YyJD+cwxS7aUAtev5PT0o
	LwRAbTAyl+YzPLTpctR675I2N7M2XMF0wLhds4ImWnt6eFRZFRTWeI7EKYsTKTuiqNa8bmAkDmT
	VWtSPKZYKxN4j7Xu/f/+8oh+iSCYem3FosbaNvqqBje0p5AjUHgQxB8PJtmFdec46iv4xZ6fCwC
	YMnDfvbZA1nmh7ddf4It7Ic0cL7t95aERJDsikanKJLuLjzZXOZ544HFSU
X-Received: by 2002:a05:690c:6991:b0:8b5:ef4e:98b0 with SMTP id 00721157ae682-8b8e3440991mr687257b3.84.1797635792844;
        Fri, 18 Dec 2026 15:16:32 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm1391847b3.2.2026.12.18.15.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:16:32 -0800 (PST)
Message-ID: <2105b88987149626bb652e371e2ad4159ded562c.camel@dubeyko.com>
Subject: Re: [PATCH 07/11] hfsplus: report the direct I/O alignment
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
Date: Fri, 18 Dec 2026 15:16:29 -0800
In-Reply-To: <20261218101202.241119-8-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
	 <20261218101202.241119-8-zwwe1f@gmail.com>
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

On Fri, 2026-12-18 at 18:11 +0800, Chung-Wei Lan wrote:
> hfsplus does direct I/O with __blockdev_direct_IO() to the block
> device it
> is mounted on.=C2=A0 Report the alignment that needs with
> generic_fill_statx_dioalign(): the logical block size of the device,
> for
> memory and for file offsets.
>=20

The values are right. hfsplus_direct_IO() calls blockdev_direct_IO(),
which needs file offsets and memory aligned to the logical block size
of the device.

The same applies as for HFS: my iomap series converts HFS+ file I/O to
iomap_dio_rw() and removes ->direct_IO from hfsplus_aops. The helper
then reports the DMA alignment of the device for memory, which is what
iomap checks, so this patch keeps working without any change. It also
applies cleanly on top of the series.

> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
> ---
> =C2=A0fs/hfsplus/inode.c | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
> index aed0866499b2..13837b4cb7ef 100644
> --- a/fs/hfsplus/inode.c
> +++ b/fs/hfsplus/inode.c
> @@ -358,6 +358,7 @@ int hfsplus_getattr(const struct mnt_idmap
> *idmap, const struct path *path,
> =C2=A0				 STATX_ATTR_NODUMP;
> =C2=A0
> =C2=A0	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
> +	generic_fill_statx_dioalign(inode, stat, request_mask);
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0

Looks good.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.

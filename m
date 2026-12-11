Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994259;
	b=ZUXdAbPFkl+7/3Mr9IkefN5CE1Kr1b+14mgGan+wOUqFdLvUjyMurOURGAVbLHnx+l1N
	 VpVMhlzdJrMwY4fy28ptdzLlL++qZzBi1BknuMsgvm8VrOmjAw71YXrEdpdJKXeAgDJ6Y
	 Kfnoj26BrcvUT8Qepl0+hwCx8fW6hQuz2GxAcxBFsizp4IYfi0i9pAwW8Q5bDNDwMTOfJ
	 XM/GifLWM9D2ss3qq3UmEYO1ig+hmQr7qh5AHMbeaaK5odCCcieRYoEbgPg5eIUdwJ0lz
	 6UfeTCPQSW0t0jaADMvjn13Loonpiph5cbLqBYItEN+XPxwtadOraSV0AixIky2fY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994259;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HgGRZ9fHbdTyNVEo8+ALarrB8dKUCIvNc+MDpSezboA=;
	b=y8QxoBwBVO2omlUueJ/DycKuzcaRlzSMiz2+a4dX9utXREMW45p9zKHI6yMxQ9hybGlz
	 EalehUgh0Tlyf1kxpByxvcfBljS9xlm7Ht2f2V9htbg1kUIau23f7SShvTTBlBLzS6zpN
	 2IQ/2Iru9poLv7hNts1sa5RbQPGBsFGQA2LkG6Zbkja5ZkTtLuxBqIV0WPSicTRY468EK
	 4mQ02QOQJfAuulZhWgPvw3OGhmN+ahPwMpDSm4dvTf4yBO455JF8YWHUEcxXC0xzcV6gn
	 IBU6vQbVB5pS9G3djPhAXLNecl7ESzeModv/Y+vOma6+qn4r7xxaBGBfaf7bTeJDQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b="I/gpHkym";
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F0C606A31D;
	Fri, 11 Dec 2026 13:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=I/gpHkym
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1796994240; x=1797253440;
	bh=HgGRZ9fHbdTyNVEo8+ALarrB8dKUCIvNc+MDpSezboA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=I/gpHkymUSksJD4NxZy+4WkQlKHZ0k7ESuo2V9OIbJktECs3s2geH9LobPVP7AyJy
	 Sh3/j5vxv3sZH/cIMMn96aS6S1sbIuJR+o5ovUG2DtVlPCOwuwfapm6IZyt2cWFa+r
	 HLNcHcsKGD6jW0k+SpajN9VP2h7nzk2UKIONORVBbIN1PN6GGxvukkSHJEzoPnH3OE
	 wJFtBkiGusqMivVlGOC1xPhX7qryebbw9gb9O6J17cV0ZzDXsBde54rHgyTRocSw5f
	 c9x8d7FpVcH2k9TkDz8nNYrxSe5GgbUnp+boQwOXQItarHJY13wVLnkSwbrddKDFSn
	 3gD2wkYTgne2Q==
Date: Fri, 11 Dec 2026 13:03:51 +0000
To: Zizhi Wo <wozizhi@huaweicloud.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: Carlos Maiolino <cem@kernel.org>, brauner@kernel.org, dgc@kernel.org, jack@suse.com, djwong@kernel.org, hch@lst.de, linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, yangerkun@huawei.com, chengzhihao1@huawei.com, houtao1@huawei.com, yi.zhang@huawei.com, Mengmeng Zhao <mengmeng.zhao@linux.dev>, Anuj Gupta <anuj20.g@samsung.com>
Subject: Re: [PATCH] iomap: cap DIO reads at the last block of the file
Message-ID: <kYFLZfyVQ-aqQLrD-jr9-7funsfj-XrzWjXIxP--wEa5YQsMaRUTRvLahvBxrGDI412Wsvh22cMyjj15S4vWhEm2gyO9U1enaKCaHoBnjUE=@a7snv.com>
In-Reply-To: <cda28297-1e40-4c25-b41b-acbda5562058@huaweicloud.com>
References: <20261205011151.3117141-1-wozizhi@huaweicloud.com> <axpeL7ftRbqG0GzY@cronus.toxiclabs.cc> <cda28297-1e40-4c25-b41b-acbda5562058@huaweicloud.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: c1918cd55bfc09d2549dbbfbff08e576570acf19
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


On Thursday, December 10th, 2026 at 5:24 PM, Zizhi Wo <wozizhi@huaweicloud.=
com> wrote:
> Interestingly, the dma-buf DIO series ran into essentially the same EOF
> edge case and dealt with it in iomap_dio_hole_iter() as well =E2=80=94 Yu=
n Wang
> reported that reads straddling EOF into a registered dma-buf failed as a
> whole, and fixed it by detecting iter->pos >=3D dio->i_size in
> iomap_dio_hole_iter() and stepping over the tail hole instead of calling
> iov_iter_zero():
>
> https://lore.kernel.org/all/20261125171600.4053585-1-arsenova@a7snv.com/
>
> That said, I think the real root cause is that iomap is doing
> unnecessary hole processing past EOF in the first place, which is what
> this patch addresses.

Agreed, capping the length is the better fix, and it covers the dma-buf
case as well.  I tested it against that case.

Setup: v7.4-rc2 with the ext4 dma-buf RFC (2/8 from v3, the rest from
v2), ext4 with 4 KiB and 1 KiB blocks on an emulated NVMe namespace in
QEMU, reading with IORING_OP_READ_FIXED into a udmabuf registered
against the file, and comparing with an O_DIRECT pread() of the same
range.  I applied your patch with the EOF step-over from v3 2/8
reverted, so that only your patch handles the tail:

                                            without     with your patch
  5000-byte file, [4096, 12288)             -EOPNOTSUPP 904
    (first read, inline, and IOSQE_ASYNC)
  same file, 1 KiB blocks, [4096, 8192)     -EOPNOTSUPP 904
  8192-byte file, [4096, 12288)             -EOPNOTSUPP 4096

With your patch every read returns what pread() returns, and the data
matches.  A hole that starts before EOF still fails with -EOPNOTSUPP,
as it should, since its zeroes would be returned to the caller.

I also left the step-over from v3 2/8 in place and added a printk to
it.  With your patch applied it was never taken, neither in the cases
above nor in our dma-buf test suite (without your patch it is taken on
every read that crosses the last block), because the length is already
capped before the loop: for the 5000-byte file, 8192 becomes 4096 with
4 KiB blocks and 1024 with 1 KiB blocks.  So once this lands, that
branch can be dropped from the dma-buf series; adding Mengmeng and Anuj
for that.

Tested-by: Yun Wang <arsenova@a7snv.com>

Thanks,
Yun

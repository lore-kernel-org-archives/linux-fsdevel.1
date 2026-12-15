Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297486;
	b=xsXLaYifFUOKapkpaseTGuuJI2f0VJ4eudlnBHRohyd2Z8OJG3HIedA8ilJxEaIYc4yC
	 bJOYFG3oKGFSta0ReJT7Jd+VIXPYZmEl8V/N8beNEObmftYs51pSQyi0anXDjmzcNovHv
	 VBcYyr4xPmdOBqpAfPRCQW629QTWCwnRDFhmdlztcJTn3ikbPcQ+/77SeYuWFAo09Zm2C
	 r6z5BbOWiYviJO8SVgyHDrCOAs5kpdIsuJcpFGP22UdmFyWRLsNcUmhrAKVLFmKCFd6MH
	 hK+ROwqnYm3ZSRhZbQ3zJ4JBQ/mBT1GPdJE/uqtGI/s+lTgFq77kyxdlv3LuC7R+RSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297486;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=iwkCOS6Tlh9iNNOg/RYfNn0/oAN5RrvxazcADRDFY4c=;
	b=q6hAoPtY/w81+XBl8JaR93m0x+beNz3IWSzLjQGz+NHObl9sdaAxYRR2Qig7nRHpF9Db
	 MXXH1LgNGpsVqYeEtCN2Y8yZ+2LIsu+46dwtpfq2xVkM9yvK9UxfQrh1nPCEY7rVpMPrW
	 dJjVgCTjUAuB7oaJevEzf34lLEPU6w/oc/kAAJPbyjYs4IAQPosy5ubzE+PAxCm4MkYBG
	 i/9HMpGb120F5YsYOH11/Vu0K9mGpVpyE6RK8enfcwqFAYnpSwWdClttbidOSWwI+j0ug
	 W9dtQHKESY5c6WUcxTDa84EVZHVZDvMKhyVNC+zixaf0yce51T7RxfsPY1gccnkGpXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=nnix56md6zh4jjavubu4q34jam.protonmail2 header.b=FCYuuaL8;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088C1606A322
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 01:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=nnix56md6zh4jjavubu4q34jam.protonmail2 header.b=FCYuuaL8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=nnix56md6zh4jjavubu4q34jam.protonmail2; t=1797297484;
	x=1797556684; bh=iwkCOS6Tlh9iNNOg/RYfNn0/oAN5RrvxazcADRDFY4c=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FCYuuaL8Ul6SdxG/vEIL9KMqUdRgIWxNS2jtTU2bepzjeWwkQZhiJwA14xwb33H3Z
	 Zp78LeDv5O5TGtBm7yxOAOKpI6VuSp2zku3V4/QVHLOYbLh4U1d+kn2g69hzGHJTu7
	 bug9ua/sAKG/irBN2P/6i10+Cp27VK3uyzGvMxdaXpGOhtJ6aznz3A6QJuOHicckW7
	 XqN0InoMhIQltq8Gump0G52M/oW1PwywROw/wutQPHyWnn5LhJAID5FY3/AeL6fsjE
	 DMPEoqftDD9hyFwqVtw/t9Jv1Km/dGcvdW+zz6zxK5DkJ2TL2nMLR+E/kAslvpvgLz
	 q3YogTb9dlU0A==
Date: Tue, 15 Dec 2026 01:18:00 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v9 16/18] ntfs: write through the page cache when direct I/O hits a hole
Message-ID: <179729747704.1294763.6544279161872705338.b4-reply@b4>
In-Reply-To: <fe5dbec7-e870-4da8-93a2-7078ee17cc00@163.com>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me> <20261211-b4-ntfs-delalloc-fixes-v9-16-989a44664d2d@proton.me> <fe5dbec7-e870-4da8-93a2-7078ee17cc00@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 954200b0c2843fb7553dc4cbc96ec0b6ab2b3d2b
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

Hi Baolin,

You are right, the check above returns -EAGAIN for such a write under
the same hold of the lock. v10 returns -ENOTBLK there and has a new
comment.

Thanks,
Ernest


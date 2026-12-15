Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297532;
	b=hTdzm0ycyUWaI9qKbttabb034hUv3oG11EXsCVGK5519YYaLYlxVBnivBWR/oEOfBX2j
	 QsZZRMg2zvRGsmppOWRid9teIn288onKsDB5/chEWTs5UeSp4U4L1GVqD6Kb2YiEsKJ8G
	 T7dKPHskqDhTDgPqvZ3n37qfOlaBQVpbxZxoqcuwKLM7U8X7XGZmxBCYcp7oLBZzoJkEH
	 vROyb3ugAEG7d1LJdA5QwUqqAOO6+PkP8SEb6YTwhqwZA3bh3yg5cTijQwa8UQjx5b15b
	 coirfKRHkHsnG1neosxMF5IHcsiHM/Ee2QhGIFoSp412bHspCubZCeNIVQg+8NUJgCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297532;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=B6K6tymuHpJ3RTZ3mkY9HmmzfIm0kBIFKtJ9Ke6lasQ=;
	b=osO1Tng3autbJvfLfNPBTZO6nq7O9nVCx9cmGa3o6iv41494HSQvzcfeYDp9pyWb9shH
	 rN5ZiqIsyzKKZCJdPJ8dNfsvSwGnfnXGCcn6Jim2Hq1VzFotXjd74KsUjFBey/73ukRxq
	 V6vgEufNZi743YrDefscdBoUhbkIycNvUR9fal7qXPF6veNIXIQnYxcbwIx7tzGt+9sBa
	 CaJ3w/JHIQyrR5yE+1qLtaKFuYfzPO6Hn1yZ7gaCOhswMZldjysqolTpHNhISGEMpSfY7
	 N4Zf87t8Akn3piMUAZAG7awHap1vMAOHukH/t8FjcOhSrXCMiNXPxoL9RFgLTnruayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=fiv3rbg2;
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCF4606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 01:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CCF4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=fiv3rbg2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797297529; x=1797556729;
	bh=B6K6tymuHpJ3RTZ3mkY9HmmzfIm0kBIFKtJ9Ke6lasQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fiv3rbg28Ux31pyxQXHoobe6HNdK5is/8mHwoa0SW2umJ+MxHk9HbU9S2vcUPhtrV
	 +eX8fdX3FMzNelKbevIab1reKl7BmMyCAJYMlYMNtG8jIYv8/WVWt5F3me4DbNtC/5
	 NGCQoNdklVCe02Vxt2W4K5mqIF08PLu+IwZ4ku7SxarkNNddKvhKZsQj2U0VR6xteT
	 r8hNMcLq56JUT1XxGEf7kfdnLWYqoFeVr1IwKlq6WaWrNCCWftL9oI2cU2ykskTYJc
	 lvzm98C5Q8PDzvQkL4WWEmRH6xPKCwREOWnqBVarc/h2u617Sdk5FoaWYQhzhr5iDU
	 IhQCqMwZwybLA==
Date: Tue, 15 Dec 2026 01:18:43 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v9 18/18] ntfs: check and reserve free clusters in one step
Message-ID: <179729751328.1302536.7003727731836310568.b4-reply@b4>
In-Reply-To: <91afc923-e7da-445b-88b6-b74953b56f9f@163.com>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me> <20261211-b4-ntfs-delalloc-fixes-v9-18-989a44664d2d@proton.me> <91afc923-e7da-445b-88b6-b74953b56f9f@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: a4d98561f34cfc4a22b06137e566ee070a4cabfd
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

Agreed. v10 has one helper, ntfs_take_reserved_clusters(), which takes
only the number of clusters taken and keeps the clamp.
ntfs_cluster_alloc() now calls it in one place for both kinds
of allocation.

Thanks,
Ernest


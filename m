Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408076;
	b=jr3ilg1vLcr7Wf9fnSuFpoTKw5XSp3dnSj+cpCwOzAX0e/sARzdfOmCF1x5KBsjOwPuw
	 W2Ci2C39htPVipbnxsP0+Z2+FwLKUonIZGAF/Z3gKJQaBlZtgOE6L2lSJunvXa8TszLbP
	 4RujsiSwIqRjCbUTJLyp88orReNN2RG+IgEHwm2KtgciI4Z9FoxqWXwunsazmMAsCKqTj
	 wicBNDmvkbglniZrDNYcGjPUY2GN2lA1IGBz1HgPKMpdm0bIgcAAQrQly0cYSAlQR90lX
	 T+tWL2vLpZXHJY/a3Mjj5aCf26pB4AkwM6zbmba7oE98DY7Ctq1eE7thz7aSEbB/OtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408076;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=XLIBCgvnVtRUgHFbY9f6IpaP4e2QNuqs+r5CngnRwo0=;
	b=KnwVKLIkTcHIn48CQdYSWjdT5TCV35CBd0QLhVqFQq5PS2LyjWplEeLH9taxJaootgHe
	 5E6d5bfhb50iEeJqTj/Vu1MBS3DJMhojFqjoZDY+Txf6Hzkk3Dp4KkMlQUaE3RNnR7jBK
	 xAtV+2IEpXjt2m8PT3sNpU8fGhSuf0yAxnh+xWrwi/ZC22vLFRI9N+6lP+pn4yuct0u3z
	 DdMnc85r2c5/ZV9PFQcjTP54r1lA9x7NoxBqQagREgli8s2UgUva+SfCKvh82x/Cud10z
	 QSuwTYJSLwrE0f22fE3b6WZpZavNKfR9wX2d0ofx12CNt9BlGln2ZTW2D0RDyVl3R4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=g1r0Unzh;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F15606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 18:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F15606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=g1r0Unzh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796408073; x=1796667273;
	bh=XLIBCgvnVtRUgHFbY9f6IpaP4e2QNuqs+r5CngnRwo0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=g1r0UnzhNwQNFjo8nxb51mObUasoHtZPvpbH9x7+ALlC9dAnifn2AF695GTbBF9IW
	 g/PfZAsD78SvEU3tejL1YdmqhPmfc9ZrEdCNm97RRCK3c4k5EIh0CZze5wyxhmwuo+
	 Ny1dNGwn4ZQ9cyRu9LDUYhawNgD34Hrs0dAHpSbOuggBQB1UwksN5YpuR3VvWYic3K
	 Pv8k3CH0TawJjbgdFUV8zvmmPEyFbn20VnMYApLCFQNb/LI1iIl8qWAxp216xMHWH5
	 l3gE3bqe22oyEgb6mIL+fNztjnl7UYDSHBGHEMKs9zuybkb0bZ4gzmKyDb6/7sr+so
	 T6T0KFpQcEsMw==
Date: Fri, 04 Dec 2026 18:14:26 +0000
To: Christoph Hellwig <hch@lst.de>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, Christian Brauner <brauner@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3 00/11] ntfs: delayed allocation accounting and stale data fixes, part 1
Message-ID: <179640806075.66783.14674036985251620724.b4-reply@b4>
In-Reply-To: <20261204093514.GA22717@lst.de>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me> <20261204093514.GA22717@lst.de>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: ad054b55cfc9d7f35a393bcb61cf64a964ca2bf7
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

On Fri, Dec 04, 2026 at 10:35:14AM +0100, Christoph Hellwig wrote:
> Can you please point tot a git tree for review?  I can't get this
> applied against either master or linux-next.

Sorry, I should have said where it applies.  The series is based on the
ntfs-next branch of

  git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git

at 329758f9d73b ("ntfs: trim the sizes after a short write").  ntfs-next
has been rebased since, so that commit is no longer on the branch.  v4
with its base is here:

  https://github.com/xerrni/linux.git ntfs-delalloc-fixes-v4

v5 will be based on the current ntfs-next, 94ebffe9b5d7, and its cover
letter will name the tree and a branch.


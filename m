Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295261;
	b=X6odYDmKSd2mSiAgeR1XQTwGItqEIIXVfADcKCuILzG4FpGEQ4Q8WmRqDetIoV9GzXp/
	 X/nw/WIQA1FIFcVwFsqwhbG/QjyXsP1w5QG+ZIJlbwQ82HFtmEKiTUkyndk7aovPM4FiU
	 iHO+KkaCBh4osr4xjJ7qrItipyRPpNVH/Y1v9xxzf+Avrgrayrv8kn2DrMvkrWSDf3Zde
	 h0xo4clX8547h8rurjeUkpXKog9anBdvJCs5QzDcMhMEA/4F8EgumGrO5diB2YgbN1Kpu
	 YEwvxlDD40dQzziOd69ojuEp/MMr0jhci5MLhMsWmdTqclgMi/H9ZwmbIbxJ+9ytn+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Mvl+LIrIZWol92R7aJH4ytQVabJnrXJ1KiC3DHQ/Vm0=;
	b=bOnb2twBdPSKpaenr4RtTaOr0JWxevV46ec1g1ILu1X63kwB3mnLvP7SCcIJ7OmiskUu
	 1Oeg9nJIs2I1Iv3nHWaK4x7alppuBkrRCqP5uNEGr4i33q+QITJhDc66au+bxVwgrmMqk
	 mx5nYmUYLH0sXlz6dngsBfmADBeZmmrLsUwA6bUn1iPLko7FK80PiDOnsnog+i9DfLjYg
	 UAUjyTwCV8zjjuLQQ4tQI6dvfZQjzIbkKSzuleaxJk1PkZ4U/+dZSz8CswyLRQ57xtAAh
	 Z+dMVHwJLcut7+vOqjVkbeTzkxopzbGsLwenZivG/NLmUAtmsIA5sUaGnO3uqQwQWJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GzQdONjh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD44606A31F;
	Tue, 15 Dec 2026 00:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GzQdONjh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 810141F01570;
	Tue, 15 Dec 2026 00:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295261;
	bh=Mvl+LIrIZWol92R7aJH4ytQVabJnrXJ1KiC3DHQ/Vm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GzQdONjhPHGuIMwnqVfslDtTpTjff7J6OfQZJ7wynBeTXk0B2ybP+lHN9mb/rgmFT
	 aRPIPRhaoLt+J+HYphIHny1Djyw5+jjveciOPUjk5DVDuTQUWIaUNLWOuM2Ek60RfX
	 Dflo4ryO/yjks7hedywunge124pD7mMH0MkDwHaIjZAJJW1kaRZokc+QbM/K8CT8Jy
	 nfS2vdUFNbAKJ0fm3DJ45zxnnXITrvbVRZoaKACKFIfep2m/O2cakjYZ0yiK+kgIWQ
	 wjzdrmR2pGYGjKlC+mNTuNu+wi4so9M/CaNqEUnCYe/xAtCxnwlY4H2DCS/3nPFodW
	 UKDJoi0c0ZgQA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Abhishek Bapat <abhishekbapat@google.com>,
	Hao Ge <hao.ge@linux.dev>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
Date: Mon, 14 Dec 2026 19:40:57 -0500
Message-ID: <20261215004057.765865-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayAFbiq0ReugLA_F@sirena.org.uk>
References: <ayAFbiq0ReugLA_F@sirena.org.uk>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 03:04:14PM +0000, Mark Brown wrote:
> + static const struct proc_ioctl_arg allocinfo_ioctl_args[] = {
> + 	PROC_IOCTL_IOC(ALLOCINFO_IOC_CONTENT_ID),
> + 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_AT),
> + 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_NEXT),
> + };

ALLOCINFO_IOC_TOGGLE_TRACE needs to be in this table as well, the
tracing test in tools/testing/selftests/alloc_tag still fails on
next-20261214 without it. I sent a patch for this yesterday, it applies
to today's tree as is:

https://lore.kernel.org/all/20261213184407.1714862-1-sashal@kernel.org/

-- 
Thanks,
Sasha

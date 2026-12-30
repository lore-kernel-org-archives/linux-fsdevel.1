Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663518;
	b=pXRESMsndsEnMb67NPjHi6L/TjCNYCCZH0k5iHQa2yR2d5xoYg81rFV/Pu4o98I7DvQ5
	 4BzwwDBTlAc+GSa/fkgaYSUEl8eKKs3+LwD+c0a9VehoGPyh/0o67huKI3kPNlA7jyjpy
	 ADYL2v3TO6otpMfS1i6vbOkzNr8VDRkL0Fx24FKVQj/G03pcWgDd/JvZjvUiJQljauRKp
	 veGnUr7U24I2omJal4Gqs/xd4kD2+ZVxtyzZLH38sJPD/+aVu3C+9De/M+IrMibFNVs48
	 urJKgbggA5F35EHRvsDdq2ls3VQn//Re7Yn3zlQMJtJs8ZJqQqSKtBzhNgjibVQsV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=seR6BE1ybgbATdNDgsxOX70q3PwWd9oeZ2+RIJsjfYs=;
	b=kxif4sT83p+PvcJ88skghfN9dmLS+F/e0jxpK56ZYGrMmId3jdqKlYvIQweWfdBw/RoM
	 LEcTAu97HH0C9mhWQGPQX/+PBlmCanmqd1X+b841LGheUIf/md0r1isAFltOFaPmB6NNg
	 81yLYlM0mzg8qxVGiADIKSKFBY5O65SggEM2fzYMQQgif4Act4KtHBNuh20UBXFy9dAaE
	 PvtZCkiH9YHE7LMoKdM8d6cEH9u1iRmzEumBYyZRotLFlicC7+MjGfWs/CNY11nvg4uSE
	 4k0tCiFtuUhL8k15mseqKsYqqvqfRUR8ov4kwu2BO2+lc41LGG46cwALQZP5lR/sEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arOnSQK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E40D606A687;
	Wed, 30 Dec 2026 20:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arOnSQK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2701D1F008B3;
	Wed, 30 Dec 2026 20:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663518;
	bh=seR6BE1ybgbATdNDgsxOX70q3PwWd9oeZ2+RIJsjfYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=arOnSQK1tRMzEaBaz6CCsvWArBVuS0+dwANh/j1/gnFeDs7mqNaFKWM4YGzmQw8Py
	 SWwvJjafEhXUZLWeBdpt10DMLZRj49P6BHSYJKpa5Hqo9vxr4A+NkTjqKk6l+dGRKY
	 TNhR0h9+CbHWAJbmAcLrVDdhzat+UdxBCP2CkXVrID/sdQ+gatF1NDivXtNJthIyIW
	 Ibs8HYmE/EihFewxCb7rp0CD4CSI9j6M21RjlGOM2Zzi2so2F0paMceJ1bjzNKZLet
	 NEA5yxiTNRwDdMzwEr3lpmYVlQ5/KgM6VxnZ/ldaPSEki7cGzQ53PyqpHO4AH1cMHu
	 HCC/acBxVeqqw==
From: Sasha Levin <sashal@kernel.org>
To: liu1298662399@gmail.com,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	akpm@linux-foundation.org,
	david@kernel.org,
	tujinjiang@huawei.com
Subject: Re: [PATCH 6.12.y] fs/proc: fix KPF_KSM reported for all anonymous pages
Date: Wed, 30 Dec 2026 15:44:45 -0500
Message-ID: <2026-12-30-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <nh-6a77adac-269f-497b-8200-1169bfa299f0@google.com>
References: <nh-6a77adac-269f-497b-8200-1169bfa299f0@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 28, 2026 at 12:01:40PM -0500, Jiawen Liu wrote:
> [ Upstream commit 81401cebfc1598306b0a981b5f9ee5b58c1aac52 ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha

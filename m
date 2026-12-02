Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219355;
	b=beCbkgM8CV/MTHtPvJOVKmMQhC9EGriO8EKLTRA8tjqZCxTmD0aH5oEIC/qvhwpk6qGT
	 Tzj0dwh+yeIpuKbo0gRTr2DRHwab6BMLQDB0qmIXx238eeOQG1LahYrq1SD+CrTPayjfM
	 jgf6iEQ0BL4h95VYnkxfdIe1hqFDCV+yra2b6G2/r01q/J79U/vtCZcLgVfSIQ782ij93
	 8mI/ffo3ArJZJd+Ju/pZgYkzclBThUD6UFYJdJ++AZAH3/RSlY5z/zkCfAbLvJ4db4Ede
	 zdywtl2qn+PO4+et4MzNr4DsiTxdw/Km1g6xYUGDpAB1R+7vA016nRYWYY99/zwrotQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HYKkwL5Rjt2urew+AsMpn8U4UUHWkfX/1JYbyPt7KXk=;
	b=t9VzaoWJw1UpSU6D2+o7n9B5K2D/oJeZcgZ4zz5h96FauDIgSuV4GszGjw/TjkeLu4jZ
	 7muLvONB9G6AGQSMYuTG6DLuaF+g++YgmiasBcEmhAFM3YiwYV38fR3m4BLszRx1E5eJJ
	 Au/R/umFMWhD/W9GW2GEvJ33CL+RxngpeveIil3Khmld5iQ17AFhVUnHKNBgX1EBTqjwO
	 ziWAVIFn7Cc/V8RcnfcnRh1P51UCmjSgylROjKLa4l1FVenPURuHwqjnkMmAEtBoYfBXT
	 bNhzb8AGxUhy2JwUMLZTMhHxTNsX/3rE6LEdgkd5Uenq1IKLDOSX9SdkmWa8TQoTyrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pe9eAAFl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02BD606A339;
	Wed,  2 Dec 2026 13:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pe9eAAFl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C2CE1F0092A;
	Wed,  2 Dec 2026 13:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219355;
	bh=HYKkwL5Rjt2urew+AsMpn8U4UUHWkfX/1JYbyPt7KXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pe9eAAFlhBTZlnl+LQxPe5LRDOFngUoePmNFdzMK6G2F9GRL+7BM0iY7SQat5LacV
	 hY0q+y7mG4iUdFY+fePn027nRBnZtmW7OybeyQ0E79N0hLpristN2CMD2wqja+zo9w
	 YMiLuEFfDDPJBszWMyGTP5UuaH5OhhNZe5RXzsUt2sfwKR5yl9oL0S6ACnhEx4T8D4
	 Znlydq4bvUFLfijyc3TQZG3bb16dQOs433ZVqnXOSKd9aSWi8DjPms+3L0u5nEM1hu
	 ayYG2VQ8rBndwfzsXqWoGM3bRneKhau1wI+UU4AAxbu9e1TQ8eFsgFP4cc5s4t928r
	 mSE5SpOvXnp2Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] fs: don't silently unmount busy mounts
Date: Wed,  2 Dec 2026 08:48:30 -0500
Message-ID: <2026-12-01-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129-mount-66-v1-1-1ae5787f1784@certik.com>
References: <20261129-mount-66-v1-1-1ae5787f1784@certik.com>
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

> [ adapted to 6.6.y: identify overmounts by their root mountpoint ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

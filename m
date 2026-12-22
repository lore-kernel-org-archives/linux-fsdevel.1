Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962408;
	b=bMfd8UqLeyxUaJIrpcQ3c1At/oyhfGSPBYhFL98pcvtJNnemuGEt6YxrdQgxtRtaxB5S
	 AAwuXmUJ1J0mebHH3Fnx9MWE6yghxbCxhE2mfiyKHos7TQowjSYVvlnUZIc7k/Iwd3QcZ
	 Jpq9TH3wToGSgW/FHU8USGf3/X8GKwhlwdlUl8DhXcgEFbv8yONuTcPHpPfEO8GbsySab
	 wSfYUm+ZPm3SB7q9bHOwmxGjosTe9VA9XduwtTpZwyAvuYGDbV1y9uvotwAlSJSMItprV
	 EycoiAYc+qzHFRbSOJwxB5b/ZarrQUHzDa+em8Xn/a8IQ/CJT/PL5FwROT+9xZnpLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xoAejQcK+frf1OvGxdDOWOSo0v4kiijCYiBDeXWP8Pw=;
	b=uUczmihy561wM3Q98YFnhXOAiAIIq4S8p7i/kINK6X2djR2FCmGnrVmwIGRdysi94qZX
	 aq97kBCwA34t+OVYE5jiV13qpzBOAfb6CDxMWq1fqeIyW3ITwzX9ElkUOFYCDy4mQBzhT
	 ty/HpvP9Dy8VV6q5rrm9sUJLhtvIfzQGY6m3l/2CvJSB5Kue9QagYJjL/+p5wPIQ70xMH
	 IzHAeUQj9T0TYY9S09ZEC6ymIJYjOcLso3nMCehPYlUSCtJd0O/KaUd/dlMnve5f9QpJr
	 mi+bRL3m97YpamefjrYy8uS7wuaH+kQ8o8wwQ3hLLVmmrDWrPU385sKMWg4xgvOenxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYNUcdqU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62593606A688;
	Tue, 22 Dec 2026 18:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYNUcdqU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6672B1F00AEB;
	Tue, 22 Dec 2026 18:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962408;
	bh=xoAejQcK+frf1OvGxdDOWOSo0v4kiijCYiBDeXWP8Pw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GYNUcdqUbIK6tKB9CS12XpzawdqRl5SF7EdGWwH2K2MyWI+gY1GpAJ8phzpXDYkTw
	 ne3VGSZ9YpOSOboPwXG4tKE3bkIktg+jDSwOW4wqHZRovzLZpQCrgR7ed5zpoB31W6
	 4inpuqqdOBveTkmbDGWxggZXE3fB6jGUTSBgX3aJ0EFD0X55rJLYIUkeI8USbh9hQt
	 R+gnjeQsr2A1yAG4REZw/2VRtUENZjDhHb8ldaqEoaACmSeTwR31yLmowG3PZQfd+B
	 mKrhs6FWohTLLlNf5UnqmuHHCFtYXbDVTa5qwD5HrTxHhpRwq5+sl9LIqcx/NrPnwE
	 yacMVCoC7vElQ==
From: Sasha Levin <sashal@kernel.org>
To: Arbab Haider <arbabhaider649@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.1] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 12:59:50 -0500
Message-ID: <2026-12-22-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222100558.87636-5-arbabhaider649@gmail.com>
References: <20261222100558.87636-5-arbabhaider649@gmail.com>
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

On Tue, Dec 22, 2026 at 10:06:00AM +0000, Arbab Haider wrote:
> syzbot reported a divide error in qnx6_mmi_fill_super() when mounting an
> all-zero block device with MS_SILENT and the "mmi_fs" mount option:

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962407;
	b=guKc/pk15M98/CYp7uPIntoUR1K+GExRWtjBTbUt+JOv+UNNXyLtOnsMYlaP5DL7JMTp
	 s9KStucANeFomddtwmiYSQBWxSKFNzpyZirh2rlmMop+tmC97Wb0xdRbs+g9J/9vqJBTC
	 4POIiJHv7virjTfngwI1js87MmhQx9sMc4vc0acmNBkbTszsBvvS3N/UUeIB/mamL+2qk
	 /q+SIBBqoLBcNzi0PgEyn0uSv0Z3I/YCGTlZrGF802RaqBcsdcp19VFl/KJZ+BHBRMTnW
	 WQ3pxiMZQr7iXZ+j36IMBP8istZfyhagZVquhzX+1iN1Mkam5326QSdll0yqHNTH+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2ufx+Xxa70TUdh4y017tjnTQOt6RtJ3AcMPEdsIXzR8=;
	b=F5GMwZ8sXmVazr6nB3EoXCrNQGI6Bi9MYJIrow7PFKBllAiaBxynlcFRVGraTCR4ff4w
	 +vhTT4QABObtLxItkpN1JwwiTpFsK1baY0YHROkoo0hKOigJy8kKUJOd+i0JDjJW6yi1/
	 q9x2SPtg3vgU7BpYUdrVxTTvI2gQqQqQE5Ng0ChBT28NRmDiYHIq7y3BOdw4Pt6MyQbZf
	 Yi56CtQvptCQ0G0TVGv+Vgru/su+BQJp0WAYiUENqoboJXge2W4mqH61xGtOifLwGa6lb
	 FQ4HY8qxrplBuQdUaWd6w2NTJmxYWuu1MIsMf7epHpvKOHL7yqERt6/9AiNtWr3kjzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWezdJ+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FE4606A6AA;
	Tue, 22 Dec 2026 18:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWezdJ+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6771F000DA;
	Tue, 22 Dec 2026 18:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962407;
	bh=2ufx+Xxa70TUdh4y017tjnTQOt6RtJ3AcMPEdsIXzR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KWezdJ+jaxTBqAjHzZpCiVL8VpjCR4yvnXZ0hmy6WS5G4WvwLx9X+tWul1DsDUYef
	 QInuyz3oL/c+CjvEUeFb85hthBioUR8RLuNqCeuTD4i/ys2g3lYWr7dsG4AXsApcc1
	 AC7Z+HYXfMRPL9eeAJF9jU7LgPoRHVGWoV81elpqdz72P45C0Yp9NrIWgHz4TMINq3
	 y32bvaw4gj9e/eDWWoN51b5Vhc7urojMdGlldYuWfhh1xgLpxYWC5AHZfKxJYDIU7Q
	 /8+DJaBgb0vNmVBotFTZ0R2sZ8tnvygXGvtjpUWGUDw6BXm3heakee9Iws9or41gbU
	 uIhjze4i9q64A==
From: Sasha Levin <sashal@kernel.org>
To: Arbab Haider <arbabhaider649@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.6] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 12:59:49 -0500
Message-ID: <2026-12-22-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222100558.87636-3-arbabhaider649@gmail.com>
References: <20261222100558.87636-3-arbabhaider649@gmail.com>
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

On Tue, Dec 22, 2026 at 10:05:58AM +0000, Arbab Haider wrote:
> syzbot reported a divide error in qnx6_mmi_fill_super() when mounting an
> all-zero block device with MS_SILENT and the "mmi_fs" mount option:

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

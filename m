Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621828;
	b=D1E9iKZgNIETAYTtvn8nJZOVT0+MEsmaRXTBXp/ZVKuBMYelRiBX7ufSHCScj3DZq2Na
	 N1mMU7CmJb0nEfZzRnOQbcTq2BjVX2ZC/3NP4cAHUfP4KPMvxKo9/jRY3v4HBKnxMOzBP
	 NHUhn2gMdWgF+btnzkk2kGmTRCe4Sj4XdPBHOWA/MG8I4tcTjMP/TFs03RbuwpqTxWaLU
	 prkj3qbwMlUveFNAFngT84ukU4CayHQe+flnqEZeF4xZpa+nCgTb4Gz3Ybb/jzy2XXh8+
	 4MAouWF8OgKBjirhA71QuHoXVFns+UfCAHVsPm4M/ufgarCEAwFYFrsOgXgce4ufmbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621828;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=oKfqhQXY8QSkWHpnxPChPnwiCQvm5HMY5xFd6fZqr8w=;
	b=4PpHwHGnkiFp+Y4kGosYj+E1SSUpyCcuP/oeuyFD7EH4ygFI5H2WQzWxYUsecOVk84ZB
	 377uxRMBxIuO5CZ33u4Zs0n3K/E42bRQm/uqaKq0IFxnLUIb9giCeN6iQOQviFzAarVi1
	 v+OsNg5taPa195/7NezQXQ/mdONn6TurQQ3TnqAOBF/nhxV4ckGTlSwrQR2Qh3gjZDhNm
	 JsRpsCOvXJD3DHhyWa5h0bKPekeGdlfECRzux7cYEG0fao5l0sUKmP2fiASW/YzZ4IdJ8
	 ujSnKcbeCylRb2PUaVmsjigrjkgoPcK074BKiZ13H53nCglTdCotaP64XkbSMgySEow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=jB809cCU;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E9360704CA;
	Fri, 18 Dec 2026 19:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E9360704CA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=jB809cCU
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 3C9A3415CF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797621827; bh=oKfqhQXY8QSkWHpnxPChPnwiCQvm5HMY5xFd6fZqr8w=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=jB809cCUGnfxlP3YGRvz2reRYuSSQ+cFHPhtOHXJlXkjwEshse3mqZD4tdEgG6ueG
	 tzni1ba8MvRXC4BaCLVhfgPGbpF50zzit42+QrLArMAfRNSajmYgWmADykgOg7qK7F
	 /tqIjcmQlVkgO661c8rSr1C/EaPe19inMjabGu1UgCYChqdC8Sm/GyQGYpZCwQbxdr
	 CNOwUzGLfoukTh3UM3fajHdjFhAsW+OBpFZ7AaK/jTaLCLOyOZhXe3Pg3ho4i3WLiQ
	 d7/SxrhPzDs4OsLJ1v/TOEBI4uW++0lnuWQ9yMfNONzJmjTAIYGZd97c7lSgfqZi0G
	 LPzSEYCdMRCEg==
Received: from localhost (unknown [67.162.132.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 3C9A3415CF;
	Fri, 18 Dec 2026 19:23:47 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Daniel <florindanielflorin2020@gmail.com>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org,
 linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects
 CommitLimit
In-Reply-To: <CAO=70tROBJxdLCfBdOBWvLabqr3fVRgBxFVqZgQ4U76+9W5z=g@mail.gmail.com>
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
 <87y09mmz0r.fsf@trenco.lwn.net>
 <CAO=70tSh5+0iECwcrNyxwUJsNCMMVoUDERdpBt5DNsXLbsb+FA@mail.gmail.com>
 <CAO=70tROBJxdLCfBdOBWvLabqr3fVRgBxFVqZgQ4U76+9W5z=g@mail.gmail.com>
Date: Fri, 18 Dec 2026 12:23:46 -0700
Message-ID: <87pkuyl7el.fsf@trenco.lwn.net>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Daniel <florindanielflorin2020@gmail.com> writes:

> should be good

Please read our developer documentation on how this should be done
before retrying.

Oh, and no top-posting please.

jon

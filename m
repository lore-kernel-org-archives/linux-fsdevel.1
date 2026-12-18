Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616639;
	b=Hc8wk85zNC8RpL+jrBnPiGfHKD+JYDjVmYcXydoI+CFlhMk0kMp42W6BG4GbRMrnF9sn
	 fU2wSy1JZnxCLFW7Ql4XX2mP8l1bI/GTm5++Os6jaMwMspvvZC0pAoE03xbllpdZVMbUC
	 gGREsNhS1GgpT3AFeHlzC38HH5PHJiohcvybMLdlfyNXsiHRWu4PjBmIg6HBGbhUs9vRQ
	 FU0PIXzf3FJ2v+HdwAtBZTV/UeXpSNEoMybCMgCDFi0CBUl2i+76mJGmJqnN9SNlokxuZ
	 ieo6EQPUwKZU5uDOmTeWYHEg//9OCMmZE0xE1LlKDnyb8POOZOasNzwynl+Lp5iFZYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616639;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mBExYq8nTPl3Sw6sO5BERrsxBTxJj1dP2LlXRt8uezo=;
	b=lp82UFzKg78pVWcoaiU2Wxp2hijD9BEfFKtkFEXOIs9ah17oPkIsCjRp6DrLsScNXah4
	 /1IzSyj8yYnOyWM22ugSeEpLf7aQeLn+NBRziVDgtnL/E9QoMuMiiFXYMLPRPaG6HT3cC
	 2gsd23khUCEDaPijcQ5kusvKr3Wn5GDCBrCbixd5NyAKkY55qpAIlKYt61hZfx9b/xc9k
	 vJSeXam8/NXWCdp1C1+JwT/EmJPPLhhg+sVJvWbG8EvY62VDk48ze6+5QmgdrySQPyT6u
	 nQo2MWTSazOIK3OlHPgU4NGunx1TOvn2NP1P3yf3JVhEzOvsdJpn06SJzyU4sfQxARQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUSdZ4H7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232ED606A32D;
	Fri, 18 Dec 2026 17:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUSdZ4H7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97FF1F000D9;
	Fri, 18 Dec 2026 17:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616638;
	bh=mBExYq8nTPl3Sw6sO5BERrsxBTxJj1dP2LlXRt8uezo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eUSdZ4H7R4V0GxsGbLxdgocmnQC5rEuR0nepP/SXSsIhyvIqpWcrzARPPN7Dzdpxt
	 1Fk2qJvm5OWWJiFDxvx5N065n6iVzTT4gZrPGMi25SIvPYQv7tETCa8rbZzpkECxfp
	 SvzhFX/lN7VXbMU4CvOEcdNg46oNcyPe7pHcidwvaOifx0byJnH0F0HwoUamwuZ1Fk
	 1CIA5vmGv+ojEIpKx9J99KtCSFy0o/b80U1ta9ZCfsQpt1OmKsa6M3fLOcaGT5wN0G
	 iqR0EGBBd7X4ITd0eUvc/2n7Kh8RrINQOAQ98Q35ooXeF6WhcJ8p1Zym9WpfpIovC9
	 VW2i92EcGaFOg==
Date: Fri, 18 Dec 2026 09:57:18 -0800
From: Kees Cook <kees@kernel.org>
To: Kyle Zeng <kylebot@openai.com>
Cc: linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, outbounddisclosures@openai.com
Subject: Re: [PATCH] exec: serialize argument stack bounds checks with
 relocation
Message-ID: <1797489672.f4a2a7ab5e466e2a@kernel.org>
References: <20261006221444.35641-1-kylebot@openai.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261006221444.35641-1-kylebot@openai.com>

On Tue, Oct 06, 2026 at 03:14:44PM -0700, Kyle Zeng wrote:
> Acquire the mmap write lock before inspecting the VMA bounds in either
> stack-growth direction.

Sorry for the slow reply! This is a good find, and the fix looks right to
me. I'm going to take it, with these added:

Fixes: 9f834ec18def ("binfmt_elf: switch to new creds when switching to new mm")
Cc: stable@vger.kernel.org

-Kees

-- 
Kees Cook

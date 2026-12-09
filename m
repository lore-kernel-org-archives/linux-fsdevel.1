Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854391;
	b=XH3ckRtwrBIGD0OYGglC8xym9+1tZYPsJvnTVIV368kBxpSwo0psIWHO2zCsQa/yEO4y
	 nkoAOYVyeArOqeexO+/eaeFCOeg5umtt0caZcKdHRnkk8ycqc+M3yC291dJgJZTuuUvQB
	 QJve21wBBIT2Wk0ALrSpvI7aBWET3eH9846KldnHlpJc2rtTTz0rDM91TNYHgGZdY6SyS
	 WW945w+ThA6rjOCyqZSlIWL2gWMkmdkUTRZxuRAA9MSQhOPi2t5dNhoTyeDeRq6tQulYM
	 Jc/YgMHssPqI8Ckm1DJusz/I4sXboWpliH2mco0CPZiEXedMP+08XOVnX33lkwvHa8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854391;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O4tL4+o/EtbcHCe8z++rjijZuTRAnjyvvqpSOBu6BNc=;
	b=yNL9q4XHXDBqPZgT+nVlnmevmWlqlOzbYAZZAiUGZRew4nDZt9G33GCRreFnj0ixdLDJ
	 OexsojdASjEvPnvMsZNW+mhvioY1r4aXyulOIOkVbWj6Obbkwg+Q1JlmGpEnvkDB7sJfx
	 tc+PD9X7LFtcLIXRB+JyeoVEOmJa+NHUqi95G7uPbWeRloVb5vlXaKWMIwG5AZD7E0Osq
	 w9kYLW96LhvuW9f1Px2DNi7i0fCskm7bu0mfRmSSMg7HLq+NlqkdVvP70HhyZhbbPn9ht
	 P5OAEt+qXjVNnKnk6/zZC7qdbAhZ2GZZ9Nc4a/lUdEqu70uTKsFxdmTp7oPxRQDhb9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXOnS+iA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 37500606A327;
	Wed,  9 Dec 2026 22:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXOnS+iA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 55BBB1F0092B;
	Wed,  9 Dec 2026 22:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854390;
	bh=O4tL4+o/EtbcHCe8z++rjijZuTRAnjyvvqpSOBu6BNc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EXOnS+iAizxEFdnkZJwGdb+kE+1JICXkpJbFLd2FchEegCD4pq9zJtSb3Ea7fcHbL
	 arBqomwBT9W64pAWyLBVux/NImMCbEELLW++ymdr8owHlJSKBDLWc63dtxAvPXidyM
	 MccLXQXQZ3z0cp30V2x3m54eStc0wQfBi9PtDHfbadnk31Q7TTiIT2bgMddcm2JUXM
	 yPN6J59hh5av8K2vgby9qTNLH33WbkJRfRS9kR/NWZHPdc9b79IdffXH54BR4bOp7e
	 sEXPwc7+uiGQ7ITbImOrEHFhLUlnS+8yaHKCGAH+YhRAd9+yUVI0y/6jeBUHM+OQuL
	 409E0W1Cz77Bw==
Date: Thu, 10 Dec 2026 00:13:07 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Andy Lutomirski <luto@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Andrei Vagin <avagin@gmail.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar
 initialization
Message-ID: <axnSc57t1pZzb0Nc@kernel.org>
References: <20261209221145.1259129-1-jarkko@kernel.org>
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
In-Reply-To: <20261209221145.1259129-1-jarkko@kernel.org>

On Thu, Dec 10, 2026 at 12:11:45AM +0200, Jarkko Sakkinen wrote:
> Concurrent time threads can see frozen_offsets before vvar_page is
> published. Synchronize the froze_offset update with smp_load_acquire()
> and smp_store_release().
> 
> Cc: Andrei Vagin <avagin@gmail.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Anna-Maria Behnsen <anna-maria@linutronix.de>
> Cc: Dmitry Safonov <0x7f454c46@gmail.com>
> Cc: Frederic Weisbecker <frederic@kernel.org>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>
> Cc: stable@vger.kernel.org # v5.10+
> Fixes: afaa7b5ac7c8 ("time: Allocate per-timens vvar page")
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Sorry, failed with git send-email first trial, thus resend.

Br, Jarkko

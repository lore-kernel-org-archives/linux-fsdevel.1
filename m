Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962822;
	b=Xi16gXMvUhciHCCKLMOdeBLzZl4thU7BNXZVygBZaGy2QH7R1gqrpv8xm3fU8ebMTeFB
	 HkI1etMP6Hr6D4LEA9R5hPE29StMRTf/saF993Kn7UmUACfjvvpzYL9jLeKcjDsFMKz7N
	 jsPaX/8g4kAa2rHArxwx8JaArIiE3paBtbyMScPckxaEwTclHUGG9yT5sOB/QnvhyrUDx
	 KgBJCcDb/fvwyIsCpnv9skmZlL7pUAD7HlaODWYpqV0hYgfIWv40detxBWYlTd+q8Tvnb
	 itCWwhZCjEhrX1tFXO2hkQyhSuLT46qZvA6O3jCStw+pkSgUcwTvqPlyDlVRIMTuBKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962822;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=gKClsUAnfh0xhVii36BQh01ko9ucwW9S8Kdq+wRXm9I=;
	b=C97jFh/jWbQgWRj5wXyJnC4xANChHGzInqvv48tJNAwLqq4hKsOLFPC7iwxxkKoXoMuv
	 rbXtM/St/0Euk+KPwvD7S8HmGND67NWCf5fQfeimQ30/EA3WauHE2A9xVQ+cqHtFKss8f
	 0oy2YmBHKViquUCvNzio2/0fM0syYQJM1oz/OGNUBnmXXK7AhEwpYZx7gNYs8U1tq83Wz
	 EiTq2T+FTai6BxRV8wdc9OaRT+s6OUEqnGD+PcfzxBtNzM1DpsuNqPiK9WaowK2UMEl2U
	 72vv9r0kXk4Fj1Gu+fxpMsxOT6lJKiBTUi5gqXUwLVbhAv4KKz0J3E0ysqVpAJuNblQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkKuG8EI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45985606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 18:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkKuG8EI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216401F000D9;
	Tue, 22 Dec 2026 18:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962822;
	bh=gKClsUAnfh0xhVii36BQh01ko9ucwW9S8Kdq+wRXm9I=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=hkKuG8EIaejcvJ6R5bHySgKnoAgnMrDN3bSg4165n6IWCl+vxVrgFmOfKB5OcyaUg
	 Fr52T90CQXWEePcFMxvWTIueh+bInYhpM368mGdDczxFiangk1ZWgW1VIGg84PO7UG
	 HQD4Vd6bKJiMRZzi4VH4kZjDlb5HubNZAzngq5qzU/hVzDz1cb5ZVzjZh+Eul2PWM1
	 gFLMk+z5aeG2JpC1mH3YR7P2a1dR/o4aItDVSUznnOli4hU4dMVDgvh38w3aV9jL27
	 ZDfgtY/B9T7txvUGWgzSlZbBTAVx2QlI8syVv8JEIVWoq2jGk1FpNwH5LShHnfx5bP
	 g+hYHJGjws7yA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E763808236;
	Tue, 22 Dec 2026 18:07:01 +0000 (UTC)
Subject: Re: [GIT PULL] zonefs changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218040537.99154-1-dlemoal@kernel.org>
References: <20261218040537.99154-1-dlemoal@kernel.org>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218040537.99154-1-dlemoal@kernel.org>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/dlemoal/zonefs tags/zonefs-7.5-rc1
X-PR-Tracked-Commit-Id: b7312264fc85547684a4bff1b1c03cbb616f7f96
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f0abc3fa039cdb81f5943d2c7ea578d81ea86d20
Message-Id: <179796282058.1050280.5500389649468288167.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:07:00 +0000
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-fsdevel@vger.kernel.org
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 13:05:37 +0900:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/dlemoal/zonefs tags/zonefs-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f0abc3fa039cdb81f5943d2c7ea578d81ea86d20

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

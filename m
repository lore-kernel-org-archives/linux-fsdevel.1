Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351861;
	b=0jaQATPZeSJlIeqo0eOa23H4ZjddC3KqFwfDthKyMgOMHn/7pLXBhT9DGX4JuhgueClE
	 xcqnIeV+Kj2KAyn0eej22+MatYfT9f82NXspoT4TmTjvszcI8yAeSM4POuo4zv26rNR8A
	 D9We510Skt1KZ35nnBSp4KxRjbJjmQZSvlZwp7AdHCKpo6f3V1yCwcFDtOO1SDJK257o9
	 PH9cqwk/zgu95od92Z3Vswz+DVBl6ZUUXFJkvPRaCny0PL4cWbnvJxNCXLfECh+MH4FxZ
	 V5sQ4hPbckXARiek811hlewAskD3Vf3Ie95sBzzN+7qxjq9HcD8nFnKksPyq1k0moaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351861;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=TxtU8DkypjbAlR2dJuOxD0BcLajZ8Liw6JK+hXn3F0w=;
	b=vXOa2cOA36eBB9dOKU5rrkScxHUZTRLW3QsmUMPQnfWa+XHYqP56rca3vDHcURrJ9BRF
	 6HCBYEojo6SsexwGzqf8SCkwsYpvOi0F1jcSXUFlfMPfVeRU9fJLirn/zRbZBvXztA6fg
	 4FnmSsME1CS9ac4NyI1+kWukfRysZzEvs1W5gA5vBXD2Duak7gSIkSaURd1Vm8E3bL9d6
	 tali+tpXBSxd547mtr/0cPRs42e8w0orckupaeJhS7C0DNjzU4GkjDHq5kD6eYEtpSDzn
	 vRcAKiuejXyzn4t92W0hlDozARlGjK9w75Ariw0fNJtgCeR9darAXMctH+bLg3lIsJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OStHOhbn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E10606A31D;
	Tue, 15 Dec 2026 16:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OStHOhbn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5447B1F00936;
	Tue, 15 Dec 2026 16:24:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351861;
	bh=TxtU8DkypjbAlR2dJuOxD0BcLajZ8Liw6JK+hXn3F0w=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=OStHOhbnIflxytTbRrdK2WYfTcpMqUmA6F38MhNH053Dyzg82SdfljRTh4Fw+zewZ
	 NIzSpymMfYPntOKyc8Ziv/ITaOvtTrTCHY4glcZfVNLguV7Z+T1VeqTpSE49kCnkdC
	 Xa/SllhGTG37dXMry1F6luLCt8V3qFQdvYs3XPl8zmF9A9DyOwRIwzu9u050AscFDl
	 75HNNaLWAm1aHfq/OSoBH6chQ71wDi6j/a0ICye7DLZaCesCJ73BL31A5YWkuN6VZ2
	 /9Ud2hU1SR+SB8yQZH2RcvSsqCu4WsJ+8a/wsepbN632857kOrSzw4s7BVZTeHKGKz
	 aRnVKS0msq1cw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 4AADC392ECFB;
	Tue, 15 Dec 2026 16:24:21 +0000 (UTC)
Subject: Re: [GIT PULL] fsverity fix for 7.4-final
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261215035106.GB2830@sol>
References: <20261215035106.GB2830@sol>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261215035106.GB2830@sol>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/fs/fsverity/linux.git tags/fsverity-fix-for-linus
X-PR-Tracked-Commit-Id: dd909128b1cd7866516c8e1874f849d2d441a0bb
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 9e74372f2d5d53703018ea93805f0f3315399193
Message-Id: <179735185988.525669.5345183590178355209.pr-tracker-bot@kernel.org>
Date: Tue, 15 Dec 2026 16:24:19 +0000
To: Eric Biggers <ebiggers@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, fsverity@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, Andrey Albershteyn <aalbersh@kernel.org>, Christoph Hellwig <hch@lst.de>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 14 Dec 2026 19:51:06 -0800:

> https://git.kernel.org/pub/scm/fs/fsverity/linux.git tags/fsverity-fix-for-linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/9e74372f2d5d53703018ea93805f0f3315399193

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

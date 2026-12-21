Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831225;
	b=Rw8yNU5BDC0tkMKkxdwLiL8Sxl9+SsXVm7M/kr/JEBYcxHsqfYtm7PZbNlwejSs6S9zM
	 LXLNL/MPYXhrXSJ2FrQ23RPf8PdtQp+sLzPxzKg1gOFce6O8OGh3ryPhkPTS74hYljaZy
	 R2fkvW15p0tA8rLmTD4ybZPJ4iyA2UBB61dM0ij/J36WHW3Jzvd4fDt7goGgBPvY6DVuS
	 WiiFbYjcnlIx2u3CHjHtgzY+MNBM/rGTPH8GqWegzbVsR/c4zAT1WnKlqgN9nDoW7/ZAA
	 8ZnhIdsbBbX7pMD+7rW6Iajjrdb2ulPoJyYsj14P0aZGxsSUtwwACzLLaGMI2H3HtPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831225;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=/8TYveoD46ZIf2RLZ/9ix9EXecZrJ/d+pEwhqsZB2eI=;
	b=tgBjXorYMUUaybmrqcn7HERVSU/IisFm7YcuOgncGJVyNpUIHAaJp/zp67jqY9lpcLyW
	 1ru2aG1dMHmtwcJG/Qs6HRH8oHZuSrS0EqSCNrZa09K3QQq7fZbeYavJPGjgLcGb55Hdj
	 702nX63qkEWcF9DWID1h5vYvm05TRrPZVkJnKKa/lTPGiZk2yAleS8wX0WcETOCo6KFwH
	 hgvqHo859J9VJDKEGQTQwdpfCB1DYyOu0CC5rXtKaGchzE/IkA477xhKoY3dlhvgG92oX
	 56qEVUQFd+GESib0Gz6iHt3WQg6TkIA4CS/KeK1MvAAw3D8JmNc9oZHAK8LNpQE/Fsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAVNtHZ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9D0606A68D;
	Mon, 21 Dec 2026 05:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAVNtHZ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C56E1F00AEA;
	Mon, 21 Dec 2026 05:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831225;
	bh=/8TYveoD46ZIf2RLZ/9ix9EXecZrJ/d+pEwhqsZB2eI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=BAVNtHZ94QXJ7A7FAd+oFps/RAl26TFd/FV/kZ/Oc1KN2Op9+hvjS0ysDww+p7yoY
	 5B8v4SzynaCM2r0YZudquDAeIAxOsZeDqUL27ieVWBDM14VX6f5LuNcGA4/FL71n1D
	 CO/HqXqE8mVmAANlpVnu7P/c+NY3hlKQrexrgArqvkFpWBplmAULUuxloS+RLXCgvi
	 dwgja6L/hTfBSSG/VRxHBD+jMKRQOhqgplF5KEDLlQIgrfi07T3B0VAqeeOkMQIHTg
	 M/V2dQ0o4EjvX9/yf1KXKOEUOaTj8tmnGYW+DR7fnUjfGcbog/DhOHk3zQIlT4kQtL
	 q+JTZ/3XusPlw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A5B3AAA0CD;
	Mon, 21 Dec 2026 05:33:45 +0000 (UTC)
Subject: Re: [GIT PULL 17/21 for v7.5] vfs procfs
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.procfs-86a9f6af6565@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.procfs-86a9f6af6565@brauner>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.procfs-86a9f6af6565@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.procfs
X-PR-Tracked-Commit-Id: 4f0f04da3140e0a8791bc38cb96442a879770f35
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 97fbce3c66002fb8ac4fb66c25050b1bb7ce19d7
Message-Id: <179783122432.3589283.8602970011952941212.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:44 +0000
To: Christian Brauner <brauner@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 18:19:01 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.procfs

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/97fbce3c66002fb8ac4fb66c25050b1bb7ce19d7

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

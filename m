Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831220;
	b=Jka8J4KHxJoDU6HN51W43lG6RwcuslIoBksUCRGfIV7kUO6D3Uz1RH7Z7957itBi9WAJ
	 c8IT/ZTeWrm6Qglz/D+5UqAh+6dJAuw7ZKfYWTsIZCwMD7wR6dPgMJllL0Iega9tqO1iX
	 /v/l+0bCoFoNpAvhRIaManpThf/vml+fTNoE8wCFEEPAkBSiyXTGcKDvZIrboto09FD0T
	 l+AXJt8nv72LraS+V9RtmhdOiqW+d9M61ig3TwhNmHz82i9As1t3PefguVzuwCrzpzrkT
	 53QLpAUdgM4fJmNXwNHCTeT5+KWBN5NIu+hZVRkukysS/e4W/1dDJ9rJlr40DmV+3Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831220;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=nDUfMqyTl8+0jylTnl5yNvjc2OF4/vtZWaZ0aYxLRoY=;
	b=lBpaSsX9PhUcngWw5g8KdsfIpTw/Cv8zXlkz5UUQnAwg0UBJoRdSYSCP2YsUaJvd0syn
	 xhgPuq7CfxSp/O6sI53dHqG5Y89rsPSFEuRVC345rB1rscqBjXyRh2sY9GgayNlcwzv32
	 HGjwpU8+8SlAdmaChL4TGBbQLiNUHeXhhayMJF06GIWsMbXS2aVh6GPXqBwjfMZzcieUM
	 2J1BwMK+Bp7CP4TZx68k9iKXF7CpiKn5+0IQAW5I6j2kdCno7LseflAQvGCRtScc+uQs3
	 llUUAtclOpwJE1WF7F9LtlBl5sgd1WJ7PrGNUPVAWeuhvwqrSw/4d+b/KmBu8ooDyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6xB9Hsb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62808606A684;
	Mon, 21 Dec 2026 05:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6xB9Hsb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3E8D1F000D9;
	Mon, 21 Dec 2026 05:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831220;
	bh=nDUfMqyTl8+0jylTnl5yNvjc2OF4/vtZWaZ0aYxLRoY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=f6xB9HsbzlOOvB/imvHbsxOPFYOg/dK9vQ/1uZ2onh0piC/Lcbmc+Bv6c650HQm8U
	 iH0GM2bIfbPNDHy1tB7jFmBoaZ3bwGK6rOYLIijqqdehEjtI9NLAaaOZ+4EN7XtjwZ
	 EAgNNiKuSjwgVySl7jrravdSyyGe+Fa5SttkZDwdXkmRewjcFAcFzuRCoZx+4SaRFp
	 qCxsrP+mP/oN1NyMiyAdjK0OOG8Wn9cReNWpJO2Li3AkFoo3j2kV9+4/1p/Jzdfgd4
	 G0hTAW5bcI7mLyF0bghAE+ZL2IWd/m2ZfC+9kCw3qpil3kyceEovuPRqo9snb5e8Zo
	 /rDBHaN5YjW3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CA13AAA0CC;
	Mon, 21 Dec 2026 05:33:39 +0000 (UTC)
Subject: Re: [GIT PULL 14/21 for v7.5] vfs netfs
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.netfs-47fb4f1e044c@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.netfs-47fb4f1e044c@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.netfs-47fb4f1e044c@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.netfs
X-PR-Tracked-Commit-Id: 2ff314a784daed2e44223defc5072de98e847809
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e2796942515e8138a34beb2f889984bfc4f7211a
Message-Id: <179783121860.3581709.4810693900504909963.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:38 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:58 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.netfs

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e2796942515e8138a34beb2f889984bfc4f7211a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

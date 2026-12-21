Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831213;
	b=F10Oq1fKhup2Ltg3y2HKtwF/CKlWKsU3+IBFR3A27hriQGHBLexWBqXjcavhjuT4tX9v
	 39giLVc9nnByPhjZNZGChEMxdNoSHDW62aHwWGQ3keIt6fpjNmN3s0YMitdI2gZgmGLkD
	 AzqAVTcf+NxKurFSh6ttVvO59vsFfpUDjoR/UdATCTkubAaVW41QMCrZBWdrl37Fr9fGe
	 Ht5InH29MYBSYsHDHyqakHrRk9loqjyjpGUypq3pQcIYeIXZRUPBUnXhDAt8ZlnHkiL4s
	 W/hdwTr2i6BN915AmaIVUeKopJwoAnFrfYGWxMJgGfWJRkGCDSMOSQN1cMIMD0W9WDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831213;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=mV5X0koBHY62jQtwgJQqxrJWldYtSRgcgvEZxzwWrNQ=;
	b=VKk3n9E8BEYCCoolXcgcZ+09jBmwWC9DwiFXrcXaQXSa/RRdgQi7IhYfJFyjdJBWcJqg
	 HLO0VJng825XKSvO+5oyKOBS1wOpJOoY2odBnA+a+OQIcNyOhtyQ3SWyCFBfc4gbtBm3R
	 rLfTDEdT/UaZR8GCPGqMbu0fmry0qc86a/apWR/eTDJIGowxtWCDN1MFcqa0r4S8lJir7
	 wxG5uCXFz+w11qUIDAincitDk6ZDv+kOoKiZFqRo2jYUZB+Ii3aRuAVomiKIxTCwwtZg7
	 yh9EOZHk6WGiyHrRGIvqxw5W5f9RvA1zcWyNrlBLq05Sr0qijnRbXcVlIIYlrUTrVHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D3/nM9G6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E81606A33A;
	Mon, 21 Dec 2026 05:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3/nM9G6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38D41F000DB;
	Mon, 21 Dec 2026 05:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831213;
	bh=mV5X0koBHY62jQtwgJQqxrJWldYtSRgcgvEZxzwWrNQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=D3/nM9G62eV1zG2IQ5+wYqnrQRdlq22qYJDS5AM7ygQAcgdUTLUp7/IbCwPWBHhMV
	 quNFbLNsIp46uA9YPHozOmUmTsC6nha1RBFp/WhrKcGLYWDuZ4s1GH4OBCenfLGl4K
	 g94xWkS1ZLPhhS3In8iSNc56BWYS2nUTspf2lLNXLTwT1cdg1MLd4hlQjTfkVkXnY9
	 NTkrmgeq/LNOGUqtkTDNnVznTrilBJNmsBkTIPvGDUux9Vm4gpyxrMS/9QWXXa1jGF
	 NGI0ySY9fBfBkdOWP8VP9iIqGP5ZCsE/1P0tA3ZAdT2YgG92nmTaZIP/KuH6m5AalM
	 lv+X7Gacc/vmw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9B6D3AAA0CC;
	Mon, 21 Dec 2026 05:33:32 +0000 (UTC)
Subject: Re: [GIT PULL 12/21 for v7.5] vfs misc
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.misc-6aa4418650b4@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.misc-6aa4418650b4@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.misc-6aa4418650b4@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.misc
X-PR-Tracked-Commit-Id: 11f0f24338329b31bda3c5eda2496148e7cb3906
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 1c9db8ae9d1aaf4721b8f7c56beabc49503e53b9
Message-Id: <179783121158.3581709.17650350158960221283.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:31 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:56 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.misc

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/1c9db8ae9d1aaf4721b8f7c56beabc49503e53b9

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

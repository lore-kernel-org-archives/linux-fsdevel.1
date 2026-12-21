Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831222;
	b=rmqU7OEDnRh5dyqfYV21A/TX/l+CotrFmbNmPCzjNODgKQmXaTcz4yoszEsw4/aIvIuv
	 SfGI2zf5LGxDuclowLTSPLwPvmgkBcQkXDTYd4WIWNcbNtdE07T0pdkTW7t030B3sVh6w
	 XMlZVcSfoXDArJk8SjebhG1nPuVnRtemKv3AcLrhBevHFtOl69DPyzNQ5aWnYIGau80K1
	 FXEG4Q1GvRlAUisnYxMa9Sid0HpdOvEvCx3nBBAbHC4Unj4bTq1bK4rsyBW8ts0wNWH2R
	 s19GnFZIb9dyswuquzrA0cm/6MaqKP/ubCS/b/I3zeXgkBWJTU5FPkoD0fS2dsW9RhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831222;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=P1tK8keiP5FVOCGA5ko6usGyR0+/Hme9xc1n+N3SzGU=;
	b=jXD7t+vtLKlDEp6vxYC+msOtw5JR+qpuVEFlCOyj0jmwVtWteovWpdAXaob+W2grEDKz
	 Ne1pXXeVpg6BJRhEK/4TKGrkiz6e5VMrPTo+bLtZPX5NHS5r2Dl668ESaq1tcNBz7eU0J
	 I6c2kGdwlsFg49gIE280fJzSe99XX4XWsm+I5B2fk+/xri4zLUDTPpryYu4XHGcy2Vrv1
	 B7xo+5uIP7pHsZhd8tyPcodjO6E4Skk4qw8HQHP565/+8YnkMt4J2vKeh+/SeELqiCVFM
	 KbhD4OIh1lweUK32zJsvBcaVm8i5PJR9SYeHyiwzSgkNg6pAVPsNejcZMFcceiVQ9sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fm4HXXC8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB33606A6B2;
	Mon, 21 Dec 2026 05:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fm4HXXC8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B3F41F00AF2;
	Mon, 21 Dec 2026 05:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831222;
	bh=P1tK8keiP5FVOCGA5ko6usGyR0+/Hme9xc1n+N3SzGU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fm4HXXC8HPkrTAk0pOvR+trrJtF4kMJ3BW/DZPFb2HoNIQZqEKUDkinGZBI+GFHB5
	 lQYufXbN9UFw7O/31wwKZ3zwkotEtgvLJ5juomB10revERSr8LCjs3D4O3F0ndwSi0
	 KjDWvJFiNE7yv8vYDtdXJfGXB/butLx4GKlDkzZH2t9B/tTnol/bN2a3dDH5Bm9FY1
	 S1cLFek0wM2Jd2UB6RsL1hEZGraqPDYug6+6iOpBoMkj4dBxRD+HjV7YPDsZzuOlD8
	 RfS6CRNYYZLyuwXU1A8lvieYLFZNJ3T9qVCJ7NZLNkVJjdb205zpI+c7DrN2QFQ6D2
	 MDxxVcH9DxcSA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAD13AAA0CD;
	Mon, 21 Dec 2026 05:33:42 +0000 (UTC)
Subject: Re: [GIT PULL 15/21 for v7.5] vfs omfs
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.omfs-1aa5cbe8ebac@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.omfs-1aa5cbe8ebac@brauner>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.omfs-1aa5cbe8ebac@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.omfs
X-PR-Tracked-Commit-Id: 6ddd4e187df39639fd8fc4101aae366c906164cd
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 277b52d8049750a7b0448b0e30ff8b3e79426e96
Message-Id: <179783122096.3589283.1248651756017157910.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:40 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:59 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.omfs

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/277b52d8049750a7b0448b0e30ff8b3e79426e96

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

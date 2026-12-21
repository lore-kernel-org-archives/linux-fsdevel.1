Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831230;
	b=4imX7U3r3DkdJp6tR3IeWmsMC/Hu7l6BEfsvYWW5xxeq+GXSsVMFm/u0T9DqKyhoz8dJ
	 k5lTOHSOXfmgACCDRa2968L8DWkWFRFCBjbBGjssUtQ7ilCBPReS7LpO0ZJrI76VSjIyx
	 kw17Ic4sYqBs3QDhOlT9SP2aayZz7xpxM2zHLK/wpIrWJ2jtl0iQbWASBYXaRs/+4n81q
	 QvzcsoppXKThU3uJ89cUsWVftIqndeieaaQdRgAD7jdvowHM/QewTksdK1r3LzpJbevHM
	 Cm38yJjrRpcGxz08vikjJ4M+tyxBascV7yXsf/KgORX2gJAi0m9g/8ikRAqcGdsf/zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831230;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=WPFQMG3oDOqTQdFODt/qqg2htbyDg3Y4tnzi9FWUzzw=;
	b=ntOHWzjXs4Jbg6OBFCZMQksHajqnHrm4yEWdngCO3PNks8Wvl771j0zlKMcPh5AfuKvF
	 WAtLvAD/H21D6fHGTYBcSCwlb2OLzQblogYv4Gl+Z+s1ymSsgFhdnH74Q93EwWaKajhvK
	 BMJIH7EBweXmtPMtIXz3DZ8Mf4aQhDC2l66CLtNAikDTw2IXvbZ5cvWO/cdcGy7E4uv6v
	 jJ+uQaAWUZfRTjB6PmWnTUMG+g69WkaxWyc36iax2YCCw01hhMtEhgU6MVoa+dltLj7/7
	 xtFjUrJkbYOmRIUcS8QPhU5kIJnS6G5p90o9HeQrHzUhUjCp9zGwWPM/xFq8fOEr45w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ok6E6DOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B144F60A2612;
	Mon, 21 Dec 2026 05:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ok6E6DOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2DD1F00ACA;
	Mon, 21 Dec 2026 05:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831230;
	bh=WPFQMG3oDOqTQdFODt/qqg2htbyDg3Y4tnzi9FWUzzw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ok6E6DOm5ObQEK8biQCoRp+R2sob1Hg1XJWZN4+HgS2bqlVaCND0Pgfnca8zZ2owC
	 H1nZ1ztlxoIMCWXsQF0quXq3HqT7BD0R8nhGlM9vMV7UYSVkMNJRL1MnEU+drUbh8K
	 AV6dIycjoAn2LN7C2t4BNhVlpqijaYhWS+bjnN7OVrlgt7SNem3Z0uwHPFetRB4XFf
	 9OIICWcyvHNeQ0QkkTA9+EEs0k6thb42USfEfPTRXy2w+6bgs1Dn66I6UAvT2bh3PE
	 Hr1SbtG8vrmYdxCFjyRVGl9LAnEPbxulxaalPyH9FgMjqdGD+Bo8uBpzW+l0QIpgQU
	 FIO3iCWeSpIMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32AE63AAA0CC;
	Mon, 21 Dec 2026 05:33:50 +0000 (UTC)
Subject: Re: [GIT PULL 19/21 for v7.5] vfs super
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.super-95ca5e649b2a@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.super-95ca5e649b2a@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.super-95ca5e649b2a@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.super
X-PR-Tracked-Commit-Id: 5c8e69ad504dde7286aae0ec24179fc42b646a2d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d2c823670fd9460bdad056a08dc82f7d60784a7e
Message-Id: <179783122916.3581709.4936946594009921219.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:49 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:19:03 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.super

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d2c823670fd9460bdad056a08dc82f7d60784a7e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

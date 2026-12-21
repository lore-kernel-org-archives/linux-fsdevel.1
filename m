Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831194;
	b=3cSTtlKZSVcP7omCZVgYnjNf8kOBO5tNkOt3iEVfaW1rRWbE0f1P3Qrjjj3r/RV0J3wR
	 3Pmi7KSoqO3UPFjQQZJOlaWbZU36yXWp2Das+UB8h9Txpf/STk0ZiT8VPO4iUjPh7Wkkv
	 WC6F21FTzBlmwd/YYmbfN6HV7U35M7mC9lN64qRaC0B8LK+TT5aPSKRp1ahDkxz/eHtds
	 V3fXU0IhpoJ5SmvqvbNx3OjTEvnkLGtXwtJTnplwa71Ea0jU6n7J3hgBX2+rdPQ0bGt1n
	 BlPPlBtwHE/YT+AngWVEo2HFd16w1ppXpIyERsGjLfVAPHP+EaSZn7j3FXPhWsyqQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831194;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=Tyn/Zqz+ebzgpdChPgNyaa+Qt9bntgse9Ka4k42/aa0=;
	b=xtSGitilYXZw+mJdJAWAoBRx7L9GR0og2pvn7IIVWeryS9QcozqKZGJ4LEpZKf8uCw1W
	 6t1/84x+gzIDgDgNyXBKNGG1deqED0kDr4zR+nnKUF3GYZNAGwUMd6fX9ltwlSsBlllH9
	 sx6p8kaCBstfMlcezELjOKacnmchxjbZw+jYndsCNSQ8Nbrd628zVQGvg7vNhOezoFms+
	 yDJEi6VKVhB6tp4+loyBt8AjYQKCz2wm1gs0vkiSwhLIV0nm1v1EnvhVfVLyC7hIIyPMu
	 BrgEf7yGMHvBB+ha0J4izC2cpOUvpnwI7OrJrBq/fTkuQ/CMdnu7pfIo1VDyxLutzUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwdEAK4e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01845606A31A;
	Mon, 21 Dec 2026 05:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwdEAK4e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1A001F000D9;
	Mon, 21 Dec 2026 05:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831193;
	bh=Tyn/Zqz+ebzgpdChPgNyaa+Qt9bntgse9Ka4k42/aa0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=HwdEAK4eYq+WqF1PiS3YwYMISA2//6S/UlrK+/ls8GDWL3T/Ov0FOIwXBJwzMCs21
	 5CH7lxcVy0gFMr8Y94oguUcvlU2deoY2KDc6xDMUB0kbqYJIXq31o4Q86A26tuJA+2
	 kX+98Ek/WL/PRR8EvrhwmLFRss7PoGDuy/511pWmg4ygTWq9qUHsW70v36Mqoa/BXC
	 ag8dFgdHMWe/SElgjDM5ZvlkVs+HyUqCLgjmrVfELDeVgwnzIt025/3deXDmUshrDO
	 fAWMIVWt90vJ2cupw+Z9dPYaMnoOxygnl4+P9l2dk1Tnpj8GUaKISxOnztuC3d6LGv
	 db9ot/vMPUKwQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id C6BC43AAA0CC;
	Mon, 21 Dec 2026 05:33:13 +0000 (UTC)
Subject: Re: [GIT PULL 01/21 for v7.5] kernel misc
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-kernel-7.5-rc1.misc-a0f830e44b66@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-kernel-7.5-rc1.misc-a0f830e44b66@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-kernel-7.5-rc1.misc-a0f830e44b66@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/kernel-7.5-rc1.misc
X-PR-Tracked-Commit-Id: 945c7f1a1a090885804a6b06d71f938daed7f488
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: cbed4cce516cc0acda29c55c89e172097f51ce98
Message-Id: <179783119261.3581709.8670712695412372276.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:12 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:45 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/kernel-7.5-rc1.misc

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/cbed4cce516cc0acda29c55c89e172097f51ce98

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

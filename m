Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831230;
	b=Mp3hUYSS243Oxg+PserzxxSPKhf60K2m7MbT8GCG/DEGejR8YY/ZrHYqOcDf0pfogLHk
	 3eyqkg3gVnejWWcLrEKcmWFAX22mRwAnlg+Kg2U4V4GkuIdifd0bc4y4eejFMfoLldfCs
	 fYwzaTeRm3X/PdeTa6R/t17JT7HXxK//FXCbBrt/+dC7e9spXjuI1q/98mizmLJamG6k8
	 EEdrxyNuh5GibY/s5tZt8+kCMBSXfxSNHa5/P8MHsMOIbdZpwuuW1xlZzuYdiRWJaCcRH
	 LR6UOA7/gJDsPjvz+pg9AvPuvxxdFJSKzdeYxfZ3rWvV5Y+4kCzHu91MIxQW9CWMcNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831230;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=WPFQMG3oDOqTQdFODt/qqg2htbyDg3Y4tnzi9FWUzzw=;
	b=MrB41fBFTUjw7BvUg3ppTKWk6k+5Bqa4TDEEth7qCePM3XxiMtg8xGZkwY8KPFaDy+/t
	 l+k/f9ud54cvLHGxOXkZARUGzAK6ev4diMY7uk9kR5J1iTwRWE7WHKD7ByDT6gWEK3IXC
	 wjx43CCzN1cFemOPhqKLIs5I+AHELD8PkrTpTJCLxDoNsAjohB9NtjP+ZB6kO39EpRmAD
	 ZU13cpF5ZNdX3Iyt77SGsCvW1jtWBxomyeLKUkrkdpDyj1ex/Qf9l9cmzFkekTRxxd1e8
	 ci6y58682Nfi/QLOWQUoqN0FLnHdHxGVCFlWtOYCu5VHGA94vuC66VPpTdyN+ar4nkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vlux9JGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1409606A33B;
	Mon, 21 Dec 2026 05:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vlux9JGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BB381F000DE;
	Mon, 21 Dec 2026 05:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831230;
	bh=WPFQMG3oDOqTQdFODt/qqg2htbyDg3Y4tnzi9FWUzzw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Vlux9JGyFYNf5D5WZS+ESJi+oG5lxA6nYYT8igmaWBdoO7QN+K8V1Xisa5QlSmDxb
	 L0cP6RnWkiAzXQQW24eIgpsR41dod1mvRJa4Q6g0yUQHOpX8bP6YxJAW102zy6urs9
	 z+NpXaLXH1U/wDrmm3JxiUub93D55KPMzuEHxPohwgK9U8LU61jIXBuyj8NqWDROc0
	 yDGzrZB5kfkM3JwoAnq54gMs8cY5GCBVS9BFHBmf+YBetRd5g1/pkA02Rhom6YCLvj
	 SP7SSnZA6qZkT6kjlnKKM9Mm1Njhko6ITZ3f3KwFftX/5eETUZJF19ukbdVd/ABabU
	 0OpKYhRClx2ng==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B103AAA0CD;
	Mon, 21 Dec 2026 05:33:50 +0000 (UTC)
Subject: Re: [GIT PULL 19/21 for v7.5] vfs super
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.super-95ca5e649b2a@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.super-95ca5e649b2a@brauner>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.super-95ca5e649b2a@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.super
X-PR-Tracked-Commit-Id: 5c8e69ad504dde7286aae0ec24179fc42b646a2d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d2c823670fd9460bdad056a08dc82f7d60784a7e
Message-Id: <179783122866.3589283.7333915577861815733.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:48 +0000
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

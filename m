Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831211;
	b=1fc7kTOBO4PbzACfIZQ+LyuO5lc32C36evr3J1B6GwTuGYd5wFJmvdbzBmPjT2aP37gK
	 2Yw+2nM1nnjd5Ut3jndni0WDfeQoIQAtrSOco+LnZ3XjxqeeUIRDvZiTO8CCUEBYMskRI
	 Go2+exHBI4SWBza+LyVBd9DzQEsvVYGKbedZcP4xCqpEey/il85aHufQAReQTo0zVGUGT
	 wJKXAm6SrumZ0GSilX6WbKRzSRX3gCpgyJk5/c6+ikndvglM2vHpphOcthsnl9izZxjpp
	 duDYGMyLBk7cJa33AgQcnFkbWmVNsVVmusK1xpO933VNBWQsELsegQ0gJ/IDCTVtn1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831211;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=vSExtKyq76HtwxSWWO3voLQjfpEIGIBjRpezx6XSehA=;
	b=iti9qheCUricbpd2MrFYD+zL/tAPTRDleEnTGDxizX9+PkzS/ksN4wB1a4EhMVb38YnJ
	 9liKjLystEBhk/3C5v+ToJDmAMdIJLD2wkxgmI7fVHNcx5ZrscKGXCgZAFlv/fCMYqA5D
	 trQoE1cNOH/JaQ8VqDCWp6bzGxYT+DQtEwJ7sRYoiSXULs2OF/7cPByd53xbxqcG8bG2d
	 MKozrH81QT95+Ti+w9zi1AM8t81T+oCv3P6RoVYv5kQhIzLdw+vXPJEh5TLf4vbnUkHxj
	 FCaxAcXTsaKACKvdog4oKZiuIBf1WwyWvqALw0lKKVb9TyuqMK35LF5NlzG6DH2uRkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0s+0yxB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA3F606A337;
	Mon, 21 Dec 2026 05:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0s+0yxB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9DC1F008B4;
	Mon, 21 Dec 2026 05:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831210;
	bh=vSExtKyq76HtwxSWWO3voLQjfpEIGIBjRpezx6XSehA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=P0s+0yxB/8HHB+oW666hv0M+KG/6T31QlQklubJzBlNvdnN6i+QmtWW7YehdpujPf
	 6RjANFAcwetYh2r4wDGlhl2sSfCC8V4Dvpz3CxemzXP4QUAGNGvx5Qx5XyYHyke1mp
	 1ClVPAXrLqfweg+dKyCoojK4gE9LFCtPycnHoeAfyb1kCjv/m8ckD7jx2AnTaLqxdO
	 n2/GWQeh5E9XSXqzjOkr5UfhCtQnJxh21t78FUmSFIABlRA72QXEoLUe3Mu8yZBFJa
	 a+BF45OFrtL0iR27oV+vqNxJRNlBXerpggSpHprS006rBneOWw8aFAYFrU5HnoeRKc
	 z+7kShxE/ebDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id A5E9E3AAA0CC;
	Mon, 21 Dec 2026 05:33:30 +0000 (UTC)
Subject: Re: [GIT PULL 09/21 for v7.5] vfs iomap
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.iomap-9d7221ecbd1a@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.iomap-9d7221ecbd1a@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.iomap-9d7221ecbd1a@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.iomap
X-PR-Tracked-Commit-Id: 6d8ffa02ec5d16f1e8276561c844627683b59bf4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e5404d5f558f2010efa44c84e5ab470fda5675fb
Message-Id: <179783120933.3581709.11415654739534071976.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:29 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:53 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.iomap

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e5404d5f558f2010efa44c84e5ab470fda5675fb

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831197;
	b=W7p5to+hG60JhcBedhMdL0QFQdY/FJYowQrlpjc6zzvfqii9vE8IVUV/Y7YdeIvH4wbs
	 TiR+lD+pen1hd9mFLzkvSG9RsZ58qtfQWalf1hWXxDL4aMuonxIje8asXYOkRxkPI0GXW
	 wWBvRdoUYR2liVQuLPQAqqr/l4qMu5VTlFnXlrDq+Sp8PNEAZ/vQb21myxXZzZyhBNRAg
	 8qWiBg/zEnJWd3/ZbOFk0GqrQcQNqQ6zvQdEmxXq8ieypVQi0htl6YbEI3tIUb3rl0cBD
	 nL4L+do2VktbXDb+u8tJql7s4894/YRmGRuhBub/31zsj3wwvAxpSw+kTKUw3nnleuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831197;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=Djwfd/xzkI/qtAPvl8WAsHlHhD7zIovMrxGw+blS7lE=;
	b=jbnYx7v7Gm1Ky82BYK00pgLRHGoYAAAmTRAM6zsd8jEjqu71+n6/iqbpZ12EO3EWo9Vj
	 WtHYUoO8/eTutaUiU3TiHYpFXy+FHG32hANsts4MCRmf2K2xHEs4viKcYFZfeGiwj7E8X
	 uM9UJtswB0kuK9TeBVFxBTr6Y0zAXpF+8xSxkQmB6fkO4arrejP6psJDESR/k415xvbJL
	 JZi5znIzOryqqfUxCSewv1TMd7vy7rdTdbZOcPMKQbtlhEwwagrwU2gNda1031TF1yDau
	 Dup3TnNkoJP3RTVPq1fosUPbfA7rqvQA4nHNcya4XX7A25JqduyZZLww+ixeTOvMh5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etkIlKVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF345606A33C;
	Mon, 21 Dec 2026 05:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etkIlKVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9F11F008B3;
	Mon, 21 Dec 2026 05:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831197;
	bh=Djwfd/xzkI/qtAPvl8WAsHlHhD7zIovMrxGw+blS7lE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=etkIlKVUBmVZuoYbOh9ZCbztqxX9idA1lQYglGf91cnIuE3lxXOmnRnLTeaBIT3kd
	 YllZkLOQUUy1G3NzLCR8qdeZ5NFLPZWSYvjw5s27/fFc6kpYm1o38Rr4+uW7vQdL7G
	 4lXXzWtGgBNjqbmFr0S/pw7l+MVqk7hqd0+DjhHYQg91efNHO06T3ycJE7wUkSFusv
	 mmSCQTzQxxiz229tU9TXjnDInddi7dBH04cQfLNW6x+HJsxid9Oks2prVqDR9cg7vH
	 faMwEnJfdoJOZlkacTlhX4uhbYkTTmga6O9gk3wyas96Aj0VIJBpK+EKYQ8x16QMGr
	 uImtBy2xrJrGA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id A04E63AAA0CC;
	Mon, 21 Dec 2026 05:33:17 +0000 (UTC)
Subject: Re: [GIT PULL 02/21 for v7.5] kernel signal
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-kernel-7.5-rc1.signal-14f1ba743464@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-kernel-7.5-rc1.signal-14f1ba743464@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-kernel-7.5-rc1.signal-14f1ba743464@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/kernel-7.5-rc1.signal
X-PR-Tracked-Commit-Id: 7dfd6579f17ff0cc37abc0b773bd85835c6116a8
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: dcbadcd397792c78f82593d3d9bfa055833c8a44
Message-Id: <179783119651.3581709.3111424918648356175.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:16 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:46 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/kernel-7.5-rc1.signal

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/dcbadcd397792c78f82593d3d9bfa055833c8a44

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831217;
	b=lqaqgC3CyYyItsWvxEeiYQgVyDhtKVN1LnNyPcNByRF3Uy8HZWkPDkBBc6ereCxry5iS
	 28Z5iYP63GoiK3Dlzin37tFU/CT80v6haWAv493Q3NZ5b90kQIjnNBPbDAjNgESbe98tt
	 9Au7f12xEDH0EH9mjX+aqjfPxjgJ0iz+mkTgQ+azjd5g52lSC2IoBx9y5zggxBF/OxczH
	 wdXfWOu9FKllMYWyq75mjhx4Qf3bXnKJShJfmeF5jxOkmqAsjp5W6xmydwzQPLg/fcYtL
	 lhGald4j+4hIKGkAD7zzhXHqVq6P7LyoDZHXwyos9ZzwzqQnRCX3xZB4k57iAlAOeIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831217;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=qUU6ZnCfh6I+l2KdBfKy5CPTPOpv6wDz5iNNhqNbPQA=;
	b=sr9dhxkov3X77s1pF21tepdFFufKL5Mkmrdr83ZwwmvHSkpJAzyTjC7XQ3HKjNaMntej
	 2CKKiSz52p3EBUAWlhb80OXmqvMabMWG6kzLJJB9aZO51atmoWQUIQcJ9ogXa18iynvK1
	 BymtLaBzpx59Af45c1OZYqH36r5fAi88SlPgI3+0NfzuC8dF1k98SDvKR2uNne/7Gh25s
	 MZa7zLJOQGc7S+uAS9kkvdSWk5XGjPRSuiX0gGHaXmtDyPl2QPsNMPPrk0p1pwNP5rKPm
	 kb5AyIL+ep4lwv4/NeBtt3+P2nKHX4YDxnBcARMH710MkV6R48dZFyBXupUbp9J54hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWucvZrZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E7F606A69C;
	Mon, 21 Dec 2026 05:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWucvZrZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 476D41F000DC;
	Mon, 21 Dec 2026 05:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831217;
	bh=qUU6ZnCfh6I+l2KdBfKy5CPTPOpv6wDz5iNNhqNbPQA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=eWucvZrZjMAYtwSNvJkQJPfubLkf/UDiIoVzAnImc8gjuEmJnIskGmr+fpdZYklvd
	 XMFwP/kRS7IjZEewGg8ZsU6VC7bXJBolWPyvtGvXzfgx/M4iXANYIZPhCUc3Wfo7YY
	 nukEYBL+hK56yVvmICIwSl/qDa9UNlMe+e/whDqeTTlSQmOIsE2TfJkWLOZjJtiSx8
	 htIU3IpfOqvDgXB+7vEehF7Y8fm7WX/Mmfrw/KMI4YZJGYACVnt0VzgaH7lVeecoAk
	 W3wplCYIeE4cVndMkBM+fOLu0Tx74MdD0sbNYuGU2pBsg5IsDF3oV0bWe4VziWhMrS
	 KfqeJrVnb8/wg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 337E73AAA0CD;
	Mon, 21 Dec 2026 05:33:37 +0000 (UTC)
Subject: Re: [GIT PULL 11/21 for v7.5] vfs lookup
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.lookup-c86d7bb453e7@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.lookup-c86d7bb453e7@brauner>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.lookup-c86d7bb453e7@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.lookup
X-PR-Tracked-Commit-Id: c12cdbbd335a9522dd4956f766dfe66d152ba652
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4d9ad90f404f91bf52b8d398c006f6f6bfc136a9
Message-Id: <179783121616.3589283.626854013099917345.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:36 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:55 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.lookup

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4d9ad90f404f91bf52b8d398c006f6f6bfc136a9

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

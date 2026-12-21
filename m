Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831225;
	b=yOH+2SAgCwl8VTgNbH6umDE4eCkDSHhiJDurJVjdttZ8ZqIihMQRnDN4owxEYJSeua5h
	 u4GrHau9+46wpcoxt/p7Zy4/58/rP/wxZKUe58TebKe8NBPJnPinnEw2MFqq85r0no2lP
	 HdmHOTrU7kgnJaSLuvlilwGtnzP0Vr+WwB4eg+WlGT+juQpfvn1kuzE6NHhu3/RwnwJfH
	 hzYGx9wCeDwWESHiVc4xHH/N60p99jhOWajg14Y860bBFvrrm/Zv+FlNgJFAPrgkyvmBe
	 vCR+DM0CWpX1gp9PEwoHM77/KN6AGNYvJdkzJg0BqrIvoYBCswGCT3ZCw89WWB2L1Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831225;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=JXCUOxXtL8z+542r2+3UIoYTOJxDb7MEGavJiCj/Kwg=;
	b=u00hwAmRF9qP1XiWlgY2n/IV5q6tpgd/J5R5Rnt4SYE02L1zK9S6RfjXJuiNbBUQfxKc
	 BGJtmE3H37FDzph+Q4YvQcIQ+UH2nhRJQkVkpk6Hg2bGM1nP3Bl6Bmy3uRQfcXCqVWf4r
	 XRQ8NAoe9brdeRvU4Q794AKrdetgqACYlQnwXBaXJm657Zsg++SFeLhyIVqur5ulBdK6U
	 rPnQ6wdYNIpk0A2PX66QCYwolraVYN0PUXFLVEom1C41Y5zhKzxM4U27gYmGqSi+iFzKH
	 6V7HYA6IQ1jiKRVIO57MNDTyI5uCexz4LSjDLGuP4pRLn0OF6XeSgkPgtbYuEDOfHEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdW5W4X1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE94A606A68A;
	Mon, 21 Dec 2026 05:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdW5W4X1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C82D1F00AEE;
	Mon, 21 Dec 2026 05:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831225;
	bh=JXCUOxXtL8z+542r2+3UIoYTOJxDb7MEGavJiCj/Kwg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=MdW5W4X1R1RyXPZkQpHYD0pZjCuWrAb9enUcJNrfbXFTx77KPicCflPW14ksUaA7s
	 gqrVQ7dtJgiGsEEamo4FvhDlsu6yHztm/x/1oRAhcRUAr8D2WdxrG00133wS7LOMk0
	 bscZQ/Q4Uf1XD4bHpefi/61fwlwfBWnrKFxnQgrg+J1/5QLX6WnSgN5SbrrfN5xFDb
	 222Fb6VYo9D3YqwASYY0peUh1UZIpPz3Ms144aqJhsfn0DaASSMoUHs1XCsEF3PXk7
	 5Q6dBvV6qx5WuQpVYeBrj/onofET1IcydTB2lcafoc0HuU/VI4EiFSXGN+LjanJxQJ
	 Pe/7yvgBNAFrQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A493AAA0CC;
	Mon, 21 Dec 2026 05:33:45 +0000 (UTC)
Subject: Re: [GIT PULL 20/21 for v7.5] vfs usercopy
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.usercopy-a0282fd64bf8@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.usercopy-a0282fd64bf8@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.usercopy-a0282fd64bf8@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.usercopy
X-PR-Tracked-Commit-Id: 77410b840ffee99ed7c0d36e722a655e155a0b99
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2e14db98ae4a46294761b35bd07689dc5467525b
Message-Id: <179783122390.3581709.13506608579193912870.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:43 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:19:04 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.usercopy

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2e14db98ae4a46294761b35bd07689dc5467525b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831217;
	b=m66SToZviNz2LKhtAIGE7a9c0p5aFlads8ZReWnhY+f4BBOTlCEoYfXymmnAAFzpnXR1
	 yWXf4sLHtmXAhY2OBAOd5w2R9Vg5i5cgXxUgjs+CEoEnRG8yCFKt5kbySjtUGS6JhYnyL
	 AQHW1MRNCB3tmi7U2jsQQf9g5EjVGPWjH0tDgvjf3KwvfvBgpHD9tUCGtPi3CiZrjnULm
	 p0eJMwMgU5Q1Wrrkz4aSvS3EVBCaIoff5ipeCwO+c1gJHKvEexLU0refp87WSFo4YoPcA
	 EQu7a2/Xg11i6jigfKeJblebCVNidVYM6DFlAHyycdpbx/CPu3cJgfS8SrZUigYUMrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831217;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=i/vVsPQ0UScc+v4sua53J723YCV49BHZfkwpEXaR9d4=;
	b=hsX/iK1axfbAuecJ18IfXdGF3Sqw0qekpDaxm8GNSTBaQpBmDWlm7vlxkBjsk011Igxl
	 qKtINBhjQEOXwjmFy0b68H8C5jO1AVz3BHmQjnmbvSw+Y0GHx21N2KbLT5vHc1Z+W9Dxr
	 6Oh+xolbNJjVblENMFDp7yntEoeDCcafr82r7s14YGZf6VITOWIJLLWxaALyrxzo8eCwd
	 HzhnbXOV7UH10ykl2IIQ/yIRox6aSQUpCXvl8FSm09Qe27JkoRz+RYGhcnt1pquWkcQsB
	 UYSTyH32ID2wsJOq1+CiqcCUnAi0teckJxd90A5xSrCqH9QOGG8qPmpSKsPgYM7lWzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i3/PuQzh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609AA606A6AE;
	Mon, 21 Dec 2026 05:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3/PuQzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E8BB1F000D9;
	Mon, 21 Dec 2026 05:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831217;
	bh=i/vVsPQ0UScc+v4sua53J723YCV49BHZfkwpEXaR9d4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=i3/PuQzhK0vJu+SDMNQDXsJyyiXHUcWyoZnx1x6m3JNCN4qaShcFomHW0V9ihLOcl
	 Wec9C9hPGUK7LelzlTfwjtgALrmqE4ShHdstbMfaLhfElVRvOKSUPJMnX+nLO+fzTw
	 W8JuKH7S4gSF2mjtPwpNNC88wzF4QPaowJSiu3DYeJ6XFBbwNcWx+0LMF9z7sv45zl
	 KHqoD49Cs2qNZOgOQDHXvuEoax6/JyEav9DS3zFjVCUAzCkjRz9x8AsH+ktMtMWGqV
	 sfc1QtMPfyxySibtmPGsUBzsWJ8gsUs82XnOgDmwF4/dNgToG3TLBibsG5amBUfGbp
	 UYvqpViV8EHvA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B2E3AAA0CC;
	Mon, 21 Dec 2026 05:33:37 +0000 (UTC)
Subject: Re: [GIT PULL 10/21 for v7.5] vfs kernfs
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.kernfs-02b73c52c2cb@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.kernfs-02b73c52c2cb@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.kernfs-02b73c52c2cb@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.kernfs
X-PR-Tracked-Commit-Id: 2f5e58eb7d938f54cecabd1be533da0fe4a7bab9
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a6fd1b0d5ea3ce3a21998e42ddeb0886d6f939f0
Message-Id: <179783121609.3581709.5451957795690639146.pr-tracker-bot@kernel.org>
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

The pull request you sent on Fri, 18 Dec 2026 18:18:54 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.kernfs

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a6fd1b0d5ea3ce3a21998e42ddeb0886d6f939f0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

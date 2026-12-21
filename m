Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831215;
	b=D2ZXfgeD81A+VjMOAVyk5Iv6CSa1SuCeDiAlGcr4sa++TRzowohU8Y27XqU15qXYgUGO
	 D7h6bKvhglNDuGder3R1RP8lcCvsXzwUwLhXrKw4lSuIJBsvm7CzWr5GHV6eM51uuxN8K
	 75bEd6lQU+tWjAoQ5MKnIZY9VsNLCzxs15UijdJ+9tzGPJMPaDAsCOkFV4iSvyTwPDEsW
	 lhjIrZkGQvyKcjtL1h//LWWRFHwNUVmfALDiVVlJ21n6uaTOIFmohkf40LlaX3Q+7UZWz
	 rsA/r6+b4eEWwoHpl3dh4xKSlmRRoU/haNW5nIr2xZRF5tKW8hVF6001f24Nqi6IReg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831215;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=y17QCKmEXky9gCnbShRqueHJB8yKtmtuSjfsBPHLpEQ=;
	b=F5fvgrOpDTEcxRsEh4sN3dGjHX3oZSKg8caz0ENO8tBuXvgzavQUfNureS4WIpD+MFo1
	 svQilVprFEDQ7QqSwSZJB8a46LLZPWNh9/vVBdfSZVdzEDsFptJ2nRzsOy1k4hmd9dDaj
	 D6O1vNQeUghsErkG0lYqDwWpgI7r7xg3mcTzkmn32wjbg+ob4NHNyxmmDUMOY9voNpY55
	 EcZcozwqFbIbGOudrJAU1elGuXbcfKPsytLT5+PKC49m3CDkm07dkpryY7agTRyXKk7Fv
	 et8KkdyXaB0nIUCG9BWOwHPZ+rzGCWDnVdi/zDA9BfYPnr2IEKUcbpR72wXNQJHa4Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiekZR9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53C4606A690;
	Mon, 21 Dec 2026 05:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiekZR9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DC4D1F008B4;
	Mon, 21 Dec 2026 05:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831215;
	bh=y17QCKmEXky9gCnbShRqueHJB8yKtmtuSjfsBPHLpEQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=YiekZR9tk4KGRBEglwVEyQ5D0OsiN4N/EWkWg9UF0UPT8nOel0COogjLLr57Jt2Bw
	 UwxJM1R8vZgzzi1fHEUM9sufAUDN8AT7VmX6KNHsHjbsgcbW26XUfW3SeFrMaQK17d
	 bkQhLX+wFfReE86py7y/Pn1ucWOM5iI8+M+EpjGlRmw7Gocnug0ySaKKW2URhbFy4K
	 lUNBCYKrQWDpCnhSGjCCIdSkfMk9nUsag3JyikpxTQCmxjXtxFyQ2RvEMQgthu3FBf
	 7bUrf0HB6L6rjlE1TcaTKmRn2TF/F8+ZYVji5Z0cel+Gdjqu4fOwTPTOAgvD9v60+8
	 G020tTzOffN6A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32AB43AAA0CC;
	Mon, 21 Dec 2026 05:33:35 +0000 (UTC)
Subject: Re: [GIT PULL 13/21 for v7.5] vfs mount
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.mount-3f153297d017@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.mount-3f153297d017@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.mount-3f153297d017@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.mount
X-PR-Tracked-Commit-Id: b309d33ec57dd598b952e8a80e55d0e1b279b856
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c5e4e52325298a1ddcc2a39d39a74a2173fc593d
Message-Id: <179783121385.3581709.5776206195818147096.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:33 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:57 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.mount

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c5e4e52325298a1ddcc2a39d39a74a2173fc593d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

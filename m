Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831227;
	b=c3E3Dvk7nNcQFEAO6fiHafy3szruIpZ94z//yRHOeRwlqdEkpPJ5mKo/JWkZtE31W3f3
	 pGAt6ih1Ng14sF1MI7+FmweQ/0sHEMTHWAixdhXVLlFtQrtUSxk+/sBTSBb8z7VkrWiuC
	 L7xIhTpePC82pHshWY7DCL1cDQLN8hhtbVnoeewclpHHowYLIYPfGOcwFts/0tP7VGH3s
	 uOR+LVgjUEbkGJ+Z7dFuSe/2Ar66oBpKbNMym0cwSn5yyHq1Jl3cMrqdFMiy9yJePvpcu
	 4J37GGk83doib/8me8AgkXRMnAgS0zivxF3PTbEIQo+qLPcmAriWtJBLCZ8etAotC1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831227;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=H4jrAEufoleZr8YF1hyiVVP7kxU9q+xmnE0tkc4XhGg=;
	b=l+MnoN8KVQlEbmJQt8yt1IU06pW9Jg4lHSso9kXfNRGz8W6lhdecp3Zkx15JXscunpN7
	 41fVJCG1F1bhh+4VgAN3xkZLbP0ybACoHTYfNVi7mWyQ2k/wm5wL4PRRCM2tvFBsDAHxu
	 inwC5wUjGUHjJRyNn0zNh1Y67KuxXr8X02DJjWF8AU9ZMHF1Z4NvgUkTMxc4AyUVIQOQG
	 Z7Nx3XA21FqZzl6Zktl0wDLuIxYZdgGw2WinfKj9gBoXAZ1UI/eqBkl6bMujj3OG7hygc
	 EHAjCP5OzEMPywBEuu3HRtbeZh60UdYQB7vHauRoFJFIozgWNpO2y1Q5QdotZ/YUYRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihi7eXQl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9ECC606A6AA;
	Mon, 21 Dec 2026 05:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihi7eXQl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63831F00AF2;
	Mon, 21 Dec 2026 05:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831227;
	bh=H4jrAEufoleZr8YF1hyiVVP7kxU9q+xmnE0tkc4XhGg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ihi7eXQlSWxdIwPcI2KCNwtNf9jfwTNDt//axsWMBSR5ms2/3ngYkxv1gQ0XnimZ6
	 klzKt/k3fn0jkBL6EeeekfNDEtck+6047AxyxAueS8wvRBT8IVHzrgnds3bXLUuZDA
	 etsJtEuq50aO2pjqYi12lclr07E8ZOhxjSRy3wBCgT5KP2UjigxJqwP34/TaLRhsbH
	 HUqKyK+LuYBHk96hV1vTgi0OCwz+s+21JpXfHt28ls/20Gf6zAvPDjBG6TLj4or/U8
	 8mrjEzCrRX1LRzehm4L38ttdvAqj8DPGZash+TbX7BQOTuRwrRMxvzrGgrnO0g1PCj
	 jrrnCAiUW3mWg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB213AAA0CC;
	Mon, 21 Dec 2026 05:33:47 +0000 (UTC)
Subject: Re: [GIT PULL 18/21 for v7.5] vfs readdir
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.readdir-7bc87ad4375b@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.readdir-7bc87ad4375b@brauner>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.readdir-7bc87ad4375b@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.readdir
X-PR-Tracked-Commit-Id: 8f2877c176c820eaba81f693dec6a3f82281b735
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ea45553c0321f18bd2a55cc85309b0eb4c631778
Message-Id: <179783122616.3589283.14347583991199254356.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:46 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:19:02 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.readdir

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ea45553c0321f18bd2a55cc85309b0eb4c631778

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

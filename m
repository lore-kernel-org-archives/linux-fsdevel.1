Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553607;
	b=Laqgr3lVhvOi3zdaydnyAHsVw56ahH84RyxZc7q7GfGxtGH2OFsrTcX8rS3Vk4DH7gnx
	 UdL4psP3FiURybyjp62b+oN09nCc7vCewRBciEA519GFk/V0GKk19FsotX7EAsqrJdjSa
	 TuNbca3bhNL0EMehlKjnzEuKZOeMsw56V2U09Gtz7zRvF2bSaYRLZ52POvakEvoTAisw6
	 IHHptFaOsTQbixGOcWzxoF2KPqMzEeSkjpIetvcq3pgax9ukpHiY9uCH1rrQErJ5iSpEE
	 IyXbjPM/b86xGvHJnsHP/PpUW7DwzIWMv4GZRJc8w+rtumoVGdhNqXs702XMgWrYdvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553607;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ZBqpANK00TjvJu9VGQSK9rxj9d3LWIyubGyUVO0ajyU=;
	b=EFRKW/qkUcHGVmdlQDTHH+Lt2IhnPkEDC8umDA5z0LsInAuXvteMKJLCK39p3C94zgMo
	 9snKQxPIFFogj+9BglnA0hsBRKH7OUR4qFqQlXrGMXlZWXxOEydVLjMMeGGs6XiPETLfY
	 NzRo7b0QfN09x2x2mR0mQYAR3H4uEIMx9V/6IoslArB2T4Xf5Je+h7/UGZoZ8aYkFqHaz
	 PPDM74SjX1L24N4pQK7MkdSB0vcz6IdrHFEJf+S8TKH/zf3cW+qRj+aDOO5vN4j1d2OBB
	 yL8/tTu62BO1dLDlbvBuiipepOj5yYRgzFDhpxH4IOsIHDUcylGZ/0jT5O8rwBdTYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aWaIF/gm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9280606A31D;
	Fri, 18 Dec 2026 00:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWaIF/gm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B61B71F000D9;
	Fri, 18 Dec 2026 00:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553607;
	bh=ZBqpANK00TjvJu9VGQSK9rxj9d3LWIyubGyUVO0ajyU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=aWaIF/gmw2zso+AOolr477ufzNHTRANMHeZ4Zr/WcIzZlRwlUO4VW7jgdVQBfZmlb
	 EEWDcNlt177cX0ZDvNZnYv5Ys9DQSh0aoYYTuDgNigSb5qvSj2BmoFSLnTz7BKNTlF
	 QxG8QQzswWEC0W/46vpTlyJJ56fY4Q8Ks0LH/2XRPBS04EnwDtkEo32NOoZmUaCWE1
	 QZ/lUbVXjtYGLdyXTGOuZcQf8YzkvMJJgUF2CfiuXZfomBIGkQf4Pw5WLXOzg665J1
	 ZUtXiBZ+IJEdAa3Z5/qkIQ3ektU3vphaej8bVMWF+viZf2+ry4iPemX+JNlCZ9fXMx
	 Eei8wRxY3jhcw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACE2A380823D;
	Fri, 18 Dec 2026 00:26:47 +0000 (UTC)
Subject: Re: [GIT PULL for v7.4] vfs fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261217-vfs-7.4-rc8.fixes-759602a3272b@brauner>
References: <20261217-vfs-7.4-rc8.fixes-759602a3272b@brauner>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261217-vfs-7.4-rc8.fixes-759602a3272b@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.4-rc8.fixes
X-PR-Tracked-Commit-Id: 24f91aae050e10d3744a75bb3c93d357dd54f44e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d0d767939b4e8d581e6f4947b8b223282b99b8b1
Message-Id: <179755360620.804637.18217204425574077333.pr-tracker-bot@kernel.org>
Date: Fri, 18 Dec 2026 00:26:46 +0000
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

The pull request you sent on Thu, 17 Dec 2026 23:06:40 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.4-rc8.fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d0d767939b4e8d581e6f4947b8b223282b99b8b1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831209;
	b=hBsTRGzdYhqMmkF7HLAp4Qz7LcJH6Dip4viOKpy09zdiHPVAx0EQllbFjL7qby+VGsXp
	 bhytFMw9HhkUn8lThsA6C+8EhHGy1UBYHi9OQvEIjZuYcbgGsyz4VFyoofDuQGKKZAl58
	 /J1xrRcgsh4k150ODsg+THFWPzIy9ebJSKqgJtE8EQzwSphBDTVa7RHPKjdPB6oCyBW2b
	 9V4QaLjKyRB/eUFLH1fmsvTwXJ8szCz4dClYGz+gzNv5FEmSWziEWWvO5Zyg1VMg12TRU
	 /3GUoYV3DDPvwv9Dl2t85xE+egaMm7x38d1JfWH7dt7yVXFC21axT8VWqDZOa75bFfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831209;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=s/TteWRml5dWLyvYU8tLFn/YKEERmQ9RqvHTUUT9fCg=;
	b=AySv9VjLg9udw4rjlH/TeviE7jXDS7SK+CEnpozqHR6+fPIGxeCfnh9PT0lFij3xysRs
	 4fjiPZxCP2Y1r7qE+zGz91Pegkw32ymcDNrERiDLAL0bRlpJxgfFG/3F8AESlSVKWE02K
	 gR4H813Sgp/04w0ipPH1zqNZlzhPqmh//2t3XK4QjILHaoYAqKcA4SrYOU1WrcSQmquxd
	 JH0llrW3RutDZ4hqIS4zpaDFeoIl/k3G8j52s5UTq/jKyn92PgmpkWpkMeEXICxj5Z/Ya
	 dAYbuEHAsjStNJ+/Zi5cKpdW1/UY90NaW9yBJPP4Ip3m8XZtpURFkGf5ao3zxGrPfhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csCu65fb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC10606A68B;
	Mon, 21 Dec 2026 05:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csCu65fb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B1B1F000E8;
	Mon, 21 Dec 2026 05:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831208;
	bh=s/TteWRml5dWLyvYU8tLFn/YKEERmQ9RqvHTUUT9fCg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=csCu65fbddfvgtboFgKpO0BklSfSD3EM9R6zBXrDnECVo8tMw4NLUP611VviRjKFQ
	 ritWBJ25me0afdhNM9amJOpwJO+hQMvt5jzsVagq+OGC9QcALrBDDMdD41NpFgZZEz
	 oGnigQpO0wuJgLuZkEHjF3HIUgkqufjcsW0bGOfKuf8u32lEPX8pmVxFBn46iCwxeJ
	 XuovgaLCp2MehYzilmsz+gORyevaiOYHJH5zB30bhR1aK+z4oV1AdPWjkM2itJFQ3n
	 YDl4Rrv5bw0W62qstanES1ygIKjf1wx+zvK/ncSCukaW7Dz3WcfuXtFnpGdH8E8BMA
	 q+dgs24wPv1lQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 9D9883AAA0CC;
	Mon, 21 Dec 2026 05:33:28 +0000 (UTC)
Subject: Re: [GIT PULL 08/21 for v7.5] vfs file
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.file-72db3c9042e4@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.file-72db3c9042e4@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.file-72db3c9042e4@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.file
X-PR-Tracked-Commit-Id: a40de5f736eedf335823468b66a9ea1ffdbac164
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a288a6f1f1f05170b870c4ab3772ac5947f97f8c
Message-Id: <179783120735.3581709.9694448235884694536.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:27 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:52 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.file

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a288a6f1f1f05170b870c4ab3772ac5947f97f8c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

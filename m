Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831206;
	b=3D8KaWnaKBg9T+q5/Uv3qx57jjfzS6VpQmK0IzLCHZvquxY5v0Xl70cyt777YXUu3Gtv
	 W+GZWlorW4l+bJNZVDVWAS24vxtmgUyAcDsoS58sYsq9877dnxXf8v2PksBu0v0FAzvni
	 0NT4W/5CATWlAS058lH7JZwr4OBlwIxDlVZLiXdZPeWc3WQ1hocAG0JmzLfarAeOVg7at
	 ye/IopzcjHp2xwSEjT3pxrb92LcC1n0xZsP0s0+keaLOVgPQo1mNwoKNx5X6zmjfLLgLi
	 r7T0V+nbbmF4m4SFamfKl4VWOS/e+gSc/YDlC7GPvg4euQTxKLDrMiTO7sGdObHlDdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831206;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=9dwmCbtIO6L6ACFmPBWXOUsTjrcmtDrWXWp6x8lmFeY=;
	b=WFXk7lvMn4l3NZjGVZf4hEu0L9v10VqSp/g4Be20KT/Rti6zN010+AZFnF4Jg2HsDpBF
	 TVeGqcIBNHRZzdiEMXMhrhz80cPnWD9Bi9vk9feu3sSVuDlcaxrC6llkk/yNpS8DWKUJO
	 lvO1ZFbZkCgaA9FznWJR+jGgltC1Tk41Ad0get4pq3L3hyMYZczPcBqMe2p/YBQ7kqn2r
	 WCzfPehrvuH5N0yvzTpX1/c1rCDsOFa7uUB7J/meSx6ELcx1Hn+qCCpZZGp73p9IaJDU2
	 4L4JV9niYMHw5tglJOYoc/6KQfuC+9Q5heYPXji3mGodJp9mDkFXzIfsFxDvEccOAGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AE8jwdK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA5B606A685;
	Mon, 21 Dec 2026 05:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AE8jwdK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79B431F000DD;
	Mon, 21 Dec 2026 05:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831206;
	bh=9dwmCbtIO6L6ACFmPBWXOUsTjrcmtDrWXWp6x8lmFeY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=AE8jwdK1a5wyoPI0t1S0nuV06qzXF4Z/FdVkrMImRh3KIbSAyCLlzXi2fcDTt13YG
	 HohjbgeyKdpyA0kDNkl2SVGNaW8S2oRQFTPbALr0qsa9wO4eT4fRCotj99AXrjPjnQ
	 HJNgGwJgB4BVyoZLnTMyZSyEp+NvXMgxV2S5GH8wGxxdOs7JC+/Uz8LYHoz5lV9FtM
	 LfuxaiHaqqxZLavT0K/3UkN06vegmeMj3arYwObx7bKHZZnE3PkQEc4gijnxgM0N6c
	 yXCA4sGB4M5RlUOpAPR2xTvk/Pg5yXzeVqrow04XoG4x8eJoTaEx8Oy35gAK0DbW8z
	 ok4UufPgnCFhg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC9E3AAA0CC;
	Mon, 21 Dec 2026 05:33:26 +0000 (UTC)
Subject: Re: [GIT PULL 04/21 for v7.5] vfs cred
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.cred-0a0918b6f164@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.cred-0a0918b6f164@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.cred-0a0918b6f164@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.cred
X-PR-Tracked-Commit-Id: 89231bc14ee8bb07c3ee38e3267ee46183868654
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0d3d5e0193d8639013f05de37a805eb4ae4723cd
Message-Id: <179783120511.3581709.17906146197707463899.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:25 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:48 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.cred

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0d3d5e0193d8639013f05de37a805eb4ae4723cd

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

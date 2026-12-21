Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831196;
	b=PQPkayliuoLkY1s1aLNC8xrrzeNXUjwQct9RjSDkmCCcbxu1nEsjljArbcZtKwDesq6/
	 +L1NcuhW9lcGIyqwLoY9mcm4HUNN1Q1x6y5FyF42DNk5A97MglaJfmu51R88V8xUJ/7Me
	 1P5p2Vv6V/jAwEAgWD7kqknDsj/D8XM5qwHKDd//RNN5KMd21wtgG+SKLJ01o9ZGVIJpA
	 FNM5FcFJuJCMtQgfz6Q42mu7bz3QXi3OSKgeewwVEeJbXCAQdhI8pvtGALiyKvaJ4uXZ6
	 f6W2ePPYLHLdnybh2jdvO4Rat9SU6CQsHD2MMfG9qc/EIdcd1BDhs90B5aRUHwb/agQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831196;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=YM2wJc3g1tEV76aY4QUYuBEzgEEG/m9z1S2tU6jwhf4=;
	b=RrRoesoqzUkvPOy4kWcu/pq/HpubCNXoMR8U1GjL3u0m+HSvjEaKxdHLIJipU2qL4Yvo
	 7LRH/7Ms2FtWvFop36ezoru2xnuhZbeK6KJy1GlQNHPwdfR1ksbjnKgkyYQuVbRNOfeAj
	 5JM7DG7oQD7NS72f04TumK67U0a/bjggfzNILVuKky3Bg80kn6aYeykZ06ELR1omza+/+
	 mFseFrEsdjqoupqx/HRYdkB9VzFTDwX4FFDN5MsDbpnJPpE5qVaGxpXSfefpxiptIjXu/
	 60Q6om+diIV2Qx5UsZctNn7ZiRm0DTX40TnjjPVJatjHF8Ty/+oyxP5/N0FCHGTrlLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgQeCiPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B76606A335;
	Mon, 21 Dec 2026 05:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgQeCiPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0D9A1F000D9;
	Mon, 21 Dec 2026 05:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831195;
	bh=YM2wJc3g1tEV76aY4QUYuBEzgEEG/m9z1S2tU6jwhf4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=lgQeCiPwLfzOhZe4e/5erhrcA+A014UH7FYAmh0dlpeVm5226Q2lI+CW9GZBc0z6p
	 DygiZG1qM+ss6EUmpYZL1Bo8z/Kj22LKYW5TkPTRO7GWrTYBr2MUgHexeQywcngURD
	 qNOv11G2TUqSFjn/KOu/cTft7D6d+XGfUMGoTmtJvFkdd53App2RcIgs2zqVZ8VesO
	 ZtTQEWfNssaA97btqUX8fK7YGQKxmsv8/7eCbSuqzTiSp2Oj4p1sL9w4s45nndAVno
	 9pMuaBqDl6zANnwFv7M/k1HfkQcPrSLQid0TKKVRTD9oyc9UpI8+LB5b1Tcd+cNuKg
	 M5uETJjd0bEeA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id C69E43AAA0CC;
	Mon, 21 Dec 2026 05:33:15 +0000 (UTC)
Subject: Re: [GIT PULL 03/21 for v7.5] namespace misc
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-namespace-7.5-rc1.misc-c6205c208e39@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-namespace-7.5-rc1.misc-c6205c208e39@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-namespace-7.5-rc1.misc-c6205c208e39@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/namespace-7.5-rc1.misc
X-PR-Tracked-Commit-Id: 71acf119bbd75be2c0a92c329c893d435c3668eb
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ff046c98e51e21134d4f665db9ac455a1492d9a2
Message-Id: <179783119474.3581709.457515775783212821.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:14 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:47 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/namespace-7.5-rc1.misc

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ff046c98e51e21134d4f665db9ac455a1492d9a2

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

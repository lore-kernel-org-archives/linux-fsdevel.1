Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831199;
	b=CO6H2L2PaE0gk337sh4+2nom82Ftb8+b1/CeBEVVPlLYswmLlH6TtVznouWXw5yk8j5y
	 NXGKIwhePocvHY5OIryBjP5wDBZ1W95MPniAPZa+aD4sQPiriESufSy12NKGFHm6Me0qA
	 H9zFavoUB1WWnP87jCfbYPNDT+m/9jHkLJsYDSxLjQfGTWUxlSncC4Nylfq+9Z/AGhDye
	 TWzlmhoSoUTmqBdhR8MHc0bhObVOxnoOUJa4EyUuTGUtS1Rkp+eHMvAWQLRgI8Ebj1SwF
	 3TBj77ZPT14ATDG+ad1w2N7ap/OvPsnxFhybYCd2puMuUX5F4SM/JrpCMGmeEh/c4zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831199;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=V8Bjp0zIlFHAQvw3mfQLc0QSU6kEPmuiwIsiX7Gz8l4=;
	b=N0Ct+k1Lp+8hzScGEmlLDxWwsPKVM5KYL99zvRHEmDJ94lfKxyBfIL3f6e4MuAMClaMo
	 2PPn1HtERlP+v/V9tybcBar3ZBZ3eZyiEjcawpyUxtLUhl4t3GuwwOchQctK24+fzf/a+
	 w+dKSVuuuNHMJlLr151r5ClxZ+12Qd4aRzCCzf8+btzYNmuhSVv/6dozieqxE0+zccgqz
	 lRlQgXG2qb2py6uZNuGZLY52QzhH2ZX/wtfKKF2CsSBfFygI778LBanFJIQ8PY3mArNiX
	 spNNMOAHyuQAqsBvlABc09uH9XRIbU4c7HRwUuq6O3u/ZMBPhq5TptqMztbmDhJK66w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YS8/vdem";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA7C606A689;
	Mon, 21 Dec 2026 05:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS8/vdem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79301F00AEA;
	Mon, 21 Dec 2026 05:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831199;
	bh=V8Bjp0zIlFHAQvw3mfQLc0QSU6kEPmuiwIsiX7Gz8l4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=YS8/vdemFHtsczMbXO71j+ohAe2nKeqttge5GdmrSrDhKqnYOWl4IvIQ4wiJHOJMd
	 Qiar8K7WbhXDtlRVaweFTK/nzlWHGZbESyhc3mja1GYoiPwM5mcMOSeEDFZ4PDpczD
	 Qz9C5g0XUIeJ+bqQLtAzg/MfxEeR5+Sc4m2q7f2BFOty8MYq6WJILl/pBbRoM90B/D
	 +yav39A5R0sWTEA1ghfHlqLBmuuyizjU7G5YeEHk9ia8AT6ZQsqh0d8ugZ1yQnANH0
	 CRvQnDS5REDMEnkpVthx0GZbmk/gM7n2KWkMETSzEFCvzVg2WEga8uZS18mBulF1CF
	 5A7H7mA5aU3wQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACCCC3AAA0CC;
	Mon, 21 Dec 2026 05:33:19 +0000 (UTC)
Subject: Re: [GIT PULL 05/21 for v7.5] vfs directory
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.directory-61b716f14e19@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.directory-61b716f14e19@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.directory-61b716f14e19@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.directory
X-PR-Tracked-Commit-Id: 25a9936f719a3f46ed4de9fce26446c77402958a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c345685141fcf2638b7e14c200d80dd4f24532b1
Message-Id: <179783119855.3581709.2254069371653682280.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:18 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:49 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.directory

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c345685141fcf2638b7e14c200d80dd4f24532b1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

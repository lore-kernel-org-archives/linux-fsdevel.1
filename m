Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831202;
	b=x4WmfMQDZpz2oLbvegahiBJytMDrZ3cfNmLy3vH9DRVSfn4McAUEX0xn8uEB6PxCZOD4
	 l1f2BtFh0AFlmdF2jI+Lxt7NT3fR8OdptvIQqPRZlHdr/+68AJOVNJKlPnPvc3CJUxLll
	 6MCO3F6Sdv60MZHHYKpenkD5OLA4qghCMTWYZFELERGoZvL66spKN2sAf1P6k274ctxXb
	 SzIx/dwj5pZOf3lchtIM45H3VrNBLFLiUE7ohGZVH0x/8TP57Fb5974lTsNuot669XBaa
	 PLUkUuEalWSduaUdB+ADYVrV8cJ02tYJAfU6PIyUxQK3zSlGnlPmHwETeNGuHEW/HAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831202;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=vnovIwNTe9IYbjVINuBb+NwumKIYLIWrQ4HVL80WXzU=;
	b=hFBR0MD8j5Jxkl6GkWQJpw2qT+hgoyDUCs6Vk76Dnl65TSRkIO8Fwcj4H9i+N4+G/W2L
	 UHU2dSCnrBwzXrwJS3uht5bjlkKRA+6woSpD5W57YFgqiSF2KNC15NEGRzRREZz/xQMY3
	 esbdqQ4D6W4oXWAMgzdYxxxVyfyediMHoeOWQEcsDKQer5MHTT6r6jLUr+LJUeIg3h/Ah
	 RouFuMpgdVSlv98ikKF+YyXT5r9VAqDKZ75ohVoXf0I8OBp62s/P0sNL70ueOK2bOGVqJ
	 vzS9tvuE6MVT3tFiNtZpSog9I6JveJEnn9yr7lSXz6twCItXlgu80VOxtmefWrUu6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQ0uUSk9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CFF606A68F;
	Mon, 21 Dec 2026 05:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQ0uUSk9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060701F000DB;
	Mon, 21 Dec 2026 05:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831202;
	bh=vnovIwNTe9IYbjVINuBb+NwumKIYLIWrQ4HVL80WXzU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=YQ0uUSk9Gbk7RAJSemEn/AktpxPzA41iGtJRcQjK+TmqA1F0gLwAybIT1wmWTvIwP
	 RPiJY6CbiyIdhtpHdO+tclfproIfkFFjrQspc+vS2VDQE051LK4fO5US/M0AJrmU4M
	 S4/8w952q5Tf0F9aWKOfKP+RHc4pltVDVkyMZ+1N7jzblNM7gZs2OkAjGRpIDOsEWT
	 Xm6dj07qsbmW+byi9Kje9SQivtOipTnKYJi3N7NqSDh/KzeBz3xqTLbxxa3ExkWIYj
	 x4VXCIInW4jjRms9kuL2baFRprIn2S6ghZEv4nJhRv2WOMFyjmafjKOPuLvHLOUgaA
	 iQFK3pJgHCQ3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CCF3AAA0CC;
	Mon, 21 Dec 2026 05:33:21 +0000 (UTC)
Subject: Re: [GIT PULL 06/21 for v7.5] vfs ecryptfs
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.ecryptfs-f17ed795ca73@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.ecryptfs-f17ed795ca73@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.ecryptfs-f17ed795ca73@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.ecryptfs
X-PR-Tracked-Commit-Id: 617629a273869c8a7f3d786361bff59c4a600c74
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4eb5e786c3129128d256c93f7b209482b7900f8c
Message-Id: <179783120060.3581709.14952238181375885064.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:20 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:50 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.ecryptfs

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4eb5e786c3129128d256c93f7b209482b7900f8c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831223;
	b=zNJ0J4IRWe+PWbTzJTYhY+Y8FZffZyZYqAcnKYHtu5HBkI7L2yB+j8oOYuQwoSUbqop0
	 2jd83Yc0xfqTSv5ocgyxtRtT/CmXgNxhVX/WIVXTQaQPEjgztdhY/EDKue4GO0Un07fPp
	 4BWU/QDi7RmGwk036dMKHy0aeRLOn9LxZ8/y0QgeoQ0/0M2ZTxaKcbtZYU+rrdIRpP8IS
	 Z9Ob67+koO/rJzZJ0/pY+6M990moP4m6Y1KxkjsHbeVZ9Rh365QmuqoesVuslstVvhWFM
	 3O/jgYw7XYj5RFU2Yc8Wv3mRy7ShPOAeVNi2AD0FM26/9Ko0xahOeRb21fkvkdIA63A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831223;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=XcJWYCY5VcOgajye+x/DAbOvLeyG5RGdCnwBm1QdoaA=;
	b=HFqbDZWgvmBtf2zCVKskYfpQGQ32TbEYQLBQVfQBjgwCjNy1RghDeUgGlAGqkmZT6VlC
	 ZFN3D1tSrqNBAVQorwoj7c8Vq2pfgoPw65xza7mq7mIlMUy9yMVgGXPhkdy1f7gY0sxGH
	 OgCcnix+lhM2HiZrHH5MCPWreGOzn02V8P99+4SmS2O3woD2+oNDL7ga+e8M1G0PETjIM
	 Eh1lW1RA8JZTgrtC2LBYiH1tBHXwLBGUOa5B0qgFKQJskOeWRiM60dAztnuKOj2o9Q0ib
	 BENDVoR02EMVMPVBQOcOPfgFkfodxBouBQIEcc13xQfN6sI0u3As3D/0ndhSHnGAaDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ekz91iYC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E837E606A683;
	Mon, 21 Dec 2026 05:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ekz91iYC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1281F00AEE;
	Mon, 21 Dec 2026 05:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831222;
	bh=XcJWYCY5VcOgajye+x/DAbOvLeyG5RGdCnwBm1QdoaA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Ekz91iYCVLlU3XEIe3WwkbMxfqKQK1CSABA1HE7VbJ5yyQUlTI9l0zNjhlAQFvkyl
	 bsEQhz7lh/1pCqiss+jfO6CDNCx7/n9IFajqgHZLRh0yzr21GylPcUkaZHJMV+ZyZx
	 j6AchDu/Cf++kkJXmLxvC6og2TrEKk2hMqpG7yXmLYfbyKjkVI0zhBC7q0EDy5vPsE
	 ITWlFMv/WqLSUEj+C8ETRG+ysGMIpJuUuGFbKBGdTG/yZ2mWM1r57cY5h+KwtxFea/
	 TmvrV4UQ+Xd+14iQk39MWpY8IXjbNXAVp01A0crJC4k9OwJYNzADo+a5EE6NpnLDZW
	 IidmxAXKaULjQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAAB3AAA0CC;
	Mon, 21 Dec 2026 05:33:42 +0000 (UTC)
Subject: Re: [GIT PULL 16/21 for v7.5] vfs pidfd
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.pidfd-65e2e1152631@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.pidfd-65e2e1152631@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.pidfd-65e2e1152631@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.pidfd
X-PR-Tracked-Commit-Id: a510f96a21dde3cea7e6e0cc11e9686654338a48
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2381637bf402cfff78b46dd7c6d01ef6dd4dfb26
Message-Id: <179783122093.3581709.1718235664927984881.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:40 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:19:00 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.pidfd

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2381637bf402cfff78b46dd7c6d01ef6dd4dfb26

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

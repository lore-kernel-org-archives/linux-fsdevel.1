Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831204;
	b=CD7UFzL194f7twW5wDyfxiVLmk4iy2cFQPMwChZXqv2Yg/Fg+VnUk4vkhVGohCp7jo1q
	 K1dYHMxo/p8lF3vbeNLnpWv1rM1Vm0ftQ6DJIu2nNHkSD+eVY7RriRpUq4mylsuRYflLl
	 xuHNwsccATsIpDlZNyFva6UbuE+RvVqkjWsa3qAV8WyKxY6IrXk+PQHXaFQn6fqxu8NK+
	 7knId5sbip6MnFBdk+20Dd2chx0RooIycNHIsvGA6UmozLhwUg1ip5HEuobeFwRawvmBj
	 7pR17HIpcr4Upb+KuKCJOoNd+Y5n86f7tf8xKl21nkPXDswMFUy0bLX66JiuHjTLIWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831204;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=eEVnB4Q3qasuXG00N0N+xG5SFOojppkZoGtSysbG3CY=;
	b=BD7IqOrQ7c3S0UrkqqUVqUC4cfMB2dVmCQ+5RRBgNiV3VOJjolT6fwBglzWeQSCKSAoJ
	 rcwNYpubFnOaCJUuCa0IAKsBm4NNzd4EiQ4pOlgCaPILFDxdI+YRrohNWf6ZFNa3cx52j
	 VBbzntA5GK3JCryCYBhhCdh7dwNVdFStckkYCzXyC0R+jBut/G9hQQGh4RjwkS+VSXEvJ
	 JHD0qZaxxtl3xsgzvKR1S+5gWIVoqMZt757vM35T/mptPRCOOFfEJl9+DjsjIcOEnpwGb
	 AwdjN/c0TBfCKDeqGzKpSAWWLKUbz6lH8R9/DIn8H/1CCwVl2VIKE59SWuBc0b5WTkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk855W2N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87AA606A31A;
	Mon, 21 Dec 2026 05:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk855W2N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB021F000DB;
	Mon, 21 Dec 2026 05:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831204;
	bh=eEVnB4Q3qasuXG00N0N+xG5SFOojppkZoGtSysbG3CY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Bk855W2NSiv2KJ5kgSSj97uDx+cjZt+VMXPIhcs3/ybDE4tDCa8ICRiNHZm7vpx3+
	 6JKj7fZDQL0zFyBpUtA3V/vYOx95lToII4DEcV83AL0pGfUzVDbXdIZ0adKBSVrSfC
	 L0NTj9GdRNrNoCsgWoKY9OOY+Ti8/aA8ttwGUKz8rhZc5Uxcky9AkFFvjYQxrRQu0p
	 EO+xQN8N2wfoxdD0ZF5hZ66L25rrUxlJZjnVqCMNbwbAjaO/sGvGXYoELoURdiSlst
	 V+XH4BByN1iAoKE/RtJWdY9KMqEqKUy1YtAgvxZbcr5w/NwFpayh4s/KXuNqSA0s7j
	 l+gRI3xMWrzog==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B493AAA0CC;
	Mon, 21 Dec 2026 05:33:24 +0000 (UTC)
Subject: Re: [GIT PULL 07/21 for v7.5] vfs fat
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.fat-47e42ec67013@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.fat-47e42ec67013@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.fat-47e42ec67013@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.fat
X-PR-Tracked-Commit-Id: 1a7432002c2c1cc5bcc1e03af1b2f3d28c5992de
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 575c2d6f93cb959315de76a7e8181f834890b71d
Message-Id: <179783120278.3581709.11881429846969351812.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:22 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:51 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.fat

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/575c2d6f93cb959315de76a7e8181f834890b71d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

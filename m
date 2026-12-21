Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831220;
	b=PijU9ERAs8RbsrdY8aBrLa2dvg8MWPo0OkaA/4hVPRkR9d4p1AVEQFSwJCHAiwoG96og
	 YdTxpl/hE8x2jyrkqjrDp4Jw8nhdamIjhwtEK/kWwn9rrqBpeSYCgcMSda/Tjsu0VIWWR
	 KdVSWHrZNQQ8e98pNfvoRj9RIz73+e2SbL5Ji98pBfXj8ELakfCi3auKgaDRB1csfXJ5E
	 Xskq1I2O4u3tVl3xubWTFYT0DxK6Na1WBBN7aKeSVd3EtqIuxsVHxdAVe4zgAbeloZSD2
	 POSJx69ltS6l+yViI0MSfuteTRGOASdYHaMmbiUq9ovB7wnI6Vz75Bh0v7TTSr23j8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831220;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=nDUfMqyTl8+0jylTnl5yNvjc2OF4/vtZWaZ0aYxLRoY=;
	b=WO6lbVemoQbIrVB6Moe43qEhtPlNhL2Z3Me41ZUE3Y8hnGZK5aD37XOIuTcym48kZLTo
	 yFRJgZg3wHHOtYLG2UaWGrAoVJr10xx/b3lC9zlQ0jex/tX4+W9vLrRXAv8cjPHvevjB2
	 ZhgSAy5kVIbacqJXiN5i0mUawLNzCG0UEzPlnFI7LL8uMupUPEnmoVx87umEqPvhCvZSL
	 khqweZ4GicWcVFf9i7aXww8KoqCB4IbONcxhBilJyvV35e7Vst0AkakSwEmU5B40OyFIu
	 vG6UunXz/+ESCAkTBZbYzsjJ96k7cO/SCohNyEjAlZXCyNh24gnX/MRrp/Se5NUsRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6xB9Hsb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62756606A682;
	Mon, 21 Dec 2026 05:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6xB9Hsb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 011AD1F008B4;
	Mon, 21 Dec 2026 05:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831220;
	bh=nDUfMqyTl8+0jylTnl5yNvjc2OF4/vtZWaZ0aYxLRoY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=f6xB9HsbzlOOvB/imvHbsxOPFYOg/dK9vQ/1uZ2onh0piC/Lcbmc+Bv6c650HQm8U
	 iH0GM2bIfbPNDHy1tB7jFmBoaZ3bwGK6rOYLIijqqdehEjtI9NLAaaOZ+4EN7XtjwZ
	 EAgNNiKuSjwgVySl7jrravdSyyGe+Fa5SttkZDwdXkmRewjcFAcFzuRCoZx+4SaRFp
	 qCxsrP+mP/oN1NyMiyAdjK0OOG8Wn9cReNWpJO2Li3AkFoo3j2kV9+4/1p/Jzdfgd4
	 G0hTAW5bcI7mLyF0bghAE+ZL2IWd/m2ZfC+9kCw3qpil3kyceEovuPRqo9snb5e8Zo
	 /rDBHaN5YjW3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CCD3AAA0CD;
	Mon, 21 Dec 2026 05:33:39 +0000 (UTC)
Subject: Re: [GIT PULL 14/21 for v7.5] vfs netfs
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.netfs-47fb4f1e044c@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.netfs-47fb4f1e044c@brauner>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.netfs-47fb4f1e044c@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.netfs
X-PR-Tracked-Commit-Id: 2ff314a784daed2e44223defc5072de98e847809
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e2796942515e8138a34beb2f889984bfc4f7211a
Message-Id: <179783121860.3589283.12264354262872303681.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:38 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:18:58 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.netfs

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e2796942515e8138a34beb2f889984bfc4f7211a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

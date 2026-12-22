Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962827;
	b=JVt2X+L/X4286I+h9+Xt62HuWo837f7CxtDYVBbn9uBnl0Sy3PBuuIFIaOKAtwpWWdEh
	 WxQ3WRDY19zAcn0e3in14eMazOYk0b8cv0to7ZSKDkVEpG8GIZ/C8kwEjPz+FSNc3vVXq
	 mmpuzSdlmS5oGHn+1RkNqYu6MqYS0loXsYu1Mdt6kwSFrXVVXweNtg69drDjAVo/bf6h9
	 G2n43lcfzwxhfdBCxH1KzcUuu0KvgiiYYe17jwTvpzpwb7m58vsEwiTmU0IiMPmn/o63h
	 tv1lju1R2F125NPD4N6pGfe4irQg0sPS6mjvf8GRV/m3JaUBI0dHqnRkMuMX2r5/eGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962827;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=DaTu9ajsRC8ZysG/4aLdZeEz1LB33bVY0m1iuMb4Z04=;
	b=j6sAlnZrvoXzgjjB9k9Rb0ugTvLSiUrXFeeRobTSZaSEC+kgYurF/XExha1zRK2XsrF+
	 l7Ma/apGugutcyw5WGncY6oYV2mHBGkH9hS84jPOQbmhdbDW1u0GaOgUXqDJHb4j5ROKf
	 CLVxTZr2MWYRtx+BlGIzCn8Kdsb2w5PGhtw7f9bTdv6O6CZy/49OVMDeXynGHXB4dz5+m
	 cFaaTjZj+tcSQ0lbXuHcCWtf9Oru6a8609B5/K4KQNR474Y6I408zlyn6gbT0iVhqdfYf
	 xgr3X7PRd4fnTMOCRHDmO3V5ZouIoExbPQLIPeinWWz8m42sl5i2ndozR1ZeV6FIXCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zav0d4sc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628AA606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 18:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zav0d4sc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0891F008B3;
	Tue, 22 Dec 2026 18:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962827;
	bh=DaTu9ajsRC8ZysG/4aLdZeEz1LB33bVY0m1iuMb4Z04=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Zav0d4scbQZIjSpIgqIP0CFVps4oL0V4HotT4yj3i3ktjyyWlds2l1PpvNjlr7g9/
	 EjD1EPsCQXHdcXJF8PlUGFwdQMkHWr65QLqFtoAfOZi3rZeIwuCzAexQFOlMzZ4bB0
	 Qu+J3aOWR/dCWln2pHrqyf69bOfJ6absOlUpKy4UzyoIC961ACGQw6CX6+LOoEceKv
	 Q8xG5SO9GI5RXPPc8bjO0bEjbZ+QEWacQ4CWTFUVquxkPvBeJKt+3Dz2EEf7Cf9ue2
	 ZaiV+s/tjY5TWS1nC/E5U7vzvwbCF84YqxsB7tvMBwz8dpycAatxW3btWtXXRoCmqb
	 lJnn6iZfSM8WA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A283808236;
	Tue, 22 Dec 2026 18:07:07 +0000 (UTC)
Subject: Re: [GIT PULL] orangefs changes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAOg9mSQdtYX_CLsFysnDGY=bjVx813bR_Ks_oLwV2t-uKDgyug@mail.gmail.com>
References: <CAOg9mSQdtYX_CLsFysnDGY=bjVx813bR_Ks_oLwV2t-uKDgyug@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAOg9mSQdtYX_CLsFysnDGY=bjVx813bR_Ks_oLwV2t-uKDgyug@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/hubcap/linux.git tags/for-linus-7.5-ofs1
X-PR-Tracked-Commit-Id: 6d9352b5915438da4e9405c4c29fd570250e03e7
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3bbf49c452c42748433e87c5c13438a6641612b7
Message-Id: <179796282588.1050280.18132959291166381551.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:07:05 +0000
To: Mike Marshall <hubcap@omnibond.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-fsdevel <linux-fsdevel@vger.kernel.org>, Mike Marshall <hubcap@omnibond.com>, devel@lists.orangefs.org
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 15:12:46 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/hubcap/linux.git tags/for-linus-7.5-ofs1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3bbf49c452c42748433e87c5c13438a6641612b7

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

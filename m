Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962824;
	b=KGnnqJdNfnzKLmF8aJB8hs9jwGFtN0d7PXKmhcpV9i15IfsDlHEf6NdFKIZ5GEJ52lD7
	 NnJErrDK3n7diIsuoYh4dRxrsk/FfHbWb5cr9WTvsD02Ei4ilroNEgaIC8SfBmcIO4TQk
	 t4E89lfUwm/0icAXCFMlTMq9eL9Zyk9+ahPAlkVfnOJ/F2TZnDja0fB3Hc9c9bPsv3tP1
	 6+beRjaKLacW5DMbBXgkpHyTglgI/7Fa9aYcJIsJJAaiNwe7u/fMm7f0f25LPp/qZnZdy
	 u26CZmRnV65QK6E+z4hLgnpZ8JUC/rWFxIs5DfWXZ025+rINrcal0M0f13RHsffNsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962824;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=dyzYynpq5CWSES90RxYszdlTgOsr2A05+04GkfR3/xc=;
	b=j7XoxAo8nsMk2VBZawtO5+26BMWyJuoyxtIErAlB4DvLRmiEMzOL2I/zz3XmEXDjpaWO
	 G8oz4DWuIb2wy9fEdK/54VwZE8TD2qxc4zVz13A0T1ytE+JkzkAso/gogggE17wxx77A0
	 IsDXMTOYr1VlNkM1HEc9KMkeEYFMx8GdNXW+ymXxi/78ytCmHiG4HrI1pevyVfhvI0q7p
	 S0CH3Cy4N91+o75tYEGi57BKXH3O2DpzbYrA66nLURlMxt0F5stdmR5K1TN937DLxAo/7
	 wADCzvQbNld178Cpg4aQ/kp2geTxtDMxBT4Ei0Kf1mlrC8oOilF2C9cXEzj4oxG3Bkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqENZn7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC29606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 18:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqENZn7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B853F1F000DA;
	Tue, 22 Dec 2026 18:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962824;
	bh=dyzYynpq5CWSES90RxYszdlTgOsr2A05+04GkfR3/xc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=gqENZn7hNU1O24IDkwfRBKulZXXupDNYcb+4l5zZsP71tjHW/GlWLSooJp5eHKZqf
	 cn0ncS8PyDvB/qsWGY3DL0rVg7QeiJ2b7PQ9wEI/wIrjwEbZ4ntYzsaiPlJ1qUcIFq
	 5M6INe8Su3zMbiN5uyI+5o6uqUdGqzsZIaMXycEjMy7SeZtTG6BKpx/rWBWO56kw9Z
	 ZQFwM1Spt8tVcgX0W+33lkHHC3rTQZ5InPYXaYFyjC5BPagupsIUwy/um9xh6spsta
	 9Xn+S0MypxKUHUbSrXnmbhh5CL1hh4X8CLgUTBv/sr7ANe9EH0/VpvGlkMUVm5gu/J
	 s7K/9ZnfKlBsQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACCAE3808236;
	Tue, 22 Dec 2026 18:07:04 +0000 (UTC)
Subject: Re: [GIT PULL] fsnotify fixes and improvements for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <lbghfisc23qz7kkjqg54kwcn3xlv662ewqx3agyicwmswghert@s52qryinbhkz>
References: <lbghfisc23qz7kkjqg54kwcn3xlv662ewqx3agyicwmswghert@s52qryinbhkz>
X-PR-Tracked-List-Id: <linux-fsdevel.vger.kernel.org>
X-PR-Tracked-Message-Id: <lbghfisc23qz7kkjqg54kwcn3xlv662ewqx3agyicwmswghert@s52qryinbhkz>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jack/linux-fs.git fsnotify_for_v7.5-rc1
X-PR-Tracked-Commit-Id: c65a8555cad001acd7496d3a7b80d4e11eef88d4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2e963b056ebd0e396472e1493d3000a9b033f7c8
Message-Id: <179796282312.1050280.15443721186085650567.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:07:03 +0000
To: Jan Kara <jack@suse.cz>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-fsdevel@vger.kernel.org
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 16:52:55 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/jack/linux-fs.git fsnotify_for_v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2e963b056ebd0e396472e1493d3000a9b033f7c8

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

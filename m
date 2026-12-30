Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593699;
	b=O/iflI8YsHiEdAczxUvPLEv6KhvaWQHLryt6kRcFjE2RyK4/oIW9clTo6+5Itznfom/d
	 E3A2k6XV2097qo9lmvNr+0hzNxMBKPnUBqv5kkYboU/XncS4MhZoLRdQx3YuqFC+8MoGd
	 2YNfohQyTWRM6AZ8vlG0s7zU+DnwA5+mDKPod2d4PtdNT246m/3IJMqFjuBq3hz581JGs
	 k3agINqq6rRv6YCCIp240DlpCiZGNItzQAiBesjlJW+XtHq/92qHSCP0+fTcqW+DfjoNn
	 K8t9snXokb+jF950u6b5tfPXeRiK7IgYMlBSm/4WEm1sIdGd1UJP7YAJ+oZL4vuCFfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593699;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=NU4ua/0tayMJMRdS/EVkx1aC50muuZkT1wmeSOmPbuE=;
	b=gEmrgwFIt5po6sCe14CCMyufM6kv7fA1DhgLx5oRkMqOOCQXlrL92WiUvvzm3NNmOMuG
	 qUeA5i43S/OAoyRBZeFa0d8sE3okWdkVBxsBndXGgb9LekMvhBTyj5jwLWsAyew9dyCFM
	 7NeRLg2DCUnIV52Of9EB29o/QHduxdlUwHmkI5jTW6i8UKt1ouGxYQFGzJXywnR4Cx2Dj
	 LWg9vhlb3Xv7H0I9lIFtq32ocnwbl7PW4ZuHbyojyHnLtOoLpydqiqRqSDDbPjl6KDyPU
	 qR9laIJYy5a7DU7Aq+Dz7Sf32U1r+WGN7h0ktuoPaMv2TrCMd+Qhn8vw6v624wJ28WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbcYewQz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6300A606A686;
	Wed, 30 Dec 2026 01:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbcYewQz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0E21F000DA;
	Wed, 30 Dec 2026 01:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593699;
	bh=NU4ua/0tayMJMRdS/EVkx1aC50muuZkT1wmeSOmPbuE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=XbcYewQzEtdUxFhtXR/EUSzPxmYalPEAS/ocQSVtd32xzszcj5a2E0ivHs4P6lIrS
	 MRoxpEGPNmezRpmeMMbCl7vL1g1UwpO9jnKmk8fEU2ge17tHNBdScyRttRqx+Pt7Qx
	 T50BctuSVLY+rKTQHT4blv5CNaxal1zSFTHrUpOPH22lHHGH8RgzxPDZ02UVaFLh8O
	 FnZuOztiyel3YfyIpBsH65oVWhEh3hll+8n1YOUDciQ7WuLuyqCiWFa3gyNKYuO0Iq
	 Wo2ApuhOixsk7Y1syUF9GhHMnf0Kg0J7ABagxkZkFpiXu1bnCJ3gQDByGM7PSf/TzJ
	 WY4aPqGEOkcGg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D18380820F;
	Wed, 30 Dec 2026 01:21:38 +0000 (UTC)
Subject: Re: [GIT PULL 22/21 for v7.5] vfs dentry atomic refcount
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261229-vfs-7.5-rc1.dentry.atomic.refcount-8f42c28f9dba@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261229-vfs-7.5-rc1.dentry.atomic.refcount-8f42c28f9dba@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261229-vfs-7.5-rc1.dentry.atomic.refcount-8f42c28f9dba@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.dentry.atomic.refcount
X-PR-Tracked-Commit-Id: c4036a98a2f89219e8cdad627e5532ff7fd45fbd
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: cbfa59f47d1c78920e9e69779740a65080491d96
Message-Id: <179859369772.3146953.16603584516149693861.pr-tracker-bot@kernel.org>
Date: Wed, 30 Dec 2026 01:21:37 +0000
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

The pull request you sent on Tue, 29 Dec 2026 21:18:41 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.dentry.atomic.refcount

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/cbfa59f47d1c78920e9e69779740a65080491d96

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

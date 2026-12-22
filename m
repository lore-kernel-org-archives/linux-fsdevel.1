Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962683;
	b=f9L9mYIlilQ/gvZNO/KDpPdEDV89IqyvrQwqna7a+JIcYdGZikBgDcCSb2kgHYLF93/X
	 Rbm5Z2r9uxZizYMSL/dgN7cNC2P3sgoTLRytBOpa1VkeVQY88MMMfKH2xMAlvDKEuLXbR
	 QTSR+dn+OBD0wynh1Gm0jMcVyou8LsOVkYEjal8nCrq9SO6wor/0kn5GskTnEqQY+v0N6
	 6BiSypoU7MGRZIcJc09bGahTyYWv6hUIClYXr3tUShSsBwxEMN7CLOsvlXIy1BwBL/i9f
	 J0zDT0XlYqBCxG6P5dVqdEJmervpaAT0siYAA90wpmg8zJrxr2hd2YUplyK7WZHxCZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962683;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=scZThJPyJpKVC87/KNJtae5NZA37ZuxVrDtUCowSitI=;
	b=ONABZSNCyL8OJpa/UAd7Tnjuo8fS3JLfp64Gs6XFznLnYECjN9GSJJCNkOUdQE01fcbx
	 J1WyfPwhVMmVjAZIG03xS2FxTzskYXrQvyvNSAER2fPnwx+LuqxyfODe/dUvAtWLQkwzT
	 reQ5cWlCR4GwmdYY3wmkdVC783jX4QSOEk7Nl2nrsZekzyJYThEnP54KQcIp0Vr7WE2TG
	 q3l/jSqicUIIx547tjcuy+OtNxU2MCruoCO+n5lhZem959fClADP499xkYrScCDu7d71e
	 wxwuPwY62OANdsO7OQXj6bGfl+T1wFyiIx9dE26iV+/FOE1YVTl+n19OoTQE8OIJXVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcIYXqoF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE487606A333;
	Tue, 22 Dec 2026 18:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcIYXqoF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897B91F000DA;
	Tue, 22 Dec 2026 18:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962683;
	bh=scZThJPyJpKVC87/KNJtae5NZA37ZuxVrDtUCowSitI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=gcIYXqoFJeAs8Yquq61zuy8/v8yyM4KqF3SwLqAGn9U4sMaX7WgSI8YqIkcz7Acve
	 Z+WeTeHvKfZKAKH1NFzo1JL9HILs3QKj0hYzw118inYG5yEZt6S25TvOZZEPgZTtSY
	 M6zFKt1VqG2y18XN+QMkQAfgcbIRNCKefpZ+L1Y1mF68nHt0HFcfHBDVXSJN+4W6nM
	 7wMLTMHVXiw13f+PRo31eXkGYUcrVT6KQSXqKWHhrGzyxzq1LsaUK7sLVkAoDPIYCM
	 I/SyRc+tYd9Oa4IFgobgjMiOBzkO8HfDHiHsOzhZBjDbOAfGBZOVP0clirgDeBDgMh
	 o99XDBqK7bjNA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7AB9B380823D;
	Tue, 22 Dec 2026 18:04:43 +0000 (UTC)
Subject: Re: [GIT PULL] hfs/hfsplus changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <d32e6e6cf81f5d45f6e8d825f0b3f9e5cbf0077c.camel@dubeyko.com>
References: <d32e6e6cf81f5d45f6e8d825f0b3f9e5cbf0077c.camel@dubeyko.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <d32e6e6cf81f5d45f6e8d825f0b3f9e5cbf0077c.camel@dubeyko.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/vdubeyko/hfs.git tags/hfs-v7.5-tag1
X-PR-Tracked-Commit-Id: 2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 5937b04df9c3565e1531bdcbc0323382c759845c
Message-Id: <179796268226.1050280.17639178781204002368.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:04:42 +0000
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: torvalds@linux-foundation.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, glaubitz@physik.fu-berlin.de, frank.li@vivo.com, vdubeyko@coreweave.com, ozgunkultekin@gmail.com, kyuwon.cho@skku.edu, thdwjdgkr123@gmail.com, mar@talkjune.com, guvenlik@noroxi.com, yangguikun19@qq.com, kartikey406@gmail.com, 750592120@qq.com, hengyul@cs.unc.edu, maurycy@maurycy.com
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 16 Dec 2026 17:32:27 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/vdubeyko/hfs.git tags/hfs-v7.5-tag1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/5937b04df9c3565e1531bdcbc0323382c759845c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

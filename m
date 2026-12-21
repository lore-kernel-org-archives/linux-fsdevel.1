Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831227;
	b=zk6Sqoo5yFoF8Gd9J0tro3njcohfQtGRe3ZG+UZAg+Vb6kNBgX+jnDVQoZLTtREnqwbM
	 dqnq4DXG+75Frna2S/VmIMZJgCWNxa6AO/pOHCZhT3rBJnHcHKOvldHJDWawWHznprR2U
	 XHg7C/Vzjs1eCXwMcuuKU5rp0IXdQjNFMuWelD8SWrxurKU2XueN9KVYMaSOssRjMutG4
	 3/WJpOBzbbP4sXwuf8cs/BBAHBgC+hQ8GFYk7DRZfgizROyJcQ5TI1mpLzOAmGas0HmFb
	 K0lBQRRXAv7evTco4Z5JDNHVQDoLbMNcoNW2VfOnmRCWdiWjMRVskwy0rA0XNLAmNhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831227;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=4iobPdssFEh1OdQ+IYiw4WW2JxQev8O0hTGXODMrEyQ=;
	b=TC2nEEqhrYn7q7Lc3pYCQZbdIBbVqoYNlR1QaqpvDtNCMHVFb5rS7PH3MSVbOzzit+aR
	 +0hLk+Jd2Q2VlXsl4AQNhHJQrr8/xAQftOsMQF0FWIaX/OAlnoaRj/tke2ebT/YzcpZo1
	 bvpKP9nLejTusml568BTez6Za+ZRLYHUH4JDL+EDsTMESIDZFW40VN5D7IUyzNLr7Hnp8
	 iFkOzUOCpD1Gh2cOHdZVzyQuiVmkQTob8hNkjhKpm/3na1CjXuTfNu1CuBtrWv51h8Ose
	 MxGlrSXt56IpqtbPhpWjQOuzj/vFcV+qu41GBTmOl5ph4SLnQJZsOXPYWkHQEhC5odA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnOh+23R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE0960A2606;
	Mon, 21 Dec 2026 05:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnOh+23R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C9D1F00AF8;
	Mon, 21 Dec 2026 05:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831227;
	bh=4iobPdssFEh1OdQ+IYiw4WW2JxQev8O0hTGXODMrEyQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=MnOh+23RLvveI3L5Kvk2igLnVG7W3smq28MITXTkoln2eTDbctjrC16vKdvk6Q1I9
	 nYjH7hqEUKNn7Uu7Dgf4GCnVkfC59UlvtMwIglOsU0ZohPpyFgDucOJQ6wWOER6RyK
	 ijLXvRV+ETK6M+kp29j0uv+CwcmFgMfkmEbWgluq5NkAohOPU/9t4eg7i2zCJngQRT
	 KbRFWEkjn0wb2/0CBUnLfBQCHiD640/ugo4h5SQYDRiD9pMC7U/0g2RUbtIDgrmCvW
	 nTe+Dvg3c4s3zJSSmy2SZVBl+nOmhssgDN2MbRgXUOeNRPNdYjeXoM2aTuVVtlXKMA
	 2x+iNfh6yWwaQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB4A3AAA0CD;
	Mon, 21 Dec 2026 05:33:47 +0000 (UTC)
Subject: Re: [GIT PULL 21/21 for v7.5] vfs writeback
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218-vfs-7.5-rc1.writeback-0a86aa6cee5a@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner> <20261218-vfs-7.5-rc1.writeback-0a86aa6cee5a@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218-vfs-7.5-rc1.writeback-0a86aa6cee5a@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.writeback
X-PR-Tracked-Commit-Id: 611f5f2bdc22bbf9e47d54fb82824328fd9b26c3
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 867fe7f38a8b726af643a4b48757ac7cf39457a4
Message-Id: <179783122667.3581709.4847014059159677897.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 05:33:46 +0000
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

The pull request you sent on Fri, 18 Dec 2026 18:19:05 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.writeback

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/867fe7f38a8b726af643a4b48757ac7cf39457a4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

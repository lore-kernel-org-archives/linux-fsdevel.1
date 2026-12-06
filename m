Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579248;
	b=D04UDx/38GAdYEQ/owTLj3lDbjn7DZ1jY+zNk2//CK91wFz0oAMAUBJfgl15+smbI1wX
	 ZryVqitIu4W2ndYANZ4C0BVi5JjF26yWG1PrW0U3VZsl8uxOS8JHNxFc6krQmhAnUvON1
	 3VpbYL6lKntkoRCKOxnn3VMfeMGQ+t2iU6qAP9dH4Semsxa2ROYpXRxT16jAFrXWz3gQ1
	 ki8vWp7hBkZCXldOtrr5J2i+oqPz83FXq4L+7nZauTFLoVbk52fvwk036d3tMR05CXIa8
	 bNTT2nqOujIgSiec2sIyoL948uRiBwNu7wCqgOs0syxR641FrNqyBv9DIjX1u3wDGmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579248;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=M03FJ7eJLTB+mvZuAC9O7K4xA2U2ywVbaf/hKSu9mNg=;
	b=X3CTHf13x7mFGMAoOltqVp/GKeaad1CcWG+Z/x8Ox4MdwvUfRp4qFIiMjLwmDDT4PsiL
	 0KrsoajEZrNwEcZTbrsCC/7mCM+rRBYRNZvesNZcLFO0fhefbLq4qLSLdvhXcVae8ryck
	 zLxhA7JCUoXkWhsaZEJuoxzcxsUtM6zouQlnpDbKS8BfjI9dQj8F1UsRY3Bd1sGiEDj3Y
	 L1X8yOQEdNUCLitejI8dOk6Km5d1dx3tNnCXjalCVxgcvNdQT+Ot8JsjwUa2kp/LWnYKr
	 frLZbnjWz6IT5h5P6bOR470n+UKoI6CTk49JCn7jYFxIMU3E14qmX6i+WhzPpmK361w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXnpwFKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A045606A322;
	Sun,  6 Dec 2026 17:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXnpwFKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266F21F0092B;
	Sun,  6 Dec 2026 17:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796579248;
	bh=M03FJ7eJLTB+mvZuAC9O7K4xA2U2ywVbaf/hKSu9mNg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=QXnpwFKFFKgIPyzkIsnsIOjNF7GUsutSb8K+48KVx9UMcQAn+pFexs6GruEXJpoOO
	 /o3CQPA0ooATMyADPkhD/i2eeuKjt4z6CvCm4Yxky3UVdTWiJ00gTmMfWcdDvbCPzK
	 jyJgI6e/BmXL5IVpuIkk5aeQBpyvZKoJq8nH6apGqllEKSTOHuToYssrYaBiuJEVK2
	 wKLBNlwgh83RG4Ur2B2U+bvhiP2RHm0ZKGTsh3331JJRrbtItJOYcYiboOseFt8NsM
	 KMhryNckLU0lnFHs2H1e2C7kBH3shkHAuaI4dwkz1GG83nfWDxvHn0WUB7oJQ1u4SS
	 EHHRqFe0W2Lig==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CBD83808236;
	Sun,  6 Dec 2026 17:47:28 +0000 (UTC)
Subject: Re: [GIT PULL for v7.4] vfs fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261202-vfs-7.4-rc6.fixes-5f0db9782d69@brauner>
References: <20261202-vfs-7.4-rc6.fixes-5f0db9782d69@brauner>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261202-vfs-7.4-rc6.fixes-5f0db9782d69@brauner>
X-PR-Tracked-Remote: git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.4-rc6.fixes
X-PR-Tracked-Commit-Id: b8e026b973764a52b92c0cdc1d3cf96f2abc1058
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 96a5c140c94b2ffddc7396ad04190161c6caa87a
Message-Id: <179657924672.2698207.3360365365745463722.pr-tracker-bot@kernel.org>
Date: Sun, 06 Dec 2026 17:47:26 +0000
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

The pull request you sent on Sun,  6 Dec 2026 09:55:08 +0100:

> git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.4-rc6.fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/96a5c140c94b2ffddc7396ad04190161c6caa87a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

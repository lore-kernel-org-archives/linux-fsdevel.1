Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375716;
	b=uUxxRXWfJraT1iQHhOkO41fuFFZoRaQcR0QgMgXylx6bSbuVFzEZpR2nWwELYaBt3G4b
	 XDtQzackW142I/4G5NyR+ZHlJ77EX0sDRs59ok1872wcpeFvXpN834WAUqmuMeLdtSqe9
	 WxZAuXWmSwNEqvuqwOgekt72lgT1wgtKJZ8xDcchZ4Wo513NZ7NOeW3IdCzdWLZyDwgCb
	 g4untqw0aNGzCrstCogtKhV4W9aHcvMRJFihSa3U9iGQViQCq2sGZTixH8fFFDqEXh3oG
	 b36yq3VQ7T33hOnaryVsk4B7BiZmHLP8OCJjKJYBol+aA4sgHABQj8z9pR/jAwvA6dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375716;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=7S45DXQelxxySeutBE++vhz76XrVE3lMxSM5RMhRajg=;
	b=LANzlvZ1VznYIE1fmbf2H1bbwMickomXXY9KZO6gqAbn8+RaHMiklh/I+kmnUk1mJxqM
	 V5nu8sy8aHOrBHVUUdMihaQyLEMFa7XylmMkW4L2Ieqguys/jyxEDydrh2NLLFDud/pjj
	 BSPamnK73pZZr13E0YuGhFYeo7MyYGhnZftiY1bIaYf/EbKOpJKiBnE1AajnevkJxa3AA
	 WNbSgBEpECcldrppLlnqKKzKFEHxFNtEqAs7qI42stdW0vciKQNylfH7Ts9d0nm5Q1sz/
	 yecgm1yxjlGL1i59qdWvIkMmRLk9Pg9yJAIFDfJwjbFqKV1SsmENtOBcrTt8CpCJX4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMUiw0gi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2FB606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 23:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMUiw0gi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD41B1F00936;
	Tue, 15 Dec 2026 23:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375716;
	bh=7S45DXQelxxySeutBE++vhz76XrVE3lMxSM5RMhRajg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=UMUiw0gi2UcItH6VPzU9Rdok95lpdGdnJhWvzaamBEMGePimHw/MuHW/Q30u0RYy6
	 894sr/SP7e8+oq4qkStJq3sQ1lIRagj6We1Big33DTAbruuw3dSVkZ6IBOpK2ivKj4
	 wlbvUI1ApfQ/9JEiULP5q7GSrjoRRsM9D4AlikygPbT7hZn2Zrard111nOwVZpsSEY
	 YAY6KE+olHZ7D+K08FQZkMqXEx3WyWCdlE+rYImmVeYBPolvhkiuCIqcQv7q7wE1Yv
	 OSG7EuEcRIJeQ3nzUUEeSLYS1Xb8nvwBJQjAT2gIMizh1pxRDXvU2q7+VfwR+Sz65D
	 xPvrHGFgnPyBQ==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Rob Herring <robh@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Florian Fainelli <f.fainelli@gmail.com>, Thorsten Blum <blum@kernel.org>
Cc: linux-fsdevel@vger.kernel.org
In-Reply-To: <20261212122703.283531-2-blum@kernel.org>
References: <20261212122703.283531-2-blum@kernel.org>
Subject: Re: [PATCH] init: fix early boot crash with bare initrd/initrdmem
 params
Message-Id: <20261216-zustehen-bestseller-postweg-83916f8381bc@brauner>
Date: Wed, 16 Dec 2026 00:01:52 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-61706

On Sat, 12 Dec 2026 13:27:04 +0100, Thorsten Blum wrote:
> When a bare initrd or initrdmem parameter is specified on the kernel
> command line without the '=' separator, early parameter parsing passes
> NULL to the corresponding handler, which forwards it to memparse() and
> can crash the system during early boot.
> 
> Reject a NULL argument in early_initrdmem() by returning -EINVAL so
> early parameter parsing reports the malformed option instead.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] init: fix early boot crash with bare initrd/initrdmem params
      https://git.kernel.org/vfs/vfs/c/7a5ddcbafc56


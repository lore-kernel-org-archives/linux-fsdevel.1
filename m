Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201744;
	b=FYGvw3PAT8z4V0rrZLx1zw8C6suvsyeTHGZOGuwHHOIWzLtWflpMKT5+4wetSqL+MeTY
	 9N8MCgghrbT7qNwZlfBqXvviqf2DpSSyYVc7nTusUd1nTE1odQsRDwb/knRRqEd5nKZ0+
	 EK04xPEi0ga4lB8m+6HxP1QVyHTabJ0fFoc7p/OhOVxtL/sLRhUWDynmsYZ2kRcuZxD7u
	 1zBIqh+iLaPAEXLnjFLwN+5KwWjF7cAzgFO4xZ+D1RmKDd9nt8TAqR0iMGWhH8uomAPzp
	 wP4sZG7pSRXvAB7XWT/eXdNjLQTLYT0rvjL7IAUMdkOQrXD72NoTlZX2H01F9ASp/nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201744;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=9/YgS1krViwgkGtSPk1B+mHV58VrB9yjNECKhLTzNmw=;
	b=pZLRL490YhMt1Ps5kgt0VmNsx2d6JE3d1obNkgdk07FhE+Qz5elKgp3eUfqHaUbiPYHT
	 lpRS5s16hPrd0bKAIe+GQnijxnIMhOshqMjjnmDFxiQcP54f7JFvjnKkpLBTOZXsAe2jM
	 UdhzjHrVp3U8IfyMWxpAirGgKsS6DYlX9LnrFFHH4ztvQBcoxRR4BR2l6NxLsF0we6BxR
	 pHDuw9Bjs+yItAVyNZYC6CHwKnJHuo2ZjI75CO4MJjfwjLgtabtTBMok7GxNiMFaTvVL8
	 /xy6GuJOa1iGLn+/8RFZudW/s9FbEmjKs3lc/P5lXwilInXptjA19VWWNMX4L3RsGfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H68E9Jhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27ED606A339
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 08:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H68E9Jhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12AEE1F00897;
	Wed,  2 Dec 2026 08:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201743;
	bh=9/YgS1krViwgkGtSPk1B+mHV58VrB9yjNECKhLTzNmw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=H68E9JhexXVNenccdrOxNUqy1McoTGMX5+V1gRVry0sDcCzlJDuYdRwFPYj9MddUB
	 0j/jteL1Evmm1cDtzkX3TgWLcnANoH9KpTRDrebY98TrWjnvHNqoJFzma+G1qmxocf
	 swISG5NgrWR/+YW20EfjdBWXvajsU7S0n9bI851Kmj11t3AVF2nZW1FzDCHAQLEpgM
	 I2HOOS37sY44e3+WgfPPybDP8BsqGxlnTdIQ9x/99ZwItEw3tJpzvB7K7Xr3EloAaP
	 MZ5tBzcU4Mge0ZyRxgZTjqvhj9+tskYao2ijGJV86XvA6ariC+sFNLkx/fECeqGKYf
	 CFY+rcG7SAglQ==
From: Christian Brauner <brauner@kernel.org>
To: Alexey Dobriyan <adobriyan@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, jack@suse.cz, viro@zeniv.linux.org.uk
In-Reply-To: <20261127183418.441040-1-adobriyan@gmail.com>
References: <20261127183418.441040-1-adobriyan@gmail.com>
Subject: Re: [PATCH 1/1] vfs: delete fasync_struct.magic
Message-Id: <20261202-umgarnen-festwagen-melodie-41a9fddf13ab@brauner>
Date: Wed, 02 Dec 2026 09:55:39 +0100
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
X-Mailer: b4 0.17-dev-04696

On Fri, 27 Nov 2026 21:34:15 +0300, Alexey Dobriyan wrote:
> Memory corruptions are supposed to be found by KASAN these days.

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] vfs: delete fasync_struct.magic
      https://git.kernel.org/vfs/vfs/c/43fa4055c068


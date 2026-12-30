Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651943;
	b=pA4KW3oI7ev1YsEa7TwbNMhrKG2ytigOda02W1x2AC8zWphkHu8+tHnO5nVb3OgCj+Lb
	 5cpF+3mdFpdUN1rGTsrNR1RvWrvq333UryVr+xMUr5yjg1zH5gBf/kCK9xe3VvdepLmfs
	 u7xdpP/wFlFzq0iBJjtUfoIMOPXCPorCDoV44PdpZguW340HFDsGWuMVFoP6NBN3R2Wdk
	 YGyCeNls8Fxd7sRXnSLaJxiwmj1/SVkxWME78Zr8b9OezSxY9N+BjISeEmcb4Y0U/xVWH
	 xq85EYwPdV8v0fXQrFDlsLa35njJ18I1qGgxTYSDVW+WYlq2WuLkXaI3x5REp71hWxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651943;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=At8ilaU2CAR6hkE4ppLxBCzLI++AxeHyxrLyhkvd3Os=;
	b=1ewOqGaa+o97szJnMZSqQfNfPHRp9bf2am5TRJxtgs0mkg9hNg+hPrKYwpdwWUSAd+4p
	 XchjRLfSMQnQuE7tTUvm2EQmtv+26tLVMc/kzhkfF5WyuaX1sOHPzr6cJkStwIq13d16n
	 dsKOYf4jpLIA2d35cH5OZ0JqR1eWJiksSp7mVFKNDmJ+PnEuUAtrEig4a0E3mdOJEcIY+
	 2w2TdH0hHEuBZEa5rKN8imLxVk3RgUMiP5DrtUy0j+dV+w/bDr5vhQQX5AdAccdq36XqA
	 cp/JH2ijY5xCPEs7hmdofO9t2uANqG1oBVeVsEOmP8/m8uJF7TOELeJ9hQnAcQHp3SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ag0RjN3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888EE606A31F;
	Wed, 30 Dec 2026 17:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ag0RjN3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991C81F000C2;
	Wed, 30 Dec 2026 17:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651943;
	bh=At8ilaU2CAR6hkE4ppLxBCzLI++AxeHyxrLyhkvd3Os=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ag0RjN3Zk602/WOFKMPAJRyMhIvYh1m9vW+hO2N54GvSPRXFXEHl43b5tfWUnzfp+
	 487IiINX7nsgmJnCxbNyQlLPLHXUWxOf6LQznH91oO8p5I183WhLVnWkOp9mdAXP4/
	 M8leetcaQNyoqDINQgDqLKnD8PkPt1DkFqNeanahes+/fh0GtbXtZSond2UPP6i8tH
	 Y00l2W1AvGRTjpCsu0ENrgmHYo8k3pgEMnqPrupYjUEE8K/W2EvVUSrV7YE8kQXDL5
	 94Oq6zN5XB92GT6KfvXd8jhqpIMJxcFMkJcf+wVo/GacWDKbocGD2sZSJd5XYQsNn/
	 HJis9ii9ejWxQ==
Date: Wed, 30 Dec 2026 18:32:16 +0100
From: Christian Brauner <brauner@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: viro@zeniv.linux.org.uk, ptikhomirov@virtuozzo.com, 
	alexander@mihalicyn.com, jack@suse.cz, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] fs: require mount authority for restricted fsmount
Message-ID: <20261230-empfehlen-nervt-eskapaden-517439fd3030@brauner>
References: <20261228140626.3605826-1-shawnq1@163.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228140626.3605826-1-shawnq1@163.com>

On Mon, Dec 28, 2026 at 02:06:26PM +0000, Shawn Shao wrote:
> fsmount(FSMOUNT_NAMESPACE) checks mount authority in the caller's user
> namespace but skips may_mount(). For filesystems marked
> FS_USERNS_MOUNT_RESTRICTED, fsmount() then calls mount_too_revealing(),
> which relies on may_mount() having checked authority in the mount
> namespace. A caller can otherwise create a fresh procfs or sysfs mount
> without the required authority in that namespace.
> 
> Require may_mount() for namespace mounts of restricted filesystems. Other
> FSMOUNT_NAMESPACE mounts keep their existing permission checks.
> 
> Fixes: 5e8969bd1927 ("mount: add FSMOUNT_NAMESPACE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---

Fix already exists in vfs.fixes and this is the wrong way to fix this.
Thanks.

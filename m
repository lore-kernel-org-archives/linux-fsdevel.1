Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907893;
	b=1GKVZBPxETWWb3W/eMyMeh6y8CSJgYcwBgMMXMp9GRy6DySEUyh4gcOgsy/m7b/T6VT+
	 rvLch2iDTQJEsgo9CQ8TtSxchrB07ZtN6IC+jYLkOv+48NjLqPsnFg6+lQHlMgg6qLUmH
	 tYerQpUFLDLaX8DbeH3lhZbJfVD8UBN/GbwJShxaaiAiW09csAqEAS+6YpElBeCalZZhM
	 YcpLuBwWvbhWytGaveTcrcenW4JbRTg4FPfUpzoK2aW+3JQ6Wd/lJox2bCDbPvQ6s7277
	 tCCT0AKvwIlLEYfOEE5UVoJYMY/P3YGVp0UjkwHBbAtcw3DJfpqfEsij2E8aIEcZViw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907893;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fojiHgNoV8Ph5Ck7jRe9hEITOJ8SbqTVyLkK8AEElAE=;
	b=a7uHi7ZM1UzXCRXVYO7nQospMTzz1sd5XL+7T9SqoEX0wb5mJpdZdq7o6CZ9X5Wc5tcC
	 QDQJBx7Qrd5DDnWYTwkTod7V8uJFK99mGUu08lkNQCuKupq3dZ5K1grx3ELKwSBx+XcN7
	 A1EBg38cDE765Mj0pfOWeZ32+59uZ2OYi5ukdtc+ru4bZNyDDp0R+dYs9FtLi72eJgZ56
	 oP2yH0EPH+gZnPGgEjRBZQ0iAABF9FWpDma7tfVjj6NPNIp6gXTMtLJut1vLbXFA6MPYa
	 HgwIFDVQNb+M+NaQ6NsP7NwzHMVHhqtQL+7NcJAn07zTRGnXDzf4+Lj7nP/+BbR/w2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWgDhKDo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F9C606A31A;
	Thu, 10 Dec 2026 13:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWgDhKDo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164B91F0092B;
	Thu, 10 Dec 2026 13:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907893;
	bh=fojiHgNoV8Ph5Ck7jRe9hEITOJ8SbqTVyLkK8AEElAE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jWgDhKDoVUXCEjU2/X3NV1ODQmWtp65N8Z/518lpgi3sZ8jH4qSFYY48sK6jcz9nB
	 /NjTRKyHVnNiLLQ6lLInc4OwG+AOr8IANWVQtB7eCqGMwi6n0jf895LNJv2hRXNCeM
	 BDjvbNStva2dSzKobYWfOlpRw9nl5mlat1YWrFxh7ubXGszqQLRJmseyZE/IuIu1CR
	 PZH54RzVHgSfQRxjNw4F/jRygxfw3Pv0mvkFFSWWJTuQIdgmG+nenRbk5LVLyV1QE2
	 W5bw1E0I1S/UflnCl0ZmyIIPC3aGrixMQ3eQEB+rXueFo9SuRsxP12Fsi0pylqyxRz
	 ezzKv0AqnQq1w==
Date: Thu, 10 Dec 2026 14:04:48 +0100
From: Christian Brauner <brauner@kernel.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, Linus Torvalds <torvalds@linux-foundation.org>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Marcin Mennemann <marcin@mennemann.net>, Linux-fsdevel <linux-fsdevel@vger.kernel.org>, 
	Linux kernel regressions list <regressions@lists.linux.dev>, Senjin <senjin@hatchling.org>
Subject: Re: [regression] WOF compressed files broken in ntfs3 since 7.0-rc1;
 fixes exists, but are ignored
Message-ID: <20261210-geowissenschaften-orchester-grinsen-d1ee4b1f64e3@brauner>
References: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>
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
In-Reply-To: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>

On Fri, Dec 04, 2026 at 12:24:26PM +0100, Thorsten Leemhuis wrote:
> So I thought I'd
> at least tell you about this, maybe some prodding from your side might
> help -- or maybe you (or Christian, who's CCed) might know somebody who
> can evaluate if those changes are safe to merge.

I've picked up Marcin's fix.

-- 

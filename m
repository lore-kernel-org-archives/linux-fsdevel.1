Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480406;
	b=kBjP1sBueUxcHfAWHRMfv5lBJd8FoKtfkOFI3JCaPZFrLXo0Uwx4fKZeY/o5oyjystij
	 6BEPq44ugh/TJUaKiKdRjCrh8Ziq1pxWMup3yde2WtJnP2WTnjTG4mCuURLIIaZ7j6yde
	 gCr+xCFCcyY3CmtFReUmUN/roNk8Oi/E2+Z/HUW4TMdFFO/IQYf5m4WLk4pYGvmlJVtw2
	 QHeJ67fKDVO7wCrBDgsgn/VSKHG8qVNLqzLmf0VMJBtConggIzmWuUwLTbhE02tH8RYaV
	 7kUYHSxPul9tvwjl8zssPfxLOuLI4dW1wiffgFn91bEVpT/VqdoLVg/cn4GBZkwxh4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IYp9WyPhUBjm+AlwVp+BwNDK3CmX+HZpgCJuYQI4HZI=;
	b=jFXNAeTEPH1xn1MugfHXC9erpd47wSXpMaZpSQkKAJQILDeGMjylQwWsbH+5KeuwsU/g
	 D0kIdiuxUbQbTlp0HFJR+nuEqHNldhhCCZXO3SaG95sZ4bvFHUK6bKNZAtp4AcFjNyZ8G
	 gQndbTv6JKt1sXYlY9vPk2L06FKBpLm9uy4tLOmtj4sUYNRgnr+JprzaozWmMAO0O38wu
	 FBgFdAIkMzRMg/h/q0afnETxGsMcNeDfPnYt3dnQbYviP0sjSnQQTXm65N3V2moEzPR/+
	 eRRz9UsbczqaRYVzLHMenEiEuu8WCqEyOy0Qju/7okU3yUfvMVJo3Nrc7XNXTggC7KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHWKRFFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF862606A322
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 04:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHWKRFFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843561F00936;
	Thu, 17 Dec 2026 04:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480405;
	bh=IYp9WyPhUBjm+AlwVp+BwNDK3CmX+HZpgCJuYQI4HZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IHWKRFFDs2Qubj9pbuew+u1eEWrLVQbH5DDsFd6B+Xv+d+HXvnuKVjBgBUMIGsRkR
	 +k7O6g+pDnYaa65uHHOlK0xd0Qjx1/0AM2ExpVprD5V1j4wqp49Uii6c+zkMqJxaIf
	 waygv04c54yNKuMfYP01LZcDTN+Houvtp0DLodhSN8CRtFBT8St1+JeZSBr0oH2Vu9
	 XKqi8Y+oau7ShYslL+w0fNrlT3BxnOiDpsTCLJB7aerMMTdfYMVmrJqGHNGqCk7AJ6
	 sHjgAIhCzm+RYhEJgtjn0TN0FCkuwXxJy4KBqhbPaq2A5mSgGEw+AoB66Sy/O9LWr0
	 S+dxriEsd1GGw==
From: Kees Cook <kees@kernel.org>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Kees Cook <kees@kernel.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 0/2] binfmt_elf: don't ignore a failed unmap while loading an image
Date: Wed, 16 Dec 2026 20:06:36 -0800
Message-ID: <179748039510.56421.2479121047935768436.b4-ty@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261030-b4-binfmt-elf-trim-v1-0-dbd8683bccf9@toxicpanda.com>
References: <20261030-b4-binfmt-elf-trim-v1-0-dbd8683bccf9@toxicpanda.com>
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
Content-Transfer-Encoding: 8bit

On Fri, 30 Oct 2026 14:46:03 +0000, Josef Bacik wrote:
> I went through everybody who ignores the return value of the munmap
> family to see who can't cope with a VMA split failing, and the ELF
> loader is the one that stood out.  elf_map() maps the whole image and
> trims it down to the first segment, and if the trim fails we carry on
> and run the image with its holes filled in.
> 
> The second patch is the same thing for the mapping we use to probe for
> an aligned address for a static PIE.  That one doesn't need a split, I
> only found it by reading.
> 
> [...]

Applied to for-next/execve, thanks!

[1/2] binfmt_elf: fail the exec if the image can't be trimmed
      https://git.kernel.org/kees/c/f76267cec9ff
[2/2] binfmt_elf: don't leave the alignment probe mapped
      https://git.kernel.org/kees/c/ea226bded98f

Take care,

-- 
Kees Cook


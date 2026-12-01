Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129591;
	b=PoVVCA5HPtIbMWvm2OuQ9i0ggg3Egx0PRio4j7NFGJNNMqMp5vp6VJ0/98dYlytYxGv5
	 r7b/WNqsRZFRZKvfirmQc6oRj0YJp6H0FlkV6UDQ35mflmwfMCjuAIbyxObMtwJ7LrzCT
	 X+eBCY/yl6csRzgXniwHMhp72adnpHrHrD6HggmUBaJKaVORdycZeeikot5qqgxT8LOHi
	 0yv75Hy3oQZqj5HoqYXw7m7HX2GdV00UaAhcon7NnXb2g4P0mJlzfsFHkLweoni+NZ4qT
	 JvuLbHxxynkFuaVDHXRGuwfpLSPTKC+EGUxOFRaQKAsbiHBGAt3lRK3Ck4ABl4lJtiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129591;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=7Aq2nLXT6L/+5e5AgRpQzWPmiLj5S8tkh49QirOHoTE=;
	b=oGzfL2QK8Jd2RNOzd13PuBIFStzJ30sJIgNvzOKbeaQDIiGMoQXdkhMjf/5ouLSvoAOS
	 YGfYUQdKlJYguUFNdnZveEKmS6dEL6oWDo6Q14jptK/0JaWto5RxK1bVRPpSN1t4Ab/i4
	 AoHO0DvrZVYKjWoaDh9bwc4Ujua0lErWejLgFeJf+fjfKEzRAni7ZfVqjfuqu75KJbXYx
	 T9fgb9yfJ+9Xwm6xZvSo5yBJ5+OPhpVCFABBO63X+Awsr430WfahJvbm+usloIpjEE9ac
	 j5dcNa8Wt3ZC5EBQgGBu7rO1ykudMvIu/8Mf3GChecLI0LcnuHooQ/7pkM/u9N1tyrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANIqXR0d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49992606A31A;
	Tue,  1 Dec 2026 12:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANIqXR0d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D87E1F00899;
	Tue,  1 Dec 2026 12:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129590;
	bh=7Aq2nLXT6L/+5e5AgRpQzWPmiLj5S8tkh49QirOHoTE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ANIqXR0dpcHN0MnoG45905wfTt0Vw77J7DeXRjmCMe7vy11RDH3KHnlHT2ngHWqU4
	 sD17b/0W4us80G7gUGWmfZKGBhjC0HRuhJB+PUoF6zXAxKCnhHCodveaVkHx7c2c9+
	 s9UiCWrz9MP5RCKRfmK7IDZJmTX+JXBXwfaN7wXklBbJIHBeHPEGcAu4rDZ7/l+IEy
	 QtqIevD+BU0ENujkkDn7hPUs51z4o28Fm47IbCtZaO3VBl4Iy0Hixu6wNrGF0phWBv
	 z9ll/K8DAAasx1iwj/TQsHBDPLrJbZu8+6jfbcprZq1WgtdXYlocV1/++1VYmxKOoq
	 cnjQ0s0yZZmIw==
From: Christian Brauner <brauner@kernel.org>
To: Shuah Khan <shuah@kernel.org>, 
 Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-fsdevel@vger.kernel.org
In-Reply-To: <20261121184215.90813-1-ndokutovich@gmail.com>
References: <20261121184215.90813-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] selftests/filesystems: move kernel UAPI includes after
 libc headers
Message-Id: <20261201-altpapier-bezeugen-gebuddelt-589cccf8045d@brauner>
Date: Tue, 01 Dec 2026 13:53:07 +0100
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

On Sat, 21 Nov 2026 21:42:15 +0300, Nikolai Dokutovich wrote:
> <linux/fs.h> includes <linux/mount.h>, which defines the MS_* flags as
> macros.  <sys/mount.h> declares the same flags as enum constants, so
> including <linux/fs.h> first makes the macros expand inside the enum
> declaration and the build fails:
> 
>   /usr/include/x86_64-linux-gnu/sys/mount.h:35:3:
>   error: expected identifier before numeric constant
> 
> [...]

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

[1/1] selftests/filesystems: move kernel UAPI includes after libc headers
      https://git.kernel.org/vfs/vfs/c/d9dc2ab7ee3d


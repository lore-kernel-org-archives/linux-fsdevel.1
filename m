Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306668;
	b=yAkPrIOsLlFH19O5le0V5eDyNluRFZ5pksfgBsfVngFAeJsQCv0a8lYakGyNQemYeRua
	 d12PI4/oQUaY8S3oZEA3j9G55wVZZohdwZD/jcw7njkYTyuzW9XFQ7Rwgz9XnvHMfpien
	 GYT1Vuf7liCX+ZAfgUy29GAp7uGdcL9HK9vXGuvjMRPkt5SnentqkeVsI9hORls/9dOfo
	 U0OJJn9S99QbdR1WXoX+FVAmYWzkfcfulH6WyyUPpWjBph9vP+FEQhn85omKCEAMTCcXa
	 yWYT03feBnI7JatE5ryThP5xeolkhbwDKGCIyHBM/sGeuwS5wIaI6kmct3R0mlzUsgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306668;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=RPv63hH7VUBK8L47PphmIlKtvtiUTe+uit9xaLIrraU=;
	b=q7idAZMHTTwuBylFuVElJvdY+Pgl2IggRGO8FPYBPdzs1ojniGfXGan5xRCQYXXIKOop
	 wGlSHsynaUjjog0qKueLmMwg3nSTYmBtgQm/0w97yXU4I5jOCE6xKYBwWKUgMzjhnRO2U
	 jyyy6q2VH6nY+qfLeOTTgpVQf6AwrWuLB4sRJG3m1qj3acz0mJ0uXxhzrJOrHuYgO9c3F
	 js9T9QX9yGak9uxklX2w5zH+Jvl8tVdPrGgRv7Z+NL+iaudLlfPNpaXKNxEMM8tyYO4Xj
	 3nCmUZgPYEHR1vIWhSrp1FFiBkXBgfy84M7F35FPZvCNjVzFxgAj5/+lL2Koq6oLPWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5r71wOI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DAF606A31D;
	Tue, 15 Dec 2026 03:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5r71wOI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 759731F00936;
	Tue, 15 Dec 2026 03:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306667;
	bh=RPv63hH7VUBK8L47PphmIlKtvtiUTe+uit9xaLIrraU=;
	h=Date:From:To:Cc:Subject;
	b=D5r71wOI0Tca6YlvmV62TodAXYZawEnPqAXgNxGlaG4Ix8s60gEbALXC6ZELk7K+M
	 8dOgYNsSytDHpYlthayrQWMkHpa2UUIWMn3iNuBKt3dkdXey9MkuDNjlrN5WoutFA7
	 Qixs2S6BDNvefIPA2DaPeDsgjiCFau6yPdj57ZDG1gRrLcO5/J5Teuf1DrAr3ZRKzu
	 JiXBH+qr+dI64VoOXGcCVQ4EhRNNp3DDEjAvdaNftJKSDK7tHNgaa8yGocLrtDN1ot
	 FAb6EPPFzd+KBC4w/9lADTb9BwQ+KiZxBdtFSgfisX4gtFbCU4pu2Qm2jeFuPtA7mo
	 8In6f4Be/WVKg==
Date: Mon, 14 Dec 2026 19:51:06 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: fsverity@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Christoph Hellwig <hch@lst.de>
Subject: [GIT PULL] fsverity fix for 7.4-final
Message-ID: <20261215035106.GB2830@sol>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/fs/fsverity/linux.git tags/fsverity-fix-for-linus

for you to fetch changes up to dd909128b1cd7866516c8e1874f849d2d441a0bb:

  fsverity: Hold inode lock while building the Merkle tree (2026-12-10 13:12:20 -0800)

----------------------------------------------------------------

Fix race conditions between FS_IOC_ENABLE_VERITY and various other
ioctls (which can cause filesystem errors or corruption) by holding
the inode lock while building the Merkle tree.

FS_IOC_ENABLE_VERITY was originally designed to need the lock only at
the beginning and end. However, there are too many races that were
overlooked and are hard to fix in any other way. XFS's upcoming
fsverity support would have added more as well.

----------------------------------------------------------------
Eric Biggers (1):
      fsverity: Hold inode lock while building the Merkle tree

 Documentation/filesystems/fsverity.rst |  8 +++-
 fs/verity/enable.c                     | 83 +++++++++++++++++++++-------------
 include/linux/fsverity.h               |  9 ++--
 3 files changed, 61 insertions(+), 39 deletions(-)

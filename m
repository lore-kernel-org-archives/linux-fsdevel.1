Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614433;
	b=4lkdHKjVE301x6hhxk8BnNq7lDCMWVFv9zJIfBWj7w8+P+FQWOuhgXaYEQdnU6rTv7JF
	 qeHhyeq5wknsYEhuboJtYhcpg6jCWGM+R2dlDRTmsMjbN6+k2fMMojcAi2aw+ss4AOMC8
	 IEy4GLMLVomZg8aNHZqjxMRt3j6KjMVIfYtQZDodnO2mHZmROfRP8t3t9NbmE9r/kflfY
	 pwfufftGtgwx+JpN1Ne9DPNpJXdW8aSna+MdtVpjr7x5dgdM2iurYq9WqwQlZ9Bq37aSY
	 KPvQ9Ok5U2KyR2qguYRrKHSsq3waMoczonf5OIFEJElH3Mh784hJ96I+XfpYagniFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=FCeoM9Ls0Qu0Q03iMWBfNlMAx6/rxhF954vJ4gWKjCU=;
	b=QUxTu4sYqe9kEMlRouj+k1YOIcWemsvhkHcRDxiiV846aXmP5qRUNshG0118jwDymZ04
	 gvJOIroDw9HFMELpdS7iDNPH5SF2OmcAZbs/lIGUjD+F1ObIW4grTNXlz34+//ACEopfG
	 cnk0yKl2miD90PMxo0XVscd39/+pVZPANQCFz1MzlZta/lktjZyBUXca3ZlQD/McxzdnO
	 f/tIfJmypvducwR0r3OSckbKU7nzSlYxH9jcdEQIpjPjfNv3TgkmD28hZ1AeSQUmnmnXT
	 fP+1NBwTOmXPiMDKuShuq/Dllt19YzZOanXeW54OZQ+qd5aXH3AaJ5ZEiEb1svOqUgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNi2Fxma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D94606A695;
	Fri, 18 Dec 2026 17:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNi2Fxma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29ACD1F000DD;
	Fri, 18 Dec 2026 17:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614433;
	bh=FCeoM9Ls0Qu0Q03iMWBfNlMAx6/rxhF954vJ4gWKjCU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WNi2Fxmazt2G+IeID/Wjgo5qGssvUTzHa39J5Pq8yZX/6AR8rM+pDnrBSfjPfibYw
	 9hqh/rsr/4w+PxUfVeyUB8RhFzIBBWQnqr5AUDRbbe6FmoeGHbTKDjH3/BiZnzsJTo
	 ZEGqaHJknCA3hkEcmGGLDfMk3WpG2EvPjBmT4P3lKGwVuFzMX1UD9c1o0j/Yc75fKD
	 QyJ/7WT5GPmCmRLiVi6YMKqV8V5wQU4twHqtjX8S8TeSydz5wR8Lireh+FYskdFZ4l
	 9AeZ1yPeuWAEKrDSYHoy3wzK5La8W5MHRG+dXEyFL34GFWxkImEVp7WB3/8vN1iiSU
	 7UBFND/JlmYwA==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 06/21 for v7.5] vfs ecryptfs
Date: Fri, 18 Dec 2026 18:18:50 +0100
Message-ID: <20261218-vfs-7.5-rc1.ecryptfs-f17ed795ca73@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218-vfs-v75-0b0253d279f9@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1717; i=brauner@kernel.org; h=from:subject:message-id; bh=bopFWSEFHKplh9Dk6XfUXuAmaf4UN1/4YBU6cU5PesM=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsT7l0KAHhk2PE0MCk8ShejkFzKSlPtC0lE2 7dDVBotkxOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrEwAKCRCOsFbVPuyx LTX9D/9LVbnz4cm1DX5C257j5RKvo1Fm5YBIYdMU051x6gToGQcmWD4NV+CZWwGhiZvoC3g1/yy sc+evjUORakEI/sNJIyeZAvsRNdCSXQzzHJmrnY2IMIM9yf6p3FoKjNE7Lb+DxC4BZjb0z0w81R cTXmTLoTmswxukFRX5BGH9GNGj+buN3/wwps6TNVe5D8HHGciRMnWjJlFS/pVuKzvumnwDo/kD2 6b0/STf2CvvTbn3Iuedmmzy4bBYKIXxaGemfIr39JFdPa38aTKeGwTyvVwOItoBkaqS/TiN8saB +WE6kiikkY62wCaLAWSC1kry6Nx80BQsZ4oXQcDre0mk2UkgrYSZKrvFUbRx9roYuynVdKa7MFb ORo/yq6Y1SDoZsOE9Vmx66FkTxmitk/NgEI9EYnKyUJvh/SsLYzjeqmBAUvDXwmTlROJH/j5e4u wmRwpVoVlLnfQfISFJPuJiO/cN9jp4ZM95xg5VJ3Nvsf2N4NMua1b7C1CcUniDnbtiFjcPbFigY J7M0jfoR++e6B0qUoo25nNjXW3GcA5J3PNlHfm6wPpZ7nspXw9Tv5KnkjnHU+ekBLtQM47RueCt C6b9nkRXAYYGQNCRXN6vgW52/BQQbkKCzv0yjWNba7HtDnsTUEZTnbZE08G8Nv08EIANBaN/06b 1eqcNS2ijE
 TvXKg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains a fix to make ecryptfs take write access to the lower
mount before it changes the lower filesystem. The VFS only takes freeze
protection for the ecryptfs superblock itself. So mkdir, rename, chmod
and friends could change the lower filesystem while it was frozen.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.ecryptfs

for you to fetch changes up to 617629a273869c8a7f3d786361bff59c4a600c74:

  Merge patch "ecryptfs: freeze protection fixes for ecryptfs" (2026-12-11 22:12:32 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.ecryptfs

Please consider pulling these changes from the signed vfs-7.5-rc1.ecryptfs tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (1):
      Merge patch "ecryptfs: freeze protection fixes for ecryptfs"

Drif Abdelmalek Mohamed Said (1):
      ecryptfs: freeze protection fixes for ecryptfs

 fs/ecryptfs/crypto.c          |   4 ++
 fs/ecryptfs/ecryptfs_kernel.h |  15 ++++++
 fs/ecryptfs/inode.c           | 121 ++++++++++++++++++++++++++++++++++--------
 fs/ecryptfs/mmap.c            |   9 +++-
 4 files changed, 124 insertions(+), 25 deletions(-)

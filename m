Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909477;
	b=jvbwzG0dEveoWm49hEMud+PUUn5f/uPJPsN4YfQPj/ZBZKB67zQYo/EkwKGzMHMt0zQ9
	 Oc2us0+OyRh6sqr/EGJ1icaF6jEXotWCizjQB4U/wDv2fWHUz0qC6dJIsonXVyYcA70uu
	 TMeyOU5dUPgPSxphxy+Qp27NOQu5c7OAI98dVC9HovzP4LbpDf0nQi5egLvMbHggZOvjk
	 MOBxnuaRRyPfipA/D4HCrwQi+s4APgcbrINmyUgbZFJzIFjHjKUievmwXRLWlw9Htw8sQ
	 MU4RRqH7KD2+IEKLxZeNdWNHceQ9Cp9wcj6aGmdBKpATnNlsnfr5y33KjM9ctUTFpGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IfY+dLgTKv+8pwUrW3ouEwOnfNmFF/g+Z9+287D3stw=;
	b=0WUonRsypIjfKjvgbXHesM467pHpcN8S356FsxxXN8SZu/aFNP2KTrqxyi+YMd/MiRj3
	 /loBjqlW0nv4baq4H/BYplJf3eVi2dxdnC+/SA89NOIaSkt0MzOUNH/Z+38OB8IMGYG3H
	 0Prk1l9eG77pYNI929EvUVwBG6XQ6HvayoLKaFGXTst+Jper+3GpO80S4U/Fcx+8SwJGC
	 j3Q0B/Y+dDRwKlLVF+R/NgnoY2/nOCBaRJeN4aVh8vmocCUlYv+GGI4JzfLeeQQALfaKK
	 W8FqpTfbPTt9RjWgok/TR+SKiEHTGIS6cH09l581ZJ+f7+Y07+UtJURbiv+xc1okV6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vuq6av0Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66C9606A6B3;
	Tue, 22 Dec 2026 03:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vuq6av0Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484A81F000DB;
	Tue, 22 Dec 2026 03:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797909477;
	bh=IfY+dLgTKv+8pwUrW3ouEwOnfNmFF/g+Z9+287D3stw=;
	h=From:To:Cc:Subject:Date;
	b=Vuq6av0Ytey81hWDYgfZtqXe8rAIOfSeXKJobeLjjO9Ro9XUOx8LjgHUqloCU1iwH
	 oeFYQkXFyPUr9Uogjk09V0IvisAS3eZg+efN/lx8pHVt42DKnCoMN1jc8UXjZ5bSkN
	 i6HXiggD6k6tt0RVrQwOyeVj//4R1Ha3qmckz7lXOOoRyh//qZYn13W+7KY5Z0VgtW
	 GNO8tvRO2shL5OKr0noruyOtBkbnTZUfB/RPuO/Ga3Om1VoXAq0ZmbfUgwt9STyOUr
	 urf2dq96KxgshnRD4TjVypDa3RCFY/wkE0ODXqVWtL4/JM/R7uqMCfwsrhX6KYvkZz
	 p0hhTyQDB8GXg==
From: Eric Biggers <ebiggers@kernel.org>
To: stable@vger.kernel.org
Cc: fsverity@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 6.6 0/2] Backport "fsverity: Hold inode lock while building the Merkle tree"
Date: Mon, 21 Dec 2026 19:17:49 -0800
Message-ID: <20261222031751.155245-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series backports "fsverity: Hold inode lock while building the
Merkle tree" to 6.6.  To do so a bit more easily, it first cleanly
cherry-picks "include/linux/fs.h: add inode_lock_killable()".

Eric Biggers (1):
  fsverity: Hold inode lock while building the Merkle tree

Max Kellermann (1):
  include/linux/fs.h: add inode_lock_killable()

 Documentation/filesystems/fsverity.rst |  8 ++-
 fs/verity/enable.c                     | 80 ++++++++++++++++----------
 include/linux/fs.h                     | 10 ++++
 include/linux/fsverity.h               |  9 ++-
 4 files changed, 69 insertions(+), 38 deletions(-)


base-commit: 92d8838b168bf8ed26c1ac4cc2704287f121cb75
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909563;
	b=eqHx+tQURuy9Dx3np3ZKmahPXJ9ZKAN8D2MgsXUAF3vW4ZN5c5zXf5f2CoRG/UzfX2pL
	 qf9vM+wKyoit6/oj/ZxzfMGyQo5Yn3aCc2ix+n9JwJ27As4cM07ii2oyJ4SylwXrZ7NYk
	 Ldz0U29/2BM9xk7nOYYoqYb5vy/aauB6uQnYIGWqbFhKnmFKHgm1YtUFTQ3kcjjS9E9rh
	 HtvCgChlQ1+Tl+TkUvfQNXgIKUYkBFY4jjQFspAce9L//tZI3XZl3jkTMXHQL7Et/LTz5
	 qwKNkDJ5FXrbL7OLJVa+nSI11bzWJKloKHn9x/OT7sF7mV6tgXIv8T5/g30Ct9gHKGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0RpRU2CE3NGlTNQlvVxYMUHudR+7+SbJGYJBHl3+pKo=;
	b=N6FFLTQAXShC56Zd8s4cAy3NCW8W/j/MJD7lqKQoMcg9+Mj31lBBpKZnRIBv8+dU/3cS
	 1cu7tH2N4UhZ+96V5j+rMqTfnPSpou8FzptcLH6qnEQ7j7rXAmpbH33hcvptWZKcvSnuV
	 KzyMLJNYr9+flEmD+Jl6ixhFAlARaWoCPRrFSeY0jnwyceaRxMmje7l0CVHH8j2YXAG72
	 TthypWk9r3vXwT92Np2A46AUpqlUDedoeqqnCQoFdEZFOVrMBJhUZg2SKmz+dSntIG6ct
	 rJsuWvFa50FikhP7k1QloMeFmhGGCqI0Kl9yrTgalKncdcgbyvf9z/bHQ+4ckSL1LHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y0LKj/ec";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D78F606A333;
	Tue, 22 Dec 2026 03:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0LKj/ec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E973B1F000D9;
	Tue, 22 Dec 2026 03:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797909563;
	bh=0RpRU2CE3NGlTNQlvVxYMUHudR+7+SbJGYJBHl3+pKo=;
	h=From:To:Cc:Subject:Date;
	b=Y0LKj/ecsN+jsR54guTX6JTc40dLbS/HMjjZnIX+M/ZOu7OBvAPAA9kFCBq+l0Au8
	 6YBL0a6raCinncLuD5HzFfxMqLKfTRurs83QHo9ASgtsGSfqZMWXS7FI46jUz8mXfM
	 NIA42GWrYbuK/o857FW35joWMi4LYoo2hVpSP9ta0cg16gMb4UDee3JUh5eB9WjQzX
	 2kqL6dIm2HrLxkCbfKeG3b7DHfzh3226jZWcJizGGxPdnaXgBJn70qCNE1phN5+Ri8
	 urKFv7oSPUK+f7b6EAdX4jDlFdAiYf2Oa1qiiJfoVD2DOzfk/i+jEoCgarAkn+cMpA
	 jh1GFRNx8GowQ==
From: Eric Biggers <ebiggers@kernel.org>
To: stable@vger.kernel.org
Cc: fsverity@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 6.1 0/2] Backport "fsverity: Hold inode lock while building the Merkle tree"
Date: Mon, 21 Dec 2026 19:18:46 -0800
Message-ID: <20261222031848.155310-1-ebiggers@kernel.org>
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
Merkle tree" to 6.1.  To do so a bit more easily, it first cleanly
cherry-picks "include/linux/fs.h: add inode_lock_killable()".

Eric Biggers (1):
  fsverity: Hold inode lock while building the Merkle tree

Max Kellermann (1):
  include/linux/fs.h: add inode_lock_killable()

 Documentation/filesystems/fsverity.rst |  8 +++--
 fs/verity/enable.c                     | 42 +++++++++++---------------
 include/linux/fs.h                     | 10 ++++++
 include/linux/fsverity.h               |  9 +++---
 4 files changed, 38 insertions(+), 31 deletions(-)


base-commit: bba45698ca6fbf59c8640ade52f99d6085ef2b71
-- 
2.56.1


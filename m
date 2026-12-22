Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909478;
	b=IeUcYdngmdoCK6wcWLFlQ3InEOAc+iDDSEkUkdoPmJ1vIjVDq9e+nCCwSPOF0oMOgcgd
	 mjJBNWDe9rQ4L6u+0HWtukwNd0eDXRIyoYM0wq2lhYpgDHMlD9Nyl+aZHIsX9lC07wEW3
	 009v8J1+5hZOqgLNQRNqOiNIKSdeb9eZOH8OV/GCGsXJ5TZYQSRYCZ+OGMe3D2gEOBEWa
	 dn+19UdjrUTn63+4Bn0u3H4uZvdPaxiByG6ASwNGqP0/uHpHdr3EtNFCMjpKnp8QccDEy
	 tZ4O9ISEduIkGt6TQxhj9GaygZL1XfbppEh3x9JPz5Fzs7822bIyq9qioRcFAyeZ5bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yTPc4GlFRXKynS4XH9DBHNMbHrJV5cCjDHfLLl7zoz4=;
	b=R47Fd8xWz2gLISHtMTJartg5lsbxmflE4o4mzoMw5p8zZUnkPFhAlEY3plyrKkP0u4ue
	 YZhrJWMXAs6IY3oQuCUr+zQcRnWvTv9MLoo077Figf39GzBMf7jxdGna/n/ucmrwJhMeJ
	 13bnGIbjr/3JGxPzbZkqJusIhr0XxKRKYDM02NVMiVwpJgJ0JSSllFEP694r/7e8k4Da1
	 vgbGcRHTuR2s5PH5o4kYQJkgsnhsz5EzpH7+LXoYCyIR555APfmqdG9sRAeMeBMWwp5g0
	 G/2EEvoFviUsGCUfRaPSHKX4+OI8vRWZE2yXnMu5dhnWG6WG1PdEt7zDuX2WpgLJ2uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU9x7daS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E0060A261A;
	Tue, 22 Dec 2026 03:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU9x7daS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92E5D1F000DA;
	Tue, 22 Dec 2026 03:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797909477;
	bh=yTPc4GlFRXKynS4XH9DBHNMbHrJV5cCjDHfLLl7zoz4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VU9x7daSLZlAXPoXtJueEXMFnK0xY7RDSxOYj5gZmplZBEe4BH5mGCtfPvhO2lA/o
	 Uoz1Sf0f9rV/T3Bmn1pMzlzNl40ZS4ZrYs2QjB26Wxnx14380lTGA3OFEgzN0/VKiS
	 PmEgReVfVzvqs3X+te25ap+ck6vQCNSlFWuCUJ7FsdsmyOlFnDaShOWTcn26GOByMo
	 l0tDtGUqC8t9tKXRqSQGwWGtEhxuudiVsaCehzJwW7rlbxMvyPFDlhbdlxEnIS52CO
	 vwfz0Suht/QWduKXlWPbPbeLRsy3vkGgJnHbtGMyXub3L9aHF/AlkOdxqnaD5hh9K+
	 7rJDUGs9l6LVQ==
From: Eric Biggers <ebiggers@kernel.org>
To: stable@vger.kernel.org
Cc: fsverity@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Max Kellermann <max.kellermann@ionos.com>,
	Christian Brauner <brauner@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 6.6 1/2] include/linux/fs.h: add inode_lock_killable()
Date: Mon, 21 Dec 2026 19:17:50 -0800
Message-ID: <20261222031751.155245-2-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222031751.155245-1-ebiggers@kernel.org>
References: <20261222031751.155245-1-ebiggers@kernel.org>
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

From: Max Kellermann <max.kellermann@ionos.com>

commit d8c5507cd140d9471472ece673e70250b957c595 upstream.

Prepare for making inode operations killable while they're waiting for
the lock.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
Link: https://lore.kernel.org/20250513150327.1373061-1-max.kellermann@ionos.com
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 include/linux/fs.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 6c1628b4aa9ae..47517cedd9988 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -806,6 +806,11 @@ static inline void inode_lock(struct inode *inode)
 	down_write(&inode->i_rwsem);
 }
 
+static inline __must_check int inode_lock_killable(struct inode *inode)
+{
+	return down_write_killable(&inode->i_rwsem);
+}
+
 static inline void inode_unlock(struct inode *inode)
 {
 	up_write(&inode->i_rwsem);
@@ -816,6 +821,11 @@ static inline void inode_lock_shared(struct inode *inode)
 	down_read(&inode->i_rwsem);
 }
 
+static inline __must_check int inode_lock_shared_killable(struct inode *inode)
+{
+	return down_read_killable(&inode->i_rwsem);
+}
+
 static inline void inode_unlock_shared(struct inode *inode)
 {
 	up_read(&inode->i_rwsem);
-- 
2.56.1


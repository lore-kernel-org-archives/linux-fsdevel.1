Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909563;
	b=N0v1GwSFDdPciy2vSI4Q0UTbcG5zBW09KL2GrBc6cY9cTrxpjciZ8tlmytY6L5DfOs0D
	 O9DHX0VHVuf9PMd2VCQEZnK2nEd78+GB8JpK5Ey+O9LLSs0TWWO4QjPH1uFbdW5nVyUyw
	 ooUtxACW+g63Xd1HYI6de0Un9W+xCDwRzTny1ySOCEN1xq99al95uszdH9BXDuL2rXDrw
	 M4IB0jFHdeIW0HsLbi9Gx5IS0Doowwj8jzDg/WlWE1e87Me1TW5VIAPrZpGMaaG1IpfYO
	 RRyGUGksmD5Y8auE88IldKThY6qZyxXXROx+KUULv2VnG1sZ1lTCrTosJz6YctP2wPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pUr4aMheQV5ruJqNDDot9kL9nhoexKybri/h+Sni22U=;
	b=ECcBBbTlVfx6WHBodbjO+/CIHQlntuBKECfATWb29AE9cegVvHdLpAdsF0/Kn7Grr5HT
	 52uyfuASR/Ujw1pwcVGeepHpg5cUHBqv1jhnFY1f9hDyZtwEQwf49FuDPwrpY09j6BYWz
	 7CMrjDSTY3Rfp0gHqHL8BuJbZyp0dAOchNtQk4ZyqyJYxLVFec8EYWZKBasncPha8mD5V
	 rUDLHakEPFENfcV2/rPudgzxijSAsOgTe5ssGC1cfK5dO9c8e45ZVeaDlqvimZOpQLrsk
	 //WM0bcvsP2kmjsoFGlLgm4Bez5EGDQAVSbJco3MrwQDHH0MtFNyAjXuU8eLNcy+lSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARpR9hIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBAD606A336;
	Tue, 22 Dec 2026 03:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARpR9hIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE7B1F000DA;
	Tue, 22 Dec 2026 03:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797909563;
	bh=pUr4aMheQV5ruJqNDDot9kL9nhoexKybri/h+Sni22U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ARpR9hIRjJftQZwwABkULixaN5Ra6r2kE4MegMz78RyOjOFfdowoSStajUrN4Wie/
	 V2t1CHA6JcrvObSGabEB5pxovAaxz0U+HjR/QUcbEep288UpZwo9yW+9V+Mhgx/czA
	 fqKl+0V9lkKlU9wrnw29N59JaQlpHGj1HDuPfoPjHMjDN2qc8SaVIpuslquIA5sdRc
	 TSQgrXCHPxvemZw0EGbXer26EwgieCkTYfwjjbCNqrS+gY3kMie3WLvmm7onlSsNAT
	 iebgDFiLMJOXD9h2MiB7h1doaMwIZn9VG3QmkGJfoJXVncgaZGMsru57qWszC6fld/
	 asKICvqMHf/sA==
From: Eric Biggers <ebiggers@kernel.org>
To: stable@vger.kernel.org
Cc: fsverity@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Max Kellermann <max.kellermann@ionos.com>,
	Christian Brauner <brauner@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 6.1 1/2] include/linux/fs.h: add inode_lock_killable()
Date: Mon, 21 Dec 2026 19:18:47 -0800
Message-ID: <20261222031848.155310-2-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222031848.155310-1-ebiggers@kernel.org>
References: <20261222031848.155310-1-ebiggers@kernel.org>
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
index 02b4dfa201122..7113b2556362b 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -766,6 +766,11 @@ static inline void inode_lock(struct inode *inode)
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
@@ -776,6 +781,11 @@ static inline void inode_lock_shared(struct inode *inode)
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


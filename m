Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714534;
	b=IEbIjNMboz0l7Y4dVxnEGjdlZ7edG2z6+Ukwv56Tzg2fnRZCLHP82937PpATMrITp+BZ
	 1+FEiIGvz/v801ZT5iBMQ7dfztWzMCVBRY6KMq3MAeU9GlC2hYaRHV7dF0Z+kBbBAgx6i
	 frtB0S9BNg1bKrN0Z4weNbGi6nNvlJJ2cJzpNP7Epwryj0UjZp41DjtzBw2NAPac+tKKE
	 3N13Z03+5gBs/53sp1GLIIULB8hkS+Z4NbgrPRZ4nyamCSZ1O6VNB4LcQmhFdQlpJuTTW
	 bOhmKjep2d8bjckCLn7XH462Lj3K09TByEbzg2bP0kCOYAGb+lrn7sV7WL6wZnOXJrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714534;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nrAVXbLbkJmy7OE3QfQNaG8BFjYWM3fa5A6sO0vhd1Y=;
	b=U4yUvPp3dTF7Za9jkAYwaKmDPIrjy27xud+t2ZHAsdfZ3Tngxwh61tkwmr+QVwJO5Yg6
	 7h+/VtZPNLvp/iIbs42mqrd20B3dSQGwv6BROJ0VUU1r0Det025wgDu9gdGkKd+QUx2Qd
	 nuj6Dj2cRrISJAoCaSYhF7S80h0iAWbRn/JeQtFQnzNt/KQTIeCJ1omLEoOQcMrLxc+D5
	 kYge6JNjc9rj09C8Pc2NlyjQ7AQcP2z2pzkasqE6JVGkHY3pM3q0MZ7wJ5Tb5jrd2GJZW
	 8WI3ekR/oAkC+dk/zWPthUBNbZOFPK4rrA/nFupmTBqp8nmTUJuy4rd3CxjzmiDFIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WG3uzjfe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D4A606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 07:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WG3uzjfe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E26D21F00A17;
	Tue,  8 Dec 2026 07:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796714534;
	bh=nrAVXbLbkJmy7OE3QfQNaG8BFjYWM3fa5A6sO0vhd1Y=;
	h=From:To:Subject:Date;
	b=WG3uzjfeyUVxQ4Et8tDj1r2JqVqkTg75599p236jUKWebudPkfvIbfn5KtiMaqlU2
	 jP4+OK3X+j6IOaEGFyq0J2fIFrXQ+odsmzVZCGDMykDNupjjLAeU+bJ/NqJg2ML9x6
	 OMgQ+JrmEWwVUgsa4Y5AdXWuBGMU7/rTkua5X0LiTmqdb3YGGsY+fLcgv97XBoHXCn
	 menGk2uRlxZWDmX6eWyO9+b7gq8gvMx1ggqwnvqqcYMotTGeUrnZfA3C1gYUyWBLrj
	 TzgvdMON5aLb6u0IxDU72d8EbcNy52yMvCStZnDgDXeZfovtbnyQrEupXh7Za2HPyg
	 qT984YMTZoQBw==
From: Damien Le Moal <dlemoal@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] fs: change wakeup_flusher_threads_bdi() to a static function
Date: Tue,  8 Dec 2026 16:22:12 +0900
Message-ID: <20261208072212.370891-1-dlemoal@kernel.org>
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

wakeup_flusher_threads_bdi() is called only from fs/fs-writeback.c where
this function is defined. So there is no need to declare it in
include/linux/writeback.h. Change this function to be static.
No functional changes.

Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 fs/fs-writeback.c         | 4 ++--
 include/linux/writeback.h | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index c96b1da40679..b5898958fe38 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -2629,8 +2629,8 @@ static void __wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
 		wb_start_writeback(wb, reason);
 }
 
-void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
-				enum wb_reason reason)
+static void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
+				       enum wb_reason reason)
 {
 	rcu_read_lock();
 	__wakeup_flusher_threads_bdi(bdi, reason);
diff --git a/include/linux/writeback.h b/include/linux/writeback.h
index b749a9a5a5ee..da10554708bd 100644
--- a/include/linux/writeback.h
+++ b/include/linux/writeback.h
@@ -184,8 +184,6 @@ void writeback_inodes_sb_nr(struct super_block *, unsigned long nr,
 void try_to_writeback_inodes_sb(struct super_block *sb, enum wb_reason reason);
 void sync_inodes_sb(struct super_block *);
 void wakeup_flusher_threads(enum wb_reason reason);
-void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
-				enum wb_reason reason);
 void inode_wait_for_writeback(struct inode *inode);
 void inode_io_list_del(struct inode *inode);
 
-- 
2.56.1


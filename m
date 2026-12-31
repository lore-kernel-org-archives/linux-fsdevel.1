Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736815;
	b=aZVfkE9Hdh552zrwzDmJzQk2wB0gChh8RvrGnYf34whhFwIlcup3Wd2hYUX9KpX/QsCZ
	 q8GpkTT7TztsobL2VG+s+I5mPf1q0XDbB8ZIrLZ4FStZZeCYwisCQJVcIcgXGOsxU1s5T
	 kKGHs/UMZ5va4fcMEfnjcToUpW6lh5KndHYK6Tq4N+NB5It5CB/HNJ5ktJLE4Sfyd64/R
	 WTD3KRaQ/V905wS5P3blywEPhCwUk7RnfG+0BTCJZwqcTKLBH6l7NbAmkGaFlcFaL3GL4
	 uggohbfODAtWFC0ihCYbpkCfTVMSolvXDn1AsugJF0yQAokSTrdFOz36PW0xUq+kQWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736815;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QnLOI2Ko8EhJKK3MLTFWiQh4zYSmj/4Ixk1Ghv2b5T0=;
	b=1zVBibv+db7mCQ2ErueysnCK5FlSo/scrTKKr+LyVEGRwF98M79Nm8PBd9TelQAav81S
	 rTc9+JoXCoDc+9ZodIDJhIVVZGDp5SPSXGtSk1CUtfSfecWyL9M5gXsScpE2BRaXA4RJM
	 KLdTM9DlSAY1sf8jv4VtvxFQBdJ2GmEWOjVsggMvKbkAm/ZD6Llj8yDqrSScMbIfyyFWk
	 TqtgXaYX1i2gikPOp3pWpbGY7npD0o+0/19peSHUnU9N1GXyYCbs5H6PG5bj940aO1iX5
	 mG3c/ADZbDLfP9QpkryZf3Vj1UBjTSF1ysxFKhePfvO9LulZdxI1J1WQ9yFlL+E3sJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9rocOrz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC398606A696;
	Thu, 31 Dec 2026 17:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9rocOrz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0AD1F000D0;
	Thu, 31 Dec 2026 17:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736815;
	bh=QnLOI2Ko8EhJKK3MLTFWiQh4zYSmj/4Ixk1Ghv2b5T0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=J9rocOrzEXx8L1NnEeOXtQ0AiPOinr8Y3dZoIs7f5WspEXxUO9xhr1z67b4e9rzoA
	 YYAiIg+YpkO8KnsonkOtUajXL3KYofmmyUCsMi+rF+wc5sVjWCFdCLvxZoRJgGi27u
	 MAPPt0Kybqi5syTKzp0nDZWdImuXH61vGRVxzpZ6R75zcCvgIie/n+9j8DNvtJQjGQ
	 AFk++Egoy/WO5ZQSo7ll4ejgqJhS//fUnG0KsBi6r+uZ23Svb2ijHmPhBj70gUUwrJ
	 N8AA1y11H2aacpSTidrFrG0CLKkFSNxDs5UgpoO+jr1FsrWcvouyH5cHinDJdzHTT8
	 QdapJP2e+64TQ==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 31 Dec 2026 18:06:31 +0100
Subject: [PATCH 2/2] nstree: move asserts under ns_tree_lock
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
Message-Id: <20261231-work-nstree-remove_race-v1-2-c1c90ec04116@kernel.org>
References: <20261231-work-nstree-remove_race-v1-0-c1c90ec04116@kernel.org>
In-Reply-To: <20261231-work-nstree-remove_race-v1-0-c1c90ec04116@kernel.org>
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-106ec
X-Developer-Signature: v=1; a=openpgp-sha256; l=1813; i=brauner@kernel.org;
 h=from:subject:message-id; bh=SyvuhOhbA2f0Fn6GB8CpAk4bWjr+GLgHUfrJfC3IBc4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrNouddk43y/ugjClCG+GcxSVoXoTShq1/xzvV/
 l2Xtpz2xnyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCazaLnQAKCRCOsFbVPuyx
 LbmmD/0bK64UZgMhyP1Jzc3kjiKFgHcXAMSghV7ICToDK7g9YZWhy+UaOtJVArnbE+EynxbYx10
 FCFt5tHTO7jbcmac73gKqPXPc368Ki8/HJzm1B8Wxoe2VvOqJ7HFCcmaehweOiolrj4/MigBYrS
 rBlyCA2vbacYj8Zf5qMeHsCVD+t2p3fnKcFKeoiz48S0gZHI4RqY7+kuaDjr69bmisBfqyAW5S3
 /65rijPoDiSkgroG0Z+58BNWWQmM6feLE6y1kJfUTXmmm7g2tf/GzrnpjS6aG50/HYObNZK0xI8
 OqL1ogVkqKY/ORO3eEByZpG43ZJbIijTj9iPSeJp0aW2/ie3JNd7k8tuEVeM9uPaNUU1HJMH7jB
 eLV33q5m36f8cUP63PLzJzAaJttZELMg4E2e3g6EpAv2NCVXyBlkhvJC9TpHMNABQs/Ownnpo3t
 bMdCOI1RVIWmGHVtnvh0K8y43DHXZ6sJPUH6PKLUjO7XR5d600N3Zy8m2Gt8uqwGZl9YxgBQkWL
 yBC6ERVK5JBBzjryj+pILd2IFmdpTTCzTj6r6HqjQEatz6mzIFxtChGKqlYz+10kq++4vN4FS6C
 Lo8DGkG6TdvDC69nKqjZo8XX8u1sPI4aY0AqUWpecT6+qlsEYl2YUJSBJ+KgdyfCbV+z6Ijrw7Z
 E6aZ0PbUQsfg4Xg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The asserts in __ns_tree_remove() check the node of the namespace before
ns_tree_lock is acquired. With CONFIG_DEBUG_VFS=y KCSAN reports a data
race if another namespace is added or removed at the same time:

  BUG: KCSAN: data-race in __ns_tree_remove / rb_erase

  read-write to 0xffffa2b6c134fca0 of 8 bytes by task 1549 on cpu 0:
   rb_erase+0xc2/0x680
   __ns_tree_remove+0xa6/0x240
   free_mnt_ns+0x64/0x90
   namespace_unlock+0x344/0x360
   put_mnt_ns+0x1b8/0x1f0

  read to 0xffffa2b6c134fca0 of 8 bytes by task 1551 on cpu 6:
   __ns_tree_remove+0x3a/0x240
   free_mnt_ns+0x64/0x90
   namespace_unlock+0x344/0x360
   put_mnt_ns+0x1b8/0x1f0

  value changed: 0xffffa2b6c13522a1 -> 0xffffa2b6c1396ea1

The race is benign. The node might get a new parent but it never becomes
empty because of that. There's just no reason to check this without
holding the lock. __ns_tree_add() already has its asserts under
ns_tree_lock so do the same here.

Fixes: 885fc8ac0a4d ("nstree: make iterator generic")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/nstree.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/nstree.c b/kernel/nstree.c
index ba5743dd4f17..24d0f9703806 100644
--- a/kernel/nstree.c
+++ b/kernel/nstree.c
@@ -235,11 +235,11 @@ void __ns_tree_remove(struct ns_common *ns, struct ns_tree_root *ns_tree)
 	const struct proc_ns_operations *ops = ns->ops;
 	struct user_namespace *user_ns;
 
+	write_seqlock(&ns_tree_lock);
+
 	VFS_WARN_ON_ONCE(ns_tree_node_empty(&ns->ns_tree_node));
 	VFS_WARN_ON_ONCE(list_empty(&ns->ns_tree_node.ns_list_entry));
 
-	write_seqlock(&ns_tree_lock);
-
 	/* Remove from per-type tree and list */
 	ns_tree_node_del(&ns->ns_tree_node, ns_tree);
 

-- 
2.53.0


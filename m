Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911414;
	b=BzjycDn0+ZURMmLisRJilQciiNdUuWXWuLQEdaC7+hQQQg5cWCOkGAVeu0fBE5RLRzT4
	 7NfpFbebH2GwIatwb6ohB1WiWbThjsi6H9l1BMJmfpuG9rvhVxLDrFYKGWyg8tvObEiPd
	 B1OjQLfRtHxSpsXv8J4MRkZncFvaRw+cU7MEnduvEr0ZDqNY81cIeg8126oXW7nEqA53z
	 LzCq+6lEcy3baVD8WDYvh3Y2I/jGIQ/zPkNjWhGPOpxFFhsiKhEJWKP+QATh0SkcjJOMi
	 Xmr8MbY2aBDI4TgyTUwGb/J6eHCwPiG+MpOEOblEl1ffbd/3DWbtNAozh3I+852ahkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911414;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kxRmWV2peopERIRClcHxA8n3KO3V2q+hNKE2r1sLZ5k=;
	b=lJd/5dWDSl8nkYu+63cDfbSCwZNTSx31DMlFPuN45onMSliKF0qpF/7kNk5pYGdKdzrx
	 lujSRrlfGoeZFMqNrStG4sKzpK44xkb7+JxUJt3yqjO34mPFoCtNx0RK0m3h8o0ROB7+t
	 n9zwz1PTb02tP88LqxubiMIqyRZn3mfY57Kn7D2WcsL9rm0fuB1UynvxTurKZlGVTOgmd
	 GvAllhX6JNIaZez0GUfVKVejz0VQQMCNfhzKDWyTu92T/UnUKIictXlWNBT8PasN34+9a
	 R0SffkbdQm2ctNj5UZLcAnzLzl/iNdfNhydi9YLLKmBE9TutGrVVn2VUrQ3RST7W1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+WzRYNO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CBF606A32E
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+WzRYNO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75E7E1F00A14;
	Thu, 10 Dec 2026 14:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911413;
	bh=kxRmWV2peopERIRClcHxA8n3KO3V2q+hNKE2r1sLZ5k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=H+WzRYNONrz3gwFyvdUoJTt85QQ8wudwJoIAEUA0R3NuBo/xcFb0zAOIiEhPa1vv+
	 r26dEy0iYEjYz6sLnLRDE77bV8qRUhxoWG+Ip1CUMJOvA0r7W/I9rwTrhvRR4zXLX7
	 zNZ9dz2jPSe+oy6HyiGSO9Z+1Nre7HmDwuQAHsPVYfAUVnOgir8gt1s4YwLP961K2y
	 nSs9WdxKTCJWk7fryoznS13t6LWQA6RxfJBzAPWbSrNPLBAjNNKh9fP/WdwfWVQTrL
	 beuYzmING2lewO3bEmVnPZ65UPRCAqlPaHuRJQy7fUPVGJjBJn/7+hyqRYunMxuoF/
	 bsHvJjFarzJNA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:38 +0100
Subject: [PATCH 24/32] ext4: mark a directory when it has ended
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-24-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1461; i=brauner@kernel.org;
 h=from:subject:message-id; bh=5JnsOzX5+zsowijoMjLauDRmrgmV5XBgPgIjdcqK2Bg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrD2Kn2zY/iRRnaZTlOyG2TVZrRgorpqwRk/5
 uoj+UfWjmCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw9gAKCRCOsFbVPuyx
 LdthD/4sicxIf9qPhpYkeoouLc+cL1Imoa2WcwoBFS9nJZKfsGH8F1/paZ2XBG30nJxET9RIn/H
 A2Hal2PFL5ZQm9JkGTP9pNawhBs+MiZfewn94bLGjT21ouWeHYeS36anxhEuKwrsydgTVJomn9v
 uDeI4aJVCu4XQd0Nycz0dASew2x+zWnso2EH22dh98T2zmEsCv6X4gzd4ygyobYjmg3slB5xu4v
 y+2FfDjn2quJgmu9muRJOvWOQ6g5CSaEYWbODOY7yxMvsUtJuJFnQaEN4gO0/BPPeFUi6uDGk91
 2HcuNCn+qWnUbscWxzICTsuBnZyM0Uh10ilpqiLWDBbzDp0EkHUvNgWzfXvjq981gTDubhWcOFU
 /bP1556y8Q0a9k7xDlZazgm2+d6BgQwNdTt+GxReJ9X4YG0d44YXO1aAG0nfpK1ZTU6o6AnCo+N
 ok7gAkS46UYitKHUi2n5D1M435s+VJFhqmb3cpkpgxhB6CNA/v6dv9ct2OkWj+CunI55pNkoS+L
 MJLD2rcR/nLL5AldWLcehfxSdYY3yNq44RBYg6sfErYr9uLC6LBLfkZrAL8kM+WftiYAm7h/JaK
 vEMVRzv7zwkPVQKHd1cWXei8feva1ZTudIdyn2FPIpm1fg4J3lNTV2rbw0wgTdFdslWnlh5plHb
 ed8tNcHeVzuxl+g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

ext4_dx_readdir() parks a directory that was read to its end at
ext4_get_htree_eof(), which follows the same rule as dir_eof_pos() for a
directory with FOP_DIR_EOF and FOP_DIR_EOF64. Set ctx->eof there and opt
in with both so getdents doesn't ask again.

What userspace sees doesn't change and ext4_dir_llseek() takes the end
position of an htree directory already. A linear directory keeps its
byte offset at the end as ext4_llseek() caps it at s_maxbytes. With
dir_index a directory that outgrows its first block becomes an htree.

The place is from Linus' test patch (cf. [1]).

[1]: https://lore.kernel.org/gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext4/dir.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ext4/dir.c b/fs/ext4/dir.c
index c82e8e6da2b7..c2cc241ddc51 100644
--- a/fs/ext4/dir.c
+++ b/fs/ext4/dir.c
@@ -639,6 +639,7 @@ static int ext4_dx_readdir(struct file *file, struct dir_context *ctx)
 	}
 finished:
 	info->last_pos = ctx->pos;
+	ctx->eof = ctx->pos == ext4_get_htree_eof(file);
 	return ret < 0 ? ret : 0;
 }
 
@@ -687,6 +688,7 @@ static int ext4_dir_open(struct inode *inode, struct file *file)
 }
 
 const struct file_operations ext4_dir_operations = {
+	.fop_flags	= FOP_DIR_EOF | FOP_DIR_EOF64,
 	.open		= ext4_dir_open,
 	.llseek		= ext4_dir_llseek,
 	.read		= generic_read_dir,

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911399;
	b=Vm95w+y8+HnJSTsXsW3cq/y+5uTyN686qfN7Ybqf/nAA8fmIKuJejMVKL3folwGUo7Hv
	 xsEs6EyLhVb0Ypsyo5dC5Ffc1yB3PFM+Lp/mCWFkrPmIOUvPARdu1qdmVjDqBWJvLPSsv
	 S6vCJ8u4cytJkaO3+Qb7nfpY+b4FMDVj8I/L9ZR8etg0ACsOT5PfeiN5h+QzOmSF+n+Ao
	 tRQTIHkcCORbhV6DYDRamJoT6wKTRgc8fUjCwSufSgClVnAq5V1J22WZp9MLJDhoj0naI
	 eJ0+CH2EVSsMABBvGA0XNDThuxi2b4DWNGKjK4d9W6z0dfJP+MD2uJBTUmofL0tb1CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911399;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ipvsLwyfJnccACSr1Ptl30HsewHHq6ugdbXYzGUWnAM=;
	b=u9UNSDc/cMVtTM2JYIBpiSf9a2CKD2jdMRUPTY52B7/5aThLgx+iiDJ4BbQangTjUXwK
	 dr6/IyhHqqC1dcMrj00QkadDeRgCPWTG+y4Xnn8vW4k+4222BqxOxr5NpgPUrQYp27Acu
	 i7rm8Zmm0z1fTmgNggvz4Rv+7aF1F2sqlEqVR8MkZ929an+YIeyxCigIQIQ9J9Qi1mdaG
	 bDvU5Xv0kIsNcGYdaZ0OTKqJ73BeQj3h449KCbbEDeTOs1UVmwWz2+sZzMY62DTTouc0V
	 QpUecBY5ynKIcYkG32gYSOODHuId4C26g/lwDB+NqSLe0+MtDL+WS0RqVjDKl3lJZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJZxUmJa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96ED3606A33F
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJZxUmJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6ED1F00A11;
	Thu, 10 Dec 2026 14:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911399;
	bh=ipvsLwyfJnccACSr1Ptl30HsewHHq6ugdbXYzGUWnAM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SJZxUmJafN62ubApuZqxZ/Zxnvepe3UAf91EPeGHYq4bvddWW0aJvPd8YGrVaXDWX
	 u6dC1e2hC+kJcBiuX2+MUyzsxXOT8yA1eOhwp8aCsf8HYSp3FwV7EABM5Xv2l1+w0P
	 P7fKxdb1V0A+q44LF/dn+VMX91xG3XeAFqrJ+tl7CwCNBiAIG58dllwEkFzZncVU7Z
	 9LPxCXf/LWRkONUlK/PRTJNBymzEgVeH6ksLjDJucw63q48cNtS7FuVnPE/+psdMwD
	 q2If5Y8Lw/bn7aDVhRkOVJzrRKlhyEUUN6+jHS0/7Yo5am8vvHHgHEAhp+clsyONoj
	 UwhI+7mro5PwA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:30 +0100
Subject: [PATCH 16/32] kernfs: add kernfs_dir_next()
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-16-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1721; i=brauner@kernel.org;
 h=from:subject:message-id; bh=RVmNOuGZlniH5RPJBQvmBTifmxjuEzvwuTaDMzaiaUQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDpVWi5Ok71ldYZKQg2trg4l+MvOU7iJrwW+
 gWHuxLg5nCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw6QAKCRCOsFbVPuyx
 LZweD/4p3g9cDA96UNscrCOlnO4w/avuMBEfyEuAB2LO5jY892ZnHu1jyBi+wZmBYMy37nE5h6e
 caPv1k2LEG0UFi+2rYS8kS8WlnXNn5KGA0uBfxYJ832NQ3qFe1HtE8qO1xSqiqYxOTXbzBvGMMt
 tGuuNfe9TxVihw03/0Zei5bXE7GV8iCF1foHPZhNVY7onUogBVvRXb/CMLZ1l+Dp1ekRWpusrYg
 LmiOYsRhaZuyoXKGvrtFXbCFlskDdkseKs0SMvmOhHkRxC1NYQMw5+WDowjxKbzUuOb3ughI6Z5
 CF1kIG8x2/B0/WINaEdWtFEaPLwVSrHN8A7a3q6METN/n6KQPfWKFLKFyx2BQtvgaUsrdmg4UsQ
 Fx2i/JHkEPq2/8gT41V+qCHQT1360BhzbBv+JA4bvaCRQ8EtLGcawiMhEJtojkL0nzDAF6NPVna
 RBzCBk4Av15mbu9450fblXr52tIITIgCfBBbuzG+XuQIXt7py0xqKUgv5Fp9/1WkSyv1iFtyajz
 lqlRocSneYLWMoaKCWxKtdnB/vCUi66kKUhffMoK+pfHft5DTEw/UBGIZaixTlLGN7m2zEoVs3e
 UQHT3Xf4NppVi+++50ZOc4F9yH/uBnKkcCE2pq+sf/nNu8DbC1yyZuhfoXrqxVj9LgnK3fg2QF1
 ssQ+VEsXlbXWSwQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Add a helper that steps to the next entry that is active and in the
right namespace. kernfs_dir_next_pos() open-codes that.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/kernfs/dir.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 800af10d9511..3d8f35f9b074 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -1976,6 +1976,19 @@ static struct kernfs_node *kernfs_dir_pos(const struct ns_common *ns,
 	return pos;
 }
 
+/* The next entry behind @pos that is active and in @ns. */
+static struct kernfs_node *kernfs_dir_next(const struct ns_common *ns,
+					   struct kernfs_node *pos)
+{
+	do {
+		struct rb_node *node = rb_next(&pos->rb);
+
+		pos = node ? rb_to_kn(node) : NULL;
+	} while (pos && (!kernfs_active(pos) ||
+			 kernfs_ns_id(pos->ns) != kernfs_ns_id(ns)));
+	return pos;
+}
+
 static struct kernfs_node *kernfs_dir_next_pos(const struct ns_common *ns,
 	struct kernfs_node *parent, loff_t hash, struct kernfs_node *pos,
 	const char *name)
@@ -1984,16 +1997,8 @@ static struct kernfs_node *kernfs_dir_next_pos(const struct ns_common *ns,
 
 	pos = kernfs_dir_pos(ns, parent, hash, pos, name, &resumed);
 	/* Step over @pos only if it survived; @name finds the spot if not. */
-	if (pos && resumed) {
-		do {
-			struct rb_node *node = rb_next(&pos->rb);
-			if (!node)
-				pos = NULL;
-			else
-				pos = rb_to_kn(node);
-		} while (pos && (!kernfs_active(pos) ||
-			kernfs_ns_id(pos->ns) != kernfs_ns_id(ns)));
-	}
+	if (pos && resumed)
+		pos = kernfs_dir_next(ns, pos);
 	return pos;
 }
 

-- 
2.53.0


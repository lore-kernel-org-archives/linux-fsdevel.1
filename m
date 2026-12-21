Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892193;
	b=X4HKMHdft4U/tUsqZ3ISsz2dUi2YiyBJ6amTNVPTgX9mkDxO5n6HRc5DRF9mxfwCY72u
	 IgITztAXx3/mncsx2B+YOHFVkQzps0LtUbC0WlFWk8Ah2NkizZekWtgCYWVgNE30TaG5w
	 +jFqqeWfZiE9n+X2iyQ1862SLUxa/xcRFOb8tCk8fqYQiROdeIJWrGMQC5KHJNccJiPbM
	 BLi1S8WCmfgBDfmL7eexSTaPwelGbxGwm8MI5p2DsuzzR/lzCt1Mnt23fKJz6WEp3C7BB
	 IElJIuiXyGMLliCmgyW2gqKaqXumOO1cqEhrZ8hFTjqZrlKGx0b76rEm4T5hX/5YEJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892193;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7pr9X5V8XcfxlCf5z4kN9NnhL7Q30hF0c3Zv9wUhLsA=;
	b=G+FLEl7ilCw2rCw1KYo8nOXWN1+GnyzQMp7jcQQiheVahXvjZRinM3+oP9PZLXXYFfgg
	 bo7LKRiwfo9V7OdVPpMXNozhyVky6t3zpHHJEUMHrm8BZC9d/Maxh+uYGhrGBg/lhfvdO
	 xCLW8BaW9/reJ4s710f4u3m7JHDdmAkZI9BCLW7PFo/U1OIKkmJtMUmK/quYNUW8PFwUX
	 iBsgqov5Q0v2qpTgDwDWBUeNXq5pEn9129+Tdq/DgDIxiFE2YnsqybiRuPg/C2ODapuic
	 i8rCpZKM3XPAXWGUwDFAxFNbLpZ7e+z5yIzIJm4GbEo39RJQWopy60vfdcC2tFFlBAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hq/wHetS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB24606A338
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hq/wHetS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E241C1F000DC;
	Mon, 21 Dec 2026 22:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892193;
	bh=7pr9X5V8XcfxlCf5z4kN9NnhL7Q30hF0c3Zv9wUhLsA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hq/wHetSTiglasySnHgB2TpyZZt5R9fblZ2/beMghvxYs+oQY8iclmXkmPkjF1SaM
	 LLfNARzcNPJcObzN9piVxlxIfykXcvPrCDIzMoD5L2ZiYpScb8vRxC4XiVKQX2cmfH
	 PdyYLpLhUDisI72zLZElVwOaIobPSjteBc+yHyC79xM5+8r/Prsn5e9V//rB2QJQSR
	 rvBxrw9nmUsqABOMVVDDYebP6UPQ8ZFMtQ0/K6AN9ByytRJlFQewoxfQPDI0En8OBt
	 Raxt5JYBgGS7617BtjmuefCtNLh8LDqEjWuk6pOn+o4e0DRzvjEFxftlt01aodwuTQ
	 7CxlabywZRzyQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:38 +0100
Subject: [PATCH RFC 19/30] dcache: use dget_not_dead() in dget_parent()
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
Message-Id: <20261221-work-dentry-atomic-v1-19-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1422; i=brauner@kernel.org;
 h=from:subject:message-id; bh=l7ci0gW2RFogOCljok6cQy3sXgr2JwGjbjuflgFkVxc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagIsl4Gn3du2UyzOkKgijCke/vC/LLeYX4N1
 9JtsmtsohKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoCAAKCRCOsFbVPuyx
 LRiUD/9ftEF6FAJNWeL47nc9MSbVz3GO+c8GhTcxj/olDsks1Bc64T2DGaEr5mLSNwu86MKfCnZ
 KnKxjK9wwplfn8oUMchyRpOb+KGTb/068KEwotPTIpEwQ6y4ZUs/3gP1iEjTN21UaxwcbVCV3Sg
 2iJMZd1D3xGESx/TAlHSEIiqkHdyDCPRRopulVWlY0Ri9jUtfLu2OmmrulT2RwkSxjRZBb5yZpS
 d8dDovESb+kHF57JPgqyTgVNNtV1ALeHcezTpllwMYvWgiWiDZjdAIMmPRb0BEz0K9zBplyzdWD
 GWGGW4jD269PeDiTY4us9o9ypQca/8c4yqkMnbA7GGNDjlQSezXKZGGJ7QPFvCOtH1iM3oUKjrj
 4lIYQpcaBdRGCPmrGj3XYg6uirPRvyNp/subAGhMLNwd2q0qpN4tBj0pHpvQ+fC2Y6yYrsfmyae
 8bIbF16xdu1yRU/QnFD35GLq/xXcd4BsOBkbRGvvJZrQoy6KU5c3Ibnf+bGJEUJ+GbxXU96lhEL
 nmi0pswppZeBBZE9E0Beuk6JJCVL8XN8e9wdLxWGGDPfvTJnYmsZAY8BxjwwHnmDMGFK69ElomO
 5U6Eq4Q2DLezRQVfo1QYW3LXNjNcE7qtfDph+SIZtGkC5ecj6oQ1BXo+g9RflcRTRNtwtFDa1SU
 D1nZFLYNHjrtqzA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

dget_parent() tries to take a reference to ->d_parent without ->d_lock
first and checks ->d_seq afterwards. It uses lockref_get_not_zero() for
that which means a parent without any references sends it to the
slowpath.

The caller holds a reference to the dentry. If it isn't a root it is a
child of its parent and the parent holds a reference for as long as it
has children. So the only parent without references that we can find
here is one that the dentry was just moved away from. Taking a
reference to that one is fine. The ->d_seq check fails and we drop the
reference again and go to the slowpath as before. Path lookup does the
same whenever it leaves RCU mode.

Use dget_not_dead() instead. This was the only place that needed
lockref_get_not_zero() for a dentry.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/dcache.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 38b9e187ff2e..bcd52a965525 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1210,7 +1210,7 @@ struct dentry *dget_parent(struct dentry *dentry)
 	rcu_read_lock();
 	seq = raw_seqcount_begin(&dentry->d_seq);
 	ret = READ_ONCE(dentry->d_parent);
-	gotref = lockref_get_not_zero(&ret->d_lockref);
+	gotref = dget_not_dead(ret);
 	rcu_read_unlock();
 	if (likely(gotref)) {
 		if (!read_seqcount_retry(&dentry->d_seq, seq))

-- 
2.53.0


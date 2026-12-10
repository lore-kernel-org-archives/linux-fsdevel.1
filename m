Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911403;
	b=EMAxr1qajW5nEUldisYeE+U38HahxCFXpmfk+OBc1DcMmP527xyg6tdiLgQ21KfCZD+W
	 IQlodMLnj597wiRhUpTXnj0MVrdDLTVUr0qlqIg4ZjMcJeKlQ0YqPvOfNDtaTDFgwd7i9
	 TE9MkJ1PNSJjWRZtrrxq77+zHNfUc6BCu6cTnoyW7Ry2FP+3P+bUlejAqj1P+/SU1J4fR
	 8Uww09HFjuZYLJ192O21rd7OIemP4wXdtwbtKO7sRetTY4TWuMpqwOV4Q1/PYk7gmEs39
	 o5T2ptnfiiJJNLkxa1cegf0YBtiS/7T9Vfq59RmZiplxIuAZjJsZ69rpAqi4FZ7ZULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911403;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=y8IdgTclNRoovRR3kfa8uDTLmR/vCg0VZtPlLzR1z3M=;
	b=Uj3FEx9XdMk8M/X54WCgqsr8tklLWbJp6o9RaKLSt+mKCnF30ElogkfkPJd8HY0G/fkw
	 WhmmtIRD5OZR+2GHaVPfpYetBwJCHKkBpgNU6W8dick1r5SvbbcLzPL2K4UdNUdYez90z
	 R1cdXx+CkMZW8t4WWUJ0/o9QeRI1vIgr2byWY0jbDx02MK4SxNE4a2BUHNZLOF1k7F5fW
	 xtwsVW556Syo5XeODW89sll0ztZIlQW1Iz6+UQnEfnbyAWSGOgIeQyjVC0sM2qoY92tza
	 OlphsEk3iinQN24zYeQsck4EY+tk5sngsUBTFcBW180iXD5gCYfudpgEe1q0FeSYang==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YW99MICe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF38606A330
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YW99MICe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9EB41F00A06;
	Thu, 10 Dec 2026 14:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911403;
	bh=y8IdgTclNRoovRR3kfa8uDTLmR/vCg0VZtPlLzR1z3M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YW99MICehHhOwyxt1WcwOJYpMgd93NZMS0YQetWyck6kIs6OkJrJfBrSYr8KooUPj
	 4SLcClFWM4ZUROl6JPEUUFpwEdIGz3NG9Coj10FxOKHCu4WthNDuqasOFGLK0PqEzJ
	 PmGnPVnNNVhM0uHh3VWnh2T6M7cD8pwkXnBEzD03fWkJynXfgOk+HEFAOsD6eha8BD
	 3sK0NeXg01BJyYeRcV2YDZ6wLH3kihhZZo9HryHX2EeX2I8lTmtcVL9BMJZ/2Ruk6R
	 YI34F0dcJ63WcuiX9NQ9pgPxTsdcGJm3wcaBlwqNsroRe5FYFYym4Jj9ofSbvV0pTe
	 SMavLhYPA3DXA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:32 +0100
Subject: [PATCH 18/32] proc: don't drop proc_subdir_lock for actors that
 don't sleep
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-18-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=brauner@kernel.org;
 h=from:subject:message-id; bh=gK3CEu7yyW0MNvJ5HZ03BYrYpHq+hbWVRhgg7bnknmw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrDs5v9L7CaOryqYES2QBMTu8EvRcYgVBW5q0
 A2J5sV6RFqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw7AAKCRCOsFbVPuyx
 LS7lD/0dHRJXF/wwygTpEfF5lEXpTcgSr9BvRxFEK7njmVwI99WumAEJyP5JbxZH3uoqk9yMmSp
 RsuJl3+5IRimSechajSa5sc2HyHtLjRgmZ/8iDNUZW5W5HIx9HWCf5/i0HNYehFkTSq5jjaYWVG
 gao4AFsaEDyk4eOOdLZkEz7UVebEVWjnOaVQqHI3+1ilaJDdI+Nfn+WtzN/2UZOs3hC9i2T/gHo
 iEOrLZbVcgGhJlaLD+JtZrFr2wjeExJMQnxEPeE5hzX/jlUjXKQ9QffeThxhdwvM8JNE8pExKwV
 LZ9iQ16TqCcZjU8qSM85EOPcDjLFMAijGfNX88pfbkpII2hiqr9bEjAHsS/T4jPysCNisP+NKTY
 XQHsbc/RuWG9Ae2K6Ia7DGAga8xf/JVhn0k9yi3sGDOAr8IrzDHxJmba50h+SW9YUnC1BPhnFxN
 eeW2zlF5Sl/9vCYgeIX/6Zn9pWaBHKkuL7vGJ2zOIQSXUnrDR+K00CHYYs5zxCOSjW13+LZXVRY
 3YoZ82TDyz8Icu5QhB1+D30HWD1T9DVkFXemDot1Jd/Dv2PThXJ8k75kiNDzvGmqG8v5VUF46+o
 EaTAnOmz4wJvoZlgFXPazbPY2M8ZxwIJv4M/yBz5sz97KZ5vg/NMqnZHy7l5B9t1yq48b6NnJso
 5wsP/HtusbTjQjQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

proc_readdir_de() can't call dir_emit() under proc_subdir_lock because
it could sleep. So it takes a reference to every entry, drops the lock
around dir_emit(), and takes it again to get to the next entry.

The actors of the getdents family don't sleep anymore. Emit the entries
with the lock held for them.

Listing /proc/net takes 20% less time.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/generic.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/proc/generic.c b/fs/proc/generic.c
index 28b099be1b4f..d55ad1a219e8 100644
--- a/fs/proc/generic.c
+++ b/fs/proc/generic.c
@@ -309,6 +309,17 @@ int proc_readdir_de(struct file *file, struct dir_context *ctx,
 		i--;
 	}
 
+	/* An actor that doesn't sleep is fine under proc_subdir_lock. */
+	if (ctx->atomic) {
+		while (de && dir_emit(ctx, de->name, de->namelen,
+				      de->low_ino, de->mode >> 12)) {
+			ctx->pos++;
+			de = pde_subdir_next(de);
+		}
+		read_unlock(&proc_subdir_lock);
+		return !de;
+	}
+
 	do {
 		struct proc_dir_entry *next;
 		pde_get(de);

-- 
2.53.0


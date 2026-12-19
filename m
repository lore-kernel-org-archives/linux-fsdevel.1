Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691268;
	b=1yLH6N1wjbIXAxSzQL88SUvA3qYHEh9bzroFLtSWbhAnhC7OJ1LYdhIn4Wu8nLcKl8Cv
	 UfHlszIEHsdrIqQYuj4/3FC2pAuRZF6nyeheAPPCjbZycdJDpKpa9DZYmpycw5Twy2DYw
	 uwnss0W1VX7rxtWj5+l58SMOohvAdYidgS73Roh8yPQU784sde3Cag8vkeWZ/iE4+G7f2
	 BhelWF0cjZZ6d7pvQpw4hjk97iTOC4tu0T3tBOdApfOl2CGcaSX/x3VLnYX1v93ZseI/z
	 syh5IEavxLn3amQ2uRF5HAIRrmf2S0QONscb5x6vwTZDBNN8e3xYgOnTR6SLSywOHKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BRJoRDteTHhCcycAmqk/jSdZXvDq0mtNlDQ0ovIx05o=;
	b=DngLDnDFo95Ie5Yr2SsNmPWiMUf4e5PfzEiC8q/s2+1AxYPJqPsryMm2ImZFVN2o9DxP
	 foiLLL/tmI2DDp/y2tBJ+18sw3xEbwt8rAGKDGPCVBy1uhfF6PPARzWVgThWwAPHMS+ut
	 m7dRCyhJ712qH+AuzuceNhgmAViMXNqvhIxRm+J67o8ibgkunaaJ+H5zyYSgQ+SX+CIuE
	 fTUSt9e0jcwnwVlQe7qqwqKXZrn0BITQ/hJrIhjAtkY/Kwj5OkkYyo/0IPMD+miYxYr/N
	 A/7Ah3Kt2aagjaTtPIedYEKQEfOzuClc28upzVTu2vn8NIWeVccVtodulCaGJWAH71w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4LTH0dX;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A050606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 14:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A050606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4LTH0dX
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso277861a91.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 06:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691267; x=1798296067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BRJoRDteTHhCcycAmqk/jSdZXvDq0mtNlDQ0ovIx05o=;
        b=d4LTH0dX3ksgS4vcp6OotEONRe1pgCpSXCueXdAMBQZXOyPwMt8tdDI+KjP56RIXeJ
         38kli9vaS6IXbNNocSq7JbgLd6GB19/x0hbadghl2eqzjum1gEfVQq7Oaz1iYIMqga+K
         oLVxF4rQ4Zo2L1UTAYk++Jv3GfyWlqN57RVbAeASFg0mBdjhpF9FTVe8LV8qR/3ynSwk
         pTGYAC7LvmvyHGgrSb9blhXIk/gFWurlyl5pe54tiVS2sUa4/QF/XdRAQzLi5pw8xYwL
         BeggsMS4pMz56vjfH2pjZkk2Hm9FmvuwVLNHz3ntQUzgiISMaIh5i/vHNvEPBdnl6h2B
         BBkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691267; x=1798296067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BRJoRDteTHhCcycAmqk/jSdZXvDq0mtNlDQ0ovIx05o=;
        b=yQkLj+KwTbQLrU0rhvzBewCCEj/4egAGnIQ7H5r5zlZaLjLVnCw5YMNw0N61xJv3nn
         LRkO/IgOp1bTCanY6Iyj/UACaVgrXZTOL+b/PPM7HwIuuYSt5ZzSrRZrXTZNyLLivcJ4
         +sMUfdIlHvAjprzhdGKMTTWZStT+ZlDbajvkpXF9sBzOa6hYy2elZ/XllyzLZ4GJ4uL0
         LcV2DotK9K8bWGE8i9vZF7042z4ojLZEo9iheyMauAEEsJN3Rpp8beSP9ITtddwKAcXc
         GKq78c4x3am1+xo2QIhdcrCqRFhBxfzMruVDriD0ln4/V7GsrldOJ7gq8AUiKYlRY2R7
         KO6w==
X-Forwarded-Encrypted: i=1; AL+hErGdim8VouVsuTfv0HGxaf4BmnkVb2ELYmR60FzDuU1GsCTn0EmpFRPMUfBXyHjU1mjBnGJRD2GIqafV/e2Z@vger.kernel.org
X-Gm-Message-State: AB4q+uG8nM6VBktaH6+Xp63f/Jl7kulGSi11epzZm69XaieDDtxk8MOw
	lgwgtMKzIuVOEddmeaTmUFJs9IXtJBXxJa++AnEYN0wwQLtqNMcFObqw
X-Gm-Gg: AZFdTZfERtDCHl+nRNnGd7pwZQFgcIzlJkSGAfzeicksLUCy/tgFEIeuvfnHCWUnrQr
	gNjxErUTyTS5EdQBbs6+htf0Pq01RRKjyC2vLvVp37sSqzCXykQwtT3sPKyhbWaSPy44O62BQZt
	8svWbkiGRDcnIzQDpdi8LOZTb3PY3uSzOPddNcHQxg+yV7ww41di/UgBbAJM8Zi9JXaPs0QZUv/
	3LlXw2h5ewuBHYZliI0a0IpeRXMfUZfg6ITZxiSIh4CXoxCJ/KRJPOZgZQlT/iaKzBPmo4N587J
	IuOeiMqZU/r2vLZjsDz+ky3OhLYMXKLjbi5inS76xjnokOryKk2LK9HYfMJstb5SHeyy4yuUpTn
	IdCGpmGq+1vU/mUid0RqMk2u8pCwijzKJ4uSEOfUyViX4ZgnmYzOO41thHn3pYD38xe+qts09/J
	D7C52n16gLnC7GX7ulZG0BnJIFvVvweb3ppbf1sYCeZ5hdDUZ/6gCu+irI+ufQYYw2lEoMnwfvP
	fbWJaXqmqsLcosmC3RQ8T1qEx5zEAsq57EJseouhMQiF6gaGIEkkuDxjLjLh/YIN/ZNGP/V8eUg
	HEA9cXIFs2gfhPiLswtV1Endg61/Un+gzuVLYYCRuJbn2jockWuxRy+iOYpfv7IzaG7BFAHMGwQ
	=
X-Received: by 2002:a17:90b:268c:b0:3b9:5cca:745b with SMTP id 98e67ed59e1d1-3b9b3e6b9f4mr1478659a91.53.1797691267164;
        Sat, 19 Dec 2026 06:41:07 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b1b8cdc6sm3283394a91.1.2026.12.19.06.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:41:06 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: linux-afs@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] afs: skip rejected waiters when selecting the next locker
Date: Sat, 19 Dec 2026 22:41:02 +0800
Message-ID: <20261219144102.3996313-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

When afs_next_locker() is called with a non-zero error (such as
-EACCES, -EPERM, or a key error from FS.SetLock), it walks
vnode->pending_locks and dequeues and wakes every waiter requesting the
same lock type with the same key.

Because that branch does not continue to the next entry, the same
iteration falls through into the next-locker selection and can pick the
waiter that was just rejected and removed from vnode->pending_locks.
afs_next_locker() then sets vnode->lock_state to AFS_VNODE_LOCK_SETTING,
overwrites the waiter's state with AFS_LOCK_YOUR_TRY, and wakes it
again.

When the woken waiter retries FS.SetLock while off pending_locks, a
subsequent grant leaves its state as AFS_LOCK_PENDING and triggers
ASSERTCMP(fl->fl_u.afs.state, ==, AFS_LOCK_GRANTED) -> BUG() at
fs/afs/flock.c:604 (and -EWOULDBLOCK hits the pending_locks.next
assertion at line 590).  If the waiter instead wakes on the first
locks_wake_up() and exits on the error before AFS_LOCK_YOUR_TRY is
written, vnode->lock_state is left stuck in AFS_VNODE_LOCK_SETTING.

Found with AI-assisted code review and reproduced against an unpatched
v7.4-rc5+ (d14d00a5fea1, KASAN) with two threads requesting the same
write lock against a mock AFS fileserver that replies UAEACCES to the
first FS.SetLock and grants the second:

  AFS: Assertion failed
  1 == 0 is false
  0x1 == 0x0 is false
  kernel BUG at fs/afs/flock.c:604!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:afs_do_setlk+0x26a3/0x43a0
  Call Trace:
   afs_lock+0x1be/0xc20
   vfs_lock_file+0xb6/0x150
   fcntl_setlk+0x72c/0xdf0

Skip rejected entries with continue so a dequeued waiter cannot be
selected as the next locker.

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1): both waiters
return -EACCES and no second FS.SetLock is sent; compile-tested on
v7.4-rc7+ (015013480955) with KASAN and -Werror.

An AI assistant was used to help draft this patch and changelog.

Fixes: 4be5975aea15 ("afs: Further fix file locking")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/afs/flock.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/afs/flock.c b/fs/afs/flock.c
index f0e96a35093f..72afb7661d75 100644
--- a/fs/afs/flock.c
+++ b/fs/afs/flock.c
@@ -126,6 +126,7 @@ static void afs_next_locker(struct afs_vnode *vnode, int error)
 			list_del_init(&p->fl_u.afs.link);
 			p->fl_u.afs.state = error;
 			locks_wake_up(p);
+			continue;
 		}
 
 		/* Select the next locker to hand off to. */

base-commit: 01501348095533e86c662735e2b45e32950f77a6
-- 
2.49.0


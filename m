Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886320;
	b=00cXVZg8dW+1w3YQK+HyytpLJIxz3QsjTf5vi8lNhdRJBvPQkcXsfqexk1Bs3Un0G7FN
	 9O/73C4z+jav/gJ7IAaDttwVuUDT06u/X9fIChQMF4FzYu2CrjRocjWSAgnH2JKef29ss
	 g2m8ynrNJZJp9ker0yMYzBLT7IkJKMXDpGUIFXoos3q3ViJCX32S5Ve/KhB7Q1qBYyYl9
	 HVvxiCCbZLkqoCkfu8yWsfjBcPF+NgOqxPdLJHPYFo+S2YueHWhfLP2h48eTR1GXOcxL9
	 dvgc293vzUU39an6oiuviDZ+v8ra1T4z6xDEQjcPFyjFkmsnw9RdueLRMySAMUxNBNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TwQRhh8B6nfYrOfIrOWFWgJ8CC3+2ylmU1OOP8oJb2k=;
	b=0WVWiDWByHw6buurJJ4quETa1TbfEYJrNepZpTxsycH92SllaYJYQB1g8SOE2RFa8paw
	 m5eBATkhIVz78RrsWtXTgFznqBDp2l4PWw1ozjlQ670zZ7WQRFk2lAcM+vmT4VGe+3acz
	 El6gJpzC3UZaXZLC9ILg1GIk61FxX90dZVhy7NHUUliLZ3lKDXBPhiM4Tjv/7ugD6AOhR
	 kcGztDePvg5TMvGyX+mqTFZvyEQIVGM3cVweZxNIXfA/YkVkS/Vsi986TgFDlnqiVO3Aa
	 TeQm2FIxUa1nyXG+Du+ssUcksTsJ5du7aoDsh8Y8GUxivZRI5o9OZx2N8H9qIQikjlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GyHzMZKC;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0E0606A333
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 20:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F0E0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GyHzMZKC
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so1028125e9.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 12:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797886318; x=1798491118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TwQRhh8B6nfYrOfIrOWFWgJ8CC3+2ylmU1OOP8oJb2k=;
        b=GyHzMZKCZEBD3jDlHs9om19F/qEtgk9jJystp6ZsUhRUk23ytXDQ/w1YNEHwj5XoUU
         7eZIDTdzkiCKqerYP0ywxVhSZuHA4FtjbYLF/rXIjrW9VXaH2g469u3rwmzql7N/FSmw
         LZ01YJRZC8A6/HHVUfQd44KRj5dox1IbAIN1pZ3j2Q1N1jRfDsL6SysnRx6+6ayBnvx/
         lV7D95NgJ6peHY7j7Nc3jon8sQUaPHuRcg2CNqbWc4mScbOMXuYg1Vw43UhziWL3j2Mv
         w8vDggBryPYmFeTSmXKx6PNmHmOCaBFJ0MDySJK/b6VxDQY9dG9ZVKEI+RnLqEEwpmLs
         QvLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886318; x=1798491118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TwQRhh8B6nfYrOfIrOWFWgJ8CC3+2ylmU1OOP8oJb2k=;
        b=M37ikNUAYX4lLwgWDmDKbrZt9AMO0bTJMOJDENePcjxS5+DyXtpvSwQRw6F6emIQsa
         6F+9O7M8M2tFUwnqK65uX8budgyMxJ4riqhKS4QzWn2676cPGe5aNT7nTH0EgD5gsjbv
         TpSPSDmofVh24XN3XWLwoMwcgP6ouYlo9ed5/LobZkNarjUf1kP4iSJrE0+LU9trkJVD
         U5l4qBfVKjsAHIO6u6H8fzjfXkUEp8almqrf8q2Uk39GLagC3V0kmuySbtNqy9P3kkDR
         qoXDi8fHffevx5b2w+x5d8pA3JNq4bNgLKCX13NDqJGNCxSHbTj3r2Fk9WwNOiZiDn1G
         3VTA==
X-Forwarded-Encrypted: i=1; AL+hErENOAgzJwodMEk7tjYuEWwLTKKWLceaR+vRRAX9wVQAm0kejVdvT7MSz/J6dBNNNgqGARWp4YiE/FPAnzUZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHE3/gb1mQ4ImMfbBoKNI+mFRofh4weQWLiSgx8461+w12LQxXM
	SxzKMle4XOEjnH+wEo1TT8U3OERi5/2wm3/OHCTjsu84QrifJQ26eU5cV8EetV55Ock=
X-Gm-Gg: AZFdTZdXB6IiYyUBwOeshoyXQCQMy8NIu9CqD+ryydfREAYXinO74bbHolNfaflGsYW
	YZUx5Cc3z2AwS81xVyQEWzbCecoh2f8tkt587o47CdCWrPW/qnNw16Ba9Noz0z6MR/st8Gt4u48
	BkCFVIzvI+TyzUDLaKeGfZ+jOJqtfglltVzKp4lm+LOowFuumDnVAWHbEdCJHWUL1N56z3nz/gJ
	PF+CYcJ7aHUstiRdVuhaie9MbCIPDWzIJVyYj+KuSOxenSZLZd2CkmOdim4QS82NCVBtYqrqgeF
	/0IRBsD+FzJSk/QUFg9b9znB6Y96+AS2jj4awS6hnzS0hlRULh4IlsEkwwaW01nqCPIBTa4gJJE
	23+9YVSJIZXfI5PqjePbQuC5Yi9MgRP9M8qbM4w2R8e/TXwavRUW5kPbNwxUcDy/xply7CzHFK7
	N0V03o6fKsrKTLdyT+y+JJINGjE3bmm3n7xgydMKzoCk7DO/H9QYBFJR6IKCfZ6604vj75MzH/F
	xsmPvX9BVRSrIsmXf0BWiphpGYiA6jS+hzM793RxGltdq5/9sM8v5vBx181OVO6a3ZWdte+4ish
	IgU3MFMINJMWZrwwROuiHPOG9bOmhGIZkS3RiwvqeCv8cET1Te4DreTyF9204942XfG3CSDzPWP
	rnIPt5p/m1tAtwJd6JDm+qlCPblyxM5NJCTl7ynA4xt7SCnTuHw8XJA8HOegQe9xzj/gnF17Mbw
	==
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr226515e9.17.1797886317730;
        Mon, 21 Dec 2026 12:51:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm206733445e9.2.2026.12.21.12.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:51:57 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Christian Brauner <brauner@kernel.org>
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] netfs: don't enter FS reclaim from the collectors
Date: Mon, 21 Dec 2026 21:51:48 +0100
Message-ID: <20261221205151.915740-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

With PG_private_2 copy-to-cache, the read collector unlocks the folios
to be copied and appends them to the copy request, but their cache
writes are only issued later (when a subrequest is full, or at the end
of the read), and PG_private_2 stays set until they complete.  The copy
request's write collector ends PG_private_2 and may reissue short cache
writes.  Both make GFP_KERNEL allocations (subrequests, the rolling
buffer, the cachefiles kiocb, read retries) while such folios are
pending.  Direct reclaim can then reach netfs_release_folio(), which
waits for PG_private_2 on a folio that only this thread would ever
finish.  The thread deadlocks in an uninterruptible wait.

This happens easily when collecting inline in the app thread of a
memcg near its limit, as memcg reclaim scans the very folios that
thread has just read.

Run the collectors in a memalloc_nofs scope, both in the workers and
when collecting inline in the app thread.  netfs_release_folio()
does not wait without __GFP_FS.

Fixes: ee4cdf7ba857 ("netfs: Speed up buffered reading")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/netfs/misc.c          | 9 ++++++++-
 fs/netfs/read_collect.c  | 7 +++++++
 fs/netfs/write_collect.c | 5 +++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/fs/netfs/misc.c b/fs/netfs/misc.c
index a0cc248a284d..b99257e86162 100644
--- a/fs/netfs/misc.c
+++ b/fs/netfs/misc.c
@@ -7,6 +7,7 @@
 
 #include <linux/swap.h>
 #include <linux/rmap.h>
+#include <linux/sched/mm.h>
 #include "internal.h"
 
 /*
@@ -306,6 +307,8 @@ static int netfs_collect_in_app(struct netfs_io_request *rreq,
 				bool (*collector)(struct netfs_io_request *rreq))
 {
 	bool need_collect = false, inactive = true, done = true;
+	unsigned int nofs;
+	bool collected;
 
 	if (!netfs_check_rreq_in_progress(rreq)) {
 		trace_netfs_rreq(rreq, netfs_rreq_trace_recollect);
@@ -337,7 +340,11 @@ static int netfs_collect_in_app(struct netfs_io_request *rreq,
 		return 0; /* Sleep */
 
 	__set_current_state(TASK_RUNNING);
-	if (collector(rreq)) {
+	/* See netfs_read_collection_worker(). */
+	nofs = memalloc_nofs_save();
+	collected = collector(rreq);
+	memalloc_nofs_restore(nofs);
+	if (collected) {
 		/* Drop the ref from the NETFS_RREQ_IN_PROGRESS flag. */
 		netfs_put_request(rreq, netfs_rreq_trace_put_work_ip);
 		return 1; /* Done */
diff --git a/fs/netfs/read_collect.c b/fs/netfs/read_collect.c
index 75c8874ec459..77daf3722d5a 100644
--- a/fs/netfs/read_collect.c
+++ b/fs/netfs/read_collect.c
@@ -10,6 +10,7 @@
 #include <linux/fs.h>
 #include <linux/mm.h>
 #include <linux/pagemap.h>
+#include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include <linux/task_io_accounting_ops.h>
 #include "internal.h"
@@ -530,14 +531,20 @@ bool netfs_read_collection(struct netfs_io_request *rreq)
 void netfs_read_collection_worker(struct work_struct *work)
 {
 	struct netfs_io_request *rreq = container_of(work, struct netfs_io_request, work);
+	unsigned int nofs;
 
 	netfs_see_request(rreq, netfs_rreq_trace_see_work);
 	if (netfs_check_rreq_in_progress(rreq)) {
+		/* The collectors issue and complete PG_private_2 cache writes;
+		 * FS reclaim could wait on those folios.
+		 */
+		nofs = memalloc_nofs_save();
 		if (netfs_read_collection(rreq))
 			/* Drop the ref from the IN_PROGRESS flag. */
 			netfs_put_request(rreq, netfs_rreq_trace_put_work_ip);
 		else
 			netfs_see_request(rreq, netfs_rreq_trace_see_work_complete);
+		memalloc_nofs_restore(nofs);
 	}
 }
 
diff --git a/fs/netfs/write_collect.c b/fs/netfs/write_collect.c
index 532f44af83be..270fa619ea75 100644
--- a/fs/netfs/write_collect.c
+++ b/fs/netfs/write_collect.c
@@ -10,6 +10,7 @@
 #include <linux/fs.h>
 #include <linux/mm.h>
 #include <linux/pagemap.h>
+#include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include "internal.h"
 
@@ -512,14 +513,18 @@ bool netfs_write_collection(struct netfs_io_request *wreq)
 void netfs_write_collection_worker(struct work_struct *work)
 {
 	struct netfs_io_request *rreq = container_of(work, struct netfs_io_request, work);
+	unsigned int nofs;
 
 	netfs_see_request(rreq, netfs_rreq_trace_see_work);
 	if (netfs_check_rreq_in_progress(rreq)) {
+		/* See netfs_read_collection_worker(). */
+		nofs = memalloc_nofs_save();
 		if (netfs_write_collection(rreq))
 			/* Drop the ref from the IN_PROGRESS flag. */
 			netfs_put_request(rreq, netfs_rreq_trace_put_work_ip);
 		else
 			netfs_see_request(rreq, netfs_rreq_trace_see_work_complete);
+		memalloc_nofs_restore(nofs);
 	}
 }
 
-- 
2.53.0


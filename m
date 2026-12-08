Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751652;
	b=tAwzi94/kG2mflwD7RSti93bYyIjEvfz2b8Fnru/AxLrrKF7frJIj2V1hEoiCMbqEqMD
	 R/40xwMC8RYcXkLz0lMlQrFI9HTZhF7y7ISYCaLJbxYoCmmUEd5dLmiudhrPHhNhJG8Ub
	 u/8a8spGEP93VwJrFwfq93yZloVLfr+tnXg6WfBIoMWwxGsf1GiMQBnQfr4edMLI1cfst
	 exnIhg16FiRybxDNbJ5QjWSzugR2zaYABUm84GhNKoco7VkcfCyNN4gjr3vwBGmkk3Ts8
	 O4jDjyXIb9kMWITEiqWUKP0yS9UBYJbpriqOx2PH5UjKz51PENCogGBrUIb1eZ7Mcsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FPz/EBYyeDh2I6eTeQWujmJYccqz4NmWa8bpT2US9+0=;
	b=MZCLtXY0KzIJ0NJN/F+MrsXQ3DLzbusLGcXUCSy6C0ButZ07D34tqFqiXWoupQ3/WZVt
	 743J6F0TqYPeKTmrlD0FopOUBog/HRYFtAqcykOKdkapD5HvalkiOhVtFHDDaY+1NNqQx
	 pAx8OGFBBrEluacdDTm8si6cS3hoEU6m+FUYp2iGgVNKwZkuUquGyyTr/+GuGnncmTHFQ
	 P3/mElpnznlo8PbUSl80RGJ9/tODurCojj4JZtK8RQ9nLhA0UUJHgKwC8vmU9fjxAK9mJ
	 F0Okb33kPFeI1smROvwIW7V01jI+CXLH3SY7oR/Cix7JjZL4vraU1rU2/83AmdWJi4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVzRopUN;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63C1606A338
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 17:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63C1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVzRopUN
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4943ed99826so60210fac.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 09:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751650; x=1797356450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPz/EBYyeDh2I6eTeQWujmJYccqz4NmWa8bpT2US9+0=;
        b=YVzRopUN9YTvO4JMIN+o+wJ+Jit49IQa4QKiBIq7LDDlDHWlaVgbuS4ZdCR2zQZM6b
         Vv8KnE/qe8znYZ3GN7qhKyiqSrXwYIP5hlIknd6hus+A2b7HT8+d0PPn3YRWnKskvVz2
         HR0jW7xSaHlR+QahWaGGOmKYC/kwWQxfHktUcQDzSnUigiwsirOehVGsbCrlZhAhqyLR
         LUkjLuipYdfvKZytlYJ5LfMO44w1fCNGhNSGQxkLZJNOPYuMZH6bVhdyM2X5VWJjvnj9
         fxDIjN8Z9vp8km+6JLgGlsb7LkD03kxpO8Kmtv/Yn20Jv08+KDyOj/sMzYyyjLyZP3x2
         82DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751650; x=1797356450;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FPz/EBYyeDh2I6eTeQWujmJYccqz4NmWa8bpT2US9+0=;
        b=ObRAuoWUi0dexjJQ3fuMYbaVT2kW9SnSOk9PQd1d/SVN5IyY8LBFwwuSjfGOaUj//t
         ky5XnNiMvrSUnPmo7OU1mnCB4Z91jey6JQAal3NAnwD1AVa+fjfBbeiiWsisfIQLekJT
         I1tfTSGXBrDbkximqBRl31reRavv9zh1GWTZgr/7Z8GPsXpL0umlP5MG68IPA3Exw+bl
         pwsC3G4VQDuXVI7aJ2I4Ioxf+0CgmZEqWbQEwDyXyr084daHoShhB9cr4UTvCQgu/2h3
         bvbQCfakBWUJQFjmR69kM66Mbd5LeSHhGKaS+Z43pMS5o+CBc3W8BmjHpMzNQf9AVUfO
         rDug==
X-Forwarded-Encrypted: i=1; AL+hErHNo/IFde9FSNcbTLMsm5FtLFK4iNwbmmhbb98gi2z95Ky+paBct8rtW/7NNDwpqy8PMbmYOofmQItSlaL8@vger.kernel.org
X-Gm-Message-State: APuU4Z+xzz7JOAr9kyyylSQgQpKESzKAsFAX6Gd21Z7jJBLaIoixFu6w
	4fAvVuLXKbUlc8f/byiAWGWm61oRon3ihwkJiNWygB6r0PSP+QFUSgt+sPFmlR3Szdl5Bjh/vrl
	OFkFSn3Gb7v8skfCpjyNUoI8jvg+mJw==
X-Received: from iocou8-n2.prod.google.com ([2002:a05:6602:c308:20b0:9e3:4b87:936d])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:13c7:b0:4d6:90f3:74a3 with SMTP id 5614622812f47-57f93efe462mr65848b6e.46.1796751650357;
 Tue, 08 Dec 2026 09:40:50 -0800 (PST)
Date: Tue,  8 Dec 2026 17:40:49 +0000
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208174049.1624612-1-zhenwenliang@google.com>
Subject: [PATCH v2] fs: order the i_readcount increment before the
 break_lease() check
From: Zhenwen Liang <zhenwenliang@google.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Mateusz Guzik <mjguzik@gmail.com>, linux-kernel@vger.kernel.org, 
	Alexander Aring <alex.aring@gmail.com>
Content-Type: text/plain; charset="UTF-8"

A read-only open increments i_readcount and then calls break_lease(),
which returns before its smp_mb() when the inode has no lock context;
that check is an acquire load, which orders only later accesses, not the
earlier increment. So on weakly ordered CPUs a racing
generic_add_lease() can miss the new reader while the opener misses the
new context: a write lease is granted although a read-only open is in
progress. The lease side is already ordered by its smp_mb().

The window is narrow: the first lease or lock on the inode, a read-only
open on a built-in filesystem, and no barrier from LSM or fanotify hooks
(not audited). Add smp_mb__after_atomic() after the increment.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg in the common case")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
v2: add comments in generic_add_lease() on the barrier pairing and on
why writers need no barrier, as suggested by Mateusz Guzik.
v1: https://lore.kernel.org/r/20261205132700.3482493-1-zhenwenliang@google.com/

Reproduced on Linux 7.0.0-1018-gcp (Google Axion, Neoverse-V2, 4 CPUs) with
a userspace test on tmpfs: F_SETLEASE(F_WRLCK) succeeded while an O_RDONLY
fd stayed open, 277 times in 1,581,000 attempts. Not tested with the fix
applied (the test machine cannot boot a patched kernel).

 fs/locks.c | 3 +++
 fs/open.c  | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7f..9a32eec 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1977,6 +1977,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	 *
 	 * We also add a barrier here to ensure that the insertion of the lock
 	 * precedes these checks.
+	 * Pairs with smp_mb__after_atomic() in do_dentry_open() for readers.
+	 * Writers need no barrier there: atomic_inc_unless_negative() in
+	 * get_write_access() is fully ordered on success.
 	 */
 	smp_mb();
 	error = lease->fl_lmops->lm_open_conflict(filp, arg);
diff --git a/fs/open.c b/fs/open.c
index bb484b0..f3a7596 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -957,6 +957,8 @@ static int do_dentry_open(struct file *f,
 
 	if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) == FMODE_READ) {
 		i_readcount_inc(inode);
+		/* Order before break_lease(); pairs with generic_add_lease() */
+		smp_mb__after_atomic();
 	} else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mode)) {
 		error = file_get_write_access(f);
 		if (unlikely(error))

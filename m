Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555684;
	b=xP9DLklwMuDfof2RDY4DkUQhTmG7IiMe9Fd96l5Hn+H3pkJMY9VUAXvgHPFsLz3VTBFR
	 urB81j4n8jRZ4TnE/a06UiEYQAg1eLwBtKW9gq85ooSDwGZPNvcEnWSTzW7HzgvCo6e5C
	 Ft/eWXzr4Nw2grNfcn0Pqv6e51//uyNXkcYdwjooMc7m7xxAEyhTYftkMvCzQDN5/1Lvi
	 G9BFvPW8LUrKAZOmblfksnA6uqoFnR39yGUaQtlGqf7STKHk13fm0qyArw40Lk3Ja1l3N
	 g09k+gZsmg3wxgvHjGjHBieRy4ezDa++ofXtvEyMuMgvgPhh1iylUCGkTgG44iBZiBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555684;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YmGigCkH2lF0ZvqT0SK8aOCZzwD/lYr8rjOAdK1b6Fs=;
	b=nGCYAROBcMWzYZZQl1BebCafvjXtbhW6RJx/+QzwcHzDq4nSYCMg/NkBZGRP7JIiqT5g
	 iOz3UDf/cfAHPtJP+bDeXDzOW0quTIWAYNS3nFxn5ry9FK4WBdJR5nObABVliw7IqpaMg
	 vNQ9vKI7F952roKLhGnFawv3eEqAS1NZ/yS7yxMzR3F6ZLsObDj89TD+F3KufE3yKXy/X
	 pu4c//cpMnM0sNxbXFOLec9opPFlAJi3E+9soi+vst4vlF0KyeaU13/TDyjWZ3YU64jc5
	 pyyAsu2x6+p1/yljd3LbvS9dgVu4nhfy1/K7DMVUEyLMFDEPJgy7LsF/1lQFN3w8GxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kvR5Q72M;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA7C606A31F;
	Tue, 29 Dec 2026 14:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kvR5Q72M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ym
	GigCkH2lF0ZvqT0SK8aOCZzwD/lYr8rjOAdK1b6Fs=; b=kvR5Q72McfzeBjVojX
	u3yZm0vaJXpuoULgt6aXywMwdfoUMDGy3bsCQMB3ar/niBFhUouAr+JOXnSwbLE+
	K49KO7wkzz2+R+XLV+Rsdlnyfg68G2ubu+YWXnZ+ZN4KZQNAWjC4hH/jbJH+1UqT
	eEesZvT320RsY+sjVQTU8x1rQ=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAXxz0GyDNrr_RSOw--.36926S2;
	Tue, 29 Dec 2026 22:47:36 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>
Cc: Forest Huang <foresthhys@163.com>,
	Alexander Aring <alex.aring@gmail.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] fcntl: reattribute f_owner when setting signal
Date: Tue, 29 Dec 2026 22:47:24 +0800
Message-ID: <20261229144733.3721486-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:PigvCgAXxz0GyDNrr_RSOw--.36926S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAryDKFyUXry3CF4rXF18Zrb_yoW5GF4fpF
	Z3Kr9YqF1kGr9rG3srKw40qrW5uFn5Jr4UKF1rJ3yrJay5tF1Yqryakr4YgF1DKrs3Aws0
	qrW7X3yfGFWDZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uz89NUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzwjb4mszyAiA3gAA34

F_SETSIG changes the signal used for asynchronous notifications on a
shared open file description.  Unlike __f_setown(), f_owner_sig() only
updates f_owner->signum.  The credentials and LSM state in f_owner
therefore continue to describe the process that previously set the
owner, even when a different process changes the signal.

An unprivileged process that receives or inherits such a file can set
F_SETSIG to a signal such as SIGKILL.  When an asynchronous event
occurs, sigio_perm() checks the selected signal against the stale
credentials and LSM attribution, and may allow delivery to the old
owner.  This lets the caller use a more privileged process's ownership
attribution to bypass signal permission checks.

Update the signal, credentials, and LSM attribution together while
holding f_owner->lock, as __f_setown() does when changing the owner.
This keeps the state used by signal delivery in sync and ensures the
LSM hook observes the same serialized update.  The file owner PID is
unchanged; only the process making the F_SETSIG change is recorded as
the attribution for subsequent signal permission checks.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7.
- Kernel: Linux mainline, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0.

Testing:
- Unmodified kernel: An unprivileged child changed the shared file
  description to F_SETSIG(SIGKILL) and killed its privileged
  asynchronous-signal owner (POC_CONFIRMED).
- Patched kernel: The same trigger did not kill the owner; the owner
  survived with wait status 2048 (POC_NOT_TRIGGERED).
- Patch checks: git apply --check passed. checkpatch --strict
  reported 0 errors and 0 warnings.

Reproducer:
https://gist.github.com/ForestHYS/2f150f92276e00504992aac7c7c886e2

 fs/fcntl.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/fcntl.c b/fs/fcntl.c
index 3b2fb2fa6a4b..2bf9608cdb8b 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -440,10 +440,16 @@ static int f_owner_sig(struct file *filp, int signum, bool setsig)
 	}
 
 	f_owner = file_f_owner(filp);
-	if (setsig)
+	if (setsig) {
+		write_lock_irq(&f_owner->lock);
+		security_file_set_fowner(filp);
+		put_cred(f_owner->cred);
+		f_owner->cred = get_current_cred();
 		f_owner->signum = signum;
-	else if (f_owner)
+		write_unlock_irq(&f_owner->lock);
+	} else if (f_owner) {
 		ret = f_owner->signum;
+	}
 	return ret;
 }
 
-- 
2.47.1


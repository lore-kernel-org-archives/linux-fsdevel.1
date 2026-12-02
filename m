Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233951;
	b=SND1FzIJSoRpjWVyHVtWjI1/q2guVZd/AojFcwFYLpdrDMa5bzyhW7Xu5bha7HJRZonh
	 IhxXahl66Fnn/NXXQ0Sv/ibETaVbBD+0SKUSyZLc3OdexaFexjd7bAsPt9kiSTKyan1Hi
	 NwsBwXOZLT7qbBgnQHrkfglKBZLEt8zuZw695CyAnQXPKwNe/SE2CnI85ZbU+p6brsJzs
	 FnuzdpmfWc8QSLCRy0btQVKgmp2wKQgqfgwnDnnWN7zvaLgQ9CFe9nnDR2pdUmNX0XnnA
	 IeXqfs9FhqMdMYfJ3UArKSUDQOWMOpjneAb3gWme4j56dCGUWBOCHCTVYItbanJJ+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2AuuiYEK3zl29YToIIOqWYj64GGMX53LA7BzILtnKXo=;
	b=n6DHTyvWwuZjiqRrffLV86E483zJPONzTjNaoUqdDkVs3lF+xi4o4l5qj+1olJZmh/Vh
	 4Bapr5mZ0i723BJvJJ1byw3EhqItlT/ffVRk5W50NegneE2tQYDx+NZZhIxBe8UWcxvt1
	 VJAP701530r/voT5THRIpdCXe35y7yRQnOv0XUFCQCUbrHwPMgy6tYBQ07MeVO90n3y4Y
	 TeOhHvDNfFvj19xKcVsV8U0SdnBdFUMV3/R2yIVMhQO5HNaqNqjHYwYxwo5Gbi/BmHAHl
	 Xx2H8QoDwAS5tuymo4Pd+yfm2I2+erpWtjZ7NsiAVcN1bbTTHps7pOcX+FxAaUz4X5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXqkWDPv;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7239606A32C
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 17:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7239606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXqkWDPv
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1275bdso3562753eec.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 09:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233950; x=1796838750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AuuiYEK3zl29YToIIOqWYj64GGMX53LA7BzILtnKXo=;
        b=zXqkWDPvbN3V31NAdik4Kk7iR5R7o7QZHATLhr6vq5Alu81TQl+GArp78woePhU3u5
         Ook9bptjIfY4qeKpv1FFbZVUb1Jm4+0qQEQIPQLjQUKNDd4F4EgUqHuexLssfqbPc4vl
         GqBaVl9yLAbfvoefGaXWDjRu+dETAamCUp1gwMxmFBffF/RrOhsHDFn17j4jOVkBJSlo
         YwZa7tndE0iAjvIeJz5l7MjAZvZZNBRc6aXxO6HCktl2Gi6+jscTZ9F1Z/doz4yxgZPy
         WjllwrCYxdUKgU3JSFjmsX0NQBl59YSDeXeMFMv4FNsh/05NEUFmqmYjSABggZUoTHeY
         cH9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233950; x=1796838750;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AuuiYEK3zl29YToIIOqWYj64GGMX53LA7BzILtnKXo=;
        b=o1CHHygIihuwInc8+NvzMdV36kYNiU8uHU38UQvAjEiY0vOBGR7ZhF2ZRrDN0REtzr
         13cjlcWFdbgx+nVhXn5c9DLrAwsUVZJhk+qbfqxcxyWdN3uuePmuwaAbmhMk7BSybAzC
         9iiiLV0BKorb53rsMj104QmNH8EKw3jLC1ilN+9yyhWqM4YmZSA2iWNGhFA1TFMqDs+k
         zvA4wwNVcy49PREebmTZIPzXQGYY+UEUQ+W2qQnRPqE4lpTjfm1aPVVlXN3Gf7eMyUVM
         fbh9xgodVKfe5SuoYu732SNO0BawcJhHm/o+8Qt1tYIHT24C4stV5wG+IQNgzooqCQ+a
         1Vkg==
X-Forwarded-Encrypted: i=1; AL+hErGkhgb8tt/dQYpptuHCaU2z8MeX8YYFecsJB5P/8ymvB9/9UTJcBW+ygYZJjHYVqIqoTELmUU0zaF1seVpC@vger.kernel.org
X-Gm-Message-State: APuU4Z94Q4RPriWc9ne37A5pjyesGircxheISTFchEYKE/U7rLdMbdzD
	KoqPctkrerJEZUXeqeH2JWZ+v+JaBjAh0/ZyEiWRKOe9TlkogCUCK7mNTBUNW94cZiY=
X-Gm-Gg: AZFdTZcBrUOZvHJ7uX6TgskxMwsibqp0I1MH7o+XTTHDcWRzanPECaSz/oUOMjeZ10i
	PmTr5zcO1YmttqvqmZyvXZOSXuZQku2dQ08/HqfnhZwQWHi9eqyhTOQNvYagpehWcMkdkf1ryRl
	OLS9QZ5yBr3GmCLDeWChUz2EShoyZpkkBiBRiJ584HSMtyqDQnAMbeqtpBm2J+1OIAJEQj95exg
	R5LJh9yqviYQIDGYqBz38n/UDsNQ6FCpBS0Sew49iDCCCDt5R0R501Q5iMxMYTEen1m3ekBaCLd
	SQp/++8d4ylU8B1I/IjyMXMDle8epHuV7/QvNtD3n0WEIhCzknHKWI2GwzCriYaaV63Uxx6Uks1
	aA8QZVJNiyiwbZgCS77emhoje5ogYeFkMyOc9D711Hlk+/oawFJwpROINHzGgaXBmc0tGrPHiWw
	ICe520C8EUNNWHMi95CMgimmo4MoycN9ULrwO7Ao601eaRDpydALDo6Je6vYUhVnyUGD2axV78d
	1wNKE/junqTCVXtzV9mqTlmh24AWr5gJB5z2lqRY0oTIfCOJKQkwcvg2J1l/OZ4K9odDYgGmppr
	fBJ6BCp9jqGkFTIDqaCrZ6+JrhQ/A+95taUusEou0hyJ9uCZCkG8fka2
X-Received: by 2002:a05:7300:ce93:b0:36c:a44c:1763 with SMTP id 5a478bee46e88-386bbfa6402mr26355416eec.32.1796233949786;
        Wed, 02 Dec 2026 09:52:29 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm132811616eec.26.2026.12.02.09.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:52:29 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Oleg Nesterov <oleg@redhat.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+d608d486bd3b7062bafc@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] proc: use pid_has_task() in proc_inode_is_dead()
Date: Wed,  2 Dec 2026 17:52:10 +0000
Message-ID: <20261202175210.4123870-1-zhangjiayi1014@gmail.com>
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

proc_inode_is_dead() tests whether the pid still has a task by reading
pid->tasks[PIDTYPE_PID].first with a plain load. The list is changed
with RCU list operations when the task is released, so the read races
with detach_pid() when a /proc/<pid> dentry is put while the task is
released. KCSAN reports:

  BUG: KCSAN: data-race in detach_pid / pid_delete_dentry

  write (marked) to 0xffff888101d47270 of 8 bytes by task 6239 on cpu 0:
   __hlist_del include/linux/list.h:1045 [inline]
   hlist_del_rcu include/linux/rculist.h:599 [inline]
   __change_pid kernel/pid.c:413 [inline]
   detach_pid+0xb1/0x1a0 kernel/pid.c:426
   __unhash_process kernel/exit.c:141 [inline]
   __exit_signal kernel/exit.c:206 [inline]
   release_task+0x67e/0xba0 kernel/exit.c:267

  read to 0xffff888101d47270 of 8 bytes by task 7384 on cpu 1:
   proc_inode_is_dead fs/proc/base.c:2067 [inline]
   pid_delete_dentry+0x30/0x50 fs/proc/base.c:2076
   retain_dentry fs/dcache.c:913 [inline]
   finish_dput+0xd8/0x1d0 fs/dcache.c:1033
   dput+0x43/0x50 fs/dcache.c:1073
   proc_invalidate_siblings_dcache+0x1e6/0x2c0 fs/proc/inode.c:143

The race does not cause a functional problem. If the reader still sees
the task, pid_delete_dentry() keeps the dentry, and pid_revalidate() or
proc_flush_pid() drops it later. proc_task_readdir() uses the same
helper and can at worst list an empty directory once, as noted in
commit d855a4b79f49 ("proc: don't (ab)use ->group_leader in
proc_task_readdir() paths").

Use pid_has_task(), the helper other lockless callers use for this
check. It tests the list with hlist_empty(), which reads the head with
READ_ONCE().

Fixes: 13b41b09491e ("[PATCH] proc: Use struct pid not struct task_ref")
Reported-by: syzbot+d608d486bd3b7062bafc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d608d486bd3b7062bafc
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report is still in moderation and has not been sent to the
lists; the Closes: link shows it.

Tested in QEMU with a test program that forks short-lived children
while other threads stat, open and read /proc/<pid> of those children
(KCSAN report filter set to these functions): without the patch 2 of 5
instances reported the race within 10 minutes; with the patch none of
10 instances did (two of them stopped earlier with an RCU stall from
the load, which also happened without the patch). The kernel was
fe6ff8d5d675; fs/proc/base.c there is the same as on master.

AI tools assisted with the analysis, the code and the changelog.

 fs/proc/base.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 7685660..c40b47a 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -2064,7 +2064,7 @@ out:
 
 static inline bool proc_inode_is_dead(struct inode *inode)
 {
-	return !proc_pid(inode)->tasks[PIDTYPE_PID].first;
+	return !pid_has_task(proc_pid(inode), PIDTYPE_PID);
 }
 
 int pid_delete_dentry(const struct dentry *dentry)
-- 
2.53.0


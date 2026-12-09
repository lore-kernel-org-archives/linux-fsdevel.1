Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815773;
	b=pHwR/kb7547rIJ4rIiuc18my9A/rL+iriQdOwnLdbQRBGCBvusfFUlC2SQrSZ7eQteeJ
	 89Z675Lrey+HRgWXKXph6JmiannPHE5n0nn+JVD8YKwpfaN4SDvWuf9ahn8p0AMRdjiio
	 +84CP0kJBUXThaIaPUbKrohrGT9cqTH+42FVThfkVkSeIWmUBq+TAy2zkrx2DTdt+YF+a
	 yeslpxxG0FNj/+WKY4KFiPYjKSs4KSjMHpjC4sHTfce+FRk001STnXliJe2z2bmm0gijK
	 VtJXTib9+Fz9Jlw0nGzNfiCXjy4XvTeU62FxayjStnajf1I/iTCSyV0pnqevSBSawaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DeApjfmOtoFjFBHTmpE2NXKO32qTUvva+cbYIXILYTI=;
	b=4JMJ5x1JilMDXom62BVuDP52aF2/oE3Vzq2OqqRo5GnLD8Vx1L7ftA/u0PhUiaNbruNw
	 ecsAkyT2LwJKmyMtWDARCZxT7/VvZ1I+cnj1Nq4zEeGLna5MQROewIF8N01cvbww4MU51
	 dwZb3HViqTBtTqQcBFQxnE6X6ae7SP52GiBEumkQgQ5HlCdTSPRFy2MpIqBNdPOLp1BTD
	 UIrZT4OJ/5Um51MsHyEQHw5bv+Vzk+s4mmZVNlNcrtZEALmJyHexx1IrAvjqzUOEJtcuM
	 YcmK/rqx2fIbOu099PPgeIjFk6PCeCKsS3F2MJEa4kvV/9DQu6ZxZ86DZmFrIYE42gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyvC9DQB;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E965E606A330
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 11:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E965E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyvC9DQB
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce14f6457deso137219a12.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 03:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815772; x=1797420572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DeApjfmOtoFjFBHTmpE2NXKO32qTUvva+cbYIXILYTI=;
        b=EyvC9DQBc87vw9xvhOGSB23JNybLxigPLaP1FGroNBPrDSYWFul8py7f4Z1Rw3XOkP
         AfxnO44UPiNBrqnNYjo2iDewy/jB7KmcksoSipCXXOwZDoIEZsFB/16qZqPQ5yNqFqqA
         r/XTH/rv9/S6POZbv7wJ8KmwaXinSiGQs52zKUj8hnhqN1LdQykZ9uvBrIEw2h9nwxq9
         ZXNY6qBp/rAmv31Q/KYuCTeH0lJfAIwuLxUwvDlczS4CLm+QRZatW/spDGLaoZ4BcA5j
         E8/DquVqKei3e4cKKABdNsBiMLiN3sKkgwnWcdb4j4vH19EMFfAhRTyJUspePWY14Izl
         QIUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815772; x=1797420572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DeApjfmOtoFjFBHTmpE2NXKO32qTUvva+cbYIXILYTI=;
        b=A8y700jnFQBejq4Gp1MmDtWMI1ruLD4dbtB2gGK3YNcGxqeXzZ8hus02f0gE4jUCwv
         JuOadT08j3qoWAHCk7vbHrt72Sdc8cW8LN0vB508N1svqdXJ5uymfKIaCX1XuXM7qCos
         ydRDbSpMvo2oNLfB9x4vkjKpkpYpgjm7Luol32SrBhfoWjD8pC/XMV9JUaMQE8XqQp6v
         jrGVgRQPy/EV9REOxr+I/gUKUWtc7R1DT4OxOhlgVRU0ONm3qEN0PqxGyM81IfF953IH
         +EG88Dk2K65I5VUvgVBQEOTVJOKuQz5rMydxsUEyqF4TJ8R/itMcYnXbvyq9IJ09Z5j/
         3OTg==
X-Forwarded-Encrypted: i=1; AL+hErGFscPG8yLpAjtoko34bSDdOPa5gpHYkaE1tcuwCALKNoSfPOjr5xLyU6wRz1LxuahDTNNkfWkbwBKoQdCs@vger.kernel.org
X-Gm-Message-State: AB4q+uHGE+YsuGoEy7OJjpsErIA/1YBy4bmxEK0oR32D3EzjH6uJJSXx
	R7VZW8TUw1mYORr3ZQORkO6GItsZIhpZto9bWE9FCXTh+3rMdMK4B6Xs
X-Gm-Gg: AZFdTZdYyWbf5L8b2c8nNxjDZc4O6ehUs4rpsXCIdwPOY+c7ZYXiFfkDkBKGtQSZUcv
	hO6plXlgst2oZm6lD9s5wGEVe3xW+6HVvIJn70+3z5ZOBCKRJlXh8n30YTtRUFcypbgwROek6wx
	WvkHBtI8v+8dTTfNpP/aYUbjwlq7BapKY5MeM7QJbK6vgZOmFlgx4oq2dVMfMwk0bY8LqKUGZvy
	nQD2l9lkd8AmsK9ui321PlwpRJqEibdQiDBB23hOJDJZVD38tL2O4s0Dd6GAHxVuCUXDLWNkqcP
	UZRLJDYL5dIhRKLjlOKz9oiLLtc7FcYfSC8LikFrV3dB8WmGu2vOMUEa1DsGBa01FJi/vNyKSVA
	lDktfaARBCsM34n39oY2eCjiYeBuOoDanwfh46W7/0aRpxBprXlsnzg0Ps+UgykoTsGD7nXJqxb
	E3ZTZjHd37R1HPFGryk7gOypu7rewV4yCKQR3Lhl/sXF/HaxjcLt4c3y65TpEi9+xsCxWHDftxq
	T8BXEHvcb/zvJhbfM7usYLXYVDeUoOlpD0JJfT/s8Dt1K4jDmhZkgAWRsHRkjKA1+mUAc09tJpV
	U5y87pCXriW5yRVYdmusDqi2/GwVNX7mXPrpVVrak8s31mjdt8PcwjRXhIkYW5+lkafKOUAtpbs
	p7EiPAh2QjZ/k+ltGaHbGAcdY+sGKtHjuv73qQBCC
X-Received: by 2002:a05:6a00:140b:b0:8e1:4377:87ec with SMTP id d2e1a72fcca58-8e4ff5dee31mr2899723b3a.27.1796815772015;
        Wed, 09 Dec 2026 03:29:32 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc27ed65sm1540630b3a.37.2026.12.09.03.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:31 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	linux-fsdevel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH] fcntl: don't report a live thread owner as dead in F_GETOWN(EX)
Date: Wed,  9 Dec 2026 11:29:16 +0000
Message-ID: <20261209112917.29044-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Since commit cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead
owner task"), f_getown() and f_getown_ex() report the owner only if
pid_task(pid, pid_type) finds a task. For PIDTYPE_TGID this finds a
task only when the pid is a thread group ID.

F_SETOWN accepts the ID of any thread and stores it as PIDTYPE_TGID,
and F_NOTIFY and F_SETLEASE store task_pid(current) as PIDTYPE_TGID.
When that thread is not the thread group leader, F_GETOWN, F_GETOWN_EX
and SIOCGPGRP return 0, which says that no signal will be sent. But
send_sigio() and send_sigurg() look a PIDTYPE_TGID owner up with
PIDTYPE_PID and keep sending signals to the process.

Look the owner up the same way send_sigio() and send_sigurg() do, so
that 0 is returned only when no signal will be sent.

Fixes: cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead owner task")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/fcntl.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/fcntl.c b/fs/fcntl.c
index 3b2fb2fa6a4b..1e49041ca63a 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -192,6 +192,15 @@ void f_delown(struct file *filp)
 	__f_setown(filp, NULL, PIDTYPE_TGID, 1);
 }
 
+static struct task_struct *f_owner_task(struct fown_struct *f_owner)
+{
+	enum pid_type type = f_owner->pid_type;
+
+	if (type <= PIDTYPE_TGID)
+		type = PIDTYPE_PID;
+	return pid_task(f_owner->pid, type);
+}
+
 pid_t f_getown(struct file *filp)
 {
 	pid_t pid = 0;
@@ -203,7 +212,7 @@ pid_t f_getown(struct file *filp)
 
 	read_lock_irq(&f_owner->lock);
 	rcu_read_lock();
-	if (pid_task(f_owner->pid, f_owner->pid_type)) {
+	if (f_owner_task(f_owner)) {
 		pid = pid_vnr(f_owner->pid);
 		if (f_owner->pid_type == PIDTYPE_PGID)
 			pid = -pid;
@@ -269,7 +278,7 @@ static int f_getown_ex(struct file *filp, unsigned long arg)
 	if (f_owner) {
 		read_lock_irq(&f_owner->lock);
 		rcu_read_lock();
-		if (pid_task(f_owner->pid, f_owner->pid_type))
+		if (f_owner_task(f_owner))
 			owner.pid = pid_vnr(f_owner->pid);
 		rcu_read_unlock();
 		pid_type = f_owner->pid_type;
-- 
2.43.0


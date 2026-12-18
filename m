Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590095;
	b=eDvSmr/yxcGFW8rfEETZ56/EyPlDSTEDjWtIXJ0Q3SwEQbiPrnFz+g4uVD9D1BblpuGF
	 xymC+xXv/oGlsqga9ba4lzDAMygPNpngshRFp1SHl5+BiYckWsngWuPbnHMF2OUaxylTC
	 yl1EX3AiV4vUG8qkAe7GBPUBPVmtiJBITEXlVQxlpQpuN/6L003PFM8HqhN4JqmoVFHLx
	 5VvTudacUrzJwAM1C/GIDx+lYTM6AhZaZZO04yoh0gvvwFuuEqAFpKMDdtk74rZwqFeXg
	 Cv7HGnmfjTuYe8I8tR9kCHRP1WtQvbQy/PHkcQYzVs0Egp3ELJPkoPBhkVYnTxAX+FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n80gvYjTwELrFD9KTglMXYUjSfb4gFt70C6HD5OWvMo=;
	b=X3pNJuCG7QX2ubD7Eq1nlv016yPHAJ/2aggG+CkzHSaHQjravkP7yfDyfxXXjvaHSK6d
	 sJR6kYeuzAru7p0LWE1tau+iNBPEbNAHdlXW6dhOw4OM/wuYov8jTKpHs+xHzEXyxpSEf
	 EitmiDJ7Zxms1wD29es8zYth9SxuyOrPbJ0rQT51zXMvDHSL9RCJ5cv+JHLYKl972qUNf
	 76w5uIjagYDbt7bD4vbAb3KJGmF9kJzE33h778n4d7DOyRcdpvSmETMje0bnPC4ZtKIXE
	 pBJwEV3IfNvUT0hSyhZGKdcG1huS7w66tnwldAucCq7h6++u3yFAemuja+hC8NRCuDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKUkSYEz;
	arc=none smtp.remote-ip=74.125.82.68
Received: from mail-dl1-f68.google.com (mail-dl1-f68.google.com [74.125.82.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9E5606A6A2
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F9E5606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKUkSYEz
Received: by mail-dl1-f68.google.com with SMTP id a92af1059eb24-1b5cd9b3131so165289c88.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590094; x=1798194894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n80gvYjTwELrFD9KTglMXYUjSfb4gFt70C6HD5OWvMo=;
        b=uKUkSYEzNkJWkohgSmSXssBuK9aOHVTtmXLbF8Zl3YJ9luU13JIHRbMGQbDydwZop+
         BU3Yc3vwZeW5ymMVe57q5ewii3WS8iCRhjgbw4bm+EpyS22KOnp463J8h9366IYEmM1O
         bRVn4cH9FBtnoQdqxs7h5Jcv5E9gxW9BRZSuEBAZf0dhpgIYiJcWp6A5k2/bC7FFwKAV
         sHtjaQwRyGNXhjW0IlPC6PBUlXk6lp9tNbMzTDmjoS2yjYZmBhVuwVWr3xwYPwZClnTH
         Z7CXGpfdBAkwKmvFuoFljSaoj7L/Sn1ocVMPMlLZv2as08rJBfBiKI6L4a+qZzAke5c3
         1FDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590094; x=1798194894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n80gvYjTwELrFD9KTglMXYUjSfb4gFt70C6HD5OWvMo=;
        b=kwZAWMq7vX96IdxKF7VnEjY2CpKChcWeRiMW8k+MriT2Ka76LpYLCx7eo0QRIF9i5/
         uwOUCMQoZIW2OXoOCwbFDKtmYxJhb+Yq2yOlkQPYIrf14qnpYoe7Ka05KbVWg4z+d69h
         hLcyC2iEifQscc79wC1kWk+MC/wJ8yMCJL0/Tht82WU82E3B7OdNSy3IcGRwrfVqcbpP
         17OxdN2YqQ9hhFx82lqntIO/cKoNjNYyCw19I0cHPcrNPcnDVVND3HYe4rHmk1speqrE
         59x6iGoknhPTFKFjV4JA7rhBCr4/CxOqupskLX3udi4/0mmbfSgAFENDTzUtCvVmBaHJ
         VfpA==
X-Forwarded-Encrypted: i=1; AL+hErERW9tk2lReth1OMnU6KUthWbnUOz140TfoIoDoqE2VWUvDxgOeqpn6kboHZToiECJC4rzVJ5Sj3XOp3c5c@vger.kernel.org
X-Gm-Message-State: AB4q+uFcpI3z5Cl1j6N6XtggZsmKziE2wQRpwwwHl3iApbhAi7eW9i87
	TavDyvU1VKPNGmOmfeB1iW9ZqKIQWIJTRwanaN0hOObvTUdD18h0hDqY
X-Gm-Gg: AZFdTZdSjO1EEoajbtyXWdf4oLxJs2h5U9gIkFrBttGY5p5hbo3amz07PwN9Uw8Fnew
	DPeyl+pzQ3XBkeC3PeENc62gOtffw97PpmS8G8kuhw2ytkbeB8C/FtnK2SogB6s3l2ni7Tp3TX2
	qSJZobO40Y/xNt0R+RZaI5AYtr19NiVxrG7Q9n6HxLZhwqnkv8Yi8Qp1zriAdQsFYIw2/wmxu7N
	5ksX1kRqUw3Q0Rpv0tG5VzUnxdTrKPf3MLUyl/3A6BEYpb1tTqoMALsfKWHlIHRFyL916fYuLHa
	hzUPiWz2vhBJ1VeKtt074AwdjUdG1omNPr0ptIS8+E5cs3+xJlJV0YcG5drmmE10TexhGMkW2Vt
	itq6eDtUpdIvbT9qoogdiah4RUUOxwMewisvmU2YVjpfBWeZFMZbJ5CfTCH8HryFlAquASdOHYn
	kUM3DNr0JCCZvTaB3SciMwP4h+iGa10sOis8xwI5gA3fJrsPp0azO1OIP8c+g7IvmFYzWBWVO8F
	pOg4TUDWx4yEH6QFZRbmlwtcJ1jOsqC4MfQRHKYpeMMvrJdohF0u2sHuUouj4CtB7UGmYx6ln7b
	/05t4rQGcDt5JBhMKoHVPqzO3F4GKH7GtqYd5Ok4VZqzOxncpT+iKiGgUeYCFRoQV1xYB1ejBmH
	ObIllP+L0kcYqlky6MG9oL8Nif7aOzXSedb8bKZg5E1G8rwTMl1Ij7dX40HI=
X-Received: by 2002:a05:7022:b18d:20b0:1b6:161f:b010 with SMTP id a92af1059eb24-1bad169a10emr6212307c88.12.1797590094209;
        Fri, 18 Dec 2026 02:34:54 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm25928830c88.11.2026.12.18.02.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:34:53 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>
Cc: Alexander Mikhalitsyn <alex@amutable.com>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	Amir Goldstein <amir73il@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-fsdevel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH v2] fcntl: store the thread group's pid as the file owner
Date: Fri, 18 Dec 2026 10:33:44 +0000
Message-ID: <20261218103344.46366-1-dennylin0707@gmail.com>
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

F_SETOWN accepts the ID of any thread and stores it as PIDTYPE_TGID,
and F_NOTIFY and F_SETLEASE store task_pid(current) as PIDTYPE_TGID.
Signals then go to the whole process, but the owner is still that
thread:

  thread 2 (not the leader)          thread 1 (the leader)
  fcntl(fd, F_SETLEASE, F_RDLCK)
                                     fcntl(fd, F_GETOWN)
                                       returns 0
  pthread_exit()
                                     another process opens the file
                                     for writing: the lease is broken,
                                     no SIGIO

Since commit cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead
owner task"), f_getown() and f_getown_ex() report the owner only if
pid_task(pid, pid_type) finds a task. For PIDTYPE_TGID this finds a
task only when the pid is a thread group ID. So F_GETOWN, F_GETOWN_EX
and SIOCGPGRP return 0 for such an owner, which says that no signal
will be sent. But send_sigio() and send_sigurg() look a PIDTYPE_TGID
owner up with PIDTYPE_PID and keep sending signals to the process.
Once that thread exits, send_sigio() finds no task, and the process
gets no more signals from the file although the lease or the dnotify
watch is still in place.

Store the thread group's pid instead. f_setown() replaces the pid of a
thread with the pid of its thread group, and F_NOTIFY, F_SETLEASE, tty
and tun use task_tgid(current). F_SETOWN_EX has F_OWNER_TID for a
thread, so it refuses F_OWNER_PID with the ID of a thread that is not a
thread group leader. Commit 019191342fec ("signal: Use PIDTYPE_TGID to
clearly store where file signals will be sent") already noted that
task_tgid would be appropriate here.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead owner task")
Cc: stable@vger.kernel.org
Suggested-by: Alexander Mikhalitsyn <alex@amutable.com>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v2:
- Store the thread group's pid when the owner is set, instead of changing
  the lookup in F_GETOWN(EX) (Alexander)
- F_SETOWN_EX(F_OWNER_PID) with the ID of a thread that is not a thread
  group leader now fails with -EINVAL
- Link to v1: https://lore.kernel.org/r/20261209112917.29044-1-dennylin0707@gmail.com

 drivers/net/tun.c           |  2 +-
 drivers/tty/tty_io.c        |  2 +-
 fs/fcntl.c                  | 22 ++++++++++++++++++++++
 fs/locks.c                  |  2 +-
 fs/notify/dnotify/dnotify.c |  2 +-
 5 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index b381e5c194f9..94709e42b400 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3625,7 +3625,7 @@ static int tun_chr_fasync(int fd, struct file *file, int on)
 		goto out;
 
 	if (on) {
-		__f_setown(file, task_pid(current), PIDTYPE_TGID, 0);
+		__f_setown(file, task_tgid(current), PIDTYPE_TGID, 0);
 		tfile->flags |= TUN_FASYNC;
 	} else
 		tfile->flags &= ~TUN_FASYNC;
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 71db0a15b298..3db4f5d8b19e 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -2224,7 +2224,7 @@ static int __tty_fasync(int fd, struct file *filp, int on)
 			pid = tty->ctrl.pgrp;
 			type = PIDTYPE_PGID;
 		} else {
-			pid = task_pid(current);
+			pid = task_tgid(current);
 			type = PIDTYPE_TGID;
 		}
 		get_pid(pid);
diff --git a/fs/fcntl.c b/fs/fcntl.c
index d83c3f929bc6..a8be0cae9cd0 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -150,6 +150,21 @@ void __f_setown(struct file *filp, struct pid *pid, enum pid_type type,
 }
 EXPORT_SYMBOL(__f_setown);
 
+/*
+ * F_SETOWN and SIOCSPGRP name a process, but have always accepted the ID of
+ * any of its threads. Use the thread group's pid instead, so that the owner
+ * stays valid for as long as the process lives, and F_GETOWN reports the
+ * process ID.
+ *
+ * Must be called under rcu_read_lock().
+ */
+static struct pid *f_owner_tgid(struct pid *pid)
+{
+	struct task_struct *task = pid_task(pid, PIDTYPE_PID);
+
+	return task ? task_tgid(task) : pid;
+}
+
 int f_setown(struct file *filp, int who, int force)
 {
 	enum pid_type type;
@@ -177,6 +192,8 @@ int f_setown(struct file *filp, int who, int force)
 		pid = find_vpid(who);
 		if (!pid)
 			ret = -ESRCH;
+		else if (type == PIDTYPE_TGID)
+			pid = f_owner_tgid(pid);
 	}
 
 	if (!ret)
@@ -250,6 +267,11 @@ static int f_setown_ex(struct file *filp, unsigned long arg)
 	pid = find_vpid(owner.pid);
 	if (owner.pid && !pid)
 		ret = -ESRCH;
+	else if (pid && type == PIDTYPE_TGID &&
+		 pid_has_task(pid, PIDTYPE_PID) &&
+		 !pid_has_task(pid, PIDTYPE_TGID))
+		/* F_OWNER_PID takes a process ID, F_OWNER_TID is for threads */
+		ret = -EINVAL;
 	else
 		 __f_setown(filp, pid, type, 1);
 	rcu_read_unlock();
diff --git a/fs/locks.c b/fs/locks.c
index 9968ad600756..b00e4d81a5b6 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -592,7 +592,7 @@ lease_setup(struct file_lease *fl, void **priv)
 	if (!fasync_insert_entry(fa->fa_fd, filp, &fl->fl_fasync, fa))
 		*priv = NULL;
 
-	__f_setown(filp, task_pid(current), PIDTYPE_TGID, 0);
+	__f_setown(filp, task_tgid(current), PIDTYPE_TGID, 0);
 }
 
 /**
diff --git a/fs/notify/dnotify/dnotify.c b/fs/notify/dnotify/dnotify.c
index 9fb73bafd41d..862960cd0cec 100644
--- a/fs/notify/dnotify/dnotify.c
+++ b/fs/notify/dnotify/dnotify.c
@@ -366,7 +366,7 @@ int fcntl_dirnotify(int fd, struct file *filp, unsigned int arg)
 		goto out;
 	}
 
-	__f_setown(filp, task_pid(current), PIDTYPE_TGID, 0);
+	__f_setown(filp, task_tgid(current), PIDTYPE_TGID, 0);
 
 	error = attach_dn(dn, dn_mark, id, fd, filp, mask);
 	/* !error means that we attached the dn to the dn_mark, so don't free it */
-- 
2.43.0


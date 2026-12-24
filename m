Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101479;
	b=MpNtTyIBDivjq2fCGEYz5nLDvgHk9uXh0m0pTOCL/+9OWDBC6wRQ40ZMui8ZRG6a49tQ
	 8hI4SwJGFquIWIWpyNwAsF64cUcm/pizclZ7anPQh0Cl3uZ+rVZ9BkoFcOnG1YgC5z6dd
	 CkRtyavHK2UbpZ91SjSyB6eIEQCsiSPSQQPog8mnVKKexU5BGZ+/ySHm0pY2asu7qH4IE
	 7YUd6blGAjdGbSuRGKVRgllyFiu+mCwHPH6zWwuaE6Nx0WRnDQ9cy9l0FwQkYL+x1xT7Z
	 hehD/ZA2ywCL8WmWN0hD/L/4mHbGwb8pl7+j7oOO2OzqONRQK03F5xxPuFFYFeXvgKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4TV7jJyJVXwduXckhxGhuREq7kv2jH9N26hPBEdn1NE=;
	b=yHRnRz+TzudK5jRsgiduvRMHWdnCd077W/0HYuA4kqAlt7XRhA4qFJ7szEzDDMg1ad7F
	 Epfy/YKjNgJGo3UMdEajbcbc1uOUlM/kmVdaYYrpI101TdLCVMN7y7RFsaHbT+sj9Dtg5
	 wUoG18hItWk+PjYZT4PIU2L8gOJPaMBfYuChinVEi3Vioq6SpDrypjQ3H0dCH3TUKWqAg
	 2v/jBmt7eWrdjEvbrAaE/Gkm5Bn0pe11HpWM7s/Q4xtQBb8TykfOzSbwuEny/LeQVogly
	 X7cwVDL66MJwLB9FoUkLuIL4cXCfzbMk75o0NFzFI/Ohp44dneCSZlKnxDi0snf5kjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl4rQj04;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DE1606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 08:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl4rQj04
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3bbad9b8468so1029700a91.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 00:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101478; x=1798706278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4TV7jJyJVXwduXckhxGhuREq7kv2jH9N26hPBEdn1NE=;
        b=nl4rQj04Io5zqkO8Cg87EXawr14p42jFdtmWcRZBYX1kv3bSvJNYe53HKOeaMyfL/M
         vme/ZFhEuCT5hE70QPU6dqIj03+cp2KJtNWNH1etJozStta09V625Gz8hvAu9VV2q2WM
         IA7Ei7XBAuC2HKeAtaSMVNyKmuS4fYylUxplxCXl/f53ZeBahnEde0iR816hKVdsrmcx
         lv+Un+xvT5Ppy5s2lZSZ9/jfyaA94V8waO4gI552Or7KFS9dqSDYNsQICHQkjejSE0IB
         gHFfNhyn3ADNwTaKGUb0QQ9iPpVnQpu1ueEFHFfi/Tfb29VaCsYchgdEy8/4Lh1/XpKS
         uTLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101478; x=1798706278;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TV7jJyJVXwduXckhxGhuREq7kv2jH9N26hPBEdn1NE=;
        b=wwCmA+WoUkVin0/wht4ztvUQUWnWXvsu0q7uALYfVX6pXrMFY2hnC7hdCbJ9MDLGxJ
         M00OpFV8ZTtm3PnJQuIepUHbtnsozeDpaDvcOpueKJS9N8gy5nB2hzq4MElyuw+Kow4R
         TTkMD36XFTeH1GyKc05RccmaSq6xN4y/+R3dFVhow+8VTpVfsKWLs+maB8o+IvDLySh4
         5m0ZuEssCJM5hsb2Naz5/JFD/YhI467fLYGifbXCp3vg+xHCXnyoAW2Liun6bKY+cCmD
         L1vVIPV1cGxtqcQhQ4WKJxFgaPT2J1UfYoKIbMH3kmFujKVxteO14Q0bbbd8ZNPpiGpS
         QD+Q==
X-Forwarded-Encrypted: i=1; AL+hErECi40F8CLm5bZG21ztOAw/fD4PcPZndyJdtk7Mxczj3AxRh6AoyUASsveWvYxlVJfVFUgD3aPp0WianWdP@vger.kernel.org
X-Gm-Message-State: AB4q+uHodn+HUGK8xXtNjAnZf/DPP9GSTo4LP9IpGPBAK0T7z6FpgX2+
	CRl9BNkgYpv8YNgqT77Ef/7wofySVv3z0y59JjqFL0LoZED0YE1kDx2y
X-Gm-Gg: AZFdTZe+Be7AjXlE/KKXohvogvLdOZlAUHa4h4vFCPxEurtX6oJ6sLK9Z0uUzxn+Iyb
	ZfzpmT6Y9cQxsdtlHdXajBwiAPB1HI5YaFIDVZbtHuMSVZHE6dVeIWSZug/K3JZ7tQ8HpFEi1EQ
	rDVuQnj/zIa06+tn7qYthcgTTKPKTmrsAbLJtqBmG7G/i3bBmRgB6qqhiaB1DKI8/MEmYz6Zbnq
	2dzjjWk9OKdUGSUNIzyFMeUiNATWsUlZw+C0EuFGukMDD2V5Kn2PhqJ6LykwVbtcT9IkOlIItUj
	X6ZEvn/tEJxDhGUNrbVHK8HWzqnkcBftOlCqndoPRg1BbEgfeFwy4u68H8jBCJV7UdPtyGByGnZ
	84eJZ3Qz+6/jdgydn5710R6QGFSyCIP7lzlBHfoUKrzcs0ETUnA1c+zMHRpiy9NqiodqcoJ0ziL
	u3+lteJh0bkie5NldnPzRgf8Me9XJD4gx6DXA3OqVgVmws7kHXfhxogyPiK5BS9LZvUId2pfQkP
	ZNKIZFZyH26dxaXQOJ9zl+10VS0hGiYhQqyal7hRQbVVQJPEu132Cqq/lkzFe9kvqPY3BxngQXM
	keDLmfvvxUG1pks0ewedyh8RiTndRx+rHJKn9jBohDsrjTbayhJbONX+Sx8/4EwCrHyo1skpoF/
	UbZJJ3063tT7bwOQ/d9YS9RUTivHwK9Io1pd9nUpWMPgHMNGkxwD9nK86VWdSpcz7+YZOmJcPWk
	/hQtdxbhV8Ezz6gEnc1/l13zKcqndqkPUljzOfL83x
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr5672402a91.2.1798101478011;
        Thu, 24 Dec 2026 00:37:58 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm17623786a91.4.2026.12.24.00.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:37:57 -0800 (PST)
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
Subject: [PATCH v3] fcntl: store the thread group's pid as the file owner
Date: Thu, 24 Dec 2026 08:37:26 +0000
Message-ID: <20261224083726.13969-1-dennylin0707@gmail.com>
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
thread with the pid of its thread group, and so does f_setown_ex() for
F_OWNER_PID. F_NOTIFY, F_SETLEASE, tty and tun use task_tgid(current).
Commit 019191342fec ("signal: Use PIDTYPE_TGID to clearly store where
file signals will be sent") already noted that task_tgid would be
appropriate here.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead owner task")
Cc: stable@vger.kernel.org
Suggested-by: Alexander Mikhalitsyn <alex@amutable.com>
Reviewed-by: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v3:
- F_SETOWN_EX(F_OWNER_PID) with the ID of a thread now uses the pid of
  its thread group, as F_SETOWN does, instead of failing with -EINVAL
  (Pavel)
- Link to v2: https://lore.kernel.org/r/20261218103344.46366-1-dennylin0707@gmail.com

Changes in v2:
- Store the thread group's pid when the owner is set, instead of changing
  the lookup in F_GETOWN(EX) (Alexander)
- F_SETOWN_EX(F_OWNER_PID) with the ID of a thread that is not a thread
  group leader now fails with -EINVAL
- Link to v1: https://lore.kernel.org/r/20261209112917.29044-1-dennylin0707@gmail.com

 drivers/net/tun.c           |  2 +-
 drivers/tty/tty_io.c        |  2 +-
 fs/fcntl.c                  | 24 ++++++++++++++++++++++--
 fs/locks.c                  |  2 +-
 fs/notify/dnotify/dnotify.c |  2 +-
 5 files changed, 26 insertions(+), 6 deletions(-)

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
index d83c3f929bc6..4ee4656a141b 100644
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
@@ -250,8 +267,11 @@ static int f_setown_ex(struct file *filp, unsigned long arg)
 	pid = find_vpid(owner.pid);
 	if (owner.pid && !pid)
 		ret = -ESRCH;
-	else
-		 __f_setown(filp, pid, type, 1);
+	else if (pid && type == PIDTYPE_TGID)
+		pid = f_owner_tgid(pid);
+
+	if (!ret)
+		__f_setown(filp, pid, type, 1);
 	rcu_read_unlock();
 
 	return ret;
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


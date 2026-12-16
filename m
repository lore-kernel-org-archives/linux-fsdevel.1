Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424783;
	b=pi3ulDKhThu1pvu4RiefKG94YKSuP5EBoAY7ByuIJb4TBaRZBaxdGDAt6hnyFcZn/0US
	 faUd2stP+OxhU95oI0bSq995aCj53A9/G9fJx3F2Vsh0gbIwCwstNS78MNwOQUXH7PHGQ
	 DaB97+cOhALJWZLDoeVA7YQsFX4qkBK54Ii6y74vOZ9O+prlrhxKO0Gh3v5t64H2+wLV2
	 FrKsebRVhvUT+5qjX4TQpgR8Z96C4Xs9azVh47iKt7D/natSXAmbOQ3i6+z0yvp4HBmMY
	 T/b1oKMMgvkxZ4qHk4E2dKq69cpJbrD4oLz+3EdaV82cjrG3Llsl14xLD4NCiX2AtCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=jBdKS67+hp4uOhVkvpHbboeHrS2B1WMNkuKgfGiv99o=;
	b=nUN3rUvQpPD3d+KQwIjaY/uVmCBBd8ssef4igh61J9fRnuHTYHXOk0004YVwroB2gNfx
	 h0B+GBj1XG+R301izKxnL7JzV4beqsDiX1z/30E1CUHT4+AVmIEXL00Ea9MpmAhAsINEp
	 8YvWiBR1Wt9SHdc6SmrjaJuycV7A7YzQ2vkMqcb4N7gj44BjhuAwYjJprJB06c88ghCqU
	 l0iPUEABwH+QMWUGgZ+YWWc5SUxeRswhnO5mzF3206ltRIj17/EWS3BY7/yO6fLeKyq2w
	 3KTQH8rSUxZyI1rw1Bi0taGqW/0w6goSUMFa9NGBCWS388o3mJ/rvZN8uTQERErZPYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=coAHMpNA;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AF3606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 12:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5AF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=coAHMpNA
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1253465f8f.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 04:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797424781; x=1798029581; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jBdKS67+hp4uOhVkvpHbboeHrS2B1WMNkuKgfGiv99o=;
        b=coAHMpNA506DyFSlxmvim99XWBgC5JSwSYEnmCjHYKnqJ+H1wZtTP1ap7Fg1cJFv+A
         7M7zsdgF3cD3Uw6XPnsEX7jF59LQ32falOoNGUbmNMb9YzLIde8WMlPe7f/Iqb/wCqso
         cDpwkWPXkQ+WH9uOhv3CWEab0tHbmOSNhTZmik+UHCOKFtFhdMwthEpB4sI14x8X2t7a
         WZk63pFhDqIb4sMveSBuRiWltErvc4/pTXxVjT6Y6b6hJyMkwE/akdEDppsChAaJePRI
         vFgBmIQHGmv3Vzujdm+DaoOy3cE5lMyAi7uMkkTJ5ermXZ19sdeW6xSRVQV4rAHSpcv4
         ZH+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424781; x=1798029581;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jBdKS67+hp4uOhVkvpHbboeHrS2B1WMNkuKgfGiv99o=;
        b=zLmDiQ+VxXzRKOLJdAo8iyYpjBLHhKgmIQ3OWRetGjBTu9hxtpqiLP20rgxAO/jxfH
         3LNanmYjEHKY+uLmnm14csBZmRkLr2NDvJUEhwmitHcA4TnnqBxn4uVB1FkUD1M1xuCa
         zqyWZPSIjhX2G3o9QIVR35KIx50DpIMPH/jFJABQFL/4KyEASvoagbjQChzcGmcDMWDC
         yMJRRlWuvRcsseYWgzBy1CZXkB9hhb2986cGhwC9YMnRYc4vtFwZYk6Tb28PtiK9AIYS
         cvUJdINL7K1h5YUCm/C3p+pnSZc8u2VrOEgtJ+96RYQeUpupmtkfvVqgIJ6Zptu5v08J
         tmSw==
X-Forwarded-Encrypted: i=1; AL+hErFJzdmGNCmFAQ8WGo4VJPec1WTPXf7mILQLJokg/fC7ZlRCCjf5rA9oyaFBKHZ1mZRPnNRJ+HLXPOvBbSA2@vger.kernel.org
X-Gm-Message-State: AB4q+uFU+0wiLHClqXifL58iKbrtmhm+l+EvqmlFYRQqfO/bpBg6C7uV
	DWSHDt+wTLBjq/yDFWH8Rf9M38WvBnboCgBs0mw6PrDaO/pM0F6JSd3Xf9dUFsuf++uo
X-Gm-Gg: AZFdTZcHO1ipEjTjOxep7LiXJuWHbPplpw251sa/4Z2FRpk5NQKEPASVzIizEKHE8kZ
	xm/eL4LQ7tbkBZxJNfSOEgaYAAphBRnQHk4z8F/dpVVRCYAxEtjWeginm8e4PqBpXhPqO199Can
	LWpZzy3JmNC5/Qe2HcAiWvxXqv9xHoXTEZ5trVq2yN8jDrCw6no4qY+VkXtrznmyF+w+7g9qK/K
	kh/wQM9nNcR6wKWZeRjyIGa1ZwqsRAcmwimq98mVxUEZpK/ySizkw1ZjBm0VVvrKquCFmJ15Hgr
	HsfkiOElkYNHRN2Zq8sf5TQF1XWTG0C7724PZDMT33Rx0ln87BWPADHg9pjR8+aAf6+WYkMB8DI
	EWcHI3MlS2am4QpkA+v2BXBM02yj95Hk//cjtCkKUdoXTfuVpwXCbNLLP0fuzxt0fqulD6uV+eb
	sKNGHIYa/KKWxSUT+HH+zqO/gCUuHQ+9gDAAZyUr+AcVxcWnNKNsxjKfxPZV239p0LcrN+w4VYv
	8tKL/T813zbICDdpXuRdrHQ3CzaKAkj9+55FIaEkU9BqzZ0NHkkhV90uhqNLwxEi/pSQvFFSjTS
	I8NNfhYHKc2fUmevR0IC/qN5g/JihflfeXsmJbAMwt0fMx+78IaMLuuAXTjVS/cmbt1whRc6oQ2
	RPjQ630QA
X-Received: by 2002:a05:6000:4b0f:b0:4a7:73d5:703a with SMTP id ffacd0b85a97d-4ea7f0a7f7dmr4347011f8f.23.1797424781004;
        Wed, 16 Dec 2026 04:39:41 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm6184203f8f.4.2026.12.16.04.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:39:40 -0800 (PST)
Message-ID: <7d9e8b74ddcb2816c15c2b556cdbdd7708069121.camel@amutable.com>
Subject: Re: [PATCH] fcntl: don't report a live thread owner as dead in
 F_GETOWN(EX)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Hungyu Lin <dennylin0707@gmail.com>, Christian Brauner
 <brauner@kernel.org>,  Alexander Viro <viro@zeniv.linux.org.uk>, Jeff
 Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, Pavel
 Tikhomirov <ptikhomirov@virtuozzo.com>, linux-fsdevel@vger.kernel.org
Date: Wed, 16 Dec 2026 13:39:38 +0100
In-Reply-To: <20261209112917.29044-1-dennylin0707@gmail.com>
References: <20261209112917.29044-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Dear Hungyu,

On Wed, 2026-12-09 at 11:29 +0000, Hungyu Lin wrote:
> Since commit cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead
> owner task"), f_getown() and f_getown_ex() report the owner only if
> pid_task(pid, pid_type) finds a task. For PIDTYPE_TGID this finds a
> task only when the pid is a thread group ID.
>=20
> F_SETOWN accepts the ID of any thread and stores it as PIDTYPE_TGID,

And this is where the problem is, isn't it?

Man page says that F_SETOWN can take process ID or process group ID,
if somebody puts TID instead we should either:
1. fail with EINVAL [ probably not acceptable as we might break
existing
                      users relying on this very-very old behavior ]
2. for a given TID, figure out a corresponding TGID and stash it

> and F_NOTIFY and F_SETLEASE store task_pid(current) as PIDTYPE_TGID.
> When that thread is not the thread group leader, F_GETOWN,
> F_GETOWN_EX

same, IMHO

Something like this (not tested) should do the trick:

---
diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 941a6a9..5b70172 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3612,7 +3612,7 @@ static int tun_chr_fasync(int fd, struct file
*file, int on)
 		goto out;
=20
 	if (on) {
-		__f_setown(file, task_pid(current), PIDTYPE_TGID, 0);
+		__f_setown(file, task_tgid(current), PIDTYPE_TGID, 0);
 		tfile->flags |=3D TUN_FASYNC;
 	} else
 		tfile->flags &=3D ~TUN_FASYNC;
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 913484f..a8e23f1 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -2204,7 +2204,7 @@ static int __tty_fasync(int fd, struct file
*filp, int on)
 			pid =3D tty->ctrl.pgrp;
 			type =3D PIDTYPE_PGID;
 		} else {
-			pid =3D task_pid(current);
+			pid =3D task_tgid(current);
 			type =3D PIDTYPE_TGID;
 		}
 		get_pid(pid);
diff --git a/fs/fcntl.c b/fs/fcntl.c
index 9b71bc9..53c114a 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -150,6 +150,21 @@ void __f_setown(struct file *filp, struct pid
*pid, enum pid_type type,
 }
 EXPORT_SYMBOL(__f_setown);
=20
+/*
+ * F_SETOWN and SIOCSPGRP name a process, but have always accepted the
ID of
+ * any of its threads. Use the thread group's pid instead, so that the
owner
+ * stays valid for as long as the process lives, and F_GETOWN reports
the
+ * process ID.
+ *
+ * Must be called under rcu_read_lock().
+ */
+static struct pid *f_owner_tgid(struct pid *pid)
+{
+	struct task_struct *task =3D pid_task(pid, PIDTYPE_PID);
+
+	return task ? task_tgid(task) : pid;
+}
+
 int f_setown(struct file *filp, int who, int force)
 {
 	enum pid_type type;
@@ -177,6 +192,8 @@ int f_setown(struct file *filp, int who, int force)
 		pid =3D find_vpid(who);
 		if (!pid)
 			ret =3D -ESRCH;
+		else if (type =3D=3D PIDTYPE_TGID)
+			pid =3D f_owner_tgid(pid);
 	}
=20
 	if (!ret)
@@ -250,6 +267,11 @@ static int f_setown_ex(struct file *filp, unsigned
long arg)
 	pid =3D find_vpid(owner.pid);
 	if (owner.pid && !pid)
 		ret =3D -ESRCH;
+	else if (pid && type =3D=3D PIDTYPE_TGID &&
+		 pid_has_task(pid, PIDTYPE_PID) &&
+		 !pid_has_task(pid, PIDTYPE_TGID))
+		/* F_OWNER_PID takes a process ID, F_OWNER_TID is for
threads */
+		ret =3D -EINVAL;
 	else
 		 __f_setown(filp, pid, type, 1);
 	rcu_read_unlock();
diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7f..7816c68 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -592,7 +592,7 @@ lease_setup(struct file_lease *fl, void **priv)
 	if (!fasync_insert_entry(fa->fa_fd, filp, &fl->fl_fasync, fa))
 		*priv =3D NULL;
=20
-	__f_setown(filp, task_pid(current), PIDTYPE_TGID, 0);
+	__f_setown(filp, task_tgid(current), PIDTYPE_TGID, 0);
 }
=20
 /**
diff --git a/fs/notify/dnotify/dnotify.c b/fs/notify/dnotify/dnotify.c
index 9fb73ba..862960c 100644
--- a/fs/notify/dnotify/dnotify.c
+++ b/fs/notify/dnotify/dnotify.c
@@ -366,7 +366,7 @@ int fcntl_dirnotify(int fd, struct file *filp,
unsigned int arg)
 		goto out;
 	}
=20
-	__f_setown(filp, task_pid(current), PIDTYPE_TGID, 0);
+	__f_setown(filp, task_tgid(current), PIDTYPE_TGID, 0);
=20
 	error =3D attach_dn(dn, dn_mark, id, fd, filp, mask);
 	/* !error means that we attached the dn to the dn_mark, so
don't free it */

---

WDYT?

Kind regards,
Alex

> and SIOCGPGRP return 0, which says that no signal will be sent. But
> send_sigio() and send_sigurg() look a PIDTYPE_TGID owner up with
> PIDTYPE_PID and keep sending signals to the process.
>=20
> Look the owner up the same way send_sigio() and send_sigurg() do, so
> that 0 is returned only when no signal will be sent.
>=20
> Fixes: cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead owner
> task")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
> =C2=A0fs/fcntl.c | 13 +++++++++++--
> =C2=A01 file changed, 11 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index 3b2fb2fa6a4b..1e49041ca63a 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c
> @@ -192,6 +192,15 @@ void f_delown(struct file *filp)
> =C2=A0	__f_setown(filp, NULL, PIDTYPE_TGID, 1);
> =C2=A0}
> =C2=A0
> +static struct task_struct *f_owner_task(struct fown_struct *f_owner)
> +{
> +	enum pid_type type =3D f_owner->pid_type;
> +
> +	if (type <=3D PIDTYPE_TGID)
> +		type =3D PIDTYPE_PID;
> +	return pid_task(f_owner->pid, type);
> +}
> +
> =C2=A0pid_t f_getown(struct file *filp)
> =C2=A0{
> =C2=A0	pid_t pid =3D 0;
> @@ -203,7 +212,7 @@ pid_t f_getown(struct file *filp)
> =C2=A0
> =C2=A0	read_lock_irq(&f_owner->lock);
> =C2=A0	rcu_read_lock();
> -	if (pid_task(f_owner->pid, f_owner->pid_type)) {
> +	if (f_owner_task(f_owner)) {
> =C2=A0		pid =3D pid_vnr(f_owner->pid);
> =C2=A0		if (f_owner->pid_type =3D=3D PIDTYPE_PGID)
> =C2=A0			pid =3D -pid;
> @@ -269,7 +278,7 @@ static int f_getown_ex(struct file *filp,
> unsigned long arg)
> =C2=A0	if (f_owner) {
> =C2=A0		read_lock_irq(&f_owner->lock);
> =C2=A0		rcu_read_lock();
> -		if (pid_task(f_owner->pid, f_owner->pid_type))
> +		if (f_owner_task(f_owner))
> =C2=A0			owner.pid =3D pid_vnr(f_owner->pid);
> =C2=A0		rcu_read_unlock();
> =C2=A0		pid_type =3D f_owner->pid_type;

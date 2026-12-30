Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601025;
	b=12qflkDzNRKhCu/MXFKK/2L1lASxgkXMSbh356KPDeDveHk4WCJLTQHMPIrNt3FOk8V0
	 SOwa/BCRbyw6t20wcbN6s2T29PNo0A53Vs7DcpC0G53k8vYGPsiM3O5fsFU6kaEdZyAMZ
	 uHUip3/+jg0PsIOdy5Pt+spukK2jd+5EOdUfV6nNjwzIMwns3NKzEQiPMArfg/BnC1CyH
	 mvzc7YpO7hpNNgBdXW5r3CTOyvvM8uyiNyGk0XVUoy7SjPIkRE6V2ibuPntInDRC4mv0P
	 LiAh69w8w8Yz+aALM47vx3n4WHaS51J0aXtgyQVvbMxsdp18CNYNkFjS9bR7okEkcoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601025;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VflG9x5prHmqr5fCdnH6RxlDsmZViKCzheTKS3jKn8E=;
	b=jKQJQO9sl8QRTcaYlNYvznHo3/dUCj9Hmh/ByvtncO93lfqWUZ7eSpLZtF8cvcdIl2T+
	 lQVUaeWFETOXFiL/VWD6HeMmAbbZMVgsZurqILXAcN9xzbLidfmo4tK+aDKBvLYrbCtaR
	 3zaGpardOC09kaNbX0USe6NTm8e41vARjgr4cND/GgdDoR2u6z6CTuEjCtSu1GtZs4Mks
	 MVPsOW0sm+bo/6XQMIp7ig4F2srL9IuUBteYQXPQ7r9Dzq7M5siKhW7yfnl2D4CbmgswY
	 v/Y8sbM2TM8NYejMNhAYtT8N06VXL3+hD44tf62+ESfxVURO8hKvHv+Ur/sUtMG1Jcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D90A606A335
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 03:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D90A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ab487eddaso1945593eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 19:23:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601024; x=1799205824;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VflG9x5prHmqr5fCdnH6RxlDsmZViKCzheTKS3jKn8E=;
        b=O1S2JOunutH+znaJtMXH1gitUvteOaE06eFIFIb6OY8C4oI5ePCDmu+uqgz6eE40Mu
         LIGe8UPbrQCtZ/ZGTmZMdNuKgBcbvt54ffZrnWzrh/XNfSFR5NgRsu+Cjh+/HEe22xeH
         sAG+79P/TnC2daKxdvxH5aqXECZhUpOs8vsTh6lqtbLOTyt9nDV4Pqt7gAXvX7NmAob5
         1Zv+bKmU3SC+xE4xwLFhRfxWgv3JjHfs9UcXtcDItYM3JNA9TASoPIOeAA5lsnV+652e
         yEkSrFt6dmA/10q7pv4zsILrM5gIH3G7JgRDQSv8r93d47rPJjXsIhye1Qce52ln3wm4
         lyJA==
X-Gm-Message-State: AB4q+uH/rWKA+nPuelXImRK+mTTWZqD9t/uDHQrlmC2y3Tayl7Vt9zbS
	HlXVY/Jat9LYBF60YmsVdZSBwwdyU6EN2oCxQ3BC/hkoIOORX1GuM3Xg
X-Gm-Gg: AZFdTZc12T2rcvJ4H5bhEU5nux68K7AtZYsgeB9pidoVAC77ZktLbfKfYq2O5Fxhhjf
	RZF/Wx6RrPEia+7qgzK3CUWk5VEBzhXsYIViaeRtDbeseHfnv5JNm08JBytmNS/g9d8Y0ppIYIl
	nZD+139rHnUJzx6DyjmfDrw0I2Ak5UALw1A+eW3OlClKFl8ki8ySh5DDr+VqdSIKpsSdGtepOPe
	V+3iw/KvCoKgetM07eZ7SR/og85p3fsn3eNYdUZ6pd93l9gWg3JkgyfboXxbPDZlQmCw/xox8Jl
	HKYORsGtYoWV/AZy3WZoZxax5iR0XuRBmXLoxnw2hvgO6XORgK1R0i9v4CEw/dVnJlx+p71ZMJm
	sTZQwJnp7F5qeAssV2EYB6hSr4fRcUGMONbLF/xtLx9S7/F//Ugq42Piq8D9Bli8tnCGFPGE3lQ
	aHrCwqpAdhG0NZnz0GHHuMgMcqESEmhNIvcPct3ox8kpxftvkXayNakHGh84BaSy28vS1Qsm/43
	Ya4JZcCxI4hlkxfrdptAMn7EX5np2DsrqUUiH7TryTpg63jTKBMlshp/aIc9u+kUr8VO7fKnEp1
	XfoF8RFLYSa0sopHsIcrBlVCM0FWfyC50nzkGfM4qyP/jCFxxek=
X-Received: by 2002:a05:701a:6959:20b0:1b7:7637:2517 with SMTP id a92af1059eb24-1c9b75ff4ecmr24223642c88.8.1798601024132;
        Tue, 29 Dec 2026 19:23:44 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm109160176c88.11.2026.12.29.19.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:23:43 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: brauner@kernel.org, ptikhomirov@virtuozzo.com, alexander@mihalicyn.com, viro@zeniv.linux.org.uk, jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] fs: check ownership of detached mounts in mount_setattr()
Date: Wed, 30 Dec 2026 11:23:39 +0800
Message-ID: <20261230032339.903640-1-yifeichu24@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mount_setattr() authorizes the caller with may_mount(), which checks
CAP_SYS_ADMIN in the user namespace owning the caller's mount namespace.
However, do_mount_setattr() also accepts the root of an anonymous mount
namespace without checking whether the caller has authority over that
mount namespace.

A process can pass a detached mount to a task in another user namespace.
That task can then use mount_setattr() to clear security-relevant mount
flags or change mount propagation, even though it lacks CAP_SYS_ADMIN in
the user namespace owning the detached mount. open_tree_attr() is affected
too, as it uses the same code to change mount attributes.

Require CAP_SYS_ADMIN in the user namespace owning an anonymous mount
namespace before changing its root mount. Do not apply the origin check in
check_anonymous_mnt() here: its origin check is needed when copying mounts
between mount namespaces; it would reject a detached clone after the caller
unshares its mount namespace even when the caller retains authority in the
mount's owning user namespace.

Keep namespace_sem out of the fast path for attribute changes to mounts in
the caller's mount namespace. Detached mounts and propagation changes still
need namespace_sem while checking authorization and updating the mount. The
capability check is therefore done outside mount_lock, and the mount's
attachment is rechecked under mount_lock before applying any changes.

Fixes: 2a1867219c7b ("fs: add mount_setattr()")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/namespace.c | 44 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5297,9 +5297,24 @@ static void mount_setattr_commit(struct mount_kattr *kattr, struct mount *mnt)
 	touch_mnt_namespace(mnt->mnt_ns);
 }
 
+static int may_mount_setattr(struct mount *mnt)
+{
+	if (check_mnt(mnt))
+		return 0;
+
+	if (!anon_ns_root(mnt))
+		return -EINVAL;
+
+	if (!ns_capable(mnt->mnt_ns->user_ns, CAP_SYS_ADMIN))
+		return -EPERM;
+
+	return 0;
+}
+
 static int do_mount_setattr(const struct path *path, struct mount_kattr *kattr)
 {
 	struct mount *mnt = real_mount(path->mnt);
+	bool namespace_locked = false;
 	int err = 0;
 
 	if (!path_mounted(path))
@@ -5317,13 +5332,14 @@ static int do_mount_setattr(const struct path *path, struct mount_kattr *kattr)
 	if (kattr->propagation) {
 		/*
 		 * Only take namespace_lock() if we're actually changing
 		 * propagation.
 		 */
 		namespace_lock();
-		/* invent_group_ids() walks the tree, only walk a mounted one */
-		if (!anon_ns_root(mnt) && !check_mnt(mnt)) {
+		namespace_locked = true;
+		err = may_mount_setattr(mnt);
+		if (err) {
 			namespace_unlock();
-			return -EINVAL;
+			return err;
 		}
 		if (kattr->propagation == MS_SHARED) {
 			err = invent_group_ids(mnt, kattr->kflags & MOUNT_KATTR_RECURSE);
@@ -5337,6 +5353,22 @@ static int do_mount_setattr(const struct path *path, struct mount_kattr *kattr)
 	err = -EINVAL;
 	lock_mount_hash();
 
-	/* Checked under namespace_sem already if the propagation changes. */
+	/*
+	 * Detached mounts need namespace_sem for authorization and revalidation.
+	 * Drop mount_lock before taking it, since the capability check may sleep.
+	 */
+	if (!namespace_locked && !check_mnt(mnt)) {
+		unlock_mount_hash();
+		namespace_lock();
+		namespace_locked = true;
+		err = may_mount_setattr(mnt);
+		if (err) {
+			namespace_unlock();
+			return err;
+		}
+		lock_mount_hash();
+	}
+
+	/* Recheck after taking mount_lock. */
 	if (!anon_ns_root(mnt) && !check_mnt(mnt))
 		goto out;
@@ -5353,7 +5385,7 @@ out:
 	unlock_mount_hash();
 
-	if (kattr->propagation) {
-		if (err)
+	if (namespace_locked) {
+		if (kattr->propagation && err)
 			cleanup_group_ids(mnt, NULL);
 		namespace_unlock();
 	}
-- 
2.43.0

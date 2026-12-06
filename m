Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590577;
	b=126Bu1msrNLvjhcKly/2+5SBi1I/mTRxwFhqRcILBpZLDxsyVAGtStqE3SK4csbzZNva
	 hV6LN+RAgmHGB1kfV5H8Qz1ihhORspOXBhYD2eNnlWN5KU5jxeegoICzUT8biLb+zZ6fE
	 wwne9kBGVGkmcyhHAkmCqYmwTHjql8WjHDcew2QeSx3pjAUbndrkYQmR12MQzUqEP2YkZ
	 xncGsTL+RJT9mfg25ZiLk26TtlGEFsWeGf5+PGPaLu6WfsWb/IjNobd2U2SyKxtuLgqUy
	 4Mu6LVK/cCmnlBZDOdYLhELanNjwEUoi7lKfRZ/+99i6Abi8yRD1Z1l9lC77LoNfoBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ko8BaiowH0S2xCPs8ShYHZXWOidrBtztEcY2KuHXJ8g=;
	b=nocwZ6Egpc5uQDypC7cMI/wqmFNvtEvabjedYwkg2SK87C6Ui2g4sADQ2GkTGxbpi053
	 YiSdRRS2X2qz29QG5+QG48iFSozhjxoB/HrGDdliZAAtN14xIhG7dF1sgtrd20h6WCGjS
	 YQRgZcQZZ0WmV3UU9Ne5bofAkdtz1Kg0hVQEhe8EVn0tk2Z7k6ssSdh/QySo6lrFPkzn1
	 IMuRzLycIXxduT/YpLXS5tRAuVGp3Njt+3E1JqoilDXwrlOri44/3ALXnkKfCBEqGesoD
	 906QC2wZc7oT/7d9UEdenEPmjRbAARNzKAobUx0B8LsWFtOXnzG0B/Q/TSfUaNtNc4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSiVRz4t;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DD2606A31F
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DD2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSiVRz4t
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so4346504eec.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590576; x=1797195376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ko8BaiowH0S2xCPs8ShYHZXWOidrBtztEcY2KuHXJ8g=;
        b=wSiVRz4t6q6RXUBd6BDkQqmL1FE9P1cGPTcaLHFq089idIC6YN3d1CaelkUGeCvBWD
         SMRPwZ+fD+Y8YtYvLHyxqaZ+gE94Cc0DFazD6zM5Stot9YpiVPtNm4Bt3bIDfj3kFMH+
         2IKGVEP33c/PHfMuwa9sSBKiHW4YdKJiFpstym9BNOt/NiDzhIih6VDtS9Ou4qtZi2vG
         Zet88x+JeVu7FXbIOwCFkOrFzt0QDvKMi4zwX/mB81ZOpX2N6OpYSlnTkNAc5OH7apFy
         253d+HEhbrEhNyxtTzsdY6MHbVovEXqA0QKTRc3R2SwDm8q32mysOA2VaKx2vHipUsny
         4L8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590576; x=1797195376;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ko8BaiowH0S2xCPs8ShYHZXWOidrBtztEcY2KuHXJ8g=;
        b=KGc8CSTsorNnK6ljtk+wFCozrfjxIfXm0kTyScC18IOA0nSC/Ombu5XWjBEQMke3hR
         TtNDlRp4JDMptNYP6t9jp1ZthPpmpqC1cnJTx/vGn+eCMcgAOdJtcyi6CmxXleI3bZij
         fJ117mcUzzResL0xjpLhNVrD1yj1dekkqzBCjSC00MukEEl4aBaY2nF55f0PK6qrT/kl
         0bxEtgCr28mgKbQCAdeGf1orgErCe5jeyCi51UImLil+Irqva2NzyDPPk4S1lpUGFae+
         bokGKpt5rIlfS75dzWuVbrBXAXQEyb11GOijiYZooT7p3dEwzfcK15CmS/qhTXaKA7Uv
         jeVg==
X-Forwarded-Encrypted: i=1; AL+hErF22yDqXsPp6182ofEZ0Z0MJemPUUXT8z21MzZm1HUR9oqC4lhwVai13zjt/B5FhYGq52u5hThlTx+ko1u+@vger.kernel.org
X-Gm-Message-State: AB4q+uGDWHXGWvwJeyansAJeByCUq9YBDqs2duAiTIvcZhaQnejIwU80
	JuZke2s6L6VltORM7XPq1Wn3tPrgNuic4Ua54L1+DpXHUFoIW3pI6k0S
X-Gm-Gg: AZFdTZeeo9BM2zWHXoldAD7S7WX4ckMAD78jNQaSqFA2sPif8gK6k2lz6qOp0nrrpOA
	cXCX/KYSdaH4UTnM4tCsbEBYy2rRxhwalOERUeg1hnhgLRDvwudn6crO/KE0Mi1C2j0lZ9UFYgn
	ShjZ4Jr4ngZLPRPhA5tTpQ9Ny3ux/MTM4ZbgnxioJPYBq6mj9Vr7fl9asOeHhtDQX4ygSxFhuvN
	//cLViBCMKORglY2OaF0/2LBv9KiTdCCg/2NRsXYVh98j+Cs1RtbvXyRQi/s6xfEZ38U8Pi+0tD
	O33BbACj/Z918qY1S0exbzF+K5R6Qiwkv+aLlIv8BJKSbwbY0/DybP1ziJ4OWgq1hwkOAOBsh9d
	LaVqY+x76scxa8gxDPphKrrKoP6D1eXQ2Ez8OSlNX91TbKWJuatKc+ck2Fn3LTKcc8RLAgtRnqe
	HtEqZTIcHVlRL8gqABt/zPybwpCNSdBFTKSMNd07rCl0oMHCec0ICwSWHqIg5/W0ZCyjBZNowsI
	ZnztM0hCJG4fYOFlpNjmc0Z8LEVY5Ss95KKJtwYFJSPx4tklMeRXY31if1EmOb1o1tVqRhxDpW5
	SIjmjSVHv5bqXXmZeCgheInJ8u1wLQJfcPGorLu5A3KgxWSPl8UEGeU=
X-Received: by 2002:a05:7301:c009:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38751fc4070mr8047791eec.1.1796590576100;
        Sun, 06 Dec 2026 12:56:16 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm34221831eec.20.2026.12.06.12.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:15 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] orangefs: avoid recursive i_lock deadlock in orangefs_inode_getattr()
Date: Mon,  7 Dec 2026 04:56:12 +0800
Message-ID: <20261206205612.1574425-1-zong.carry@gmail.com>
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

Since commit 5e4f606e26d6 ("orangefs: hold i_lock during
inode_getattr"), orangefs_inode_getattr() holds spin_lock(&inode->i_lock)
when checking staleness and updating inode fields.  However, both
orangefs_inode_is_stale() (for existing inodes) and the default branch
of the type switch (when orangefs_inode_type() returns -1) call
orangefs_make_bad_inode(inode) while inode->i_lock is still held:

  orangefs_inode_getattr()            /* takes inode->i_lock */
    -> orangefs_inode_is_stale()      /* or default: branch */
      -> orangefs_make_bad_inode()
        -> make_bad_inode()
          -> remove_inode_hash()
            -> __remove_inode_hash()
              -> spin_lock(&inode_hash_lock)
              -> spin_lock(&inode->i_lock)  /* recursive self-deadlock */

This deterministically deadlocks the CPU while also holding the global
inode_hash_lock, stalling inode lookups system-wide.  Because
pvfs2-client-core forwards objtype from the server's GETATTR response,
either a changed/unknown objtype from a server or handle reuse for a
different object type can reach this path.

Make orangefs_inode_is_stale() a pure predicate without side effects,
drop inode->i_lock before calling orangefs_make_bad_inode(inode) on both
error paths in orangefs_inode_getattr(), and invoke
orangefs_make_bad_inode(inode) explicitly in
orangefs_inode_check_changed(), matching orangefs_inode_setattr().

Reproduced the lock recursion with lockdep enabled against an unpatched
v7.4-rc5-gd14d00a5fea1 (clean untainted boot) using a mock client-core
returning a changed objtype on GETATTR, triggering a circular locking
dependency between inode->i_lock and inode_hash_lock followed by an RCU
stall:

  WARNING: possible circular locking dependency detected
  7.4.0-rc5-gd14d00a5fea1 #1 Not tainted
  ------------------------------------------------------
  builder/1234 is trying to acquire lock:
  ffffffffac014998 (inode_hash_lock){+.+.}-{3:3}, at: __remove_inode_hash+0x25/0x130

  but task is already holding lock:
  ffff88800ea84890 (&sb->s_type->i_lock_key#32){+.+.}-{3:3}, at: orangefs_inode_getattr+0x485/0x1870

  Call Trace:
   __remove_inode_hash+0x25/0x130
   make_bad_inode+0x5a/0x150
   orangefs_make_bad_inode+0x2b8/0x3c0
   orangefs_inode_is_stale.isra.0+0x107/0x170
   orangefs_inode_getattr+0x135a/0x1870
  ...
  rcu: INFO: rcu_preempt detected stalls on CPUs/tasks

Tested against the reproducer on v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: 5e4f606e26d6 ("orangefs: hold i_lock during inode_getattr")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/orangefs/orangefs-utils.c | 42 ++++++++++++++++++------------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/fs/orangefs/orangefs-utils.c b/fs/orangefs/orangefs-utils.c
index 9ab1119ebd28..bc7dc635abc0 100644
--- a/fs/orangefs/orangefs-utils.c
+++ b/fs/orangefs/orangefs-utils.c
@@ -212,7 +212,7 @@ static void orangefs_make_bad_inode(struct inode *inode)
 	}
 }
 
-static int orangefs_inode_is_stale(struct inode *inode,
+static bool orangefs_inode_is_stale(struct inode *inode,
     struct ORANGEFS_sys_attr_s *attrs, char *link_target)
 {
 	struct orangefs_inode_s *orangefs_inode = ORANGEFS_I(inode);
@@ -221,16 +221,12 @@ static int orangefs_inode_is_stale(struct inode *inode,
 	 * If the inode type or symlink target have changed then this
 	 * inode is stale.
 	 */
-	if (type == -1 || inode_wrong_type(inode, type)) {
-		orangefs_make_bad_inode(inode);
-		return 1;
-	}
+	if (type == -1 || inode_wrong_type(inode, type))
+		return true;
 	if (type == S_IFLNK && strncmp(orangefs_inode->link_target,
-	    link_target, ORANGEFS_NAME_MAX)) {
-		orangefs_make_bad_inode(inode);
-		return 1;
-	}
-	return 0;
+	    link_target, ORANGEFS_NAME_MAX))
+		return true;
+	return false;
 }
 
 int orangefs_inode_getattr(struct inode *inode, int flags)
@@ -297,14 +293,14 @@ int orangefs_inode_getattr(struct inode *inode, int flags)
 		goto out_unlock;
 	}
 
-	if (!(flags & ORANGEFS_GETATTR_NEW)) {
-		ret = orangefs_inode_is_stale(inode,
-		    &new_op->downcall.resp.getattr.attributes,
-		    new_op->downcall.resp.getattr.link_target);
-		if (ret) {
-			ret = -ESTALE;
-			goto out_unlock;
-		}
+	if (!(flags & ORANGEFS_GETATTR_NEW) &&
+	    orangefs_inode_is_stale(inode,
+				    &new_op->downcall.resp.getattr.attributes,
+				    new_op->downcall.resp.getattr.link_target)) {
+		spin_unlock(&inode->i_lock);
+		orangefs_make_bad_inode(inode);
+		ret = -ESTALE;
+		goto out;
 	}
 
 	type = orangefs_inode_type(new_op->
@@ -348,9 +344,10 @@ int orangefs_inode_getattr(struct inode *inode, int flags)
 	/* i.e. -1 */
 	default:
 		/* XXX: ESTALE?  This is what is done if it is not new. */
+		spin_unlock(&inode->i_lock);
 		orangefs_make_bad_inode(inode);
 		ret = -ESTALE;
-		goto out_unlock;
+		goto out;
 	}
 
 	inode->i_uid = make_kuid(&init_user_ns, new_op->
@@ -402,9 +399,12 @@ int orangefs_inode_check_changed(struct inode *inode)
 	if (ret != 0)
 		goto out;
 
-	ret = orangefs_inode_is_stale(inode,
+	if (orangefs_inode_is_stale(inode,
 	    &new_op->downcall.resp.getattr.attributes,
-	    new_op->downcall.resp.getattr.link_target);
+	    new_op->downcall.resp.getattr.link_target)) {
+		orangefs_make_bad_inode(inode);
+		ret = 1;
+	}
 out:
 	op_release(new_op);
 	return ret;

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.49.0


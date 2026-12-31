Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736813;
	b=KHSi7LEw1z6hjl25hAxJY+YDQEakLeR2XnCsZirhM4+meCPlXX1+OS5xJgoBkxIGX6Ve
	 AYrLf1yc1n7Y2aFH9rJuRqoiYyj1vjohTevci6gbqlqu9W52t84cZqW8fch5sgHZks6qF
	 ZxrbO0gQcjrvb3fd5GiTeoj2fzvlRMEFr6mBu1aJynZwTO2Uf3565aym+1RQItGZ2lIPh
	 Lt2ANz8WI8CtVtWGXCZupDbBU+vGuekzW9eIRgXqimPuiY5oPk8u8wL5U8iSf9USbGDcq
	 aeUIfS4FUGBSAFfClHOVnfSHong8++YYZMa5HShBU7mkT//OXcs55dPDW6pqOTPB0Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736813;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QrgOkPEmOWoARus7ktRRd5sT7MLjxptRMFxuMA3trww=;
	b=hhTJjuwY3dacYd3kka1va/MMtEubecbRKS0E9tR/YgYVOFHwVdJjY+IS8iqnH3qZZTGy
	 TOZw8n+1unEKIAAox46vrB/CfF2lT9Sj1lplJppfDz+xD3qg8TIs0BfAbZXjVyS4MtIeO
	 xLbn4eHbBAx+6AL5N+HqVTs5LggMGi7M7ze/PXpG217ay3TSVXrftU39Iba5RUebpY4Gq
	 efj1sMWQfKb5UT9YxMCpQ0o97WNw7eL9k/sDiepSlU1CrROl/ozs4bQc1kGLJQ59CcdMU
	 2h1ojKCzQrkUpKa0FmdEmlLqsKlSGLeRzaQaa59RD925V3cFjHF8J2nwAPpEtTQhyaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7PWuOmZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA2E606A685;
	Thu, 31 Dec 2026 17:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7PWuOmZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C133D1F000D0;
	Thu, 31 Dec 2026 17:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736813;
	bh=QrgOkPEmOWoARus7ktRRd5sT7MLjxptRMFxuMA3trww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=f7PWuOmZYEzM9IWTnWLljCzgGDNle4jJHiFgMcvNzDmqdc/CIB6zbzBx5me+GNpUv
	 mxZSRsICTZXuS90VZjyhqyXr1liOX8EZhJ5OAr8C7E908i9LfUKZFw/oHm85eUI+3x
	 +YA5qFjZ2iDBn1qDPmjYRlA0kapejTfCsI/5sVfO7qgzEHSQW2SMGub469WdNWOwj1
	 JGrKWn3PLMTzeZpW/VKTh5PaWpl7rDOoolnpz6rE+U2v/xDdT2Zs0yatKw8g/Kkz+e
	 RwofPThOEO2QS2G/A9l0I14pCq5Gw6xVXa8aHC/JVNnOJpv4KaRv4xyHkgA4PUzkWc
	 T1b9ZZwNXw7dg==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 31 Dec 2026 18:06:30 +0100
Subject: [PATCH 1/2] fs: annotate racy check in mnt_ns_tree_remove()
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-work-nstree-remove_race-v1-1-c1c90ec04116@kernel.org>
References: <20261231-work-nstree-remove_race-v1-0-c1c90ec04116@kernel.org>
In-Reply-To: <20261231-work-nstree-remove_race-v1-0-c1c90ec04116@kernel.org>
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Yi Wen <shicenci@gmail.com>
X-Mailer: b4 0.17-dev-106ec
X-Developer-Signature: v=1; a=openpgp-sha256; l=2274; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lgNeNFi2SKeueOfpJuQRlWYBjPxRQrKArvZHw8CNbmE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrNouc4jMoTy/RV5FIPs0minC6B4IsSzKdy7VS+
 T0GOUDwZKuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCazaLnAAKCRCOsFbVPuyx
 LcYaD/9ScLpGiI0UgDytYXby2N3pegdEfOZdPgckKh2ZSYPm99IntjFabl4+hktHnerHi3FV/vR
 WBh8AI2OHF8EPn546IeQVOTbaiVM44JDEIzMdtAd47VLq+NeFrJjb8AkNXxN4Jj+zRlVIg4Q4ti
 G61ZQYnvqYu/P+3UL0GlG+lzpUripQLvuoqzzLKt8ZKq5/qgrb7PKEKlqP+ImSE1m+Ywgxkr0gQ
 I4oeCZP9XPX3fGHgmxfTrgpG/bDr4XeG7hh0JvZVZ5WWh0hDH11ZNG71DIOYlsLNoh8dDK5P9GZ
 pj44d1Tx85ymyliODhIO2MnVl2mhgE/Rs2f2AmOLknLesRdV6YfjiphGvsLy5HDAKkRt65gLma6
 7nIowojvDZoDiOO7omsbj9MyWUalftC/wJhyD86e0qoww1CNoDNgEehBcRiDFfFKac49KINkiyw
 za+a1MNCA1KbRb+RxRWZdQyBCzcZ6lMgOlGsoV4ZJzRWNDt6nnbmQBlOvGtwk/tzv6Wg95AxUX3
 SnSNsdsBCnBZDw0ICYjU6c3QfP+hy+2M0KK4vWxIxeyz1RnzkvD4kkksQWxwN07qfvn9heYCeDu
 1s2/kKF3YAbFVnpg/8Dvd+JInMo8F18+2ve4xFY8m0WUtjLsBL7RiC7Ld6KlREiKRctVkHHnyvB
 HesJ5LVk6LX+ceQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

KCSAN reports a data race between the ns_tree_active() check in
mnt_ns_tree_remove() and the removal of another mount namespace:

  BUG: KCSAN: data-race in free_mnt_ns / rb_erase

  read-write to 0xffff88800b6d36a0 of 8 bytes by task 37666 on cpu 1:
   rb_erase+0x383/0x640
   __ns_tree_remove+0x88/0x280
   free_mnt_ns+0x7b/0xa0
   namespace_unlock+0x36f/0x390
   put_mnt_ns+0x135/0x170

  read to 0xffff88800b6d36a0 of 8 bytes by task 37664 on cpu 0:
   free_mnt_ns+0x49/0xa0
   namespace_unlock+0x36f/0x390
   put_mnt_ns+0x135/0x170

  value changed: 0x0000000000000001 -> 0xffff88800b74cea1

Anonymous mount namespaces and mount namespaces that we failed to create
were never added to the namespace tree. So we check whether there's
anything to remove before acquiring ns_tree_lock. This is racy but it
avoids pointlessly acquiring the lock.

The race is benign. A node is only empty if its parent pointer points to
the node itself. If another mount namespace is added or removed our node
might get a new parent but that's always another node or NULL. And since
we're freeing our mount namespace nobody else can add or remove our own
node at this point. IOW, the check is never wrong so simply annotate it.

Fixes: 38f4885088fc ("mnt_ns_tree_remove(): DTRT if mnt_ns had never been added to mnt_ns_list")
Reported-by: Yi Wen <shicenci@gmail.com>
Closes: https://lore.kernel.org/all/CAPHJ_V+eodEFqWm-REnYawN_0cji+COvycUbMAxB-OoAMPLxYg@mail.gmail.com/
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 24c3751203d7..d226558465cf 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -146,8 +146,11 @@ static void mnt_ns_release_rcu(struct rcu_head *rcu)
 
 static void mnt_ns_tree_remove(struct mnt_namespace *ns)
 {
-	/* remove from global mount namespace list */
-	if (ns_tree_active(ns))
+	/*
+	 * Remove from global mount namespace list. Other namespaces may be
+	 * added or removed concurrently but that never makes our node empty.
+	 */
+	if (data_race(ns_tree_active(ns)))
 		ns_tree_remove(ns);
 
 	call_rcu(&ns->ns.ns_rcu, mnt_ns_release_rcu);

-- 
2.53.0


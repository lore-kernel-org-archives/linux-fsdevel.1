Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892162;
	b=vClqhn09SiTWRzzuC1KEcuOJA4hv1JJB+RUdAf8oKMSrFtiWoWhcxQLFTqkTzU+gECkf
	 d6m5SyxWbAi93rxdWKH9WcG27sh6TV2WNzFWws/H1YOau3Q4iVq9jtt+ZTFf5vfeURQq+
	 NL0mADr5mO3qtvQ+by2qsXmbCu71nWExqZ1ZoikELDAd4U8LWM/9VKS4Rque77J6nCvsq
	 GDt1mM0wBSZqRV2H6U6Vm520CfuNjBvAgnZB0o0wwQg2/j04IB3EOaMpl7p8mcsngHo7F
	 qh+2nP/nky4u8Gi3QeY6y3fkM6IotZftRs3A6IvKVR6l2DJX5phuXZHmCgzmIK+sQ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892162;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3xQid+2rpZkLNCSjEBFz6+hTjhV3kOLRqYguSkvaXQY=;
	b=yVXHK/alLCHyd7oDQRASePSdS8OWm7Ez+EUTzM9kKbGahIsZ1qLcs1+RLGVylT9lAgqo
	 yVPKwSJuflb/1uOqQeSViZOtuF4cA2hO1aI4nYEH7XZxnYjRUmrQhUTqfVtZMAbft+hos
	 2q5k6qkBoGYzVKZSCIiPRjnIJM/CR8ABeyQdzE3K18GsmJFgZxVqvpyn7FYQScGb0Xb4u
	 fHiHrOS/id10MPM4Y5DpgyNYgTiHB8s2gHv7/KIJzJM1afItdo1WiGXhB3GxDyA0/0oVt
	 h5EdKzo49/P7rp1inen7c0+/LtGoRF1NRuSYVtNCFLy7WnhPnGekcPx2HIKHCM38uaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ww+WcD6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0A2606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ww+WcD6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0A401F000E8;
	Mon, 21 Dec 2026 22:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892162;
	bh=3xQid+2rpZkLNCSjEBFz6+hTjhV3kOLRqYguSkvaXQY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ww+WcD6Q8EDJVvL2EMqy0YP5CKbAwnH23/WKpyWWCoQJejSKLVM1E/eH1eTBE5kuS
	 GZAgpmPTyuFnXa6NJBr2lkYH3DaPUk6ophLTMBDl3JSxQI06QSGca463Mbp+vd/j6R
	 TxBCW6m3ZL4V649sdbmjZMrxmfsabRfIC70bv4FN9R3Nfys84dxi9Jf3H3B1dkGOa1
	 LsTw92fR8wxqnJ/IC7xOlDkz4affezjUehZnU1EKXD5DeUZ94MYwXx4OOv4YOpnR+Y
	 vmFIoY6larwFUfWEfOU4InD19gF5JvcuvqZklpVy7r+7aW091eaV3K/Sw9e6YPqk4G
	 O0ehzY5184tcw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:29 +0100
Subject: [PATCH RFC 10/30] Documentation: filesystems: stop mentioning
 d_time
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
Message-Id: <20261221-work-dentry-atomic-v1-10-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3046; i=brauner@kernel.org;
 h=from:subject:message-id; bh=4ft6T3XyqlZyIdt+lLjNUWJ7DCQz0FbNJe9sX9zVVKk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKaf6p+3tGmyQnvNIH/ZH5zWeSgqZv5zJuANco
 JFuBUOAXZmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn+gAKCRCOsFbVPuyx
 LZaYEACGRJ193NrmDCsMx3xHnZHjJO3lVX3im840my9QlgTlDzXFUMi/chLHv+v9tdS7AI8oolC
 WFfCWPOF/dgB0jUaQkXfRxGz6yWgwj3UrXes39F8+U/j8RWvX6rzrDRDhl+//UXecHLDvHBT75q
 It/5b1/GUofKGLdsb12veH00j53ptNMQuVMJbrNFhALb1yaeSkDVRUFDh8naxbjUVL91mJFI3Pq
 sX36f/ouPD9S8LX2ehrdVPlBDxmdJDDP217oN3Q2Eh02fq4AGsy3mx1FfIyThCNn5ZSrZvNeZ10
 QfxMnihGnh0AgW5NByBJ4t7HjEzXSA2Vjvk8STzCjz33oCpV46W5gmXoTceQwvTow76790AY/hz
 vcnNF9jA8MaJEhFjaqRAYULJFEkS07JWYItNIPhXvICbzbhao+3d+4Cm9pEU5yyibnkFv+JdbHL
 5YUBi1WFJL0blLYaZnLx8SrV0NhMJ1F/JzTn3Zbp8spBwBVR4TP1ZMwhHbDmGUco3Kxk/1u/for
 ELa/bEqbVzELgchwExTXOFTowR5ncaLgfUdHgeFtzvt3aUwkcMjo0vMmBxZxezkof5y+3NT4qPs
 2BR3+mnu/eVL4Erea0s9BxBo1+IE4SR3Desfjoj7WG4vc2r8m2bswy9mzr63kBEK8GdzivY0SVH
 GRjg2T1p/Jn5YBA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Neither fuse nor orangefs keep anything in d_time anymore. Update their
documentation.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/filesystems/fuse/fuse-caches.rst | 8 ++++----
 Documentation/filesystems/orangefs.rst         | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/Documentation/filesystems/fuse/fuse-caches.rst b/Documentation/filesystems/fuse/fuse-caches.rst
index 0778dd3d357f..f91b4c67b400 100644
--- a/Documentation/filesystems/fuse/fuse-caches.rst
+++ b/Documentation/filesystems/fuse/fuse-caches.rst
@@ -189,10 +189,10 @@ workqueue is disabled (``inval_wq`` is set to 0).
 There is yet another mechanism that allows to clean all the cached dentries for
 a mounted file system, which is by incrementing the 'epoch'
 (``FUSE_NOTIFY_INC_EPOCH``). Each FUSE connection will have its epoch value set
-when it is created, and every new dentry have its ``->d_time`` set to the
-current connection epoch value. By incrementing the connection epoch value, all
-dentries that go through ``->d_revalidate()`` will be automatically invalidated
-because their ``->d_time`` is be smaller than the connection epoch. If
+when it is created, and every new dentry have its ``fuse_dentry->epoch`` set to
+the current connection epoch value. By incrementing the connection epoch value,
+all dentries that go through ``->d_revalidate()`` will be automatically
+invalidated because their epoch is smaller than the connection epoch. If
 ``inval_wq`` is set, the workqueue to invalidate the dentries will be triggered
 immediately after the epoch is incremented.
 
diff --git a/Documentation/filesystems/orangefs.rst b/Documentation/filesystems/orangefs.rst
index 931159e61796..d5fa9e048035 100644
--- a/Documentation/filesystems/orangefs.rst
+++ b/Documentation/filesystems/orangefs.rst
@@ -534,7 +534,7 @@ d_instantiate().
 The evaluation of a pathname for an object resolves to its corresponding
 dentry. If there is no corresponding dentry, one is created for it in
 the dcache. Whenever a dentry is modified or verified Orangefs stores a
-short timeout value in the dentry's d_time, and the dentry will be trusted
+short timeout value in the dentry's d_fsdata, and the dentry will be trusted
 for that amount of time. Orangefs is a network filesystem, and objects
 can potentially change out-of-band with any particular Orangefs kernel module
 instance, so trusting a dentry is risky. The alternative to trusting
@@ -543,7 +543,7 @@ least a trip to the client-core, maybe to the servers. Obtaining information
 from a dentry is cheap, obtaining it from userspace is relatively expensive,
 hence the motivation to use the dentry when possible.
 
-The timeout values d_time and getattr_time are jiffy based, and the
+The timeout values in d_fsdata and getattr_time are jiffy based, and the
 code is designed to avoid the jiffy-wrap problem::
 
     "In general, if the clock may have wrapped around more than once, there

-- 
2.53.0


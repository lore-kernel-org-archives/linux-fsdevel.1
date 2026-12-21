Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892180;
	b=aRyubpP6HcDumt+EV5lSL6B8KM5xoB+G2fcR8pBPXfl/1V0goOxFKyIeaqUBKDI93wPb
	 N7KfBntv89T4SDP4+bW6GG3Bk50LkxtE1AQN5Hx/BxCY/kjmyFddtmUorVC5pZZIiXf2u
	 Yt6nNwd6Dd5cK0/Hks5VTwbziqlnXDRIPM2X4cZmxR+VfCsUnMJYRuaefPn+8jNcyCwKm
	 K9IgR5gs1WJcnX0cXmh0xvxABUNETKuzIgb2ch6zoEJ1HpWSbS9NQvdBso9YjvbOoDiAL
	 +45RfUHdqf2bDUfOpBgGad8q2UHxkotMI6kUabpk63jfhmdHp8buUmLSW/Vm+vTjHkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892180;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QDfnUpJnGQsab/7ufbiplETBAr0ELsBw9MiVNVZC9zA=;
	b=uGEG6l4w7K4xjzlnx/RGWx50XpRjHVfOl3guUTdO1/XSxBMQP0A92CGJ4FkSDy9lO+/7
	 LwuUfIBKHMahA8k/0zI+mqruKwu5iSImpQY/3RUwuHg65SVrRFzk/eRaNBQIP+cZ9R4fp
	 A0pE/DXGkVGETCMzTA/qqU6nztPbe36cuUtyV/17FL9c2WLG+PIC1+aNX3PMqthPI+PTd
	 WYyLrJKuTJrGVdPzxL+qGdfgZR6HQ8euLaTedHWPrDTeOyDa+Jw79XEJifADsp83un14B
	 wsHwn9FxJhBoHSUg92RZSB5IO+Zhx3ec5kAoQdWP1LncQDXNdxyx9ZnoPbnB0DpQRcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7+2jpu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCBF606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7+2jpu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7861F000E4;
	Mon, 21 Dec 2026 22:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892179;
	bh=QDfnUpJnGQsab/7ufbiplETBAr0ELsBw9MiVNVZC9zA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=H7+2jpu0PJU9rRLfIhiIyVAWunSzvWANOiOi1B88Fig/BVx0ROvVHQMvhnz4afiVJ
	 0fWc/sVYQyKARJMGJb4NAU7S4kPlywSFhMf/2N2XW+7sLj4ZCmGlKtkWQb2/zxggHV
	 j5pXm47KQ2nIea71CcqY3lKoQqqGEt1W/FVRQgey+/x6pHh75rBJSRHauI1R11VjUQ
	 N4U+Aacw41cXqk3BNYc9G/8fSxHhcJB3c/xcfC3oVWk2iIoo9EgnixeeFRxenG+7XU
	 7w2oXN4mt15RWay9WhYF1hVP+fS4gL8a7CrS3eAnNqQzTfkJOdK2YaVWS76jF7+qJE
	 WqrwwJVXH3/5Q==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:34 +0100
Subject: [PATCH RFC 15/30] dcache: use dget_dlock() where references are
 taken by hand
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
Message-Id: <20261221-work-dentry-atomic-v1-15-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1325; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Hz26GZUAXlDd2zTUJnpYlUfhcTh+IchL/U0uK6q6kbU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagCERPvTlo2G+cPMVhoeqSbMiRqG/dYtxxPH
 ti4zu+YNeuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoAgAKCRCOsFbVPuyx
 LUX+D/0fRL4N9BIt0d0/IJn/NisNx0lSWnM2/aZdzYSePboJaUbBE2WsfPKXBbzWjNjCnyVscyP
 dmt01AZvu13Dvin1FdcXk5i07FxuYUip8R2CyMe1yI4UVUGY9Pv7IlGl1qYVM92H5Nk/4599P5o
 JxDRRvh5T7mxRvSOxTZYijlfeaNAdSDiprKitGp3LQZVEuQ27fAJbw3xCLA6/g36UVAONAM8Z5J
 cL/dU7HshRLhBrj4pcxU9Tdx6O08vlj1cYV8kU7D9QLkIZV7wdau2fbLcqtreoo3pV0f+ABZfRC
 pFffAR2sQZg24BIoTfDsP2K15JXFSmxZdhoni5t0KD5wLWKsl3CRDx/Ap79nZVaCPdmjxcO5Kq/
 703nGfGB9FnsGsCd0VUGAkirGPLk1d1fKNak6UCDvAq3eDhPvnjks3+tgm51pmD9DXpULmqQ9sP
 aFfGyFSGlZ7sWArpd3hz3SUhyCLDbyFV6neNK9o0B3vthlvjMbSmCQTMwtrAVYiYH4B0MREfSsU
 dHYj+4xPQ+1TW0wEZ7ESRLocV7qlXNbjI90xUqj0jEr1nOd2Z7pyOV6voo26iIP6/WeMFdMEtvd
 cyKSk/foUjLnScmXQGbfIwn/HvUxyILxZxESL8mbZCKi+ulbgAgfUZVYGccytLIj5838xgQtylf
 bHG42w0zLYQtAPQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

__d_lookup(), dget_parent() and d_add_child() take a reference with
->d_lock held by incrementing ->d_lockref.count directly. We have a
helper for that. Use it.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/dcache.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 353313855641..f905c9d00a80 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -697,7 +697,7 @@ static void unlink_secondary_root(struct dentry *dentry)
 static inline void d_add_child(struct dentry *parent, struct dentry *child)
 {
 	if (hlist_empty(&parent->d_children))
-		parent->d_lockref.count++;
+		dget_dlock(parent);
 	hlist_add_head(&child->d_sib, &parent->d_children);
 }
 
@@ -1224,7 +1224,7 @@ struct dentry *dget_parent(struct dentry *dentry)
 	}
 	rcu_read_unlock();
 	BUG_ON(!ret->d_lockref.count);
-	ret->d_lockref.count++;
+	dget_dlock(ret);
 	spin_unlock(&ret->d_lock);
 	return ret;
 }
@@ -2867,8 +2867,7 @@ struct dentry *__d_lookup(const struct dentry *parent, const struct qstr *name)
 		if (!d_same_name(dentry, parent, name))
 			goto next;
 
-		dentry->d_lockref.count++;
-		found = dentry;
+		found = dget_dlock(dentry);
 		spin_unlock(&dentry->d_lock);
 		break;
 next:

-- 
2.53.0


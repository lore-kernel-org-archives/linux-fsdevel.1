Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903855;
	b=UWl/aAFVh4o5d+5xCYK4iI9Kh/y6iYSlOQc4Gs9oqX5kl9oh+qEFoO7JBOnkIYlyXX2y
	 CEogyleSh1K4bzoxvoKCzoDMgkakml83zWcvxO9lj4dqWBiWzbbExjUjbA50GxjrmUvyg
	 LA0UkoH58x8Xgn3kIt6hGlSFeBDk0d6x8AynDvhdJd5faLs3FzsFqwsgSkYeOi8YEaZe6
	 GiI9MyOi/0lUS5QovpBtsollPD9iC4gsWmR91VZbvUA097IG8M32Ip9GA9qfuXXLLGlkZ
	 Yqlrd75C5RVK0spCJ0ifZB83mINS6C7/HMADfrmkkqxQwpK1xnpRP1za6SowvDLaAzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903855;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WsNCu4Z4tPIHbhlxRrDksO0DUXUZr6d9y3biNh6WE+s=;
	b=e4jT/Z0Kz2Koik2eIgE2ty/vd3Hy3dapey+JN2elEdSJC6H7kPUrG9QS45wmYzfyJw0G
	 Rzr67hE+M+a9Zzg0hqX/I3GAxHr0EsPnptWUfmYwFl5v98aUgixkr4yZsHkrdMWXekVrL
	 hha1zjrLsNYfCve1QmHPv0WdAtBjG6TQhHcZXM8UXfbTvm2JjtWMj33KyDdkpXhImgSpI
	 06Aqhu6T/10APSKsu1QUCO85A7wbSu4PxyguNFd1jrYsXanic3yILsyhnbb0GDg6qp5EP
	 bv2vdBC2J9T5FJxDAeo3iQvTa7vfZ+VJ6BjROQZfWaJMk5+NQI4uNcWTn6wiA3MO9Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHtLMXZr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A1860A2608;
	Sat,  2 Jan 2027 15:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHtLMXZr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903854;
	b=glFbQ3SOmURkYQbB7beWnjdLVCBV4djpgnfRsH/gMSdCRtEUB+6UOOtIUlBIcEc+6t+s
	 2qbMAWzS3gYODJvc5BXdYMlIkPewcqnQfYWsdQ0rp2Qc09wHzCcGVmiIYLFfMiE9V5EYg
	 3wdOkFHDPL6dOJi2F+ypSZCB/ZrEbWSSzwxY6COqnZw/FhMehsleJXH3IkCAndFJNHltX
	 kC8SrVebeO9ilp5UtnEwEQ7C3zQxnG86c4okIkfwMJxb8h5T3xQjLw4H0Zl1fz3FBrtI8
	 M4seW/Bveqv0G0lGvAQWATePpxyYBmh4pM2JCFZQe5FyYk7/+EReNgQjLjKv55UKrwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903854;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WsNCu4Z4tPIHbhlxRrDksO0DUXUZr6d9y3biNh6WE+s=;
	b=tyHPheORH1TLweTz17Sw4lqkAbSY/3mGgIVubFBHYvZ5gKnKW3K7pYJj1r0Jn5NVV2h4
	 InNmMQ3Cbj441k48F6/VhPTZk05MNFHzYj1fpLcxjjw5B8ZApCevbU12LifgHDsgMJ75d
	 AZ6pR3+vCG/H0UUfCcm6JChsiWipDT947r4AA7WiXTQziPlTYx8xVKSXynapRJMoWfQDk
	 8y9X53QZv35MVPY5XwU9tCKt68/kx1lIMbyDPXpTULRnMosRjnep0wJ4gD2rbs6Sgrc3/
	 Y7kHJgYxvTaldsz2Y/OK7YUKoSfT6m/Fsv26xkrv+mJzeY+TBej+Dxfv4L/9n5P7qTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B4E11F02835;
	Sat,  2 Jan 2027 15:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903854;
	bh=WsNCu4Z4tPIHbhlxRrDksO0DUXUZr6d9y3biNh6WE+s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LHtLMXZrn0m4SSMq9exuFUA1OSqCQhyvuX71fnS9HPi/yRns+oarI7RmYgRTwNKOq
	 PhtLxY2lxFPQvBhC0xxbytFsM+4yoK/DMvG8Azpcb5v05vSoKCL/Cop6inX1n/pViD
	 ml53i6ySyLs66Gbg9WzwFnpct7LOrs5YEOu0MzLK8t5MQFwBrSNlO1PN39sbpzfxza
	 JwwdDm+RefPKb0h9M9NoW6bWF82jXwWp2u3uuxLf9PwHwWE48cSGMc7FSK49lt2rxr
	 VLgO2kfrLG8e6YZPFo3nU6Ua62/cNTY2U3+eC4XVbaRGttIUBKkBuOnyDo8gtEAesO
	 +G/kbRz3yOVkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73F0A59640;
	Sat,  2 Jan 2027 15:30:52 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:30:55 +0000
Subject: [PATCH 7.3.y 10/11] exfat: serialize file expansion with mmap
 write faults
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
Message-Id: <20270102-exfat-data-loss-7-3-y-v1-10-8acfe1496b50@gmail.com>
References: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
In-Reply-To: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sasha Levin <sashal@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, 
 Youling Tang <tangyouling@kylinos.cn>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Christian Brauner <brauner@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, exfat@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903848; l=1747;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=d4hOW1OKad7J+6/I+zR6vxunIJBrbc6MXF2qNr4qV00=;
 b=2bekXPNP6R7A7tiBiq+Zf/8qpKezLQkqdiEMp4Aw9XVGCp0p2F1axKFXtmGLKVuxOHHtSE4p9
 7hfCjx2vyjRCQ1BaLNmG55hqah1cIolIbeyCBp4erNMH2Z7jbnWNBqT
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Namjae Jeon <linkinjeon@kernel.org>

commit 6bc2fae669e3ab45ffdcc6a48865bc16da3018d3 upstream.

File expansion changes allocation and i_size while mmap write faults
can initialize the invalid range. Cleaning only the old EOF folio does
not serialize the whole expansion with those faults.

Wait for direct I/O and hold invalidate_lock exclusively across cluster
allocation, EOF cleanup and the i_size update. Apply this to the common
expansion path used by ftruncate and fallocate.

Fixes: 98431d2cd1eb ("exfat: mark straddling folio RO and zero the post-EOF range")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/file.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index cb6851e8f..d20fe11ed 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -81,7 +81,7 @@ static void exfat_pagecache_isize_extended(struct inode *inode, loff_t from,
 	folio_put(folio);
 }
 
-static int exfat_cont_expand(struct inode *inode, loff_t size)
+static int __exfat_cont_expand(struct inode *inode, loff_t size)
 {
 	int ret;
 	unsigned int num_clusters, new_num_clusters, last_clu;
@@ -158,6 +158,17 @@ static int exfat_cont_expand(struct inode *inode, loff_t size)
 	return -EIO;
 }
 
+static int exfat_cont_expand(struct inode *inode, loff_t size)
+{
+	int ret;
+
+	inode_dio_wait(inode);
+	filemap_invalidate_lock(inode->i_mapping);
+	ret = __exfat_cont_expand(inode, size);
+	filemap_invalidate_unlock(inode->i_mapping);
+	return ret;
+}
+
 /*
  * Preallocate space for a file. This implements exfat's fallocate file
  * operation, which gets called from sys_fallocate system call. User space

-- 
2.98.0



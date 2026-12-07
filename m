Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654255;
	b=OtTLZQHAmw+RPJfd3PbX5c6NrwKzBw9Hb6uKerjCtbl6Dqe35KswO3Bi7lDodzNJcupB
	 OWP/X1QiTqDf7UT5v4PyzDmx+GOgHIG/q4unYauJnCGrzVh8e2JaCLRaoHHVEUFW53Hnb
	 HbG/WaE/4PpH0fTjkHqUTQP1nez/eptC1Blb5cVykntyN4wDzym5c/Cv6Q/jVJqf45KC8
	 8TimD49LzfAgTUP6hW8fVCxvP+xA11fsDeRlyZ7sAdsgSbE7FWbssjzPUK5y67ps0ASVA
	 Pl1xk+5ZFHC3qLK/kJZDPXgsquZ1P9+8VRv5Zc9fTsc6XlVviZQecQTRxcxh8E/og9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654255;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kIl/D5GsLMzk0gp3GS12gqfn/dRagLayMN70xpf3/zo=;
	b=nlWCQ8mpWVBFtHl+t4KTP6+dLHf69XpCe69zBGtI/dbogVorCIP7YJOipxx7M4WtD2Cw
	 vDo5Byisfzx5bt7skgODuCPyYy9+H5FKEXMYtY+wN1ZcKs4kU+70/18V9RYuQ53EXMauv
	 zsoCt+IAMh7FFdEbjg6EDlhSRaOperQo1UvztS0IEhXJZFHY7QHu7vkkT3CoMAgI7ODno
	 +9edmlDi/EDFGCKemjtpQBDeObsB1dyDwlJYYnf1oNfWqZ78Pc1Z6AL6wbRoTP7fcqWCZ
	 YNjjcVDLLNOhdnlTcP7vAfsnSFe2O5IOIZp/nNHwhxCOLQoMcwwoAC4Yum8zqkA4qvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL+2G3Hi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360EF606A33A;
	Mon,  7 Dec 2026 14:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL+2G3Hi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30C6E1F00A11;
	Mon,  7 Dec 2026 14:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654254;
	bh=kIl/D5GsLMzk0gp3GS12gqfn/dRagLayMN70xpf3/zo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UL+2G3HiTwzVzTi6y4R5TH4Hi4Wh8U4hWYq57Vl/VniywJ4jHOGoXMBvjnxv2W7vV
	 sxLkjZyxohbXCLXyNGetLtg4tq6OqkX6B2k+3RV29FWRMsxOuAmlNyis6gG321dLgd
	 +J4nqYTtEjVZhr+v0p0cRGT+2faU8LfTST9PZ/P+FvLcaf0i1j0R7ceZZ85cWreKxz
	 AMIO9GUQzb+6F6iyQ0Y4Gfqhx7c2cGJKI+QeAC2CptPH94g5ZJ0HT6Aan6KtA7dUF+
	 I8MQscdEjp3zrtqldeO1hxKntgwwsAiAWQA+8evvpwa+4mss6R7jx7zjQa/lIQlpgi
	 G2xR8mCj3Wu6w==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:36:54 +0100
Subject: [PATCH RFC v5 1/9] xattr: retry inserting simple xattrs while the
 hashtable is resized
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
Message-Id: <20261207-work-pidfs-inode-owner-v5-1-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
To: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
 Christian Brauner <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2978; i=brauner@kernel.org;
 h=from:subject:message-id; bh=uFdnGXtn+r48jRjRtaiBr+kjfZ6CIse+mjIVFYctIkc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFsSY/d1ty2a4iyAS74QzQzygrSq1AzR34YOFu
 banuOKJyjWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbEmAAKCRCOsFbVPuyx
 LWofEACXr6C9q14RCux5C97CRLtavMoj75YtGh12PstkWTlgfUxh26tn6xF8iWAkHtbbcIrZO0n
 qb6ENO9TympnC7p70A//DZrPskQr0INm0PypLC3EcfXp7FsjT/7ffeISeutXOinkasC7sCqfYks
 yk9LG3W2t1Zn202EjNS+ePCcHhqrblEgy0k8tcYFAWx2mi47ZvS2BrJkTfEfGZsP6sHWtOruNZu
 yonRMj5stPTUdB3XS7cD9qQOdKEyCMU/d3XDEBj6sM9oyYbzpa7eblK0KgPUDMJyxDERtfuceIr
 yqyhQQ45OCSu8bIpfnRDdLa6bimcsIRU6WmkXZDA+S/77c9vEBPkxRExueRmkaOuhjUvMkVrXyi
 j0SOEchouJo47KmAmI1SUlIfPut5RDpL5DNWhVGiJhviLoN4dwXWfKW7lADHggmOxpSeFZWS6sX
 KWVkoBhGlXCi4JXQuYB0I03VQR/1B6wj3wMRfS55zofo5LUcNqUgJrEn0xMkFDTDl9mrFzu6hEZ
 p8PWxb5p3TS2lx4NOc+5WylPv4d1RsDbDEUlBf3n+A7Rm6WCgFxOweq+Zjinm93qm1HXjNROlrl
 spKxzlWvIa4mcmDjA4rEYc9hoIGwM6+5+aqWE7Yz7l0kOesJGI70XWdmVNFwmtIDxbS3lW3CBYw
 VNsMnvoREafYyWA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Setting user.* xattrs on sockets fails with EBUSY when enough processes
do it at the same time. With 16 processes each setting and removing an
xattr on its own socket for 10 seconds fsetxattr() failed in 11 of them:

  task 14 iteration 101445: fsetxattr: Device or resource busy
  task 5 iteration 463913: fsetxattr: Device or resource busy

Since commit 1e7cd8a53b72 ("simpe_xattr: use per-sb cache") all simple
xattrs of a superblock live in a single hashtable. For sockfs that's one
table for all sockets on the system. rhashtable_insert_fast() fails with
-EBUSY if it races with a resize of the table. When the table it inserts
into is above 100% load it wants to grow it. But if a concurrent removal
has brought the table back below 75% by then and another resize is
still in progress it gives up. Before the switch to a shared table
writers to a table were serialized so the number of elements couldn't
change underneath an insertion. Now any user can make other users'
setxattr() calls fail. Automatic shrinking makes it a lot more likely as
constant insertions and removals keep the table resizing.

The failure is transient. Retry the insertion just like
lib/test_rhashtable.c does. All callers can sleep as they allocate the
xattr with GFP_KERNEL.

Fixes: 1e7cd8a53b72 ("simpe_xattr: use per-sb cache")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/xattr.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/xattr.c b/fs/xattr.c
index 0705801a62cc..9e55a1a0bc8b 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -1313,6 +1313,22 @@ static const struct rhashtable_params simple_xattr_params = {
 	.automatic_shrinking = true,
 };
 
+/*
+ * rhashtable_insert_fast() fails with -EBUSY if it races with a resize of
+ * the table. That's transient so just try again.
+ */
+static int simple_xattr_insert(struct rhashtable *ht, struct simple_xattr *xattr)
+{
+	int err;
+
+	for (;;) {
+		err = rhashtable_insert_fast(ht, &xattr->hash_node, simple_xattr_params);
+		if (err != -EBUSY)
+			return err;
+		cond_resched();
+	}
+}
+
 /**
  * simple_xattr_get - get an xattr object
  * @cache: anchor for the hash table
@@ -1485,9 +1501,7 @@ struct simple_xattr *simple_xattr_set(struct simple_xattr_cache *cache, struct l
 		 * new value simply insert it.
 		 */
 		if (new_xattr) {
-			err = rhashtable_insert_fast(ht,
-						     &new_xattr->hash_node,
-						     simple_xattr_params);
+			err = simple_xattr_insert(ht, new_xattr);
 			if (err)
 				return ERR_PTR(err);
 
@@ -1673,7 +1687,7 @@ int simple_xattr_add(struct simple_xattr_cache *cache, struct list_head *xattrs,
 		return PTR_ERR(ht);
 
 	new_xattr->parent = xattrs;
-	err = rhashtable_insert_fast(ht, &new_xattr->hash_node, simple_xattr_params);
+	err = simple_xattr_insert(ht, new_xattr);
 	if (err)
 		return err;
 

-- 
2.53.0


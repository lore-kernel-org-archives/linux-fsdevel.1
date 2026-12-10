Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911419;
	b=1tJccWIMo+rQ/qWGlJtAc5lF+BBeUcs2vb+d3+rp52PvDFJWhN4G/P8EvVIdiSHkgucn
	 la/0v8Z9NlbQW9qkNfcBXeSxaDOF4FueFCoCw/Ln9HR/ySBe9LYmyuPkEREMLcaQaxOQb
	 63pTlxnhU1jUj7bXVYGigdAX1WkjABdQ6nsDwMJNvuwhqZ/qd2xhF8jJpYTjy7FAviYea
	 K1pOCs81lwb+hKSR1auGkGeY/FTZKDhC3fOJ/Tz8fYoOgYcBLV3AU/ZHIkujNFbWWvAEB
	 bx8OfOkTwtIQa7KS7MYdmMcU0BO5f5XhcDjZexWwOLSr1bwePG0THQ2czTPS8RYLrLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911419;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=f9Lp1klIfRT3C0n9HSXOkAqIO3g9xCyiEIh749Ui0nc=;
	b=HKZyGSRPI5Rqf3LuMPq9dbvChMsd9uKsJOvr1pIvHpm+tLUNe/ObpHsZJQINBoOfDUAS
	 yWbrDBrdG1Zksl5riXRwWEF+5/eZEidmL83VyIuCZyHFuoJk8MHAPRW6jUVQvrxbFjWPu
	 ejeqZ4338Sx/j3vb0FmLyIY901aFFR3wCXZkrLhpUDaclq5tLN9eov4Eo122fMmjFsQrC
	 7qX0sbWd1Mm+16Okyju7tYqD1AkGqg3i7uglw+kGiWR7ZVd75nEVLVnMQV8ezleZBC85x
	 tukpKbcoxAiBUU9AlrwQnSritifgGUTFH3sQKRdAbB1PZrV/AjPQlR49yiByyYq6nag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWPEYgyN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5004A606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWPEYgyN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D80C91F00A13;
	Thu, 10 Dec 2026 14:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911419;
	bh=f9Lp1klIfRT3C0n9HSXOkAqIO3g9xCyiEIh749Ui0nc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nWPEYgyNsqPgBK4LzfqPd5lZATjfJudLPqjQdQNQ12XsS/wK5UaGpjKSoyzQ0E+PM
	 5FNBwLRfgwEKP86mdPZFt9CmxwlgqKyQJjL9v/C4ixkXorwCxXCivC4+fqoVX/PC5O
	 ApTRXlLJeN4a3l9zqq9qZzFqACEZhUfEK3s9n/ettTgyJSp+FQXEuBcuBGwvVgXPid
	 E4bIG+P04hub6JeDNln1CKgP18/+bA1MjNOA9L0L9G5bIg3RNHkCom74V70HkADPrc
	 HXxFeGSEzPKbYK8iAYPV5L6xSUYAl+zgQ9ZHidd8GcLhtwEjxdwtDE+2+eit+czC8v
	 N/MSOamGqygQQ==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:41 +0100
Subject: [PATCH 27/32] kernfs: mark a directory when it has ended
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
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-27-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040; i=brauner@kernel.org;
 h=from:subject:message-id; bh=R2uVZanwJun+khfkjqaNan8YuT2DEJrKV6bDOc2IeEk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrD7pgYZ5J+cQaslEGAZnU6RMOuPuN6DnBSya
 8qS+ki2H5qJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw+wAKCRCOsFbVPuyx
 LfiDEACoDjZmFBGOuYRht50tpIfRZcIb3OmpNnXpKemRatEmfKrmUHqrcI7Lny+uHC68B+wElme
 UAhSnF7H8EHAxDOCBERbfeOZu3HGPhIwqJmr45/DABWsRg83WsopO9ZKnxkieALg176Rjft8sW0
 x9DQ+a5UWJ7i6LL6msxnkSv4wTtCzK7mA62k0bdgn/ZBvLCS4LhOwc35r/pd5DkJHQRgNWt8RM0
 b4NlJtZnRWe+AtcbZEKtQDrJoTzWU6B+EAh+Nx6FvNpzU0+QyDgbs9L9vTeoQkIcZpM1UHtenGo
 OkUmek8hZs1lCYJZtq5nK8j2wzPtM40q4Ih2N3G6HTqKhMlspBnR4ov8nDIgCPKh5C6m5SaxKsc
 fO6Iif0OEVt3sGWsnj7MWomHVa2OlX8bQrZzqhLT1zDTNp+PSqGIT7hlTMCnOIkvl3XIPzRXCnD
 KxqttmYvwaiJipGe5HglH9BJV+0y5RJJqmsqQiyYIR2PqYuigeb7jdFOaaejRujkmcX2LDPsmPU
 638lObRxFDFo66Dy+xP7CZFaVkbXlXooWmHRABlBpeie/R3EhPNhWqZg31rv2W218X7JfMlJ6/6
 S4ZC8PRHz0BW8EzpZd39yK6H/4pM9p6vErBZD8unVown0qT5jeeK4FuPe2nhcAdSBAGgW+KK4xD
 qzlcEYOQhIBdjvg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

kernfs_fop_readdir() parks a directory that was read to its end at
INT_MAX, which kernfs_name_hash() never hands out. Set ctx->eof there
and opt in with FOP_DIR_EOF. What userspace sees doesn't change.

The place is from Linus' test patch (cf. [1]).

[1]: https://lore.kernel.org/gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/kernfs/dir.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 939536d3062a..0f8631eccf41 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -2092,10 +2092,12 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 	up_read(&root->kernfs_rwsem);
 	file->private_data = NULL;
 	ctx->pos = INT_MAX;
+	ctx->eof = true;
 	return 0;
 }
 
 const struct file_operations kernfs_dir_fops = {
+	.fop_flags	= FOP_DIR_EOF,
 	.read		= generic_read_dir,
 	.iterate_shared	= kernfs_fop_readdir,
 	.release	= kernfs_dir_fop_release,

-- 
2.53.0


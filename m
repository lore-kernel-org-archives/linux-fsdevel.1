Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933017;
	b=mYr9KqHChZKoa+1E1Ri5bvA7lphUKDNvRko0fJ6g3x2WMpbfQQd3d7YUHJn/ME275AMK
	 XUaTVeb+VYw57u6VpbwgmxT7QfW5GcZxQIlkEABFbp+wdMQHYSWhNqpsmhWJeGBs4554z
	 AEXO6qqUhwwcgwVkd5n6oSJZHznuhkOmeOI1rEcikfhw2W400zYTv82IBbTB7kwt1gpVG
	 Ura4IrYMMHGit3DtfsBqwy8oCVq9it31Ko0ML7U039LkXcHT8k0AS849tcKxROfMj/PUg
	 CveYQEfOXJvOmfP1O0fjazt2tpHBZx+yVPR1WaAP+NIYHk6kGlQD4gWcCI0vyycyTxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=;
	b=IgJOPonqpQHlXfXb9zMT/fcfkSbUBGwgryyXhaH0wv11jsFdioF7tCt4YIHXZ7snZOya
	 Vll7BdDpEYQgilfwzAIpylvzieHjyAeJ6OqUHx34xyReDQD3W4VniLpBasGddYNNzVPdq
	 Sl7NSV4Rd5qkGld+MYNCV2IGzj+mOktk5SZfIiw4EB1A3oSGpyIlXR6Sir5qrMbRjDmX/
	 kwirTKozz0RNLKhPmGazKVqLvcMN7iamdhYimia/LxdbS6unNEuOSIF+C2BujuFrXNO0L
	 6D7wXoIQUegvpo27Mc6VZNIntZYoLGDB+sMJA5DUXIWCTs6nXw9EIa3giJymYGfdOPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdKlSUn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0739606A31A;
	Tue, 22 Dec 2026 09:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdKlSUn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7700A1F000D9;
	Tue, 22 Dec 2026 09:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933016;
	bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=;
	h=From:To:Cc:Subject:Date;
	b=MdKlSUn6idUA6MjoOixj3hR+79kH8rs4HinQVFGeSbPz+OdRPTCG7Fj7XvCIGByms
	 XmYuVb7ynyJqQbZvMNGXA+CMv32xKt+7UKKxPzEXYweDSQYxfUIecqEZYFaZNIdlly
	 0MCKcfPikjHZvTWVNnY+c0haA5sJ473Fvjuk75y1gKozZHdEv61x24KSizH0WB85Ek
	 aA77L5iviabhkuy6ow6j0V9/WfDCpHb3Lp6xuF+ou0GTk4zGlsc4WDazaS1dnMcEtL
	 +/fYr3nQ4OJAXpGtINI8MxssD4qhcNOTAQE4q+aRMIgP2bk2dmnvJE/Marj7IEDSqx
	 hUx3HV25XMf8g==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>,
	"Christian Brauner" <brauner@kernel.org>,
	"fsdevel" <linux-fsdevel@vger.kernel.org>,
	boris@bur.io,
	dsterba@suse.com,
	"fsverity" <fsverity@lists.linux.dev>
Cc: clm@fb.com,
	Andrey Albershteyn <aalbersh@kernel.org>,
	ebiggers
Subject: [PATCH] fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
Date: Tue, 22 Dec 2026 10:49:42 +0100
Message-ID: <20261222094943.463506-2-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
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

The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
Filesystems could return verity status with GETFLAGS, attempting to then
pass FS_VERITY_FL to SETFLAGS is not allowed.

The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
doesn't work on BTRFS for fsverity inodes.

Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
file that didn't have it before. This fixes get-modify-set loop for
BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
file_get/setattr() path is fine here as this flag is cleared right
before fileattr_set_prepare(). The future fsverity support in XFS would
also need it.

Cc: Boris Burkov <boris@bur.io>
Cc: David Sterba <dsterba@suse.com>
Fixes: 146054090b08 ("btrfs: initial fsverity support")
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/file_attr.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..f4f5ae465f1c 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -199,6 +199,16 @@ static int fileattr_set_prepare(struct inode *inode,
 	if (err)
 		return err;
 
+	/*
+	 * FS_VERITY_FL is settable only via FS_IOC_ENABLE_VERITY; never through
+	 * fileattr
+	 *
+	 * Treat it as a no-op so the FS_IOC_GETFLAGS/SETFLAGS round-trip
+	 * doesn't break for other flags
+	 */
+	fa->flags &= ~FS_VERITY_FL;
+	fa->fsx_xflags &= ~FS_XFLAG_VERITY;
+
 	/*
 	 * Project Quota ID state is only allowed to change from within the init
 	 * namespace. Enforce that restriction only if we are trying to change
-- 
2.54.0


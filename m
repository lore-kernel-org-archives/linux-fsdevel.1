Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464910;
	b=acHuzGcoq2of0MIDxj3ExAC6U6ySwTCPixv5c2tjR0U0HbuVaaGXEpYsLPtKpFAofE28
	 nGrC14NbylALXo18PR90LPUJeDB47GZ+bQZrt7cNaM2WNQ20XMauReVKYn25avE3UTwPN
	 6/cFaXvqRo+Dx/BoG2QxIRRzgH8DWcz564AzwZQDXyBY2dnq4xIQ2VZi4paZAk2FVfhYT
	 y5zYMlpXS6GJKqpsZdZXnNN1qcvxg2/XLFtYRx7CNa0nuY/9b74xRZd0NkjAosduo9FCo
	 nV59cdOWA9SNrxqR+ktTFQefhdldA0IYOH5W4VJN99NApJQklmglqWFVcn1tQl8+wtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464910;
	h=DMARC-Filter:DKIM-Signature:To:Mime-Version:X-Lms-Return-Path:
	 Content-Type:Subject:Message-Id:Content-Transfer-Encoding:In-Reply-To:
	 X-Original-From:X-Mailer:Cc:From:Date:References;
	bh=AMQLhmMVJEL4mF9xcGbdeMjAAgdShggqud0koPZ0ZGI=;
	b=uBb5rny7ODNL7zvOed2Orz39g7JZgMWvW9ozvwVekI+8ArDL+T3NtZtFwOhY7DO4romi
	 L9HknsL7uUhir4FSseA6Fiy1P0zINE/I2wZRCWzlyAorGT5ujx16Vra2/1bAJmXgdXTdT
	 bqGzmmnUpidfb8yuy9UaqlJ9oftHQ4ZeD55jZfFTQQrdmc4cytsjLkiUd/ZZLx+NXIOuI
	 iLrlpl4VAW/Et3qtDDRn6mRWrIZcFrFZEh3+j6yeqF2TdqtETSP/OHzOD1+rvGXd4GPYx
	 aSDTUUnwfjz7B6oaUAW5bQI4fMiIvZXrKlN3VN4ELKBhbljZ5e2dnSNUmtsVVBa3Jzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mNQchcPo;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF02606A682
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 13:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF02606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mNQchcPo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798464904; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=AMQLhmMVJEL4mF9xcGbdeMjAAgdShggqud0koPZ0ZGI=;
 b=mNQchcPo74vKboUFRF5T5Tl449wL4l8ljNdQh9qfBWmdJdJzlGBRI0pKz6vXWZCZUDYaWx
 ykJrA3irSZ959efYB7NKa1Zwj0mET3UehBZhT2rvBTXG6c9rjIm5BsN5OE58VnCJo4rDC3
 S+7yY04RcNRSP8O23vqFbux8mkzOixWUZ7gnBJEC8rxDeEs/bAc8XFzFDmiH3ExUYisEZ1
 oh3VRIjCYMq+xOeZlmuObiGsEs5PyUpgu31luYpRXrgy7q6E2/Je61bXDSXjkuvU3XzGPq
 b6M++r/7MVThp3pj3IcRBcc7YLkaNyn0ypMrHGe6c+L7NUUQJQi/JzgHPuwlTw==
To: "Jan Kara" <jack@suse.cz>, "Amir Goldstein" <amir73il@gmail.com>, 
	"Miklos Szeredi" <miklos@szeredi.hu>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b326586+8990f3+vger.kernel.org+zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH 2/2] ovl: encode lower fid for unlinked directory with no alias
Message-Id: <20261228133453.33163-3-zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261228133453.33163-1-zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Cc: "Matt Bobrowski" <matt@bobrowski.net>, 
	"Christian Brauner" <brauner@kernel.org>, 
	"JongHyuk Kim" <malhyuk97@gmail.com>, <linux-fsdevel@vger.kernel.org>, 
	<linux-unionfs@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Mon, 28 Dec 2026 21:34:53 +0800
References: <20261228133453.33163-1-zhujia.zj@bytedance.com>

Commit c45beebfde34 ("ovl: support encoding fid from inode with no alias")
allowed encoding a fid without a dentry alias when decodable is false.
With nfs_export=on (decodable is true), removing a watched non-upper or
indexed directory still fails FAN_DELETE_SELF fid encoding with -ENOENT
and logs a warning:

  ovl_do_remove() / ovl_rename()
    clear_nlink(inode)
  dentry_unlink_inode()          /* unlinks the last alias */
    fsnotify_inoderemove()
      ovl_check_encode_origin()
        d_find_any_alias() == NULL -> -ENOENT

If the directory is already unlinked (!i_nlink), there is no upper layer
path left to connect anyway, so encode the lower origin fid directly
instead of returning -ENOENT.

Fixes: c45beebfde34 ("ovl: support encoding fid from inode with no alias")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 fs/overlayfs/export.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/overlayfs/export.c b/fs/overlayfs/export.c
index bd998a3d8b95c..295c9a2697fc3 100644
--- a/fs/overlayfs/export.c
+++ b/fs/overlayfs/export.c
@@ -220,7 +220,7 @@ static int ovl_check_encode_origin(struct inode *inode)
 
 	dentry = d_find_any_alias(inode);
 	if (!dentry)
-		return -ENOENT;
+		return !READ_ONCE(inode->i_nlink) ? 1 : -ENOENT;
 
 	err = ovl_connect_layer(dentry);
 	dput(dentry);
-- 
2.39.5 (Apple Git-154)

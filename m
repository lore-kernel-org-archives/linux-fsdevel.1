Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957769;
	b=QPrTUGCKCQCaqp4fF3tMNSopl5cmHmKNpSJbOYu/XgsM3eznhHvhlhRiTx+IgfpFPUYa
	 mFXPj/YL0+dVP445vSPoxhXZ5BveiS4m7YlY6LEuwWc39JxQQvZv7NH+iYmsQn2rUqmZO
	 0vda+WY8L6CaBEVfTM3bQcHSe/UcXhvyk4oVeZsG2d+5om9KPNm4qUGomyXKUjijIwF+o
	 KlUj7sNvOM3lwgPi29bSYNTbJ7mmdbJOkxyf7tncTLIppj0doOTAaPvB8VqgWFpmnWrL7
	 GvOI9SUMqXkX+q+2Og7qo8v3l6GM6YKg4sF0g0y4JX0q9XjtH/Z3nahvVxSG+2Z2ehQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957769;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:To:Cc:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qUsZEjvsIVeaAVIDLr8euJncf8vgQnNY7/MuST8Ac0o=;
	b=bsHyVY/061RTTmNfMWsugmWJjGXaL3CtR1WrTeHIomToeB/aIzPFiADajValco1NiR/Z
	 WQWJ1uqK6WShHo7NN0e1yZInwVMhzp0kYLe/n9RpXMXSrkT4JeUaXd5doatgPcL9AX1ob
	 acPpNtF9vAro1fGbM2ud8rkdB7gKbEz4Gu+XaYAvKu0tBeiQqPIn3kJsqAmHfPt1yJNxu
	 y3PaNBh7xS0En2DorxRBXQMcTr7Mq7s3/Yig8l3LSEvQETj3c5X03hLCqNYEkA3JcBz0t
	 ts344wUaNtWoxw2hBCfFcUk+NSmZBQhgey8Kfjq/HiFnfUvqipLcagrGzSHEHrcp2Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=UkPskxgK;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BE6C606A682;
	Tue, 22 Dec 2026 16:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE6C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=UkPskxgK
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 2F85FC9341; Wed, 23 Dec 2026 01:42:48 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797957768;
	bh=T+dQj8PR+vB4DOZgx0kTH+6nrSZTAeIAoebArqE59AU=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References:From;
	b=UkPskxgKR+cqXeRwQLTuW9JFbGF5pUmN3dIveQ+7Nkq26S/lTE8quNqKwgVxpD0Ed
	 qJ1v3tBzQPUbQ29ewILjcX6jF0i1dQgyjaD2P9VSF+LY9E9HxgLDOsYG2ETr1RA25D
	 kuhlZVy8Xj89543A53mAlGjdDZ+1bW9H39+0SEXyeET3yqgL0u0oiFct/2h1rP0rNT
	 ndvzXQO2vkGa/0Dfjl/8VaFLReu11YpzfI1vC3XDEGFJMQNLhUP3HqcjGUcPIyZ/Ur
	 vkZ4NqUM5nQizjAt8n787cHQI6n199WbQ7/q3OscEbe4xFBRSCwLeXYbMVZvb6dMzC
	 2sXcK7tl21VPg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Wed, 23 Dec 2026 01:32:51 +0900
Subject: [PATCH v2] ufs: write out moved buffers past i_size
To: Alexander Viro <viro@zeniv.linux.org.uk>,
    Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Message-ID: <20261223-ufs-15-v2@snowrabbit.org>
In-Reply-To: <20261126-ufs-15-v1@snowrabbit.org>
References: <20261126-ufs-15-v1@snowrabbit.org>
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

When ufs_new_fragments() has to move a file's tail, ufs_change_blocknr()
gives the buffers in the page cache their new block numbers and marks
them dirty, and leaves them to writeback.  This happens inside a write
that has not moved i_size yet.  If writeback gets to a folio which is
wholly past i_size first, block_write_full_folio() drops it and nothing
is written at the new place.  The folio is clean afterwards with its
buffers still dirty, so later writes to it do not reach the device
either, and the file shows what the device held there before.  In a
folio which straddles i_size the buffers past it can be skipped too.

Write such buffers out when they are moved.  The folio being written
stays locked until i_size has moved, so it does not need it.

I ran fsstress with eight processes on UFS2 images made on NetBSD and
on FreeBSD, 16 seeds each, and compared the files before umount and
after mounting again.  In 5 of the 32 runs a file had changed, all
of them on the image from NetBSD, with 1K fragments.  With this patch
none did.

Fixes: 5431bf97ce69 ("[PATCH] ufs: prepare write + change blocks on the fly")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: add the Fixes tag.  v1:
https://lore.kernel.org/all/20261126-ufs-15-v1@snowrabbit.org/

 fs/ufs/balloc.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/fs/ufs/balloc.c b/fs/ufs/balloc.c
index 628edfde3..df19519bf 100644
--- a/fs/ufs/balloc.c
+++ b/fs/ufs/balloc.c
@@ -301,6 +301,26 @@ static void ufs_change_blocknr(struct inode *inode, sector_t beg,
 			bh->b_blocknr = newb + pos;
 			clean_bdev_bh_alias(bh);
 			mark_buffer_dirty(bh);
+			/*
+			 * We are inside a write that has not moved i_size
+			 * yet.  Writeback drops a folio wholly past i_size
+			 * without writing it, and skips the buffers past it in
+			 * one that straddles i_size, so leaving such a buffer
+			 * to writeback put nothing at the new place: the file
+			 * later showed what the device held there before.  The
+			 * folio was left clean with the buffer still dirty, so
+			 * later writes to it never reached the device either.
+			 * The folio being written stays locked until the write
+			 * has moved i_size, so only the others need this.
+			 */
+			if (folio != locked_folio &&
+			    (loff_t)(beg + pos) << inode->i_blkbits >=
+			    i_size_read(inode)) {
+				/* A folio's buffers carry no reference. */
+				get_bh(bh);
+				sync_dirty_buffer(bh);
+				put_bh(bh);
+			}
 			++j;
 			bh = bh->b_this_page;
 		} while (bh != head);
-- 
2.54.0 (Apple Git-157)


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438802;
	b=IbtndWkSaBDp+NYq14u6aafVS36H/RgbqqndphDMvTDWlUDzcQWpkvKy4xVVDGm/vFd2
	 t8MGcdLeWfwIpYaDhQL18hm80w8iALa+cVvP2One4newhqNRNOJwxTolhenelsCEBjEic
	 5Z9wNd8BBXlHZ3qRT8PlU9FjO0/6ko9CHepqhLSI79g7BE/fk4b7Qc/oxB+HKbo8MUGzD
	 2G35Yu7VePd7zTRWJ87kLSOHFfuvFqRiI2bA8vtAkaDSrdQ+MVoDZ58HRMF3tQyNHbzPZ
	 7dlc+aHI4f/eStSzGdZsFJtX7PO9L4C0iYij+W7pvlx79LJmu20uZ0vcmh3XJHx/5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438802;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:In-Reply-To:
	 References:Subject;
	bh=TSLZJYpJiRdIga5L2o6CbSrfzsiaZz/jW0lxSY4Ykuo=;
	b=s44QY/ET69u5Gq1jEQLRHuNGhs4geksGd9xYL5LbMojWo3Zh0z5ci3wI4WrVNfVvPJq1
	 LlJHcJTvFhxMRrwSdMr2DRGiT2a4iWjX9sjuXy3R6C5mFtdI0zMs+3FE04wnSHe0yujVm
	 FGUG6oZp2RxdwS27gEzuzmG0dMCKn67qIdOcFxvjZspZZRC3GoBThgNgI8UB0kRd5PslH
	 rEBQRkGZ37aLRPedlqtcqbyvQ48pQdaFZy8skiUVAWsSBoNKxWq5wnDRYfWlgwwPVl+PR
	 KwLNqBSBTXPNMkbl8UGdLuK61v+cyI6xRPviBiq6/37fymcjxNC+JETOU28DWZUswQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JvVpIoAX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA19E606A683;
	Mon, 28 Dec 2026 06:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JvVpIoAX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A853F1F000D9;
	Mon, 28 Dec 2026 06:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798438801;
	bh=TSLZJYpJiRdIga5L2o6CbSrfzsiaZz/jW0lxSY4Ykuo=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=JvVpIoAXDXJ/4y+fe5UChLNSunXN1y2TxI9uUfd029Riyma/YR8NexEcKIMs3fv7D
	 +qPo1c7UgSUpSizbLYlESvOXQlrhJF7eS27PxwV8oVLZCBk8kdZfsYHz9fZWN9PQSS
	 OXSwfaMqnaKhqABbrh1qnnwwmU1UTH+gx2H/JydI=
Date: Sun, 27 Dec 2026 22:20:01 -0800
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>,
 Nickolai Zeldovich <nickolai@csail.mit.edu>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <503805ea3c6d40ad98477e440b5cb446.2@linux-foundation.org>
In-Reply-To: <503805ea3c6d40ad98477e440b5cb446.1@linux-foundation.org>
References: <503805ea3c6d40ad98477e440b5cb446.1@linux-foundation.org>
Subject: [PATCH 2/2] xarray: clear the parent slot before freeing the node
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>

xas_delete_node() passes the node to xa_node_free(), which queues it with
call_rcu(), before it clears the pointer that still reaches the node:
xa_head for a root node, or parent->slots[offset] otherwise.  A lockless
walker that loads that pointer after the grace period has started can
climb into the node through it and read the node after it is freed, the
same way xas_find(), xas_find_marked(), xas_next() and xas_prev() step
into a slot.

This is the teardown-side counterpart of the bug 9378306c5d3d ("xarray:
clear the new head's parent before freeing the old head") fixed in
xas_shrink().  radix_tree_delete_node() unlinks the node before freeing
it.

Clear xa_head / the parent slot before freeing the node.

Found by auditing the node teardown paths for the same free-before-unlink
ordering after 9378306c5d3d.

Link: https://patch.msgid.link/20261212150802.177832-1-malhyuk97@gmail.com
Fixes: 58d6ea3085f2 ("xarray: Add XArray unconditional store operations")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>
---
Tested on x86_64 with lockdep.  The reader was xa_find() from
/proc/net/dev, the writer was deletion of dummy network devices
(xa_erase() on net->dev_by_index).

Without the patch, 5 minutes unmodified: no failure, but 4032 of 4159
nodes were still linked from their parent when passed to call_rcu().
With a test delay that holds a reader in the node after the grace period
has started, and KASAN on, a hit in 20 seconds:

  BUG: KASAN: slab-use-after-free in xas_find+0x605/0x730

freed by the RCU callback of the node erased by unlist_netdevice().

With KASAN off, and the freed node made to be reallocated for another
xarray (staged by the test; 60 seconds of ordinary stores on another
CPU never got the node), xa_find() returned an entry of that other
xarray in 2 of 236 windows, and dev_seq_next() used it as a net_device:

  BUG: kernel NULL pointer dereference, address: 00000000000001a9
  RIP: dev_seq_next+0x56/0x80

With the patch and the same delays: 3267 windows, no KASAN or lockdep
report, 0 of 4159 nodes linked when freed, and in the 60 second run with
reuse no BUG, oops or WARNING.  test_xarray.ko passed 158825714 of
158825714.  Not run: other architectures, readers other than xa_find().

 lib/xarray.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/lib/xarray.c~xarray-clear-the-parent-slot-before-freeing-the-node
+++ a/lib/xarray.c
@@ -503,16 +503,17 @@ static void xas_delete_node(struct xa_st
 		parent = xa_parent_locked(xas->xa, node);
 		xas->xa_node = parent;
 		xas->xa_offset = node->offset;
-		xa_node_free(node);
 
 		if (!parent) {
 			xas->xa->xa_head = NULL;
 			xas->xa_node = XAS_BOUNDS;
+			xa_node_free(node);
 			return;
 		}
 
 		parent->slots[xas->xa_offset] = NULL;
 		parent->count--;
+		xa_node_free(node);
 		XA_NODE_BUG_ON(parent, parent->count > XA_CHUNK_SIZE);
 		node = parent;
 		xas_update(xas, node);
_

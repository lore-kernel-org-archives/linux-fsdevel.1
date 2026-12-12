Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088090;
	b=w6hezvMkuzxCW6Rp1a9QXAu4MAF587cU/IrLiTOnYbFV78/c5LRM75GzwS/vIvOIua9U
	 r94aMf2RncRQPDzckec0M9TTibboHTssvTAkAU80GcJNA7SHIIzXDEbTLvrDsw2ZMemK+
	 qZReQ+d6r5HE0kSMtcio9Y8aRgkqBfNGrRV/+6kr/JDqNJzfA3Xw9ZcTNWO94bhbE2IwN
	 L0+bWuG6UYL4gGdH4JcEtRZd+7WnCF1fwzQU5gXKurkhkpDblh30kIrpkARnLLzj/PCev
	 GD2VizPMZUkJd4QuVqyAjdo1TkejdiLH1RCELIfwH33d+kXeMdPPuayn9Z7dkDInmDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tVJEzbVWlUqsW050ZXg7245kExUEsnJeDem6bB5ks6E=;
	b=frJUQo/pt+82oTExWatW4p+vTBoymQ9aY48afbz3CjphPwWJBd94qpy8Zl1ZwIBcxmmS
	 hDR5rzn9azeuMbt6I1w4rzzsFT3+ZJaOydVfRVZFvfBpWzKwCVQ6/X0urh106Aa3TEtjU
	 hzYVcFZxglhTGmC9Bez85kZK3GK97ONYkU0+dfZWsCpoOu/b+KsUP7P46mCYPNWC5HPBG
	 suIx1jz4Sg0AeWMGS8/msYuhMscHl2kH+q3qyZ9cWtdhE0KnByRJni+FAwfNumtMnF3U8
	 YV3+7Yid3jPRwWGRX95ORPolgScCInYFx8sA9wlc3bP4Q25bTkDikIoBdphuFYWN+yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz7uE6RV;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65719606A31D
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 15:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65719606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz7uE6RV
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so3729546eec.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 07:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088088; x=1797692888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tVJEzbVWlUqsW050ZXg7245kExUEsnJeDem6bB5ks6E=;
        b=fz7uE6RVuN7/zvhMyQhwEYLH4K8Xfb04Rr3iGkls4JoyN9EgEVTyU71qZJLkG0Ejcj
         4hCd2JErjqQn1jID9yDYt/Le/85kZFvu1tff7wfnOokh8IQ12o8rL/UF1Chf7XwJNo0j
         eewCcty6Pz9DQeOBxYt82N1XiMvsjOW5NNxRBcdW9O/O2zawDBVJ7mtbhqznAPUXAXwU
         hqhqDgwzwbCBMIK7yHYdiYur2SYV3Wn1ZWphFeejuPWWo/uvukG7TQO9qA9EN3RfBZ/1
         31DHEptpxDU2UJhffo7Og1pOitlBg4oTJHGEp9NbCHv4fBZyaKq0Xiyrf1cJq7VcyTNt
         GqrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088088; x=1797692888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVJEzbVWlUqsW050ZXg7245kExUEsnJeDem6bB5ks6E=;
        b=h67Esn4krj8K4NEOaOs6PGlsc3Ln8mkiyzr8DSAGDaSRQt0OQ9+v8KEZW5SILl2J6N
         Eya4ezXv9q5x1Jyd6z4vt/m4jSP0h/MVEq2uYsANpuFMM16Xhd5PYBO1eK+b95+yUJLa
         PO81klwb1wEFBgaBJuqBJOhx2/OtnF6BeY6e/x9s5UUFjH2sKuQ7+zaxzdJY7tOu7FID
         TaMT1FdYxAIo5AH1ZwMVPYrY1rVo+cRWO6gMrhOj/eAlciYmgAy7ehnLg3iEyelMtyQx
         XFd0My4tCYnXbxB/3ZNaBIbqU7PtTQnOoGe1Az/ND/kOxEDMAPPxRxvPqWyx3m2S9i7g
         pS+w==
X-Gm-Message-State: AB4q+uFLugnJxuiUsMRHLDcagIwIoPIlKVdZzfYszvMV9LR3ub3pLDw+
	Un1vxzf1pteexGims6JTsRfAavnzDLuChF95AHxVL6CXz7r0QZaZqgnwhvuo
X-Gm-Gg: AZFdTZd5yjeXjI2mFvbTgdILQqN5GI/uf/m4bkcjUCoEJNiNZL/l6cFlIV+8ntOLXJC
	varRf4477Ab1+bzoO9gv8dS8HbiqTyLEljJUr1YOMVvpJAelBooQi3G8ajXkqrmNyHO5tmiGtoL
	PCHZpIgUlnTP3v1uB4VT6Z7zz1l1elxeD0V7eGCpKAhktJXkwsZ4upSsPfE1z3PBTMms4ziGeUE
	i5BqG2ZM2MwTlFoTTIZqHFNfNChxksREys2pdoHz2xJqtBmiDDG6L//azYo4Vvl9EWlU+u1aQl8
	ehCt1c6LE75XswYYHpGKR+KkDHm4FOrg7vAFASAFRHfrugKHJVaLvqbjbvi8ELu0+tm9cy9HzOo
	G1ieZi1H//wGCKb/E/nc4Ip/xEmrLvmCy/neI0BhFY0PCbhv31yW9yVLqzHzsAJJi4isbg4HmJl
	GmLdgq0HxygQ2KPmVVYWZoYRJ/reg1H/OvkqewzATIOhIkOvsFtYlFiyBd3zw97Db6elFVfk7MN
	Ej+VeTCMjy4KQ8/W6ZBhFcURWr0GH7ItjkIM8gncPxhGtFIC1I0g0iRx0S/YpFentFIOF63tTgm
	yqcEjCXBio7b+S49XNg9Z2XmA+efRTr2UIPV2wZODGwyhrSFkHNavwxJ35gGn7sZMs8=
X-Received: by 2002:a05:7300:818c:b0:389:ef33:6483 with SMTP id 5a478bee46e88-389f63a851dmr2237236eec.26.1797088088412;
        Sat, 12 Dec 2026 07:08:08 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm14743108eec.14.2026.12.12.07.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:08:07 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Matthew Wilcox <willy@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JongHyuk Kim <malhyuk97@gmail.com>
Subject: [PATCH] xarray: clear the parent slot before freeing the node
Date: Sun, 13 Dec 2026 00:08:02 +0900
Message-ID: <20261212150802.177832-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Fixes: 58d6ea3085f2 ("xarray: Add XArray unconditional store operations")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 lib/xarray.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/xarray.c b/lib/xarray.c
index..000000000000 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -501,16 +501,17 @@ static void xas_delete_node(struct xa_state *xas)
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
--
2.43.0

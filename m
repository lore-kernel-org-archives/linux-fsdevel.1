Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462621;
	b=FK4NM9OnOsCZqbibmFoSSqjIuOUmVxlWvEoHMh/9s67OS8k9mCh5v91WkJshB1K0okos
	 9rbJ5Jl8QRj/EsZTqBkmK0yh1/fRdn1cHhOeoJf69D445WM8U4/HEfZSemiLRcxO1l0xY
	 RQW2ubZDpQU1MBKcsOgnFrxbXlJUH2lSDyfbokVZnYjhKYBE3hRv9tiSxVFpaoxtHe6H3
	 GXh/8Wa72cIiLqAKciYBcFNrmywotk/4qyIDav46EaNOR8FQBlI3qw2fOX4oZIX6ERU07
	 lfbEsW6EJL2yoZxMVPCS0ARm/nFsO+MG9AittQZavBieSRwSAFgRAZtRuZQQ8XcriIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GUV/tR7nVXId6yHwt0EaXxfF87sNY8RW9MLNWJjNqzc=;
	b=OxxWiGyswOzbyWjVKkEn9pbbmuuP2RxbeKzExCQyfgvnLCCH3o98JAPKOBWZTYYjP8PR
	 5W1TePvTidny1/uaBfcr777g4c7s7wJlsM40L5+Fpxm3+jVr/RIeffD5CLfS7pWF4nAoU
	 fdZNjIAQaWTloHXbLA7qVxwQGzm8qy0AaB+fPi0F9HICbuf8S4Z1tF5RKxQ4wgqscb9e7
	 PId399aYi5ds3rUq6z+gaCz+3YEDz3I5wfKW8BZYx4Ah1ZqAyeO8BjaWMC4xbcP0hfM8G
	 Wy3LJco1zUTV9qpGDvAykF36/MN8r6gZD0pzyUzr+tgtVCGxZVAoGcGejuyl5pU/gpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yJ8qxd5/";
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9B0606A32C
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 23:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F9B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJ8qxd5/
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db06eacdd2so23918137.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462619; x=1798067419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUV/tR7nVXId6yHwt0EaXxfF87sNY8RW9MLNWJjNqzc=;
        b=yJ8qxd5/fZtYFqFlMMQ2EyOykTH48s/Dm2+/RXelGjXQwSi0LPWA4rmkZWuv1J+kWv
         WLBPxbAof2HsR/jDpcO8OsJZoAWU/7Wqyv1pzQ2hZhNu84Gblbkch/DU0gMRPt+bj4eT
         3dwUeOokwLO16qFxAGp1Ta/8FxIo+IB9ymsdiZFqovmxMgdMSUZ9SByJqau8m+ukcw76
         P1pvh7M99mABYT/6RvHmxZg2Gt7KP3lCBqNwM9OBbTEo/MfvJEpr/1noAK4ULOn5zYhz
         rBr4HPzbanOav1wzUrHacE8i72agflaC++V4pJJWNHSiQUSXbHIA0ubP8ZbIxxr6wLUN
         09tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462619; x=1798067419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GUV/tR7nVXId6yHwt0EaXxfF87sNY8RW9MLNWJjNqzc=;
        b=Ym2pPEEjcMaR2UHwWdq9rd1aoPhYDOskCcvNEY+f195HHPrDc+PriK1Q4f6O+8SN9g
         7/I2Yc1Ewo+1n3fhA53uYE4w9hn3+Ikin0tiR0SJtnOBgan9URLcFmW/d5+v+kkUJh9/
         oQxIbFX1zbtgd+DmCwN0yvriR20ebmLHxeBRuIsjozc9YhRmmQ1/Uvu3+Vwm8DNY8y8X
         09tVtVJTQ6JxE9sph1f8EiXNRfj8JSqgVt3rFFu740I0bQoUfb8UhmIr+ApkNakKErpk
         28FihSBoDdI1X0ML4Viu3h8V11Uw/gjYdAjQnAq5nHSsWuWD4TJ4YW5y6y+KktqlAGlR
         fQYA==
X-Gm-Message-State: AB4q+uHQOOYLU1UgrB0xfpGnh7uY5XNzZ6VdAc2fAM7lsHBfqVMzuPE4
	0IVgjfScwhtpRPkIa0WekIK+7+9VkgwdRT5QGV3/ek1nAmg++0CTk8YwD/4Odrmjel/mAw==
X-Gm-Gg: AZFdTZcwEysItanVqFJB9kOFuOKCqpyGftzvcM+AWvahcyZJZGR0TKi6tFIAlC71hC4
	oklWyR4l0E5bZ+9Kx+ZIX5keMXcKvoN/eLWduws2vdofZcb5TnJn8lVwGBhzv1iBJRSyj+mSTpm
	TNlDCuic61FkcWEHRWj+fabjEiSp/vzW5ius02Igb0ZoZnrK7iNKmpp8/7HOpzcak5x5j8b6bGe
	e5ZmR+Q9hmga+kVrUt6rH0pVyRIQqwjgN1M2gw/qbBKRrrdvLcHYaR+kzW5wte8074fqHOOZ4ws
	396tASwL6wbDG30hJWwaF/Vkh3HSKVF2ZBNRNdhytAYPmsQqS7HwY6gbXTjCf6UkM4ywmJcXC7G
	raJRIEZNRn5yQu9MFNKR8zU8hvea7YAaenUX4f8aLP3M82OD+V8I5TRM2+MpwpVQMpTmCofCLb1
	mwvGnG4DWVaJOHBTHqjaNucrIIxhQMl3Q8TKcksEIJ9DxlbdgyTeyPonDgGVf3O/u7A7jMOdeVy
	JRAo4henlp104mLDIx/kLV5GOUXIZuLydUw6RS6PvzSWv32BOnB4sCQ536eci2ZPsEpzbl2S+iM
	msndDq46NSDn6qXX6mndFUyhGUCC0BTomlkeHhmhlSL90hUr5FAZQwqSMsJSMpwPRBeyPPMkhvJ
	iZ4UJsfRpxIxN+a1QcshoJMPrSVztMoqwnXGv5YFm7g1KDBDY7vyiCvEOJxbneVhWyWEkvWCNJR
	cnFB2rrcYOD73b6BE=
X-Received: by 2002:a05:6102:5127:b0:7d0:6db8:dc43 with SMTP id ada2fe7eead31-7dd6b25869fmr80166137.24.1797462619411;
        Wed, 16 Dec 2026 15:10:19 -0800 (PST)
Received: from instance-20261216-142028.us-east1-c.c.amd-fftz-genesis.internal (101.203.231.35.bc.googleusercontent.com. [35.231.203.101])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1701e6f91sm2229317241.10.2026.12.16.15.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:10:19 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 2/2] hfs: check hfs_bnode_find() return value in brec.c
Date: Wed, 16 Dec 2026 23:09:16 +0000
Message-ID: <20261216230916.100451-3-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216230916.100451-1-davemadmaxxx@gmail.com>
References: <20261216230916.100451-1-davemadmaxxx@gmail.com>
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

hfs_bnode_find() returns ERR_PTR(-ENOMEM) or ERR_PTR(-EIO) on failure,
never NULL. Both hfs_brec_insert() and hfs_brec_update_parent() assign
its return value directly to fd->bnode after a B-tree node split and
pass it to __hfs_brec_find() and hfs_bnode_put() without checking
IS_ERR().

On allocation failure, I/O error, or a corrupted volume with an invalid
parent node number, this causes an ERR_PTR dereference in kernel space.

Check IS_ERR(fd->bnode) in both paths, release new_node, avoid leaving
an ERR_PTR in fd->bnode (which callers pass to hfs_find_exit()), and
propagate the error code.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 fs/hfs/brec.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index 5a2f740dd..8d66cb35c 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -149,6 +149,13 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 			new_node->parent = tree->root;
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(fd->bnode)) {
+			int err = PTR_ERR(fd->bnode);
+
+			fd->bnode = NULL;
+			hfs_bnode_put(new_node);
+			return err;
+		}
 
 		/* create index data entry */
 		cnid = cpu_to_be32(new_node->this);
@@ -449,6 +456,13 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			new_node->parent = tree->root;
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(fd->bnode)) {
+			int err = PTR_ERR(fd->bnode);
+
+			fd->bnode = node;
+			hfs_bnode_put(new_node);
+			return err;
+		}
 		/* create index key and entry */
 		hfs_bnode_read_key(new_node, fd->search_key, 14);
 		cnid = cpu_to_be32(new_node->this);
-- 
2.43.0


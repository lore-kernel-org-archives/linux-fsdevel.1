Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462620;
	b=DqMi85YyRXrW26m4tu1kYB0SMQGrVpxSSboERZDNT0LHtTk1Tu6+I88gzNSsE4gimkat
	 dT5cI2JIZy0Vih0yWHNO6K1t3olrXkuW5L6UMxZbPwoeP+7xfT2YvWNwql+znqYhzERCV
	 /e0GU+sZFi2okJcU3Yb702DNGOUBVaJawPUdWxZYFD38vR6gZkGH1r6VdSPdsT4MwX1rt
	 iwS7PNyIjsARyzsF/yx9OY0efAJi2bmC1iUNbg6UIfLtODgFtfz1OHiTc9G0M4tWQ8+BU
	 hq7ANm+BJEm+wKf7TB3lZKo92RfDa5Z4cS5YqDq8WNUiOEPHfY56OFAN+dGYgZpTKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I3TkIlSb9AL3srAClX5BRNqnsWkCTWic19HYWFkUWVo=;
	b=N2/3fS7oO/Z+qUDFG3+hSsdzCj0LXfmpp6e7DqVFO/T5w1L4I1q3Sro1mpWWYIRxq3kT
	 SIkzDl7Y1ZKD4UVjdNRknIZ2MaKpowuY2guuwjVRaiq5s5R7HR/cIst1ZrWACwis1vq4U
	 g3xiU/NWRRLVZZJn5kealw0ha12vWH7z3pgqLX9FwHyjTM2qK6Jfer4vppfYfScTSes0H
	 LRswZvux1FTHjm2CXXPkMVDAy6xJLXqBXDm8aVLZSJORvHgcOPJtzAmgH7b7eMLCH8NX5
	 CtkJCAIKlAOkJCjCrRFhDZcFn948Rk0bzE/Ks5GxTTRjs6OO/bD8CQtzmxHDrt/rNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhdfNlwG;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC829606A320
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 23:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC829606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhdfNlwG
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2b25786d9so47024137.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462619; x=1798067419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3TkIlSb9AL3srAClX5BRNqnsWkCTWic19HYWFkUWVo=;
        b=lhdfNlwGJmkF1DR1ZP+f1MUIuGtcihvfphsgTN1BWp20M00SOjTPbwh2vfDqZY9uis
         Hm8vnTjL9diKT/UtjHB6QVz6rk8wgU9rM0LaH6vM3Yj5k5jxSIglr/g4NCqavIZmtwN/
         Uq9+Gb8Su9P9WaLEyvCxc+zHdTwNMcjQM7GeMB9Q8GVqCU2I+ppKiOk1DaXIYsVcDosH
         2ynCtYWdI5/MdOCnrz1CzKbNqvXbQ599IDXJ+9JIBCfyMxwRIqHj45HIkjJORLk+4gXX
         s22dvS5QSdRiYjLzeHnInrjqqT8OR4z/R41tR4c2LJ9MInpo4FE2k+LbBYLvhQEZ3EQ4
         wYFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462619; x=1798067419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3TkIlSb9AL3srAClX5BRNqnsWkCTWic19HYWFkUWVo=;
        b=nggdW0rffCaUARQCveitZ0+IGGTWBxwktSb70sj/O+cWMZuzvFxLLKvz8xMG7RWtvu
         eiqy1O/JYb8glIToFeiQlyfxQoVTHjgRLcE0I/TJ1vkButcnKSpKm2GpvYLVHLqcZAcI
         pdORZEKW/4/ORGeJPfeEWYcnbH7KIApXJclqVG8atZEgmzer/LP4vUQ3ae9AN/m4j5Ti
         WYj2o4mnfz6AonqBFzTcKY9sCWCOjVYSoonc0u7uDTG9eaDGy3mFrqhvtYow5c9yG2F7
         olKQbN0Vvwjxx01yzNqyKvd+kkR6ZF8IUyV5QzvnRbt5KSne4qKRXbX4Ao3uB5Ykmw/4
         AaIg==
X-Gm-Message-State: AB4q+uEjxlTpqQnb9E+GTTMyaQSiPluwMN3NfpeKkePOu+I+LPUfJzV5
	LZbDePW4m5B+3AZ0P7G23P9zYTeTUCZVgQeduDNRl7QCw8SGcnQdV0Vl
X-Gm-Gg: AZFdTZdnlRXcJzZCEFrgZPJyEysxuvYteDWOmEqEAl4ItGDcGp361f5aeul4vO1zBpH
	WvOz7AtZ1NpZNYcaWJPF7YPtBy+F14Ao5FuqJRkrxTd5Y96uoaMeIZZe3BCaeORktpqFsmqTUtr
	7hXYuu6mDtykSePLV+IR+5LxhnbrmuaRMyLVRs85iiwfs9oOalfFPtX1qrs/4hOWRhie2gntyro
	CpaUEw49Z21TfblIFRPgwZyiSN9j47Yz275EUhivEFvBq2himtk3uJr009jHBkyuhIrVk0eSoxL
	v3uf/kz3RD86DGUydSWpkh/UZTh7dyK7i/mfFdIcg8LZlMmowPzP5Up3EVhTjLFwkmV2NzOR+VW
	SsZvw3m13IKPYE2fGxd7X8E/mXqcjnMLIQmjb+E9vMgqm7zcxk4EVpu68tcc4iKVSz/zRQ/Nfzd
	BPj52UZuo8o6XfUo05Dha17qq8dJogxUKBD0n1AXiLrw1xJ5cNELd96TGV6JNVo589y4zvH5bn4
	qA/rMEHcUYfIbqSDmkOnHa4v4U0RM3XKExOG3MCIC0M6cieFT//FIH5QXuXtzpx6a+iHZLKL0No
	ocygJ5u26tWEjGWaj7cnXx7ZRXdL+u3aGO9S93+GZ/jIZ7X5JGN+bkUgeWb38ULKYSa2D1F+Le/
	Y0Ri2tXCi4wMEW64TU6iMvMYsk+a/XQp35PXv3wK/uYG/pV7R6yBaVK61T3G9tGJv1lmGoP+i9K
	u6fKoHyfGKMPrSWlM=
X-Received: by 2002:a05:6102:149d:b0:7c3:c0b9:9028 with SMTP id ada2fe7eead31-7dbd2615228mr2037639137.24.1797462618804;
        Wed, 16 Dec 2026 15:10:18 -0800 (PST)
Received: from instance-20261216-142028.us-east1-c.c.amd-fftz-genesis.internal (101.203.231.35.bc.googleusercontent.com. [35.231.203.101])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1701e6f91sm2229317241.10.2026.12.16.15.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:10:18 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 1/2] hfsplus: check hfs_bnode_find() return value in brec.c
Date: Wed, 16 Dec 2026 23:09:15 +0000
Message-ID: <20261216230916.100451-2-davemadmaxxx@gmail.com>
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
 fs/hfsplus/brec.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index f416e562d..8a4575b98 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -159,6 +159,13 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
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
@@ -463,6 +470,13 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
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


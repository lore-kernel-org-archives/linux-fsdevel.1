Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890097;
	b=XiDQsvtuhtNjKQk8rSUMDONyvl+bnyIRZrifea6vbhd042O/KQQn0vw11zILMt+Sllnt
	 yeXw4VZN7Hku59lZJWOcjtWcPmFPGRZO3hvvLD/6cIFr4UhJ+eikIg6sfJMjduO0yzlcN
	 37iirLgWlmf1seSMeLYzGjZDfbBT4lTRjI7Y0iD0jms7OazsdsSruiKF/UrDeZ3j+g2UP
	 8vy2RANIveE7oRgA+yWi/eG/ft0u26/HFkTDl0MLIsPi8lcLYDpcpp64diolzLO2CxP4a
	 n6S2Q01AUo4hPJrc5TY1NPhq2INc79FW3L66AWaxOZP7+kF6f4AEJq3hJa8MuYidGhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890097;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Te91L8eYJTWEuXK9qCN4q2q72nLjCxw8zkZvBM+c/ks=;
	b=VQ8e+CI/2RvFW1ZYOnY2Hv1gQkPrafL4Pe6apWlEOUDqXSr6T4ZaPgvedrsueVinIDP/
	 WFCxzaRj2/dsT4yLgAcM76luuu6LOxV2DoecPqQbOtu0mcHBop01JkumrGPjW2XjAVppN
	 H5lSXZTM2ss4ap9Ni9w8c4YX3o9C+EVjE61Ly5EF/4kEJWsUKGCA9C/yRm2ZedOesckEK
	 g3aU0JX1Ews/Npnn5sIMlPgHagmbLyuB/HVPsxPXVbCqNsWgWXxTosBtbs4CPR2chCqt0
	 UydJMQDey4PyYpwJtLbNC2UTL1M2BZhOV+wgyBMY/2pqT7K8PlFyKeVC75I6YfqBbOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tnXvBzAy;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=rfPOuJVV;
	arc=none smtp.remote-ip=125.209.209.73
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4503E606A338
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 08:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4503E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tnXvBzAy;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=rfPOuJVV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796890089;
	bh=SDfFhNnxbuQ1jnD7zW1UDv4mmx6oU0LneUxhLzIrQ2o=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tnXvBzAye2hyZtioycXPhiBeVNRaaI7+X5N+Ls7yXa3sva1GbHtTRaR1uFjM3v4/I
	 adF8IzQgbsBMcSTFroyW+gT3hJIneaRJ9WA41d8Xm5bVYXrFi2hGHrwXe4SvMKTD91
	 2y8QIuz/RnQrxuZV6Y+1cvz7MTsGMG39/eYevLle51q4zPVQCV9jLaixGnL9hiChrT
	 mw0Bp1xMNKGbA+NzNgWPxyGznwbGgunlDWYEf8y0a6kC3wij5opc/PkAC2GRMCSINQ
	 yujcC6oHaph35p5c+Z6AE/CUY5EkdACaO6hmzzFZbtIYOHnkxg0/X72FrpelmmgNpF
	 fgq4dia6w80AQ==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id -iaH+6ApRYWWSzYFye9bNg
  for <linux-fsdevel@vger.kernel.org>;
  Thu, 10 Dec 2026 08:08:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796890089; bh=SDfFhNnxbuQ1jnD7zW1UDv4mmx6oU0LneUxhLzIrQ2o=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=rfPOuJVVZuZoHM3WUdVLPjNuBF2D8icxOMACPECLjvvDf9sa506fEkP9ofWELG7xR
	 lkVon3t+VLxUcTjHq73X299bfvQuw6tmWDhLgeokl7LWm6utMDpVGldxKN369C0fH9
	 dSCk7t3wPKKAepkoWjTw/pk47ssOhMCgJ/+zKZsAUK87nAXMxlAwYES5KAAWNgh2EG
	 n8hWUyvplz4W5r99Wp3wbExDAIOi7/T1hDjITMHrFWFkaCsvMWGIjif0nYJqQ7ihRD
	 brRj8e0pGkFCAco2AoNkdUN7dp6qkUNOfiejPKsIjBf1Vl37jLP1wWdtqIIhyMXbtI
	 hJSQMnr4vgGyw==
X-Session-ID: A7215vlMRuqDzR7YamFTOg
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: urb9aAMlFqJZ+Hm/aAMX+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id A7215vlMRuqDzR7YamFTOg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 10 Dec 2026 08:08:08 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] hfsplus: check the parent lookup after a node split
Date: Thu, 10 Dec 2026 17:08:06 +0900
Message-ID: <a349245bf886fed7e587c5117ce3b390b683560a.1796890047.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796890047.git.kyuwon.cho@skku.edu>
References: <cover.1796890047.git.kyuwon.cho@skku.edu>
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

hfs_brec_insert() and hfs_brec_update_parent() look up the parent of a
newly split node with hfs_bnode_find() and pass the result to
__hfs_brec_find() without checking it for an error pointer.

Return the error instead, and leave fd->bnode on a node the caller
holds: hfs_brec_insert() puts the old node only after the lookup
succeeded, and hfs_brec_update_parent() resets fd->bnode to the node it
holds, as on its other exits.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 fs/hfsplus/brec.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index c56ca7a852b1..a6d890a6399e 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -154,12 +154,19 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	}
 
 	if (new_node) {
-		hfs_bnode_put(fd->bnode);
+		struct hfs_bnode *parent;
+
 		if (!new_node->parent) {
 			hfs_btree_inc_height(tree);
 			new_node->parent = tree->root;
 		}
-		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		parent = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(parent)) {
+			hfs_bnode_put(new_node);
+			return PTR_ERR(parent);
+		}
+		hfs_bnode_put(fd->bnode);
+		fd->bnode = parent;
 
 		/* create index data entry */
 		cnid = cpu_to_be32(new_node->this);
@@ -466,6 +473,12 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			new_node->parent = tree->root;
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
+		if (IS_ERR(fd->bnode)) {
+			res = PTR_ERR(fd->bnode);
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		/* create index key and entry */
 		hfs_bnode_read_key(new_node, fd->search_key,
 				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
-- 
2.43.0


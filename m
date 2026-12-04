Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362876;
	b=UPKI8Ri4i9xBtPDdyP/IE2eOhPY4d2Naw1r8g7rFNKbiKO7ghKlZT2t8dsroAKd4M2+L
	 VO1EwQ5qGRsgFitL3Q5AepbIkXFfiVcoi9KhskJosEI+S/NajvrxS4xyNbuESrzRBOmb1
	 h01Wi/JwOF0ig9CYPgRTeu2ekemc+6ews4mRzpOr+xDjPwhUCtPVUXhusRtyxBfuhWKPO
	 38J27JxJIJwS92AD+IKgplWQTd3m1n97+RGTeyE76YzgZv0tMx0C6OTwgfmIEc07eZHOq
	 TfvineqdMjoWtoZIDechAnnhR5Jqj6R2k0ySHga+ei5pPvi3GHzZyy6lz7EVzzW53Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362876;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Oa9XcxjgHyJM2iLL89YaF7ZGV3mFjJVwuFw8bu5nCcA=;
	b=Vc9LhjmPq4cn0cnIut6fFvMjSyKEIq0bssRxb7u7Z1dlMv1ns5OdfTe2fYfnr+5t5i5H
	 kVtn2ty/MhDIx8L0Z2jYMy2AJbkmWCBpB2ltjn7bTnB0NhT9tpw8MO77SB2d/JyxoHTmU
	 SleLNbXOVeAGcsbwphd/wQ5LTz6tnVXUj9mDiI69QJlMw/XcRpNf43bBPLlneo0qsv+dG
	 zzVOEHVSg82fIEL99aiXxZ9VQw9hyxL/evefSHArjGxUBgJLN84+ugBBJRP7oAvFrHbnC
	 5FbxL1krHEHkC/lAdre8DMCAQ+c8IAi8xDOD3/SE69p8lG3x47rVg/UWUTd2gwRtN4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="cnt2hL9/";
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bOL5nKGA;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFC6606A33D
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 05:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFC6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=cnt2hL9/;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bOL5nKGA
DKIM2-Signature: i=1; m=1; t=1796362872; d=talkjune.com; mf=PGIxYXVqeHNw
	ejRia2NzaHh1MmhmNTQ1aWVlZzdxNXF5bGlyanpvYm1sYWpnM3Vtb3Jsd2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:Wg6vjTeJhFQbTxLog0QhkPk3dDAc0YP1kBkeC3vHi83f6DEgGNby
	sMKGuY0k5ctDjOHlNEDWwqp2K5v5hb5VwzdiuPcacl44T2fdPQwZ3YdXzps0zhuAb65f4ZZz
	D23LEWytMp03pDYdDb08v6Xs5MVR1DqYVUaUmVewvtZ8dx2iH2XuwkUROsmggM7vwfOdcssy
	vXUFq/rDYeXu5t4f7fiuAtfPWgUWEy0J1dPWSmomPlfbV7Iv2m5O6CKYG/Xhej5usGFH32E8
	+IhwJC7KDvwVVOVVJQGomT8KfLOLWyvvrnRV8dkQdSRjnYAAULg7PokeQaMgpTA9bW0hMFca
	Ww==;
Message-Instance: m=1; h=sha256:X9r4KMDMWJ7JwCMQoHTiXW0wPGHvPHJrkJxaqfHm
	LJ0=:HLNYuDt7wAjqJulcsKZj+TQMuSwPZFiEt4kUoPo7KYA=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796362872; x=1796967672; bh=
	Oa9XcxjgHyJM2iLL89YaF7ZGV3mFjJVwuFw8bu5nCcA=; b=cnt2hL9/cOeONmU+0MYfOXUHNC+
	b0ITWXGDIAogmgO/TFpNQqIn1WzW5T46qPdmgzWnuvMFCgVgX17n2cgPBYC6JQ/8l+Nl+kMakJY
	hz0dmDnaH8WoMbQYxRnh8vT0jfKs0NK1qkqXBfSU+q4D/FAhFmRRzG1G5YeyDPZ+J4liYnIUKh6
	NNRWN53f9CMpF20TOPJsxpaVFsSZTq4ow2aOB/c3TZhahKJDJH6ZFaIQ+dSSh8f0CwiUxz/3WNP
	Z2x3ZZxG6qcGFq2qv0l/OkycJWri01XY78QemrjgLv3CvKYMZlivT5q/VESJ9d2Ev8b17m9L9b3
	fifmH4BSDjPKDJA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796362872; x=1796967672; bh=
	Oa9XcxjgHyJM2iLL89YaF7ZGV3mFjJVwuFw8bu5nCcA=; b=bOL5nKGAnXC1mOXSVCPi+V9fKEf
	vCfPKOHTTUJm4ULZr64Qj7oEGvxhdk+tJgqDKFUAwdsM2RluMZu4I9Fjy9YglYu/Xf/lD73Rhsc
	rpedv50URIn0H54mCr/c7Cqg2f0umRzTx8k8p0xVoHMyODkBxAGuLtcZ7BqZbmI/kNEMkf9B+EC
	o8YSc8wVfYO3XNh5ZK22pNo8odFH2M+V0zbhxAFLbwSf9r5+0OFUJvKjA+bvaxdx+3oMAiXRXzA
	uM4mQjHBWM+k9wBI97mFdHPIoZ9Df09p8/yWcSu8PLCxdY+4tu5w3KxPor9d63MtFFASFke/PHT
	DaVa8PXbBkJdr2w==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <8LAzu2H5itsmXxkyZm8ZDDrp3SdfhTT6yFIZ@talkjune.com>
Date: Fri, 04 Dec 2026 05:41:07 +0000
Subject: [PATCH 2/3] hfs: check the b-tree node size range in
 hfs_btree_open()
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
References: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

hfs_btree_open() only checks that the node size in the b-tree header is
a power of two, so it also accepts nodes of 1 to 256 bytes, which can't
hold a node descriptor and the header node's records.  HFS b-tree nodes
are 512 bytes, and hfsplus already rejects node sizes outside 512 to
32768 bytes.  Apply the same range to HFS, with the constants moved to
hfs_common.h and shared by both, and log the size that is rejected.

Found and written with an LLM coding assistant.

Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/hfs/btree.c             | 5 ++++-
 include/linux/hfs_common.h | 6 ++++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
index f070384031..62c9094ab4 100644
--- a/fs/hfs/btree.c
+++ b/fs/hfs/btree.c
@@ -229,8 +229,11 @@ struct hfs_btree *hfs_btree_open(struct super_block *s=
b, u32 id, btree_keycmp ke
 	tree->depth =3D be16_to_cpu(head->depth);
=20
 	size =3D tree->node_size;
-	if (!is_power_of_2(size))
+	if (size < HFS_NODE_MINSZ || size > HFS_NODE_MXSZ ||
+	    !is_power_of_2(size)) {
+		pr_err("invalid node size %u\n", size);
 		goto fail_folio;
+	}
 	if (!tree->node_count)
 		goto fail_folio;
 	switch (id) {
diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
index eb119a1c56..3502552d75 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -532,13 +532,15 @@ struct hfs_btree_header_rec {
=20
 /* HFS BTree misc info */
 #define HFS_TREE_HEAD				0
+#define HFS_NODE_MINSZ				512
+#define HFS_NODE_MXSZ				32768
 #define HFS_BTREE_HDR_MAP_REC_INDEX		2	/* Map (bitmap) record in Header no=
de */
 #define HFS_BTREE_MAP_NODE_REC_INDEX		0	/* Map record in Map Node */
=20
 /* HFS+ BTree misc info */
 #define HFSPLUS_TREE_HEAD			HFS_TREE_HEAD
-#define HFSPLUS_NODE_MXSZ			32768
-#define HFSPLUS_NODE_MINSZ			512
+#define HFSPLUS_NODE_MXSZ			HFS_NODE_MXSZ
+#define HFSPLUS_NODE_MINSZ			HFS_NODE_MINSZ
 #define HFSPLUS_ATTR_TREE_NODE_SIZE		8192
 #define HFSPLUS_BTREE_HDR_NODE_RECS_COUNT	3
 /* Map (bitmap) record in Header node */
--=20
2.53.0



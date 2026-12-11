Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023545;
	b=MP1ecHS7736rJOs+sbkO7fEOwX+Q81p6jLm/NFGFAju3ZRL6PUWYXGbS7het146MmX88
	 pFa6OTOASoI4eSJTnFWmqtDi5UtIbd8Tdi0KYYmdEyVJaKvqYoQvZ6AKX+6Ud2/ibKh3K
	 sQpCo4t7LBFlw6HsCkchz0dd1s6COnOSBVu7fvf0lF2V5zDdabUaqi8Sfyuc7nNGIhK/7
	 Lp+XdwwIJfacMEHMoUpzjOsRoItDRyNrcn9kKeC7tW6j9lKJVBgv3jkjnID4KSC7o/sZz
	 Sc2+J9ukA7jBLUdJ7+G2/h44PkijGtpVT0zhoWdQVGY+Hvo5GbLKWutUr2JhdG6luqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023545;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o+A3r/4LP8xhjfCNlIgjazobr4prWgqxvVyf1qus7+U=;
	b=SAnxxkPT+njTAKzfoxMX3y61Vgxh6lxdp2eFho2gLbQEVqMNqo7pIXu1YpB3VmBgjvCM
	 X7fnGROzBz6bJheLL8pRNEySlg9pigzw6/oaRyM5IxniHxxsHqeQa7fDafDQWXJcTyngX
	 06XXdsDNF0jsfBMYPl+u3GO9UIg/QxSeryfOOEBV3sdp2eXy6AaEZN7QkdLtMBIz5VkW6
	 ExCePBkad4Zl3gI22mRcwuFGyYoAqC723Gjpd3nEZ5lkqgeMHGbm9D3I7f6cU/BTd/yRP
	 H1ZSfcOiei3eldaKX3YfcEXKLZfaW/8O/ZOis1aXz9HLUwsUbEJl+ERlmxDvMnScj5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=KcKxvLG7;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=UxgdG+H6;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B29B606A327
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 21:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B29B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=KcKxvLG7;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=UxgdG+H6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797023536;
	bh=V0bPFEsNzNzET4twmInN3J6ObGe32dhEeQlaRC373rk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=KcKxvLG7YRe9m+eOvrvyrfNXfqLI1Bgzrt15VcqgoGBEeBPD3iFHrCJ9w+6Pd9vyp
	 UTR2kRvg+4DuwbaV4YouWy/187++BdAaRP+KeljpYcCc2tlKpX3rbaAGsIVT1yEC4z
	 1zzTg0WsgSoDufnGg3xO8yX3YAGoUvCokuqjOcvf6kUvrI3OlxFXSqTEjOF7IKvhWJ
	 hkJBfwy6yQGxdxXbwaHGv0+NoIxDYW4/AQ/7PO7g2lBNISdRhqEU5D2nzNg5sTOs3u
	 r23jnAf6Up6YLnAxJ8sSD8nKCC6ts98pHYoXG5HECcMhbUiPx22I55vf1xfy6C/WAd
	 PzSooTGg6b+QQ==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id 2BsMac6yRIGsMdh6wE5RnA
  for <linux-fsdevel@vger.kernel.org>;
  Fri, 11 Dec 2026 21:12:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797023536; bh=V0bPFEsNzNzET4twmInN3J6ObGe32dhEeQlaRC373rk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=UxgdG+H6imcIRf02+Bi++0ZA13EhEqk6nBXudnqjMePcos0wupCT0nI8XPG2TzjRh
	 t3gNEBcO2qAgV0KMx43HJRCBX6n2I4MzgNJqZmQjgKMqu/qm0DA3KsaJNmIzT6zUcY
	 q8rzK7K4N1AMjAvfoKAduTn9Z3kCFrW8Zn0ZcS3Yn8jJsoWkTRiI14bqKlO+n4aGX5
	 r1XRim9hZZwWjhamL+RqVvufxkTx0tjlgt9gaA2Y6tZFHbqYiqSCzX+tc8m4fXHPic
	 n4casIS112pdhQIA6wRtf+Q3iceKITOekBwLDUo7aHWI76b3I2TR79L0nYhSeQqL03
	 YBYcIUM/wYqpw==
X-Session-ID: eOg0osJvT-yfx5trg2vAEw
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: iwYlaxMlFqJZ+HmrKquw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id eOg0osJvT-yfx5trg2vAEw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 11 Dec 2026 21:12:16 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] hfsplus: validate attribute key name length on every read path
Date: Sat, 12 Dec 2026 06:12:14 +0900
Message-ID: <cover.1796980840.git.kyuwon.cho@skku.edu>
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

Attribute keys carry an outer key length and an embedded Unicode name
length. hfsplus_attr_bin_cmp_key() trusts the embedded length, so an
inconsistent key can make it read beyond the key buffer. Patch 2
validates attribute keys on the read paths. Patch 1 checks the parent
lookup after a node split, an older bug on the paths that patch 2
changes.

Changes in v6:
- Patch 1: also check the result of __hfs_brec_find() in the parent
  after a node split, in hfs_brec_insert() and
  hfs_brec_update_parent(), as requested by Viacheslav Dubeyko.  On
  -EINVAL, fd->record was -1 and the new index record went to record 0
  of the parent, out of key order.  This goes into patch 1 rather than
  patch 2 because __hfs_brec_find() has returned -EINVAL since
  commit 9250f925972d ("hfsplus: handle more on-disk corruptions
  without oopsing"); add a Fixes tag for it.  Viacheslav's Reviewed-by
  and Tested-by on v5 1/2 are dropped because the patch changed.
- Patch 2: say in the commit message that hfs_bnode_read_key() becomes
  stricter for catalog and extents keys too, as pointed out by
  Viacheslav Dubeyko.
- Patch 2: name the size of the key_len field (HFSPLUS_KEY_LEN_SIZE)
  and the largest key of a tree (hfs_btree_key_capacity(), which
  hfs_find_init() also uses for fd->key_capacity) instead of "+ 2" and
  "max_key_len + 2", as requested by Viacheslav Dubeyko.  The other
  sites in HFS and HFS+ are left to a separate cleanup.
- Patch 2: name the record indexes passed to hfs_bnode_read_key():
  HFS_BNODE_FIRST_REC for a node's first record, and rec + 1 for the
  old first key in hfs_brec_insert(), as requested by Viacheslav
  Dubeyko.
- Ran the same tests as for v5 with the same results, plus a forced
  -EINVAL from __hfs_brec_find() when hfs_brec_insert() places a split
  node in its parent: v5 leaves the attributes tree out of key order,
  v6 returns the error.

Changes in v5:
- New patch 1: check hfs_bnode_find() of a split node's parent with
  IS_ERR() in hfs_brec_insert() and hfs_brec_update_parent(), as
  requested by Viacheslav Dubeyko.  A separate patch because the
  unchecked lookups predate the attributes tree.
- Check keys per tree in hfs_brec_keylen() (switch on tree->cnid):
  attribute keys get their own function, catalog and extents keys keep
  the existing checks without testing the tree type.  Build
  hfs_bnode_read_key() on hfs_brec_keylen() instead of a second copy of
  the key length logic.  As suggested by Viacheslav Dubeyko.
- Compute the attribute key size in hfsplus_attr_key_size() instead of
  min_key_len + 2 * name_len.
- Check the attribute key length against the record length before
  reading the name length, with its own message.
- Do not describe an invalid key as volume corruption; it can also come
  from a driver bug.  The messages name the inconsistent lengths, node
  and record.
- Declare the error code in hfs_brec_insert() on its own line.
- Ran the same tests as for v4 (first insert into an empty tree, forced
  hfs_bnode_read_key() failures, the reproducer, the xfstests quick
  group) with the same results, plus forced hfs_bnode_find() failures
  from hfs_brec_insert().

Changes in v4:
- Read the old first key in hfs_brec_insert() only for a node that has a
  parent.  v3 failed the first insert into an empty tree with -EIO
  although the record was written, as reported by Viacheslav Dubeyko.
- Release the nodes held on the error paths of hfs_brec_insert() and
  hfs_brec_update_parent() and leave fd->bnode on a held node, through a
  common exit, as requested by Viacheslav Dubeyko.  The older returns in
  hfs_brec_update_parent() use the same exit.
- Keep ignoring hfs_brec_update_parent() errors in hfs_brec_remove(), as
  before v3; the record is already removed at that point.
- Drop the duplicated "hfsplus: " prefix from the messages.
- Ran the xfstests quick group on HFS+ with and without the patch: the
  same tests fail on both, and the xattr tests pass.

Changes in v3:
- Make hfs_bnode_read_key() return and propagate -EIO instead of
  continuing with a zeroed key, as requested by Viacheslav Dubeyko.
- Pass only the record index and derive the record offset internally;
  remove the duplicate attribute-tree check from the validator.
- Add a corrupt split-node first-key test.  The v2 code continued with a
  zeroed key; this version returns -EIO without modifying the key buffer.

Changes in v2:
- Move attribute-key validation into a helper used by both
  hfs_brec_keylen() and hfs_bnode_read_key(), covering insert, parent
  update, and node-split key copies, as requested by Viacheslav Dubeyko.
- Reject short records before reading the embedded name length, return
  immediately after an oversized outer key, and report the name length,
  key length, node ID, and record index.
- Rebase on Ozgun Kultekin's v5 key-buffer-size series.

v1: https://lore.kernel.org/all/179619831256.1663618.16544869010167759924@skku.edu/
v2: https://lore.kernel.org/all/179636379461.1106205.12507366887678809732@skku.edu/
v3: https://lore.kernel.org/all/179653694340.214440.16243261264542319861@skku.edu/
v4: https://lore.kernel.org/all/179672579464.2041177.14929362768468661331@skku.edu/
v5: https://lore.kernel.org/all/cover.1796890047.git.kyuwon.cho@skku.edu/
Review replies:
https://lore.kernel.org/all/179643157800.1720719.12188333346797756271@skku.edu/
https://lore.kernel.org/all/179672376861.1719019.11774890849217871285@skku.edu/
https://lore.kernel.org/all/179676206879.3973704.14730123037880798430@skku.edu/
https://lore.kernel.org/all/179682193412.2013814.43212034135548396@skku.edu/
Base series: https://lore.kernel.org/all/20261201094246.80197-1-ozgunkultekin@gmail.com/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

Reproducer: https://lore.kernel.org/all/179635949724.947420.1149298557052345751@skku.edu/

Kyuwon Cho (2):
  hfsplus: check the parent lookup after a node split
  hfsplus: validate attribute key name length on every read path

 fs/hfsplus/bfind.c         |   9 +-
 fs/hfsplus/bnode.c         |  30 +++---
 fs/hfsplus/brec.c          | 185 ++++++++++++++++++++++++++++---------
 fs/hfsplus/hfsplus_fs.h    |  13 ++-
 include/linux/hfs_common.h |   3 +
 5 files changed, 173 insertions(+), 67 deletions(-)

-- 
2.43.0


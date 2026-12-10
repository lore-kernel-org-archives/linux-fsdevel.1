Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890092;
	b=CGX8qJT3df4g+heNZDjVrCuiamjeLtfOyqRdOesQrq3D//oKVv5Z5Xs4E9UDy7wF2FDR
	 eZ9UAS55goR3EPOliCwdWWCN3kWGWK/EMOKPHhgB1L6OoGalYHPBk1EHavjTCs/OteoU5
	 bMXeDOe6WX7DbxQ01/TZWz+5C+kDNqTkfRsoYFiWtsBFRd8nKuvfZPSJZn8TzEWB3/7WX
	 4aHd5MMjqyxbAq0qTKyMjyLokfEZmBIJ/BI6eFxRQZeEJeuBhZ7gCLIVZdhRnbyUxbeY4
	 yaG4vRMz38W5bhsF0jAX2HE5wz90KvB3p9VSdKxqBoeYW3ljd5DaTgouaQN45MSO55g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890092;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qbo69n4DagmRRECxLYRoaj/ekown7hi34xPXbtbXvJM=;
	b=22tBoi7C8BUqL/cMh2yaKCK6Eadtk26nrqasd2KJFOibYRvxqKdypGc3vGF9b9fVhFpa
	 TeyQpITy6AjkFTR+NOfy3HOZn9j7NXZJAcKntLcfnThnTOPOpWx1GAzELiIXshNR9i3Q2
	 1fRXbJEIHXYYEiKOyXH2GrbAESntViVBrthotMyiqDCZZphglzxWrpgH5R8nLkoMQgNQm
	 oTuVXtfj3Efk63h+3jIw2WzV5Fre2RtCmUBS922TNomUGPsCxXzYhTO4NByc60Pz8cqUq
	 7F2jeKgiYdDw7x68ZdVXHOlp8l+9h14LSjY7C+4oKAyKNCmnfwv2RyWIvMU7WvisjrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=ST4ljyjK;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=D+kOdi7T;
	arc=none smtp.remote-ip=125.209.209.18
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F405606A323
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 08:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F405606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=ST4ljyjK;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=D+kOdi7T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796890088;
	bh=7uugkq7iHMn0CIZONA78b7whFEJwKhVCpBV85EWRyqI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ST4ljyjK90Eiuaimo2RUoY/cJ1925K8GXI3BoptER8KLAKQg8C4VSX0RYcRYJmgLD
	 4XRkta5ax27YhO1gERdSqjIva/3hyBHGnvdBmS2jR09J9LwxylIz+Vb0a5Vvc8hQn0
	 rXNDS4VGvaLtC3MHhho10VxTwqNJzWudg9phI/iFK1ytreS/XgcIlfw9+El3dpBdtz
	 SR/G6IG4DsHYBqrMg5aYYjBCI+7L+WVZgBfQ6vjYzT2a4nV35JyUkqF96Zr4s2qzBh
	 Q2ZzWpRZ4tIpZLzCZsw8EgTBODQWhcxGCymZlQYAZAplsdoS/06oD/KjUv8JVUMHg8
	 N0AH6tptDjVvg==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id j1kKyUmGSnW6K6rosbVumQ
  for <linux-fsdevel@vger.kernel.org>;
  Thu, 10 Dec 2026 08:08:08 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796890088; bh=7uugkq7iHMn0CIZONA78b7whFEJwKhVCpBV85EWRyqI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=D+kOdi7TA3Izo6woxujUTkFqvpZro6QgtyiH/Wk4l96QVEmVU/BlA44opbBZrXn7f
	 atO/4Ky54VfPXGFJYTbYg0pP/1EWiIDm03cHpdNOYjD7p6Q1j8hK9ij6KXvty3mYKr
	 q+8J0+sP4b6AWXHHusnFEsNgkzdtFQRhBFRUBHoEw4ud5bQlmsP3/TjXoIS8MS8tkK
	 +gVpEu4EX/Av/NL1ro4LhVEKfi6WuMQ5GXfADolBygPdBQMPyw9ZqfKeEDXxy3eJC6
	 +b82UpzacvFDWHzJXOE0wZT/9RiRmZvFCwrfv3OBFTm84aEye4HKg4RddmVmFVHz50
	 YyYV0RVDBMEew==
X-Session-ID: oLJPbxYzRDGFOoaxPSN1vw
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: urK9aAMlFqJZ+HmXaAMX+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id oLJPbxYzRDGFOoaxPSN1vw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 10 Dec 2026 08:08:07 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] hfsplus: validate attribute key name length on every read path
Date: Thu, 10 Dec 2026 17:08:05 +0900
Message-ID: <cover.1796890047.git.kyuwon.cho@skku.edu>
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
validates attribute keys on the read paths. Patch 1 is new in v5: it
checks the parent lookup after a node split for an error pointer, an
older bug on the paths that patch 2 changes.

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
Review replies:
https://lore.kernel.org/all/179643157800.1720719.12188333346797756271@skku.edu/
https://lore.kernel.org/all/179672376861.1719019.11774890849217871285@skku.edu/
Base series: https://lore.kernel.org/all/20261201094246.80197-1-ozgunkultekin@gmail.com/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

Reproducer: https://lore.kernel.org/all/179635949724.947420.1149298557052345751@skku.edu/

Kyuwon Cho (2):
  hfsplus: check the parent lookup after a node split
  hfsplus: validate attribute key name length on every read path

 fs/hfsplus/bnode.c      |  30 ++++---
 fs/hfsplus/brec.c       | 172 +++++++++++++++++++++++++++++++---------
 fs/hfsplus/hfsplus_fs.h |   4 +-
 3 files changed, 149 insertions(+), 57 deletions(-)

-- 
2.43.0


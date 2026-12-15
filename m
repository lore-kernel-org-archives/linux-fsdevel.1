Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331683;
	b=mrQKJO/IIkTWdK9q/77cnuLIoFkyOdEqHWLUQWyGXK8hooVXsMKcuSleQkTl+yFkGwo4
	 IFP6XR4kEWG0eaNm39KKMtcyF4pD06xc7/kzHdj//caN27wJYOaYjqZwrRu5y+s/s6+8k
	 x4TiO3HQ80xx0YHseDSZ2eIRf0RF7PMMa2Jzs9IGKNxDVj8qpxGHAJm450H+zv5fHQf6I
	 u4is8wQBWKZf/K5p0Q89OqY7dYHggOrb53Ed6IdlIpv3IGNphfmN2CVwA1pOEFkJ7HoUv
	 R1IqCWR3F0AtdjsJh0VF4+B7CbaM0btnv370z02wxQiWf4GgIeHSVd25fhc9KoPyazw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331683;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A82vB7VduKURjsY3IrZ5+N75QnFYSUJP11ARJz9FWeU=;
	b=XB31KpJodjgudYQgUU2nT4rY+7i7mqcA79BzxtItzSrw4iYPwnesl0m9wmJc12BxvGEJ
	 fmIGu4BldLKnIWxzFIfDA6GKeEBsy5TjGm6h1mdrc4db2UsR+q8O93HS23AlY/gfEyEXF
	 MvWPJtYCykr1YEWBlOcJvD6MeAxrp6e+LO1aIcGGsJ732Q2EPsfpbQrSMGsxTBNx+M4KR
	 uMG0Pm7F0wmiPghRR9USYt6J39nvNBUBKpXmlQz3D9M7R3H/+amzselBF/dmgrBiffDuk
	 6hQ78tJlz4kZo/+mCRGKepvSNsqI9X21cmRPd7ra3dsbcquOEBJiy69l6MmACBao7rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=nWsdz0rZ;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=p30jA+zg;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96145606A31F
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 10:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96145606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=nWsdz0rZ;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=p30jA+zg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797331674;
	bh=U6K5OeG5C/QPNCQ5jInpicemnuiqnlK4JncRmIJTsac=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=nWsdz0rZCohjRNxY4FTZFqTWtQM01kVgwZOZSMb9cf9wjj0iY61AAV1fKpP64M62u
	 /t9dwU5ntUwNxUtIi+fuuo1KyyvMEGgIdQMjgNkw7yw36WI6YLrdlegufDhHoPs3iF
	 34VgC3d7zlqhqI4WjUDVWIeXblJOBRCv05Ui4MVxXY76n4Ikw1j9TMjf8EaocP0Kzc
	 VxELqviI0uR847ZeapDE8R+cTMxuRnWyuRv6ip3VWY/yfXWiB/MTJOlZmtRSEDHM/q
	 qKM6aF+Idd8Oszy2e/psXU981TK6kBUXFulJlB5t1jODOBOYXBip2zSBObJOvsYEyk
	 EQa3GBcZh2gYQ==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id GiTeSzjLSiGVuMr4qPfxLg
  for <linux-fsdevel@vger.kernel.org>;
  Tue, 15 Dec 2026 10:47:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797331674; bh=U6K5OeG5C/QPNCQ5jInpicemnuiqnlK4JncRmIJTsac=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=p30jA+zgyNAbgzFq44HEm7/wS9o+MANYvKwnRw6l45o4XTn3qTXNkND0U62yeNjoV
	 CH3rLC4I6fVryoINep8RYmunXjtDY2HuCgv9JG0BMgFADjJkJXxW1RkwUwJnGfz8s2
	 bPcClNk8LOQXEtd1J6hyTY5QSGvzllq1X+8b+VqvxWXbCYmgv+3rUR2ckNpbX/4fpq
	 AJ3B5h3v03QnrC6N+UVkN+pnX/Wc1w1opA5gDRB3PCyn8xkbbwoHIPhzEKmyiNxDke
	 FWqM6BrLq8yKQxH8gwleTDmq0UMEsqtOK1wzU3mLFCxPRwMFwBST8/u33imjbjvny9
	 t6NS/AEpNAIKg==
X-Session-ID: 5UrMWixdQUyTs33LzXGRNA
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: AdblKoblFqJZ+HmqFqUl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 5UrMWixdQUyTs33LzXGRNA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Tue, 15 Dec 2026 10:47:53 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Eric Sandeen <sandeen@redhat.com>,
	Christoph Hellwig <hch@tuxera.com>,
	Alexey Khoroshilov <khoroshilov@ispras.ru>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] hfsplus: validate attribute key name length on every read path
Date: Tue, 15 Dec 2026 19:47:49 +0900
Message-ID: <cover.1797297023.git.kyuwon.cho@skku.edu>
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
validates attribute keys on the read paths, and checks catalog and
extents keys against the smallest and largest key of their tree.
Patch 1 checks the parent lookup after a node split, an older bug on
the paths that patch 2 changes. Patch 3 returns the error of inserting
a new extent record, which hfs_brec_insert() reports more often after
patch 2.

The series is based on the hfs tree's for-next branch, 6ff40fdfc7e4
("hfs: clamp catalog key name lengths during comparison"), with Ozgun
Kultekin's v5 series "hfs/hfsplus: pass the key buffer size to
hfs_bnode_read_key()" applied (base-commit and prerequisite-patch-id
below).  The for-next commit a3d51b7e9f42 of Viacheslav's test is not
on git.kernel.org yet.

Changes in v7:
- Rebase on the hfs tree's for-next branch (see above).  The patches
  applied without changes.
- Patch 1: unchanged.  Add Viacheslav Dubeyko's Reviewed-by and
  Tested-by.  The ignored return value of hfs_btree_inc_height() in
  hfs_brec_insert() and hfs_brec_update_parent() that he pointed out
  predates this series and is left for a later patch.
- Patch 2: check a lower bound for catalog and extents keys in
  hfs_brec_keylen() too: an extents key must have the size of struct
  hfsplus_ext_key (HFSPLUS_EXT_KEYLEN), a catalog key must hold at least
  the parent CNID and the name length (offsetof(struct hfsplus_cat_key,
  name.unicode)), as suggested by Viacheslav Dubeyko.  A key_len of 0
  passed as a two-byte key before.  This replaces the old "key_len < 1"
  check, which could never be true.  The message names the key length,
  the valid range, the node and the record; the commit message says that
  lookups now fail on such keys as well.
- New patch 3: return the error of hfs_brec_insert() from
  __hfsplus_ext_write_extent() instead of marking the extent record as
  written, as __hfs_ext_write_extent() does in HFS, as requested by
  Viacheslav Dubeyko.  It is a separate patch with its own Fixes tag
  because it does not depend on patch 2: hfs_brec_insert() could fail
  before this series too, for example when a node split fails.
- Tests on KASAN/lockdep kernels in a VM, with an extents tree of two
  levels where a file whose CNID is smaller than that of every other
  file with extent records grows a new extent record, which goes into
  record 0 of the leftmost leaf:
  - record 0 of that leaf with key_len 0, as in Viacheslav's test: v6
    takes the key without a message, hfs_brec_insert() fails with
    -ENOENT in the parent update, the error is dropped and the following
    writes fail with ENOENT.  v7 prints "key length 2 out of range
    12..12 in node 1 record 1" and the write fails with EIO.
  - no corruption, hfs_bnode_read_key() forced to fail with -EIO during
    the insert: v6 drops the error and the following writes fail with
    ENOENT; v7 returns EIO to the writes.
  With patch 3 the extent record stays new and dirty after a failed
  insert, so a later write or sync tries the insert again.  When the
  first attempt had already put the record into the leaf and failed in
  the parent update, the second attempt adds another copy of it (fsck:
  "Keys out of order").  HFS keeps the record new after a failed
  insert in the same way; undoing a partly done insert would be a
  separate change.
  The reproducer gives the KASAN report on the base and no report with
  the series.  The attributes tree tests of v6 (first insert into an
  empty tree, forced hfs_bnode_read_key(), hfs_bnode_find() and
  __hfs_brec_find() failures) give the same results as with v6.
  xfstests -g quick on HFS+ fails generic/091, 263, 563, 740 and 760
  both on the base and with the series, the same tests run and are
  skipped, and there are no KASAN or lockdep reports.
- Cc Eric Sandeen, Christoph Hellwig and Alexey Khoroshilov for the
  commits named in the Fixes tags.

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
v6: https://lore.kernel.org/all/cover.1796980840.git.kyuwon.cho@skku.edu/
Review of v6:
https://lore.kernel.org/all/9a9becf8354554cea62943dc519afdb5957eb7db.camel@dubeyko.com/
https://lore.kernel.org/all/b734a5156521d43b6c81ebb84431e5e9240892ad.camel@dubeyko.com/
Review replies:
https://lore.kernel.org/all/179643157800.1720719.12188333346797756271@skku.edu/
https://lore.kernel.org/all/179672376861.1719019.11774890849217871285@skku.edu/
https://lore.kernel.org/all/179676206879.3973704.14730123037880798430@skku.edu/
https://lore.kernel.org/all/179682193412.2013814.43212034135548396@skku.edu/
https://lore.kernel.org/all/179698082990.2511718.13293744946375468097@skku.edu/
Base series: https://lore.kernel.org/all/20261201094246.80197-1-ozgunkultekin@gmail.com/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

Reproducer: https://lore.kernel.org/all/179635949724.947420.1149298557052345751@skku.edu/

Kyuwon Cho (3):
  hfsplus: check the parent lookup after a node split
  hfsplus: validate attribute key name length on every read path
  hfsplus: return the error of inserting a new extent record

 fs/hfsplus/bfind.c         |   9 +-
 fs/hfsplus/bnode.c         |  30 +++---
 fs/hfsplus/brec.c          | 193 +++++++++++++++++++++++++++++--------
 fs/hfsplus/extents.c       |   6 +-
 fs/hfsplus/hfsplus_fs.h    |  13 ++-
 include/linux/hfs_common.h |   3 +
 6 files changed, 185 insertions(+), 69 deletions(-)


base-commit: 6ff40fdfc7e4ccc6ba7f64d76591ca2c288e49d8
prerequisite-patch-id: 2f6fff740e6488ae6fbb662c529c0c119fd984e0
prerequisite-patch-id: 266efefa7da9335cc0b78589adbb050e8a27d94e
prerequisite-patch-id: 11861018c5596186b276ab6fab8757174ebc7734
-- 
2.43.0


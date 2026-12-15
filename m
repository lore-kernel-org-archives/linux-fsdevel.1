Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331686;
	b=JzQ4HCr7SV2jxPRK5ny5JF02fzrM7hIPm6d6ZxVuXTEf/xs/W3bqzEUUelb6B66Dzf2I
	 nJfg3gO0kvxpsQx1E28BOb98ga/25xym0Kp3e85QRpGA4e1wdsWgzicxm61PR6mwGjlre
	 spwYesq/qv0fHuaNYi4d+GYe1XrNfYp0qJxpel253b67Vvm+L3rlOh/vnZ20FArl59xOP
	 pVN3/zDbrcRs652ZLbu+9bp/6VFguRzXnSfrD7zngIe2bHWqidC8zDMA/fTnmXNif2W3x
	 no8nfF/CyyB+l8jDBbuFoCKi/nAdL1sMKwCF7+LXFQrco98OpvZeubbjsPETSAAhwWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331686;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7rlhDURCZK2+NhffpRiBPJ6JB0C9aw+HO1Y0v5xIeZg=;
	b=IaMOu5OP8jxmKLS9JVNXxSCKxHHglQtNITI1oeauW12qiIeXAnW1meGN1RmkN+X+3QOo
	 u/Zzssg/rvA5J6cb6dHjeAuSAY4pcxKxlP0BzwsfWLghG5zwYisVDFXYMAYF1krbSsh+T
	 s8KvjJAkJnSijDwC945y1lBF9IszjeKpBOvmDZ8YoVpXqdYZ/LK9SYNk5/ka//ArChxHe
	 Tb6IYY9vQMRAuDH0qS2+XHKZFXRmWwN/QTs0VJDhyx7+5WJbqQDvXSRaBj5ha7ZHJDfld
	 sKAim+90DxL1+r5AF3ZmjPN5RN8FfuG1muQjqSu1mQeWGfsKsw1swshBGw95LNbjWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=QpaQUj3g;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="auz2/YuI";
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E669606A6AC
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 10:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E669606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=QpaQUj3g;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=auz2/YuI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797331683;
	bh=AcwzjQxoGbusTAr73tGFcLTMZ238JAETQF1jYSFYK/g=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=QpaQUj3gIPQzX28Cvl6ppa4F1RtAwpF4pD4BgyqJLb+7/CIct04QG/sGmiAgCEt+K
	 jf9TLw0t2AW6SKvRYdEGHRjLPWu2eUVdzH/nGvFrKjz2Pjb68AIV/HinrCO+QF4nwr
	 I8/IGRKepJRJCDoy7jsmKv+vo3gppdGpHwGJEHwYGnUAuf6OWcHW43arIo4/73N11y
	 iG036Rs03a+2IZeC7FGVB8mkCBGqhqq1kLZ4CzKDq9mYxzDtDy398QHXQVZABbhSSZ
	 ohgryajhde6uy64HMh4WeTK2aiEAC3FPbMN8ilVN8VIsq7nCyQtfBQV+qjzGuGGWvc
	 VVhPZydFwkmlw==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id cYn6LNGfQ8eXWXiGdhMc6w
  for <linux-fsdevel@vger.kernel.org>;
  Tue, 15 Dec 2026 10:48:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797331683; bh=AcwzjQxoGbusTAr73tGFcLTMZ238JAETQF1jYSFYK/g=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=auz2/YuInGTUWZNZAI+HO2+KsySDht2/alMg9a4aSpdHRICZ3cQexj5tICGqsmppA
	 AZ64e2j0Xqbo+Qj/IRaF/gAjLrUAmJaab9WkynL6xhntkvlDc2H0fUxJWmhSE9sE4P
	 oed02gn9AY51v+z9TH+U0owR5A1Fw/XZkHWrj79UkguI3rWzDRpq+QZ91vP3//ZDpD
	 6VBeoPWbppH3J0ycgu66rYAHNVH6jFQEFJOpTegilmCND2/m6KR+CIl+z2Uz840cZ3
	 rfmdMb5TvwXQ6WlySvQe3wPUCVNYDoi5/uM4umBv6QOOGDtOlr4p8yu+84HoVbXAtI
	 SQ8UC0bP6wYbw==
X-Session-ID: w9AOE+s9TyyYxLbqz8iN7Q
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: AdblKoblFqJZ+HmZaAUl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id w9AOE+s9TyyYxLbqz8iN7Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Tue, 15 Dec 2026 10:48:02 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: Sergei Antonov <saproj@gmail.com>,
	Hin-Tak Leung <htl10@users.sourceforge.net>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] hfs/hfsplus: update the index key after inserting the smallest key
Date: Tue, 15 Dec 2026 19:48:00 +0900
Message-ID: <cover.1797302738.git.kyuwon.cho@skku.edu>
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

On a mounted HFS+ or HFS volume, a record whose key sorts before every
key of a multi-level B-tree is inserted at the start of the first leaf
without updating the index key above it. hfs_brec_find() gives up at
the root when the key sorts before its first key, hfs_brec_insert()
falls back to tree->leaf_head, and the parent of that leaf is unknown
until a lookup descends to it, so hfs_brec_update_parent() does
nothing. The new record cannot be found afterwards.

This happens on a valid volume made by mkfs.hfsplus (or mkfs.hfs) and
filled with ordinary writes: after mount, a file with a smaller
CNID than every file in a multi-level extents overflow tree gets its
first overflow extent record. Its next extension fails with -ENOENT,
reading it after a remount fails with -EIO, and fsck reports
"Invalid index key". In the HFS+ attributes tree, the first xattrs of
such a file are lost the same way (fsck: "Keys out of order"). The
same inserts work when a lookup has gone through the first leaf
before.

Both patches make hfs_brec_find() descend through the first record of
an index node in that case, so it returns the first leaf with its
parent chain set, as it already does for a one-level tree, and the
existing update in hfs_brec_insert() fixes the index key. Commits
98cf21c61a7f and b4cc0efea4f0 ("fix B-tree corruption after insertion
at position 0") fixed the key passed to that update, which still needs
the parent to be known. Patch 1 is HFS+, patch 2 the same change in
HFS; they do not depend on each other.

The series is based on the hfs tree's for-next (6ff40fdfc7e4) and
applies to mainline as well. It does not depend on my pending series
"hfsplus: validate attribute key name length on every read path" (v7)
and does not conflict with it.

Testing with KASAN and lockdep:
- The extents case on HFS+ and HFS and the attributes case on HFS+:
  without the series, the writes fail and fsck reports the errors
  above; with it, the writes succeed, the file and its xattrs read
  back after a remount, and fsck is clean. With a lookup through the
  first leaf before the inserts, both are clean.
- xfstests -g quick on HFS+: the same failures with and without the
  series. On HFS the failures vary between runs of the same kernel,
  since the test device carries over from test to test; no test
  failed in every run with the series and in no run without it. No
  KASAN or lockdep reports on either.
- On top of the v7 series above, its tests still pass, with two
  visible changes. When the first key of the first extents leaf is
  corrupted, the lookup now reaches that leaf, so the write fails
  with -EINVAL from __hfs_brec_find() instead of -EIO from the
  insert. When hfs_bnode_read_key() fails in the middle of an insert
  (injected), the retry finds the record that was inserted and no
  longer adds a duplicate, but the failed index key update is not
  redone and a later write still fails with -EIO.

A reproducer is available on request.

Kyuwon Cho (2):
  hfsplus: descend to the first leaf for a key before every index key
  hfs: descend to the first leaf for a key before every index key

 fs/hfs/bfind.c     | 9 ++++++++-
 fs/hfsplus/bfind.c | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)


base-commit: 6ff40fdfc7e4ccc6ba7f64d76591ca2c288e49d8
-- 
2.43.0


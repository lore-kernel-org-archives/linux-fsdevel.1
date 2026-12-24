Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119524;
	b=iuKuHaMJFMEDijpFrai8hblkswthyUGA4oUQYTz5WBysB+Y/OkECp+4CvtlbpwxLySd4
	 fd2a8YBYlJXl8X9qCohjRxuDXb03yUZU5fOFuROz9TPd65rCV7jauDQs3I2k2IXabJr8X
	 8wfPSBalaOlSr1Q6Og8Mp3LvUBZbZAL4g/MFA2uEp6575mAP9X/1iWuND5RXGfrofkNhm
	 XF/S7YRYCKl80PEGq/tF2u/02/+vmAjuT8Osm91jom+alkb2chbac2H/mBV6DljWBD6NV
	 iiy6jFLb/9/wYJptmOTi8f+XUmFK9FsTWQ7hC4iRgAi4PuAdmJ1qUXSGuCfavQAMgsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119524;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=7cssixRbYdO3MbW3xUcFOsciPiYgkTze54KS5g1qgDI=;
	b=tbjz6R8NyMJbN7RlbUWsBd004aiRYtA8brid7ssglJJXzQJ1zfEuoLouHY6hBPy/xz78
	 OJBPweJu1QguEqa2MSz/rBQkSphYPHzrkfJWW5dL7FNu/tlXmCldOtD/4Zs1VZ9CU95B+
	 Z8ovShFQs6yxuo6KiGWLFl+llET08X6GJFJtPhKcGgF4Swtjy9LBzlJ2ShAHsD1DVoe1Z
	 cJSeRqgYcZuSMjOuDOdZPYVL/J/zbp0FQUikMTRSY1d9mZNgI5NnTDf7UTs5bYe2uOnJD
	 6Sp08rV9sN0YIT/l+SIgwW2PMt1Gb1lAVOLCgTlLRqs+68eSbDPES0MiYR1+SBr2hOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=URqr4rBt;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2001F606A31A;
	Thu, 24 Dec 2026 13:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2001F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=URqr4rBt
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id E505C1D06;
	Thu, 24 Dec 2026 13:39:11 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=URqr4rBt;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 7B2551CC;
	Thu, 24 Dec 2026 13:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119515;
	bh=7cssixRbYdO3MbW3xUcFOsciPiYgkTze54KS5g1qgDI=;
	h=From:To:CC:Subject:Date;
	b=URqr4rBt2Sduxg7V1I74RLwamdrfMKRrcrVSEdGDNPmdifXrr0eZLRiCr93iyXhdd
	 lJw0FaqVX/9+JLCD8XSTKbGxoOi1ZdOZ4qmVpFtVfKbd1lL79hQLrthdZYMbztCm+f
	 BB7NlBCzFmW1ynRrCli5ZIXLX3lBQeMw9wejQNkQ=
Received: from localhost.localdomain (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:38:34 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <ntfs3@lists.linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Subject: [PATCH 00/10] fs/ntfs3: allocation, compressed files and log replay
Date: Thu, 24 Dec 2026 14:38:15 +0100
Message-ID: <20261224133825.4748-1-almaz.alexandrovich@paragon-software.com>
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
Content-Type: text/plain
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

This series fixes delayed allocation accounting, adds FIEMAP support
for compressed files and handles zero-filled data during log replay.

Patch 1 removes the prealloc mount option. With delalloc enabled,
ntfs3 can wait until writeback to size an allocation. Mounts that
explicitly specify prealloc or prealloc=<bool> will now fail with an
unknown option error.

Patches 4 and 6 use the same compression frame lookup for FIEMAP,
SEEK_DATA and SEEK_HOLE. FIEMAP marks compressed extents with
FIEMAP_EXTENT_ENCODED. Their physical offsets cannot be used for
direct disk access.

Patch 7 restores the valid data length after a failed direct write.
Patch 9 checks free space and records delayed reservations under the
same bitmap lock. This prevents concurrent writers from reserving the
same clusters and protects those reservations from other allocations.

Patch 10 handles redo and undo records that omit zero-filled buffers.
Its stricter length checks can reject some older journals. Reports
from testing replay on older NTFS volumes would be particularly useful.

The remaining patches fix st_blksize reporting, avoid moving the MFT
record tail when there is no room to pack runs, and clean up the driver.

Konstantin Komarov (10):
  fs/ntfs3: remove the prealloc mount option
  fs/ntfs3: make ntfs_set_shared() and ntfs_put_shared() static
  fs/ntfs3: call generic_fillattr() before setting ntfs3-specific fields
  fs/ntfs3: support fiemap for compressed files
  fs/ntfs3: mi_pack_runs: check available space before moving the tail
  fs/ntfs3: simplify ni_seek_data_or_hole() for compressed files
  fs/ntfs3: restore valid size after a failed direct write
  fs/ntfs3: fix code formatting and comments
  fs/ntfs3: account for delayed reservations in the cluster allocator
  fs/ntfs3: handle zero-filled redo and undo data during log replay

 fs/ntfs3/attrib.c  | 471 ++++++++++++++++++++++-----------------------
 fs/ntfs3/dir.c     |   6 +-
 fs/ntfs3/file.c    | 124 ++++++------
 fs/ntfs3/frecord.c |  51 ++---
 fs/ntfs3/fslog.c   | 255 +++++++++++++++++++-----
 fs/ntfs3/fsntfs.c  | 245 +++++++++++++----------
 fs/ntfs3/index.c   |   4 +-
 fs/ntfs3/inode.c   |  55 ++++--
 fs/ntfs3/namei.c   |   5 +-
 fs/ntfs3/ntfs.h    |   3 +-
 fs/ntfs3/ntfs_fs.h |  58 ++++--
 fs/ntfs3/record.c  |  24 +--
 fs/ntfs3/run.c     |  80 ++++++++
 fs/ntfs3/super.c   |  27 +--
 fs/ntfs3/xattr.c   |  11 +-
 15 files changed, 843 insertions(+), 576 deletions(-)


base-commit: 3b511e668efbea9fa704e051b7f9f9c6f37a2853
-- 
2.43.0


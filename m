Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456014;
	b=e5pnipEFvZcS3dbB3vsZheDVZ+jcIUYtEQpxzsBVC4/+CwUToN74jgyQM48WukbRB+56
	 5UC85UlIJ/bNfPnTjWfd/Zu6CxI0uQqGvn9qECO6a/PArC67kmJ9XRbAyIY7d4+bWj3hn
	 pPFPadjPsxgK9AqMY75sGYV8AJWkI6SMFutImSIX60+fxxabtDCtBQYnZIPul8e785ARh
	 GuOnTVUuQxpKGQ9xBCsRGdRJuNBKqxZPb7hAkW7pNfconAXj142fIYJ4rlm3Dr0CFnLZo
	 CuIoVJ9P1mPAqQHbSDUwIZ+BOKRZbCqvdoPyTYh2xrodNS86AmXIxhnV5v1j/MxpfYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456014;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=t+Ww9bTSEixWKpl97wNKHHwf+jxg8FhZgW52XNCOjGM=;
	b=ADtS4PJPavXfStGDOvHECd93h0CiElGmMrPczi9SlasI321CHXnD3LcCKxn7XQBCn4F/
	 cpzEvqq4leRSCBVe1avh1bwOi/+5QRrnMpUMFz2I+PbuVqVXpSPLGazB2SP8Nzknnxc13
	 ttO3+JTaKWthqsWeO6Wa7OT/pLTfRY6tCeow9zexLQR6/OF6tnwrfHTHdRA3cgCK7xUGi
	 c+QwJSIe/FYp5rdzhHhy+ZrQZ827s6zP73QnLkxJynz8FMktnZrhtOAr3+ZD2zp1W+ZSJ
	 +7CaBJPRkteQOEkZsZdIXoRaqH4wXoGU0dECbZC+TKlaQQPg6dSsOSpxAi3J7gA6lqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=AI+N1+V9;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E2C606A682;
	Mon, 28 Dec 2026 11:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E2C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=AI+N1+V9
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 73AE42C7;
	Mon, 28 Dec 2026 11:07:27 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=AI+N1+V9;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id D4B8C32D;
	Mon, 28 Dec 2026 11:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798456011;
	bh=t+Ww9bTSEixWKpl97wNKHHwf+jxg8FhZgW52XNCOjGM=;
	h=From:To:CC:Subject:Date;
	b=AI+N1+V9WJ/P1p15MsJpCjJBMrjqyMNZF98dRmsFf5gtoikGzeYMe1dGI8Yq+wCeY
	 CgOE615Wuvi+hB7bpf9sUK3GjFP4NdXgMEax90CPf7zPBJjGNn72KOOa4KF4CAQAw4
	 tHsGyIUYQjIXiqa4/PWcHHVOZVD4+alCiyCpjbsE=
Received: from localhost.localdomain (172.30.20.198) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Mon, 28 Dec 2026 14:06:44 +0300
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
To: <torvalds@linux-foundation.org>
CC: <ntfs3@lists.linux.dev>, <linux-fsdevel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Aljo Joby <aljojobypls@gmail.com>, Alon
 Shakevsky <shakevsky@berkeley.edu>, Andrey Misiurov
	<amisiurov@cloudlinux.com>, Andrey Misiurov <andrey.misyrov@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>, Cen Zhang <blbllhy@gmail.com>, Cen Zhang
	<cenzhang@linux.microsoft.com>, Edward Adam Davis <eadavis@sina.com>,
	Hongling Zeng <zenghongling@kylinos.cn>, Hungyu Lin <dennylin0707@gmail.com>,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, koraynilay
	<koray.fra@gmail.com>, Leonardo Pellizzari <kernel@leonardo-pellizzari.at>,
	Mar Dominguez <mar@talkjune.com>, Piyus Kedia <piyus@iiitd.ac.in>, Stanley
 Shen <stanleyshen1886@gmail.com>, sungbyeongchan <tjdqudcks0424@naver.com>,
	Tabriz Hasanli <cybersec467@gmail.com>, Xue Boyang <fuchen.dust@gmail.com>,
	Yunpeng Tian <shionthanatos@gmail.com>, Zhan Xusheng
	<zhanxusheng1024@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Zhenyan
 Wang <maximwang110@gmail.com>, Zijie Zhao <zzjas98@gmail.com>
Subject: [GIT PULL] ntfs3 changes for 7.5-rc1
Date: Mon, 28 Dec 2026 12:06:29 +0100
Message-ID: <20261228110629.11144-1-almaz.alexandrovich@paragon-software.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: vobn-exch-01.paragon-software.com (172.30.72.13) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

Hello,

Please pull the ntfs3 changes for 7.5-rc1.

Regards,
Konstantin

----------------------------------------------------------------
The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Paragon-Software-Group/linux-ntfs3.git tags/ntfs3_for_7.5

for you to fetch changes up to 1d02cfd3728388f8a2faf25e251e4bb7ac664898:

  fs/ntfs3: initialize step before the run lookup (2026-12-28 11:34:49 +0100)

----------------------------------------------------------------
Changes for 7.5-rc1

The largest group of fixes is in $LogFile replay. NTFS3 now checks
restart table entries, bitmap ranges and directory index entries more
carefully before applying updates. These checks prevent out-of-bounds
reads and writes when mounting a damaged volume. Replay also handles
records where NTFS omits a zero-filled redo or undo buffer.

The cluster allocator now accounts for space reserved by delayed
writes. Concurrent writers could reserve the same space twice, and
other allocations could consume it before writeback. Either could
cause writeback to fail with ENOSPC after write() had succeeded.

Writeback now refreshes the block mapping before submitting I/O.
A concurrent truncate or hole punch could otherwise redirect a write
to a cluster that had been reassigned to another file. NTFS3 also
restores the valid data length after a failed direct write so that
reads cannot expose stale disk data.

Three mount options affect existing setups.

- The new 'permissions' option lets trusted WSL volumes supply file
  types, device numbers and special mode bits. By default, NTFS3
  takes only the uid, gid and rwx bits from WSL metadata.
- Alternate data streams now require 'ads', so names containing a
  colon work again by default.
- The 'prealloc' option has been removed. Use 'delalloc' to reduce
  fragmentation when growing files.

FIEMAP now works on compressed files and marks compressed extents
with FIEMAP_EXTENT_ENCODED. Other fixes cover INSERT_RANGE on
resident data, permission checks for NTFS system attributes, statx
reporting and compiler warnings.

----------------------------------------------------------------
Aljo Joby (1):
      ntfs3: do not trust setuid and device nodes from WSL metadata

Alon Shakevsky (1):
      ntfs3: fix INSERT_RANGE for resident data

Andrey Misiurov (2):
      fs/ntfs3: check the next index entry header in check_index_header()
      ntfs3: check split point bounds before copying the split entry

Baolin Liu (1):
      fs/ntfs3: check wnd_set_used() in ntfs_look_free_mft()

Cen Zhang (Microsoft Security FORGE Labs) (1):
      fs/ntfs3: fix slab-out-of-bounds write in ntfs_create_inode

Cen Zhang (Microsoft) (1):
      fs/ntfs3: prevent attribute-list pointer underflow

Edward Adam Davis (1):
      fs/ntfs3: Refine the ni cleanup

Hongling Zeng (2):
      ntfs3: fix buffer overflow in CreateAttribute validation
      ntfs3: add permission checks for NTFS system attributes

Hungyu Lin (2):
      fs/ntfs3: advertise nodump in the statx attributes mask
      fs/ntfs3: disable the 'ads' mount option by default

Jérémy Jean (1):
      fs/ntfs3: validate log replay bitmap buffer spans

Konstantin Komarov (14):
      fs/ntfs3: fix -Wmaybe-uninitialized warning in ntfs_ioctl_fitrim
      fs/ntfs3: reject short restart table entries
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
      fs/ntfs3: decode resident data size as a 32-bit value
      fs/ntfs3: initialize step before the run lookup

Leonardo Pellizzari (1):
      fs/ntfs3: refresh iomap before writeback submission

Mar Dominguez (1):
      fs/ntfs3: read DeleteIndexEntryAllocation entry size after validation

Piyus Kedia (1):
      fs/ntfs3: clear an open attribute's name_len when it has no name

Stanley Shen (1):
      fs/ntfs3: fix out-of-bounds read in the index root ops of do_action()

Tabriz Hasanli (1):
      fs/ntfs3: validate target index entry in check_if_alloc_index/check_if_root_index

Xue Boyang (1):
      fs/ntfs3: fix slab-out-of-bounds write in index buffer replay

Yunpeng Tian (4):
      fs/ntfs3: validate open attribute table entry size in log_replay
      fs/ntfs3: require restart-table free-list offsets to be entry aligned
      fs/ntfs3: require a FILE_NAME key before the UpdateFileName* replay copy
      fs/ntfs3: bound the root-index replay offset by the used index area

Zhan Xusheng (2):
      fs/ntfs3: bound asize by SIZEOF_NONRESIDENT in check_attr()
      fs/ntfs3: fix cluster over-free on allocation failure

Zhenyan Wang (1):
      fs/ntfs3: clear FILE_ATTRIBUTE_READONLY bit when argument 'mode' contains write permission

Zijie Zhao (1):
      fs/ntfs3: drop reachable __builtin_unreachable() in ni_read_frame()

aljojobypls@gmail.com (1):
      ntfs3: update iomap folio state when marking folios uptodate

koraynilay (1):
      ntfs3: set .getattr in ntfs_link_inode_operations

sungbyeongchan (2):
      fs/ntfs3: reject overflowing replay bitmap ranges
      fs/ntfs3: validate filename replay destination size

 Documentation/filesystems/ntfs3.rst |   9 +
 fs/ntfs3/attrib.c                   | 536 ++++++++++++++++++------------------
 fs/ntfs3/dir.c                      |   6 +-
 fs/ntfs3/file.c                     | 151 ++++++----
 fs/ntfs3/frecord.c                  |  57 +---
 fs/ntfs3/fslog.c                    | 472 ++++++++++++++++++++++++-------
 fs/ntfs3/fsntfs.c                   | 261 +++++++++++-------
 fs/ntfs3/index.c                    |  26 +-
 fs/ntfs3/inode.c                    | 105 ++++---
 fs/ntfs3/namei.c                    |   5 +-
 fs/ntfs3/ntfs.h                     |   3 +-
 fs/ntfs3/ntfs_fs.h                  |  59 ++--
 fs/ntfs3/record.c                   |  24 +-
 fs/ntfs3/run.c                      |  80 ++++++
 fs/ntfs3/super.c                    |  35 +--
 fs/ntfs3/xattr.c                    |  62 ++++-
 16 files changed, 1184 insertions(+), 707 deletions(-)

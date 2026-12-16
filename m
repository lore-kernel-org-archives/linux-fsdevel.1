Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418330;
	b=Ew9A/syFTax8VU6xpb+W/VklL2TfpnyK055VyqT9qyz1a8SWRmHi7n9hF604xnO1uOa7
	 eo+0tMvqg7I6txJP+W5AyjopwEIgKGraPInifJye9isV+M1O1ABqhDDAQYqd1xj6D5G7q
	 5NLrWvCUqzJ9gv2aMpKyR0Hizekx0B425XGvlWj7qq0OxwcvztBW6astIbHU+pkCy8C5i
	 hQUO+JCumgJaPe6J3KAAaJgNsb1LRx1gitcrWSM0P/ycaZkQViEplVlymY/OxKiZoIPDU
	 qmOi7mufXbgoxBPr28NR2HhSCs/GS4jCHrM2MORP92+rq81YO3AUaK1bwCbz7J/NOag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
	b=dKqfiievKNieqdJTxHQMLpXTS6l26Dyt9O2qOFHSyveSD0wBrDNfIAelcEz9WWulbWxm
	 3+mqlef/XSEtRopqXW5qIdoaIopm846127n0YrHMOfhMJowDmM5u6ogQ7dQA7xsQ0hWeu
	 Wv626syd7Gg+71Yv6j3tA6kzWq6wIU1/GuZKmA4D1Fl6ty+frbQaLdKU64LTygvcjqHav
	 LYsciddTH+G6mLRXq2zctqw6uAcS4z89DiHlgvAZfrvJsKSRqCbcDuEJlPPBODFOnG6TH
	 4EBI1/ZGNv5sj+uNmpxw0J77pLWp5jUJsZw3ts6o7iIu0BLGKDn1AT6+BP4Lx8dLoUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FicCp0Zo;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109E0606A327
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 10:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109E0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FicCp0Zo
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so939229a91.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 02:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418329; x=1798023129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
        b=FicCp0ZovM/WlsB8j/FHxCJuoL885/SQC5A/V45Lg6gkPGEogWLW9rwcuiI1flc2Rb
         iiWxB8VQvTJ9OhKyE/qMClfNRrtriZqkSSVMDzt59RPm7+aQ5gIft7H6zQdpEjY8Zlo1
         AbxUdUPfWBdzoMI3tj/c9EOhM+m634n8G0pDnh8gDP8n6rQUygQkXfsNBqzWgjuHoag6
         HdslAkBKgCl5Xd292RkOXtvH4E4meGNIzBmdCLAnK2xl7RljhpucLABAsmsu3qu9yZO3
         xFQoI0XRd1ohwSL5ssDrAWdPrsvrAUOSB/LvEbVoBqiW2lAumkNX3KV+cC8/eplFYCnd
         gwxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418329; x=1798023129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
        b=apug1M0BoOYEgxjEEL7kRo5AXsueG7VG5nnUlKs2uXAi1CjhplB7xIqGO7NWMEf4x8
         ia/6kOx+39kY4oRCVzjOwEJpS2gV9YXr0IVFcRpgkBB014U/sfHGmZZnOAtisGxvhZ0T
         0Mmxb7aJhp7GzsQ51xEXXp8wXA3s4cjd8xZwayQMuwN7FGF9cy0qzUQsfye8AG9nbkuX
         sCCwRZ+mcf8wIIvdUkMN5CWFMh8mzP8ijn6wyyOrt69C52whjwsYCUa7P4Kkxsd8ITtV
         q1B1ssKRGLV6BYO2H/KNI5+Qv1fWHQyN7MfYopBdrjVus/Iqxyill563W43ENC/6ZG5g
         2Ehw==
X-Forwarded-Encrypted: i=1; AL+hErEsuDXrI/fuosIHoF4EVKM6BFkqvUyBj/0NstwXGlv7tzZiV1ZttsvKQi5BI/6s4hmddSlR7SuErI49V5k3@vger.kernel.org
X-Gm-Message-State: AB4q+uFLxkpv1lH2KBHHTvd9JmTdemITzuQFj4Qm+kk1/sRa6V//zCyo
	AxW6AQJfK6IbvsTHPLVOMlZmhwAtLuJQHH4o1Q4Q79yvC0qGRR8frXa5bEBUsbwfNW80t5mFDfh
	Rrs0YWT4=
X-Gm-Gg: AZFdTZfeOJbF34VOww61QrdHkEPk7iwHgO5p3+jDtN3jRQd/34PdzVM7MCFdNR4lIE+
	X7emloc3IO3vcU5AVxs0WfuAE2P1OIPSfdTaps7+HOw4A6kIp/g21jW+s8W2n2kRicFgimHbldW
	1Q6/ONL3fHiZTWDOSVQQFMaqv44lRZBw1B/NL+p5Pax+g05oI5Hur64UVs0ZH9tMnVnFfmgnYeo
	H1lm+Ec2IPmXe55r6e23IgAjdUYMWFh9UyXHAzbH8wUVJjf8BxqofajOFaLVlAoPaxX17PK+q9p
	0KkJdIDF35JXqSb0rlx5jWas74FUoyGRg5SdyxzEfG6qsrhpNvUgL3nkVKTJ/9Q7LWJGkRYSNtZ
	FSkxvTgovfAZS91CujGi+UeP0r9MM67XlOVhAE+/tRwwTD1qyjM/hHlRJm0BversV5jYlrW/Ki8
	WEWse3G3ZLhg2yAWBQHmwXdPrLGA0cdup9rfa0nt9EvFe2KRd3kR5jcgWVt19D4W3LRtHxOiBes
	CRvNQZbNnQoJyHVMVgvXBUVmANSYTEyr51VIAfGvYZ4p2t2N6ftkPGbcfRRrOgbcjGGvntjgreP
	RbCksRj0/OTqsioOMlw4iBBu8KcITTSn77x9UgN4ZMsW/AJsoByV99PPdzSh1hWSLCNkGmxjxW5
	sAHhI9YeBm6JmU/o=
X-Received: by 2002:a17:90b:4acf:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b946189117mr2135167a91.35.1797418329294;
        Wed, 16 Dec 2026 02:52:09 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:08 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] statx: add STATX_PROJID to return project ID
Date: Wed, 16 Dec 2026 03:47:32 -0700
Message-ID: <20261216105146.1375614-1-adilger@dilger.ca>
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

ext4, f2fs and xfs keep a project ID in every inode, but the only ways
to read it are FS_IOC_FSGETXATTR on an open file or file_getattr().
Tools that scan a tree to report usage by project, or that back up and
restore project IDs, already call statx() on every file and need one
more syscall per file just for the project ID.

This series adds STATX_PROJID and stx_projid (in the unused __spare2)
and STATX_ATTR_PROJINHERIT with the same value as FS_PROJINHERIT_FL,
and wires them up in ext4, xfs and f2fs.  Overlayfs passes the value
through from the real inode with no change.

Points that reviewers may want to look at:

- The project ID is reported in the initial user namespace, as
  FS_IOC_FSGETXATTR and file_getattr() do, not mapped through the
  caller's projid_map.  Per previous comments from Dave, project IDs
  can only be changed from the initial ns, and fileattr_set_prepare()
  requires the old value be returned unchanged from other namespaces,
  so the value from statx() must match the one from those interfaces.
  Mapping it with from_kprojid_munged() would instead report 65534 for
  every file in a container with no projid_map, which is most of them.

- ext4 and f2fs return STATX_PROJID only when the filesystem has the
  project feature.  Without it the project ID is always 0 and cannot
  be changed.  XFS always has a project ID.

- The filesystems fill in stx_projid only when it is requested, like
  stx_btime.

Tested on x86_64 in a QEMU guest with a new fstests test (posted
separately to fstests@), generic/812, which passes on ext4, xfs and
f2fs with this series.  It fails on all three when stx_projid is not
copied out, and is skipped on kernels without this series.
generic/423 also passes on all three.  test-statx was checked by hand,
including from an unprivileged user namespace and through overlayfs.

The series is based on vfs-7.5.misc, which adds
STATX_ATTR_MULTIGRAIN_TIMESTAMP, and merges cleanly with vfs.all.
On mainline (v7.4-rc7) patch 1 has a one-line context conflict in
include/uapi/linux/stat.h with that change; the bit values do not
overlap.

A statx(2) man page update will follow once the patches are accepted.


Andreas Dilger (5):
  statx: add STATX_PROJID to return the project ID
  ext4: report the project ID and PROJINHERIT in statx()
  xfs: report the project ID and PROJINHERIT in statx()
  f2fs: report the project ID and PROJINHERIT in statx()
  samples/vfs: show the project ID in test-statx

 fs/ext4/inode.c           | 11 ++++++++++-
 fs/f2fs/file.c            | 11 ++++++++++-
 fs/stat.c                 |  2 ++
 fs/xfs/xfs_iops.c         | 10 +++++++++-
 include/linux/stat.h      |  5 ++++-
 include/trace/misc/fs.h   |  3 ++-
 include/uapi/linux/stat.h |  6 +++++-
 samples/vfs/test-statx.c  |  6 ++++--
 8 files changed, 46 insertions(+), 8 deletions(-)


base-commit: 2415fbf8ddc2f8585c3b1bf34768d7090366e5ef
-- 
2.43.0


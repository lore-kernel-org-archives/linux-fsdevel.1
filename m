Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418496;
	b=Otn+040G5h2TSbf6UEbN4YFUcFNfN25ZSjn7kIipqGRZm/DVuWsVNjZNofMIFH9rLz5f
	 irhS0RYH4Wtx0Nb0+QcSZJGf63x3GPK3+/I5Cbr5PNM745OyMs5pH7l5kPw7NjWQxp8pR
	 paQjDg2JMk6VJAAa7hSgnP0Ne441NRqM2XIPmhGaT1ZHl0GbKDXTvXo2nGfp2N1lqR45U
	 54vzDWGKlIgmBqnCA3CYoeQhVWorxFFFAJtplkTfj0ZFiRTKlKWAzylYYQBx1yxiGUT0Z
	 usdeZGNFL8JQk1Uqq6Pb5hsKIPbZ97LJ+D1vOJjasitrqjqGNWg+OChRSjnS4oh+3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
	b=w7Kc6fPRpEiaWo0WXJ71H5KgqG3NPMjw9y1bj0Cm4OW1OLh6yT3Aj4u1jmH38rqT2+Bp
	 p6HXbmCm64l/uAn1knguzQtEw4+TKAr9bLl+jOuWlbn4tBiDdr1NythE50u2DrsPcRGex
	 lvv0OUhX2nX09TLSRNeyygAw9fBfpgQM2P00R7do08xAP/B3vO/GYRPayqnDpgVqvk//g
	 myV+wrQLdbNLrs/sGES/LmpE6PzTJm2pojcEmrYVMHA6BD7MWxhlS8QRGNR9tT2p5zd6q
	 njyVfuB0b/usvIQQDBAOKXIJ1jNgQWnUlc4Gc6C3Q99dQR9C6zQBvPNmDw+X+8He/Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bSi4zITi;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78248606A339
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78248606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bSi4zITi
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so850555b3a.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418488; x=1798023288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
        b=bSi4zITi7NWkiQedWca12tNdeaDXRjn3Ttq52Z1OiwoUPXkIon4w2YlgPCZbmEtuLD
         Vj4R9ZxgIazHUW/3Te4iMpuYHI8BUMXXsYVd5VGgJlUX+O4oHC+f4D95UuvPRtPgcRAo
         SQAy8LYBHHslC7rP/xn11xeYFLUD6fcIlLnaw8NZzOcsTlGCe3ArD9j0upIJSHSBDrLa
         iI3guwPQXNVHM8TCMTpfOQfD1rRiEHgs2xQYzA0pB2eLrIVPWmCp//rOx2xUAk4euVsf
         cxS/HIZbsCdaxze/xOsYtzRUa/Rxr+GGtW0wmoZfhyhnY6ye3jLJZVRs2CXvlPnmp+CW
         7OCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418488; x=1798023288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
        b=UbWLutrxga9hB9VW6ao0R8584Z5s3kvX/vLtGZWL4GfhzvSagGnzhI6VGB7unmyJrW
         t58n8vvhj/hynwBjI4DBNnlZAHzvaKN3uUk8Txs+VfJXIX/wgCKPR7gviPvYHZ+PTlhS
         bYAnI8Vdzr3K7/wAAQnyDDEun3v0S8HtFcgfkAmSSlRME/J/bjNPOflf3YANMRwYro3r
         OvVY0aR8V91uhhKwBGqeSPUyD6ehKiDH5bOQ0yQ3NgfTNCfuR2TEQc7kirzR59b1EccV
         67dg7v2/ZNAY2EhxMv0Sf0HP69vUSxMvpFr2/uAkXl87Aub2b+mCOv3PX/lhImM5IHWT
         o4Aw==
X-Forwarded-Encrypted: i=1; AL+hErFQq3j4+Ad8+EcCYFF5tcLCgqJE+A7BN+a6cIf4PT8EMXNd9IhGLz71j5+Uw1vu7f5jjrYjJnMW306OOUvS@vger.kernel.org
X-Gm-Message-State: AB4q+uF28vmGmX7ChCuelVLCnaO9fMvdDcfxbJUNVRxem0ZjYVD7tsqu
	+2xmpzBL3XgK6aGRaHONxBxANpqQZX3N3C5dBYkH/44je8qpgGu63eZIehTdyPeQPIVB967taMh
	rXaaZFjyBzA==
X-Gm-Gg: AZFdTZdQ0NPbWzHNEX8/t2KL/JV7HcLiyh9M2KZDlqeuSgUBh3YHH8CUdjvuMZb+ocD
	iSCBpS2ewMIh5kaPazDssUi5eQavyw/GblrMHZgSKtZOe8iN/948/q4i0f32GnCx4yjqPB5sRRl
	xz4fkUPd5Li8ThhHftFNcSLiE15ehqn7I0wsguK8szHkoiVjroWXAfMySSNRsPyay0wse7+56V7
	RcKlv5k0Iryp7+Wsyeh/i+99BMd7Hs5rDKHb+Ywpi9lORBgLXMsQo83VV/Nx/x3xphzocNqjPqc
	Z8PFEf820cD8CyxENg+PfMO5li7nto9etllhakKWrLfCcvwZqry+4BjPvuDMU+gfpHKHZBa+q4P
	i62G0ghG+FGiPgE3Lr8K0HZPx8CehqrLoOhVRkbdO71UxDeIJp/Zue/CZli5OmhoXf6Ot5D/KEo
	U8st0PqwzJ5A+UELlslf4I4PEJl6DZxoCVhe0iLbvWHnMc+kb4vOfLxiHg3M4JOFDI2EAXZjMr1
	g48Jl/Q+k3t2FC7u5LGRRiT++NIM+IVHi/9PTIoRZf0AJnjYUGJTgAEyVzHw/ospPveyRpfMCsq
	7GPDewS+MfieNwXGnMkmRaxkODTVCjF5i/zWj0a2OXXe5ovVkB7qjYJhlUx91soMyzeD6VXqqZC
	5IUHGqXYk9ZWCavk=
X-Received: by 2002:a05:6a00:4309:b0:8e2:75e1:47a0 with SMTP id d2e1a72fcca58-8f08d1eaddamr1388182b3a.40.1797418487805;
        Wed, 16 Dec 2026 02:54:47 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:54:47 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	David Howells <dhowells@redhat.com>
Subject: [PATCH 2/2] generic: test statx() project ID reporting
Date: Wed, 16 Dec 2026 03:52:37 -0700
Message-ID: <20261216105434.1376465-3-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105434.1376465-1-adilger@dilger.ca>
References: <20261216105434.1376465-1-adilger@dilger.ca>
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

Check that statx() returns the project ID with STATX_PROJID and the
PROJINHERIT flag as STATX_ATTR_PROJINHERIT, that new files and
directories inherit them, that the full 32-bit range works, and that
the value matches FS_IOC_FSGETXATTR before and after a remount.

The test is skipped if the kernel or filesystem does not return
STATX_PROJID.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 tests/generic/812     | 104 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/812.out |   2 +
 2 files changed, 106 insertions(+)
 create mode 100755 tests/generic/812
 create mode 100644 tests/generic/812.out

diff --git a/tests/generic/812 b/tests/generic/812
new file mode 100755
index 0000000000..9eba8c8a9a
--- /dev/null
+++ b/tests/generic/812
@@ -0,0 +1,104 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Andreas Dilger.  All Rights Reserved.
+#
+# FS QA Test No. 812
+#
+# Check that statx() returns the project ID (STATX_PROJID) and the
+# project inherit flag (STATX_ATTR_PROJINHERIT), that new files inherit
+# them from the parent directory, and that the project ID is the same as
+# the one returned by FS_IOC_FSGETXATTR, including after a remount.
+#
+. ./common/preamble
+_begin_fstest auto quick quota
+
+. ./common/quota
+
+_require_scratch
+_require_statx
+_require_test_program "stat_test"
+_require_xfs_io_command "chproj"
+_require_xfs_io_command "lsproj"
+
+STATX_ALL=0xfff
+STATX_PROJID=0x40000
+statx_mask=$((STATX_ALL | STATX_PROJID))
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_enable_pquota
+_scratch_mount
+
+# The new root directory has the default project ID 0.  This fails if the
+# kernel or the filesystem does not return STATX_PROJID.
+$here/src/stat_test -m $statx_mask $SCRATCH_MNT stx_projid=0 \
+	>> $seqres.full 2>&1 ||
+	_notrun "statx() does not return STATX_PROJID on $FSTYP"
+
+# Check the statx() fields of a file, and that stx_projid matches the
+# project ID returned by FS_IOC_FSGETXATTR.
+check_projid()
+{
+	local file=$1
+	local projid=$2
+	local inherit=$3
+	local fsx
+
+	$here/src/stat_test -m $statx_mask $file stx_projid=$projid \
+		attr=${inherit}projinherit || echo "$file: stat_test failed"
+
+	# xfs_io would open the target of a symlink
+	[ -L $file ] && return
+
+	fsx=$($XFS_IO_PROG -r -c "lsproj" $file)
+	[ "$fsx" = "projid = $projid" ] ||
+		echo "$file: lsproj '$fsx' != statx projid $projid"
+}
+
+check_all()
+{
+	check_projid $SCRATCH_MNT 0 -
+	check_projid $SCRATCH_MNT/dir 42 +
+	check_projid $SCRATCH_MNT/dir/file 42 -
+	check_projid $SCRATCH_MNT/dir/subdir 42 +
+	check_projid $SCRATCH_MNT/dir/subdir/file 42 -
+	check_projid $SCRATCH_MNT/dir/symlink 42 -
+	check_projid $SCRATCH_MNT/dir/other 7 -
+	check_projid $SCRATCH_MNT/dir/big 4000000000 -
+	check_projid $SCRATCH_MNT/noinherit 42 -
+	check_projid $SCRATCH_MNT/noinherit/file 0 -
+}
+
+mkdir $SCRATCH_MNT/dir
+$XFS_IO_PROG -c "chproj 42" -c "chattr +P" $SCRATCH_MNT/dir
+
+# New files and directories inherit the project ID, and directories also
+# inherit the PROJINHERIT flag.
+touch $SCRATCH_MNT/dir/file
+mkdir $SCRATCH_MNT/dir/subdir
+touch $SCRATCH_MNT/dir/subdir/file
+ln -s file $SCRATCH_MNT/dir/symlink
+
+# The project ID of a file can be changed, and uses all 32 bits.
+touch $SCRATCH_MNT/dir/other $SCRATCH_MNT/dir/big
+$XFS_IO_PROG -c "chproj 7" $SCRATCH_MNT/dir/other
+$XFS_IO_PROG -c "chproj 4000000000" $SCRATCH_MNT/dir/big
+
+# Without PROJINHERIT, new files get the default project ID.
+mkdir $SCRATCH_MNT/noinherit
+$XFS_IO_PROG -c "chproj 42" $SCRATCH_MNT/noinherit
+touch $SCRATCH_MNT/noinherit/file
+
+echo "check before remount" >> $seqres.full
+check_all
+
+echo "check after remount" >> $seqres.full
+_scratch_cycle_mount
+check_all
+
+# Clearing PROJINHERIT is reported, and the project ID is kept.
+$XFS_IO_PROG -c "chattr -P" $SCRATCH_MNT/dir
+check_projid $SCRATCH_MNT/dir 42 -
+
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/generic/812.out b/tests/generic/812.out
new file mode 100644
index 0000000000..d8dbb15dc7
--- /dev/null
+++ b/tests/generic/812.out
@@ -0,0 +1,2 @@
+QA output created by 812
+Silence is golden
-- 
2.43.0

